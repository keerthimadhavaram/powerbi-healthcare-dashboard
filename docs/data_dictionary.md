# Data Dictionary

## patients.csv
patient_id, first_name, last_name, age, gender, city, state,
insurance_type, registration_date

## visits.csv
visit_id, patient_id, visit_date, department, doctor,
appointment_status, wait_time_minutes, diagnosis, charges,
readmission_flag

## date_table.csv
date, date_key, year, month, month_name, month_year, quarter,
day_of_week — a standalone date dimension covering the full visit
date range, used for time intelligence (marked as Power BI's official
Date Table).

## healthcare_dashboard_dataset.csv
Pre-joined, flat version of visits + patients (for quick load / Power
Query practice). The recommended production model still uses the
star schema below rather than this flat table directly in visuals.
