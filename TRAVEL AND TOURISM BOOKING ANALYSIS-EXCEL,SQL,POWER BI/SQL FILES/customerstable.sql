select * from customers;

desc customers;

-- change datatype
alter table customers modify Customer_Name varchar(50);

alter table customers modify Gender varchar(50);

alter table customers modify Age_Group varchar(50);

alter table customers modify Source_City varchar(50);

alter table customers modify Source_Country varchar(50);

alter table customers modify Income_Level varchar(50);

alter table customers modify Loyalty_Status varchar(50);

-- rename
alter table customers rename column ï»¿Customer_ID to Customer_ID;

select distinct Source_City from Customers;

UPDATE Customers
SET Source_City =
CASE
    WHEN Source_City = 'NY' THEN 'New York'
    WHEN Source_City = 'SGP' THEN 'Singapore'    
END
where Source_City in ('NY', 'SGP');

set sql_safe_updates = 0;

select distinct Source_Country from Customers;
update customers
set Source_Country = 'United States Of America'
where Source_Country = 'USA';













