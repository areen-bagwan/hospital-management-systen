CREATE DATABASE HospitalDB;
USE HospitalDB;
CREATE TABLE Patients (
    PatientID INT PRIMARY KEY AUTO_INCREMENT,
    PatientName VARCHAR(100) NOT NULL,
    Age INT,
    Gender VARCHAR(10),
    Phone VARCHAR(15)
);
CREATE TABLE Doctors (
    DoctorID INT PRIMARY KEY AUTO_INCREMENT,
    DoctorName VARCHAR(100),
    Specialization VARCHAR(100)
);
CREATE TABLE Appointments (
    AppointmentID INT PRIMARY KEY AUTO_INCREMENT,
    PatientID INT,
    DoctorID INT,
    AppointmentDate DATE,
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID)
);
CREATE TABLE Bills (
    BillID INT PRIMARY KEY AUTO_INCREMENT,
    PatientID INT,
    Amount DECIMAL(10,2),
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID)
);
INSERT INTO Patients(PatientName, Age, Gender, Phone)
VALUES
('Rahul Patil',22,'Male','9876543210'),
('Priya Sharma',21,'Female','9876500000');

INSERT INTO Doctors(DoctorName, Specialization)
VALUES
('Dr. Mehta','Dentist'),
('Dr. Sharma','Cardiologist');
CREATE PROCEDURE BookAppointment(
    IN p_patient INT,
    IN p_doctor INT,
    IN p_date DATE
)
BEGIN
    INSERT INTO Appointments(PatientID, DoctorID, AppointmentDate)
    VALUES(p_patient, p_doctor, p_date);
END //
CREATE FUNCTION CalculateGST(amount DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN amount * 0.18;
END //

DELIMITER ;
CREATE TABLE AuditLog (
    LogID INT PRIMARY KEY AUTO_INCREMENT,
    PatientName VARCHAR(100),
    DeletedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TRIGGER PatientDeleteTrigger
AFTER DELETE ON Patients
FOR EACH ROW
INSERT INTO AuditLog(PatientName)
VALUES(OLD.PatientName);
START TRANSACTION;

UPDATE Bills
SET Amount = Amount - 500
WHERE BillID = 1;

SAVEPOINT bill_save;

UPDATE Bills
SET Amount = Amount + 500
WHERE BillID = 2;

COMMIT;