import requests
import json
import time

API_URL = "http://localhost:8000/api/chat"

test_cases = [
    {
        "type": "1. Liệt kê có điều kiện",
        "query": "Danh sách bệnh nhân có nhóm máu O nhập viện sau ngày 1/1/2026."
    },
    {
        "type": "2. Sắp xếp & giới hạn",
        "query": "5 bác sĩ có phí khám cao nhất."
    },
    {
        "type": "3. Kết nhiều bảng",
        "query": "Danh sách bác sĩ kèm tên khoa và số lượng bệnh nhân đã khám của từng bác sĩ."
    },
    {
        "type": "4. Tổng hợp nhóm",
        "query": "Tổng doanh thu hoá đơn theo từng khoa."
    },
    {
        "type": "5. Lọc trên kết quả nhóm",
        "query": "Những khoa có tổng doanh thu trên 50 triệu."
    },
    {
        "type": "6. Truy vấn con lồng nhau",
        "query": "Bệnh nhân nào từng khám ở khoa có phí khám trung bình cao nhất."
    },
    {
        "type": "7. Truy vấn con tương quan",
        "query": "Bác sĩ nào có số cuộc hẹn nhiều hơn mức trung bình của khoa mình."
    },
    {
        "type": "8. Phép chia quan hệ",
        "query": "Bệnh nhân nào đã được kê tất cả các loại thuốc có giá trên 100 nghìn."
    },
    {
        "type": "9. Phép hợp / giao / hiệu",
        "query": "Bác sĩ đã khám ở khoa Nội nhưng chưa từng khám ở khoa Ngoại."
    },
    {
        "type": "10. Self-join",
        "query": "Những cặp bác sĩ cùng làm trong 1 khoa và có phí khám chênh nhau dưới 100 nghìn."
    },
    {
        "type": "11. Max/min lồng theo nhóm",
        "query": "Khoa có nhiều bác sĩ nhất, trong số các khoa đó, khoa nào có phí khám trung bình thấp nhất."
    },
    {
        "type": "12. CASE WHEN",
        "query": "Phân loại bệnh nhân theo độ tuổi: dưới 18 là 'Nhi', 18-60 là 'Người lớn', trên 60 là 'Cao tuổi', kèm số lượng từng nhóm."
    }
]

results = []

print("Bắt đầu test NL2SQL...")
for i, case in enumerate(test_cases, 1):
    print(f"[{i}/{len(test_cases)}] Đang test: {case['type']}...")
    try:
        start_time = time.time()
        resp = requests.post(API_URL, json={"question": case["query"]}, timeout=15)
        duration = time.time() - start_time
        
        if resp.status_code == 200:
            data = resp.json()
            results.append({
                "type": case["type"],
                "query": case["query"],
                "sql": data.get("generated_sql", "Không có SQL"),
                "rows_count": len(data.get("rows", [])),
                "error": data.get("error"),
                "time": f"{duration:.2f}s"
            })
        else:
            results.append({
                "type": case["type"],
                "query": case["query"],
                "sql": None,
                "rows_count": 0,
                "error": f"HTTP {resp.status_code}: {resp.text}",
                "time": f"{duration:.2f}s"
            })
    except Exception as e:
        results.append({
            "type": case["type"],
            "query": case["query"],
            "sql": None,
            "rows_count": 0,
            "error": str(e),
            "time": "0s"
        })

print("\nĐã hoàn thành. Đang ghi kết quả ra file markdown...")

with open("nl2sql_test_report.md", "w", encoding="utf-8") as f:
    f.write("# Báo cáo Kiểm thử NL2SQL Generalization\n\n")
    for res in results:
        f.write(f"## {res['type']}\n")
        f.write(f"**Câu hỏi:** `{res['query']}`\n\n")
        if res['error']:
            f.write(f"**Lỗi:** {res['error']}\n\n")
        else:
            f.write(f"**Kết quả:** {res['rows_count']} dòng (Thời gian: {res['time']})\n\n")
            f.write("**SQL sinh ra:**\n```sql\n" + res['sql'] + "\n```\n\n")
        f.write("---\n")

print("Xong! Kết quả đã lưu tại nl2sql_test_report.md")
