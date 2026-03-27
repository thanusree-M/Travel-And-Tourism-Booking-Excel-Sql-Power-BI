select * from destinations;
desc destinations;

-- change data type
alter table destinations modify Destination_ID varchar(50);

alter table destinations modify Destination_City varchar(50);

alter table destinations modify Destination_Country varchar(50);

alter table destinations modify Region varchar(50);

alter table destinations modify Tourism_Type varchar(50);

alter table destinations modify Climate_Type varchar(50);

-- rename
alter table destinations rename column ï»¿Destination_ID to Destination_ID;

select distinct Destination_Country from destinations;

UPDATE destinations
SET Destination_City =
CASE
    WHEN Destination_City = 'TKY' THEN 'Tokyo'
    WHEN Destination_City = 'ZRH' THEN 'Zurich'    
END
where Destination_City in ('TKY', 'ZRH');

UPDATE destinations
SET Destination_Country =
CASE
    WHEN Destination_Country = 'UAE' THEN 'United Arab Emirates'
    WHEN Destination_Country = 'UK' THEN 'United Kingdom'    
END
where Destination_Country in ('UAE', 'UK');

-- remove duplicates
SELECT 
    COUNT(*) AS total_rows,
    COUNT(DISTINCT Destination_ID) AS unique_values,
    COUNT(*) - COUNT(DISTINCT Destination_ID) AS duplicate_count
FROM destinations;
