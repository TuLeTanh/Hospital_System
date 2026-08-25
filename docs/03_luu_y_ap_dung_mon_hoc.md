# Lưu ý — áp dụng kiến thức Chương 1-6 vào đồ án

Tổng hợp từ 6 file chương m upload, map trực tiếp vào schema hospital (21
bảng, tham khảo reference/Table_Creation.sql).

## 1. Ký hiệu lược đồ quan hệ (Chương 2)
Khi viết báo cáo, trình bày từng bảng theo đúng ký hiệu đã học thay vì chỉ
liệt kê cột:

```
Lược đồ quan hệ R bậc n: R(A1:D1, A2:D2, …, An:Dn)
Khóa chính gạch dưới.

PATIENTS (patient_id, first_name, last_name, date_of_birth, gender,
          contact_number, address, email, medical_history)
```
(patient_id gạch dưới vì là khóa chính)

Với mỗi bảng, nên chỉ rõ trong báo cáo:
- **Siêu khóa** có thể có (vd Patients có thể có thêm siêu khóa
  {email} nếu email là duy nhất).
- **Khóa chính** đã chọn và lý do chọn (khóa có ít thuộc tính hơn — đúng quy
  tắc trong slide Chương 2).
- **Khóa ngoại**: liệt kê rõ FK nào tham chiếu PK nào (vd
  Appointments.patient_id → Patients.patient_id).

## 2. Phân loại ràng buộc toàn vẹn (RBTV) — Chương 5
Đây là phần cô chắc chắn sẽ hỏi kỹ, nên cần thể hiện đủ **cả 2 nhóm** RBTV
(bối cảnh 1 quan hệ và bối cảnh nhiều quan hệ), không chỉ dừng ở khóa ngoại.

### RBTV miền giá trị (domain constraint)
- `Patients.gender IN ('M','F','O')`
- `Appointments.status IN ('Scheduled','Completed','Canceled')`
- `Billing.payment_status IN ('Paid','Pending')`
- `Rooms.status IN ('Available','Occupied','Under Maintenance')`
- NOT NULL bắt buộc: `Appointments.patient_id`, `Medical_Records.patient_id`…

### RBTV liên thuộc tính (trong cùng 1 bộ)
- Trong `Prescription`: nếu có cột ngày bắt đầu/kết thúc thì ngày kết thúc
  phải sau ngày bắt đầu.
- Trong `Ambulance_Log`: `dropoff_time > pickup_time`.

### RBTV tham chiếu (khóa ngoại) — bối cảnh nhiều quan hệ
- Toàn bộ FK hiện có trong schema (patient_id, doctor_id, department_id,
  room_id…). Nhớ ghi rõ bảng tầm ảnh hưởng (Thêm/Xóa/Sửa) cho vài FK quan
  trọng, đúng mẫu trong slide (vd R9, R11 ở Chương 5).

### RBTV liên thuộc tính, liên quan hệ (giống ví dụ R14/R15 trong slide)
- `Appointments.appointment_date` phải sau `Patients.date_of_birth`.
- `Staff.hire_date` (nếu là bác sĩ/y tá) nên sau ngày sinh nếu có lưu.
- `Prescription.prescription_date` nên nằm trong khoảng
  `Appointments.appointment_date` liên quan.

### RBTV do thuộc tính tổng hợp (giống ví dụ R16/R17 — SLMH/Trigia)
Đây là điểm hay để show hiểu sâu, vì đụng đúng dạng bài đã học:
- `Billing.total_amount` nên bằng tổng chi phí tính từ các dòng liên quan
  (medicine, dịch vụ khám) thay vì nhập tay tùy ý — nếu làm được, nêu rõ
  công thức RBTV kiểu `h.total_amount = Σ(...)` trong báo cáo.
- Tương tự có thể xét `Blood_Bank.stock_quantity` là tổng hợp theo lịch sử
  nhập/xuất nếu muốn mở rộng.

### RBTV liên bộ, liên quan hệ (giống ví dụ R13 — "phòng ban ≥ 3 nhân viên")
- Ví dụ áp dụng: "một Room không được assign vượt quá `capacity` người cùng
  lúc" — bối cảnh: `Rooms`, `Room_Assignments`.

### RBTV có chu trình (giống ví dụ R20 — "trưởng phòng phải là nhân viên
thuộc phòng")
- Nếu thêm cột "trưởng khoa" vào `Departments`, cần ràng buộc: trưởng khoa đó
  phải là bác sĩ thuộc chính khoa đó (qua `Doctor_Department`) — đây là dạng
  chu trình NHANVIEN–PHONGBAN kinh điển trong slide, tái hiện lại đúng bằng
  Doctors–Departments–Doctor_Department.

## 3. Bảng tầm ảnh hưởng
Với mỗi RBTV chọn đưa vào báo cáo, nên có bảng tầm ảnh hưởng dạng:

| Ràng buộc | Thêm | Xóa | Sửa |
|---|---|---|---|
| Bảng 1 | + / - | + / - | + (thuộc tính) / - |
| Bảng 2 | … | … | … |

(theo đúng mẫu Chương 5, mục 2.3 — dấu + là có thể vi phạm, dấu - là không,
-(*) là không vi phạm do thao tác không thực hiện được)

## 4. Việc cần làm cụ thể trước khi viết DDL (Tuần 1)
1. Từ danh sách RBTV ở trên, chọn ra 8-10 ràng buộc tiêu biểu (đủ cả 2 nhóm
   bối cảnh) để đưa vào báo cáo + cài đặt thật bằng CHECK constraint /
   TRIGGER trong SQL.
2. Với các RBTV không thể ép bằng CHECK đơn thuần (liên bộ, liên quan hệ,
   thuộc tính tổng hợp, chu trình) — cài bằng TRIGGER hoặc kiểm tra ở tầng
   Backend API, và ghi rõ trong báo cáo lý do chọn cách cài đặt.
3. Đối chiếu schema tham khảo tại `reference/Table_Creation.sql` (từ repo
   GziXnine/Hospital_Management_System) — đây là bản gốc dùng SQL Server
   (IDENTITY, NVARCHAR, GO). Cần tự viết lại phần constraint theo đúng các
   RBTV đã map ở trên, không copy nguyên schema gốc.
