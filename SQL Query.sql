CREATE DATABASE OLA;
USE OLA;
select* FROM BOOKINGS;

-- 1. Retrieve all successful bookings:
 -- CREATE VIEW  SUCCESSFUL_BOOKINGS AS 
SELECT * FROM BOOKINGS 
WHERE BOOKING_STATUS = "SUCCESS";

-- 2. Find the average ride distance for each vehicle type:
-- CREATE VIEW ride_distance_for_each_vehicle AS 
SELECT VEHICLE_TYPE, AVG(RIDE_DISTANCE)
AS AVG_DISTANCE 
FROM BOOKINGS
GROUP BY VEHICLE_TYPE;

-- 3. Get the total number of cancelled rides by customers:
CREATE VIEW cancelled_rides_by_customers AS 
SELECT COUNT(*) FROM BOOKINGS
WHERE BOOKING_STATUS = "CANCELED BY CUSTOMER";

-- 4. List the top 5 customers who booked the highest number of rides:
CREATE VIEW customers_who_booked_the_highest_rides AS 
SELECT CUSTOMER_ID, COUNT(BOOKING_ID) AS TOTAL_RIDES 
FROM BOOKINGS
GROUP BY CUSTOMER_ID
ORDER BY TOTAL_RIDES DESC LIMIT 5;

-- 5. Get the number of rides cancelled by drivers due to personal and car-related issues:
SELECT COUNT(*) FROM BOOKINGS
WHERE CANCELED_RIDES_BY_DRIVER= 'PERSONAL & CAR RELATED ISSUE';

-- 6. Find the maximum and minimum driver ratings for Prime Sedan bookings:
SELECT MAX(Driver_Ratings) as max_rating, MIN(Driver_Ratings) as min_rating FROM
bookings WHERE Vehicle_Type = 'Prime Sedan';

-- 7. Retrieve all rides where payment was made using UPI:
SELECT * FROM bookings WHERE Payment_Method = 'UPI';

-- 8. Find the average customer rating per vehicle type:
SELECT Vehicle_Type, AVG(Customer_Rating) as avg_customer_rating FROM bookings
GROUP BY Vehicle_Type;

-- 9. Calculate the total booking value of rides completed successfully:
SELECT SUM(Booking_Value) as total_successful_value FROM bookings WHERE
Booking_Status = 'Success';

-- 10. List all incomplete rides along with the reason:
SELECT Booking_ID, Incomplete_Rides_Reason FROM bookings WHERE Incomplete_Rides =
'Yes';
