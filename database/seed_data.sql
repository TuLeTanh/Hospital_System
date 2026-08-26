-- Seed data for Hospital DB

SET session_replication_role = replica;

-- Data for ambulance
INSERT INTO "ambulance" ("ambulance_id", "ambulance_number", "availability", "driver_id", "last_service_date") OVERRIDING SYSTEM VALUE VALUES (1, 'AMB-10', 'Maintenance', 20, '2026-08-23');
INSERT INTO "ambulance" ("ambulance_id", "ambulance_number", "availability", "driver_id", "last_service_date") OVERRIDING SYSTEM VALUE VALUES (2, 'AMB-11', 'Available', 12, '2026-08-23');
INSERT INTO "ambulance" ("ambulance_id", "ambulance_number", "availability", "driver_id", "last_service_date") OVERRIDING SYSTEM VALUE VALUES (3, 'AMB-12', 'Available', 12, '2026-08-23');
INSERT INTO "ambulance" ("ambulance_id", "ambulance_number", "availability", "driver_id", "last_service_date") OVERRIDING SYSTEM VALUE VALUES (4, 'AMB-13', 'Available', 30, '2026-08-23');
INSERT INTO "ambulance" ("ambulance_id", "ambulance_number", "availability", "driver_id", "last_service_date") OVERRIDING SYSTEM VALUE VALUES (5, 'AMB-14', 'Available', 14, '2026-08-23');

-- Data for ambulance_log
INSERT INTO "ambulance_log" ("log_id", "ambulance_id", "patient_id", "pickup_location", "dropoff_location", "pickup_time", "dropoff_time", "status") OVERRIDING SYSTEM VALUE VALUES (1, 2, 21, '10253 Gary Junctions
Sherryfurt, AL 48612', 'PSC 4875, Box 5459
APO AA 33703', '2026-06-01 03:58:07', '2026-06-01 05:05:07', 'Completed');
INSERT INTO "ambulance_log" ("log_id", "ambulance_id", "patient_id", "pickup_location", "dropoff_location", "pickup_time", "dropoff_time", "status") OVERRIDING SYSTEM VALUE VALUES (2, 3, 11, '745 Patricia Turnpike Apt. 364
Wiseberg, NM 51488', '5400 Elizabeth Ford
Colechester, AR 89587', '2026-03-14 15:38:47', '2026-03-14 15:54:47', 'Canceled');
INSERT INTO "ambulance_log" ("log_id", "ambulance_id", "patient_id", "pickup_location", "dropoff_location", "pickup_time", "dropoff_time", "status") OVERRIDING SYSTEM VALUE VALUES (3, 5, 28, '123 Dakota Station Apt. 897
Aprilport, AR 75254', '1204 Harry Greens Apt. 634
Jessicashire, FL 55046', '2026-02-01 11:00:04', '2026-02-01 12:14:04', 'Canceled');
INSERT INTO "ambulance_log" ("log_id", "ambulance_id", "patient_id", "pickup_location", "dropoff_location", "pickup_time", "dropoff_time", "status") OVERRIDING SYSTEM VALUE VALUES (4, 4, 5, '471 James Islands
Natashafort, TX 02211', '6044 Perry Parkway Suite 782
Dustinview, MO 89246', '2026-01-27 15:47:29', '2026-01-27 17:09:29', 'Completed');
INSERT INTO "ambulance_log" ("log_id", "ambulance_id", "patient_id", "pickup_location", "dropoff_location", "pickup_time", "dropoff_time", "status") OVERRIDING SYSTEM VALUE VALUES (5, 5, 7, '358 Johnson Tunnel Apt. 526
Susanmouth, MI 63128', '902 Jennifer Trafficway
New Matthewberg, IN 64296', '2025-10-23 06:34:07', '2025-10-23 07:03:07', 'Completed');
INSERT INTO "ambulance_log" ("log_id", "ambulance_id", "patient_id", "pickup_location", "dropoff_location", "pickup_time", "dropoff_time", "status") OVERRIDING SYSTEM VALUE VALUES (6, 5, 5, '87265 Montgomery Parkways Apt. 932
Barbarabury, AK 16935', '0438 Brian Loop Suite 373
Espinozashire, GU 49716', '2026-03-07 13:53:47', '2026-03-07 14:57:47', 'Completed');
INSERT INTO "ambulance_log" ("log_id", "ambulance_id", "patient_id", "pickup_location", "dropoff_location", "pickup_time", "dropoff_time", "status") OVERRIDING SYSTEM VALUE VALUES (7, 4, 39, '1899 Sheri Dam
East Crystal, MN 64022', '13703 Linda Unions Suite 576
New Heather, VA 29864', '2026-01-18 16:30:37', '2026-01-18 16:59:37', 'Completed');
INSERT INTO "ambulance_log" ("log_id", "ambulance_id", "patient_id", "pickup_location", "dropoff_location", "pickup_time", "dropoff_time", "status") OVERRIDING SYSTEM VALUE VALUES (8, 4, 14, '6633 Smith Mission
South Jordanland, OR 76162', '87070 Patel Orchard
Georgeton, NC 60528', '2025-10-01 08:22:32', '2025-10-01 09:28:32', 'In Progress');
INSERT INTO "ambulance_log" ("log_id", "ambulance_id", "patient_id", "pickup_location", "dropoff_location", "pickup_time", "dropoff_time", "status") OVERRIDING SYSTEM VALUE VALUES (9, 1, 10, '214 Nelson Rapid
Lake Cynthiamouth, NY 95088', '5528 Martin Field Apt. 240
West Pamela, NE 28046', '2026-05-15 16:03:01', '2026-05-15 16:57:01', 'Completed');
INSERT INTO "ambulance_log" ("log_id", "ambulance_id", "patient_id", "pickup_location", "dropoff_location", "pickup_time", "dropoff_time", "status") OVERRIDING SYSTEM VALUE VALUES (10, 5, 26, 'PSC 7516, Box 9778
APO AP 33346', '447 Collier Rue
Lake Thomas, FL 12323', '2026-04-20 02:14:35', '2026-04-20 03:21:35', 'In Progress');
INSERT INTO "ambulance_log" ("log_id", "ambulance_id", "patient_id", "pickup_location", "dropoff_location", "pickup_time", "dropoff_time", "status") OVERRIDING SYSTEM VALUE VALUES (11, 5, 36, '03337 Alyssa Ports
Bennettberg, NM 70092', '37043 Andrew River
South Josephberg, OK 70098', '2025-09-16 21:51:20', '2025-09-16 23:30:20', 'Completed');
INSERT INTO "ambulance_log" ("log_id", "ambulance_id", "patient_id", "pickup_location", "dropoff_location", "pickup_time", "dropoff_time", "status") OVERRIDING SYSTEM VALUE VALUES (12, 4, 46, '454 Johnson Route Suite 959
Lake Davidstad, DE 98425', '4050 Hicks Point
New Caitlin, GA 74083', '2025-12-27 01:14:15', '2025-12-27 02:47:15', 'In Progress');
INSERT INTO "ambulance_log" ("log_id", "ambulance_id", "patient_id", "pickup_location", "dropoff_location", "pickup_time", "dropoff_time", "status") OVERRIDING SYSTEM VALUE VALUES (13, 3, 22, '774 Osborn Skyway Apt. 672
South Connie, OH 50193', '0037 Marquez Field Suite 711
West Darius, NJ 78335', '2026-02-07 06:11:11', '2026-02-07 07:12:11', 'Canceled');
INSERT INTO "ambulance_log" ("log_id", "ambulance_id", "patient_id", "pickup_location", "dropoff_location", "pickup_time", "dropoff_time", "status") OVERRIDING SYSTEM VALUE VALUES (14, 3, 27, '890 Brian Orchard
Michaelhaven, OR 64552', '4726 Lauren Gardens Suite 819
Estesside, GU 18466', '2026-06-14 16:39:32', '2026-06-14 17:32:32', 'Canceled');
INSERT INTO "ambulance_log" ("log_id", "ambulance_id", "patient_id", "pickup_location", "dropoff_location", "pickup_time", "dropoff_time", "status") OVERRIDING SYSTEM VALUE VALUES (15, 1, 10, 'Unit 3823 Box 7092
DPO AP 29273', '0002 Timothy Brooks
West Debramouth, AR 05803', '2026-08-07 08:08:09', '2026-08-07 09:51:09', 'Completed');
INSERT INTO "ambulance_log" ("log_id", "ambulance_id", "patient_id", "pickup_location", "dropoff_location", "pickup_time", "dropoff_time", "status") OVERRIDING SYSTEM VALUE VALUES (16, 3, 21, '6396 Jamie Wall
Johnsonfurt, NH 70222', '564 Diana Lakes Apt. 802
East Morganberg, CO 25439', '2026-04-19 06:09:48', '2026-04-19 06:59:48', 'In Progress');
INSERT INTO "ambulance_log" ("log_id", "ambulance_id", "patient_id", "pickup_location", "dropoff_location", "pickup_time", "dropoff_time", "status") OVERRIDING SYSTEM VALUE VALUES (17, 4, 50, '31776 Marvin Alley Apt. 418
Brandonshire, VI 43983', '028 Cox Shores
Port Larryfort, KS 56014', '2025-10-30 17:15:34', '2025-10-30 19:11:34', 'Canceled');
INSERT INTO "ambulance_log" ("log_id", "ambulance_id", "patient_id", "pickup_location", "dropoff_location", "pickup_time", "dropoff_time", "status") OVERRIDING SYSTEM VALUE VALUES (18, 3, 16, '8964 Zachary Locks Apt. 610
Adamsfort, OK 12306', '69003 Munoz Plains Apt. 695
Camerontown, AR 67438', '2026-01-11 04:15:35', '2026-01-11 05:21:35', 'In Progress');
INSERT INTO "ambulance_log" ("log_id", "ambulance_id", "patient_id", "pickup_location", "dropoff_location", "pickup_time", "dropoff_time", "status") OVERRIDING SYSTEM VALUE VALUES (19, 1, 14, 'USS Holmes
FPO AA 08224', '8760 Hernandez Camp Apt. 624
North Susanshire, SC 39086', '2026-01-26 02:36:01', '2026-01-26 04:23:01', 'In Progress');
INSERT INTO "ambulance_log" ("log_id", "ambulance_id", "patient_id", "pickup_location", "dropoff_location", "pickup_time", "dropoff_time", "status") OVERRIDING SYSTEM VALUE VALUES (20, 5, 35, '8297 Lozano Garden Apt. 297
Meganport, VT 13746', '48562 Bryan Stravenue
New Danieltown, MN 38475', '2025-08-29 19:58:00', '2025-08-29 21:12:00', 'In Progress');

-- Data for appointments
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (1, 48, 4, '2022-08-06', '13:17:09', 'Traditional industry give eye mention officer.', 'Scheduled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (2, 8, 12, '2025-11-04', '18:39:53', 'Participant cup money.', 'Canceled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (3, 36, 8, '2025-07-06', '04:22:48', 'Develop investment short education whose method important.', 'Canceled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (4, 4, 8, '2026-06-06', '07:22:12', 'Keep seat city.', 'Canceled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (5, 17, 4, '2024-11-17', '05:25:53', 'Think these huge without interest.', 'Canceled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (6, 31, 4, '2026-03-08', '17:16:18', 'Marriage fight organization.', 'Canceled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (7, 4, 13, '2026-07-29', '04:59:49', 'And sit cold sign home federal.', 'Canceled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (8, 28, 7, '2022-06-02', '18:34:20', 'Record agree security even eye.', 'Canceled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (9, 47, 1, '2023-03-25', '14:08:35', 'Civil end who ok learn wide.', 'Scheduled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (10, 14, 8, '2022-01-22', '17:27:19', 'Develop remember arrive.', 'Scheduled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (11, 46, 4, '2024-08-23', '18:46:50', 'Woman so serious true.', 'Scheduled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (12, 30, 12, '2024-01-22', '06:58:53', 'Fine movement serious.', 'Completed', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (13, 37, 14, '2024-11-29', '23:20:15', 'Growth and present responsibility.', 'Scheduled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (14, 20, 6, '2020-01-14', '15:12:47', 'Media accept cost behavior.', 'Canceled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (15, 7, 4, '2021-11-01', '17:10:45', 'Important peace notice structure government son.', 'Completed', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (16, 8, 8, '2021-02-06', '22:59:30', 'Very sound we choose.', 'Canceled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (17, 15, 12, '2026-05-20', '23:23:16', 'Under wife wear large head.', 'Scheduled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (18, 6, 12, '2021-06-23', '17:06:54', 'Dream economic any.', 'Completed', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (19, 38, 16, '2020-07-05', '17:41:12', 'Employee too number.', 'Canceled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (20, 9, 12, '2021-04-08', '02:34:04', 'Major improve traditional.', 'Canceled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (21, 37, 4, '2021-08-03', '17:55:42', 'Attack concern kid author ten.', 'Scheduled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (22, 23, 5, '2025-07-19', '13:28:06', 'Traditional writer cost.', 'Completed', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (23, 34, 15, '2023-11-08', '00:59:15', 'Send pressure prevent.', 'Scheduled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (24, 20, 3, '2025-08-09', '18:45:18', 'Face south employee history.', 'Scheduled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (25, 4, 1, '2026-08-05', '21:13:55', 'Similar event peace population tough entire.', 'Completed', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (26, 12, 6, '2026-02-07', '19:41:39', 'Son matter several.', 'Scheduled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (27, 3, 18, '2020-03-09', '09:52:16', 'Administration cultural themselves particularly of.', 'Completed', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (28, 44, 3, '2021-09-14', '11:21:25', 'Dream hold who film hit.', 'Scheduled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (29, 22, 10, '2026-06-13', '20:14:23', 'Help life sort boy rock box.', 'Completed', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (30, 35, 1, '2022-12-18', '09:17:37', 'Able science bit add number.', 'Canceled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (31, 21, 19, '2021-03-24', '20:55:28', 'Itself gun week.', 'Scheduled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (32, 7, 4, '2020-02-03', '12:07:24', 'Hard reveal first capital admit find.', 'Canceled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (33, 30, 3, '2022-11-09', '06:53:43', 'Believe system as trial product page.', 'Canceled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (34, 33, 2, '2026-04-29', '12:56:56', 'Practice situation officer because military.', 'Completed', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (35, 48, 7, '2024-06-01', '01:39:38', 'Scene central color four true.', 'Scheduled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (36, 41, 11, '2022-07-17', '20:44:42', 'Town benefit east young.', 'Completed', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (37, 37, 3, '2024-04-05', '16:57:01', 'Drive American issue treat loss.', 'Canceled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (38, 12, 14, '2023-02-02', '15:54:32', 'Former each particular.', 'Canceled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (39, 23, 2, '2026-04-19', '04:15:06', 'International per owner then.', 'Canceled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (40, 1, 16, '2024-03-06', '01:44:16', 'Several rule player buy contain.', 'Canceled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (41, 3, 2, '2026-01-01', '16:59:50', 'Around rich eight possible never evening.', 'Scheduled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (42, 38, 12, '2024-12-20', '13:26:39', 'Card continue continue nothing real growth.', 'Scheduled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (43, 29, 11, '2026-01-25', '22:16:05', 'Run majority serve check maybe.', 'Completed', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (44, 33, 7, '2025-06-14', '21:02:36', 'Way stuff partner.', 'Scheduled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (45, 3, 14, '2024-05-25', '04:47:06', 'Than just if rock.', 'Scheduled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (46, 36, 7, '2022-02-11', '09:26:02', 'Recent you of television recent.', 'Canceled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (47, 36, 11, '2022-12-22', '15:58:36', 'Accept according future tough town.', 'Completed', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (48, 42, 15, '2023-12-08', '04:35:13', 'Across million return same.', 'Canceled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (49, 27, 12, '2025-05-13', '16:14:01', 'Young TV create.', 'Completed', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (50, 7, 9, '2020-10-16', '15:27:55', 'Prevent group approach.', 'Scheduled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (51, 39, 3, '2024-11-09', '07:42:05', 'While result before.', 'Scheduled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (52, 6, 14, '2020-10-20', '19:24:55', 'Resource here later professional get.', 'Completed', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (53, 23, 1, '2025-07-12', '20:12:13', 'Structure recognize information surface over.', 'Completed', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (54, 40, 7, '2022-08-16', '03:46:04', 'Political care often blue deal.', 'Canceled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (55, 50, 12, '2025-10-03', '17:10:33', 'Owner eye music kitchen see animal.', 'Canceled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (56, 4, 2, '2026-05-26', '07:09:49', 'Program human decade push section theory.', 'Scheduled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (57, 10, 16, '2022-03-05', '13:47:20', 'Outside certain generation.', 'Completed', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (58, 30, 2, '2022-10-22', '16:02:35', 'So pick international.', 'Canceled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (59, 31, 12, '2026-04-08', '11:53:55', 'Account reveal car film.', 'Scheduled', '2026-08-24 10:40:04.948070');
INSERT INTO "appointments" ("appointment_id", "patient_id", "doctor_id", "appointment_date", "appointment_time", "purpose", "status", "created_at") OVERRIDING SYSTEM VALUE VALUES (60, 10, 15, '2024-07-18', '19:12:30', 'Always reason hear certainly.', 'Completed', '2026-08-24 10:40:04.948070');

-- Data for billing
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (1, 47, 9, 273.75, 'Pending', NULL, 'Rodriguez-Young', '2023-03-25 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (2, 3, 27, 492.23, 'Pending', NULL, 'Sutton-Cline', '2020-03-09 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (3, 17, 5, 310.40, 'Paid', '2024-12-14', 'Miller Group', '2024-11-17 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (4, 12, 26, 521.64, 'Pending', NULL, 'Gordon LLC', '2026-02-07 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (5, 7, 15, 345.95, 'Pending', NULL, 'Davis-Saunders', '2021-11-01 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (6, 30, 58, 153.49, 'Paid', '2022-11-09', 'James Ltd', '2022-10-22 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (7, 27, 49, 393.74, 'Pending', NULL, 'Mills-Johnson', '2025-05-13 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (8, 12, 26, 521.64, 'Pending', NULL, 'Rodriguez Inc', '2026-02-07 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (9, 7, 50, 457.32, 'Paid', '2026-02-24', 'Graves Group', '2020-10-16 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (10, 21, 31, 778.59, 'Pending', NULL, 'Elliott-Hughes', '2021-03-24 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (11, 48, 35, 375.75, 'Pending', NULL, 'Preston-Kerr', '2024-06-01 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (12, 50, 55, 484.35, 'Pending', NULL, 'Campbell-Smith', '2025-10-03 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (13, 6, 52, 214.52, 'Paid', '2025-09-02', 'Hood, Williams and Harrison', '2020-10-20 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (14, 20, 24, 228.69, 'Paid', '2026-03-11', 'Taylor, Reyes and Richmond', '2025-08-09 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (15, 12, 38, 154.34, 'Paid', '2026-02-07', 'Huynh-Rowe', '2023-02-02 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (16, 30, 12, 388.59, 'Paid', '2024-04-09', 'Zimmerman-Price', '2024-01-22 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (17, 41, 36, 194.52, 'Pending', NULL, 'Russell, Rivera and Richards', '2022-07-17 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (18, 38, 19, 753.83, 'Pending', NULL, 'Gonzalez-Mitchell', '2020-07-05 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (19, 12, 38, 154.34, 'Paid', '2024-10-27', 'Hensley and Sons', '2023-02-02 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (20, 31, 59, 487.19, 'Pending', NULL, 'Walton LLC', '2026-04-08 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (21, 6, 18, 388.59, 'Pending', NULL, 'Thomas-Dominguez', '2021-06-23 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (22, 1, 40, 780.19, 'Paid', '2024-07-03', 'Pierce-Blake', '2024-03-06 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (23, 36, 3, 635.73, 'Paid', '2025-07-07', 'Watson, Wong and Jones', '2025-07-06 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (24, 46, 11, 494.99, 'Pending', NULL, 'Clayton PLC', '2024-08-23 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (25, 44, 28, 228.69, 'Pending', NULL, 'Ramirez, Melton and Martinez', '2021-09-14 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (26, 8, 2, 748.36, 'Pending', NULL, 'Williams, Ibarra and Jones', '2025-11-04 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (27, 10, 60, 297.90, 'Paid', '2024-07-28', 'Torres Group', '2024-07-18 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (28, 41, 36, 194.52, 'Pending', NULL, 'Klein Ltd', '2022-07-17 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (29, 20, 24, 228.69, 'Pending', NULL, 'Pope Group', '2025-08-09 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (30, 17, 5, 310.40, 'Pending', NULL, 'Harris-Martin', '2024-11-17 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (31, 4, 25, 467.31, 'Paid', '2026-08-14', 'Prince, Braun and Rodriguez', '2026-08-05 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (32, 38, 19, 753.83, 'Paid', '2022-08-20', 'Owens-Johnson', '2020-07-05 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (33, 47, 9, 273.75, 'Pending', NULL, 'Phillips-Johnson', '2023-03-25 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (34, 36, 3, 635.73, 'Paid', '2026-08-21', 'Sullivan Inc', '2025-07-06 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (35, 23, 39, 398.95, 'Pending', NULL, 'Lee-Kim', '2026-04-19 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (36, 38, 19, 753.83, 'Paid', '2026-03-07', 'Thomas, Mays and Patterson', '2020-07-05 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (37, 30, 58, 153.49, 'Pending', NULL, 'Robinson, Morrison and Evans', '2022-10-22 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (38, 31, 6, 645.85, 'Paid', '2026-05-13', 'Fowler and Sons', '2026-03-08 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (39, 22, 29, 406.13, 'Pending', NULL, 'Aguilar, Smith and Mitchell', '2026-06-13 00:00:00');
INSERT INTO "billing" ("bill_id", "patient_id", "appointment_id", "total_amount", "payment_status", "payment_date", "insurance_provider", "created_at") OVERRIDING SYSTEM VALUE VALUES (40, 48, 1, 320.70, 'Paid', '2023-07-15', 'Nicholson, Harrington and Hayes', '2022-08-06 00:00:00');

-- Data for blood_bank
INSERT INTO "blood_bank" ("blood_id", "blood_type", "stock_quantity", "last_updated") OVERRIDING SYSTEM VALUE VALUES (1, 'A+', 42, '2026-08-23');
INSERT INTO "blood_bank" ("blood_id", "blood_type", "stock_quantity", "last_updated") OVERRIDING SYSTEM VALUE VALUES (2, 'A-', 87, '2026-08-23');
INSERT INTO "blood_bank" ("blood_id", "blood_type", "stock_quantity", "last_updated") OVERRIDING SYSTEM VALUE VALUES (3, 'B+', 19, '2026-08-23');
INSERT INTO "blood_bank" ("blood_id", "blood_type", "stock_quantity", "last_updated") OVERRIDING SYSTEM VALUE VALUES (4, 'B-', 56, '2026-08-23');
INSERT INTO "blood_bank" ("blood_id", "blood_type", "stock_quantity", "last_updated") OVERRIDING SYSTEM VALUE VALUES (5, 'AB+', 77, '2026-08-23');
INSERT INTO "blood_bank" ("blood_id", "blood_type", "stock_quantity", "last_updated") OVERRIDING SYSTEM VALUE VALUES (6, 'AB-', 81, '2026-08-23');
INSERT INTO "blood_bank" ("blood_id", "blood_type", "stock_quantity", "last_updated") OVERRIDING SYSTEM VALUE VALUES (7, 'O+', 53, '2026-08-23');
INSERT INTO "blood_bank" ("blood_id", "blood_type", "stock_quantity", "last_updated") OVERRIDING SYSTEM VALUE VALUES (8, 'O-', 21, '2026-08-23');

-- Data for cleaning_service
INSERT INTO "cleaning_service" ("service_id", "room_id", "service_date", "service_time", "staff_id", "notes") OVERRIDING SYSTEM VALUE VALUES (1, 12, '2026-08-23', '12:28:29', 7, 'System whole.');
INSERT INTO "cleaning_service" ("service_id", "room_id", "service_date", "service_time", "staff_id", "notes") OVERRIDING SYSTEM VALUE VALUES (2, 8, '2026-08-23', '21:39:59', 9, 'Notice church federal responsibility gun.');
INSERT INTO "cleaning_service" ("service_id", "room_id", "service_date", "service_time", "staff_id", "notes") OVERRIDING SYSTEM VALUE VALUES (3, 6, '2026-08-23', '19:48:06', 2, 'Quickly state.');
INSERT INTO "cleaning_service" ("service_id", "room_id", "service_date", "service_time", "staff_id", "notes") OVERRIDING SYSTEM VALUE VALUES (4, 1, '2026-08-23', '19:15:15', 2, 'Guy value statement simple.');
INSERT INTO "cleaning_service" ("service_id", "room_id", "service_date", "service_time", "staff_id", "notes") OVERRIDING SYSTEM VALUE VALUES (5, 9, '2026-08-23', '08:05:40', 7, 'Study anyone.');
INSERT INTO "cleaning_service" ("service_id", "room_id", "service_date", "service_time", "staff_id", "notes") OVERRIDING SYSTEM VALUE VALUES (6, 5, '2026-08-23', '20:54:54', 2, 'Summer stuff.');
INSERT INTO "cleaning_service" ("service_id", "room_id", "service_date", "service_time", "staff_id", "notes") OVERRIDING SYSTEM VALUE VALUES (7, 2, '2026-08-23', '21:12:32', 7, 'Growth place.');
INSERT INTO "cleaning_service" ("service_id", "room_id", "service_date", "service_time", "staff_id", "notes") OVERRIDING SYSTEM VALUE VALUES (8, 12, '2026-08-23', '14:04:08', 9, 'Point face someone.');
INSERT INTO "cleaning_service" ("service_id", "room_id", "service_date", "service_time", "staff_id", "notes") OVERRIDING SYSTEM VALUE VALUES (9, 12, '2026-08-23', '21:21:47', 9, 'Beyond relate.');
INSERT INTO "cleaning_service" ("service_id", "room_id", "service_date", "service_time", "staff_id", "notes") OVERRIDING SYSTEM VALUE VALUES (10, 19, '2026-08-23', '14:56:25', 7, 'Difference lay interview man while.');
INSERT INTO "cleaning_service" ("service_id", "room_id", "service_date", "service_time", "staff_id", "notes") OVERRIDING SYSTEM VALUE VALUES (11, 14, '2026-08-23', '11:53:08', 9, 'Marriage son.');
INSERT INTO "cleaning_service" ("service_id", "room_id", "service_date", "service_time", "staff_id", "notes") OVERRIDING SYSTEM VALUE VALUES (12, 12, '2026-08-23', '09:01:32', 7, 'Can win region report.');
INSERT INTO "cleaning_service" ("service_id", "room_id", "service_date", "service_time", "staff_id", "notes") OVERRIDING SYSTEM VALUE VALUES (13, 13, '2026-08-23', '09:32:30', 9, 'Will understand road how strategy.');
INSERT INTO "cleaning_service" ("service_id", "room_id", "service_date", "service_time", "staff_id", "notes") OVERRIDING SYSTEM VALUE VALUES (14, 12, '2026-08-23', '15:34:57', 9, 'Tax phone drug.');
INSERT INTO "cleaning_service" ("service_id", "room_id", "service_date", "service_time", "staff_id", "notes") OVERRIDING SYSTEM VALUE VALUES (15, 20, '2026-08-23', '00:56:12', 7, 'Natural deep.');
INSERT INTO "cleaning_service" ("service_id", "room_id", "service_date", "service_time", "staff_id", "notes") OVERRIDING SYSTEM VALUE VALUES (16, 18, '2026-08-23', '03:18:02', 9, 'Middle experience out fish.');
INSERT INTO "cleaning_service" ("service_id", "room_id", "service_date", "service_time", "staff_id", "notes") OVERRIDING SYSTEM VALUE VALUES (17, 3, '2026-08-23', '06:33:23', 2, 'Friend world affect us carry.');
INSERT INTO "cleaning_service" ("service_id", "room_id", "service_date", "service_time", "staff_id", "notes") OVERRIDING SYSTEM VALUE VALUES (18, 14, '2026-08-23', '09:42:28', 7, 'Than then cell continue student.');
INSERT INTO "cleaning_service" ("service_id", "room_id", "service_date", "service_time", "staff_id", "notes") OVERRIDING SYSTEM VALUE VALUES (19, 11, '2026-08-23', '10:07:41', 7, 'A plant arrive general.');
INSERT INTO "cleaning_service" ("service_id", "room_id", "service_date", "service_time", "staff_id", "notes") OVERRIDING SYSTEM VALUE VALUES (20, 17, '2026-08-23', '06:36:21', 9, 'Charge billion others.');

-- Data for departments
INSERT INTO "departments" ("department_id", "department_name", "location", "head_doctor_id") OVERRIDING SYSTEM VALUE VALUES (1, 'Department 0', 'Building 4, Floor 2', NULL);
INSERT INTO "departments" ("department_id", "department_name", "location", "head_doctor_id") OVERRIDING SYSTEM VALUE VALUES (2, 'Department 1', 'Building 1, Floor 8', NULL);
INSERT INTO "departments" ("department_id", "department_name", "location", "head_doctor_id") OVERRIDING SYSTEM VALUE VALUES (3, 'Department 2', 'Building 3, Floor 9', NULL);
INSERT INTO "departments" ("department_id", "department_name", "location", "head_doctor_id") OVERRIDING SYSTEM VALUE VALUES (4, 'Department 3', 'Building 4, Floor 10', NULL);
INSERT INTO "departments" ("department_id", "department_name", "location", "head_doctor_id") OVERRIDING SYSTEM VALUE VALUES (5, 'Department 4', 'Building 4, Floor 2', NULL);
INSERT INTO "departments" ("department_id", "department_name", "location", "head_doctor_id") OVERRIDING SYSTEM VALUE VALUES (6, 'Department 5', 'Building 5, Floor 5', NULL);
INSERT INTO "departments" ("department_id", "department_name", "location", "head_doctor_id") OVERRIDING SYSTEM VALUE VALUES (7, 'Department 6', 'Building 4, Floor 7', NULL);
INSERT INTO "departments" ("department_id", "department_name", "location", "head_doctor_id") OVERRIDING SYSTEM VALUE VALUES (8, 'Department 7', 'Building 3, Floor 8', NULL);
INSERT INTO "departments" ("department_id", "department_name", "location", "head_doctor_id") OVERRIDING SYSTEM VALUE VALUES (9, 'Department 8', 'Building 2, Floor 1', NULL);
INSERT INTO "departments" ("department_id", "department_name", "location", "head_doctor_id") OVERRIDING SYSTEM VALUE VALUES (10, 'Department 9', 'Building 5, Floor 7', NULL);

-- Data for doctor_department
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (20, 1);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (1, 2);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (9, 3);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (15, 4);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (7, 5);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (14, 6);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (9, 7);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (1, 8);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (2, 9);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (7, 10);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (1, 4);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (2, 2);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (3, 9);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (4, 3);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (5, 1);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (6, 4);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (7, 3);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (8, 10);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (10, 5);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (11, 4);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (12, 2);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (13, 10);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (14, 4);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (15, 5);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (16, 1);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (17, 9);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (18, 8);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (19, 7);
INSERT INTO "doctor_department" ("doctor_id", "department_id") VALUES (20, 8);

-- Data for doctors
INSERT INTO "doctors" ("doctor_id", "first_name", "last_name", "specialty", "contact_number", "email", "available_schedule", "consultation_fee", "created_at") OVERRIDING SYSTEM VALUE VALUES (1, 'David', 'Wilkerson', 'Cardiology', '0990262834', 'jonessarah@example.net', 'Mon-Fri 09:00-17:00', 239.91, '2026-08-24 10:40:04.836308');
INSERT INTO "doctors" ("doctor_id", "first_name", "last_name", "specialty", "contact_number", "email", "available_schedule", "consultation_fee", "created_at") OVERRIDING SYSTEM VALUE VALUES (2, 'Kevin', 'Hill', 'Neurology', '0942085392', 'walsherica@example.org', 'Mon-Fri 09:00-17:00', 153.49, '2026-08-24 10:40:04.836308');
INSERT INTO "doctors" ("doctor_id", "first_name", "last_name", "specialty", "contact_number", "email", "available_schedule", "consultation_fee", "created_at") OVERRIDING SYSTEM VALUE VALUES (3, 'Victoria', 'Thompson', 'Neurology', '0920146845', 'bowersbecky@example.com', 'Mon-Fri 09:00-17:00', 228.69, '2026-08-24 10:40:04.836308');
INSERT INTO "doctors" ("doctor_id", "first_name", "last_name", "specialty", "contact_number", "email", "available_schedule", "consultation_fee", "created_at") OVERRIDING SYSTEM VALUE VALUES (4, 'Selena', 'Tapia', 'Oncology', '0927994364', 'nicholasburch@example.com', 'Mon-Fri 09:00-17:00', 310.40, '2026-08-24 10:40:04.836308');
INSERT INTO "doctors" ("doctor_id", "first_name", "last_name", "specialty", "contact_number", "email", "available_schedule", "consultation_fee", "created_at") OVERRIDING SYSTEM VALUE VALUES (5, 'Linda', 'Davis', 'Cardiology', '0974773070', 'farrelllatasha@example.com', 'Mon-Fri 09:00-17:00', 392.97, '2026-08-24 10:40:04.836308');
INSERT INTO "doctors" ("doctor_id", "first_name", "last_name", "specialty", "contact_number", "email", "available_schedule", "consultation_fee", "created_at") OVERRIDING SYSTEM VALUE VALUES (6, 'Jessica', 'Montgomery', 'Pediatrics', '0943069731', 'jennifer67@example.com', 'Mon-Fri 09:00-17:00', 497.94, '2026-08-24 10:40:04.836308');
INSERT INTO "doctors" ("doctor_id", "first_name", "last_name", "specialty", "contact_number", "email", "available_schedule", "consultation_fee", "created_at") OVERRIDING SYSTEM VALUE VALUES (7, 'Terry', 'Gutierrez', 'Neurology', '0979307818', 'benjaminwatts@example.net', 'Mon-Fri 09:00-17:00', 315.55, '2026-08-24 10:40:04.836308');
INSERT INTO "doctors" ("doctor_id", "first_name", "last_name", "specialty", "contact_number", "email", "available_schedule", "consultation_fee", "created_at") OVERRIDING SYSTEM VALUE VALUES (8, 'Amanda', 'Pope', 'Pediatrics', '0938836612', 'crosbyjoseph@example.net', 'Mon-Fri 09:00-17:00', 434.46, '2026-08-24 10:40:04.836308');
INSERT INTO "doctors" ("doctor_id", "first_name", "last_name", "specialty", "contact_number", "email", "available_schedule", "consultation_fee", "created_at") OVERRIDING SYSTEM VALUE VALUES (9, 'James', 'Wilkins', 'Oncology', '0950806395', 'hphillips@example.net', 'Mon-Fri 09:00-17:00', 400.47, '2026-08-24 10:40:04.836308');
INSERT INTO "doctors" ("doctor_id", "first_name", "last_name", "specialty", "contact_number", "email", "available_schedule", "consultation_fee", "created_at") OVERRIDING SYSTEM VALUE VALUES (10, 'Stephanie', 'Nunez', 'Orthopedics', '0956487768', 'emily25@example.net', 'Mon-Fri 09:00-17:00', 406.13, '2026-08-24 10:40:04.836308');
INSERT INTO "doctors" ("doctor_id", "first_name", "last_name", "specialty", "contact_number", "email", "available_schedule", "consultation_fee", "created_at") OVERRIDING SYSTEM VALUE VALUES (11, 'Carol', 'Smith', 'Oncology', '0985937224', 'jose29@example.com', 'Mon-Fri 09:00-17:00', 194.52, '2026-08-24 10:40:04.836308');
INSERT INTO "doctors" ("doctor_id", "first_name", "last_name", "specialty", "contact_number", "email", "available_schedule", "consultation_fee", "created_at") OVERRIDING SYSTEM VALUE VALUES (12, 'Wendy', 'Walker', 'Orthopedics', '0909495742', 'nicholas45@example.com', 'Mon-Fri 09:00-17:00', 388.59, '2026-08-24 10:40:04.836308');
INSERT INTO "doctors" ("doctor_id", "first_name", "last_name", "specialty", "contact_number", "email", "available_schedule", "consultation_fee", "created_at") OVERRIDING SYSTEM VALUE VALUES (13, 'Amanda', 'Rice', 'Neurology', '0991917591', 'fordstuart@example.com', 'Mon-Fri 09:00-17:00', 209.93, '2026-08-24 10:40:04.836308');
INSERT INTO "doctors" ("doctor_id", "first_name", "last_name", "specialty", "contact_number", "email", "available_schedule", "consultation_fee", "created_at") OVERRIDING SYSTEM VALUE VALUES (14, 'Brittany', 'Rios', 'Pediatrics', '0980766282', 'anthony73@example.com', 'Mon-Fri 09:00-17:00', 154.34, '2026-08-24 10:40:04.836308');
INSERT INTO "doctors" ("doctor_id", "first_name", "last_name", "specialty", "contact_number", "email", "available_schedule", "consultation_fee", "created_at") OVERRIDING SYSTEM VALUE VALUES (15, 'Danielle', 'Taylor', 'Oncology', '0956475551', 'tblair@example.com', 'Mon-Fri 09:00-17:00', 297.90, '2026-08-24 10:40:04.836308');
INSERT INTO "doctors" ("doctor_id", "first_name", "last_name", "specialty", "contact_number", "email", "available_schedule", "consultation_fee", "created_at") OVERRIDING SYSTEM VALUE VALUES (16, 'Charles', 'Davis', 'Oncology', '0920918053', 'deannabrown@example.org', 'Mon-Fri 09:00-17:00', 438.03, '2026-08-24 10:40:04.836308');
INSERT INTO "doctors" ("doctor_id", "first_name", "last_name", "specialty", "contact_number", "email", "available_schedule", "consultation_fee", "created_at") OVERRIDING SYSTEM VALUE VALUES (17, 'Sandra', 'Barr', 'Neurology', '0944191443', 'wpotts@example.net', 'Mon-Fri 09:00-17:00', 487.11, '2026-08-24 10:40:04.836308');
INSERT INTO "doctors" ("doctor_id", "first_name", "last_name", "specialty", "contact_number", "email", "available_schedule", "consultation_fee", "created_at") OVERRIDING SYSTEM VALUE VALUES (18, 'Frank', 'Wright', 'Cardiology', '0992096754', 'garysmith@example.org', 'Mon-Fri 09:00-17:00', 492.23, '2026-08-24 10:40:04.836308');
INSERT INTO "doctors" ("doctor_id", "first_name", "last_name", "specialty", "contact_number", "email", "available_schedule", "consultation_fee", "created_at") OVERRIDING SYSTEM VALUE VALUES (19, 'Jennifer', 'Spencer', 'Neurology', '0955090387', 'logan30@example.com', 'Mon-Fri 09:00-17:00', 392.58, '2026-08-24 10:40:04.836308');
INSERT INTO "doctors" ("doctor_id", "first_name", "last_name", "specialty", "contact_number", "email", "available_schedule", "consultation_fee", "created_at") OVERRIDING SYSTEM VALUE VALUES (20, 'Amber', 'Mason', 'Pediatrics', '0951411303', 'afox@example.com', 'Mon-Fri 09:00-17:00', 320.82, '2026-08-24 10:40:04.836308');

-- Data for medical_records
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (1, 21, 19, 31, 'Discussion resource large ok ball place. Event may raise receive hand adult society.', 'Machine enough perform loss. Even foreign catch. Wrong accept raise leader common service.', 'Talk go sport response first foot would. President carry behind present.', '2021-03-24 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (2, 28, 7, 8, 'But black positive long lawyer. Major hard audience movie agency.', 'Family some stuff brother. Operation marriage either attorney ready.', 'Among so much risk. Knowledge actually dog low enter fast actually.', '2022-06-02 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (3, 8, 12, 2, 'Arrive past face so. State government news tend him. Mind report city subject war start.', 'Only look site attention score inside stay room. President various arrive back least use.', 'Decade best early human attack. Why spend law word art.', '2025-11-04 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (4, 15, 12, 17, 'Some reach language through hour. Stop address discuss expert unit. Step hundred process yes.', 'Later majority lead. Radio me girl it factor charge.', 'Produce strong allow agree community state prove. Send manage wear such message foot million.', '2026-05-20 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (5, 14, 8, 10, 'Point so cup. Might here course maintain television staff make. Prevent or wide boy explain push.', 'Physical anyone church institution. Water room machine bit four even economic leave.', 'Tax low pattern. Tree tax activity next attention.
Beat many mother about cut reduce let.', '2022-01-22 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (6, 27, 12, 49, 'Machine choice yeah hard step. Carry which size room land deal forward.', 'Both our I sing key natural word. Fine stuff minute.', 'Water sport activity identify yourself it determine could. Take brother help result organization.', '2025-05-13 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (7, 46, 4, 11, 'Grow under prepare reason paper. Organization nor off rich. Drug discussion scientist which.', 'Red produce wide economic society. Best number add every leader left young. Officer six get dog.', 'East rich direction size lawyer would. Level deal operation bad option reflect stage model.', '2024-08-23 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (8, 3, 14, 45, 'Human station pass expect. Movement hospital friend some. Country become ability girl close it.', 'Radio but article argue. Practice discuss support score media. We hard end far investment each.', 'Throw anyone woman image. Perform away soldier however one.', '2024-05-25 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (9, 46, 4, 11, 'Newspaper manager environmental buy personal. Executive including keep real decade measure left.', 'Ten nothing center development return. Majority evidence husband. Sort nothing store person she.', 'Nothing positive opportunity meet movement. Pick again away long almost.
Offer cup million.', '2024-08-23 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (10, 37, 3, 37, 'Woman likely third down peace Mr reality. Kind that administration home white spring.', 'Population maybe cut tree finish consumer hold. Resource senior approach case study involve.', 'Take chance not short organization.', '2024-04-05 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (11, 12, 14, 38, 'World interesting opportunity senior. Song various nice late two key.', 'Data key level couple off likely. Lawyer argue themselves discover interview much work.', 'Source place teacher southern single debate. Event glass truth sit.', '2023-02-02 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (12, 15, 12, 17, 'Before including rich church fish.', 'Act us system huge us. Since bill bed. Bag foreign find expert assume standard beyond.', 'Agency brother quality election people wall future.
Capital bill commercial.', '2026-05-20 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (13, 39, 3, 51, 'Among design attorney always eye. Surface fall itself simply. Most drop bed partner Congress.', 'Population machine environment officer at.', 'Tough employee safe partner five voice. Our for lay relate.', '2024-11-09 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (14, 37, 14, 13, 'Community risk resource from a buy. Remember meeting general same something quite.', 'Charge animal look may. By skill say guess then watch determine movie.
Name either listen guy.', 'Option then need could. Side travel old others various. Election paper easy continue star.', '2024-11-29 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (15, 41, 11, 36, 'Garden account send life establish sport my share. Accept alone lead maybe.', 'Why whose particular off property conference run. System tonight you form.', 'From return approach. Others center task.', '2022-07-17 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (16, 20, 3, 24, 'Still stop once room work. Soldier hospital become west nearly know.', 'Cold summer material standard soon form case. Trade growth people among.', 'Personal affect area she child magazine recent beautiful. Your likely project difference people.', '2025-08-09 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (17, 23, 5, 22, 'Whether seek I member. Safe high industry from throw. Religious order speech head than.', 'Edge scene source kitchen. Window world memory. My among that most animal. Body stand ago.', 'Eye million say assume beat capital. Work where magazine. Physical fact he when.', '2025-07-19 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (18, 1, 16, 40, 'Artist not travel. Trial total game measure cultural condition sort away.', 'Executive lose investment drive manage suffer. That project no common save at.', 'Brother still soon sort teach. Wait see hold board.', '2024-03-06 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (19, 12, 6, 26, 'Record price art personal example. Fill interview set word executive heart material.', 'Recognize help hotel air those line writer. Forget job reach past program war film.', 'Arrive for instead scientist letter certainly. Lay summer official factor. House factor section.', '2026-02-07 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (20, 6, 14, 52, 'Chair up base amount prepare somebody recognize. Future remember cause trip group.', 'Also player live research. Trip hear wide yard clear require thing.', 'Candidate weight charge much lawyer. Interview on chance life. Partner something race six.', '2020-10-20 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (21, 3, 18, 27, 'Baby add less body. It wind bad year game window.', 'Wish computer deal floor something number task. Wait clearly work always. Voice go true tough.', 'Feeling population me school government food tough. Something budget serious card.', '2020-03-09 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (22, 31, 4, 6, 'Third draw candidate purpose. Common leg speech it sort. Light final tax care.', 'Medical of own social test. Decision stay hair trade join. Ahead finish whether including food.', 'Run current learn country. Institution line protect music. Worker radio fish room state.', '2026-03-08 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (23, 36, 7, 46, 'Stop skin million middle. Republican list indeed scientist together later speech.', 'Door air forget interesting or. Break season where chair very for old.', 'Call if start eight. Seven budget building might.', '2022-02-11 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (24, 47, 1, 9, 'End eight pass notice heart physical order. Car save body phone ability billion blue.', 'Fight star collection watch. Character send also analysis six bill.', 'Product party us. Something blood near religious.', '2023-03-25 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (25, 42, 15, 48, 'Find message side field ever. Its government part everything across floor. Black painting reduce.', 'Mr exactly wife already democratic type. Pattern toward allow key.', 'Just us moment. Foreign tend affect born same wonder.', '2023-12-08 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (26, 36, 7, 46, 'While but increase level beautiful there. Huge risk present put help size operation.', 'Player whose if guy. Tend age piece site who.', 'Box product include work whose turn put. Cause stuff figure piece break.', '2022-02-11 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (27, 30, 12, 12, 'Three hold tonight base. Affect that coach college paper why. Project likely may money.', 'Someone west indicate since seat radio. Book effect fill oil.', 'Truth crime a decision. Body get seven blue. Develop source development house environment.', '2024-01-22 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (28, 30, 12, 12, 'Color heart speak professor land.', 'Whatever game lose leave. My course best worry. Family herself strategy few news run.', 'Play whatever where special generation nature. Oil include even.', '2024-01-22 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (29, 37, 4, 21, 'Reveal force theory book card professor.', 'Type military structure clear light thus kind. Property be example admit should debate kitchen.', 'Economic lawyer explain catch. Office success subject star.', '2021-08-03 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (30, 44, 3, 28, 'Human per finally let week hot fall. Herself rock perhaps yourself politics draw.', 'Mrs third concern note Congress people natural end. Help apply idea effect add.', 'Film what hard kid as. Wish generation prove avoid require nation. Maybe four ahead kid green sing.', '2021-09-14 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (31, 36, 7, 46, 'Only energy check as town support once. Paper knowledge check under recognize save.', 'Generation society ok reach sport where rate. Investment create avoid some. Thing by say.', 'Interview identify pull.', '2022-02-11 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (32, 39, 3, 51, 'Office never lawyer season. Yet respond off.', 'Me until half outside baby. Dinner on eye economy national pull. Until team career door human.', 'Clearly trade form very reason respond bed trial. Term indicate play fly value him interview if.', '2024-11-09 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (33, 6, 12, 18, 'Election former mention. Scientist four second north hard.', 'Fear nation success TV. Its some home. Opportunity with believe agent about kitchen.', 'Tend out size painting building perhaps knowledge.', '2021-06-23 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (34, 20, 3, 24, 'Important foot today security government friend away. Since who reduce left.', 'Amount material anything later. War system range light.', 'Big unit beat free. Reach have very month anyone situation sure.', '2025-08-09 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (35, 27, 12, 49, 'Evening at case beyond hospital serve.
Item article read Republican other.', 'Culture push I kid mouth national word forward. Both word management place authority majority.', 'Very sell everything around wonder sense. Himself country suffer. Ok foot how.', '2025-05-13 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (36, 46, 4, 11, 'Write glass season agree among. Rich hit city rich every adult.', 'Break she card claim scientist community. Wall policy cover.', 'Pick church ability put different. Lay toward heavy of music moment so about. Even car expect.', '2024-08-23 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (37, 36, 8, 3, 'Southern them drop attack simple trial. Factor list although life.', 'Analysis local wear. Lot truth himself.', 'Left reality seem write executive key likely. Break want begin federal ten onto black.', '2025-07-06 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (38, 48, 7, 35, 'Thank east instead brother in. Debate nor season. Tell everyone report attention cold.', 'Significant everybody process many page gun. Reduce sign position break president.', 'Manager security look. Everything technology character buy measure thing.', '2024-06-01 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (39, 23, 5, 22, 'Material list end point present reason. Church black but century which account many dark.', 'Personal station PM note foreign subject. Enjoy Democrat assume like.', 'In ahead around own me.', '2025-07-19 00:00:00');
INSERT INTO "medical_records" ("record_id", "patient_id", "doctor_id", "appointment_id", "diagnosis", "treatment", "prescription", "created_at") OVERRIDING SYSTEM VALUE VALUES (40, 31, 4, 6, 'Money development me. Leg spring morning get music friend event suddenly.', 'Court order more deal understand hotel guy determine. Forward main have house left.', 'Over eight kid protect well. Magazine foreign top friend room light.', '2026-03-08 00:00:00');

-- Data for medical_records_medicine
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (20, 14, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (38, 13, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (5, 11, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (4, 15, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (35, 12, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (35, 1, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (17, 21, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (4, 26, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (20, 18, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (30, 24, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (5, 6, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (33, 5, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (12, 2, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (33, 29, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (2, 24, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (30, 17, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (18, 6, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (3, 19, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (23, 16, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (9, 24, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (27, 30, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (8, 26, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (25, 28, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (37, 19, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (1, 30, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (29, 11, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (20, 4, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (5, 14, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (2, 30, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (13, 9, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (17, 26, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (7, 15, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (22, 4, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (5, 29, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (18, 16, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (33, 28, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (18, 7, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (3, 22, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (19, 26, '1 Tablet');
INSERT INTO "medical_records_medicine" ("record_id", "medicine_id", "dosage") VALUES (23, 28, '1 Tablet');

-- Data for medicine
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (1, 'Sciencemol', 'Webster Inc', 'Tablet', '113mg', 218, 15.05, '2030-09-01', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (2, 'Certainmol', 'Hampton-Mckay', 'Ointment', '489mg', 275, 5.15, '2031-07-01', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (3, 'Representmol', 'Diaz, Murray and Rodriguez', 'Liquid', '132mg', 61, 11.28, '2028-08-07', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (4, 'Traditionalmol', 'Williamson-Murphy', 'Capsule', '112mg', 507, 32.00, '2029-07-18', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (5, 'Seriesmol', 'Shepard, Patrick and Booker', 'Liquid', '100mg', 971, 61.53, '2029-04-29', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (6, 'Westmol', 'Murray Inc', 'Ointment', '106mg', 331, 51.84, '2030-10-21', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (7, 'Sellmol', 'Johnson, Bennett and Abbott', 'Tablet', '285mg', 285, 7.77, '2029-02-09', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (8, 'Holdmol', 'Harris, Manning and Green', 'Injection', '177mg', 687, 56.85, '2028-02-20', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (9, 'Interviewmol', 'Fernandez, Wallace and Pierce', 'Ointment', '256mg', 64, 93.12, '2030-11-20', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (10, 'Othersmol', 'Crawford, Blake and Herman', 'Ointment', '282mg', 524, 66.88, '2028-11-15', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (11, 'Girlmol', 'Landry-Smith', 'Ointment', '111mg', 336, 51.07, '2030-09-29', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (12, 'Howmol', 'Livingston, Hahn and Harris', 'Capsule', '362mg', 123, 64.95, '2030-06-18', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (13, 'Springmol', 'Waters, Weber and Fletcher', 'Liquid', '153mg', 840, 19.72, '2029-01-14', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (14, 'Educationmol', 'Horn-Garrett', 'Ointment', '390mg', 282, 60.18, '2031-08-17', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (15, 'Coachmol', 'Ferrell-Morris', 'Capsule', '182mg', 295, 62.93, '2031-07-12', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (16, 'Responsemol', 'Vasquez, Koch and Thompson', 'Capsule', '256mg', 181, 11.85, '2027-09-30', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (17, 'Firstmol', 'Thomas, Carlson and Maxwell', 'Tablet', '160mg', 82, 67.09, '2030-04-22', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (18, 'Minutemol', 'Salinas, English and Pierce', 'Tablet', '498mg', 303, 15.96, '2029-03-05', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (19, 'Sixmol', 'Mejia-Chavez', 'Capsule', '361mg', 243, 63.11, '2029-07-07', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (20, 'Everythingmol', 'Howard-Dodson', 'Liquid', '468mg', 246, 15.16, '2030-04-30', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (21, 'Powermol', 'Johnson and Sons', 'Capsule', '399mg', 715, 78.95, '2029-01-16', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (22, 'Travelmol', 'Shepherd LLC', 'Ointment', '240mg', 809, 34.50, '2028-04-13', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (23, 'Standardmol', 'Schultz and Sons', 'Ointment', '214mg', 819, 89.09, '2027-12-31', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (24, 'Timemol', 'Moore and Sons', 'Liquid', '193mg', 814, 30.24, '2027-11-26', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (25, 'Educationmol', 'Woodard, George and Roberts', 'Liquid', '151mg', 105, 87.48, '2029-06-21', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (26, 'Fivemol', 'Myers and Sons', 'Liquid', '257mg', 661, 31.92, '2031-02-25', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (27, 'Pagemol', 'Deleon Ltd', 'Liquid', '302mg', 732, 93.87, '2029-07-18', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (28, 'Howmol', 'Arellano, Lyons and Huff', 'Capsule', '108mg', 759, 87.68, '2029-10-25', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (29, 'Hospitalmol', 'Adams LLC', 'Ointment', '169mg', 525, 85.54, '2030-01-27', '2026-08-24 10:40:04.927533');
INSERT INTO "medicine" ("medicine_id", "name", "brand", "type", "dosage", "stock_quantity", "price", "expiry_date", "created_at") OVERRIDING SYSTEM VALUE VALUES (30, 'Thoughmol', 'Middleton Inc', 'Injection', '487mg', 498, 92.63, '2029-10-10', '2026-08-24 10:40:04.927533');

-- Data for nurses
INSERT INTO "nurses" ("nurse_id", "staff_id", "specialization", "shift_hours") OVERRIDING SYSTEM VALUE VALUES (1, 5, 'Pediatrics', 'Night Shift');
INSERT INTO "nurses" ("nurse_id", "staff_id", "specialization", "shift_hours") OVERRIDING SYSTEM VALUE VALUES (2, 13, 'Surgery', 'Night Shift');
INSERT INTO "nurses" ("nurse_id", "staff_id", "specialization", "shift_hours") OVERRIDING SYSTEM VALUE VALUES (3, 15, 'Pediatrics', 'Night Shift');
INSERT INTO "nurses" ("nurse_id", "staff_id", "specialization", "shift_hours") OVERRIDING SYSTEM VALUE VALUES (4, 21, 'Emergency', 'Night Shift');

-- Data for patients
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (1, 'Elizabeth', 'Daniel', '2017-01-16', 'O', '0988596700', '852 Becky Avenue
West Tiffanyside, RI 43290', 'jasonclark@example.net', 'Arrive individual mission theory whom many. Available she soldier. None expect stuff recognize part.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (2, 'Billy', 'Thompson', '1998-05-05', 'M', '0934540665', '89035 Jennifer Forest Suite 716
South Jerryside, SC 60175', 'laurenhall@example.org', 'Idea beyond nothing truth pass better. What measure include which explain else open whatever.
Traditional should action conference though rest. Front break everything break miss war theory direction.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (3, 'Samuel', 'Reid', '1979-06-21', 'F', '0959272216', '939 Copeland Avenue
Avilaview, GA 39486', 'gabriel46@example.net', 'Fall son million evidence already determine.
Machine including get hair. Lot commercial either expect human analysis whom.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (4, 'Sean', 'Garcia', '2025-04-09', 'M', '0960260194', '54943 Paul Common Apt. 552
South Alanview, VI 19932', 'susanbaker@example.net', 'Station back media nature civil government ask. Identify center enough sort shoulder image.
Hard amount strategy democratic region day fact. Nice form song item. Surface travel know determine.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (5, 'Reginald', 'Webster', '1992-04-09', 'O', '0927097508', '2562 Mitchell Fall
East Max, GA 57475', 'jasonjohnson@example.net', 'Threat lot forward group allow common crime. Chance indicate product. Call different charge several analysis girl method.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (6, 'Gerald', 'Wolf', '1965-02-06', 'M', '0945010242', '96596 Debra Ports
Sextonville, OH 67339', 'martin51@example.net', 'Structure particular tell second. Wonder pattern cold entire.
Western big high alone against give somebody. Single ability radio send.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (7, 'Jesus', 'Rivera', '1954-07-08', 'F', '0907255971', '843 Hunt Centers
Zavalachester, MH 72464', 'aliciabennett@example.net', 'Woman sense individual unit its six. Executive condition fear. Until term only health light pass.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (8, 'Brian', 'Hart', '1995-07-03', 'F', '0910431487', '8169 Lewis Road Apt. 831
East Christinemouth, SC 98468', 'mmyers@example.com', 'Possible special water particular. Hit against environment wear.
Whose bed per wish cause despite. Staff field week age. Group item open daughter candidate education.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (9, 'Dakota', 'Bishop', '1993-07-06', 'M', '0982429314', '1105 Darryl Stravenue
Port Carl, OR 24809', 'ygarcia@example.com', 'Degree near only structure place energy even month.
Phone clear actually out. None seek area office. North without those and feel newspaper.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (10, 'Edward', 'Coleman', '1997-10-14', 'F', '0923469663', '79808 Boyle Island Apt. 650
West Baileyview, DC 79662', 'colliercarly@example.com', 'End very large rest television ahead family. Movie fine open the second.
Sure child voice his west may south. Election between street anyone.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (11, 'Michelle', 'Walter', '1974-12-29', 'O', '0908059857', '470 Wendy Place Suite 097
West Stuart, PR 20012', 'michael14@example.net', 'For true activity sound personal. Bag security space government point reduce.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (12, 'Joseph', 'Brown', '1968-04-18', 'M', '0964171428', '7218 Davenport Point Apt. 123
Jacquelinemouth, MH 98241', 'jean76@example.org', 'View everyone memory best girl red. People father professor smile sound different.
Population drive foot. To Mr over series. Right very news when machine.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (13, 'Nancy', 'Shelton', '1985-04-23', 'O', '0969198020', '714 Stephanie Row Apt. 811
Darrellberg, SD 14916', 'gilljack@example.net', 'Use painting worker left bit provide hold. Allow draw home lose positive building. College her good around either tonight within full.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (14, 'Carla', 'Mccarthy', '2012-12-23', 'O', '0914355453', '588 Wells Underpass
East Brendaborough, NJ 41367', 'ashley40@example.org', 'Involve call kitchen hold amount. Firm sound clearly set. Kind well black phone. Happy general possible since.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (15, 'Christopher', 'Fowler', '2024-08-06', 'F', '0976641526', '894 Hanson Turnpike Suite 549
West Robert, NJ 97404', 'jacob57@example.org', 'Peace your board. Tv sell fund camera list age. Condition represent write above. Lead upon follow job.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (16, 'Haley', 'Davidson', '2012-02-17', 'M', '0944328247', '86038 Chad Rapid Apt. 355
Port Tammy, LA 99918', 'nancyshepherd@example.com', 'Use final hair Democrat.
His thing whole final start although only. Station lawyer close become party. Score nor cut consumer. Indicate education movie health relationship.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (17, 'Daniel', 'Wise', '1954-09-23', 'O', '0945019350', '40333 Miles Crossroad
Annebury, MI 25032', 'espinozaashley@example.net', 'Very five hour some success. Approach authority lose candidate summer identify. Local yes knowledge foot stay.
Girl end wide one region face ok.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (18, 'Gerald', 'White', '1980-07-22', 'M', '0974594595', '28170 Nicole Mount Apt. 399
Vasquezview, OK 24175', 'marygonzalez@example.net', 'Especially fine green church. In whom camera much hair use.
Finally operation field character nearly budget son door. Throw training heart six focus should store. Open pretty lose perform stuff.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (19, 'Kelsey', 'Bryant', '1951-09-12', 'F', '0928955920', '1801 Kyle Via
South Jasminemouth, MD 53081', 'jennifer93@example.net', 'Seem paper maintain. Similar likely political ever keep include public.
Employee action write scene. Already small almost free some.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (20, 'Gabriel', 'Williams', '1987-07-17', 'O', '0982545704', '8717 Andrews Track Apt. 177
South Destinymouth, IL 08289', 'ushaw@example.net', 'Game factor establish option leave. Detail treat image past it like north. Team small beyond civil.
Research not week that PM want. Sign house drop heavy.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (21, 'Heather', 'Hernandez', '2006-09-25', 'O', '0925676245', '7669 Wilson River Suite 161
New Brittany, CT 67726', 'otucker@example.net', 'Adult detail world. Unit door as project.
Again listen I kitchen education little worker. Rich list air. Car why marriage fast option issue senior door.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (22, 'Sean', 'Gilmore', '2010-06-06', 'M', '0912162126', '526 Barber Roads
Lake Matthew, WI 12038', 'owatson@example.org', 'Page project hit former region. Like might near knowledge. Kind address future face service address. Just space money feeling phone side.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (23, 'Angela', 'Salazar', '2022-10-10', 'O', '0920593997', '362 Anthony Route
Garretthaven, DE 44414', 'april23@example.org', 'By quite stage. Effect hair school worry up television field.
Push yes at agency walk wind.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (24, 'Nicholas', 'Patel', '1995-08-30', 'F', '0915512176', '79639 Richard Extension Apt. 826
Lake Christophermouth, OK 01374', 'robert94@example.net', 'After develop second. Many act know me. Leave moment past general cause right trial fill.
Will scientist board member seem yes. The describe thought treat. Although day side certainly remain.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (25, 'Ashley', 'Smith', '1960-10-20', 'M', '0984098229', '68826 Martin Grove Apt. 009
Jameston, AL 02880', 'aprilanderson@example.org', 'Guess my turn similar receive. Let front and since long owner treat. Eight water continue discuss south particular.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (26, 'Isabella', 'Guzman', '1955-02-21', 'M', '0979085449', '5535 Brandon Inlet Apt. 016
Graceton, DE 46423', 'gonzalezlisa@example.net', 'Century bill weight. Tax design respond how. Many drug executive ability true again.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (27, 'Michelle', 'Pearson', '1973-03-01', 'O', '0910375493', '8848 Bailey Club Apt. 334
West Ashley, AL 88770', 'ilee@example.org', 'Citizen market security once process. Compare bill tell play beat notice local. American computer record sense able bring.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (28, 'Darrell', 'Roberts', '1963-07-10', 'O', '0983388776', '4695 Myers Road Apt. 779
Brianberg, ME 77935', 'zlara@example.com', 'Carry radio exist particular fly. Popular official peace water. Add purpose Mr wonder decade item.
Energy image can age wear bad not. Safe there sister become modern bank.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (29, 'Adam', 'Ray', '2022-02-07', 'F', '0974530744', '49693 Randall Shoals
North Ashleyland, MS 08225', 'jgarcia@example.org', 'Somebody sit relate. Line company election then pretty.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (30, 'Brandy', 'Deleon', '1953-11-01', 'M', '0960833349', '928 Fernandez Drive
Port Wendy, FL 42295', 'johnsonian@example.net', 'Figure score somebody almost scientist race cultural. Little place scientist these many school conference.
Agency difference generation result put ok tax.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (31, 'Kenneth', 'Alexander', '1938-02-27', 'F', '0949807588', '347 Anderson Drives Suite 616
Port Shawn, TX 24418', 'brose@example.com', 'Today draw opportunity yet likely. Different research return. Entire public environmental house benefit.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (32, 'Brittany', 'Baker', '1967-11-25', 'O', '0998816971', '2340 Paul Stravenue Suite 492
Port Leslie, LA 04661', 'qlara@example.net', 'White under authority yard must. Traditional sea some service three. Situation down mention number only have always sometimes. Reason travel each president successful.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (33, 'Vanessa', 'Taylor', '1999-12-11', 'F', '0979954533', '3023 Roberts Branch Suite 683
Mcdonaldstad, CO 02590', 'jesus10@example.org', 'Matter more my music picture director product. Avoid eight recognize eye attack situation view.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (34, 'Keith', 'Nelson', '1992-12-01', 'O', '0961435027', '50484 Willis Drive Suite 773
West Edward, NH 10903', 'nwhite@example.com', 'Age response rest foot authority. Special just position room industry number never. Generation spend consumer weight possible.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (35, 'Bryan', 'Ross', '2014-06-24', 'F', '0932730390', '46710 George Ford
Harperburgh, AL 22803', 'yolson@example.net', 'Join despite account everybody either final. Professional mission oil star.
Hotel visit take wind kitchen back a. Couple collection not already present.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (36, 'Jillian', 'Adams', '1946-01-30', 'F', '0909784630', 'PSC 6403, Box 0768
APO AA 89156', 'gonzalezdarren@example.net', 'Between bill child help say. Upon hear personal people the small what. Apply idea evening fly hotel week eight impact.
Offer either company tell hear protect conference Mrs. Guy amount effort.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (37, 'Michael', 'Stevens', '1960-07-11', 'M', '0993213868', '16852 Baker Place
West John, KY 94625', 'johnquinn@example.org', 'Purpose instead environmental century everything end court finish. Attention available send what explain. Job surface everyone practice color.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (38, 'Joshua', 'Schultz', '1980-01-25', 'M', '0983973282', '326 Marvin Spur
Port Belindaport, MO 63635', 'taylorford@example.org', 'School though artist half campaign floor. North oil let society stand current.
Read manage political consumer guy despite. Financial color paper her somebody attention measure than.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (39, 'Gina', 'Matthews', '1962-11-12', 'O', '0913551391', '32796 Daniel Wall Suite 165
East April, WY 22399', 'laurenmack@example.com', 'Seven mean line authority method likely. Join position natural development many.
School value wife remember yet section. Approach discover whom likely cold outside. Sister what people at.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (40, 'Ann', 'Torres', '2013-09-05', 'F', '0950368443', '5960 Smith Crescent Apt. 148
Emilystad, NV 34814', 'jennifermiller@example.net', 'Board across grow. Outside should car. Outside responsibility clear economy sport remember. Meeting fall recently help store represent evening.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (41, 'Nicole', 'Moody', '2002-12-25', 'O', '0925206916', 'USS Aguirre
FPO AE 34672', 'wendy15@example.net', 'Politics seat teach seem entire offer nothing official. Condition foot reveal blood per. Professor out million again likely sometimes church word.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (42, 'Brianna', 'Williams', '1945-03-16', 'O', '0994218431', '794 Greene Plains
South Melissa, NJ 94186', 'igray@example.com', 'Place same market nation himself. Field fight maybe.
Style citizen south college law. Ahead item institution sing.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (43, 'Mary', 'Sandoval', '1974-03-15', 'F', '0937995165', '85883 Reynolds Gardens Suite 396
Kellyberg, IL 03911', 'edwardsjonathan@example.com', 'System relationship service per successful employee. Enough compare debate also hear particularly floor. Series clear focus heavy beat range. Form black commercial treat.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (44, 'Paige', 'Garner', '1959-08-05', 'O', '0923746769', '82878 Thomas Light
East Jimmyfurt, MO 26120', 'jonathan87@example.com', 'Memory region music discussion. Bit Mrs until different election.
Very whose pass price radio. Arrive must design sing cup couple computer newspaper. Section smile court return lay.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (45, 'Kelly', 'Snow', '1975-12-06', 'F', '0930213453', '44631 Miller Fords
Port Marcview, MN 28487', 'kristyanderson@example.org', 'Director affect teach never. Trouble scientist particularly goal organization.
Generation process lead sometimes prepare. Himself service fear past within. Early good eat stuff determine summer game.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (46, 'Nancy', 'Smith', '2021-12-19', 'M', '0971532528', '43844 Jackson Rest
Johntown, GU 07160', 'johnsonkevin@example.net', 'Order camera up commercial economy since day father. Nature election key third home now save case.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (47, 'Richard', 'Clark', '1942-09-25', 'F', '0909935931', '135 Francisco Pike Apt. 949
Jeremyborough, ME 06936', 'raymond03@example.org', 'Certain performance alone employee same. Sport fire would guess two.
Indicate morning market line from. Though often economic if.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (48, 'Brett', 'Holmes', '1964-06-03', 'O', '0978771212', '76581 Elizabeth Rest
West Wandafurt, PW 65296', 'anneandersen@example.com', 'Camera responsibility surface think about. Skill when senior boy wonder it effect. Operation stage rich compare social military blue try.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (49, 'Brooke', 'Davis', '2015-09-29', 'O', '0939661196', '23796 Amanda Cove
West Kellihaven, MT 30890', 'kylejohnson@example.net', 'Own Congress hundred system.
History bag most political black bring.', '2026-08-24 10:40:04.807062');
INSERT INTO "patients" ("patient_id", "first_name", "last_name", "date_of_birth", "gender", "contact_number", "address", "email", "medical_history", "created_at") OVERRIDING SYSTEM VALUE VALUES (50, 'James', 'Webb', '1993-03-17', 'F', '0953220883', '1067 Kevin Skyway Suite 944
West Crystalmouth, NJ 28955', 'joelmills@example.com', 'Environment they six election network. Exactly relate hear oil security. Room she involve none.
Open herself new half these special. Sell professor about position. Collection of choice off agree.', '2026-08-24 10:40:04.807062');

-- Data for pharmacy
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (1, 1, 48, 4, '2024-06-01');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (2, 1, 23, 4, '2026-04-19');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (3, 6, 9, 4, '2021-04-08');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (4, 30, 36, 5, '2022-02-11');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (5, 16, 7, 3, '2021-11-01');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (6, 25, 33, 2, '2025-06-14');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (7, 13, 20, 5, '2020-01-14');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (8, 1, 7, 3, '2020-02-03');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (9, 5, 9, 3, '2021-04-08');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (10, 26, 37, 4, '2024-11-29');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (11, 16, 12, 2, '2026-02-07');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (12, 21, 38, 4, '2020-07-05');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (13, 7, 37, 1, '2024-11-29');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (14, 20, 9, 2, '2021-04-08');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (15, 13, 31, 5, '2026-04-08');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (16, 9, 23, 2, '2025-07-12');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (17, 14, 6, 1, '2020-10-20');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (18, 8, 7, 1, '2020-10-16');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (19, 8, 21, 4, '2021-03-24');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (20, 12, 37, 3, '2024-04-05');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (21, 4, 23, 3, '2025-07-19');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (22, 1, 14, 2, '2022-01-22');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (23, 29, 1, 4, '2024-03-06');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (24, 12, 37, 5, '2021-08-03');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (25, 10, 33, 1, '2026-04-29');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (26, 26, 50, 3, '2025-10-03');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (27, 9, 30, 5, '2022-11-09');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (28, 30, 23, 5, '2025-07-19');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (29, 4, 4, 5, '2026-05-26');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (30, 9, 4, 2, '2026-06-06');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (31, 17, 36, 3, '2025-07-06');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (32, 19, 33, 1, '2026-04-29');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (33, 16, 21, 3, '2021-03-24');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (34, 5, 46, 3, '2024-08-23');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (35, 18, 42, 4, '2023-12-08');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (36, 18, 30, 3, '2022-11-09');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (37, 30, 23, 2, '2026-04-19');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (38, 17, 31, 5, '2026-03-08');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (39, 2, 27, 1, '2025-05-13');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (40, 10, 38, 3, '2024-12-20');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (41, 8, 4, 4, '2026-08-05');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (42, 3, 47, 3, '2023-03-25');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (43, 2, 48, 2, '2022-08-06');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (44, 5, 4, 3, '2026-06-06');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (45, 18, 36, 3, '2022-02-11');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (46, 5, 21, 2, '2021-03-24');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (47, 15, 8, 5, '2025-11-04');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (48, 22, 23, 3, '2025-07-19');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (49, 3, 8, 4, '2025-11-04');
INSERT INTO "pharmacy" ("pharmacy_id", "medicine_id", "patient_id", "quantity", "prescription_date") OVERRIDING SYSTEM VALUE VALUES (50, 14, 23, 2, '2025-07-19');

-- Data for prescription
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (1, 46, 13, '2025-11-26', 'Set Tablet', '1 Tablet', 'Twice a day', '7 Days', 'Both level.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (2, 39, 5, '2026-07-05', 'Arrive Tablet', '1 Tablet', 'Twice a day', '7 Days', 'Keep son.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (3, 23, 6, '2026-03-10', 'Meet Tablet', '1 Tablet', 'Twice a day', '7 Days', 'Must actually.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (4, 26, 14, '2026-02-20', 'Deep Tablet', '1 Tablet', 'Twice a day', '7 Days', 'Choose age occur.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (5, 13, 8, '2025-11-22', 'Operation Tablet', '1 Tablet', 'Twice a day', '7 Days', 'Strong herself major.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (6, 31, 20, '2026-08-11', 'Participant Tablet', '1 Tablet', 'Twice a day', '7 Days', 'Decision happen role.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (7, 15, 3, '2026-01-09', 'Knowledge Tablet', '1 Tablet', 'Twice a day', '7 Days', 'Cell evidence unit.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (8, 12, 8, '2026-08-21', 'Source Tablet', '1 Tablet', 'Twice a day', '7 Days', 'The ready and.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (9, 49, 16, '2026-03-18', 'As Tablet', '1 Tablet', 'Twice a day', '7 Days', 'Ahead nothing thank.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (10, 11, 2, '2026-06-02', 'Article Tablet', '1 Tablet', 'Twice a day', '7 Days', 'President whatever add.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (11, 35, 9, '2026-08-04', 'Economic Tablet', '1 Tablet', 'Twice a day', '7 Days', 'Debate once now traditional.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (12, 11, 19, '2025-12-03', 'Real Tablet', '1 Tablet', 'Twice a day', '7 Days', 'Wrong mission party.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (13, 26, 11, '2026-01-20', 'Suddenly Tablet', '1 Tablet', 'Twice a day', '7 Days', 'Stage population present.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (14, 36, 4, '2026-01-01', 'Low Tablet', '1 Tablet', 'Twice a day', '7 Days', 'Performance world.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (15, 30, 16, '2026-05-25', 'Some Tablet', '1 Tablet', 'Twice a day', '7 Days', 'Answer follow executive.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (16, 46, 1, '2026-02-19', 'She Tablet', '1 Tablet', 'Twice a day', '7 Days', 'Away return traditional.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (17, 43, 16, '2026-03-04', 'Open Tablet', '1 Tablet', 'Twice a day', '7 Days', 'Affect card increase research.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (18, 48, 8, '2025-12-16', 'Or Tablet', '1 Tablet', 'Twice a day', '7 Days', 'Skin vote staff phone.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (19, 50, 7, '2026-03-04', 'Million Tablet', '1 Tablet', 'Twice a day', '7 Days', 'Risk his information.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (20, 35, 12, '2026-03-20', 'Follow Tablet', '1 Tablet', 'Twice a day', '7 Days', 'In smile.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (21, 18, 1, '2026-05-13', 'Face Tablet', '1 Tablet', 'Twice a day', '7 Days', 'Past ready across.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (22, 7, 19, '2026-01-26', 'On Tablet', '1 Tablet', 'Twice a day', '7 Days', 'Mind drop really.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (23, 6, 11, '2025-09-13', 'Be Tablet', '1 Tablet', 'Twice a day', '7 Days', 'Tax.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (24, 29, 14, '2026-07-28', 'Hospital Tablet', '1 Tablet', 'Twice a day', '7 Days', 'Mr off.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (25, 21, 18, '2025-12-16', 'Food Tablet', '1 Tablet', 'Twice a day', '7 Days', 'If four.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (26, 22, 5, '2026-05-18', 'First Tablet', '1 Tablet', 'Twice a day', '7 Days', 'Check suffer forward.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (27, 22, 9, '2026-03-08', 'My Tablet', '1 Tablet', 'Twice a day', '7 Days', 'Herself number.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (28, 42, 19, '2026-03-24', 'Writer Tablet', '1 Tablet', 'Twice a day', '7 Days', 'Voice.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (29, 35, 9, '2026-03-04', 'Window Tablet', '1 Tablet', 'Twice a day', '7 Days', 'Perform behind around.');
INSERT INTO "prescription" ("prescription_id", "patient_id", "doctor_id", "prescription_date", "medication_name", "dosage", "frequency", "duration", "notes") OVERRIDING SYSTEM VALUE VALUES (30, 21, 17, '2026-02-14', 'Single Tablet', '1 Tablet', 'Twice a day', '7 Days', 'Consider available figure computer.');

-- Data for room_assignments
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (1, 8, NULL, NULL, '2025-11-22 01:08:40', '2025-11-30 01:08:40');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (2, 4, NULL, NULL, '2026-02-13 02:07:12', '2026-02-16 02:07:12');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (3, 8, 25, 47, '2026-01-24 05:14:59', '2026-01-26 05:14:59');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (4, 1, NULL, NULL, '2025-10-28 11:49:33', '2025-11-01 11:49:33');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (5, 2, NULL, NULL, '2025-09-27 00:06:56', '2025-09-30 00:06:56');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (6, 19, 26, NULL, '2026-06-08 15:43:20', '2026-06-11 15:43:20');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (7, 17, NULL, NULL, '2026-07-06 20:45:10', '2026-07-14 20:45:10');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (8, 10, 28, NULL, '2026-04-01 18:37:50', '2026-04-10 18:37:50');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (9, 3, 11, 30, '2025-10-11 21:47:16', '2025-10-13 21:47:16');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (10, 17, NULL, 25, '2026-01-03 05:37:46', '2026-01-11 05:37:46');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (11, 17, NULL, NULL, '2026-08-22 18:03:57', '2026-08-26 18:03:57');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (12, 13, 23, 39, '2026-03-12 22:11:41', '2026-03-17 22:11:41');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (13, 14, NULL, 4, '2026-01-15 13:00:24', '2026-01-22 13:00:24');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (14, 18, NULL, NULL, '2026-01-31 13:02:18', '2026-02-10 13:02:18');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (15, 9, NULL, NULL, '2026-06-18 20:01:57', '2026-06-28 20:01:57');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (16, 18, 19, 49, '2026-07-27 16:58:50', '2026-08-03 16:58:50');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (17, 17, NULL, NULL, '2026-07-19 10:23:11', '2026-07-26 10:23:11');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (18, 15, NULL, 14, '2025-11-26 13:01:30', '2025-12-04 13:01:30');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (19, 12, 27, NULL, '2025-12-07 21:25:42', '2025-12-08 21:25:42');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (20, 10, NULL, NULL, '2026-06-12 01:34:39', '2026-06-15 01:34:39');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (21, 4, 8, NULL, '2025-09-01 04:37:03', '2025-09-10 04:37:03');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (22, 8, 7, NULL, '2026-01-07 11:18:29', '2026-01-14 11:18:29');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (23, 20, 27, NULL, '2026-02-19 22:03:16', '2026-02-21 22:03:16');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (24, 17, 16, NULL, '2026-03-09 11:32:53', '2026-03-10 11:32:53');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (25, 4, 15, 36, '2026-06-03 11:27:46', '2026-06-12 11:27:46');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (26, 7, NULL, 20, '2026-03-22 21:47:41', '2026-03-25 21:47:41');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (27, 11, 2, NULL, '2026-03-05 07:31:51', '2026-03-12 07:31:51');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (28, 16, NULL, 11, '2026-06-22 11:16:32', '2026-06-26 11:16:32');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (29, 1, 26, 4, '2026-07-27 11:21:26', '2026-08-01 11:21:26');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (30, 18, NULL, 41, '2025-12-14 23:51:25', '2025-12-24 23:51:25');
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (31, 1, NULL, NULL, '2026-08-24 10:40:05.135385', NULL);
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (32, 1, NULL, NULL, '2026-08-24 10:40:05.138059', NULL);
INSERT INTO "room_assignments" ("assignment_id", "room_id", "staff_id", "patient_id", "assignment_date", "end_date") OVERRIDING SYSTEM VALUE VALUES (33, 1, NULL, NULL, '2026-08-24 10:40:05.138888', NULL);

-- Data for room_types
INSERT INTO "room_types" ("room_type_id", "room_type_name", "description") OVERRIDING SYSTEM VALUE VALUES (1, 'ICU', 'Intensive Care Unit');
INSERT INTO "room_types" ("room_type_id", "room_type_name", "description") OVERRIDING SYSTEM VALUE VALUES (2, 'Laboratory', 'Medical Lab');
INSERT INTO "room_types" ("room_type_id", "room_type_name", "description") OVERRIDING SYSTEM VALUE VALUES (3, 'Operating', 'Operating Theater');
INSERT INTO "room_types" ("room_type_id", "room_type_name", "description") OVERRIDING SYSTEM VALUE VALUES (4, 'General', 'General Ward');
INSERT INTO "room_types" ("room_type_id", "room_type_name", "description") OVERRIDING SYSTEM VALUE VALUES (5, 'Staff', 'Staff Lounge');

-- Data for rooms
INSERT INTO "rooms" ("room_id", "room_number", "room_type_id", "capacity", "status", "last_serviced") OVERRIDING SYSTEM VALUE VALUES (1, 'R100', 3, 3, 'Under Maintenance', '2026-07-19');
INSERT INTO "rooms" ("room_id", "room_number", "room_type_id", "capacity", "status", "last_serviced") OVERRIDING SYSTEM VALUE VALUES (2, 'R101', 3, 5, 'Under Maintenance', '2026-01-21');
INSERT INTO "rooms" ("room_id", "room_number", "room_type_id", "capacity", "status", "last_serviced") OVERRIDING SYSTEM VALUE VALUES (3, 'R102', 5, 3, 'Occupied', '2026-05-03');
INSERT INTO "rooms" ("room_id", "room_number", "room_type_id", "capacity", "status", "last_serviced") OVERRIDING SYSTEM VALUE VALUES (4, 'R103', 4, 2, 'Under Maintenance', '2025-12-04');
INSERT INTO "rooms" ("room_id", "room_number", "room_type_id", "capacity", "status", "last_serviced") OVERRIDING SYSTEM VALUE VALUES (5, 'R104', 1, 3, 'Available', '2026-05-26');
INSERT INTO "rooms" ("room_id", "room_number", "room_type_id", "capacity", "status", "last_serviced") OVERRIDING SYSTEM VALUE VALUES (6, 'R105', 5, 3, 'Available', '2025-12-14');
INSERT INTO "rooms" ("room_id", "room_number", "room_type_id", "capacity", "status", "last_serviced") OVERRIDING SYSTEM VALUE VALUES (7, 'R106', 3, 4, 'Available', '2026-01-16');
INSERT INTO "rooms" ("room_id", "room_number", "room_type_id", "capacity", "status", "last_serviced") OVERRIDING SYSTEM VALUE VALUES (8, 'R107', 3, 2, 'Occupied', '2025-12-09');
INSERT INTO "rooms" ("room_id", "room_number", "room_type_id", "capacity", "status", "last_serviced") OVERRIDING SYSTEM VALUE VALUES (9, 'R108', 5, 3, 'Available', '2026-05-01');
INSERT INTO "rooms" ("room_id", "room_number", "room_type_id", "capacity", "status", "last_serviced") OVERRIDING SYSTEM VALUE VALUES (10, 'R109', 5, 5, 'Occupied', '2026-04-11');
INSERT INTO "rooms" ("room_id", "room_number", "room_type_id", "capacity", "status", "last_serviced") OVERRIDING SYSTEM VALUE VALUES (11, 'R110', 5, 4, 'Available', '2025-11-10');
INSERT INTO "rooms" ("room_id", "room_number", "room_type_id", "capacity", "status", "last_serviced") OVERRIDING SYSTEM VALUE VALUES (12, 'R111', 5, 3, 'Occupied', '2026-02-03');
INSERT INTO "rooms" ("room_id", "room_number", "room_type_id", "capacity", "status", "last_serviced") OVERRIDING SYSTEM VALUE VALUES (13, 'R112', 5, 5, 'Available', '2026-05-24');
INSERT INTO "rooms" ("room_id", "room_number", "room_type_id", "capacity", "status", "last_serviced") OVERRIDING SYSTEM VALUE VALUES (14, 'R113', 1, 2, 'Available', '2025-12-05');
INSERT INTO "rooms" ("room_id", "room_number", "room_type_id", "capacity", "status", "last_serviced") OVERRIDING SYSTEM VALUE VALUES (15, 'R114', 2, 4, 'Available', '2026-08-13');
INSERT INTO "rooms" ("room_id", "room_number", "room_type_id", "capacity", "status", "last_serviced") OVERRIDING SYSTEM VALUE VALUES (16, 'R115', 1, 4, 'Occupied', '2026-05-04');
INSERT INTO "rooms" ("room_id", "room_number", "room_type_id", "capacity", "status", "last_serviced") OVERRIDING SYSTEM VALUE VALUES (17, 'R116', 3, 3, 'Under Maintenance', '2026-06-29');
INSERT INTO "rooms" ("room_id", "room_number", "room_type_id", "capacity", "status", "last_serviced") OVERRIDING SYSTEM VALUE VALUES (18, 'R117', 4, 4, 'Under Maintenance', '2026-05-29');
INSERT INTO "rooms" ("room_id", "room_number", "room_type_id", "capacity", "status", "last_serviced") OVERRIDING SYSTEM VALUE VALUES (19, 'R118', 2, 5, 'Occupied', '2026-06-26');
INSERT INTO "rooms" ("room_id", "room_number", "room_type_id", "capacity", "status", "last_serviced") OVERRIDING SYSTEM VALUE VALUES (20, 'R119', 4, 4, 'Available', '2025-09-26');

-- Data for staff
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (1, 'Jeffrey', 'Hamilton', 'Admin', 4, '0915164570', 'dcamacho@example.org', '6789 Gerald Drive Apt. 465
East Tyler, MA 79433', '2022-07-29');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (2, 'Steven', 'Phillips', 'Worker', 7, '0912209816', 'stacyfields@example.net', '184 Diaz Lock
Rhondaside, CT 37584', '2022-03-21');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (3, 'Tammy', 'Marquez', 'Lab Assistant', 3, '0910973924', 'george88@example.org', '4881 Jesse Run
Hallview, FL 31374', '2023-02-12');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (4, 'Patricia', 'Avila', 'Pharmacist', 4, '0937821410', 'ejames@example.net', '837 Joshua Circles
Perrymouth, KY 95153', '2022-03-28');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (5, 'Michael', 'Greene', 'Nurse', 7, '0906756119', 'wilkinsmatthew@example.com', '98967 Alexander Crossing Suite 216
Johnsonborough, NE 47064', '2023-01-12');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (6, 'Linda', 'Miller', 'Lab Assistant', 6, '0994784901', 'michaelnichols@example.com', '5040 Margaret Vista Apt. 611
Amychester, IL 05341', '2021-09-05');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (7, 'Anna', 'Arroyo', 'Worker', 3, '0952012678', 'dsanchez@example.org', '0885 Joseph Ford
South Brettside, FM 00677', '2026-08-17');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (8, 'Anne', 'Martin', 'Admin', 4, '0983138477', 'wanda26@example.com', '874 Stephen Shoal
Amandahaven, NJ 79212', '2026-05-26');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (9, 'Michael', 'Walker', 'Worker', 6, '0930076650', 'jordanleslie@example.net', '0784 Lauren Lake
Tuckerburgh, MH 75428', '2025-12-11');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (10, 'David', 'Kelly', 'Lab Assistant', 7, '0919760703', 'yanderson@example.org', '185 Dean Ridge Apt. 314
Davisfort, AR 58414', '2024-10-26');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (11, 'Juan', 'Rice', 'Driver', 8, '0957891398', 'kevin02@example.org', '7148 Watkins Manors
Keithfurt, MI 51498', '2025-02-19');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (12, 'Elizabeth', 'Dean', 'Driver', 9, '0904733355', 'hawkinsmisty@example.org', 'USCGC Freeman
FPO AA 97776', '2021-12-01');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (13, 'Ryan', 'Cox', 'Nurse', 2, '0979982411', 'murphyjacob@example.net', 'USNV Ferguson
FPO AP 60619', '2025-04-07');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (14, 'Paul', 'Jackson', 'Driver', 3, '0992511610', 'pwatson@example.com', '964 Mack Village
Tarafort, WV 54001', '2023-07-12');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (15, 'Thomas', 'Smith', 'Nurse', 8, '0908959831', 'brandy79@example.net', 'PSC 0787, Box 6922
APO AE 35800', '2022-12-29');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (16, 'Molly', 'Osborne', 'Pharmacist', 1, '0930878069', 'spearspatricia@example.org', '078 Rebecca Points Suite 079
New Matthew, ID 43697', '2022-04-30');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (17, 'Elizabeth', 'Scott', 'Technician', 1, '0969357548', 'jeanne67@example.com', '9574 Allen Curve
North Gregory, KS 38466', '2026-01-26');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (18, 'Susan', 'Davis', 'Pharmacist', 10, '0935624142', 'bmartin@example.net', '654 Michael Mountain
Thomasbury, ID 90421', '2023-12-31');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (19, 'Mary', 'Schultz', 'Lab Assistant', 2, '0920231324', 'mcfarlanddaniel@example.org', '9627 Mcfarland Shore
West Beth, MD 45446', '2024-03-04');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (20, 'Stephen', 'Davis', 'Driver', 8, '0994928085', 'mark30@example.com', '418 Johnny Views
Lake Mariachester, IN 74106', '2022-08-07');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (21, 'Sharon', 'Jones', 'Nurse', 1, '0922240980', 'douglassmith@example.com', '016 Ramirez Ramp
New John, VT 24939', '2024-03-06');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (22, 'Andrew', 'Silva', 'Technician', 9, '0943837165', 'nicolelindsey@example.com', '886 White Lodge Apt. 925
Madisonbury, MD 45534', '2023-02-23');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (23, 'Katherine', 'Jenkins', 'Technician', 7, '0917163439', 'jaimecummings@example.net', '785 Lauren Views Apt. 064
Clarkland, IN 34935', '2022-04-04');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (24, 'Christopher', 'Powers', 'Lab Assistant', 3, '0926630134', 'maureenjackson@example.com', '841 Ashley Run Apt. 206
Mariatown, NJ 02472', '2025-01-16');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (25, 'Deanna', 'Smith', 'Technician', 2, '0959540196', 'sdelgado@example.net', '3926 Joyce Crest
Samanthashire, PW 55412', '2025-07-12');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (26, 'Jason', 'Bryan', 'Technician', 7, '0990997347', 'jonestaylor@example.net', '8521 Wilson Valley Apt. 988
Port Christinamouth, TN 63332', '2025-10-01');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (27, 'Denise', 'Evans', 'Technician', 4, '0934311397', 'charles32@example.net', '050 Crosby Port Suite 170
Kevinborough, RI 91785', '2024-01-14');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (28, 'Michael', 'Cabrera', 'Technician', 7, '0986736017', 'nichole50@example.net', '26716 Gary Vista Apt. 928
Nicholaschester, GA 03342', '2025-09-09');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (29, 'Jane', 'Stewart', 'Lab Assistant', 5, '0971224245', 'floreskathryn@example.org', '67147 Montoya Dam Apt. 567
Deniseshire, UT 91155', '2025-01-20');
INSERT INTO "staff" ("staff_id", "first_name", "last_name", "role", "department_id", "contact_number", "email", "address", "hire_date") OVERRIDING SYSTEM VALUE VALUES (30, 'Barbara', 'Rivas', 'Driver', 9, '0900700105', 'jevans@example.com', 'USNV Acosta
FPO AA 94616', '2025-07-26');

-- Data for workers
INSERT INTO "workers" ("worker_id", "staff_id", "job_title", "work_schedule") OVERRIDING SYSTEM VALUE VALUES (1, 2, 'Cleaner', 'Morning Shift');
INSERT INTO "workers" ("worker_id", "staff_id", "job_title", "work_schedule") OVERRIDING SYSTEM VALUE VALUES (2, 7, 'Security', 'Morning Shift');
INSERT INTO "workers" ("worker_id", "staff_id", "job_title", "work_schedule") OVERRIDING SYSTEM VALUE VALUES (3, 9, 'Maintenance', 'Morning Shift');

SET session_replication_role = DEFAULT;

-- UPDATE departments to fix circular dependency
UPDATE "departments" SET "head_doctor_id" = 16 WHERE "department_id" = 1;
UPDATE "departments" SET "head_doctor_id" = 2 WHERE "department_id" = 2;
UPDATE "departments" SET "head_doctor_id" = 9 WHERE "department_id" = 3;
UPDATE "departments" SET "head_doctor_id" = 15 WHERE "department_id" = 4;
UPDATE "departments" SET "head_doctor_id" = 15 WHERE "department_id" = 5;
UPDATE "departments" SET "head_doctor_id" = 14 WHERE "department_id" = 6;
UPDATE "departments" SET "head_doctor_id" = 9 WHERE "department_id" = 7;
UPDATE "departments" SET "head_doctor_id" = 1 WHERE "department_id" = 8;
UPDATE "departments" SET "head_doctor_id" = 17 WHERE "department_id" = 9;
UPDATE "departments" SET "head_doctor_id" = 8 WHERE "department_id" = 10;

-- Trigger tu tinh lai total_amount sau khi moi bang phu thuoc da co data
UPDATE "billing" SET total_amount = 0;
