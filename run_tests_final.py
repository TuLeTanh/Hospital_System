import requests
import psycopg2
import time
from dotenv import load_dotenv
import os
import json

load_dotenv()

DB_HOST = os.getenv("DB_HOST", "localhost")
DB_PORT = os.getenv("DB_PORT", "5432")
DB_USER = os.getenv("DB_USER", "postgres")
DB_PASSWORD = os.getenv("DB_PASSWORD", "")
DB_NAME = os.getenv("DB_NAME", "hospital")

def test_injection():
    print("\n--- 2. Test injection trên /api/tables/{table_name} ---")
    url = "http://localhost:8000/api/tables/Patients%3B%20DROP%20TABLE%20Patients%3B--"
    try:
        res = requests.get(url)
        print(f"Status Code: {res.status_code}")
        print(f"Response Body: {res.text}")
    except Exception as e:
        print(f"Error calling API: {e}")

    print("\nChecking if Patients table is still intact...")
    try:
        conn = psycopg2.connect(
            host=DB_HOST,
            port=DB_PORT,
            user=DB_USER,
            password=DB_PASSWORD,
            dbname=DB_NAME
        )
        cur = conn.cursor()
        cur.execute("SELECT COUNT(*) FROM Patients;")
        count = cur.fetchone()[0]
        print(f"SUCCESS: Patients table exists and has {count} rows.")
        cur.close()
        conn.close()
    except Exception as e:
        print(f"Error checking Patients table: {e}")

def test_leak():
    print("\n--- 3. Test connection leak trên /api/execute-sql ---")
    for i in range(20):
        try:
            res = requests.post("http://localhost:8000/api/execute-sql", json={"sql": "SELECT 1;"})
            if res.status_code != 200:
                print(f"Request {i+1} failed: {res.text}")
        except Exception as e:
            pass # ignore print to avoid spam
    
    print("Sent 20 requests. Checking connection count...")
    try:
        conn = psycopg2.connect(
            host=DB_HOST,
            port=DB_PORT,
            user=DB_USER,
            password=DB_PASSWORD,
            dbname=DB_NAME
        )
        cur = conn.cursor()
        cur.execute("SELECT count(*) FROM pg_stat_activity WHERE usename = 'hospital_api_readonly';")
        count = cur.fetchone()[0]
        print(f"Connection count for 'hospital_api_readonly': {count}")
        cur.close()
        conn.close()
    except Exception as e:
        print(f"Error checking pg_stat_activity: {e}")

def test_validation():
    print("\n--- 4. Chạy lại 5 test case gốc ---")
    cases = [
        {"name": "Case 1: OK", "sql": "SELECT * FROM Doctors;"},
        {"name": "Case 2: Multi-statement", "sql": "SELECT 1; SELECT 2;"},
        {"name": "Case 3: Non-SELECT", "sql": "UPDATE Patients SET first_name='A';"},
        {"name": "Case 4: DELETE", "sql": "DELETE FROM Patients;"},
        {"name": "Case 5: Syntax Error", "sql": "SELECT * FRM Patients;"}
    ]
    
    for case in cases:
        try:
            res = requests.post("http://localhost:8000/api/execute-sql", json={"sql": case["sql"]})
            print(f"{case['name']}")
            print(f"  Status: {res.status_code}")
            try:
                # Truncate response rows for readability if it's successful
                data = res.json()
                if "rows" in data:
                    data["rows"] = data["rows"][:2]
                    data["_note"] = "truncated for log"
                print(f"  Response: {json.dumps(data)}")
            except:
                print(f"  Response: {res.text}")
        except Exception as e:
            print(f"{case['name']} - Exception: {e}")

if __name__ == '__main__':
    test_injection()
    test_leak()
    test_validation()
