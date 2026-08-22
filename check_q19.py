import os, json
from dotenv import load_dotenv
load_dotenv()
from backend.rag import retrieve_context
schemas, examples = retrieve_context("Top 3 khoa có doanh thu cao nhất theo từng tháng", top_k_examples=3)
print('Top 3 Examples for Q19:')
for idx, ex in enumerate(examples):
    print(f'[{idx+1}] {ex["question"]}')
    print(f'SQL: {ex["sql"]}')
