INSERT INTO departments
(department_name, location)
VALUES
('Cardiology', 'Block A'),
('Neurology', 'Block B'),
('Orthopedics', 'Block C'),
('Pediatrics', 'Block D'),
('General Medicine', 'Block E');

SELECT * FROM departments;

INSERT INTO doctors
(doctor_name, email, phone, specialization, experience_years, salary, department_id)
VALUES
('Dr. Amit Sharma', 'amit@hospital.com', '9876500001', 'Cardiologist', 12, 120000, 1),
('Dr. Priya Singh', 'priya@hospital.com', '9876500002', 'Neurologist', 10, 110000, 2),
('Dr. Rahul Das', 'rahul@hospital.com', '9876500003', 'Orthopedic', 8, 95000, 3),
('Dr. Sneha Roy', 'sneha@hospital.com', '9876500004', 'Pediatrician', 7, 85000, 4),
('Dr. Arjun Mehta', 'arjun@hospital.com', '9876500005', 'Physician', 15, 130000, 5),
('Dr. Neha Gupta', 'neha@hospital.com', '9876500006', 'Cardiologist', 6, 90000, 1);

SELECT * FROM doctors;

INSERT INTO patients
(patient_name, email, phone, age, gender, city)
VALUES
('Rohan Kumar', 'rohan@gmail.com', '9000000001', 25, 'Male', 'Kolkata'),
('Ananya Singh', 'ananya@gmail.com', '9000000002', 32, 'Female', 'Delhi'),
('Rahul Verma', 'rahul@gmail.com', '9000000003', 45, 'Male', 'Kolkata'),
('Priya Das', 'priya@gmail.com', '9000000004', 28, 'Female', 'Mumbai'),
('Amit Roy', 'amit@gmail.com', '9000000005', 55, 'Male', 'Delhi'),
('Sneha Paul', 'sneha@gmail.com', '9000000006', 18, 'Female', 'Kolkata'),
('Karan Mehta', 'karan@gmail.com', '9000000007', 40, 'Male', 'Bangalore'),
('Neha Sen', 'neha@gmail.com', '9000000008', 35, 'Female', 'Kolkata');

SELECT * FROM patients;

INSERT INTO appointments
(patient_id, doctor_id, appointment_date, status, diagnosis, consultation_fee)
VALUES
(1, 1, '2026-01-10', 'COMPLETED', 'Chest Pain', 1500),
(2, 2, '2026-01-15', 'COMPLETED', 'Migraine', 1200),
(3, 1, '2026-02-05', 'COMPLETED', 'Heart Checkup', 1500),
(4, 3, '2026-02-10', 'COMPLETED', 'Knee Pain', 1000),
(5, 5, '2026-02-15', 'COMPLETED', 'Diabetes', 800),
(6, 4, '2026-03-01', 'SCHEDULED', 'General Checkup', 700),
(7, 3, '2026-03-05', 'COMPLETED', 'Back Pain', 1000),
(8, 6, '2026-03-10', 'SCHEDULED', 'Heart Checkup', 1500),
(1, 6, '2026-03-15', 'COMPLETED', 'Follow-up', 1500),
(3, 5, '2026-03-20', 'COMPLETED', 'Routine Checkup', 800);

SELECT * FROM appointments;

INSERT INTO medicines
(medicine_name, category, price, stock_quantity)
VALUES
('Paracetamol', 'Pain Relief', 50, 200),
('Amoxicillin', 'Antibiotic', 120, 150),
('Aspirin', 'Cardiac', 80, 100),
('Metformin', 'Diabetes', 150, 120),
('Ibuprofen', 'Pain Relief', 90, 180),
('Azithromycin', 'Antibiotic', 200, 80);

SELECT * FROM medicines;


INSERT INTO prescriptions
(appointment_id, medicine_id, dosage, duration_days)
VALUES
(1, 3, '1 tablet daily', 10),
(1, 1, '1 tablet twice daily', 5),
(2, 1, '1 tablet when required', 5),
(3, 3, '1 tablet daily', 15),
(4, 5, '1 tablet twice daily', 7),
(5, 4, '1 tablet daily', 30),
(7, 5, '1 tablet twice daily', 10),
(9, 3, '1 tablet daily', 15);


SELECT * FROM prescriptions;

UPDATE doctors SET salary = 125000 WHERE doctor_id = 1;

SELECT * FROM doctors;

DELETE FROM prescriptions WHERE prescription_id = 8;

SELECT * FROM prescriptions;

SELECT * FROM appointments ORDER BY appointment_date;

SELECT diagnosis, COUNT(*) PATIENT_NUMBER FROM appointments GROUP BY diagnosis; 

SELECT specialization, AVG(salary) AS avg_salary FROM doctors GROUP BY specialization HAVING AVG(salary) > 100000;

SELECT * CASE WHEN age BETWEEN 1 AND 30 THEN "YOUNG" WHEN age BETWEEN 31 AND 60 THEN "MIDDLE AGED" ELSE "OLD" END AS AGE_CATEGORY FROM patients;

SELECT doctor_name, specialization, salary FROM doctors WHERE salary > (SELECT AVG(salary)FROM doctors);

SELECT p.patient_name, d.doctor_name, d.specialization FROM patients p INNER JOIN appointments a ON p.patient_id = a.patient_id INNER JOIN doctors d ON a.doctor_id = d.doctor_id;

SELECT d.doctor_name FROM doctors d LEFT JOIN appointments a ON d.doctor_id = a.doctor_idWHERE a.appointment_id IS NULL;