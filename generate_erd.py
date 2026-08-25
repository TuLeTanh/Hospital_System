import urllib.request
import zlib
import base64
import os

mermaid_code = """erDiagram
    Patients ||--o{ Appointments : "has"
    Patients ||--o{ Medical_Records : "has"
    Patients ||--o{ Billing : "has"
    Patients ||--o{ Pharmacy : "receives"
    Patients ||--o{ Room_Assignments : "stays in"
    Patients ||--o{ Prescription : "receives"
    Patients ||--o{ Ambulance_Log : "uses"

    Doctors ||--o{ Appointments : "attends"
    Doctors ||--o{ Medical_Records : "writes"
    Doctors ||--o{ Doctor_Department : "belongs to"
    Doctors ||--o| Departments : "heads"
    Doctors ||--o{ Prescription : "prescribes"

    Departments ||--o{ Doctor_Department : "has"
    Departments ||--o{ Staff : "employs"

    Staff ||--o| Nurses : "is a"
    Staff ||--o| Workers : "is a"
    Staff ||--o{ Room_Assignments : "assigned to"
    Staff ||--o{ Cleaning_Service : "cleans"
    Staff ||--o{ Ambulance : "drives"

    Appointments ||--o| Medical_Records : "results in"
    Appointments ||--o| Billing : "generates"

    Rooms }|--|| Room_Types : "is of type"
    Rooms ||--o{ Room_Assignments : "has"
    Rooms ||--o{ Cleaning_Service : "receives"

    Medicine ||--o{ Pharmacy : "is dispensed in"
    Medicine ||--o{ Medical_Records_Medicine : "prescribed in"

    Medical_Records ||--o{ Medical_Records_Medicine : "includes"
    
    Ambulance ||--o{ Ambulance_Log : "records"
"""

compressed = zlib.compress(mermaid_code.encode('utf-8'), 9)
encoded = base64.urlsafe_b64encode(compressed).decode('ascii')
url = f'https://kroki.io/mermaid/png/{encoded}'

req = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0'})
try:
    with urllib.request.urlopen(req) as response:
        os.makedirs('docs', exist_ok=True)
        with open('docs/schema-erd.png', 'wb') as f:
            f.write(response.read())
    print('Successfully saved docs/schema-erd.png')
except Exception as e:
    print('Error:', e)
