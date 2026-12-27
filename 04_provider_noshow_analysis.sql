/* ============================================================================
QUERY 4: Provider No-Show Volume & Impacted Patients
Clinical / Operational Goal:
Identify providers experiencing the highest volume of missed appointments
and distinct no-show patients to guide scheduling outreach.
Explanation:
From patient_appointment, filtered for 'No-Show' visits, grouped by
provider_id, counted total missed visits and unique patients, and sorted
from highest to lowest.
============================================================================ */
SELECT
provider_id,
COUNT(*) AS missed_visits,
COUNT(DISTINCT patient_id) AS unique_patients
FROM health-project-26.health_readmission.patient_appointment
WHERE appointment_status = 'No-Show'
GROUP BY provider_id
ORDER BY missed_visits DESC;
