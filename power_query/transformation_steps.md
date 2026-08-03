# Power Query (M) Transformation Steps

## patients query
1. Source: `data/patients.csv`, first row as headers.
2. Change types: `age` → whole number, `registration_date` → date.
3. Trim/Clean `first_name`, `last_name`, `city`.
4. Replace blank `insurance_type` with "Unknown".
5. Add custom column `full_name = [first_name] & " " & [last_name]`.
6. Remove duplicate rows by `patient_id`.

## visits query
1. Source: `data/visits.csv`, first row as headers.
2. Change types: `visit_date` → date, `wait_time_minutes` → whole
   number, `charges` → decimal, `readmission_flag` → whole number.
3. Replace negative `wait_time_minutes` with `null`, then Fill Down
   is *not* appropriate here — instead use "Replace Errors"/group-by
   median pattern (documented in the ETL project) or a conditional
   column referencing a department-median helper query.
4. Add custom column `visit_month = Date.ToText([visit_date], "yyyy-MM")`.
5. Merge with `date_table` on `visit_date = date` (Left Outer) to pull
   in `date_key` for the relationship to the Date table.

## date_table query
1. Source: `data/date_table.csv`, first row as headers.
2. Change types: `date` → date, all key/number columns → whole number.
3. Mark as Date Table in Power BI (Table tools → Mark as Date Table)
   after load.

## Relationships (star schema)
```
patients[patient_id] 1 ─── * visits[patient_id]
date_table[date]      1 ─── * visits[visit_date]
```
Both relationships: single direction, patients/date_table on the "one" side.
