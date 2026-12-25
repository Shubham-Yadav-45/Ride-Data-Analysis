

USE Ride_Data_Analysis;
GO

-- 1. Retrieve all successful bookings
SELECT *
FROM dbo.bookings
WHERE Booking_Status = 'Success';
GO


-- 2. Average ride distance for each vehicle type
SELECT
    Vehicle_Type,
    ROUND(AVG(Ride_Distance), 2) AS Average_Distance
FROM dbo.bookings
GROUP BY Vehicle_Type
ORDER BY Average_Distance DESC;
GO


-- 3. Total number of cancelled rides by customers
SELECT
    COUNT(*) AS Cancelled_Rides
FROM dbo.bookings
WHERE Booking_Status = 'Canceled by Customer';
GO


-- 4. Top 5 customers who booked the highest number of rides
SELECT TOP (5)
    Customer_ID,
    COUNT(Booking_ID) AS Total_Rides
FROM dbo.bookings
GROUP BY Customer_ID
ORDER BY Total_Rides DESC;
GO


-- 5. Rides cancelled by drivers due to personal and car-related issues
SELECT
    COUNT(*) AS Cancelled_Rides
FROM dbo.bookings
WHERE Canceled_Rides_by_Driver = 'Personal & Car related issue';
GO


-- 6. Maximum and minimum driver ratings for Prime Sedan bookings
SELECT
    MAX(Driver_Ratings) AS Max_Rating,
    MIN(Driver_Ratings) AS Min_Rating
FROM dbo.bookings
WHERE Vehicle_Type = 'Prime Sedan';
GO


-- 7. Retrieve all rides where payment was made using UPI
SELECT *
FROM dbo.bookings
WHERE Payment_Method = 'UPI';
GO


-- 8. Average customer rating per vehicle type
SELECT
    Vehicle_Type,
    ROUND(AVG(Customer_Rating), 2) AS Customer_Rating
FROM dbo.bookings
GROUP BY Vehicle_Type
ORDER BY Customer_Rating DESC;
GO


-- 9. Total booking value of successfully completed rides
SELECT
    SUM(Booking_Value) AS Total_Value
FROM dbo.bookings
WHERE Booking_Status = 'Success';
GO


-- 10. Incomplete rides along with the reason
SELECT
    Booking_ID,
    Incomplete_Rides_Reason
FROM dbo.bookings
WHERE Incomplete_Rides = ' ';
GO
