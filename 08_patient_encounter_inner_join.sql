/* ============================================================================
QUERY 8: Patient Demographics & Encounter Details (INNER JOIN)
Clinical / Operational Goal:
Combine patient demographic records with clinical appointment logs to
create a unified reporting view of active scheduled patients.
Explanation:
Joined the patient dimension table with the appointments table on
patient_id using an INNER JOIN to display patient demographics alongside
each scheduled encounter.
============================================================================ */
SELECT
p.id AS patient_id,
p.name AS patient_name,
p.age,
a.appointment_id,
a.provider_id,
a.appointment_date,
a.appointment_status
FROM health-project-26.Patient_Data.Patients AS p
INNER JOIN health-project-26.Patient_Data.Appointments AS a
ON p.id = a.patient_id;
