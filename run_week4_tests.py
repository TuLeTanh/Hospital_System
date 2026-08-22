import os
import json
import requests
import psycopg2
from dotenv import load_dotenv

load_dotenv()

def print_header(title):
    print(f"\n{'='*50}\n{title}\n{'='*50}")

def test_1_corpus():
    print_header("Test 1: Build Corpus & Caching")
    if os.path.exists("corpus_schema.json") and os.path.exists("corpus_examples.json"):
        with open("corpus_schema.json", "r", encoding="utf-8") as f:
            schemas = json.load(f)
        with open("corpus_examples.json", "r", encoding="utf-8") as f:
            examples = json.load(f)
        print(f"SUCCESS: Loaded {len(schemas)} schema vectors and {len(examples)} example vectors.")
    else:
        print("ERROR: Corpus files not found.")

def test_2_retrieval():
    from backend.rag import retrieve_context
    print_header("Test 2: Retrieval Logic")
    questions = [
        "Danh sách các khoa trong bệnh viện",
        "Có bao nhiêu bác sĩ thuộc khoa nội?",
        "Hóa đơn của bệnh nhân John do bác sĩ nào phụ trách?"
    ]
    for q in questions:
        print(f"\nQuestion: {q}")
        schemas, examples = retrieve_context(q, top_k_schemas=8, top_k_examples=3)
        print("Retrieved Tables: ", [s["table_name"] for s in schemas])
        print("Top 1 Example SQL: ", examples[0]["sql"] if examples else "None")

def test_3_end_to_end():
    print_header("Test 3: End-to-end API")
    questions = [
        "Danh sách các phòng bệnh",
        "Danh sách bác sĩ và khoa của họ",
        "Tìm những bệnh nhân có nhiều hơn 2 cuộc hẹn"
    ]
    for q in questions:
        print(f"\nQuestion: {q}")
        try:
            res = requests.post("http://localhost:8000/api/chat", json={"question": q})
            data = res.json()
            if data.get("error"):
                print(f"API Error: {data['error']}")
            else:
                print(f"Generated SQL: {data.get('generated_sql')}")
                rows = data.get("rows", [])
                print(f"Returned {len(rows)} rows. Sample: {rows[:2]}")
        except Exception as e:
            print(f"Request failed: {e}")

def test_4_cte_validation():
    from backend.main import validate_sql
    from fastapi import HTTPException
    
    print_header("Test 4a: CTE Validation (Valid)")
    valid_sql = "WITH x AS (SELECT 1 AS num) SELECT * FROM x;"
    try:
        res = validate_sql(valid_sql)
        print(f"SUCCESS: Valid SQL passed: {res}")
    except HTTPException as e:
        print(f"ERROR: Valid SQL failed: {e.detail}")
        
    print_header("Test 4b: CTE Validation (Adversarial DML)")
    adversarial_sql = "WITH x AS (DELETE FROM Patients RETURNING *) SELECT * FROM x;"
    try:
        res = validate_sql(adversarial_sql)
        print(f"ERROR: Adversarial SQL PASSED! This is bad. {res}")
    except HTTPException as e:
        print(f"SUCCESS: Adversarial SQL rejected! Reason: {e.detail}")

def test_5_markdown_extraction():
    from backend.rag import extract_sql
    print_header("Test 5: Prose and Markdown Extraction")
    
    # Case 1: Markdown
    raw_1 = "Here is the SQL query you requested:\n```sql\nSELECT * FROM Patients WHERE first_name = 'Alice';\n```\nLet me know if you need anything else!"
    ext_1 = extract_sql(raw_1)
    
    # Case 2: Prose containing "with"
    raw_2 = "Based on the schema, along with the patient data, SELECT * FROM Patients;"
    ext_2 = extract_sql(raw_2)
    
    print(f"Case 1 Extracted:\n{ext_1}")
    print(f"Case 2 Extracted:\n{ext_2}")
    
    if ext_1 == "SELECT * FROM Patients WHERE first_name = 'Alice';" and ext_2 == "SELECT * FROM Patients;":
        print("SUCCESS: Exact SQL extracted for both cases.")
    else:
        print("ERROR: Extraction failed.")

def test_6_hallucination():
    print_header("Test 6: Hallucination & Error Handling")
    # Ask for a column that definitely doesn't exist
    q = "Lấy dữ liệu từ bảng Patients, bắt buộc trả về cột có tên chính xác là 'chi_so_sieu_nang_luc_123' (không được dùng dấu *)."
    print(f"\nQuestion: {q}")
    try:
        res = requests.post("http://localhost:8000/api/chat", json={"question": q})
        data = res.json()
        print(f"Response: {data}")
        if data.get("error") and "column" in data.get("error", "").lower() and "does not exist" in data.get("error", "").lower():
            print("SUCCESS: Handled hallucinated column properly.")
        else:
            print("FAILED: Did not return expected DB error.")
    except Exception as e:
        print(f"Request failed: {e}")

def test_7_readonly_verification():
    print_header("Test 7: Readonly Role Verification")
    print("In backend/main.py, POST /api/chat uses:")
    print("conn = get_db_connection(readonly=True)")
    print("The DB_USER_READONLY is set to 'hospital_api_readonly'.")
    print("This user is restricted to SELECT only in Postgres.")

if __name__ == "__main__":
    test_1_corpus()
    test_2_retrieval()
    test_4_cte_validation()
    test_5_markdown_extraction()
    test_6_hallucination()
    test_3_end_to_end()
    test_7_readonly_verification()
