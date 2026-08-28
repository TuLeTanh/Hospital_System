import json
import urllib.request
import zlib
import base64
import os

# 1. Read schema_dump.json
with open('docs/schema_dump.json', 'r', encoding='utf-8') as f:
    schema = json.load(f)

# Read the FK relationships and cardinality
# We know the specific cardinalities from our previous check:
fk_cards = {
    ('doctor_department', 'doctor_id'): ('1,1', '0,n'),
    ('doctor_department', 'department_id'): ('1,1', '0,n'),
    ('departments', 'head_doctor_id'): ('0,1', '0,n'),
    ('appointments', 'patient_id'): ('1,1', '0,n'),
    ('appointments', 'doctor_id'): ('0,1', '0,n'),
    ('medical_records', 'patient_id'): ('1,1', '0,n'),
    ('medical_records', 'doctor_id'): ('0,1', '0,n'),
    ('medical_records', 'appointment_id'): ('0,1', '0,n'),
    ('billing', 'patient_id'): ('1,1', '0,n'),
    ('billing', 'appointment_id'): ('0,1', '0,n'),
    ('staff', 'department_id'): ('0,1', '0,n'),
    ('nurses', 'staff_id'): ('1,1', '0,n'),
    ('workers', 'staff_id'): ('0,1', '0,n'),
    ('pharmacy', 'medicine_id'): ('0,1', '0,n'),
    ('pharmacy', 'patient_id'): ('0,1', '0,n'),
    ('rooms', 'room_type_id'): ('0,1', '0,n'),
    ('room_assignments', 'room_id'): ('0,1', '0,n'),
    ('room_assignments', 'staff_id'): ('0,1', '0,n'),
    ('room_assignments', 'patient_id'): ('0,1', '0,n'),
    ('cleaning_service', 'room_id'): ('0,1', '0,n'),
    ('cleaning_service', 'staff_id'): ('0,1', '0,n'),
    ('prescription', 'patient_id'): ('1,1', '0,n'),
    ('prescription', 'doctor_id'): ('1,1', '0,n'),
    ('ambulance', 'driver_id'): ('0,1', '0,n'),
    ('ambulance_log', 'ambulance_id'): ('0,1', '0,n'),
    ('ambulance_log', 'patient_id'): ('0,1', '0,n'),
    ('medical_records_medicine', 'record_id'): ('1,1', '0,n'),
    ('medical_records_medicine', 'medicine_id'): ('1,1', '0,n')
}

rel_names = {
    ('doctor_department', 'doctor_id'): 'thuộc về',
    ('doctor_department', 'department_id'): 'chứa',
    ('departments', 'head_doctor_id'): 'làm trưởng khoa',
    ('appointments', 'patient_id'): 'đặt lịch',
    ('appointments', 'doctor_id'): 'tham gia',
    ('medical_records', 'patient_id'): 'có hồ sơ',
    ('medical_records', 'doctor_id'): 'ghi nhận',
    ('medical_records', 'appointment_id'): 'kết quả từ',
    ('billing', 'patient_id'): 'trả phí',
    ('billing', 'appointment_id'): 'tính phí cho',
    ('staff', 'department_id'): 'làm việc tại',
    ('nurses', 'staff_id'): 'là',
    ('workers', 'staff_id'): 'là',
    ('pharmacy', 'medicine_id'): 'xuất',
    ('pharmacy', 'patient_id'): 'nhận thuốc',
    ('rooms', 'room_type_id'): 'thuộc loại',
    ('room_assignments', 'room_id'): 'được xếp vào',
    ('room_assignments', 'staff_id'): 'phân công cho',
    ('room_assignments', 'patient_id'): 'nằm tại',
    ('cleaning_service', 'room_id'): 'được dọn',
    ('cleaning_service', 'staff_id'): 'dọn dẹp',
    ('prescription', 'patient_id'): 'kê cho',
    ('prescription', 'doctor_id'): 'kê đơn',
    ('ambulance', 'driver_id'): 'lái',
    ('ambulance_log', 'ambulance_id'): 'chạy chuyến',
    ('ambulance_log', 'patient_id'): 'chở'
}

# Add the two parts of medical_records_medicine manually since it's a many to many link table essentially
rel_names[('medical_records_medicine', 'record_id')] = 'có thuốc'
rel_names[('medical_records_medicine', 'medicine_id')] = 'được kê trong'

groups = {
    'erd-kham-chua-benh': [
        'patients', 'doctors', 'appointments', 'medical_records', 'prescription', 
        'departments', 'doctor_department', 'medical_records_medicine', 'medicine'
    ],
    'erd-noi-tru-nhan-su': [
        'staff', 'nurses', 'workers', 'rooms', 'room_types', 'room_assignments', 
        'cleaning_service', 'patients', 'departments'
    ],
    'erd-ho-tro-thanh-toan': [
        'medicine', 'pharmacy', 'billing', 'ambulance', 'ambulance_log', 'blood_bank', 
        'patients', 'appointments', 'staff'
    ]
}

def build_dot(group_name, tables):
    dot = ['graph ERD {', '  rankdir=LR;', '  node [shape=record, fontname="Helvetica"];', '  edge [fontname="Helvetica"];']
    
    # Render entities
    for t in tables:
        if t not in schema: continue
        cols = []
        for c in schema[t]['columns']:
            marker = ' (PK)' if c['name'] in schema[t]['pks'] else ''
            cols.append(f"{c['name']} : {c['type']}{marker}")
        
        # Escape for record shape: replace { } | < >
        cols_str = '\\l'.join(cols) + '\\l'
        # The first part is the table name in bold or just separated by |
        label = f"{{{t.upper()}|{cols_str}}}"
        dot.append(f'  "{t}" [label="{label}"];')
        
    # Render relationships
    # We only render a relationship if BOTH child and parent are in the current group
    rel_id = 0
    for t in tables:
        if t not in schema: continue
        for fk in schema[t]['fks']:
            parent = fk['ref_table']
            if parent in tables:
                col = fk['column']
                # Create a relationship node
                rel_name = rel_names.get((t, col), 'liên kết')
                rel_node = f"rel_{rel_id}"
                rel_id += 1
                dot.append(f'  "{rel_node}" [shape=ellipse, label="{rel_name}"];')
                
                # Edges: Child -- Rel -- Parent
                child_card, parent_card = fk_cards.get((t, col), ('1,1', '0,n'))
                
                # Graphviz edge from Child to Rel
                # The taillabel is near the child, headlabel near the rel
                dot.append(f'  "{t}" -- "{rel_node}" [label="{child_card}"];')
                dot.append(f'  "{rel_node}" -- "{parent}" [label="{parent_card}"];')
                
    dot.append('}')
    return '\n'.join(dot)

os.makedirs('docs', exist_ok=True)

for group_name, tables in groups.items():
    dot_content = build_dot(group_name, tables)
    
    # Encode for Kroki
    compressed = zlib.compress(dot_content.encode('utf-8'), 9)
    encoded = base64.urlsafe_b64encode(compressed).decode('ascii')
    url = f'https://kroki.io/graphviz/png/{encoded}'
    
    print(f"Fetching {group_name}.png...")
    req = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0'})
    try:
        with urllib.request.urlopen(req) as response:
            with open(f'docs/{group_name}.png', 'wb') as f:
                f.write(response.read())
        print(f'Successfully saved docs/{group_name}.png')
    except Exception as e:
        print(f'Error fetching {group_name}:', e)
