/* ============================================================================
QUERY 5: High-Volume Providers (>10 Completed Visits)
Clinical / Operational Goal:
Isolate active providers who have completed more than 10 appointments using
post-aggregation filtering.
Explanation:
From patient_appointment, filtered for 'Completed' visits, grouped by
provider_id, counted completed visits using COUNT(*), and used HAVING to
filter for providers with more than 10 appointments.
============================================================================ */
SELECT
a.provider_id,
COUNT(*) AS total_appointments
FROM health-project-26.health_readmission.patient_appointment AS a
WHERE a.appointment_status = 'Completed'
GROUP BY a.provider_id
HAVING total_appointments > 10
ORDER BY total_appointments DESC;
