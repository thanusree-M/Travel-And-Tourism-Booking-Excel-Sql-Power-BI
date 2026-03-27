create database travel;
use travel;

select * from bookings;

desc bookings;

-- rename booking id
alter table bookings rename column ï»¿Booking_ID to Booking_ID;

-- change data type
alter table bookings modify Destination_ID varchar(50);

alter table bookings modify Booking_Channel varchar(50);

alter table bookings modify Season_ID varchar(50);

alter table bookings modify Payment_ID varchar(50);

alter table bookings modify Base_Price decimal(10,2);

alter table bookings modify Final_Revenue decimal(10,2);

alter table bookings modify Discount decimal(5,2);

update bookings
set Discount = Discount / 100;

set sql_safe_updates = 0;

-- change to date format(Booking Date)
alter table bookings modify Booking_Date date;

SELECT Booking_Date,
STR_TO_DATE(Booking_Date, '%m/%d/%Y')
FROM bookings;

update bookings set Booking_Date = str_to_date(Booking_Date, '%m/%d/%Y');

-- Travel Date
alter table bookings modify Travel_Date date;

SELECT Travel_Date,
STR_TO_DATE(Travel_Date, '%m/%d/%Y')
FROM bookings;

update bookings set Travel_Date = str_to_date(Travel_Date, '%m/%d/%Y');

-- End Date
SELECT End_Date,
STR_TO_DATE(End_Date, '%m/%d/%Y')
FROM bookings;

update bookings set End_Date = str_to_date(End_Date, '%m/%d/%Y');

alter table bookings modify End_Date date;

-- duration
SELECT 
Travel_Date,
End_Date,
DATEDIFF(End_Date, Travel_Date) AS Days_Difference
FROM bookings;



