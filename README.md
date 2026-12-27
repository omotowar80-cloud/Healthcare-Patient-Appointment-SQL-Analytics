Healthcare Patient Appointment & Retention SQL Analytics


Project Overview

This project analyzes ambulatory patient encounter and scheduling data in Google BigQuery to evaluate appointment adherence, provider utilization, and care-continuity gaps. Designed around clinical informatics and healthcare operations workflows, the SQL queries identify high-risk no-show patterns, benchmark provider completion rates, and isolate patients lost to follow-up after an initial visit.

Dataset & Schema Structure

The analysis uses a relational healthcare dataset modeled in BigQuery (health_readmission), consisting of two core tables:
• patient_appointment (Fact Table): Encounter-level scheduling records including appointment_id, patient_id, provider_id, appointment_date, and appointment_status (Completed, No-Show, Cancelled).
• person_dim (Dimension Table): Patient demographic and enrollment records linked via patient_id.

Key Clinical & Operational Questions Answered

1. Provider Utilization & Completion Benchmarks: Which high-volume providers (15+ scheduled visits) maintain the highest appointment completion rates, and where are cancellation bottlenecks occurring?
2. Patient No-Show Risk Stratification: Which patients have accumulated 3 or more missed appointments (No-Show) and require targeted outreach or scheduling intervention?
3. Care-Continuity & Follow-Up Gaps: Which patients completed an initial appointment or missed a visit without scheduling a subsequent follow-up encounter?
4. Encounter Cadence & Turnaround Time: How many days elapse between consecutive completed visits for returning patients?
5. Unengaged Patient Identification: Which enrolled patients in person_dim have zero recorded appointments in patient_appointment?

SQL Techniques Demonstrated

• Conditional Aggregation: COUNT(CASE WHEN ... THEN 1 END) to calculate status-specific metrics (completed, cancelled, no-show) alongside overall visit volumes in a single pass.
• Filtering & Grouping Logic: Strategic use of WHERE for row-level pre-filtering versus HAVING for aggregate threshold filtering.
• Multi-Table & Self-Joins: LEFT JOIN ... WHERE IS NULL anti-joins across person_dim and self-joins (a1 vs. a2) to detect missing follow-up visits.
• Window Functions & CTEs: ROW_NUMBER() and LAG() partitioned by patient_id alongside DATE_DIFF() to track first-time visits and days between encounters.

Repository Contents

• 01_appointment_kpi_analysis.sql — Single-table aggregations, provider completion rate calculations, and no-show thresholds.
• 02_patient_retention_and_readmission.sql — Multi-table joins, self-joins for follow-up tracking, and window function queries.

Tools Used

• Database & Query Engine: Google BigQuery (Standard SQL)
• Domain Focus: Ambulatory Operations, Patient Retention, Clinical Informatics
