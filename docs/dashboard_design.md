# Dashboard Design

## Page 1 — Executive Overview
Card visuals: Total Patients, Total Visits, Total Revenue, Avg Wait
Time, No-Show Rate %, Readmission Rate %.
Line chart: monthly Total Visits and Total Revenue (dual axis).
Slicers: date range, department, insurance type.

## Page 2 — Department Performance
Bar chart: Total Visits by department.
Bar chart: Total Revenue by department.
Bar chart: Avg Wait Time by department.
Bar chart: Readmission Rate % by department.
Table: department-level KPI summary (matches `vw_department_kpis` in
the `sql-healthcare-analytics` project, for cross-checking).

## Page 3 — Patient Access Analysis
Donut chart: Appointment Status Distribution.
Line chart: No-Show Rate % trend by month.
Bar chart: Patient count by Insurance Type.
Histogram/bar: Patient count by age band (0-17, 18-34, 35-54, 55-64, 65+).

## Page 4 — Revenue & Operations
Line chart: Monthly Revenue Trend.
Bar chart: Revenue by Department.
Table: Doctor-level visit count and revenue.
Bar chart: Top 10 Diagnoses by frequency.

## Cross-page elements
- Sync slicers (date range, department, insurance type) across all 4 pages.
- Consistent color palette: primary blue for volume metrics, orange
  for risk/negative metrics (no-shows, readmissions).
- Drill-through from Page 2 department bars to a patient-level detail
  page filtered to that department.
