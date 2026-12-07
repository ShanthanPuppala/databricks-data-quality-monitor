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
    LIMIT 10
) AS d;