# Báo cáo Kiểm thử NL2SQL Generalization

## 1. Liệt kê có điều kiện
**Câu hỏi:** `Danh sách bệnh nhân có nhóm máu O nhập viện sau ngày 1/1/2026.`

**Kết quả:** 0 dòng (Thời gian: 7.64s)

**SQL sinh ra:**
```sql
SELECT Patients.*
FROM Patients
INNER JOIN room_assignments ON Patients.patient_id = room_assignments.patient_id
INNER JOIN blood_bank ON Patients.patient_id = blood_bank.blood_id
WHERE blood_bank.blood_type = 'O'
AND room_assignments.assignment_date > '2026-01-01';
```

---
## 2. Sắp xếp & giới hạn
**Câu hỏi:** `5 bác sĩ có phí khám cao nhất.`

**Kết quả:** 5 dòng (Thời gian: 4.58s)

**SQL sinh ra:**
```sql
SELECT first_name, last_name, consultation_fee
FROM doctors
ORDER BY consultation_fee DESC
LIMIT 5;
```

---
## 3. Kết nhiều bảng
**Câu hỏi:** `Danh sách bác sĩ kèm tên khoa và số lượng bệnh nhân đã khám của từng bác sĩ.`

**Kết quả:** 29 dòng (Thời gian: 8.00s)

**SQL sinh ra:**
```sql
SELECT
    D.first_name,
    D.last_name,
    DPT.department_name,
    COUNT(MR.patient_id) AS patient_count
FROM
    doctors D
JOIN
    doctor_department DD ON D.doctor_id = DD.doctor_id
JOIN
    departments DPT ON DD.department_id = DPT.department_id
LEFT JOIN
    medical_records MR ON D.doctor_id = MR.doctor_id
GROUP BY
    D.first_name, D.last_name, DPT.department_name;
```

---
## 4. Tổng hợp nhóm
**Câu hỏi:** `Tổng doanh thu hoá đơn theo từng khoa.`

**Kết quả:** 10 dòng (Thời gian: 8.73s)

**SQL sinh ra:**
```sql
SELECT d.department_name, SUM(b.total_amount) AS total_revenue
FROM departments d
JOIN doctor_department dd ON d.department_id = dd.department_id
JOIN doctors dr ON dd.doctor_id = dr.doctor_id
JOIN appointments a ON dr.doctor_id = a.doctor_id
JOIN billing b ON a.appointment_id = b.appointment_id
GROUP BY d.department_name;
```

---
## 5. Lọc trên kết quả nhóm
**Câu hỏi:** `Những khoa có tổng doanh thu trên 50 triệu.`

**Lỗi:** Database Error: column "department_id" does not exist
LINE 4:     SELECT department_id, SUM(total_amount) AS total_revenue
                   ^
DETAIL:  There is a column named "department_id" in table "d", but it cannot be referenced from this part of the query.
HINT:  To reference that column, you must mark this subquery with LATERAL.


---
## 6. Truy vấn con lồng nhau
**Câu hỏi:** `Bệnh nhân nào từng khám ở khoa có phí khám trung bình cao nhất.`

**Kết quả:** 2 dòng (Thời gian: 10.65s)

**SQL sinh ra:**
```sql
WITH DoctorAvgConsultationFee AS (
    SELECT d.doctor_id, AVG(d.consultation_fee) AS avg_fee
    FROM doctors d
    GROUP BY d.doctor_id
),
HighFeeDepartment AS (
    SELECT d.doctor_id, dd.department_id
    FROM DoctorAvgConsultationFee d
    JOIN doctor_department dd ON d.doctor_id = dd.doctor_id
    WHERE d.avg_fee = (SELECT MAX(avg_fee) FROM DoctorAvgConsultationFee)
)
SELECT p.patient_id, p.first_name, p.last_name
FROM patients p
JOIN appointments a ON p.patient_id = a.patient_id
JOIN HighFeeDepartment hfd ON a.doctor_id = hfd.doctor_id;
```

---
## 7. Truy vấn con tương quan
**Câu hỏi:** `Bác sĩ nào có số cuộc hẹn nhiều hơn mức trung bình của khoa mình.`

**Lỗi:** Database Error: column d.department_name does not exist
LINE 4:         d.department_name,
                ^


---
## 8. Phép chia quan hệ
**Câu hỏi:** `Bệnh nhân nào đã được kê tất cả các loại thuốc có giá trên 100 nghìn.`

**Kết quả:** 0 dòng (Thời gian: 9.35s)

**SQL sinh ra:**
```sql
SELECT DISTINCT
    Patients.first_name,
    Patients.last_name
FROM
    Patients
INNER JOIN
    Medical_Records ON Patients.patient_id = Medical_Records.patient_id
INNER JOIN
    Medical_Records_Medicine ON Medical_Records.record_id = Medical_Records_Medicine.record_id
INNER JOIN
    Medicine ON Medical_Records_Medicine.medicine_id = Medicine.medicine_id
WHERE
    Medicine.price > 100000;
```

---
## 9. Phép hợp / giao / hiệu
**Câu hỏi:** `Bác sĩ đã khám ở khoa Nội nhưng chưa từng khám ở khoa Ngoại.`

**Kết quả:** 0 dòng (Thời gian: 11.61s)

**SQL sinh ra:**
```sql
SELECT Doctors.doctor_id, Doctors.first_name, Doctors.last_name
FROM Doctors
JOIN Doctor_Department ON Doctors.doctor_id = Doctor_Department.doctor_id
JOIN Departments ON Doctor_Department.department_id = Departments.department_id
WHERE Departments.department_name = 'Nội'
AND Doctors.doctor_id NOT IN (
    SELECT Doctors.doctor_id
    FROM Doctors
    JOIN Doctor_Department ON Doctors.doctor_id = Doctor_Department.doctor_id
    JOIN Departments ON Doctor_Department.department_id = Departments.department_id
    WHERE Departments.department_name = 'Ngoại'
);
```

---
## 10. Self-join
**Câu hỏi:** `Những cặp bác sĩ cùng làm trong 1 khoa và có phí khám chênh nhau dưới 100 nghìn.`

**Kết quả:** 64 dòng (Thời gian: 12.87s)

**SQL sinh ra:**
```sql
SELECT d1.first_name, d1.last_name, d2.first_name, d2.last_name
FROM doctors d1
JOIN doctor_department dd1 ON d1.doctor_id = dd1.doctor_id
JOIN departments dp ON dd1.department_id = dp.department_id
JOIN doctor_department dd2 ON dp.department_id = dd2.department_id
JOIN doctors d2 ON dd2.doctor_id = d2.doctor_id
WHERE d1.doctor_id != d2.doctor_id
AND ABS(d1.consultation_fee - d2.consultation_fee) < 100000;
```

---
## 11. Max/min lồng theo nhóm
**Câu hỏi:** `Khoa có nhiều bác sĩ nhất, trong số các khoa đó, khoa nào có phí khám trung bình thấp nhất.`

**Kết quả:** 1 dòng (Thời gian: 13.55s)

**SQL sinh ra:**
```sql
WITH DeptCounts AS (
    SELECT department_id, COUNT(doctor_id) AS doc_count
    FROM Doctor_Department
    GROUP BY department_id
),
AvgConsultationFee AS (
    SELECT department_id, AVG(consultation_fee) AS avg_fee
    FROM Doctors
    JOIN Doctor_Department USING (doctor_id)
    GROUP BY department_id
)
SELECT Departments.department_name, AvgConsultationFee.avg_fee
FROM Departments
JOIN DeptCounts ON Departments.department_id = DeptCounts.department_id
JOIN AvgConsultationFee ON Departments.department_id = AvgConsultationFee.department_id
ORDER BY DeptCounts.doc_count DESC, AvgConsultationFee.avg_fee ASC
LIMIT 1;
```

---
## 12. CASE WHEN
**Câu hỏi:** `Phân loại bệnh nhân theo độ tuổi: dưới 18 là 'Nhi', 18-60 là 'Người lớn', trên 60 là 'Cao tuổi', kèm số lượng từng nhóm.`

**Kết quả:** 3 dòng (Thời gian: 9.50s)

**SQL sinh ra:**
```sql
SELECT 
    CASE 
        WHEN EXTRACT(YEAR FROM AGE(CURRENT_DATE, date_of_birth)) < 18 THEN 'Nhi'
        WHEN EXTRACT(YEAR FROM AGE(CURRENT_DATE, date_of_birth)) BETWEEN 18 AND 60 THEN 'Người lớn'
        ELSE 'Cao tuổi'
    END AS age_group,
    COUNT(*) AS patient_count
FROM patients
GROUP BY age_group
ORDER BY age_group;
```

---
