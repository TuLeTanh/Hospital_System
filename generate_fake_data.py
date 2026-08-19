import os
import random
from datetime import timedelta, date
import psycopg2
from faker import Faker
from dotenv import load_dotenv

load_dotenv()

fake = Faker()

DB_HOST = os.getenv("DB_HOST", "localhost")
DB_PORT = os.getenv("DB_PORT", "5432")
DB_USER = os.getenv("DB_USER", "postgres")
DB_PASSWORD = os.getenv("DB_PASSWORD", "")
DB_NAME = os.getenv("DB_NAME", "hospital")

def get_connection():
    return psycopg2.connect(
        host=DB_HOST,
        port=DB_PORT,
        user=DB_USER,
        password=DB_PASSWORD,
        dbname=DB_NAME
    )

def main():
    try:
        conn = get_connection()
        cur = conn.cursor()
        print("Connected to the database.")
    except Exception as e:
        print(f"Error connecting to database: {e}")
        return

    # Helper function to execute and return inserted IDs
    def execute_insert(query, data, fetch_id=True):
        inserted_ids = []
        for row in data:
            cur.execute(query, row)
            if fetch_id:
                inserted_ids.append(cur.fetchone()[0])
        conn.commit()
        return inserted_ids

    print("Generating and inserting data...")

    # 1. Patients (50 rows)
    print("Inserting Patients...")
    patients_data = []
    for _ in range(50):
        dob = fake.date_of_birth(minimum_age=1, maximum_age=90)
        patients_data.append((
            fake.first_name(),
            fake.last_name(),
            dob,
            random.choice(['M', 'F', 'O']),
            fake.numerify(text='09########'),
            fake.address()[:255],
            fake.email(),
            fake.text(max_nb_chars=200)
        ))
    patient_ids = execute_insert(
        "INSERT INTO Patients (first_name, last_name, date_of_birth, gender, contact_number, address, email, medical_history) VALUES (%s, %s, %s, %s, %s, %s, %s, %s) RETURNING patient_id",
        patients_data
    )

    # 2. Doctors (20 rows)
    print("Inserting Doctors...")
    doctors_data = []
    for _ in range(20):
        doctors_data.append((
            fake.first_name(),
            fake.last_name(),
            random.choice(['Cardiology', 'Neurology', 'Pediatrics', 'Oncology', 'Orthopedics']),
            fake.numerify(text='09########'),
            fake.email(),
            "Mon-Fri 09:00-17:00",
            round(random.uniform(100.0, 500.0), 2)
        ))
    doctor_ids = execute_insert(
        "INSERT INTO Doctors (first_name, last_name, specialty, contact_number, email, available_schedule, consultation_fee) VALUES (%s, %s, %s, %s, %s, %s, %s) RETURNING doctor_id",
        doctors_data
    )

    # 3. Departments (10 rows)
    print("Inserting Departments...")
    departments_data = []
    for i in range(10):
        departments_data.append((
            f"Department {i}",
            f"Building {random.randint(1, 5)}, Floor {random.randint(1, 10)}"
        ))
    department_ids = execute_insert(
        "INSERT INTO Departments (department_name, location) VALUES (%s, %s) RETURNING department_id",
        departments_data
    )

    # 4. Doctor_Department
    print("Inserting Doctor_Department...")
    doc_dept_data = []
    # Ensure each department has at least one doctor to be the head
    for dept_id in department_ids:
        doc_id = random.choice(doctor_ids)
        doc_dept_data.append((doc_id, dept_id))
    # Add random others
    for doc_id in doctor_ids:
        dept_id = random.choice(department_ids)
        if (doc_id, dept_id) not in doc_dept_data:
            doc_dept_data.append((doc_id, dept_id))
    execute_insert(
        "INSERT INTO Doctor_Department (doctor_id, department_id) VALUES (%s, %s)",
        doc_dept_data, fetch_id=False
    )

    # Update Departments with head_doctor_id
    print("Updating Departments with head_doctor_id...")
    for dept_id in department_ids:
        # Find doctors in this department
        docs_in_dept = [d for d, dp in doc_dept_data if dp == dept_id]
        if docs_in_dept:
            head_id = random.choice(docs_in_dept)
            cur.execute("UPDATE Departments SET head_doctor_id = %s WHERE department_id = %s", (head_id, dept_id))
    conn.commit()

    # 5. Room_Types (5 rows)
    print("Inserting Room_Types...")
    room_types_data = [
        ('ICU', 'Intensive Care Unit'),
        ('Laboratory', 'Medical Lab'),
        ('Operating', 'Operating Theater'),
        ('General', 'General Ward'),
        ('Staff', 'Staff Lounge')
    ]
    room_type_ids = execute_insert(
        "INSERT INTO Room_Types (room_type_name, description) VALUES (%s, %s) RETURNING room_type_id",
        room_types_data
    )

    # 6. Rooms (20 rows)
    print("Inserting Rooms...")
    rooms_data = []
    for i in range(20):
        rooms_data.append((
            f"R{100+i}",
            random.choice(room_type_ids),
            random.randint(2, 5), # capacity
            random.choice(['Available', 'Occupied', 'Under Maintenance']),
            fake.date_between(start_date='-1y', end_date='today')
        ))
    room_ids = execute_insert(
        "INSERT INTO Rooms (room_number, room_type_id, capacity, status, last_serviced) VALUES (%s, %s, %s, %s, %s) RETURNING room_id",
        rooms_data
    )

    # 7. Staff (30 rows)
    print("Inserting Staff...")
    staff_data = []
    for _ in range(30):
        staff_data.append((
            fake.first_name(),
            fake.last_name(),
            random.choice(['Nurse', 'Worker', 'Admin', 'Pharmacist', 'Technician', 'Lab Assistant', 'Driver']),
            random.choice(department_ids),
            fake.numerify(text='09########'),
            fake.email(),
            fake.address()[:255],
            fake.date_between(start_date='-5y', end_date='today')
        ))
    staff_ids = execute_insert(
        "INSERT INTO Staff (first_name, last_name, role, department_id, contact_number, email, address, hire_date) VALUES (%s, %s, %s, %s, %s, %s, %s, %s) RETURNING staff_id",
        staff_data
    )

    # Filter nurses and workers and drivers
    cur.execute("SELECT staff_id, role FROM Staff")
    all_staff = cur.fetchall()
    nurse_ids = [s[0] for s in all_staff if s[1] == 'Nurse']
    worker_ids = [s[0] for s in all_staff if s[1] == 'Worker']
    driver_ids = [s[0] for s in all_staff if s[1] == 'Driver']

    # 8. Nurses
    print("Inserting Nurses...")
    nurses_data = []
    for nid in nurse_ids:
        nurses_data.append((
            nid,
            random.choice(['Emergency', 'Surgery', 'Pediatrics']),
            "Night Shift"
        ))
    execute_insert(
        "INSERT INTO Nurses (staff_id, specialization, shift_hours) VALUES (%s, %s, %s)",
        nurses_data, fetch_id=False
    )

    # 9. Workers
    print("Inserting Workers...")
    workers_data = []
    for wid in worker_ids:
        workers_data.append((
            wid,
            random.choice(['Cleaner', 'Security', 'Maintenance']),
            "Morning Shift"
        ))
    execute_insert(
        "INSERT INTO Workers (staff_id, job_title, work_schedule) VALUES (%s, %s, %s)",
        workers_data, fetch_id=False
    )

    # 10. Medicine (30 rows)
    print("Inserting Medicine...")
    medicine_data = []
    for _ in range(30):
        medicine_data.append((
            fake.word().capitalize() + "mol",
            fake.company(),
            random.choice(['Tablet', 'Capsule', 'Liquid', 'Injection', 'Ointment']),
            f"{random.randint(100, 500)}mg",
            random.randint(50, 1000),
            round(random.uniform(5.0, 100.0), 2),
            fake.date_between(start_date='+1y', end_date='+5y')
        ))
    medicine_ids = execute_insert(
        "INSERT INTO Medicine (name, brand, type, dosage, stock_quantity, price, expiry_date) VALUES (%s, %s, %s, %s, %s, %s, %s) RETURNING medicine_id",
        medicine_data
    )

    # 11. Blood_Bank (8 rows)
    print("Inserting Blood_Bank...")
    blood_types = ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-']
    blood_data = [(bt, random.randint(10, 100), fake.date_between(start_date='-1m', end_date='today')) for bt in blood_types]
    execute_insert(
        "INSERT INTO Blood_Bank (blood_type, stock_quantity, last_updated) VALUES (%s, %s, %s)",
        blood_data, fetch_id=False
    )

    # 12. Ambulance (5 rows)
    print("Inserting Ambulance...")
    ambulance_data = []
    for i in range(5):
        drv = random.choice(driver_ids) if driver_ids else None
        ambulance_data.append((
            f"AMB-{10+i}",
            random.choice(['Available', 'On Duty', 'Maintenance']),
            drv,
            fake.date_between(start_date='-6m', end_date='today')
        ))
    ambulance_ids = execute_insert(
        "INSERT INTO Ambulance (ambulance_number, availability, driver_id, last_service_date) VALUES (%s, %s, %s, %s) RETURNING ambulance_id",
        ambulance_data
    )

    # Get patient DOBs to respect constraint (appointment_date > dob)
    cur.execute("SELECT patient_id, date_of_birth FROM Patients")
    patient_dobs = {r[0]: r[1] for r in cur.fetchall()}

    # 13. Appointments (60 rows)
    print("Inserting Appointments...")
    appointments_data = []
    for _ in range(60):
        pid = random.choice(patient_ids)
        dob = patient_dobs[pid]
        # Appointment must be after DOB, we pick a date between dob + 1 year and today
        start = max(dob + timedelta(days=365), date(2020, 1, 1))
        app_date = fake.date_between_dates(date_start=start, date_end=date.today())
        
        appointments_data.append((
            pid,
            random.choice(doctor_ids),
            app_date,
            fake.time_object(),
            fake.sentence(nb_words=5),
            random.choice(['Scheduled', 'Completed', 'Canceled'])
        ))
    appointment_ids = execute_insert(
        "INSERT INTO Appointments (patient_id, doctor_id, appointment_date, appointment_time, purpose, status) VALUES (%s, %s, %s, %s, %s, %s) RETURNING appointment_id",
        appointments_data
    )

    # 14. Medical_Records (40 rows)
    print("Inserting Medical_Records...")
    records_data = []
    # Map appointments
    cur.execute("SELECT appointment_id, patient_id, doctor_id, appointment_date FROM Appointments")
    apps_info = cur.fetchall() # (id, pid, did, date)

    for i in range(40):
        app = random.choice(apps_info)
        records_data.append((
            app[1],
            app[2],
            app[0],
            fake.text(max_nb_chars=100),
            fake.text(max_nb_chars=100),
            fake.text(max_nb_chars=100),
            app[3] # created_at same as appointment_date for logic
        ))
    record_ids = execute_insert(
        "INSERT INTO Medical_Records (patient_id, doctor_id, appointment_id, diagnosis, treatment, prescription, created_at) VALUES (%s, %s, %s, %s, %s, %s, %s) RETURNING record_id",
        records_data
    )

    # 15. Pharmacy (50 rows)
    print("Inserting Pharmacy...")
    pharmacy_data = []
    for _ in range(50):
        app = random.choice(apps_info)
        pharmacy_data.append((
            random.choice(medicine_ids),
            app[1], # patient_id
            random.randint(1, 5),
            app[3] # prescription_date matches appointment date for billing trigger logic
        ))
    pharmacy_ids = execute_insert(
        "INSERT INTO Pharmacy (medicine_id, patient_id, quantity, prescription_date) VALUES (%s, %s, %s, %s) RETURNING pharmacy_id",
        pharmacy_data
    )

    # 16. Billing (40 rows)
    print("Inserting Billing...")
    billing_data = []
    for i in range(40):
        app = random.choice(apps_info)
        app_date = app[3]
        payment_status = random.choice(['Pending', 'Paid'])
        
        # payment_date only if paid and appointment is today or earlier
        if payment_status == 'Paid' and app_date <= date.today():
            payment_date = fake.date_between(start_date=app_date, end_date='today')
        else:
            payment_date = None

        billing_data.append((
            app[1], # patient_id
            app[0], # appointment_id
            0, # total_amount will be overridden by trigger
            payment_status,
            payment_date,
            fake.company(),
            app_date # created_at matches appointment
        ))
    execute_insert(
        "INSERT INTO Billing (patient_id, appointment_id, total_amount, payment_status, payment_date, insurance_provider, created_at) VALUES (%s, %s, %s, %s, %s, %s, %s)",
        billing_data, fetch_id=False
    )

    # 17. Room_Assignments (30 rows)
    # Ensure end_date is set to avoid hitting capacity trigger limits
    print("Inserting Room_Assignments...")
    room_assign_data = []
    for _ in range(30):
        start_date = fake.date_time_between(start_date='-1y', end_date='now')
        end_date = start_date + timedelta(days=random.randint(1, 10))
        room_assign_data.append((
            random.choice(room_ids),
            random.choice(staff_ids) if random.choice([True, False]) else None,
            random.choice(patient_ids) if random.choice([True, False]) else None,
            start_date,
            end_date # Ensure it's not NULL to avoid capacity constraint error for fake data
        ))
    execute_insert(
        "INSERT INTO Room_Assignments (room_id, staff_id, patient_id, assignment_date, end_date) VALUES (%s, %s, %s, %s, %s)",
        room_assign_data, fetch_id=False
    )

    # 18. Cleaning_Service (20 rows)
    print("Inserting Cleaning_Service...")
    cleaning_data = []
    for _ in range(20):
        cleaning_data.append((
            random.choice(room_ids),
            fake.date_between(start_date='-1m', end_date='today'),
            fake.time_object(),
            random.choice(worker_ids) if worker_ids else None,
            fake.sentence(nb_words=4)
        ))
    execute_insert(
        "INSERT INTO Cleaning_Service (room_id, service_date, service_time, staff_id, notes) VALUES (%s, %s, %s, %s, %s)",
        cleaning_data, fetch_id=False
    )

    # 19. Prescription (30 rows)
    print("Inserting Prescription...")
    presc_data = []
    for _ in range(30):
        presc_data.append((
            random.choice(patient_ids),
            random.choice(doctor_ids),
            fake.date_between(start_date='-1y', end_date='today'),
            fake.word().capitalize() + " Tablet",
            "1 Tablet",
            "Twice a day",
            "7 Days",
            fake.sentence(nb_words=3)
        ))
    execute_insert(
        "INSERT INTO Prescription (patient_id, doctor_id, prescription_date, medication_name, dosage, frequency, duration, notes) VALUES (%s, %s, %s, %s, %s, %s, %s, %s)",
        presc_data, fetch_id=False
    )

    # 20. Ambulance_Log (20 rows)
    # dropoff_time must be > pickup_time
    print("Inserting Ambulance_Log...")
    amb_log_data = []
    for _ in range(20):
        pickup = fake.date_time_between(start_date='-1y', end_date='now')
        dropoff = pickup + timedelta(minutes=random.randint(15, 120))
        amb_log_data.append((
            random.choice(ambulance_ids) if ambulance_ids else None,
            random.choice(patient_ids),
            fake.address()[:100],
            fake.address()[:100],
            pickup,
            dropoff,
            random.choice(['Completed', 'In Progress', 'Canceled'])
        ))
    execute_insert(
        "INSERT INTO Ambulance_Log (ambulance_id, patient_id, pickup_location, dropoff_location, pickup_time, dropoff_time, status) VALUES (%s, %s, %s, %s, %s, %s, %s)",
        amb_log_data, fetch_id=False
    )

    # 21. Medical_Records_Medicine (40 rows)
    print("Inserting Medical_Records_Medicine...")
    mrm_data = set()
    while len(mrm_data) < 40:
        rec = random.choice(record_ids)
        med = random.choice(medicine_ids)
        mrm_data.add((rec, med, "1 Tablet"))
    execute_insert(
        "INSERT INTO Medical_Records_Medicine (record_id, medicine_id, dosage) VALUES (%s, %s, %s)",
        list(mrm_data), fetch_id=False
    )

    print("Data generation completed successfully!")
    cur.close()
    conn.close()

if __name__ == '__main__':
    main()
