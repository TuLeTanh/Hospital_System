import os
import json
import numpy as np
import cohere
import re
from pathlib import Path
import logging

co = cohere.ClientV2(os.environ.get("COHERE_API_KEY"))

# Load caches
BASE_DIR = Path(__file__).parent
schema_path = BASE_DIR / "corpus_schema.json"
examples_path = BASE_DIR / "corpus_examples.json"

if not schema_path.exists() or not examples_path.exists():
    error_msg = f"CRITICAL: Missing corpus files! Schema: {schema_path.exists()}, Examples: {examples_path.exists()}"
    logging.error(error_msg)
    raise FileNotFoundError(error_msg)

try:
    with open(schema_path, "r", encoding="utf-8") as f:
        CORPUS_SCHEMA = json.load(f)
    with open(examples_path, "r", encoding="utf-8") as f:
        CORPUS_EXAMPLES = json.load(f)
    
    if not CORPUS_SCHEMA or not CORPUS_EXAMPLES:
        raise ValueError("Corpus files are empty.")
    
    logging.info(f"Loaded {len(CORPUS_SCHEMA)} schema chunks and {len(CORPUS_EXAMPLES)} few-shot examples.")
except Exception as e:
    logging.error(f"Failed to load corpus cache: {e}")
    raise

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

def get_keyword_hints(query: str) -> str:
    query_lower = query.lower()
    hints = []
    
    if any(k in query_lower for k in ["tất cả", "toàn bộ", "mọi"]):
        hints.append("- Câu hỏi này yêu cầu điều kiện ĐÚNG VỚI TẤT CẢ phần tử trong 1 tập, không phải chỉ tồn tại 1 phần tử thoả. Cân nhắc dùng NOT EXISTS (SELECT ... WHERE NOT IN (...)) hoặc so sánh COUNT hai lần thay vì JOIN/WHERE đơn giản.")
    if any(k in query_lower for k in ["chưa từng", "không hề", "nhưng không"]):
        hints.append("- Câu hỏi so sánh 2 tập và lấy phần chỉ có ở tập A mà không có ở tập B. Cân nhắc EXCEPT hoặc NOT IN/NOT EXISTS với subquery độc lập.")
    # if any(k in query_lower for k in ["nhiều hơn trung bình", "cao hơn mức chung"]):
    #     hints.append("- Điều kiện so sánh với 1 giá trị tổng hợp phụ thuộc vào nhóm của chính dòng đang xét — cần correlated subquery, không phải subquery độc lập tính 1 lần.")
    # if any(k in query_lower for k in ["trong số đó", "trong nhóm vừa tìm được"]):
    #     hints.append("- Câu hỏi có 2 lớp tổng hợp lồng nhau — tổng hợp lần 1 để lọc nhóm, tổng hợp lần 2 trên nhóm đã lọc. Cân nhắc CTE 2 tầng thay vì 1 query phẳng.")
        
    if hints:
        return "\n### Keyword-based Hints:\n" + "\n".join(hints) + "\n"
    return ""

def generate_sql(query: str, schemas: list, examples: list, use_hints: bool = True) -> str:
    schema_context = "\n".join([s["text"] for s in schemas])
    example_context = "\n".join([f"Q: {e['question']}\nA: {e['sql']}" for e in examples])
    
    hint_context = get_keyword_hints(query) if use_hints else ""
    
    prompt = f"""You are a PostgreSQL expert assistant. Given the following database schema and some examples, your task is to generate a valid PostgreSQL query to answer the user's question.
    
### Relevant Schemas:
{schema_context}

### Few-shot Examples:
{example_context}
{hint_context}
### User Question:
{query}

IMPORTANT INSTRUCTIONS:
- You must output ONLY the raw SQL query.
- Do not add any explanations, prose, or conversational text.
- Do NOT wrap the query in markdown code blocks (e.g., no ```sql ... ```). Just output the raw text of the query.
- Ensure the query uses standard PostgreSQL syntax.
- Ensure all column names correspond to the provided schemas.
- Pay close attention to Foreign Key relationships. Specifically:
  * `Billing` does NOT have a `doctor_id`. Do NOT join `billing` directly with `doctors` using `patient_id`.
  * Do NOT join `billing` with `departments` through `medical_records`.
  * The correct path to join `Billing` to `Departments` is exactly: `Billing.appointment_id` -> `Appointments.appointment_id`, then `Appointments.doctor_id` -> `Doctor_Department.doctor_id`, then `Doctor_Department.department_id` -> `Departments.department_id`.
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
