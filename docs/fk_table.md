| Bảng con (Child) | Cột FK | Bảng cha (Parent) | Nullable? (0 hay 1) | Unique/PK? (1 hay n) | Bản số (Parent) | Bản số (Child) |
|---|---|---|---|---|---|---|
| doctor_department | doctor_id | doctors | NOT NULL | NONE | 0,n | 1,1 |
| doctor_department | department_id | departments | NOT NULL | NONE | 0,n | 1,1 |
| departments | head_doctor_id | doctors | NULL | NONE | 0,n | 0,1 |
| appointments | patient_id | patients | NOT NULL | NONE | 0,n | 1,1 |
| appointments | doctor_id | doctors | NULL | NONE | 0,n | 0,1 |
| medical_records | patient_id | patients | NOT NULL | NONE | 0,n | 1,1 |
| medical_records | doctor_id | doctors | NULL | NONE | 0,n | 0,1 |
| medical_records | appointment_id | appointments | NULL | NONE | 0,n | 0,1 |
| billing | patient_id | patients | NOT NULL | NONE | 0,n | 1,1 |
| billing | appointment_id | appointments | NULL | NONE | 0,n | 0,1 |
| staff | department_id | departments | NULL | NONE | 0,n | 0,1 |
| nurses | staff_id | staff | NOT NULL | NONE | 0,n | 1,1 |
| workers | staff_id | staff | NULL | NONE | 0,n | 0,1 |
| pharmacy | medicine_id | medicine | NULL | NONE | 0,n | 0,1 |
| pharmacy | patient_id | patients | NULL | NONE | 0,n | 0,1 |
| rooms | room_type_id | room_types | NULL | NONE | 0,n | 0,1 |
| room_assignments | room_id | rooms | NULL | NONE | 0,n | 0,1 |
| room_assignments | staff_id | staff | NULL | NONE | 0,n | 0,1 |
| room_assignments | patient_id | patients | NULL | NONE | 0,n | 0,1 |
| cleaning_service | room_id | rooms | NULL | NONE | 0,n | 0,1 |
| cleaning_service | staff_id | staff | NULL | NONE | 0,n | 0,1 |
| prescription | patient_id | patients | NOT NULL | NONE | 0,n | 1,1 |
| prescription | doctor_id | doctors | NOT NULL | NONE | 0,n | 1,1 |
| ambulance | driver_id | staff | NULL | NONE | 0,n | 0,1 |
| ambulance_log | ambulance_id | ambulance | NULL | NONE | 0,n | 0,1 |
| ambulance_log | patient_id | patients | NULL | NONE | 0,n | 0,1 |
| medical_records_medicine | record_id | medical_records | NOT NULL | NONE | 0,n | 1,1 |
| medical_records_medicine | medicine_id | medicine | NOT NULL | NONE | 0,n | 1,1 |
