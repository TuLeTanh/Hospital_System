import os
import json
import numpy as np
import cohere
import re

co = cohere.ClientV2(os.environ.get("COHERE_API_KEY"))

# Load caches
try:
    with open("corpus_schema.json", "r", encoding="utf-8") as f:
        CORPUS_SCHEMA = json.load(f)
    with open("corpus_examples.json", "r", encoding="utf-8") as f:
        CORPUS_EXAMPLES = json.load(f)
except Exception as e:
    print(f"Failed to load corpus cache: {e}")
    CORPUS_SCHEMA = []
    CORPUS_EXAMPLES = []

def cosine_similarity(v1, v2):
    return np.dot(v1, v2) / (np.linalg.norm(v1) * np.linalg.norm(v2))

def retrieve_context(query: str, top_k_schemas=8, top_k_examples=3):
    # Embed the query
    res = co.embed(
        texts=[query],
        model="embed-multilingual-v3.0",
        input_type="search_query",
        embedding_types=["float"]
    )
    query_vector = res.embeddings.float_[0]

    # Rank schemas
    schema_scores = []
    for s in CORPUS_SCHEMA:
        score = cosine_similarity(query_vector, s["embedding"])
        schema_scores.append((score, s))
    schema_scores.sort(key=lambda x: x[0], reverse=True)
    top_schemas = [s[1] for s in schema_scores[:top_k_schemas]]

    # Rank examples
    example_scores = []
    for e in CORPUS_EXAMPLES:
        score = cosine_similarity(query_vector, e["embedding"])
        example_scores.append((score, e))
    example_scores.sort(key=lambda x: x[0], reverse=True)
    top_examples = [e[1] for e in example_scores[:top_k_examples]]

    return top_schemas, top_examples

def generate_sql(query: str, schemas: list, examples: list) -> str:
    schema_context = "\n".join([s["text"] for s in schemas])
    example_context = "\n".join([f"Q: {e['question']}\nA: {e['sql']}" for e in examples])
    
    prompt = f"""You are a PostgreSQL expert assistant. Given the following database schema and some examples, your task is to generate a valid PostgreSQL query to answer the user's question.
    
### Relevant Schemas:
{schema_context}

### Few-shot Examples:
{example_context}

### User Question:
{query}

IMPORTANT INSTRUCTIONS:
- You must output ONLY the raw SQL query.
- Do not add any explanations, prose, or conversational text.
- Do NOT wrap the query in markdown code blocks (e.g., no ```sql ... ```). Just output the raw text of the query.
- Ensure the query uses standard PostgreSQL syntax.
- Ensure all column names correspond to the provided schemas.
"""
    
    response = co.chat(
        model="command-r-plus-08-2024",
        messages=[{"role": "user", "content": prompt}]
    )
    
    # In V2, response contains `message.content[0].text`
    raw_text = response.message.content[0].text
    return extract_sql(raw_text)

def extract_sql(raw_response: str) -> str:
    """Extracts SQL from LLM response, removing prose and markdown fences."""
    text = raw_response.strip()
    
    # Remove markdown code blocks if present
    match = re.search(r"```(?:sql|postgresql|postgres)?\s*(.*?)\s*```", text, re.IGNORECASE | re.DOTALL)
    if match:
        text = match.group(1).strip()
    else:
        # If no markdown block, we should aggressively strip common prose prefixes/suffixes
        # Only match SELECT or a valid WITH CTE start to avoid cutting at prose words like "along with"
        match_start = re.search(r"(?i)\b(SELECT\b|WITH\s+[a-zA-Z0-9_]+\s+AS\b)", text)
        if match_start:
            text = text[match_start.start():]
            
        # Often LLMs might put prose after a semicolon. 
        # Find the first semicolon and cut off there (with some buffer).
        idx = text.find(";")
        if idx != -1:
            text = text[:idx+1]
            
    return text.strip()
