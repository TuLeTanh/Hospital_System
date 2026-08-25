# Kiến trúc hệ thống — Hospital DB Chatbot (NL2SQL)

## Mục tiêu
Đồ án môn Cơ sở dữ liệu 1: thiết kế CSDL bệnh viện (chuẩn hóa, đầy đủ ràng buộc)
+ chatbot cho phép hỏi bằng ngôn ngữ tự nhiên, hiển thị kết quả và câu lệnh SQL
được sinh ra tương ứng.

## 4 tầng kiến trúc

### 1. Data layer — Database (SQL Server / PostgreSQL)
- Schema 21 bảng: Patients, Doctors, Departments, Doctor_Department (N-N),
  Appointments, Medical_Records, Billing, Staff, Nurses, Workers, Medicine,
  Pharmacy, Blood_Bank, Room_Types, Rooms, Room_Assignments, Cleaning_Service,
  Prescription, Ambulance, Ambulance_Log, Medical_Records_Medicine.
- Data được sinh thêm bằng Faker (Python) để đủ số lượng cho demo (xem
  02_milestone.md, Tuần 2).
- Toàn bộ ràng buộc toàn vẹn (RBTV) áp dụng ở tầng này — xem file
  03_luu_y_ap_dung_mon_hoc.md để map từng loại RBTV đã học vào schema cụ thể.

### 2. Backend API
- Nhận câu hỏi tự nhiên từ Frontend.
- Gọi tầng NL2SQL engine để lấy câu SQL được sinh ra.
- **Validate SQL trước khi chạy**: chỉ cho phép SELECT, chặn
  DROP/DELETE/UPDATE/INSERT/ALTER.
- Thực thi SQL trên Database, trả về: (a) kết quả dạng bảng, (b) câu SQL đã chạy.

### 3. NL2SQL engine (RAG + LLM)
- **Schema store**: mô tả từng bảng/cột (tên, kiểu, ý nghĩa, quan hệ FK) được
  lưu dưới dạng có thể retrieve.
- **RAG retrieval**: khi có câu hỏi, retrieve ra những bảng/cột liên quan nhất
  (giảm nhiễu, thay vì nhét cả 21 bảng vào mỗi prompt). Với quy mô 21 bảng,
  RAG không bắt buộc về hiệu năng nhưng được giữ lại để thực hành kỹ thuật
  retrieval (embedding mô tả bảng + semantic search chọn top-k bảng liên quan).
- **Prompt builder**: ghép schema liên quan (dạng lược đồ quan hệ
  R(A1, A2, …, An), khóa chính gạch dưới — đúng ký hiệu đã học ở Chương 2) +
  vài ví dụ NL → SQL mẫu (few-shot) + câu hỏi của người dùng.
- **LLM call**: gọi API sinh câu SQL từ prompt trên.

### 4. Frontend (Web UI)
- Xem trực tiếp các bảng data thô.
- Thanh tìm kiếm nhập câu hỏi tự nhiên (vd: "bệnh nhân nằm khoa Tim mạch
  trong tháng 8").
- Kết quả trả về hiển thị dạng bảng (giống kết quả SELECT thật).
- Nút/toggle "Xem SQL" hiển thị câu lệnh SQL đã sinh và thực thi.

## Luồng xử lý
Người dùng → Frontend → Backend API → NL2SQL engine (RAG chọn schema liên
quan → LLM sinh SQL) → Backend validate & thực thi trên Database → kết quả +
câu SQL trả ngược về Frontend.

## Lưu ý an toàn
- SQL sinh ra bởi LLM chỉ được thực thi ở chế độ read-only (SELECT).
- Nên giới hạn timeout / LIMIT số dòng trả về để tránh query nặng khi demo.
