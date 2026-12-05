/*
## Check 3: Zero Distance

Distance cannot be 0. If the distance is zero either it means the ride is cancelled or data entry error
*/

SELECT 'zero_distance' AS check_name, 
        COUNT(*) AS failed_rows, 
        COUNT(*) = 0 AS passed
FROM samples.nyctaxi.trips
WHERE trip_distance = 0;