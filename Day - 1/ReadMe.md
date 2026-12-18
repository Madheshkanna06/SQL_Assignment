# Hospital Management Database – 3NF Normalization 

## 1. Objective

The hospital initially stores patient, doctor, department, visit, and billing details in one wide table. This design repeats information and can cause insertion, update, and deletion anomalies.

The objective is to normalize the data up to Third Normal Form (3NF) by separating it into five related tables:

1. `Patient`
2. `Doctor`
3. `Department`
4. `Visit`
5. `Billing`

The database is designed for Microsoft SQL Server.

---

## 2. Original wide table

Assume the original table is:

`HospitalRecord(PatientName, Address, DoctorName, DepartmentName, VisitDate, Diagnosis, Prescription, BillAmount)`

Example data:

| PatientName | Address | DoctorName | DepartmentName | VisitDate | Diagnosis | Prescription | BillAmount |
|---|---|---|---|---|---|---|---:|
| Arun | Chennai | Dr. Ravi | Cardiology | 2026-11-01 | Heart checkup | Medicine A | 2500 |
| Arun | Chennai | Dr. Ravi | Cardiology | 2026-11-05 | ECG | Medicine B | 1500 |
| Priya | Coimbatore | Dr. Kumar | Neurology | 2026-11-02 | Migraine | Medicine C | 1000 |

The same patient, doctor, and department information is repeated when a patient has multiple visits.


---

## 3. First Normal Form (1NF)

### Rules

A table is in 1NF when:

- Each column contains one atomic value.
- There are no repeating groups or arrays in a cell.
- Each row can be uniquely identified.

### Decomposition / changes

Ensure that every field contains a single value. For example, store one phone number in a phone field rather than storing several phone numbers as a comma-separated list.

Introduce a unique `VisitID` to identify each visit.

A 1NF representation is:

`HospitalRecord(VisitID, PatientName, Address, DoctorName, DepartmentName, VisitDate, Diagnosis, Prescription, BillAmount)`

`VisitID` is the primary key.

**Result:** The rows are uniquely identifiable and the fields are atomic. However, patient, doctor, and department details are still repeated.

---

## 4. Second Normal Form (2NF)

### Rules

A table is in 2NF when:

- It is already in 1NF.
- Every non-key attribute depends on the whole candidate key, not just part of a composite key.

In a visit-based design, `VisitID` is a single-column primary key, so there cannot be a partial dependency on part of that key. Nevertheless, we separate facts according to the entity they describe so that patient and doctor details are stored once rather than repeated for every visit.

### Functional dependencies

- `PatientID → PatientName, Address, Phone`
- `DoctorID → DoctorName, DepartmentID`
- `VisitID → PatientID, DoctorID, VisitDate, Diagnosis, Prescription, Status`

### Decomposition

Create separate Patient, Doctor, and Visit tables:

- `Patient(PatientID, PatientName, Address, Phone)`
- `Doctor(DoctorID, DoctorName, DepartmentID)`
- `Visit(VisitID, PatientID, DoctorID, VisitDate, Diagnosis, Prescription, Status)`

The `PatientID` and `DoctorID` columns in Visit are foreign keys.

**Result:** Patient and doctor details are stored separately from visit-specific details. The design avoids repeating those details in every visit row.

---

## 5. Third Normal Form (3NF)

### Rules

A table is in 3NF when:

- It is already in 2NF.
- Non-key attributes do not depend transitively on a candidate key.


### Transitive dependency

Suppose the Doctor table stores:

`DoctorID, DoctorName, DepartmentID, DepartmentName`

The dependencies are:

- `DoctorID → DepartmentID`
- `DepartmentID → DepartmentName`

Therefore, `DepartmentName` depends on `DoctorID` through `DepartmentID`. This is a transitive dependency.

### Decomposition

Move department details into a separate Department table:

- `Department(DepartmentID, DepartmentName)`
- `Doctor(DoctorID, DoctorName, DepartmentID)`

Now the Doctor table stores only the department identifier as a foreign key. The department name is stored once in Department.

Billing is also separated because bill amount and payment status are billing facts associated with a visit:

- `Billing(BillID, VisitID, BillAmount, PaymentStatus, BilledAt)`

The design below assumes one bill per visit. A unique constraint on `Billing.VisitID` enforces this assumption.


---

## 6. Final 3NF schema

### Patient

| Column | Description |
|---|---|
| `PatientID` | Primary key; unique patient identifier |
| `PatientName` | Patient's name |
| `Address` | Patient's address |
| `Phone` | Contact number |

### Department

| Column | Description |
|---|---|
| `DepartmentID` | Primary key |
| `DepartmentName` | Department name; unique |

### Doctor

| Column | Description |
|---|---|
| `DoctorID` | Primary key |
| `DoctorName` | Doctor's name |
| `DepartmentID` | Foreign key referencing Department |

### Visit

| Column | Description |
|---|---|
| `VisitID` | Primary key |
| `PatientID` | Foreign key referencing Patient |
| `DoctorID` | Foreign key referencing Doctor |
| `VisitDate` | Date of visit |
| `Diagnosis` | Diagnosis for the visit |
| `Prescription` | Prescription details |
| `Status` | Visit status; defaults to `OPEN` |
| `SourceVisitKey` | Optional unique key from an imported visit feed |

### Billing

| Column | Description |
|---|---|
| `BillID` | Primary key |
| `VisitID` | Foreign key referencing Visit; unique for one bill per visit |
| `BillAmount` | Amount billed |
| `PaymentStatus` | Payment status |
| `BilledAt` | Billing timestamp |

---

## 7. Relationships

- One Patient can have many Visits: `Patient 1 → many Visit`.
- One Doctor can handle many Visits: `Doctor 1 → many Visit`.
- One Department can have many Doctors: `Department 1 → many Doctor`.
- One Visit has zero or one Billing record in this design: `Visit 1 → 0..1 Billing`.



## 8. Why the final design is in 3NF

| Table | Primary key | Non-key attributes depend on |
|---|---|---|
| Patient | PatientID | PatientID |
| Department | DepartmentID | DepartmentID |
| Doctor | DoctorID | DoctorID |
| Visit | VisitID | VisitID |
| Billing | BillID | BillID |



