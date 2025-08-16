SELECT * FROM ola.bookings where booking_status = 'Success';
#1. Retrieve all successful bookings:
SELECT * FROM ola.bookings where booking_status = 'Success';


#2. Find the average ride distance for each vehicle type:
select Vehicle_Type, AVG(Ride_Distance)
as avg_distance from bookings
group by Vehicle_Type;


#3. Get the total number of cancelled rides by customers:
SELECT COUNT(*) FROM ola.bookings WHERE booking_status = 'Canceled by Customer';



#4. List the top 5 customers who booked the highest number of rides:
select Customer_ID, COUNT(Booking_ID) as total_rides from ola.bookings
 group by Customer_ID order by total_rides DESC LIMIT 5;

#5. Get the number of rides cancelled by drivers due to personal and car-related issues:
select COUNT(*) FROM ola.bookings WHERE Canceled_Rides_by_Driver ='Personal & Car related issue';



#6.Find the maximum and minimum driver ratings for Prime Sedan bookings:

select MAX(Driver_Ratings) as max_rating,
MIN(Driver_Ratings) as min_rating
from ola.bookings where Vehicle_Type = 'Prime Sedan';


#7. Retrieve all rides where payment was made using UPI:
select * from ola.bookings WHERE Payment_Method = 'UPI';


#8. Find the average customer rating per vehicle type:
SELECT Vehicle_type, AVG(Customer_Rating) as avg_Customer_Rating
from ola.bookings group by Vehicle_Type;


#9. Calculate the total booking value of rides completed successfully:
select SUM(Booking_Value) as total_successful_value from ola.bookings where booking_status = 'Success';


#10. List all incomplete rides along with the reason:
select Booking_ID, Incomplete_Rides_Reason
from bookings
where Incomplete_Rides = 'YES';

