import os
import psycopg2
from dotenv import load_dotenv

load_dotenv()

DB_HOST = os.getenv("DB_HOST", "localhost")
DB_PORT = os.getenv("DB_PORT", "5432")
DB_USER = os.getenv("DB_USER", "postgres")
DB_PASSWORD = os.getenv("DB_PASSWORD", "")
DB_NAME = os.getenv("DB_NAME", "hospital")

def run():
    print("Connecting to the database...")
    try:
        conn = psycopg2.connect(
            host=DB_HOST,
            port=DB_PORT,
            user=DB_USER,
            password=DB_PASSWORD,
            dbname=DB_NAME
        )
        conn.autocommit = True
        cur = conn.cursor()
    except Exception as e:
        print(f"Error connecting: {e}")
        return

    print("\n--- 1. Re-running schema.sql ---")
    # Read schema.sql
    with open('database/schema.sql', 'r', encoding='utf-8') as f:
        schema_sql = f.read()

    # Drop schema public and recreate for a clean DB
    print("Dropping existing tables...")
    cur.execute("DROP SCHEMA public CASCADE; CREATE SCHEMA public;")
    print("Executing schema.sql...")
    try:
        cur.execute(schema_sql)
        print("schema.sql executed successfully.")
    except Exception as e:
        print(f"Error executing schema: {e}")
        return

    print("\n--- 2. Running generate_fake_data.py ---")
    import sys
    sys.path.append('database')
    import generate_fake_data
    generate_fake_data.main()

    print("\n--- 3. Testing trg_check_room_capacity ---")
    try:
        # Get a room with capacity = 2
        cur.execute("SELECT room_id, capacity FROM Rooms WHERE capacity > 0 LIMIT 1")
        room_row = cur.fetchone()
        if room_row:
            room_id = room_row[0]
            capacity = room_row[1]
            print(f"Testing on room {room_id} with capacity {capacity}...")
            
            # Insert people up to capacity
            for i in range(capacity):
                cur.execute("INSERT INTO Room_Assignments (room_id, assignment_date, end_date) VALUES (%s, NOW(), NULL)", (room_id,))
            
            print(f"Successfully inserted {capacity} assignments (Room is full).")
            
            # Insert one more to trigger exception
            print("Attempting to insert one more assignment to exceed capacity...")
            try:
                cur.execute("INSERT INTO Room_Assignments (room_id, assignment_date, end_date) VALUES (%s, NOW(), NULL)", (room_id,))
                print("FAIL: The trigger did not raise an exception!")
            except psycopg2.errors.RaiseException as e:
                print(f"SUCCESS: Trigger raised exception as expected: {e}")
    except Exception as e:
        print(f"Error during capacity test: {e}")

    print("\n--- 4. Running test_queries.sql ---")
    with open('database/test_queries.sql', 'r', encoding='utf-8') as f:
        test_sql = f.read()
    
    # Split queries by semicolon to execute individually
    queries = [q.strip() for q in test_sql.split(';') if q.strip()]
    
    for i, query in enumerate(queries):
        if not query.upper().startswith("SELECT"):
            continue
        print(f"\nQuery {i+1}:\n{query}")
        try:
            cur.execute(query)
            colnames = [desc[0] for desc in cur.description]
            rows = cur.fetchall()
            
            print("-" * 50)
            print(" | ".join(colnames))
            print("-" * 50)
            for row in rows:
                print(" | ".join(str(val) for val in row))
            print("-" * 50)
        except Exception as e:
            print(f"Error running query: {e}")

    cur.close()
    conn.close()
    print("\nDone.")

if __name__ == "__main__":
    run()
