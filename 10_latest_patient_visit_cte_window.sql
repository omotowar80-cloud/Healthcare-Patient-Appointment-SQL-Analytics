/* ============================================================================
QUERY 10: Most Recent Completed Visit Per Patient (CTE & ROW_NUMBER)
Clinical / Operational Goal:
Deduplicate patient encounter history to pull each patient's single most
recent completed appointment and last treating provider.
Explanation:
Used a CTE with ROW_NUMBER() partitioned by patient_id and ordered by
appointment_date descending to rank each patient's completed visits,
then filtered WHERE rn = 1 to keep only their latest appointment.
============================================================================ */
WITH ranked_appts AS (
SELECT
a.patient_id,
a.provider_id,
a.appointment_date,
ROW_NUMBER() OVER (
PARTITION BY a.patient_id
ORDER BY a.appointment_date DESC
) AS rn
FROM health-project-26.health_readmission.patient_appointment AS a
WHERE a.appointment_status = 'Completed'
)
SELECT
patient_id,
provider_id,
appointment_date
FROM ranked_appts
WHERE rn = 1
ORDER BY appointment_date DESC;
