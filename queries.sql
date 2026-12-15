-- Clinical EMR Reporting Queries
-- PostgreSQL syntax

-- 1. Display appointments with patient and provider names.

SELECT
    a.AppointmentID,
    p.FirstName AS PatientFirstName,
    p.LastName AS PatientLastName,
    pr.FirstName AS ProviderFirstName,
    pr.LastName AS ProviderLastName,
    pr.Department,
    a.AppointmentDate,
    a.Status
FROM Appointments a
INNER JOIN Patients p
    ON a.PatientID = p.PatientID
INNER JOIN Providers pr
    ON a.ProviderID = pr.ProviderID
ORDER BY a.AppointmentDate;


-- 2. Count appointments by status.

SELECT
    Status,
    COUNT(*) AS AppointmentCount
FROM Appointments
GROUP BY Status
ORDER BY AppointmentCount DESC;


-- 3. Count appointments by department.

SELECT
    pr.Department,
    COUNT(a.AppointmentID) AS TotalAppointments
FROM Providers pr
LEFT JOIN Appointments a
    ON pr.ProviderID = a.ProviderID
GROUP BY pr.Department
ORDER BY TotalAppointments DESC;


-- 4. Identify unsigned clinical documentation.

SELECT
    e.EncounterID,
    p.FirstName,
    p.LastName,
    e.EncounterDate,
    e.VisitType,
    e.DocumentationStatus
FROM Encounters e
INNER JOIN Appointments a
    ON e.AppointmentID = a.AppointmentID
INNER JOIN Patients p
    ON a.PatientID = p.PatientID
WHERE e.DocumentationStatus = 'Unsigned';


-- 5. Display diagnoses associated with patient encounters.

SELECT
    p.PatientID,
    p.FirstName,
    p.LastName,
    d.DiagnosisCode,
    d.Description,
    e.EncounterDate
FROM Diagnoses d
INNER JOIN Encounters e
    ON d.EncounterID = e.EncounterID
INNER JOIN Appointments a
    ON e.AppointmentID = a.AppointmentID
INNER JOIN Patients p
    ON a.PatientID = p.PatientID
ORDER BY e.EncounterDate;


-- 6. Count encounters by documentation status.

SELECT
    DocumentationStatus,
    COUNT(*) AS TotalEncounters
FROM Encounters
GROUP BY DocumentationStatus;
