-- 3a. Insert Appointment with NULL doctor_id
DO $$ 
DECLARE 
    v_app_id INT;
    v_bill_id INT;
    v_total_amount DECIMAL(10,2);
BEGIN
    INSERT INTO Appointments (patient_id, doctor_id, appointment_date, appointment_time, purpose, status) 
    VALUES (1, NULL, CURRENT_DATE, '10:00:00', 'Test NULL doctor', 'Scheduled') 
    RETURNING appointment_id INTO v_app_id;

    RAISE NOTICE 'Created Appointment ID: %', v_app_id;

    INSERT INTO Billing (patient_id, appointment_id, total_amount, payment_status)
    VALUES (1, v_app_id, 0, 'Pending')
    RETURNING bill_id, total_amount INTO v_bill_id, v_total_amount;

    RAISE NOTICE 'Created Billing ID: % with total_amount: %', v_bill_id, v_total_amount;
END $$;

-- 3b. Query future appointments
SELECT COUNT(*) AS future_appointments FROM Appointments WHERE appointment_date > CURRENT_DATE;
