import os
from dotenv import load_dotenv
load_dotenv()

import rag

def dump_prompt(query, q_num):
    schemas, examples = rag.retrieve_context(query)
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
    with open(f"prompt_q{q_num}.txt", "w", encoding="utf-8") as f:
        f.write(prompt)
    print(f"Dumped prompt for Q{q_num}")

dump_prompt("Danh sách bệnh nhân có nhóm máu O nhập viện sau ngày 1/1/2026.", 1)
dump_prompt("Những khoa có tổng doanh thu trên 50 triệu.", 5)
