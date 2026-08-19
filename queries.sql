DROP DATABASE IF EXISTS hospital_management;

CREATE DATABASE hospital_management;

USE hospital_management;


CREATE TABLE departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100)
);


CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    doctor_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(15) UNIQUE,
    specialization VARCHAR(100) NOT NULL,
    experience_years INT CHECK (experience_years >= 0),
    salary DECIMAL(10,2) CHECK (salary >= 0),
    department_id INT,

    CONSTRAINT fk_doctor_department
    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);


CREATE TABLE patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE,
    phone VARCHAR(15) UNIQUE,
    age INT CHECK (age > 0),
    gender VARCHAR(10) CHECK (gender IN ('Male', 'Female', 'Other')),
    city VARCHAR(50),
    registration_date DATE DEFAULT (CURRENT_DATE)
);


CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATE DEFAULT (CURRENT_DATE),

    status VARCHAR(20) DEFAULT 'SCHEDULED'
        CHECK (status IN ('SCHEDULED', 'COMPLETED', 'CANCELLED')),

    diagnosis VARCHAR(255),

    consultation_fee DECIMAL(10,2)
        CHECK (consultation_fee >= 0),

    CONSTRAINT fk_appointment_patient
    FOREIGN KEY (patient_id)
    REFERENCES patients(patient_id),

    CONSTRAINT fk_appointment_doctor
    FOREIGN KEY (doctor_id)
    REFERENCES doctors(doctor_id)
);



CREATE TABLE medicines (
    medicine_id INT PRIMARY KEY AUTO_INCREMENT,
    medicine_name VARCHAR(100) NOT NULL UNIQUE,
    category VARCHAR(50),
    price DECIMAL(10,2) CHECK (price >= 0),
    stock_quantity INT CHECK (stock_quantity >= 0)
);


CREATE TABLE prescriptions (
    prescription_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_id INT NOT NULL,
    medicine_id INT NOT NULL,
    dosage VARCHAR(100),
    duration_days INT CHECK (duration_days > 0),

    CONSTRAINT fk_prescription_appointment
    FOREIGN KEY (appointment_id)
    REFERENCES appointments(appointment_id),

    CONSTRAINT fk_prescription_medicine
    FOREIGN KEY (medicine_id)
    REFERENCES medicines(medicine_id)
);

SHOW TABLES;
INSERT INTO departments
(department_name, location)
VALUES
('Cardiology', 'Block A'),
('Neurology', 'Block B'),
('Orthopedics', 'Block C'),
('Pediatrics', 'Block D'),
('General Medicine', 'Block E');
SELECT * FROM departments;