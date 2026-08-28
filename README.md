# Hệ thống Chatbot Y tế (NL2SQL) - Bệnh viện 🏥

Hệ thống quản lý cơ sở dữ liệu bệnh viện tích hợp Chatbot AI hỗ trợ truy vấn dữ liệu bằng ngôn ngữ tự nhiên (NL2SQL). Người dùng (bác sĩ, quản trị viên) có thể đặt câu hỏi bằng tiếng Việt, hệ thống sẽ tự động chuyển đổi thành câu lệnh PostgreSQL và hiển thị kết quả trực quan.

Đây là Đồ án môn học Cơ sở dữ liệu, tập trung vào việc thiết kế cấu trúc CSDL chuẩn hóa, ràng buộc toàn vẹn phức tạp, và áp dụng AI (RAG + LLM) để tăng cường trải nghiệm truy xuất dữ liệu.

## 🚀 Công nghệ sử dụng
- **Backend:** Python, FastAPI
- **Frontend:** React, TypeScript, Vite, Tailwind CSS (hoặc CSS thuần)
- **Database:** PostgreSQL
- **AI/LLM Provider:** Cohere (Command R+) kết hợp kỹ thuật RAG (Retrieval-Augmented Generation)

## 📊 Sơ đồ Thực thể Liên kết (ERD)

### 1. Nhóm Khám chữa bệnh
![ERD Khám chữa bệnh](docs/erd-kham-chua-benh.png)

### 2. Nhóm Nội trú & Nhân sự
![ERD Nội trú & Nhân sự](docs/erd-noi-tru-nhan-su.png)

### 3. Nhóm Hỗ trợ & Thanh toán
![ERD Hỗ trợ & Thanh toán](docs/erd-ho-tro-thanh-toan.png)

> **Ghi chú về Thiết kế (Cardinality):** Sơ đồ trên phản ánh chính xác 100% cấu trúc của Database hiện tại (được xuất tự động từ `information_schema`). Có 3 mối quan hệ về mặt nghiệp vụ là 1-1 nhưng trên sơ đồ lại hiển thị Max Cardinality là `n` ở phía Parent: `Staff` → `Nurses`, `Staff` → `Workers`, và `Doctors` → `Departments` (trưởng khoa). Lý do là vì Schema hiện tại chưa được cài đặt ràng buộc `UNIQUE` trên các cột khóa ngoại tương ứng (`staff_id`, `head_doctor_id`). Do đó, CSDL vẫn đang cho phép 1-n, và ERD phản ánh đúng thực tế kỹ thuật này.

## 📋 Danh sách bảng dữ liệu

Dưới đây là danh sách toàn bộ 21 bảng trong CSDL:

| Tên bảng | Mô tả |
|----------|-------|
| `Patients` | Bệnh nhân - Thông tin cá nhân cơ bản của người bệnh. |
| `Doctors` | Bác sĩ - Danh sách và thông tin chi tiết của bác sĩ. |
| `Departments` | Khoa/Phòng ban - Danh sách các chuyên khoa trong bệnh viện. |
| `Doctor_Department` | Phân công bác sĩ - Bảng trung gian liên kết bác sĩ thuộc các khoa nào. |
| `Appointments` | Cuộc hẹn/Khám bệnh - Lịch hẹn hoặc lịch khám của bệnh nhân với bác sĩ. |
| `Medical_Records` | Bệnh án - Hồ sơ bệnh án ghi chép chẩn đoán và điều trị của bệnh nhân. |
| `Billing` | Hóa đơn - Hóa đơn thanh toán cho các dịch vụ và thuốc. |
| `Staff` | Nhân viên - Thông tin chung của nhân viên bệnh viện (không phải bác sĩ). |
| `Nurses` | Y tá - Thông tin chi tiết của y tá (kế thừa/tham chiếu từ Staff). |
| `Workers` | Công nhân viên - Nhân viên hỗ trợ khác (tạp vụ/bảo vệ...) (kế thừa từ Staff). |
| `Medicine` | Thuốc - Danh mục các loại thuốc có trong bệnh viện. |
| `Pharmacy` | Nhà thuốc - Quản lý tồn kho thuốc. |
| `Blood_Bank` | Ngân hàng máu - Quản lý kho máu dự trữ. |
| `Room_Types` | Loại phòng - Phân loại phòng bệnh (VIP, thường...). |
| `Rooms` | Phòng bệnh - Danh sách phòng bệnh cụ thể theo từng loại. |
| `Room_Assignments` | Xếp phòng nội trú - Lịch sử và thông tin phân công bệnh nhân vào phòng nội trú. |
| `Cleaning_Service` | Dịch vụ dọn dẹp - Phân công nhân viên tạp vụ dọn dẹp các phòng. |
| `Prescription` | Đơn thuốc - Các đơn thuốc được bác sĩ kê (liên kết với Medical_Records). |
| `Ambulance` | Xe cứu thương - Danh sách xe cứu thương của bệnh viện. |
| `Ambulance_Log` | Nhật ký cứu thương - Lịch sử điều phối và sử dụng xe cứu thương. |
| `Medical_Records_Medicine` | Chi tiết đơn thuốc - Bảng trung gian lưu chi tiết thuốc được sử dụng trong một bệnh án. |

> Xem dữ liệu thật của từng bảng trực tiếp qua tính năng **Danh sách bảng** trên [demo frontend](https://hospital-system-1-d7q0.onrender.com)

## ✨ Tính năng nổi bật
- **Hỏi đáp CSDL bằng Tiếng Việt (NL2SQL):** Chuyển câu hỏi tự nhiên thành câu truy vấn SQL chính xác cao bằng kỹ thuật RAG.
- **Câu hỏi mẫu & Danh sách bảng:** Cung cấp sẵn các truy vấn mẫu để dễ dàng demo; đi kèm tính năng xem trực tiếp dữ liệu gốc của từng bảng (như `billing`, `appointments`...) để đối chiếu kết quả.
- **Ràng buộc toàn vẹn chặt chẽ (RBTV):** Cài đặt đầy đủ các Trigger và Function trong PostgreSQL (liên thuộc tính, chu trình, thuộc tính tổng hợp).
- **Quản lý toàn diện:** Bao quát từ quy trình khám chữa bệnh, kê đơn thuốc, xếp lịch làm việc, đến theo dõi giường bệnh và xe cứu thương.

## 🛠 Hướng dẫn Cài đặt & Chạy Local

### 1. Yêu cầu hệ thống
- **Node.js** (v18 trở lên)
- **Python** (v3.10 trở lên)
- **PostgreSQL** (v16 trở lên)

### 2. Thiết lập Database
1. Cài đặt và khởi động PostgreSQL.
2. Tạo database tên `hospital` (hoặc tên tùy ý):
   ```sql
   CREATE DATABASE hospital;
   ```
3. Khởi tạo cấu trúc bảng và ràng buộc: Mở terminal/psql và chạy file `database/schema.sql`.
4. Import dữ liệu mẫu: Chạy file `database/seed_data.sql` (hoặc chạy script `database/generate_fake_data.py` để tự động sinh dữ liệu mới).
5. Thiết lập quyền Read-Only (Khuyến nghị cho AI): Chạy file `database/setup_readonly_role.sql` để tạo User chỉ có quyền đọc.

### 3. Thiết lập Backend (Python / FastAPI)
1. Mở thư mục gốc của dự án.
2. Tạo môi trường ảo và cài đặt thư viện:
   ```bash
   python -m venv venv
   source venv/bin/activate  # Trên Windows: venv\Scripts\activate
   pip install -r requirements.txt
   ```
3. Tạo file `.env` tại thư mục gốc bằng cách copy nội dung từ `.env.example`:
   ```bash
   cp .env.example .env
   ```
4. Điền các thông tin trong `.env`:
   - `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER`, `DB_PASSWORD`
   - `COHERE_API_KEY`: API Key lấy từ Cohere.
5. Chạy server backend:
   ```bash
   uvicorn backend.main:app --reload
   ```

### 4. Thiết lập Frontend (React / Vite)
1. Mở một terminal mới, chuyển hướng vào thư mục `frontend/`:
   ```bash
   cd frontend
   ```
2. Cài đặt gói thư viện NPM:
   ```bash
   npm install
   ```
3. Chạy môi trường phát triển:
   ```bash
   npm run dev
   ```

## 🌐 Demo
- **Repository:** [https://github.com/TuLeTanh/Hospital_System](https://github.com/TuLeTanh/Hospital_System)
- **Frontend (Demo chính):** [https://hospital-system-1-d7q0.onrender.com](https://hospital-system-1-d7q0.onrender.com)
- **Backend API:** [https://hospital-system-qbky.onrender.com](https://hospital-system-qbky.onrender.com)
## 📂 Cấu trúc thư mục

```text
.
├── backend/               # Mã nguồn Backend (FastAPI, RAG logic, Prompt xử lý LLM)
├── database/              # Các script SQL (Schema, Seed data, Ràng buộc RBTV)
├── docs/                  # Tài liệu phân tích thiết kế, báo cáo kiểm thử, sơ đồ ERD, dữ liệu trung gian
├── frontend/              # Mã nguồn Frontend (React, Vite, UI Components)
├── reference/             # Các tài nguyên tham khảo thêm (DB Schema bản SQL Server cũ)
├── scripts/               # Các script tiện ích (xuất schema, vẽ ERD, chạy test). Chạy từ gốc repo: `python scripts/<tên_file>.py`
├── .env.example           # File cấu hình mẫu chứa các biến môi trường
├── build_corpus.py        # Script tạo Index/Vector cho hệ thống RAG
├── README.md              # Tài liệu hướng dẫn này
└── requirements.txt       # Danh sách thư viện Python
```
