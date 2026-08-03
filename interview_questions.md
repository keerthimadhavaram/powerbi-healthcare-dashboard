# Interview Prep — Questions This Project Answers

1. **Why use a separate date table instead of the visit_date column directly?**
   Power BI's time-intelligence functions (`TOTALMTD`, `DATEADD`, etc.)
   require a proper, contiguous Date Table marked as such — a raw
   transaction date column has gaps and can't reliably support them.

2. **Walk me through your data model.**
   Star schema: `patients` and `date_table` on the "one" side,
   `visits` (the fact table) on the "many" side — see
   `power_query/transformation_steps.md`.

3. **Why DIVIDE() instead of the `/` operator in DAX?**
   `DIVIDE()` returns a configurable value (default blank) on a
   divide-by-zero instead of throwing an error — important once
   slicers can filter a measure's denominator to zero.

4. **How do you keep a Power BI dashboard consistent with other reports?**
   The KPI definitions here match `sql-healthcare-analytics`'s
   `10_healthcare_kpi_queries.sql` and the Python EDA project's KPI
   script exactly, so all three surfaces report the same numbers —
   see `sql/validation_queries.sql`.

5. **How would you handle a stakeholder who wants to drill into one department?**
   Cross-page slicer sync plus a drill-through page from the
   Department Performance visuals to a patient-level detail view
   filtered to the selected department — see `docs/dashboard_design.md`.
