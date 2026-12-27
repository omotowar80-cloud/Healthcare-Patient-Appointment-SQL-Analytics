/* ============================================================================
QUERY 6: Provider Conditional Visit & Patient Counts
Clinical / Operational Goal:
Calculate total completed encounters alongside unique patient reach per
provider using conditional CASE WHEN aggregation.
Explanation:
From the appointments table, filtered for completed visits, grouped by
provider_id, and calculated total appointments, conditional completed
counts, and unique patients using COUNT(DISTINCT patient_id).
============================================================================ */
SELECT
a.provider_id,
COUNT(*) AS total_appointments,
COUNT(CASE WHEN a.appointment_status = 'Completed' THEN 1 END) AS completed_appointments,
COUNT(DISTINCT a.patient_id) AS unique_patients
FROM health-project-26.health_readmission.patient_appointment AS a
WHERE a.appointment_status = 'Completed'
GROUP BY a.provider_id
ORDER BY total_appointments DESC;
