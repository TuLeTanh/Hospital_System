import os
import psycopg2
from psycopg2.extras import RealDictCursor
from fastapi import FastAPI, HTTPException, Query
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
import sqlparse
from dotenv import load_dotenv

load_dotenv()

app = FastAPI()

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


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

class ChatRequest(BaseModel):
    question: str

def has_dml(node):
    if getattr(node, 'ttype', None) in (sqlparse.tokens.DML, sqlparse.tokens.DDL):
        # We only allow SELECT and WITH
        if node.value.upper() not in ('SELECT', 'WITH'):
            return True
    if hasattr(node, 'tokens'):
        for child in node.tokens:
            if has_dml(child):
                return True
    return False

def validate_sql(sql: str) -> str:
    raw_statements = sqlparse.split(sql)
    statements = [s for s in raw_statements if s.strip()]
    
    if len(statements) != 1:
        raise HTTPException(status_code=400, detail="Only a single SQL statement is allowed.")
    
    stmt = sqlparse.parse(statements[0])[0]
    
    # Check for valid start
    first_token = stmt.token_first()
    if not first_token or first_token.value.upper() not in ('SELECT', 'WITH'):
        raise HTTPException(status_code=400, detail="Only SELECT or WITH statements are allowed.")
        
    # Check recursively for any DML/DDL that is not SELECT or WITH
    if has_dml(stmt):
         raise HTTPException(status_code=400, detail="DML/DDL statements (INSERT, UPDATE, DELETE, etc.) are not allowed, even inside CTEs.")
         
    return statements[0]

@app.post("/api/execute-sql")
def execute_sql(request: SQLExecutionRequest):
    sql = request.sql.strip()
    valid_sql = validate_sql(sql)
    
    conn = get_db_connection(readonly=True)
    try:
        with conn.cursor(cursor_factory=RealDictCursor) as cur:
            cur.execute("SET statement_timeout = 5000;")
            cur.execute(valid_sql)
            rows = cur.fetchall()
            columns = [desc[0] for desc in cur.description] if cur.description else []
            return {
                "columns": columns,
                "rows": rows,
                "row_count": len(rows),
                "sql": valid_sql
            }
    except psycopg2.Error as e:
        conn.rollback()
        raise HTTPException(status_code=400, detail=str(e))
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
    finally:
        conn.close()

@app.post("/api/chat")
def chat(request: ChatRequest):
    try:
        from .rag import retrieve_context, generate_sql
    except ImportError:
        import sys
        sys.path.append(os.path.dirname(__file__))
        from rag import retrieve_context, generate_sql
        
    try:
        top_schemas, top_examples = retrieve_context(request.question)
        raw_sql = generate_sql(request.question, top_schemas, top_examples)
        
        try:
            valid_sql = validate_sql(raw_sql)
        except HTTPException as he:
            return {
                "question": request.question,
                "retrieved_tables": [s["table_name"] for s in top_schemas],
                "generated_sql": raw_sql,
                "error": f"Validation Error: {he.detail}"
            }
            
        conn = get_db_connection(readonly=True)
        try:
            with conn.cursor(cursor_factory=RealDictCursor) as cur:
                cur.execute("SET statement_timeout = 5000;")
                cur.execute(valid_sql)
                rows = cur.fetchall()
                columns = [desc[0] for desc in cur.description] if cur.description else []
                return {
                    "question": request.question,
                    "retrieved_tables": [s["table_name"] for s in top_schemas],
                    "generated_sql": valid_sql,
                    "columns": columns,
                    "rows": rows,
                    "error": None
                }
        except psycopg2.Error as e:
            conn.rollback()
            return {
                "question": request.question,
                "retrieved_tables": [s["table_name"] for s in top_schemas],
                "generated_sql": valid_sql,
                "error": f"Database Error: {str(e)}"
            }
        finally:
            conn.close()
    except Exception as e:
        if "cohere" in str(type(e)).lower():
            return {
                "question": request.question,
                "error": f"Cohere API Error: {str(e)}"
            }
        return {
            "question": request.question,
            "error": f"Internal Server Error: {str(e)}"
        }
