# STAGE 1
-- 1. Project Title
-- Hospital Management System Using SQL
-- 2. Introduction
-- A Hospital Management System is a database-based application designed to manage hospital activities and maintain patient-related information.

-- It stores and organizes information about patients, doctors, departments, appointments, hospital admissions, rooms and billing.

-- The system helps hospitals manage their daily operations efficiently and retrieve information whenever required.
-- 3. Purpose of the Database
-- The purpose of this database is to:
-- - Store patient information.
-- - Maintain doctor and department details.
-- - Manage patient appointments.
-- - Track hospital admissions and room allocation.
-- - Maintain patient billing information.
-- - Generate useful reports for hospital management.
-- 4. Problems the Database Will Solve
-- 1. Difficulty maintaining patient records manually.
-- 2. Difficulty managing doctor appointments.
-- 3. Difficulty tracking patient admissions and discharges.
-- 4. Problems with room allocation.
-- 5. Difficulty maintaining billing records.
-- 6. Time-consuming retrieval of hospital information.
-- 7. Difficulty analysing hospital performance.
-- 5. Main Entities
-- We will use seven main entities (tables):
-- 1. Patients
-- 2. Doctors
-- 3. Departments
-- 4. Appointments
-- 5. Rooms
-- 6. Admissions
-- 7. Bills

# STAGE 3
CREATE DATABASE hospital_management;

USE hospital_management;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    phone VARCHAR(15),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    age INT,
    gender VARCHAR(10),
    phone VARCHAR(15),
    address VARCHAR(200)
);

CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_status VARCHAR(30),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

CREATE TABLE rooms (
    room_id INT PRIMARY KEY ,
    room_number VARCHAR(10) NOT NULL,
    room_type VARCHAR(50),
    daily_charge DECIMAL(10,2) NOT NULL
);

CREATE TABLE admissions (
    admission_id INT PRIMARY KEY ,
    patient_id INT NOT NULL,
    room_id INT NOT NULL,
    admission_date DATE NOT NULL,
    discharge_date DATE,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);

CREATE TABLE bills (
    bill_id INT PRIMARY KEY ,
    patient_id INT NOT NULL,
    admission_id INT,
    total_amount DECIMAL(10,2) NOT NULL,
    payment_status VARCHAR(30),

    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (admission_id) REFERENCES admissions(admission_id)
);

SHOW TABLES;
# STAGE 4
INSERT INTO departments VALUES
(1, 'Cardiology', 'First Floor'),
(2, 'Neurology', 'Second Floor'),
(3, 'Orthopedics', 'First Floor'),
(4, 'Pediatrics', 'Third Floor'),
(5, 'Dermatology', 'Second Floor'),
(6, 'Gynecology', 'Third Floor'),
(7, 'Oncology', 'Fourth Floor'),
(8, 'ENT', 'Second Floor'),
(9, 'General Medicine', 'Ground Floor'),
(10, 'Dental', 'Ground Floor');

INSERT INTO doctors VALUES
(1, 'Dr. Arun Kumar', 'Cardiologist', '9876543210', 1),
(2, 'Dr. Afra Mujeeb', 'Neurologist', '9876543211', 2),
(3, 'Dr. Rahul Menon', 'Orthopedic Surgeon', '9876543212', 3),
(4, 'Dr. Anjali Das', 'Pediatrician', '9876543213', 4),
(5, 'Dr. Sneha Thomas', 'Dermatologist', '9876543214', 5),
(6, 'Dr. Vivek Raj', 'Gynecologist', '9876543215', 6),
(7, 'Dr. Neha Sharma', 'Oncologist', '9876543216', 7),
(8, 'Dr. Akhil Mohan', 'ENT Specialist', '9876543217', 8),
(9, 'Dr. Priya Menon', 'General Physician', '9876543218', 9),
(10, 'Dr. Farhan Ali', 'Dentist', '9876543219', 10);

INSERT INTO patients VALUES
(1, 'Amina Rahman', 25, 'Female', '9123456780', 'Calicut'),
(2, 'Rahul Das', 35, 'Male', '9123456781', 'Kochi'),
(3, 'Sneha Nair', 28, 'Female', '9123456782', 'Thrissur'),
(4, 'Arjun Kumar', 45, 'Male', '9123456783', 'Malappuram'),
(5, 'Priya Thomas', 32, 'Female', '9123456784', 'Kannur'),
(6, 'Mohammed Ashraf', 50, 'Male', '9123456785', 'Calicut'),
(7, 'Anjali Menon', 19, 'Female', '9123456786', 'Palakkad'),
(8, 'Vishnu Raj', 60, 'Male', '9123456787', 'Kochi'),
(9, 'Fathima Shirin', 40, 'Female', '9123456788', 'Wayanad'),
(10, 'Nikhil Varma', 30, 'Male', '9123456789', 'Kollam');

select * from patients;

INSERT INTO rooms VALUES
(1, 'R101', 'General Ward', 1000.00),
(2, 'R102', 'General Ward', 1000.00),
(3, 'R103', 'Semi Private', 2000.00),
(4, 'R104', 'Semi Private', 2000.00),
(5, 'R105', 'Private', 3500.00),
(6, 'R106', 'Private', 3500.00),
(7, 'R107', 'ICU', 5000.00),
(8, 'R108', 'ICU', 5000.00),
(9, 'R109', 'Deluxe', 4500.00),
(10, 'R110', 'Deluxe', 4500.00);

INSERT INTO appointments VALUES
(1, 1, 1, '2026-11-01', 'Completed'),
(2, 2, 2, '2026-11-02', 'Completed'),
(3, 3, 3, '2026-11-03', 'Scheduled'),
(4, 4, 4, '2026-11-04', 'Completed'),
(5, 5, 5, '2026-11-05', 'Cancelled'),
(6, 6, 6, '2026-11-06', 'Completed'),
(7, 7, 7, '2026-11-07', 'Scheduled'),
(8, 8, 8, '2026-11-08', 'Completed'),
(9, 9, 9, '2026-11-09', 'Scheduled'),
(10, 10, 10, '2026-11-10', 'Completed');

INSERT INTO admissions VALUES
(1, 1, 1, '2026-10-20', '2026-10-23'),
(2, 2, 2, '2026-10-21', '2026-10-25'),
(3, 3, 3, '2026-10-22', '2026-10-26'),
(4, 4, 4, '2026-10-23', '2026-10-28'),
(5, 5, 5, '2026-10-24', '2026-10-27'),
(6, 6, 6, '2026-10-25', '2026-10-30'),
(7, 7, 7, '2026-10-26', '2026-10-29'),
(8, 8, 8, '2026-10-27', '2026-11-01'),
(9, 9, 9, '2026-10-28', '2026-11-02'),
(10, 10, 10, '2026-10-29', '2026-11-03');

INSERT INTO bills VALUES
(1, 1, 1, 5000.00, 'Paid'),
(2, 2, 2, 7500.00, 'Pending'),
(3, 3, 3, 8500.00, 'Paid'),
(4, 4, 4, 12000.00, 'Pending'),
(5, 5, 5, 9500.00, 'Paid'),
(6, 6, 6, 15000.00, 'Paid'),
(7, 7, 7, 20000.00, 'Pending'),
(8, 8, 8, 18000.00, 'Paid'),
(9, 9, 9, 11000.00, 'Pending'),
(10, 10, 10, 6500.00, 'Paid');

UPDATE patients
SET address = 'Kozhikode'
WHERE patient_id = 1;

UPDATE doctors
SET specialization = 'Senior Cardiologist'
WHERE doctor_id = 1;

UPDATE bills
SET payment_status = 'Paid'
WHERE bill_id = 2;

DELETE FROM appointments
WHERE appointment_id = 5;

ALTER TABLE patients
ADD email VARCHAR(100);

ALTER TABLE patients
MODIFY address VARCHAR(250);

ALTER TABLE doctors
ADD email VARCHAR(100);

SELECT * from patients;

SELECT d.doctor_name, d.specialization, dep.department_name
FROM doctors d
JOIN departments dep
ON d.department_id = dep.department_id
WHERE dep.department_name = 'Cardiology';

SELECT COUNT(*) AS total_patients FROM patients;

SELECT dep.department_name,
COUNT(d.doctor_id) AS total_doctors
FROM departments dep
LEFT JOIN doctors d
ON dep.department_id = d.department_id
GROUP BY dep.department_name;

# STAGE 5
SELECT patient_name, age FROM patients WHERE age > 40;

SELECT * FROM appointments
WHERE appointment_status = 'Scheduled';

SELECT room_number, room_type, daily_charge
FROM rooms
ORDER BY daily_charge DESC
LIMIT 1;

SELECT SUM(total_amount) AS total_revenue
FROM bills;

SELECT p.patient_name, b.total_amount, b.payment_status
FROM patients p
JOIN bills b
ON p.patient_id = b.patient_id
WHERE b.payment_status = 'Pending';

SELECT d.doctor_name,
COUNT(a.appointment_id) AS total_appointments
FROM doctors d
JOIN appointments a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.doctor_name
ORDER BY total_appointments DESC
LIMIT 1;

SELECT DISTINCT p.patient_id, p.patient_name
FROM patients p
JOIN admissions a
ON p.patient_id = a.patient_id;

SELECT AVG(total_amount) AS average_bill
FROM bills;