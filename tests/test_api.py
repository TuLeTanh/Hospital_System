import requests
import json

url = "http://localhost:8000/api/execute-sql"

def run_test(name, sql):
    print(f"--- {name} ---")
    print(f"SQL: {sql}")
    try:
        res = requests.post(url, json={"sql": sql})
        print(f"Status Code: {res.status_code}")
        try:
            print(f"Response: {json.dumps(res.json(), indent=2, ensure_ascii=False)[:300]}...\n")
        except:
            print(f"Response: {res.text}\n")
    except Exception as e:
        print(f"Error: {e}\n")

run_test("Case 1: OK", "SELECT * FROM Patients LIMIT 5;")
run_test("Case 2: Multi-statement", "SELECT * FROM Patients; DROP TABLE Patients;")
run_test("Case 3: Non-SELECT", "DELETE FROM Patients WHERE patient_id = 1")
run_test("Case 5: Syntax Error", "SELECT * FROM Patiens")
