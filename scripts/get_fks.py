import psycopg2, os

DB_USER = 'postgres'
DB_PASS = 'postgres'

conn = psycopg2.connect(dbname='hospital', user=DB_USER, password=DB_PASS, host='localhost')
cur = conn.cursor()

# Get all FKs
cur.execute("""
    SELECT
        tc.table_name AS child_table,
        kcu.column_name AS child_column,
        ccu.table_name AS parent_table,
        ccu.column_name AS parent_column
    FROM 
        information_schema.table_constraints AS tc 
        JOIN information_schema.key_column_usage AS kcu
          ON tc.constraint_name = kcu.constraint_name
          AND tc.table_schema = kcu.table_schema
        JOIN information_schema.constraint_column_usage AS ccu
          ON ccu.constraint_name = tc.constraint_name
          AND ccu.table_schema = tc.table_schema
    WHERE tc.constraint_type = 'FOREIGN KEY';
""")
fks = cur.fetchall()

with open('docs/fk_table.md', 'w', encoding='utf-8') as f:
    f.write("# Foreign Key Relationships\n\n")
    f.write('| Bảng con (Child) | Cột FK | Bảng cha (Parent) | Nullable? (0 hay 1) | Unique/PK? (1 hay n) | Bản số (Parent) | Bản số (Child) |\n')
    f.write('|---|---|---|---|---|---|---|\n')

    for child_table, child_col, parent_table, parent_col in fks:
        cur.execute(f"""
            SELECT is_nullable 
            FROM information_schema.columns 
            WHERE table_schema='public' 
            AND table_name='{child_table}' 
            AND column_name='{child_col}'
        """)
        is_nullable = cur.fetchone()[0] == 'YES'
        
        cur.execute(f"""
            SELECT tc.constraint_type, count(kcu.column_name) as col_count
            FROM information_schema.table_constraints tc
            JOIN information_schema.key_column_usage kcu
              ON tc.constraint_name = kcu.constraint_name
            WHERE tc.table_name = '{child_table}' 
            AND tc.constraint_type IN ('UNIQUE', 'PRIMARY KEY')
            AND EXISTS (
                SELECT 1 FROM information_schema.key_column_usage kcu2
                WHERE kcu2.constraint_name = tc.constraint_name
                AND kcu2.column_name = '{child_col}'
            )
            GROUP BY tc.constraint_type, tc.constraint_name
        """)
        unique_constraints = cur.fetchall()
        
        is_unique = any(count == 1 for ctype, count in unique_constraints)
        
        null_str = 'NULL' if is_nullable else 'NOT NULL'
        unique_str = 'UNIQUE/PK' if is_unique else 'NONE'
        
        child_card = '0,1' if is_nullable else '1,1'
        parent_card = '0,1' if is_unique else '0,n'
        
        f.write(f'| {child_table} | {child_col} | {parent_table} | {null_str} | {unique_str} | {parent_card} | {child_card} |\n')

conn.close()
