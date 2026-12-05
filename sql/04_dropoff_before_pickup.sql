/* 
## Check: 4 Drop off before Pickup

If the drop-off is before pickup time then either there is manual entry error, timezone issues.
*/

SELECT 'dropoff_before_pickup' AS check_name,
        COUNT(*) AS failed_rows,
        COUNT(*) = 0 AS passed
FROM samples.nyctaxi.trips
WHERE tpep_dropoff_datetime < tpep_pickup_datetime;