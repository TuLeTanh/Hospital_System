import os
import json
import psycopg2
from psycopg2.extras import RealDictCursor
import cohere
from dotenv import load_dotenv

load_dotenv()

DB_HOST = os.environ.get("DB_HOST", "localhost")
DB_PORT = os.environ.get("DB_PORT", "5432")
DB_NAME = os.environ.get("DB_NAME", "hospital")
DB_USER_READONLY = os.environ.get("DB_USER_READONLY", "hospital_api_readonly")
DB_PASSWORD_READONLY = os.environ.get("DB_PASSWORD_READONLY", "readonly_pass")

co = cohere.ClientV2(os.environ.get("COHERE_API_KEY"))

def get_db_schema():
    conn = psycopg2.connect(
        host=DB_HOST,
        port=DB_PORT,
        database=DB_NAME,
        user=DB_USER_READONLY,
        password=DB_PASSWORD_READONLY
    )
    schema_texts = []
    try:
        with conn.cursor(cursor_factory=RealDictCursor) as cur:
            cur.execute("""
                SELECT 
                    c.table_name,
                    c.column_name,
                    c.data_type,
                    CASE 
                        WHEN kcu.column_name IS NOT NULL THEN true 
                        ELSE false 
                    END as is_fk
                FROM information_schema.columns c
                LEFT JOIN information_schema.key_column_usage kcu 
                    ON c.table_name = kcu.table_name 
                    AND c.column_name = kcu.column_name 
                    AND kcu.constraint_name IN (
                        SELECT constraint_name 
                        FROM information_schema.table_constraints 
                        WHERE constraint_type = 'FOREIGN KEY'
                    )
                WHERE c.table_schema = 'public'
                ORDER BY c.table_name, c.ordinal_position;
            """)
            rows = cur.fetchall()
            
            schema = {}
            for row in rows:
                table = row['table_name']
                if table not in schema:
                    schema[table] = []
                schema[table].append({
                    "column": row['column_name'],
                    "type": row['data_type'],
                    "fk": row['is_fk']
                })
            
            for table, columns in schema.items():
                cols_str = ", ".join([f"{c['column']} ({c['type']}{', FK' if c['fk'] else ''})" for c in columns])
                schema_texts.append({
                    "table_name": table,
                    "text": f"Table: {table}. Columns: {cols_str}"
                })
    finally:
        conn.close()
    return schema_texts

FEW_SHOT_EXAMPLES = [
    # Simple (1 table)
    {"question": "Cho tôi danh sách các bệnh nhân", "sql": "SELECT * FROM Patients;"},
    {"question": "Có bao nhiêu bác sĩ trong bệnh viện?", "sql": "SELECT COUNT(*) FROM Doctors;"},
    {"question": "Lấy thông tin của bệnh nhân tên John", "sql": "SELECT * FROM Patients WHERE first_name = 'John';"},
    {"question": "Danh sách các khoa trong bệnh viện", "sql": "SELECT * FROM Departments;"},
    {"question": "Hiển thị các loại phòng bệnh", "sql": "SELECT * FROM Room_Types;"},
    
    # Aggregate (COUNT/SUM/AVG)
    {"question": "Tổng số lượng thuốc trong kho là bao nhiêu?", "sql": "SELECT SUM(quantity_in_stock) FROM Medicine;"},
    {"question": "Tính giá trung bình của các loại thuốc", "sql": "SELECT AVG(price) FROM Medicine;"},
    {"question": "Liệt kê số lượng giường của từng loại phòng", "sql": "SELECT Room_Types.type_name, COUNT(Rooms.room_id) FROM Room_Types JOIN Rooms ON Room_Types.room_type_id = Rooms.room_type_id GROUP BY Room_Types.type_name;"},
    {"question": "Doanh thu tổng cộng từ các hóa đơn đã thanh toán", "sql": "SELECT SUM(total_amount) FROM Billing WHERE status = 'Paid';"},
    {"question": "Trung bình một bác sĩ có phí khám là bao nhiêu?", "sql": "SELECT AVG(consultation_fee) FROM Doctors;"},

    # Join 2 tables
    {"question": "Bệnh nhân tên Alice đang nằm phòng nào?", "sql": "SELECT Patients.first_name, Patients.last_name, Rooms.room_number FROM Patients JOIN Room_Assignments ON Patients.patient_id = Room_Assignments.patient_id JOIN Rooms ON Room_Assignments.room_id = Rooms.room_id WHERE Patients.first_name = 'Alice';"},
    {"question": "Liệt kê danh sách các bác sĩ và khoa của họ", "sql": "SELECT Doctors.first_name, Doctors.last_name, Departments.department_name FROM Doctors JOIN Doctor_Department ON Doctors.doctor_id = Doctor_Department.doctor_id JOIN Departments ON Doctor_Department.department_id = Departments.department_id;"},
    {"question": "Cho tôi biết lịch hẹn của bác sĩ Bob", "sql": "SELECT Appointments.* FROM Appointments JOIN Doctors ON Appointments.doctor_id = Doctors.doctor_id WHERE Doctors.first_name = 'Bob';"},
    {"question": "Hiển thị lịch sử khám của bệnh nhân mang mã số 1", "sql": "SELECT Medical_Records.* FROM Medical_Records WHERE patient_id = 1;"},
    {"question": "Nhân viên vệ sinh nào đang phụ trách phòng 101?", "sql": "SELECT Staff.first_name, Staff.last_name FROM Staff JOIN Cleaning_Service ON Staff.staff_id = Cleaning_Service.staff_id JOIN Rooms ON Cleaning_Service.room_id = Rooms.room_id WHERE Rooms.room_number = '101';"},

    # Join 3+ tables
    {"question": "Danh sách bệnh nhân, bác sĩ khám và loại thuốc được kê", "sql": "SELECT Patients.first_name AS patient_name, Doctors.first_name AS doctor_name, Medicine.medicine_name FROM Medical_Records JOIN Patients ON Medical_Records.patient_id = Patients.patient_id JOIN Doctors ON Medical_Records.doctor_id = Doctors.doctor_id JOIN Medical_Records_Medicine ON Medical_Records.record_id = Medical_Records_Medicine.record_id JOIN Medicine ON Medical_Records_Medicine.medicine_id = Medicine.medicine_id;"},
    {"question": "Hóa đơn của bệnh nhân tên Charlie do bác sĩ nào phụ trách?", "sql": "SELECT Billing.total_amount, Doctors.first_name, Doctors.last_name FROM Billing JOIN Appointments ON Billing.appointment_id = Appointments.appointment_id JOIN Doctors ON Appointments.doctor_id = Doctors.doctor_id JOIN Patients ON Appointments.patient_id = Patients.patient_id WHERE Patients.first_name = 'Charlie';"},
    
    # Advanced Join patterns (Anti-hallucination)
    {"question": "Tổng số tiền mà các bác sĩ đã kiếm được từ hóa đơn là bao nhiêu?", "sql": "SELECT d.doctor_id, d.first_name, SUM(b.total_amount) AS total_earned FROM doctors d JOIN appointments a ON d.doctor_id = a.doctor_id JOIN billing b ON a.appointment_id = b.appointment_id GROUP BY d.doctor_id, d.first_name;"},
    {"question": "Danh sách bác sĩ thuộc khoa Cấp cứu", "sql": "SELECT d.doctor_id, d.first_name, d.last_name FROM doctors d JOIN doctor_department dd ON d.doctor_id = dd.doctor_id JOIN departments dep ON dd.department_id = dep.department_id WHERE dep.department_name = 'Emergency';"},
    {"question": "Lấy tất cả bệnh nhân và tổng số hóa đơn chưa thanh toán của họ", "sql": "SELECT p.patient_id, p.first_name, COUNT(b.bill_id) AS unpaid_bills FROM patients p LEFT JOIN billing b ON p.patient_id = b.patient_id AND b.payment_status = 'Pending' GROUP BY p.patient_id, p.first_name;"},

    # CTE Queries (WITH ... SELECT)
    {"question": "Lấy ra 3 khoa có số lượng bác sĩ đông nhất", "sql": "WITH DeptCounts AS (SELECT department_id, COUNT(doctor_id) AS doc_count FROM Doctor_Department GROUP BY department_id) SELECT Departments.department_name, DeptCounts.doc_count FROM Departments JOIN DeptCounts ON Departments.department_id = DeptCounts.department_id ORDER BY DeptCounts.doc_count DESC LIMIT 3;"},
    {"question": "Top 3 khoa có doanh thu cao nhất theo từng tháng", "sql": "WITH MonthlyRevenue AS (SELECT Appointments.department_id, EXTRACT(MONTH FROM Billing.billing_date) AS month, SUM(Billing.total_amount) AS revenue FROM Billing JOIN Appointments ON Billing.appointment_id = Appointments.appointment_id WHERE Billing.status = 'Paid' GROUP BY Appointments.department_id, EXTRACT(MONTH FROM Billing.billing_date)) SELECT Departments.department_name, MonthlyRevenue.month, MonthlyRevenue.revenue FROM MonthlyRevenue JOIN Departments ON MonthlyRevenue.department_id = Departments.department_id ORDER BY MonthlyRevenue.revenue DESC LIMIT 3;"},
    {"question": "Tìm những bệnh nhân có nhiều hơn 2 cuộc hẹn", "sql": "WITH ApptCounts AS (SELECT patient_id, COUNT(*) AS count FROM Appointments GROUP BY patient_id) SELECT Patients.first_name, Patients.last_name, ApptCounts.count FROM Patients JOIN ApptCounts ON Patients.patient_id = ApptCounts.patient_id WHERE ApptCounts.count > 2;"},
    
    # Revenue/Billing to Departments mapping
    {"question": "top 3 danh sách khoa theo doanh thu", "sql": "SELECT d.department_name, SUM(b.total_amount) AS total_revenue FROM Billing b JOIN Appointments a ON b.appointment_id = a.appointment_id JOIN Doctor_Department dd ON a.doctor_id = dd.doctor_id JOIN Departments d ON dd.department_id = d.department_id GROUP BY d.department_name ORDER BY total_revenue DESC LIMIT 3;"}
]

def build():
    print("Fetching schema...")
    schemas = get_db_schema()
    print(f"Got {len(schemas)} tables.")
    
    print("Embedding schemas...")
    schema_texts = [s["text"] for s in schemas]
    # embed-multilingual-v3.0 requires input_type for V3 models
    res_schema = co.embed(
        texts=schema_texts,
        model="embed-multilingual-v3.0",
        input_type="search_document",
        embedding_types=["float"]
    )
    for i, s in enumerate(schemas):
        s["embedding"] = res_schema.embeddings.float_[i]
        
    print("Embedding few-shot examples...")
    example_texts = [e["question"] for e in FEW_SHOT_EXAMPLES]
    res_examples = co.embed(
        texts=example_texts,
        model="embed-multilingual-v3.0",
        input_type="search_document",
        embedding_types=["float"]
    )
    for i, e in enumerate(FEW_SHOT_EXAMPLES):
        e["embedding"] = res_examples.embeddings.float_[i]
        
    # Save to disk
    with open("corpus_schema.json", "w", encoding="utf-8") as f:
        json.dump(schemas, f, ensure_ascii=False)
    with open("corpus_examples.json", "w", encoding="utf-8") as f:
        json.dump(FEW_SHOT_EXAMPLES, f, ensure_ascii=False)
        
    print(f"Saved {len(schemas)} schema vectors and {len(FEW_SHOT_EXAMPLES)} few-shot vectors.")

if __name__ == "__main__":
    build()
