-- Clinical EMR Database
-- Educational project using fictional data
-- SQL syntax: PostgreSQL

CREATE TABLE Patients (
    PatientID INTEGER PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    DateOfBirth DATE,
    Gender VARCHAR(20)
);

CREATE TABLE Providers (
    ProviderID INTEGER PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Department VARCHAR(100)
);

CREATE TABLE Appointments (
    AppointmentID INTEGER PRIMARY KEY,
    PatientID INTEGER NOT NULL,
    ProviderID INTEGER NOT NULL,
    AppointmentDate TIMESTAMP NOT NULL,
    Status VARCHAR(30) NOT NULL,
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (ProviderID) REFERENCES Providers(ProviderID)
);

CREATE TABLE Encounters (
    EncounterID INTEGER PRIMARY KEY,
    AppointmentID INTEGER NOT NULL,
    EncounterDate TIMESTAMP NOT NULL,
    VisitType VARCHAR(100),
    DocumentationStatus VARCHAR(30),
    FOREIGN KEY (AppointmentID) REFERENCES Appointments(AppointmentID)
);

CREATE TABLE Diagnoses (
    DiagnosisID INTEGER PRIMARY KEY,
    EncounterID INTEGER NOT NULL,
    DiagnosisCode VARCHAR(20),
    Description VARCHAR(255),
    FOREIGN KEY (EncounterID) REFERENCES Encounters(EncounterID)
);
