
-- Find the system database files system
SELECT name
FROM sys.databases
WHERE database_id <= 4;

-- Identify database files using SQL
SELECT
    database_id AS DatabaseName,
    name AS LogicalFileName,
    physical_name AS PhysicalFileName,
    type_desc
FROM sys.master_files;

-- Creating Database
CREATE DATABASE CollegeDB;

USE CollegeDB;

-- create table
CREATE TABLE Students
(
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50),
    Department VARCHAR(30)
);

INSERT INTO Students
VALUES
(1, 'Arun', 'CSE'),
(2, 'Priya', 'IT'),
(3, 'Kumar', 'ECE');

SELECT * FROM Students;

-- Rename database
ALTER DATABASE CollegeDB
MODIFY NAME = CollegeManagementDB;

-- to check
SELECT name
FROM sys.databases;

-- drop database
USE master;
drop database CollegeManagementDB;

-- to check the database is deleted
SELECT name
FROM sys.databases;

--create the database to take backup
CREATE DATABASE CollegeDB;
USE CollegeDB;

CREATE TABLE Students
(
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50),
    Department VARCHAR(30)
);

INSERT INTO Students
VALUES
(1, 'Arun', 'CSE'),
(2, 'Priya', 'IT'),
(3, 'Kumar', 'ECE');


-- Take a backup of a database
BACKUP DATABASE CollegeDB
TO DISK = 'C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\Backup\CollegeDB.bak'
WITH
    FORMAT,
    INIT,
    NAME = 'CollegeDB Full Backup',
    DESCRIPTION = 'Full backup of CollegeDB';

-- backup location -> C:\Program Files\Microsoft SQL Server\MSSQL16.MSSQLSERVER\MSSQL\Backup

BACKUP DATABASE CollegeDB
TO DISK = 'C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\Backup\CollegeDB.bak'
WITH INIT, STATS = 10;

-- check on database
SELECT
    name,
    state_desc
FROM sys.databases
WHERE name = 'CollegeDB';
