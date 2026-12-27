## Repository Contents
* `01_filter_completed_appointments.sql` — Basic filtering for completed clinical encounters.
* `02_provider_completed_visit_volume.sql` — Completed encounter volume grouped by provider.
* `03_provider_unique_patient_reach.sql` — Total completed visits vs. distinct patient panel size (`COUNT(DISTINCT)`).
* `04_provider_noshow_analysis.sql` — Provider no-show volume and impacted unique patients.
* `05_high_volume_providers_having.sql` — Post-aggregation threshold filtering (`HAVING > 10`).
* `06_provider_conditional_counts.sql` — Conditional aggregation using `COUNT(CASE WHEN ...)`.
* `07_provider_completion_rate_pct.sql` — Safe completion rate percentage calculation using `NULLIF`.
* `08_patient_encounter_inner_join.sql` — Multi-table `INNER JOIN` combining patient demographics and encounters.
* `09_unengaged_patients_left_join.sql` — `LEFT JOIN ... IS NULL` anti-join isolating patients with zero completed visits.
* `10_latest_patient_visit_cte_window.sql` — CTE and `ROW_NUMBER()` window function retrieving each patient's most recent visit.
