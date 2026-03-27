desc payment;

select * from payment;

-- change data type
alter table payment modify Payment_ID varchar(50);

alter table payment modify Payment_Mode varchar(50);

alter table payment modify Payment_Status varchar(50);

alter table payment modify Refund_Status varchar(50);

-- rename
alter table payment rename column ï»¿Payment_ID to Payment_ID;

-- stored date as serial numbers
alter table payment modify Payment_Date int;

-- create new column 
alter table payment add column New_Payment_Date date;

-- updating new column by changing the excel serial numbers from payment_Date column
update payment
set New_Payment_Date = date_add('1899-12-30', interval Payment_Date day)
where Payment_Date is not null and Payment_Date > 0;

set sql_safe_updates = 0;

select Payment_Date, New_Payment_Date from payment;

-- droping Payment_Date column
alter table payment drop column Payment_Date;

alter table payment rename column New_Payment_Date to Payment_Date;
 
 