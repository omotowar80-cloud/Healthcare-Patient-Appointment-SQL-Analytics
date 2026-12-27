/* ============================================================================
QUERY 3: Provider Completed Visits & Unique Patient Panel Size
Clinical / Operational Goal:
Compare total completed encounters against distinct patients served per
provider to understand repeat visit volume vs. panel breadth.
Explanation:
From patient_appointment, filtered for 'Completed' visits, grouped by
provider_id, calculated both total visits and unique patients using
COUNT(DISTINCT), and sorted from highest to lowest.
============================================================================ */
SELECT
provider_id,
COUNT(*) AS total_visits,
COUNT(DISTINCT patient_id) AS unique_patients
FROM health-project-26.health_readmission.patient_appointment
WHERE appointment_status = 'Completed'
GROUP BY provider_id
ORDER BY total_visits DESC;
