# table for patient
CREATE TABLE IF NOT EXISTS Patient (
    PatientID INT AUTO_INCREMENT NOT NULL,
    PatientName VARCHAR(50) NOT NULL,
    PatientSurname VARCHAR(50) NOT NULL,
    PatientDOB Date NOT NULL,
    PRIMARY KEY (PatientID)
);
#Table for Doctoer
CREATE TABLE IF NOT EXISTS Doctor (
    DoctorID INT AUTO_INCREMENT NOT NULL,
    DoctorName VARCHAR(50) NOT NULL,
    Doctorsurname VARCHAR(50) NOT NULL,
    PRIMARY KEY (DoctorID)
);
#Table for Appointment
CREATE TABLE IF NOT EXISTS Appointment (
    AppointmentID INT AUTO_INCREMENT NOT NULL,
    AppointmentDate date NOT NULL,
    AppointmentTime time NOT NULL,
    AppointmentDuration INT NOT NULL,
    patientID INT not null,
    doctorID INT not null,
    PRIMARY KEY (AppointmentID),
   constraint patientID 
    FOREIGN KEY (patientID)
        REFERENCES Patient (PatientID),
	constraint  doctorID
    FOREIGN KEY (doctorID)
        REFERENCES Doctor (DoctorID)
);
  # inserting into the tables
  INSERT INTO Patient
 VALUES (1,"Debbie","Theart",'1980-03-17'),
 (2,"Thomas","Duncan",'1976-08-12');
INSERT INTO Doctor
VALUES (1,"Zintle","Nukani"),
(2,"Ravi","Marharaj");
 INSERT INTO Appointment
 VALUES (1,'2025-01-15','9:00',15,2,1),
 (2,'2025-01-18','15:00',30,2,2),
 (3,'2025-01-20','10:00',15,1,1),
 (4,'2025-01-21','11:00',15,2,1);
#Question 3.5
select * from Appointment where AppointmentDate between '2025-01-16' and '2025-01-20';
# 3.6
select PatientName, PatientSurname, SUM(patientID) as TotalAppointment
from Patient, Appointment 
where Patient.PatientName = Appointment.TotalAppointment; 


