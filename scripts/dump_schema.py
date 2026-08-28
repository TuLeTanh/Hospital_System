import psycopg2, json

DB_USER = 'postgres'
DB_PASS = 'postgres'

try:
    conn = psycopg2.connect(dbname='hospital', user=DB_USER, password=DB_PASS, host='localhost')
    cur = conn.cursor()
    
    schema_info = {}
    
    # Get tables
    cur.execute("""
        SELECT table_name 
        FROM information_schema.tables 
        WHERE table_schema = 'public' AND table_type = 'BASE TABLE'
        ORDER BY table_name;
    """)
    tables = [r[0] for r in cur.fetchall()]
    
    for t in tables:
        schema_info[t] = {'columns': [], 'pks': [], 'fks': []}
        
        # Get columns
        cur.execute(f"""
            SELECT column_name, data_type, is_nullable
            FROM information_schema.columns 
            WHERE table_schema = 'public' AND table_name = '{t}'
            ORDER BY ordinal_position;
        """)
        for r in cur.fetchall():
            schema_info[t]['columns'].append({'name': r[0], 'type': r[1], 'nullable': r[2]})
            
        # Get PKs
        cur.execute(f"""
            SELECT a.attname
            FROM   pg_index i
            JOIN   pg_attribute a ON a.attrelid = i.indrelid
                                 AND a.attnum = ANY(i.indkey)
            WHERE  i.indrelid = '{t}'::regclass
            AND    i.indisprimary;
        """)
        schema_info[t]['pks'] = [r[0] for r in cur.fetchall()]
        
        # Get FKs
        cur.execute(f"""
            SELECT
                kcu.column_name,
                ccu.table_name AS foreign_table_name,
                ccu.column_name AS foreign_column_name
            FROM 
                information_schema.table_constraints AS tc 
                JOIN information_schema.key_column_usage AS kcu
                  ON tc.constraint_name = kcu.constraint_name
                  AND tc.table_schema = kcu.table_schema
                JOIN information_schema.constraint_column_usage AS ccu
                  ON ccu.constraint_name = tc.constraint_name
                  AND ccu.table_schema = tc.table_schema
            WHERE tc.constraint_type = 'FOREIGN KEY' AND tc.table_name='{t}';
        """)
        for r in cur.fetchall():
            schema_info[t]['fks'].append({'column': r[0], 'ref_table': r[1], 'ref_column': r[2]})
            
    with open('docs/schema_dump.json', 'w') as f:
        json.dump(schema_info, f, indent=2)
    print('Schema dumped to docs/schema_dump.json')
except Exception as e:
    print('Error:', e)
