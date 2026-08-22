import os
import json
from dotenv import load_dotenv
load_dotenv()
from backend.rag import retrieve_context

questions = [
    "Với mỗi bác sĩ, cho biết số lượng hóa đơn có payment_status 'Paid' trong năm 2025. Hiển thị: mã bác sĩ, họ tên, số lượng.",
    "Trong các bác sĩ có số lượng cuộc hẹn nhiều nhất, tìm bác sĩ có tổng tiền hóa đơn năm 2025 lớn hơn 200. Hiển thị: mã bác sĩ, họ tên, tổng tiền.",
    "Liệt kê các bệnh nhân (trừ bệnh nhân có first_name 'Alice') đã đặt lịch hẹn ở cả 3 khoa có doanh thu cao nhất."
]

for i, q in enumerate(questions, 1):
    schemas, examples = retrieve_context(q)
    print(f"\n{'='*50}\nCâu {i}: {q}\n{'='*50}")
    print("Retrieved Examples:")
    for idx, ex in enumerate(examples):
        print(f"[{idx+1}] Q: {ex['question']}")
        print(f"    A: {ex['sql']}")

