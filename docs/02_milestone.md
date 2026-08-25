# Milestone — 7 tuần

## Tuần 1 — Chốt yêu cầu & schema
- Vẽ ERD 21 bảng, viết 15-20 câu hỏi NL kèm SQL đúng làm test case.
- Viết DDL + tạo schema thật trên PostgreSQL/SQL Server (dựa trên
  reference/Table_Creation.sql, điều chỉnh lại theo RBTV đã map ở
  03_luu_y_ap_dung_mon_hoc.md).

## Tuần 2 — Data
- Viết script Faker sinh 50-100 dòng/bảng lõi (Patients, Appointments,
  Medical_Records...), đảm bảo FK khớp giữa các bảng (sinh Patients/Doctors
  trước, lưu list ID, dùng lại khi sinh bảng phụ thuộc).
- Insert & kiểm tra: chạy thử vài query tay để chắc data hợp lý (join,
  aggregate ra kết quả có ý nghĩa, không phải 1-1 trơ trọi).

## Tuần 3 — Backend cơ bản
- Endpoint thực thi SQL, kết nối DB, trả kết quả dạng bảng.
- Validate SQL an toàn: chặn lệnh ngoài SELECT trước khi thực thi.

## Tuần 4 — NL2SQL engine
- Xây RAG retrieve schema: lưu mô tả bảng/cột, retrieve phần liên quan theo
  câu hỏi.
- Tích hợp LLM sinh SQL: prompt gồm schema liên quan + few-shot + câu hỏi,
  gọi API sinh SQL.

## Tuần 5 — Test
- Chạy lại bộ 15-20 câu hỏi mẫu ở Tuần 1, so SQL sinh ra vs SQL đúng, sửa lỗi.
- Xử lý edge case: câu hỏi mơ hồ, không có kết quả, SQL sai cú pháp.

## Tuần 6 — Frontend
- Xây bảng xem data, thanh search, nút toggle xem SQL.
- Ghép nối full pipeline: Frontend gọi Backend, hiển thị kết quả + SQL
  end-to-end.

## Tuần 7 — Báo cáo & demo
- Viết báo cáo: giải thích thiết kế schema, lý do chuẩn hóa, các RBTV đã áp
  dụng (kèm bảng tầm ảnh hưởng cho vài ràng buộc quan trọng), kiến trúc
  NL2SQL.
- Chuẩn bị demo: chọn sẵn vài câu hỏi ấn tượng, quay video dự phòng nếu mạng
  lỗi lúc thuyết trình.

> Timeline mang tính tham khảo — điều chỉnh lại nếu deadline thực tế gấp/dài
> hơn 7 tuần.
