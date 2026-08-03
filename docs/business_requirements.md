# Business Requirements

## Stakeholders
Hospital executives, department managers, patient access / scheduling
teams, revenue cycle / finance.

## Reporting Needs
1. One-page executive overview of total patients, visits, revenue,
   wait time, no-show rate, and readmission rate.
2. Department-level comparison of visit volume, revenue, wait time,
   and readmission rate.
3. Patient access analysis: appointment status mix, no-show trend
   over time, insurance distribution, age group breakdown.
4. Revenue and operations view: monthly revenue trend, department
   revenue, doctor-level performance, top diagnoses.
5. All visuals must be filterable by date range, department, and
   insurance type via slicers.

## Data Sources
- `data/patients.csv`, `data/visits.csv` — same source data as the
  `sql-healthcare-analytics` and `python-healthcare-data-analysis`
  projects in this profile, so the KPIs match across all three.
- `data/date_table.csv` — dedicated date dimension for correct
  time-intelligence behavior in Power BI (marked as a Date Table).
