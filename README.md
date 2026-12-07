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

| # | Check | Rule | Failed Rows | Result |
| :--- | :--- | :--- | :---: | :---: |
| 1 | **Negative fares** | Fare cannot be below $0 (`fare_amount < 0`) | 5 | ❌ Fail |
| 2 | **Missing values** | Key fields cannot be empty (`IS NULL`) | 0 | ✅ Pass |
| 3 | **Zero-distance trips** | Trip distance must be greater than 0 (`trip_distance = 0`) | 76 | ❌ Fail |
| 4 | **Drop-off before pick-up** | A trip cannot end before it starts (`dropoff < pickup`) | 0 | ✅ Pass |
| 5 | **Duplicate trips** | The same trip cannot appear twice (all 6 descriptive columns match) | 0 | ✅ Pass |

![Checks 1-4 results](images/check_results.png)
![Check 5 duplicate trips result](images/check5_results.png)

## Key findings
- **5 trips have negative fares**, likely data entry errors or unflagged refunds.
- **76 trips have zero distance**, possibly cancelled rides or recording errors.
- No missing values in key fields, and no trips ending before they start.
- **No duplicate trips** across all 21,932 records.
- **Zip codes are stored as integers**, so zips starting with 0 lose their leading zero
  (e.g. New Jersey's 08876 appears as 8876). Zip codes should be stored as text.
- The newest record is from Feb 29, 2016. In a live pipeline this would be a
  data latency issue (a freshness check is planned).

## How each check works
Checks 1-4 follow the same pattern:

    SELECT '<check name>' AS check_name,
           COUNT(*)        AS failed_rows,   -- how many rows break the rule
           COUNT(*) = 0    AS passed         -- true only if none do
    FROM samples.nyctaxi.trips
    WHERE <rule is broken>;

**Check 5 (duplicate_trips)** needs two levels, because a duplicate is a *group* of
rows, not a single bad row. The table has no trip ID, so a duplicate means all 6
descriptive columns match (pickup/dropoff time, pickup/dropoff zip, distance, fare).
Using fewer columns would flag normal repeat trips as false duplicates. The inner query
groups by those 6 columns and keeps groups with more than one row; the outer query
counts those groups into one check row (0 groups = pass).

## Project structure
    images/      screenshots
    notebooks/   Databricks notebook (with results)
    sql/         each check as a standalone .sql file

## How to run
1. Sign up for Databricks Free Edition.
2. Import `notebooks/01_data_quality_checks.ipynb` (Workspace → Import).
3. Connect to Serverless compute and run all cells.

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