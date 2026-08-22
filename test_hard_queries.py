import requests
import json
import time

URL = "http://localhost:8000/api/chat"
headers = {"Content-Type": "application/json"}

questions = [
    "Với mỗi bác sĩ, cho biết số lượng hóa đơn có payment_status 'Paid' trong năm 2025. Hiển thị: mã bác sĩ, họ tên, số lượng.",
    "Trong các bác sĩ có số lượng cuộc hẹn nhiều nhất, tìm bác sĩ có tổng tiền hóa đơn năm 2025 lớn hơn 200. Hiển thị: mã bác sĩ, họ tên, tổng tiền.",
    "Liệt kê các bệnh nhân (trừ bệnh nhân có first_name 'Alice') đã đặt lịch hẹn ở cả 3 khoa có doanh thu cao nhất."
]

for i, q in enumerate(questions, 1):
    print(f"\n{'='*50}\nCâu {i}: {q}\n{'='*50}")
    payload = {"question": q}
    try:
        response = requests.post(URL, json=payload, timeout=60)
        data = response.json()
        print("Generated SQL:")
        print(data.get("generated_sql", ""))
        print("\nResult:")
        if data.get("error"):
            print("ERROR:", data["error"])
        else:
            rows = data.get("rows", [])
            print(f"Returned {len(rows)} rows.")
            if rows:
                print("Sample:", rows[:2])
    except Exception as e:
        print("Request failed:", str(e))
    time.sleep(2)  # avoid rate limits

