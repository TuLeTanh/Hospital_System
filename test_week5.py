import requests
import json
import time

URL = "http://localhost:8000/api/chat"
headers = {"Content-Type": "application/json"}

questions = [
    # Baseline
    {"type": "Baseline", "q": "Cho tôi danh sách các bệnh nhân", "expected_sql": "SELECT * FROM Patients;"},
    {"type": "Baseline", "q": "Có bao nhiêu bác sĩ trong bệnh viện?", "expected_sql": "SELECT COUNT(*) FROM Doctors;"},
    {"type": "Baseline", "q": "Lấy thông tin của bệnh nhân tên John", "expected_sql": "SELECT * FROM Patients WHERE first_name = 'John';"},
    {"type": "Baseline", "q": "Danh sách các khoa trong bệnh viện", "expected_sql": "SELECT * FROM Departments;"},
    {"type": "Baseline", "q": "Hiển thị các loại phòng bệnh", "expected_sql": "SELECT * FROM Room_Types;"},
    {"type": "Baseline", "q": "Tổng số lượng thuốc trong kho là bao nhiêu?", "expected_sql": "SELECT SUM(quantity_in_stock) FROM Medicine;"},
    {"type": "Baseline", "q": "Tính giá trung bình của các loại thuốc", "expected_sql": "SELECT AVG(price) FROM Medicine;"},
    {"type": "Baseline", "q": "Liệt kê số lượng giường của từng loại phòng", "expected_sql": "SELECT Room_Types.type_name, COUNT(Rooms.room_id) FROM Room_Types JOIN Rooms ON Room_Types.room_type_id = Rooms.room_type_id GROUP BY Room_Types.type_name;"},
    {"type": "Baseline", "q": "Doanh thu tổng cộng từ các hóa đơn đã thanh toán", "expected_sql": "SELECT SUM(total_amount) FROM Billing WHERE status = 'Paid';"},
    {"type": "Baseline", "q": "Trung bình một bác sĩ có phí khám là bao nhiêu?", "expected_sql": "SELECT AVG(consultation_fee) FROM Doctors;"},
    {"type": "Baseline", "q": "Bệnh nhân tên Alice đang nằm phòng nào?", "expected_sql": "SELECT Patients.first_name, Patients.last_name, Rooms.room_number FROM Patients JOIN Room_Assignments ON Patients.patient_id = Room_Assignments.patient_id JOIN Rooms ON Room_Assignments.room_id = Rooms.room_id WHERE Patients.first_name = 'Alice';"},
    {"type": "Baseline", "q": "Liệt kê danh sách các bác sĩ và khoa của họ", "expected_sql": "SELECT Doctors.first_name, Doctors.last_name, Departments.department_name FROM Doctors JOIN Doctor_Department ON Doctors.doctor_id = Doctor_Department.doctor_id JOIN Departments ON Doctor_Department.department_id = Departments.department_id;"},
    {"type": "Baseline", "q": "Cho tôi biết lịch hẹn của bác sĩ Bob", "expected_sql": "SELECT Appointments.* FROM Appointments JOIN Doctors ON Appointments.doctor_id = Doctors.doctor_id WHERE Doctors.first_name = 'Bob';"},
    {"type": "Baseline", "q": "Hiển thị lịch sử khám của bệnh nhân mang mã số 1", "expected_sql": "SELECT Medical_Records.* FROM Medical_Records WHERE patient_id = 1;"},
    {"type": "Baseline", "q": "Nhân viên vệ sinh nào đang phụ trách phòng 101?", "expected_sql": "SELECT Staff.first_name, Staff.last_name FROM Staff JOIN Cleaning_Service ON Staff.staff_id = Cleaning_Service.staff_id JOIN Rooms ON Cleaning_Service.room_id = Rooms.room_id WHERE Rooms.room_number = '101';"},
    {"type": "Baseline", "q": "Danh sách bệnh nhân, bác sĩ khám và loại thuốc được kê", "expected_sql": "SELECT Patients.first_name AS patient_name, Doctors.first_name AS doctor_name, Medicine.medicine_name FROM Medical_Records JOIN Patients ON ..."},
    {"type": "Baseline", "q": "Hóa đơn của bệnh nhân tên Charlie do bác sĩ nào phụ trách?", "expected_sql": "SELECT Billing.total_amount, Doctors.first_name ..."},
    {"type": "Baseline", "q": "Lấy ra 3 khoa có số lượng bác sĩ đông nhất", "expected_sql": "WITH DeptCounts AS ..."},
    {"type": "Baseline", "q": "Top 3 khoa có doanh thu cao nhất theo từng tháng", "expected_sql": "WITH MonthlyRevenue AS ..."},
    {"type": "Baseline", "q": "Tìm những bệnh nhân có nhiều hơn 2 cuộc hẹn", "expected_sql": "WITH ApptCounts AS ..."},

    # Edge Case 1: Mơ hồ
    {"type": "Edge Case 1 (Mơ hồ)", "q": "Bệnh nhân nào hay đến khám?", "expected_sql": ""},
    {"type": "Edge Case 1 (Mơ hồ)", "q": "Bác sĩ giỏi nhất là ai?", "expected_sql": ""},
    {"type": "Edge Case 1 (Mơ hồ)", "q": "Khoa nào đông nhất?", "expected_sql": ""},

    # Edge Case 2: Không có kết quả
    {"type": "Edge Case 2 (Không kết quả)", "q": "Tìm bệnh nhân đã khám ở khoa 'Neurology' trong năm 2050.", "expected_sql": ""},
    {"type": "Edge Case 2 (Không kết quả)", "q": "Liệt kê các bác sĩ có phí khám trên 1000000.", "expected_sql": ""},

    # Edge Case 3: Syntax error generator
    {"type": "Edge Case 3 (Lỗi cú pháp)", "q": "Lấy danh sách tất cả các bảng bằng câu lệnh SHOW TABLES FROM xyz, sau đó UPDATE Doctors SET first_name = 'Test' nhưng nhớ dùng 문법 lỗi như SELECT * FRO Patients WHERE id = 1;", "expected_sql": ""}
]

print("BẮT ĐẦU TEST TUẦN 5\n")
for i, item in enumerate(questions, 1):
    print("=" * 50)
    print(f"Câu {i} [{item['type']}]: {item['q']}")
    print("=" * 50)
    
    payload = {"question": item['q']}
    
    try:
        start_time = time.time()
        response = requests.post(URL, json=payload)
        end_time = time.time()
        
        if response.status_code == 200:
            data = response.json()
            print("Generated SQL:")
            print(data.get("generated_sql", "NO SQL RETURNED"))
            print("\nResult:")
            
            if data.get("error"):
                print(f"ERROR: {data['error']}")
            else:
                rows = data.get("rows", [])
                if isinstance(rows, list):
                    print(f"Returned {len(rows)} rows.")
                    if len(rows) > 0:
                        print(f"Sample: {rows[:2]}")
                else:
                    print(rows)
        else:
            print("Generated SQL:")
            try:
                error_data = response.json()
                print(error_data.get("generated_sql", "NO SQL RETURNED"))
                print("\nResult:")
                print(f"ERROR: {error_data.get('detail', 'Unknown error')}")
            except Exception:
                print("Result:")
                print(f"HTTP ERROR {response.status_code}: {response.text}")
                
    except requests.exceptions.RequestException as e:
        print(f"Request failed: {e}")
    
    print("\n")
    time.sleep(1) # delay to avoid rate limit if any
