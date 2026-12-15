-- Fictional sample data for the Clinical EMR project
-- All names and records are invented.

INSERT INTO Patients
(PatientID, FirstName, LastName, DateOfBirth, Gender)
VALUES
(1, 'Jordan', 'Miller', '1985-04-12', 'Female'),
(2, 'Taylor', 'Brooks', '1992-08-21', 'Male'),
(3, 'Morgan', 'Reed', '1978-11-03', 'Female'),
(4, 'Casey', 'Parker', '2001-02-17', 'Male');

INSERT INTO Providers
(ProviderID, FirstName, LastName, Department)
VALUES
(101, 'Avery', 'Johnson', 'Family Medicine'),
(102, 'Riley', 'Davis', 'Cardiology'),
(103, 'Cameron', 'Wilson', 'Internal Medicine');

INSERT INTO Appointments
(AppointmentID, PatientID, ProviderID, AppointmentDate, Status)
VALUES
(1001, 1, 101, '2026-12-01 09:00:00', 'Completed'),
(1002, 2, 102, '2026-12-02 10:30:00', 'Completed'),
(1003, 3, 103, '2026-12-03 13:00:00', 'Canceled'),
(1004, 4, 101, '2026-12-04 14:00:00', 'Scheduled');

INSERT INTO Encounters
(EncounterID, AppointmentID, EncounterDate, VisitType, DocumentationStatus)
VALUES
(2001, 1001, '2026-12-01 09:15:00', 'Routine Visit', 'Signed'),
(2002, 1002, '2026-12-02 10:45:00', 'Follow-up', 'Unsigned');

INSERT INTO Diagnoses
(DiagnosisID, EncounterID, DiagnosisCode, Description)
VALUES
(3001, 2001, 'Z00.00', 'General adult medical examination'),
(3002, 2002, 'I10', 'Essential hypertension');
