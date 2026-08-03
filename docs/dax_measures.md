# DAX Measures

## Core KPIs

```dax
Total Patients = DISTINCTCOUNT(patients[patient_id])

Total Visits = COUNTROWS(visits)

Completed Visits =
CALCULATE(COUNTROWS(visits), visits[appointment_status] = "Completed")

Completed Rate % =
DIVIDE([Completed Visits], [Total Visits], 0)

No-Show Rate % =
DIVIDE(
    CALCULATE(COUNTROWS(visits), visits[appointment_status] = "No-Show"),
    [Total Visits], 0
)

Cancellation Rate % =
DIVIDE(
    CALCULATE(COUNTROWS(visits), visits[appointment_status] = "Cancelled"),
    [Total Visits], 0
)

Avg Wait Time =
CALCULATE(
    AVERAGE(visits[wait_time_minutes]),
    visits[appointment_status] = "Completed"
)

Total Revenue =
CALCULATE(SUM(visits[charges]), visits[appointment_status] = "Completed")

Avg Revenue per Visit =
DIVIDE([Total Revenue], [Completed Visits], 0)

Readmissions =
CALCULATE(SUM(visits[readmission_flag]), visits[appointment_status] = "Completed")

Readmission Rate % =
DIVIDE([Readmissions], [Completed Visits], 0)
```

## Time Intelligence (requires date_table marked as Date Table)

```dax
Revenue MTD =
TOTALMTD([Total Revenue], date_table[date])

Revenue Prior Month =
CALCULATE([Total Revenue], DATEADD(date_table[date], -1, MONTH))

Revenue MoM % Change =
DIVIDE([Total Revenue] - [Revenue Prior Month], [Revenue Prior Month], 0)

Visits YTD =
TOTALYTD([Total Visits], date_table[date])
```

## Department Ranking

```dax
Department Revenue Rank =
RANKX(
    ALL(visits[department]),
    [Total Revenue],
    ,
    DESC
)
```

## Formatting notes

- `Completed Rate %`, `No-Show Rate %`, `Cancellation Rate %`,
  `Readmission Rate %` → format as Percentage, 1 decimal.
- `Total Revenue`, `Avg Revenue per Visit` → format as Currency.
- All rate measures use `DIVIDE()` instead of `/` to avoid divide-by-zero
  errors when a slicer selection returns an empty visit set.
