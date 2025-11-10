-- ======================================================================
-- Lab Experiment – Implementation of Triggers in SQL
-- Lab Experiment 10
-- ======================================================================
-- STUDENT NAME: Niteesh Balajee
-- USN: 1RUA24SCS0066
-- SECTION: B 
-- ======================================================================

-- Objective:
-- 1. To understand and create triggers in MySQL.
-- 2. To implement BEFORE and AFTER triggers for INSERT, UPDATE, and DELETE operations.

-- ======================================================================
-- Step 1: Create Database
DROP DATABASE IF EXISTS SchoolDB;
CREATE DATABASE SchoolDB;
USE SchoolDB;
-- OUTPUT
-- 21:52:04	CREATE DATABASE SchoolDB	1 row(s) affected	0.000 sec
-- 21:52:04	USE SchoolDB	0 row(s) affected	0.000 sec

-- ======================================================================
-- Step 2: Create Tables
-- Create a Students table and a Logs table to record trigger actions.

CREATE TABLE Students (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    StudentName VARCHAR(50),
    Age INT,
    Marks DECIMAL(5,2)
);
-- OUTPUT
-- 21:52:04	CREATE TABLE Students (     StudentID INT PRIMARY KEY AUTO_INCREMENT,     StudentName VARCHAR(50),     Age INT,     Marks DECIMAL(5,2) )	0 row(s) affected	0.032 sec

CREATE TABLE StudentLogs (
    LogID INT PRIMARY KEY AUTO_INCREMENT,
    ActionType VARCHAR(50),
    ActionDate DATETIME,
    Description VARCHAR(200)
);

-- OUTPUT:
-- 21:52:04	CREATE TABLE StudentLogs (     LogID INT PRIMARY KEY AUTO_INCREMENT,     ActionType VARCHAR(50),     ActionDate DATETIME,     Description VARCHAR(200) )	0 row(s) affected	0.047 sec

-- (Run DESC Students; and DESC StudentLogs; to verify structure)
DESC Students;
DESC StudentLogs;
-- WRITE YOUR OUTPUT BELOW
-- 21:52:04	DESC Students	4 row(s) returned	0.000 sec / 0.000 sec
/* StudentID	int	NO	PRI		auto_increment
StudentName	varchar(50)	YES			
Age	int	YES			
Marks	decimal(5,2)	YES			*/
-- 21:52:04	DESC StudentLogs	4 row(s) returned	0.000 sec / 0.000 sec
/* LogID	int	NO	PRI		auto_increment
ActionType	varchar(50)	YES			
ActionDate	datetime	YES			
Description	varchar(200)	YES			*/

-- ======================================================================
-- Task 1: BEFORE INSERT Trigger
-- Create a trigger to ensure that no student can be inserted with Marks greater than 100.
-- WRITE YOUR TRIGGER CREATION QUERY BELOW

DELIMITER //
CREATE TRIGGER before_student_insert
BEFORE INSERT ON Students
FOR EACH ROW
BEGIN
    IF NEW.Marks > 100 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Marks cannot be greater than 100';
    END IF;
END //
DELIMITER ;

-- OUTPUT:
-- 21:52:04	CREATE TRIGGER before_student_insert BEFORE INSERT ON Students FOR EACH ROW BEGIN     IF NEW.Marks > 100 THEN         SIGNAL SQLSTATE '45000'         SET MESSAGE_TEXT = 'Error: Marks cannot be greater than 100';     END IF; END	0 row(s) affected	0.031 sec
-- (Try inserting a record with Marks > 100 to verify validation)
INSERT INTO Students (StudentName, Age, Marks) VALUES ('Arun', 18, 110);
-- WRITE YOUR OUTPUT BELOW
-- 21:52:04	-- OUTPUT: --  -- (Try inserting a record with Marks > 100 to verify validation) INSERT INTO Students (StudentName, Age, Marks) VALUES ('Arun', 18, 110)	Error Code: 1644. Error: Marks cannot be greater than 100	0.000 sec

-- ======================================================================
-- Task 2: AFTER INSERT Trigger
-- Create a trigger that inserts a log entry into StudentLogs whenever a new student is added.
-- WRITE YOUR TRIGGER CREATION QUERY BELOW

DELIMITER //
CREATE TRIGGER after_student_insert
AFTER INSERT ON Students
FOR EACH ROW
BEGIN
    INSERT INTO StudentLogs (ActionType, ActionDate, Description)
    VALUES ('INSERT', NOW(), CONCAT('New student added: ', NEW.StudentName, ', Marks: ', NEW.Marks));
END //
DELIMITER ;

-- OUTPUT:
-- 21:56:15	CREATE TRIGGER after_student_insert AFTER INSERT ON Students FOR EACH ROW BEGIN     INSERT INTO StudentLogs (ActionType, ActionDate, Description)     VALUES ('INSERT', NOW(), CONCAT('New student added: ', NEW.StudentName, ', Marks: ', NEW.Marks)); END	0 row(s) affected	0.015 sec

-- (Insert a valid record and check StudentLogs for entries)
INSERT INTO Students (StudentName, Age, Marks) VALUES ('Priya', 19, 85);

-- WRITE YOUR OUTPUT BELOW
-- 21:56:15	-- OUTPUT: --  -- (Insert a valid record and check StudentLogs for entries) INSERT INTO Students (StudentName, Age, Marks) VALUES ('Priya', 19, 85)	1 row(s) affected	0.016 sec
SELECT * FROM StudentLogs;
-- OUTPUT
-- 21:56:15	SELECT * FROM StudentLogs LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec
/*1	INSERT	2025-11-03 21:56:15	New student added: Priya, Marks: 85.00
			*/

-- ======================================================================
-- Task 3: AFTER UPDATE Trigger
-- Create a trigger that logs any update made to a student’s marks.
-- WRITE YOUR TRIGGER CREATION QUERY BELOW

DELIMITER //
CREATE TRIGGER after_student_update
AFTER UPDATE ON Students
FOR EACH ROW
BEGIN
    IF OLD.Marks <> NEW.Marks THEN
        INSERT INTO StudentLogs (ActionType, ActionDate, Description)
        VALUES ('UPDATE', NOW(), CONCAT('Updated marks for ', NEW.StudentName, 
        ' from ', OLD.Marks, ' to ', NEW.Marks));
    END IF;
END //
DELIMITER ;


-- OUTPUT: 21:56:15	CREATE TRIGGER after_student_update AFTER UPDATE ON Students FOR EACH ROW BEGIN     IF OLD.Marks <> NEW.Marks THEN         INSERT INTO StudentLogs (ActionType, ActionDate, Description)         VALUES ('UPDATE', NOW(), CONCAT('Updated marks for ', NEW.StudentName,          ' from ', OLD.Marks, ' to ', NEW.Marks));     END IF; END	0 row(s) affected	0.016 sec

-- (Update marks of a student and verify the StudentLogs table)
UPDATE Students SET Marks = 90 WHERE StudentID = 1;

-- WRITE YOUR OUTPUT BELOW
-- 21:56:15	-- OUTPUT:  -- (Update marks of a student and verify the StudentLogs table) UPDATE Students SET Marks = 90 WHERE StudentID = 1	1 row(s) affected Rows matched: 1  Changed: 1  Warnings: 0	0.000 sec

SELECT * FROM StudentLogs;
-- OUTPUT: 21:56:16	SELECT * FROM StudentLogs LIMIT 0, 1000	2 row(s) returned	0.000 sec / 0.000 sec

/*1	INSERT	2025-11-03 21:56:15	New student added: Priya, Marks: 85.00
2	UPDATE	2025-11-03 21:56:15	Updated marks for Priya from 85.00 to 90.00
			/*


-- ======================================================================
-- Task 4: AFTER DELETE Trigger
-- Create a trigger that logs when a student record is deleted.
-- WRITE YOUR TRIGGER CREATION QUERY BELOW
DELIMITER //
CREATE TRIGGER after_student_delete
AFTER DELETE ON Students
FOR EACH ROW
BEGIN
    INSERT INTO StudentLogs (ActionType, ActionDate, Description)
    VALUES ('DELETE', NOW(), CONCAT('Deleted student record: ', OLD.StudentName, ', Marks: ', OLD.Marks));
END //
DELIMITER ;


-- OUTPUT: 21:56:16	CREATE TRIGGER after_student_delete AFTER DELETE ON Students FOR EACH ROW BEGIN     INSERT INTO StudentLogs (ActionType, ActionDate, Description)     VALUES ('DELETE', NOW(), CONCAT('Deleted student record: ', OLD.StudentName, ', Marks: ', OLD.Marks)); END	0 row(s) affected	0.016 sec

-- (Delete a student and check StudentLogs for the corresponding entry)
DELETE FROM Students WHERE StudentID = 1;

-- WRITE YOUR OUTPUT BELOW
-- 21:56:16	-- OUTPUT:  -- (Delete a student and check StudentLogs for the corresponding entry) DELETE FROM Students WHERE StudentID = 1	1 row(s) affected	0.000 sec

SELECT * FROM StudentLogs;
-- OUTPUT: 21:56:16	SELECT * FROM StudentLogs LIMIT 0, 1000	3 row(s) returned	0.000 sec / 0.000 sec
/* 1	INSERT	2025-11-03 21:56:15	New student added: Priya, Marks: 85.00
2	UPDATE	2025-11-03 21:56:15	Updated marks for Priya from 85.00 to 90.00
3	DELETE	2025-11-03 21:56:16	Deleted student record: Priya, Marks: 90.00
	*/		
-- ======================================================================
-- END OF EXPERIMENT – Implementation of Triggers
-- ======================================================================