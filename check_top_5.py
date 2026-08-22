import os, json
from dotenv import load_dotenv
load_dotenv()
from backend.rag import retrieve_context
schemas, examples = retrieve_context("Liệt kê các bệnh nhân (trừ bệnh nhân có first_name 'Alice') đã đặt lịch hẹn ở cả 3 khoa có doanh thu cao nhất.", top_k_examples=5)
print('Top 5 Examples:')
for idx, ex in enumerate(examples):
    print(f'[{idx+1}] {ex["question"]}')
