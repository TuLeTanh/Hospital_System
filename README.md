# Hệ thống Chatbot Y tế (NL2SQL) - Bệnh viện 🏥

Hệ thống quản lý cơ sở dữ liệu bệnh viện tích hợp Chatbot AI hỗ trợ truy vấn dữ liệu bằng ngôn ngữ tự nhiên (NL2SQL). Người dùng (bác sĩ, quản trị viên) có thể đặt câu hỏi bằng tiếng Việt, hệ thống sẽ tự động chuyển đổi thành câu lệnh PostgreSQL và hiển thị kết quả trực quan.

Đây là Đồ án môn học Cơ sở dữ liệu, tập trung vào việc thiết kế cấu trúc CSDL chuẩn hóa, ràng buộc toàn vẹn phức tạp, và áp dụng AI (RAG + LLM) để tăng cường trải nghiệm truy xuất dữ liệu.

## 🚀 Công nghệ sử dụng
- **Backend:** Python, FastAPI
- **Frontend:** React, TypeScript, Vite, Tailwind CSS (hoặc CSS thuần)
- **Database:** PostgreSQL
- **AI/LLM Provider:** Cohere (Command R+) kết hợp kỹ thuật RAG (Retrieval-Augmented Generation)

## 📊 Sơ đồ Thực thể Liên kết (ERD)

Lược đồ cơ sở dữ liệu của hệ thống quản lý bệnh viện:

```mermaid
erDiagram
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
```
*(Ghi chú: GitHub hỗ trợ hiển thị trực tiếp sơ đồ Mermaid ở trên).*

## ✨ Tính năng nổi bật
- **Hỏi đáp CSDL bằng Tiếng Việt (NL2SQL):** Chuyển câu hỏi tự nhiên thành câu truy vấn SQL chính xác cao bằng kỹ thuật RAG.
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
[link demo] *(Sẽ cập nhật sau)*

## 📂 Cấu trúc thư mục

```text
.
├── backend/               # Mã nguồn Backend (FastAPI, RAG logic, Prompt xử lý LLM)
├── database/              # Các script SQL (Schema, Seed data, Ràng buộc RBTV)
├── docs/                  # Tài liệu phân tích thiết kế, báo cáo kiểm thử
├── frontend/              # Mã nguồn Frontend (React, Vite, UI Components)
├── reference/             # Các tài nguyên tham khảo thêm (DB Schema bản SQL Server cũ)
├── .env.example           # File cấu hình mẫu chứa các biến môi trường
├── build_corpus.py        # Script tạo Index/Vector cho hệ thống RAG
├── README.md              # Tài liệu hướng dẫn này
└── requirements.txt       # Danh sách thư viện Python
```
