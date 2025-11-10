-- ======================================================================
-- Lab Experiment – GROUP BY, HAVING, ORDER BY and INDEXING
-- Lab Experiment 08
-- ======================================================================
-- ======================================================================
-- STUDENT NAME: Niteesh Balajee
-- USN: 1RUA24SCS0066
-- SECTION: B 
-- ======================================================================

-- Objective:
-- 1. To understand and apply the SQL GROUP BY clause to group rows based on column values and perform aggregate operations.
-- 2. To explore the HAVING clause for filtering grouped data post aggregation.
-- 3. To use the ORDER BY clause to sort query results in ascending or descending order.
-- 4. To implement Indexing in SQL for improving query performance.

-- ======================================================================
-- Step 1: Create Database
DROP DATABASE IF EXISTS HospitalDB;
CREATE DATABASE HospitalDB;
USE HospitalDB;
-- OUTPUT
-- 16:27:50	CREATE DATABASE HospitalDB	1 row(s) affected	0.031 sec
-- 16:27:50	USE HospitalDB	0 row(s) affected	0.000 sec

-- ======================================================================
-- Step 2: Create Tables
-- Create the relational schema for Patients and Visits.

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(50),
    age INT,
    gender VARCHAR(10)
);
-- output
-- 16:27:50	CREATE TABLE Patients (     patient_id INT PRIMARY KEY AUTO_INCREMENT,     patient_name VARCHAR(50),     age INT,     gender VARCHAR(10) )	0 row(s) affected	0.125 sec

CREATE TABLE Visits (
    visit_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    visit_date DATE,
    doctor_id INT,
    diagnosis VARCHAR(100),
    treatment_cost DECIMAL(10,2),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- OUTPUT:
-- 16:27:50	CREATE TABLE Visits (     visit_id INT PRIMARY KEY AUTO_INCREMENT,     patient_id INT,     visit_date DATE,     doctor_id INT,     diagnosis VARCHAR(100),     treatment_cost DECIMAL(10,2),     FOREIGN KEY (patient_id) REFERENCES Patients(patient_id) )	0 row(s) affected	0.078 sec

DESC Patients;
DESC Visits;
-- (After creating tables, run DESC Patients; and DESC Visits; to verify structure.)
-- WRITE YOUR OUTPUT BELOW
-- 16:27:50	DESC Patients	4 row(s) returned	0.016 sec / 0.000 sec
-- 16:27:50	DESC Visits	6 row(s) returned	0.000 sec / 0.000 sec
-- OUTPUT
/* patient_id	int	NO	PRI		auto_increment
patient_name	varchar(50)	YES			
age	int	YES			
gender	varchar(10)	YES */			

-- 16:27:50	DESC Visits	6 row(s) returned	0.000 sec / 0.000 sec
-- OUTPUT
/*
visit_id	int	NO	PRI		auto_increment
patient_id	int	YES	MUL		
visit_date	date	YES			
doctor_id	int	YES			
diagnosis	varchar(100)	YES			
treatment_cost	decimal(10,2)	YES			*/

-- ======================================================================
-- Step 3: Insert Sample Data
-- Insert sample records into both tables.
-- Add at least 5 patients and 8–10 visit records with varying diagnoses and treatment costs.
-- WRITE YOUR QUERIES BELOW
INSERT INTO Patients (patient_name, age, gender) VALUES
('Arun Kumar', 35, 'Male'),
('Sneha Rao', 29, 'Female'),
('Rahul Mehta', 42, 'Male'),
('Priya Singh', 31, 'Female'),
('Vikram Das', 55, 'Male');

INSERT INTO Visits (patient_id, visit_date, doctor_id, diagnosis, treatment_cost) VALUES
(1, '2024-01-10', 101, 'Flu', 150.00),
(2, '2024-02-14', 102, 'Diabetes', 400.00),
(3, '2024-03-05', 103, 'Flu', 200.00),
(4, '2024-04-18', 104, 'Hypertension', 500.00),
(5, '2024-05-20', 102, 'Diabetes', 350.00),
(1, '2024-06-25', 101, 'Allergy', 180.00),
(2, '2024-07-15', 103, 'Flu', 220.00),
(3, '2024-08-08', 104, 'Fracture', 800.00),
(4, '2024-09-12', 101, 'Allergy', 160.00),
(5, '2024-10-05', 103, 'Flu', 210.00);


-- OUTPUT:
-- (Run SELECT * FROM Patients; and SELECT * FROM Visits; to verify inserted data.)
SELECT * FROM Patients;
-- OUTPUT
-- 16:27:50	INSERT INTO Patients (patient_name, age, gender) VALUES ('Arun Kumar', 35, 'Male'), ('Sneha Rao', 29, 'Female'), ('Rahul Mehta', 42, 'Male'), ('Priya Singh', 31, 'Female'), ('Vikram Das', 55, 'Male')	5 row(s) affected Records: 5  Duplicates: 0  Warnings: 0	0.015 sec

SELECT * FROM Visits;
-- OUTPUT
-- 16:27:50	INSERT INTO Visits (patient_id, visit_date, doctor_id, diagnosis, treatment_cost) VALUES (1, '2024-01-10', 101, 'Flu', 150.00), (2, '2024-02-14', 102, 'Diabetes', 400.00), (3, '2024-03-05', 103, 'Flu', 200.00), (4, '2024-04-18', 104, 'Hypertension', 500.00), (5, '2024-05-20', 102, 'Diabetes', 350.00), (1, '2024-06-25', 101, 'Allergy', 180.00), (2, '2024-07-15', 103, 'Flu', 220.00), (3, '2024-08-08', 104, 'Fracture', 800.00), (4, '2024-09-12', 101, 'Allergy', 160.00), (5, '2024-10-05', 103, 'Flu', 210.00)	10 row(s) affected Records: 10  Duplicates: 0  Warnings: 0	0.016 sec

-- WRITE YOUR OUTPUT BELOW
-- OUTPUT
/* 
1	Arun Kumar	35	Male
2	Sneha Rao	29	Female
3	Rahul Mehta	42	Male
4	Priya Singh	31	Female
5	Vikram Das	55	Male
/*
-- OUTPUT
/*
1	1	2024-01-10	101	Flu	150.00
2	2	2024-02-14	102	Diabetes	400.00
3	3	2024-03-05	103	Flu	200.00
4	4	2024-04-18	104	Hypertension	500.00
5	5	2024-05-20	102	Diabetes	350.00
6	1	2024-06-25	101	Allergy	180.00
7	2	2024-07-15	103	Flu	220.00
8	3	2024-08-08	104	Fracture	800.00
9	4	2024-09-12	101	Allergy	160.00
10	5	2024-10-05	103	Flu	210.00
*/
-- ======================================================================
-- QUICK INTRODUCTION (for notes)
-- GROUP BY: Groups rows sharing a value and performs aggregate functions like SUM(), COUNT(), AVG().
-- HAVING: Filters grouped data after aggregation.
-- ORDER BY: Sorts query results (ASC by default, DESC for descending order).
-- INDEXING: Improves query performance by creating a quick lookup on key columns.

-- ======================================================================
-- STUDENT ACTIVITY TASKS
-- ======================================================================

-- Task 1: Grouping Data by Diagnosis
-- Group the data based on diagnosis and calculate the average treatment cost for each diagnosis.
-- WRITE YOUR QUERY BELOW
SELECT 
    diagnosis,
    COUNT(*) AS total_visits,
    AVG(treatment_cost) AS avg_treatment_cost
FROM Visits
GROUP BY diagnosis;

-- OUTPUT:
-- 16:27:50	SELECT      diagnosis,     COUNT(*) AS total_visits,     AVG(treatment_cost) AS avg_treatment_cost FROM Visits GROUP BY diagnosis LIMIT 0, 1000	5 row(s) returned	0.000 sec / 0.000 sec

-- WRITE YOUR OUTPUT BELOW
/*
Flu	4	195.000000
Diabetes	2	375.000000
Hypertension	1	500.000000
Allergy	2	170.000000
Fracture	1	800.000000 */



-- ======================================================================
-- Task 2: Filtering with HAVING Clause
-- Filter the grouped data to show only diagnoses where the average treatment cost is greater than 200.
-- WRITE YOUR QUERY BELOW
SELECT 
    diagnosis,
    COUNT(*) AS total_visits,
    AVG(treatment_cost) AS avg_treatment_cost
FROM Visits
GROUP BY diagnosis
HAVING AVG(treatment_cost) > 200;



-- OUTPUT:
-- 16:27:50	SELECT      diagnosis,     COUNT(*) AS total_visits,     AVG(treatment_cost) AS avg_treatment_cost FROM Visits GROUP BY diagnosis HAVING AVG(treatment_cost) > 200 LIMIT 0, 1000	3 row(s) returned	0.000 sec / 0.000 sec

-- WRITE YOUR OUTPUT BELOW
/*
Diabetes	2	375.000000
Hypertension	1	500.000000
Fracture	1	800.000000*/


-- ======================================================================
-- Task 3: Sorting the Results
-- Sort the results from Task 1 in descending order of average treatment cost.
-- WRITE YOUR QUERY BELOW
SELECT 
    diagnosis,
    COUNT(*) AS total_visits,
    AVG(treatment_cost) AS avg_treatment_cost
FROM Visits
GROUP BY diagnosis
ORDER BY avg_treatment_cost DESC;


-- OUTPUT:
-- 16:27:50	SELECT      diagnosis,     COUNT(*) AS total_visits,     AVG(treatment_cost) AS avg_treatment_cost FROM Visits GROUP BY diagnosis ORDER BY avg_treatment_cost DESC LIMIT 0, 1000	5 row(s) returned	0.000 sec / 0.000 sec

-- WRITE YOUR OUTPUT BELOW
/*
Fracture	1	800.000000
Hypertension	1	500.000000
Diabetes	2	375.000000
Flu	4	195.000000
Allergy	2	170.000000 */


-- ======================================================================
-- Task 4: Optimizing with Indexes
-- Create an index on the patient_id column in the Visits table to improve performance.
-- Then run a query that retrieves all visits for a particular patient.
-- WRITE YOUR QUERIES BELOW

CREATE INDEX idx_patient_id ON Visits(patient_id);

-- OUTPUT:
-- 16:27:50	CREATE INDEX idx_patient_id ON Visits(patient_id)	0 row(s) affected Records: 0  Duplicates: 0  Warnings: 0	0.079 sec

-- (Verify index creation using SHOW INDEX FROM Visits;)
SHOW INDEX FROM Visits;
-- OUTPUT
-- 16:27:50	SHOW INDEX FROM Visits	2 row(s) returned	0.000 sec / 0.000 sec
/*
visits	0	PRIMARY	1	visit_id	A	1				BTREE			YES	
visits	1	idx_patient_id	1	patient_id	A	5			YES	BTREE			YES	*/

SELECT 
    V.visit_id,
    P.patient_name,
    V.visit_date,
    V.diagnosis,
    V.treatment_cost
FROM Visits V
JOIN Patients P ON V.patient_id = P.patient_id
WHERE V.patient_id = 2;
-- WRITE YOUR OUTPUT BELOW

-- OUTPUT
-- 16:27:50	SELECT      V.visit_id,     P.patient_name,     V.visit_date,     V.diagnosis,     V.treatment_cost FROM Visits V JOIN Patients P ON V.patient_id = P.patient_id WHERE V.patient_id = 2 LIMIT 0, 1000	2 row(s) returned	0.000 sec / 0.000 sec

/*
2	Sneha Rao	2024-02-14	Diabetes	400.00
7	Sneha Rao	2024-07-15	Flu	220.00 */
-- ======================================================================
-- END OF EXPERIMENT
-- ======================================================================