SELECT 'missing_values' AS check_name, 
        COUNT(*) failed_rows, 
        COUNT(*) = 0 AS passed
FROM samples.nyctaxi.trips
WHERE tpep_pickup_datetime IS NULL 
    OR tpep_dropoff_datetime IS NULL    
    OR fare_amount IS NULL 
    OR pickup_zip IS NULL;