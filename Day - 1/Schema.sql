CREATE DATABASE HospitalDB;
USE HospitalDB;
CREATE TABLE Patient
(
    PatientID       INT IDENTITY(1,1)  PRIMARY KEY,
    PatientName     NVARCHAR(100) NOT NULL,
    Address         NVARCHAR(250) NOT NULL,
    Phone           VARCHAR(20) NULL,
    CreatedAt       DATETIME2(0) NOT NULL DEFAULT SYSDATETIME()
);


CREATE TABLE Department
(
    DepartmentID    INT IDENTITY(1,1)  PRIMARY KEY,
    DepartmentName  NVARCHAR(100) NOT NULL,
    UNIQUE (DepartmentName)
);


CREATE TABLE Doctor
(
    DoctorID        INT IDENTITY(1,1)  PRIMARY KEY,
    DoctorName      NVARCHAR(100) NOT NULL,
    DepartmentID    INT NOT NULL,
    Phone           VARCHAR(20) NULL,
        FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);


CREATE TABLE Visit
(
    VisitID         INT IDENTITY(1,1)  PRIMARY KEY,
    PatientID       INT NOT NULL,
    DoctorID        INT NOT NULL,
    VisitDate       DATE NOT NULL,
    Diagnosis       NVARCHAR(500) NOT NULL,
    Prescription    NVARCHAR(500) NULL,
    Status          VARCHAR(20) NOT NULL DEFAULT ('OPEN'),
  
        FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
   
        FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID),
    
        CHECK (VisitDate >= '20000101' AND VisitDate < '21000101'),
    
        CHECK (Status IN ('OPEN', 'IN_PROGRESS', 'CLOSED', 'CANCELLED'))
);

CREATE TABLE Billing
(
    BillID          INT IDENTITY(1,1) CONSTRAINT PK_Billing PRIMARY KEY,
    VisitID         INT NOT NULL,
    BillAmount      DECIMAL(10,2) NOT NULL,
    PaymentStatus   VARCHAR(20) NOT NULL DEFAULT ('UNPAID'),
    BilledAt        DATETIME2(0) NOT NULL DEFAULT SYSDATETIME(),

    
    FOREIGN KEY (VisitID) REFERENCES dbo.Visit(VisitID),
    UNIQUE (VisitID),
    CHECK (BillAmount >= 0),
    CHECK (PaymentStatus IN ('UNPAID', 'PAID', 'PARTIAL', 'WAIVED'))
);

