import psycopg2, os
from dotenv import load_dotenv
load_dotenv()
conn = psycopg2.connect(host=os.environ.get("DB_HOST","localhost"), database=os.environ.get("DB_NAME","hospital"), user=os.environ.get("DB_USER_READONLY","hospital_api_readonly"), password=os.environ.get("DB_PASSWORD_READONLY","readonly_pass"))
cur = conn.cursor()
cur.execute("SELECT table_name, column_name, data_type FROM information_schema.columns WHERE table_name IN ('billing','prescription','pharmacy');")
for r in cur.fetchall(): print(r)
