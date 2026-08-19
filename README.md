# Hospital Database Management System

## Giới thiệu
Đây là hệ thống quản lý cơ sở dữ liệu bệnh viện (Hospital DB) phục vụ cho đồ án môn học. Hệ thống mô phỏng việc lưu trữ và quản lý các quy trình quan trọng trong bệnh viện như quản lý bệnh nhân, bác sĩ, lịch khám, kê đơn thuốc, xếp phòng, điều động xe cứu thương và thanh toán viện phí.

## Danh sách 21 Bảng và Quan hệ chính
1. **Patients**: Quản lý thông tin bệnh nhân.
2. **Doctors**: Quản lý thông tin bác sĩ và phí khám.
3. **Departments**: Quản lý các khoa chuyên môn (có trưởng khoa).
4. **Doctor_Department**: Quan hệ nhiều-nhiều giữa bác sĩ và khoa.
5. **Appointments**: Quản lý lịch khám bệnh.
6. **Medical_Records**: Hồ sơ bệnh án.
7. **Billing**: Hóa đơn viện phí.
8. **Staff**: Quản lý nhân viên chung của bệnh viện.
9. **Nurses**: Nhân sự Y tá (Kế thừa từ Staff).
10. **Workers**: Nhân sự Công nhân/Lao công (Kế thừa từ Staff).
11. **Medicine**: Quản lý danh mục thuốc.
12. **Pharmacy**: Quản lý số lượng thuốc kê cho bệnh nhân.
13. **Blood_Bank**: Ngân hàng máu.
14. **Room_Types**: Phân loại phòng.
15. **Rooms**: Quản lý các phòng bệnh và sức chứa.
16. **Room_Assignments**: Phân bổ bệnh nhân vào phòng.
17. **Cleaning_Service**: Lịch dọn dẹp vệ sinh phòng.
18. **Prescription**: Thông tin đơn thuốc.
19. **Ambulance**: Quản lý xe cứu thương.
20. **Ambulance_Log**: Nhật ký các chuyến xe cứu thương.
21. **Medical_Records_Medicine**: Chi tiết thuốc được ghi nhận trong bệnh án (Nhiều-Nhiều).

## Các Ràng buộc Toàn vẹn (RBTV) đã cài đặt
Hệ thống quản lý tính toàn vẹn của dữ liệu một cách nghiêm ngặt thông qua các `CONSTRAINT` và `TRIGGER` (PL/pgSQL) trong file `schema.sql`:

*   **Miền giá trị (CHECK)**: Giới tính bệnh nhân, trạng thái hóa đơn (`Pending`/`Paid`), sức chứa phòng (`capacity > 0`), lượng tồn kho (`>= 0`).
*   **Tham chiếu (Khóa ngoại)**: Liên kết `ON DELETE CASCADE` (xóa bệnh nhân sẽ xóa hồ sơ, hóa đơn) hoặc `ON DELETE SET NULL` (bác sĩ nghỉ việc thì lịch khám cũ vẫn còn nhưng `doctor_id = NULL`).
*   **Liên thuộc tính, liên quan hệ**: Ngày hẹn khám (`appointment_date`) bắt buộc phải sau ngày sinh của bệnh nhân (`date_of_birth`). *(Trigger: `trg_check_appointment_date`)*
*   **Liên bộ, liên quan hệ**: Số lượng người đang được xếp vào phòng không được vượt quá giới hạn sức chứa (`capacity`) của phòng đó. *(Trigger: `trg_check_room_capacity`)*
*   **RBTV Chu trình**: Bác sĩ được bổ nhiệm làm Trưởng khoa (`head_doctor_id` trong `Departments`) thì bắt buộc phải thuộc danh sách biên chế của chính khoa đó. Khi bác sĩ rời khỏi khoa, chức vụ trưởng khoa tự động gỡ bỏ. *(Trigger: `trg_check_head_doctor` và `trg_check_doctor_leave_dept`)*
*   **Thuộc tính tổng hợp**: Tổng tiền thanh toán trên hóa đơn (`Billing.total_amount`) tự động tính tổng từ: (Tiền phí khám của bác sĩ) + (Giá thuốc x Số lượng kê trong ngày). Nếu không có bác sĩ, phí khám mặc định là 0. *(Trigger: `trg_calculate_billing_total`)*

## Hướng dẫn Cài đặt & Chạy
1. Đổi tên file `.env.example` thành `.env` và điền password thực tế của database PostgreSQL của bạn.
2. Cài đặt các thư viện Python: 
   ```bash
   pip install -r requirements.txt
   ```
3. Tạo CSDL `hospital` trên hệ thống PostgreSQL của bạn.
4. Chạy lệnh tự động hóa toàn bộ quá trình (Drop/Tạo schema, sinh dữ liệu giả, và kiểm thử):
   ```bash
   python run_all.py
   ```
   *(Hoặc bạn có thể chạy riêng `psql -f schema.sql` và sau đó chạy `python generate_fake_data.py`).*

## Kết quả Kiểm thử
Tất cả các RBTV phức tạp đã được kiểm thử để đảm bảo tính đúng đắn khi phát sinh lỗi.
Mã kiểm thử chi tiết nằm trong thư mục `tests/`:
- `tests/test_constraints.sql`: Chứa kịch bản SQL test insert khi `doctor_id = NULL` hoặc test các trigger đặc biệt khác.
- Script sinh dữ liệu giả tự động chặn các ngày hẹn nằm trong tương lai, đảm bảo dữ liệu demo luôn logic.

## Ghi chú
- Phần API backend và giao diện Demo Web sẽ được thêm vào ở giai đoạn sau.
- Link Render (hoặc nền tảng cloud tương tự) sẽ được cập nhật tại đây khi deploy.
