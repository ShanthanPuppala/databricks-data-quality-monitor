# Databricks Data Quality Monitor

Data quality checks on NYC taxi trip data, built in Databricks with SQL.
Each check finds rows that break a business rule and reports a clear pass or fail.

## Why I built this
I work in Azure support, where most of my day is finding the root cause of
problems. Data quality work follows the same approach: find the bad records,
count them, and trace them back to the cause. This project applies that
approach to a real dataset.

## Dataset
`samples.nyctaxi.trips` (Databricks sample data): **21,932 trips**,
Jan 1 - Feb 29, 2016.

| Column | Meaning |
|---|---|
| tpep_pickup_datetime / tpep_dropoff_datetime | trip start and end |
| trip_distance | miles |
| fare_amount | dollars |
| pickup_zip / dropoff_zip | start and end zip codes |

## Checks and results

| # | Check | Rule | Failed rows | Result |
|---|---|---|---|---|
| 1 | Negative fares | fare can't be below $0 | 5 | ❌ Fail |
| 2 | Missing values | key fields can't be empty | 0 | ✅ Pass |
| 3 | Zero-distance trips | distance must be above 0 | 76 | ❌ Fail |
| 4 | Drop-off before pick-up | a trip can't end before it starts | 0 | ✅ Pass |

![Check results](images/check_results.png)

## Key findings
- **5 trips have negative fares**, likely data entry errors or unflagged refunds.
- **76 trips have zero distance**, possibly cancelled rides or recording errors.
- No missing values in key fields, and no trips ending before they start.
- The newest record is from Feb 29, 2016. In a live pipeline this would be a
  data latency issue (a freshness check is planned).

## How each check works
Every check follows the same pattern:

    SELECT '<check name>' AS check_name,
           COUNT(*)        AS failed_rows,   -- how many rows break the rule
           COUNT(*) = 0    AS passed         -- true only if none do
    FROM samples.nyctaxi.trips
    WHERE <rule is broken>;

## Project structure
    images/      screenshots
    notebooks/   Databricks notebook (with results)
    sql/         each check as a standalone .sql file

## How to run
1. Sign up for Databricks Free Edition.
2. Import `notebooks/01_data_quality_checks.ipynb` (Workspace → Import).
3. Connect to Serverless compute and run all cells.

## Roadmap
## Roadmap
- [x] Day 1: 4 SQL checks (negative fare, missing values, zero distance, dropoff before pickup)
- [x] Day 2: duplicate trips check (subquery pattern)
- [ ] Freshness / latency check (date functions)
- [ ] All checks combined into one results table (UNION ALL)
- [ ] PySpark: write results to a Delta table with run_time, total_rows, failed_pct
- [ ] Per-check thresholds and severity
- [ ] Scheduled Databricks Job + email alert when a high-severity check fails

## Tech
Databricks · SQL · (PySpark and job scheduling coming next)
