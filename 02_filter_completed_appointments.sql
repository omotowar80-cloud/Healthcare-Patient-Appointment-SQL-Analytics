/* ============================================================================
QUERY 1: Filter Completed Patient Appointments
Clinical / Operational Goal:
Retrieve core encounter details (patient ID, provider ID, and visit date)
strictly for appointments that were successfully completed.
Explanation:
Pulled patient_id, provider_id, and appointment_date from the
patient_appointment table, filtering down to only 'Completed' visits.
============================================================================ */
SELECT
patient_id,
provider_id,
appointment_date
FROM health-project-26.health_readmission.patient_appointment
WHERE appointment_status = 'Completed';
