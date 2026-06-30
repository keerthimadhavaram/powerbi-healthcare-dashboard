# Power BI Healthcare Dashboard

## Project Overview

This project demonstrates a healthcare executive dashboard built for Power BI. It is designed to help healthcare leaders monitor patient volume, appointment utilization, wait times, revenue, no-show rates, readmission trends, and department performance.

This repository is built for Data Analyst, Healthcare Data Analyst, Business Intelligence Analyst, Reporting Analyst, and BI Developer roles.

## Business Problem

Healthcare organizations need a reliable and interactive reporting solution to monitor operational KPIs and identify areas for improvement. Raw patient and appointment data must be transformed into clear dashboards that executives, clinical managers, and operations teams can use to make data-driven decisions.

This dashboard answers questions such as:

- How many total patients and visits occurred?
- What is the no-show rate?
- Which departments have the highest visit volume?
- Which departments generate the highest revenue?
- What is the average wait time by department?
- What are monthly visit and revenue trends?
- Which diagnoses occur most frequently?
- What is the readmission rate by department?
- How does insurance type affect patient volume?

## Tools Used

- Power BI
- DAX
- Power Query
- Data Modeling
- Star Schema
- KPI Reporting
- Healthcare Analytics
- Data Visualization
- Excel / CSV Dataset

## Dashboard Pages

### 1. Executive Overview
- Total Patients
- Total Visits
- Total Revenue
- Average Wait Time
- No-Show Rate
- Readmission Rate

### 2. Department Performance
- Visits by Department
- Revenue by Department
- Average Wait Time by Department
- Readmission Rate by Department

### 3. Patient Access Analysis
- Appointment Status Distribution
- No-Show Trend
- Insurance Distribution
- Age Group Analysis

### 4. Revenue & Operations
- Monthly Revenue Trend
- Revenue by Department
- Doctor Performance
- Top Diagnoses

## Repository Structure

```text
powerbi-healthcare-dashboard/
├── README.md
├── UPLOAD_STEPS.md
├── data/
│   ├── patients.csv
│   ├── visits.csv
│   ├── date_table.csv
│   └── healthcare_dashboard_dataset.csv
├── docs/
│   ├── business_requirements.md
│   ├── data_dictionary.md
│   ├── dax_measures.md
│   ├── dashboard_design.md
│   └── interview_questions.md
├── power_query/
│   └── transformation_steps.md
├── powerbi/
│   └── add_pbix_file_here.md
├── screenshots/
│   └── add_dashboard_screenshots_here.md
└── sql/
    └── validation_queries.sql
```

## Data Model

Recommended Power BI model:

```text
Patients[patient_id] 1 ─── * Visits[patient_id]
Date[date] 1 ─── * Visits[visit_date]
```

Recommended model type: **Star Schema**

## Key KPIs

- Total Patients
- Total Visits
- Total Revenue
- Average Revenue per Visit
- Average Wait Time
- Completed Appointment Rate
- No-Show Rate
- Cancellation Rate
- Readmission Rate
- Department Visit Volume
- Department Revenue

## Resume Alignment

This project supports resume skills such as Power BI, DAX, Power Query, dashboard development, data modeling, KPI reporting, healthcare analytics, executive reporting, and business intelligence.

## Author

**Keerthi Madhavaram**  
Data Analyst | Healthcare Analytics | Business Intelligence
