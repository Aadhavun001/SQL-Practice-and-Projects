CREATE DATABASE HospitalDB;
use HospitalDB;
CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(50) NOT NULL,
    gender VARCHAR(10),
    disease VARCHAR(50),
    doctor_name VARCHAR(50),
    treatment_cost DECIMAL(10,2) CHECK (treatment_cost > 0),
    admission_date DATE
);
INSERT INTO patients VALUES
(1, 'Aadhi', 'Male', 'Fever', 'Dr. Kumar', 5000, '2025-01-10'),
(2, 'Priya', 'Female', 'Diabetes', 'Dr. Ravi', 12000, '2025-02-15'),
(3, 'Dinesh', 'Male', 'Fever', 'Dr. Kumar', 4000, '2025-03-12'),
(4, 'Deeksha', 'Female', 'Heart Disease', 'Dr. Suresh', 25000, '2024-05-20'),
(5, 'Rohit', 'Male', 'Diabetes', 'Dr. Ravi', 15000, '2025-06-18'),
(6, 'Shreya', 'Female', 'Fever', 'Dr. Kumar', 6000, '2024-07-22'),
(7, 'Dharsha', 'Male', 'Asthma', 'Dr. Suresh', 10000, '2025-08-11'),
(8, 'Myna', 'Female', 'Heart Disease', 'Dr. Ravi', 30000, '2025-09-05'),
(9, 'Ajay', 'Male', 'Asthma', 'Dr. Kumar', 8000, '2024-10-14'),
(10, 'Nandhini', 'Female', 'Diabetes', 'Dr. Suresh', 18000, '2025-11-25');
SELECT* FROM patients;
SELECT UPPER(patient_name) as patient_name from patients;
SELECT patient_name, MONTH(admission_date) AS Admission_Month, YEAR(admission_date) AS Admission_Year FROM patients;
SELECT* FROM patients WHERE YEAR(admission_date) = 2025;
SELECT disease,SUM(treatment_cost) AS Total_Treatment_Cost FROM patients GROUP BY disease;
SELECT doctor_name, AVG(treatment_cost) AS Average_Treatment_Cost FROM patients GROUP BY doctor_name;
SELECT doctor_name, COUNT(*) AS Total_Patients FROM patients GROUP BY doctor_name HAVING COUNT(*) > 2;
SELECT MAX(treatment_cost) AS Highest_Cost, MIN(treatment_cost) AS Lowest_Cost FROM patients;