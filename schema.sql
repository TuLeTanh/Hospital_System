-- Bảng schema và các ràng buộc toàn vẹn cho Hospital DB (PostgreSQL)

-- 1. Patients
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender CHAR(1) CHECK (gender IN ('M', 'F', 'O')), 
    contact_number VARCHAR(15),
    address VARCHAR(255),
    email VARCHAR(100),
    medical_history TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_patient_name ON Patients(last_name, first_name);

-- 2. Doctors
CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    specialty VARCHAR(100) NOT NULL,
    contact_number VARCHAR(15),
    email VARCHAR(100),
    available_schedule TEXT,
    consultation_fee DECIMAL(10, 2) DEFAULT 0, -- Cột bổ sung để tính tổng tiền
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_specialty ON Doctors(specialty);

-- 3. Departments
CREATE TABLE Departments (
    department_id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    department_name VARCHAR(50),
    location VARCHAR(100),
    head_doctor_id INT -- Bổ sung để demo RBTV Chu trình
);

-- 4. Doctor_Department
CREATE TABLE Doctor_Department (
    doctor_id INT,
    department_id INT,
    PRIMARY KEY (doctor_id, department_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id) ON DELETE CASCADE,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id) ON DELETE CASCADE
);

-- Ràng buộc khóa ngoại cho head_doctor_id (để tránh lỗi vòng, khai báo sau)
ALTER TABLE Departments 
ADD CONSTRAINT fk_head_doctor 
FOREIGN KEY (head_doctor_id) REFERENCES Doctors(doctor_id) ON DELETE SET NULL;

-- 5. Appointments
CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    patient_id INT NOT NULL,
    doctor_id INT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    purpose VARCHAR(255),
    status VARCHAR(20) DEFAULT 'Scheduled' CHECK (status IN ('Scheduled', 'Completed', 'Canceled')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id) ON DELETE CASCADE,
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id) ON DELETE SET NULL
);

CREATE INDEX idx_appointment_date ON Appointments(appointment_date, appointment_time);

-- 6. Medical_Records
CREATE TABLE Medical_Records (
    record_id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    patient_id INT NOT NULL,
    doctor_id INT NULL,
    appointment_id INT NULL,
    diagnosis TEXT,
    treatment TEXT,
    prescription TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id) ON DELETE CASCADE,
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id) ON DELETE SET NULL,
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id) ON DELETE NO ACTION
);

CREATE INDEX idx_record_patient ON Medical_Records(patient_id);

-- 7. Billing
CREATE TABLE Billing (
    bill_id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    patient_id INT NOT NULL,
    appointment_id INT,
    total_amount DECIMAL(10, 2) NOT NULL,
    payment_status VARCHAR(20) DEFAULT 'Pending' CHECK (payment_status IN ('Pending', 'Paid')),
    payment_date DATE,
    insurance_provider VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id) ON DELETE CASCADE,
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id) ON DELETE NO ACTION
);

CREATE INDEX idx_payment_status ON Billing(payment_status);

-- 8. Staff
CREATE TABLE Staff (
    staff_id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    role VARCHAR(20) NOT NULL CHECK (role IN ('Nurse', 'Worker', 'Admin', 'Pharmacist', 'Technician', 'Lab Assistant', 'Driver')),
    department_id INT,
    contact_number VARCHAR(15),
    email VARCHAR(50),
    address TEXT,
    hire_date DATE,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id) ON DELETE SET NULL
);

CREATE INDEX idx_staff_role ON Staff(role);

-- 9. Nurses
CREATE TABLE Nurses (
    nurse_id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    staff_id INT NOT NULL,
    specialization VARCHAR(50),
    shift_hours TEXT,
    FOREIGN KEY (staff_id) REFERENCES Staff(staff_id) ON DELETE CASCADE
);

-- 10. Workers
CREATE TABLE Workers (
    worker_id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    staff_id INT,
    job_title VARCHAR(50),
    work_schedule TEXT,
    FOREIGN KEY (staff_id) REFERENCES Staff(staff_id) ON DELETE CASCADE
);

-- 11. Medicine
CREATE TABLE Medicine (
    medicine_id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    name VARCHAR(100) NOT NULL,
    brand VARCHAR(50),
    type VARCHAR(20) CHECK (type IN ('Tablet', 'Capsule', 'Liquid', 'Injection', 'Ointment')),
    dosage VARCHAR(50),
    stock_quantity INT CHECK (stock_quantity >= 0),
    price DECIMAL(10, 2) DEFAULT 0.0, -- Cột bổ sung để tính tiền
    expiry_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_medicine_type ON Medicine (type);
CREATE INDEX idx_medicine_expiry ON Medicine (expiry_date);

-- 12. Pharmacy
CREATE TABLE Pharmacy (
    pharmacy_id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    medicine_id INT,
    patient_id INT,
    quantity INT CHECK (quantity > 0),
    prescription_date DATE,
    FOREIGN KEY (medicine_id) REFERENCES Medicine(medicine_id) ON DELETE CASCADE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id) ON DELETE CASCADE
);

-- 13. Blood_Bank
CREATE TABLE Blood_Bank (
    blood_id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    blood_type VARCHAR(3) CHECK (blood_type IN ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-')),
    stock_quantity INT CHECK (stock_quantity >= 0),
    last_updated DATE
);

CREATE INDEX idx_blood_type ON Blood_Bank(blood_type);

-- 14. Room_Types
CREATE TABLE Room_Types (
    room_type_id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    room_type_name VARCHAR(50) NOT NULL, 
    description VARCHAR(255)
);

-- 15. Rooms
CREATE TABLE Rooms (
    room_id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    room_number VARCHAR(10) UNIQUE NOT NULL,  
    room_type_id INT,                         
    capacity INT CHECK (capacity > 0),                             
    status VARCHAR(20) CHECK (status IN ('Available', 'Occupied', 'Under Maintenance')),  
    last_serviced DATE,                       
    FOREIGN KEY (room_type_id) REFERENCES Room_Types(room_type_id) ON DELETE SET NULL
);

-- 16. Room_Assignments
CREATE TABLE Room_Assignments (
    assignment_id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    room_id INT,
    staff_id INT NULL,
    patient_id INT NULL,
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    end_date TIMESTAMP NULL,                  
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id) ON DELETE CASCADE,
    FOREIGN KEY (staff_id) REFERENCES Staff(staff_id) ON DELETE SET NULL,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id) ON DELETE SET NULL
);

-- 17. Cleaning_Service
CREATE TABLE Cleaning_Service (
    service_id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    room_id INT,
    service_date DATE DEFAULT CURRENT_DATE,
    service_time TIME DEFAULT CURRENT_TIME,
    staff_id INT,
    notes VARCHAR(255),
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id),
    FOREIGN KEY (staff_id) REFERENCES Staff(staff_id)
);

-- 18. Prescription
CREATE TABLE Prescription (
    prescription_id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    prescription_date DATE DEFAULT CURRENT_DATE,
    medication_name VARCHAR(100),
    dosage VARCHAR(100),
    frequency VARCHAR(50),
    duration VARCHAR(50),
    notes VARCHAR(255),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

-- 19. Ambulance
CREATE TABLE Ambulance (
    ambulance_id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    ambulance_number VARCHAR(10) UNIQUE,
    availability VARCHAR(15) CHECK (availability IN ('Available', 'On Duty', 'Maintenance')),
    driver_id INT NULL,  
    last_service_date DATE,
    FOREIGN KEY (driver_id) REFERENCES Staff(staff_id) ON DELETE NO ACTION
);

-- 20. Ambulance_Log
CREATE TABLE Ambulance_Log (
    log_id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    ambulance_id INT,
    patient_id INT,
    pickup_location VARCHAR(100),
    dropoff_location VARCHAR(100),
    pickup_time TIMESTAMP,
    dropoff_time TIMESTAMP,
    status VARCHAR(15) CHECK (status IN ('Completed', 'In Progress', 'Canceled')),
    CHECK (dropoff_time > pickup_time), -- RBTV Liên thuộc tính (trong cùng bộ)
    FOREIGN KEY (ambulance_id) REFERENCES Ambulance(ambulance_id) ON DELETE CASCADE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id) ON DELETE CASCADE
);

CREATE INDEX idx_log_status ON Ambulance_Log(status);

-- 21. Medical_Records_Medicine
CREATE TABLE Medical_Records_Medicine (
    record_id INT,
    medicine_id INT,
    dosage VARCHAR(50),
    PRIMARY KEY (record_id, medicine_id),
    FOREIGN KEY (record_id) REFERENCES Medical_Records(record_id) ON DELETE CASCADE,
    FOREIGN KEY (medicine_id) REFERENCES Medicine(medicine_id) ON DELETE CASCADE
);

-------------------------------------------------------------------------------------
-- TRIGGER VÀ FUNCTION CÀI ĐẶT RBTV PHỨC TẠP
-------------------------------------------------------------------------------------

-- A. RBTV Liên thuộc tính, liên quan hệ: Ngày hẹn (Appointments.appointment_date) phải sau ngày sinh (Patients.date_of_birth)
CREATE OR REPLACE FUNCTION trg_check_appointment_date() 
RETURNS TRIGGER AS $$
DECLARE
    v_dob DATE;
BEGIN
    SELECT date_of_birth INTO v_dob FROM Patients WHERE patient_id = NEW.patient_id;
    IF NEW.appointment_date <= v_dob THEN
        RAISE EXCEPTION 'Ngày hẹn (%) phải sau ngày sinh của bệnh nhân (%)', NEW.appointment_date, v_dob;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_appointments_date_check
BEFORE INSERT OR UPDATE ON Appointments
FOR EACH ROW EXECUTE FUNCTION trg_check_appointment_date();

-- B. RBTV Liên bộ, liên quan hệ: Số người trong phòng không được vượt quá capacity
CREATE OR REPLACE FUNCTION trg_check_room_capacity()
RETURNS TRIGGER AS $$
DECLARE
    v_capacity INT;
    v_current_occupants INT;
BEGIN
    -- Lấy capacity của phòng
    SELECT capacity INTO v_capacity FROM Rooms WHERE room_id = NEW.room_id;
    
    -- Đếm số người đang ở trong phòng (end_date IS NULL)
    SELECT COUNT(*) INTO v_current_occupants 
    FROM Room_Assignments 
    WHERE room_id = NEW.room_id AND end_date IS NULL AND assignment_id != COALESCE(NEW.assignment_id, -1);

    IF v_current_occupants >= v_capacity AND NEW.end_date IS NULL THEN
        RAISE EXCEPTION 'Phòng % đã đạt sức chứa tối đa (%)', NEW.room_id, v_capacity;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_room_assignments_capacity_check
BEFORE INSERT OR UPDATE ON Room_Assignments
FOR EACH ROW EXECUTE FUNCTION trg_check_room_capacity();

-- C. RBTV Chu trình: Trưởng khoa phải là bác sĩ thuộc chính khoa đó
CREATE OR REPLACE FUNCTION trg_check_head_doctor()
RETURNS TRIGGER AS $$
DECLARE
    v_is_in_dept BOOLEAN;
BEGIN
    IF NEW.head_doctor_id IS NOT NULL THEN
        SELECT EXISTS (
            SELECT 1 FROM Doctor_Department 
            WHERE doctor_id = NEW.head_doctor_id AND department_id = NEW.department_id
        ) INTO v_is_in_dept;

        IF NOT v_is_in_dept THEN
            RAISE EXCEPTION 'Bác sĩ (ID: %) không thuộc khoa (ID: %) nên không thể làm trưởng khoa', NEW.head_doctor_id, NEW.department_id;
        END IF;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_departments_head_doctor_check
BEFORE INSERT OR UPDATE ON Departments
FOR EACH ROW EXECUTE FUNCTION trg_check_head_doctor();

-- Tránh lỗi khi bác sĩ bị rời khỏi khoa thì head_doctor_id phải bị set null
CREATE OR REPLACE FUNCTION trg_check_doctor_leave_dept()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE Departments 
    SET head_doctor_id = NULL 
    WHERE department_id = OLD.department_id AND head_doctor_id = OLD.doctor_id;
    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_doctor_dept_delete_check
AFTER DELETE ON Doctor_Department
FOR EACH ROW EXECUTE FUNCTION trg_check_doctor_leave_dept();

-- D. RBTV Thuộc tính tổng hợp: Billing.total_amount phải bằng consultation_fee + SUM(medicine_price * quantity)
CREATE OR REPLACE FUNCTION trg_calculate_billing_total()
RETURNS TRIGGER AS $$
DECLARE
    v_consultation_fee DECIMAL(10, 2) := 0;
    v_pharmacy_total DECIMAL(10, 2) := 0;
    v_expected_total DECIMAL(10, 2) := 0;
    v_app_date DATE;
BEGIN
    -- Lấy giá khám từ bác sĩ phụ trách appointment
    SELECT d.consultation_fee, a.appointment_date 
    INTO v_consultation_fee, v_app_date
    FROM Appointments a
    LEFT JOIN Doctors d ON a.doctor_id = d.doctor_id
    WHERE a.appointment_id = NEW.appointment_id;

    v_consultation_fee := COALESCE(v_consultation_fee, 0);

    -- Lấy tổng tiền thuốc đã kê cho bệnh nhân trong ngày khám đó
    SELECT COALESCE(SUM(m.price * p.quantity), 0)
    INTO v_pharmacy_total
    FROM Pharmacy p
    JOIN Medicine m ON p.medicine_id = m.medicine_id
    WHERE p.patient_id = NEW.patient_id AND p.prescription_date = v_app_date;

    v_expected_total := v_consultation_fee + v_pharmacy_total;

    -- Tự động gán lại đúng số tiền
    NEW.total_amount := v_expected_total;
    
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_billing_total_calculate
BEFORE INSERT OR UPDATE ON Billing
FOR EACH ROW EXECUTE FUNCTION trg_calculate_billing_total();


/*
================================================================================
BẢNG TẦM ẢNH HƯỞNG CHO CÁC RÀNG BUỘC TIÊU BIỂU
================================================================================

1. RBTV Liên thuộc tính, liên quan hệ (Ngày hẹn > Ngày sinh)
   Phát biểu: Mọi cuộc hẹn (Appointments) phải có ngày hẹn (appointment_date) lớn hơn 
              ngày sinh của bệnh nhân (Patients.date_of_birth).
   
| Ràng buộc 1     | Thêm | Xóa | Sửa              |
|-----------------|------|-----|------------------|
| Appointments    |   +  |  -  | + (appointment_date, patient_id) |
| Patients        |   -  |  -  | + (date_of_birth)|

2. RBTV Liên bộ, liên quan hệ (Sức chứa phòng)
   Phát biểu: Tổng số Room_Assignments hiện tại (end_date IS NULL) của một phòng 
              không được vượt quá Rooms.capacity.

| Ràng buộc 2     | Thêm | Xóa | Sửa              |
|-----------------|------|-----|------------------|
| Room_Assignments|   +  |  -  | + (room_id, end_date) |
| Rooms           |   -  |  -  | + (capacity)     |

3. RBTV Chu trình (Trưởng khoa)
   Phát biểu: Departments.head_doctor_id phải có tồn tại tương ứng trong 
              bảng Doctor_Department(doctor_id, department_id).

| Ràng buộc 3      | Thêm | Xóa | Sửa              |
|------------------|------|-----|------------------|
| Departments      |   +  |  -  | + (head_doctor_id)|
| Doctor_Department|   -  |  +  | + (doctor_id, department_id)|

4. RBTV Thuộc tính tổng hợp (Tính tổng hóa đơn)
   Phát biểu: Billing.total_amount = Appointments(->Doctors.consultation_fee) + 
              SUM(Pharmacy.quantity * Medicine.price) của ngày khám tương ứng.

| Ràng buộc 4     | Thêm | Xóa | Sửa              |
|-----------------|------|-----|------------------|
| Billing         |   +  |  -  | + (total_amount, patient_id, appointment_id) |
| Appointments    |   -  |  +  | + (doctor_id, appointment_date) |
| Doctors         |   -  |  -  | + (consultation_fee) |
| Pharmacy        |   +  |  +  | + (quantity, medicine_id, prescription_date, patient_id) |
| Medicine        |   -  |  -  | + (price)        |
================================================================================
*/
