/* 
Check 1: Negative fares
A fare cannot be below $0. Negative values usally mean a data entry error or an unflagged refund.
*/

SELECT 'negative_fares' AS check_name,
       COUNT(*) AS failed_rows,
       COUNT(*) = 0 AS passed
FROM samples.nyctaxi.trips
WHERE fare_amount < 0;