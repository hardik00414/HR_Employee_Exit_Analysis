# HR employee exit analysis
**AI-assisted portfolio practice — synthetic dataset; independently verify before presenting as your own.**

## Business question
Which departments have the highest share of employees marked Left in an illustrative roster?

## Data
employees_synthetic.csv: 240 fictional employee records across 5 departments, made for this exercise. No real employee data. Status is designed for practice: 40 Left, 200 Stayed. Tenure values range 1–8 years and were randomly assigned. No dates are available, so exit share is a snapshot percentage, not an annual turnover rate. Do not infer causes from artificial records.

## Steps
1. Open CSV in Excel; check IDs are unique and status values are Left or Stayed.
2. Upload to BigQuery as table employees (employee_id, department and status STRING; tenure_years INT64). Replace FROM employees in SQL with FROM `your-project.portfolio.employees`.
3. Run 3 SQL files. Compare to results. Queries actually executed in SQLite; BigQuery itself was not run.
4. Excel pivot: rows Department, columns Status, values Count of employee_id; divide Left count by total for each department. Use percentage formatting. Compare to results/02_department.csv.
5. Tableau: connect results/02_department.csv, drag Department to Rows and exit_share_pct to Columns, sort descending, show labels. For a percentage axis use the existing 0–100 values (do not multiply by 100 again). Static dashboard.png is supplied from SQL outputs, not an exported Tableau workbook.

## Results
- Total: 240 fictional records, 40 Left; exit share 16.67%.
- Sales: 15 of 50 (30%); Operations: 12 of 60 (20%). The highest exit share is Sales.
- A real HR team could investigate workload, manager feedback and exit interview themes in higher-exit departments. No causal conclusions are supported by these synthetic records.

## Interview preparation
Q: What is CASE WHEN doing? A: Turning each Left record into 1 and others into 0, so SUM counts exits.
Q: Why look at percentage and count? A: A large team can have more exits but a lower percentage.
Q: Is this a real company? A: No. This is synthetic practice data. A real turnover rate requires a defined period and appropriate headcount denominator.
Q: What would you add next? A: Actual period-specific headcount, HRIS records and an exit reason field, with privacy protections.

## Evidence
Fictional raw CSV, SQL queries, executed results and dashboard.png.
