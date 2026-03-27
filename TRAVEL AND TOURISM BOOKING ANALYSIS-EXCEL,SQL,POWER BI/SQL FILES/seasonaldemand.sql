select * from seasonal_demand;

desc seasonal_demand;

-- change data type
alter table seasonal_demand modify Season_ID varchar(50);

alter table seasonal_demand modify Season_Name varchar(50);

alter table seasonal_demand modify Quarter varchar(50);

alter table seasonal_demand modify Demand_Level varchar(50);

-- rename
alter table seasonal_demand rename column ï»¿Season_ID to Season_ID;

-- update month
alter table seasonal_demand modify Month varchar(50);

UPDATE seasonal_demand
SET Month =
CASE
    WHEN Month = 1 THEN 'January'
    WHEN Month = 2 THEN 'February'
    WHEN Month = 3 THEN 'March'
    WHEN Month = 4 THEN 'April'
    WHEN Month = 5 THEN 'May'
    WHEN Month = 6 THEN 'June'
    WHEN Month = 7 THEN 'July'
    WHEN Month = 8 THEN 'August'
    WHEN Month = 9 THEN 'September'
    WHEN Month = 10 THEN 'October'
    WHEN Month = 11 THEN 'November'
    WHEN Month = 12 THEN 'Descember'
END
where Month in (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12);


