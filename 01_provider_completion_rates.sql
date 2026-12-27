/* ============================================================================
   QUERY 1: Provider Appointment Completion Rate & Volume Thresholds
   Clinical / Operational Goal: 
     Identify high-volume providers (15+ scheduled visits) and benchmark their
     completion rates to spot scheduling bottlenecks or high cancellation rates.
   SQL Concepts Used: 
     Conditional Aggregation (CASE WHEN), GROUP BY, HAVING, ROUND()
   ============================================================================ */

SELECT 
  provider_id,
  COUNT(*) AS total_appointments,
  COUNT(CASE WHEN appointment_status = 'Completed' THEN 1 END) AS completed_appointments,
  COUNT(CASE WHEN appointment_status = 'No-Show' THEN 1 END) AS no_show_appointments,
  ROUND(
    COUNT(CASE WHEN appointment_status = 'Completed' THEN 1 END) * 100.0 / COUNT(*), 
    1
  ) AS completion_rate_pct
FROM `health_readmission.patient_appointment`
GROUP BY provider_id
HAVING COUNT(*) >= 15
ORDER BY completion_rate_pct DESC;
