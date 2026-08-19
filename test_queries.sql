-- 1. Thống kê số lượt khám bệnh theo từng Khoa (Departments)
-- Câu lệnh JOIN kết hợp 3 bảng: Departments, Doctors và Appointments
SELECT 
    d.department_name,
    COUNT(DISTINCT doc.doctor_id) AS total_doctors,
    COUNT(a.appointment_id) AS total_appointments
FROM Departments d
LEFT JOIN Doctor_Department dd ON d.department_id = dd.department_id
LEFT JOIN Doctors doc ON dd.doctor_id = doc.doctor_id
LEFT JOIN Appointments a ON doc.doctor_id = a.doctor_id
GROUP BY d.department_id, d.department_name
ORDER BY total_appointments DESC;


-- 2. Báo cáo doanh thu tổng hợp theo từng tháng của bệnh viện
-- Câu lệnh sử dụng GROUP BY với hàm trích xuất thời gian DATE_TRUNC
SELECT 
    DATE_TRUNC('month', b.created_at) AS billing_month,
    COUNT(b.bill_id) AS total_bills,
    SUM(b.total_amount) AS total_revenue
FROM Billing b
WHERE b.payment_status = 'Paid'
GROUP BY DATE_TRUNC('month', b.created_at)
ORDER BY billing_month DESC;


-- 3. Top 5 loại thuốc được tiêu thụ (kê đơn) nhiều nhất
-- Câu lệnh JOIN Medicine và Pharmacy để xem số lượng tiêu thụ
SELECT 
    m.name AS medicine_name,
    m.type AS medicine_type,
    SUM(p.quantity) AS total_quantity_prescribed,
    SUM(p.quantity * m.price) AS estimated_revenue
FROM Medicine m
JOIN Pharmacy p ON m.medicine_id = p.medicine_id
GROUP BY m.medicine_id, m.name, m.type
ORDER BY total_quantity_prescribed DESC
LIMIT 5;


-- 4. Thống kê tình trạng sử dụng của các phòng (Rooms)
-- Tính số lượng người đang được phân bổ so với sức chứa của phòng
SELECT 
    r.room_number,
    rt.room_type_name,
    r.capacity,
    COUNT(ra.assignment_id) AS current_occupants,
    (r.capacity - COUNT(ra.assignment_id)) AS remaining_capacity
FROM Rooms r
JOIN Room_Types rt ON r.room_type_id = rt.room_type_id
LEFT JOIN Room_Assignments ra ON r.room_id = ra.room_id AND ra.end_date IS NULL
GROUP BY r.room_id, r.room_number, rt.room_type_name, r.capacity
ORDER BY remaining_capacity ASC;
