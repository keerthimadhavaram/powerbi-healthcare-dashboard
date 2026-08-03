-- Cross-check queries: run these against the same source data and
-- compare to the Power BI card values to confirm the DAX measures
-- and the SQL portfolio project agree.

SELECT COUNT(DISTINCT patient_id) AS total_patients FROM patients;
SELECT COUNT(*) AS total_visits FROM visits;
SELECT ROUND(SUM(CASE WHEN appointment_status='Completed' THEN 1 ELSE 0 END)/COUNT(*)*100,1) AS completed_rate_pct FROM visits;
SELECT ROUND(SUM(CASE WHEN appointment_status='No-Show' THEN 1 ELSE 0 END)/COUNT(*)*100,1) AS no_show_rate_pct FROM visits;
SELECT ROUND(AVG(wait_time_minutes),1) AS avg_wait_minutes FROM visits WHERE appointment_status='Completed';
SELECT ROUND(SUM(charges),2) AS total_revenue FROM visits WHERE appointment_status='Completed';
SELECT ROUND(SUM(readmission_flag)/SUM(CASE WHEN appointment_status='Completed' THEN 1 ELSE 0 END)*100,1) AS readmission_rate_pct FROM visits;
