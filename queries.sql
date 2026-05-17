USE SmartHospital;

-- ==========================================
-- 1. BASIC DML (INSERT, UPDATE, DELETE, SELECT)
-- ==========================================

-- INSERT Sample Data
INSERT INTO Doctor (first_name, last_name, specialization, contact_number, email, consultation_fee, joining_date)
VALUES ('John', 'Doe', 'Cardiologist', '9876543210', 'johndoe@hospital.com', 500.00, '2023-01-15');

INSERT INTO Patient (first_name, last_name, dob, gender, blood_group, contact_number, address)
VALUES ('Alice', 'Smith', '1990-05-20', 'Female', 'O+', '9123456780', '123 Main St, NY');

INSERT INTO Appointment (patient_id, doctor_id, appointment_date, appointment_time, status)
VALUES (1, 1, '2024-05-20', '10:00:00', 'Scheduled');

-- UPDATE Example
UPDATE Patient 
SET address = '456 Oak Avenue, NY', contact_number = '9998887776' 
WHERE patient_id = 1;

-- DELETE Example
-- DELETE FROM Appointment WHERE status = 'Cancelled' AND appointment_date < CURRENT_DATE;

-- SELECT Example
SELECT first_name, last_name, specialization FROM Doctor WHERE consultation_fee < 1000;

-- ==========================================
-- 2. AGGREGATE FUNCTIONS, GROUP BY, HAVING, ORDER BY
-- ==========================================

-- Count number of appointments per doctor
SELECT d.first_name, d.last_name, COUNT(a.appointment_id) AS total_appointments
FROM Doctor d
JOIN Appointment a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.first_name, d.last_name
ORDER BY total_appointments DESC;

-- Find specializations with average fee greater than 400
SELECT specialization, AVG(consultation_fee) AS avg_fee
FROM Doctor
GROUP BY specialization
HAVING AVG(consultation_fee) > 400;

-- ==========================================
-- 3. JOINS
-- ==========================================

-- INNER JOIN: Fetch appointment details with Patient and Doctor names
SELECT a.appointment_date, a.appointment_time, p.first_name AS patient_name, d.first_name AS doctor_name, a.status
FROM Appointment a
INNER JOIN Patient p ON a.patient_id = p.patient_id
INNER JOIN Doctor d ON a.doctor_id = d.doctor_id;

-- LEFT JOIN: List all patients and their bills (even if they have no bills)
SELECT p.first_name, p.last_name, b.total_amount, b.payment_status
FROM Patient p
LEFT JOIN Billing b ON p.patient_id = b.patient_id;

-- RIGHT JOIN: List all bills and corresponding appointments (if linked)
SELECT b.bill_id, b.total_amount, a.appointment_date
FROM Appointment a
RIGHT JOIN Billing b ON a.appointment_id = b.appointment_id;

-- ==========================================
-- 4. SUBQUERIES
-- ==========================================

-- Find patients who have a bill amount greater than the average bill amount
SELECT first_name, last_name FROM Patient
WHERE patient_id IN (
    SELECT patient_id FROM Billing 
    WHERE total_amount > (SELECT AVG(total_amount) FROM Billing)
);

-- Find doctors who have no appointments scheduled
SELECT first_name, last_name FROM Doctor
WHERE doctor_id NOT IN (SELECT DISTINCT doctor_id FROM Appointment);

-- ==========================================
-- 5. VIEWS
-- ==========================================

-- View to display complete patient history safely without exposing raw IDs
CREATE VIEW Patient_History_View AS
SELECT p.first_name, p.last_name, m.diagnosis, m.prescription, m.record_date, d.first_name AS doctor_name
FROM Medical_Record m
JOIN Patient p ON m.patient_id = p.patient_id
JOIN Doctor d ON m.doctor_id = d.doctor_id;

-- Query the view
-- SELECT * FROM Patient_History_View WHERE first_name = 'Alice';

-- ==========================================
-- 6. STORED PROCEDURES
-- ==========================================

-- Procedure to schedule an appointment and automatically generate a draft bill
DELIMITER //
CREATE PROCEDURE ScheduleAndBill(
    IN p_patient_id INT, 
    IN p_doctor_id INT, 
    IN p_date DATE, 
    IN p_time TIME
)
BEGIN
    DECLARE v_fee DECIMAL(10,2);
    DECLARE v_app_id INT;

    -- Get doctor's fee
    SELECT consultation_fee INTO v_fee FROM Doctor WHERE doctor_id = p_doctor_id;
    
    -- Insert Appointment
    INSERT INTO Appointment (patient_id, doctor_id, appointment_date, appointment_time)
    VALUES (p_patient_id, p_doctor_id, p_date, p_time);
    
    -- Get last inserted appointment id
    SET v_app_id = LAST_INSERT_ID();
    
    -- Generate Bill
    INSERT INTO Billing (patient_id, appointment_id, total_amount, payment_status)
    VALUES (p_patient_id, v_app_id, v_fee, 'Unpaid');
END //
DELIMITER ;

-- CALL ScheduleAndBill(1, 1, '2024-06-01', '14:30:00');

-- ==========================================
-- 7. TRIGGERS
-- ==========================================

-- Trigger to prevent booking past dates
DELIMITER //
CREATE TRIGGER Prevent_Past_Appointments
BEFORE INSERT ON Appointment
FOR EACH ROW
BEGIN
    IF NEW.appointment_date < CURRENT_DATE THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error: Cannot schedule appointments in the past.';
    END IF;
END //
DELIMITER ;

-- Trigger to update medicine stock after a prescription (pseudo logic for demo)
-- Assuming a junction table exists for Medicine_Given, we would decrement stock_quantity in Medicine table.
