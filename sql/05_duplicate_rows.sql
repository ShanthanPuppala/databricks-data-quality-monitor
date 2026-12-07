/* 
Check 5: Duplicate Trips
Same trip recorded more than once (all 6 descriptive columns match).
True Duplicate needs all checks. so check all the descriptive columns.
*/


SELECT 'duplicate_trips' AS check_name,
       COUNT(*)          AS failed_rows,
       COUNT(*) = 0      AS passed
FROM (
    -- your inner query here
    SELECT tpep_pickup_datetime, tpep_dropoff_datetime,
       pickup_zip, dropoff_zip, trip_distance, fare_amount,
       COUNT(*) AS copies
    FROM samples.nyctaxi.trips
    GROUP BY tpep_pickup_datetime, tpep_dropoff_datetime,
            pickup_zip, dropoff_zip, trip_distance, fare_amount
    HAVING COUNT(*) > 1
    ORDER BY copies DESC
) AS d;


/* 
First Inner query runs:
- It grabs table from sample.nyctaxi.trips
- Groups by all discriptive columns
- Slects the columns and gets the count and assigns alias 'copies'
- Filters the pile checks it count > 1
- Sorts by descending order
Inner query returns 0 rows (no rows returned)

Outer query perfors the check 
- Assigns check_name as duplicate_rows
- return the count (As 0 rows returns by inner table). failed_rows is 0
- As count(*) = 0 this condition is True. Passed is True

output: duplicate_trips | failed_rows(0)| passed(true)


**duplicate_trips:** Catches the same trip recorded more than once, which would inflate
trip counts and revenue. The table has no trip ID, so a duplicate means all 6 descriptive
columns match (pickup/dropoff time, pickup/dropoff zip, distance, fare). Using fewer columns
would flag normal repeat trips as false duplicates. The inner query groups by those 6 columns
and keeps groups with more than one row; the outer query counts those groups into one check
row (0 groups = pass).
**Result:** 0 duplicate groups across 21,932 trips. Passed.

duplicate_trips | 0 | true
*/