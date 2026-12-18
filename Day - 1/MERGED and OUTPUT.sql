create database DEMO;
use DEMO;
CREATE TABLE Visits
(
    VisitID INT PRIMARY KEY,
    PatientName VARCHAR(50),
    DoctorName VARCHAR(50),
    VisitAmount DECIMAL(10,2)
);
INSERT INTO Visits
VALUES
(1, 'Arun', 'Dr. Ravi', 500),
(2, 'Priya', 'Dr. Kumar', 700),
(3, 'Kumar', 'Dr. Ravi', 600);
SELECT * FROM Visits;

-- Ouput Inserted
INSERT INTO Visits
output inserted.*
VALUES (4,'Madhesh','Dr. Guru',1000)

-- UPDATE with OUTPUT
UPDATE Visits
SET VisitAmount = 1000
OUTPUT
    deleted.VisitAmount AS OldAmount,
    inserted.VisitAmount AS NewAmount
WHERE VisitID = 1;

-- DELETE with OUTPUT
DELETE FROM Visits
OUTPUT deleted.*
WHERE VisitID = 3;

-- Merge 

-- create target table
CREATE TABLE TargetVisits
(
    VisitID INT PRIMARY KEY,
    PatientName VARCHAR(50),
    DoctorName VARCHAR(50),
    VisitAmount DECIMAL(10,2)
);
-- Insert the values
INSERT INTO TargetVisits
VALUES
(1, 'Arun', 'Dr. Ravi', 500),
(2, 'Priya', 'Dr. Kumar', 700),
(3, 'Kumar', 'Dr. Ravi', 600);

-- create source table
CREATE TABLE SourceVisits
(
    VisitID INT PRIMARY KEY,
    PatientName VARCHAR(50),
    DoctorName VARCHAR(50),
    VisitAmount DECIMAL(10,2)
);
INSERT INTO SourceVisits
VALUES
(1, 'Arun', 'Dr. Ravi', 1500),
(5, 'Madhesh', 'Dr. Guru', 1000),
(6, 'Lavanya', 'Dr. Priya', 850),
(7, 'Sanjay', 'Dr. Kumar',  1200),
(8, 'Divya', 'Dr. Meena',  650),
(9, 'Karthik', 'Dr. Ravi',  950),
(10, 'Nithya', 'Dr. Guru', 1500);

MERGE INTO TargetVisits AS T
USING SourceVisits AS S
ON T.VisitID = S.VisitID

WHEN MATCHED AND
(
    ISNULL(T.PatientName, '') <> ISNULL(S.PatientName, '')
    OR ISNULL(T.DoctorName, '') <> ISNULL(S.DoctorName, '')
    OR ISNULL(T.VisitAmount, 0) <> ISNULL(S.VisitAmount, 0)
)
THEN
    UPDATE SET
        T.PatientName = S.PatientName,
        T.DoctorName = S.DoctorName,
        T.VisitAmount = S.VisitAmount

WHEN NOT MATCHED BY TARGET
THEN
    INSERT
    (
        VisitID,
        PatientName,
        DoctorName,
        VisitAmount
    )
    VALUES
    (
        S.VisitID,
        S.PatientName,
        S.DoctorName,
        S.VisitAmount
    )

OUTPUT
    $action AS ActionPerformed,
    inserted.VisitID,
    inserted.PatientName,
    deleted.VisitAmount AS OldAmount,
    inserted.VisitAmount AS NewAmount;