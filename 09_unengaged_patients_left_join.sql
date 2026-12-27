/* ============================================================================
QUERY 9: Patients With Zero Completed Visits (LEFT JOIN Anti-Join)
Clinical / Operational Goal:
Identify enrolled patients in the population registry who have never
completed an appointment to prioritize preventive care outreach.
Explanation:
Started with all patients in person_dim on the left, used a LEFT JOIN to
attach any 'Completed' visits from patient_appointment, and filtered
WHERE a.patient_id IS NULL to isolate patients with zero completed visits.
============================================================================ */
SELECT
p.id AS patient_id,
p.name AS patient_name
FROM health-project-26.health_readmission.person_dim AS p
LEFT JOIN health-project-26.health_readmission.patient_appointment AS a
ON p.id = a.patient_id
AND a.appointment_status = 'Completed'
WHERE a.patient_id IS NULL;
