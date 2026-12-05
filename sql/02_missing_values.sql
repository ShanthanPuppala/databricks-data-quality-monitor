/* 
# Check 2: Missing values
The keys fields must never be empty: pickup time, drop-off time, fare and pickup zip.

Missing values are a problem, As they are unknow.which should not happen like for eg fare cannot be NULL, either the data entry issue or any refunds.
*/

SELECT 'missing_values' AS check_name, 
        COUNT(*) failed_rows, 
        COUNT(*) = 0 AS passed
FROM samples.nyctaxi.trips
WHERE tpep_pickup_datetime IS NULL 
    OR tpep_dropoff_datetime IS NULL    
    OR fare_amount IS NULL 
    OR pickup_zip IS NULL;