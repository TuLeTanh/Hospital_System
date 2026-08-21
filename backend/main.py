import os
import psycopg2
from psycopg2.extras import RealDictCursor
from fastapi import FastAPI, HTTPException, Query
from pydantic import BaseModel
import sqlparse
from dotenv import load_dotenv

load_dotenv()

app = FastAPI()

# Database connection details
DB_HOST = os.environ.get("DB_HOST", "localhost")
DB_PORT = os.environ.get("DB_PORT", "5432")
DB_NAME = os.environ.get("DB_NAME", "hospital")
DB_USER = os.environ.get("DB_USER", "postgres")
DB_PASSWORD = os.environ.get("DB_PASSWORD", "postgres")

DB_USER_READONLY = os.environ.get("DB_USER_READONLY", "hospital_api_readonly")
DB_PASSWORD_READONLY = os.environ.get("DB_PASSWORD_READONLY", "readonly_pass")

def get_db_connection(readonly=False):
    try:
        if readonly:
            conn = psycopg2.connect(
                host=DB_HOST,
                port=DB_PORT,
                database=DB_NAME,
                user=DB_USER_READONLY,
                password=DB_PASSWORD_READONLY
            )
        else:
            conn = psycopg2.connect(
                host=DB_HOST,
                port=DB_PORT,
                database=DB_NAME,
                user=DB_USER,
                password=DB_PASSWORD
            )
        return conn
    except psycopg2.Error as e:
        raise HTTPException(status_code=500, detail=f"Database connection error: {e}")

@app.get("/api/schema")
def get_schema():
    conn = get_db_connection(readonly=True)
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
                    "column_name": row['column_name'],
                    "data_type": row['data_type'],
                    "is_fk": row['is_fk']
                })
            
            return schema
    finally:
        conn.close()

@app.get("/api/tables/{table_name}")
def get_table_data(
    table_name: str, 
    page: int = Query(1, ge=1), 
    page_size: int = Query(20, ge=1, le=100)
):
    conn = get_db_connection(readonly=True)
    try:
        with conn.cursor() as cur:
            # Whitelist table name
            cur.execute("SELECT table_name FROM information_schema.tables WHERE table_schema = 'public'")
            valid_tables = [row[0] for row in cur.fetchall()]
            
            if table_name not in valid_tables:
                raise HTTPException(status_code=400, detail=f"Invalid table name: {table_name}")
            
            # Get total count
            cur.execute(f'SELECT COUNT(*) FROM "{table_name}"')
            total = cur.fetchone()[0]
            
            # Get data
            offset = (page - 1) * page_size
            with conn.cursor(cursor_factory=RealDictCursor) as dict_cur:
                dict_cur.execute(f'SELECT * FROM "{table_name}" LIMIT %s OFFSET %s', (page_size, offset))
                rows = dict_cur.fetchall()
            
            return {
                "total": total,
                "rows": rows
            }
    finally:
        conn.close()

class SQLExecutionRequest(BaseModel):
    sql: str

@app.post("/api/execute-sql")
def execute_sql(request: SQLExecutionRequest):
    sql = request.sql.strip()
    
    # 1. Validate bằng sqlparse
    raw_statements = sqlparse.split(sql)
    # Lọc bỏ phần tử rỗng hoặc chỉ chứa whitespace (để xử lý dấu ; ở cuối câu)
    statements = [s for s in raw_statements if s.strip()]
    
    if len(statements) != 1:
        raise HTTPException(status_code=400, detail="Only a single SQL statement is allowed.")
    
    stmt = sqlparse.parse(statements[0])[0]
    
    # TODO Tuần 4: xử lý CTE nếu LLM sinh WITH-SELECT
    if stmt.get_type().upper() != 'SELECT':
        raise HTTPException(status_code=400, detail="Only SELECT statements are allowed.")
    
    # 2. Execute bằng role hospital_api_readonly
    conn = get_db_connection(readonly=True)
    try:
        with conn.cursor(cursor_factory=RealDictCursor) as cur:
            # 3. Set statement_timeout ngắn (5 giây)
            cur.execute("SET statement_timeout = 5000;")
            
            cur.execute(statements[0])
            rows = cur.fetchall()
            
            columns = [desc[0] for desc in cur.description] if cur.description else []
            
            return {
                "columns": columns,
                "rows": rows,
                "row_count": len(rows),
                "sql": statements[0]
            }
    except psycopg2.Error as e:
        # Bắt lỗi Postgres và trả về nguyên văn
        conn.rollback()
        raise HTTPException(status_code=400, detail=str(e))
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
    finally:
        conn.close()
