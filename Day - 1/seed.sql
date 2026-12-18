USE HospitalDB;


INSERT INTO Department (DepartmentName)
VALUES ('Cardiology'), ('Neurology'), ('Orthopedics');


INSERT INTO Patient (PatientName, Address, Phone)
VALUES
('Arun',  'Chennai',     '9876500001'),
('Priya', 'Coimbatore',  '9876500002'),
('Kavin', 'Thiruvarur',  '9876500003');


INSERT INTO Doctor (DoctorName, DepartmentID, Phone)
SELECT v.DoctorName, d.DepartmentID, v.Phone
FROM (VALUES
    ('Dr. Ravi',  'Cardiology',  '9000000001'),
    ('Dr. Kumar', 'Neurology',   '9000000002'),
    ('Dr. Meena', 'Orthopedics', '9000000003')
) AS v(DoctorName, DepartmentName, Phone)
JOIN Department AS d
  ON d.DepartmentName = v.DepartmentName;


INSERT INTO Visit
    (PatientID, DoctorID, VisitDate, Diagnosis, Prescription, Status)
SELECT p.PatientID, doc.DoctorID, v.VisitDate, v.Diagnosis,
       v.Prescription, v.Status
FROM (VALUES
    ('Arun',  'Dr. Ravi',  CONVERT(date,'20261101',112), 'Heart checkup', 'Medicine A', 'CLOSED' ),
    ('Arun',  'Dr. Ravi',  CONVERT(date,'20261105',112), 'ECG',           'Medicine B', 'OPEN'  ),
    ('Priya', 'Dr. Kumar', CONVERT(date,'20261102',112), 'Migraine',      'Medicine C', 'CLOSED' ),
    ('Kavin', 'Dr. Meena', CONVERT(date,'20261106',112), 'Knee pain',     'Physiotherapy', 'OPEN')
) AS v(PatientName, DoctorName, VisitDate, Diagnosis, Prescription, Status)
JOIN Patient AS p ON p.PatientName = v.PatientName
JOIN Doctor AS doc ON doc.DoctorName = v.DoctorName;





SELECT p.PatientName, p.Address, doc.DoctorName, dep.DepartmentName,
       v.VisitDate, v.Diagnosis, v.Prescription, v.Status,
       b.BillAmount, b.PaymentStatus
FROM Visit AS v
JOIN Patient AS p ON p.PatientID = v.PatientID
JOIN Doctor AS doc ON doc.DoctorID = v.DoctorID
JOIN Department AS dep ON dep.DepartmentID = doc.DepartmentID
LEFT JOIN Billing AS b ON b.VisitID = v.VisitID
ORDER BY v.VisitDate, v.VisitID;