/* ============================================================================
QUERY 2: Provider Completed Visit Volume
Clinical / Operational Goal:
Measure total completed encounter volume per provider to evaluate
clinical workload.
Explanation:
From patient_appointment, filtered for 'Completed' visits, grouped by
provider_id, and counted total visits per provider.
============================================================================ */
SELECT
provider_id,
COUNT(*) AS total_visits
FROM health-project-26.health_readmission.patient_appointment
WHERE appointment_status = 'Completed'
GROUP BY provider_id;
