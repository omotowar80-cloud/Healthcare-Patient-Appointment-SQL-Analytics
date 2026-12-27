/* ============================================================================
QUERY 7: Provider Appointment Completion Rate Percentage
Clinical / Operational Goal:
Benchmark each provider's visit completion efficiency across all scheduled
encounters using safe division (NULLIF) to prevent divide-by-zero errors.
Explanation:
Grouped the appointments table by provider_id, used COUNT(*) for total
scheduled visits, used a conditional CASE WHEN inside COUNT to isolate
completed visits, and divided the two using NULLIF to safely calculate
each provider's completion percentage.
============================================================================ */
SELECT
a.provider_id,
COUNT() AS total_appointments,
COUNT(CASE WHEN a.appointment_status = 'Completed' THEN 1 END) AS completed_appointments,
ROUND(
100.0 * COUNT(CASE WHEN a.appointment_status = 'Completed' THEN 1 END) /
NULLIF(COUNT(), 0),
2
) AS completion_rate_pct
FROM health-project-26.health_readmission.patient_appointment AS a
GROUP BY a.provider_id
ORDER BY completion_rate_pct DESC;
