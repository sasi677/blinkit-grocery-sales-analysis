-- Run from the project root: mysql --local-infile=1 -u root -p < SQL/blinkit_analysis.sql
-- The server must also have local_infile enabled.
create database if not exists blinkit_analysis;
use blinkit_analysis;
drop table if exists blinkit_sales;

create table blinkit_sales(item_fat_content varchar(20), item_identifier varchar(20), item_type varchar(50),
outlet_establishment_year int, outlet_identifier varchar(20), outlet_location_type varchar(20),
outlet_size varchar(20), outlet_type varchar(20), item_visibility decimal(18,10), item_weight decimal(18,6),
sales decimal(18,6), rating decimal(5,2));

LOAD DATA LOCAL INFILE 'Dataset/Blinkit_Cleaned_Data.csv'
INTO TABLE blinkit_sales
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

select round(sum(sales),2) as total_sales
from blinkit_sales;

select count(*) as taotal_records,
round(sum(sales),2) as total_sales,
round(avg(sales),2) as average_sales,
round(min(sales),2) as minimum_sales,
round(max(sales),2) as maximum_sales
from blinkit_sales;

SELECT
    COUNT(*) AS total_records,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(AVG(sales), 2) AS average_sales,
    ROUND(MIN(sales), 2) AS minimum_sales,
    ROUND(MAX(sales), 2) AS maximum_sales
FROM blinkit_sales;

select item_type,round(avg(sales),2) as average_sales,
round(sum(sales),2) as total_sales
from blinkit_sales
group by item_type
order by average_sales desc;

select outlet_type,count(*) as total_records,
round(sum(sales),2) as total_sales,
round(avg(sales),2) as average_sales
from blinkit_sales
group by outlet_type
order by total_sales desc;

SELECT
    outlet_type,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(
        SUM(sales) * 100 /
        (SELECT SUM(sales) FROM blinkit_sales),
        2
    ) AS sales_percentage
FROM blinkit_sales
GROUP BY outlet_type
ORDER BY sales_percentage DESC;

SELECT
    outlet_location_type,
    COUNT(*) AS total_records,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(AVG(sales), 2) AS average_sales
FROM blinkit_sales
GROUP BY outlet_location_type
ORDER BY total_sales DESC;

select item_fat_content,
count(*) as total_records,
round(sum(sales),2) as total_sales,
round(avg(sales),2) as average_sales
from blinkit_sales
group by item_fat_content
order by total_sales desc;

select item_identifier,item_type,item_fat_content,round(sales,2) as sales
from blinkit_sales
order by sales desc
limit 10;

SELECT
    item_identifier,
    item_type,
    item_fat_content,
    ROUND(sales, 2) AS sales
FROM blinkit_sales
ORDER BY sales ASC
LIMIT 10;

SELECT
    outlet_establishment_year,
    COUNT(*) AS total_records,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(AVG(sales), 2) AS average_sales
FROM blinkit_sales
GROUP BY outlet_establishment_year
ORDER BY outlet_establishment_year;

SELECT
    outlet_size,
    COUNT(*) AS total_records,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(AVG(sales), 2) AS average_sales
FROM blinkit_sales
GROUP BY outlet_size
ORDER BY total_sales DESC;

SELECT
    outlet_type,
    COUNT(*) AS total_records,
    ROUND(AVG(rating), 2) AS average_rating,
    ROUND(AVG(sales), 2) AS average_sales
FROM blinkit_sales
GROUP BY outlet_type
ORDER BY average_rating DESC;

SELECT
    item_type,
    COUNT(*) AS total_records,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(AVG(sales), 2) AS average_sales
FROM blinkit_sales
GROUP BY item_type
ORDER BY total_sales DESC
LIMIT 5;

SELECT
    CASE
        WHEN item_visibility = 0 THEN 'Zero Visibility'
        WHEN item_visibility <= 0.10 THEN 'Low Visibility'
        WHEN item_visibility <= 0.20 THEN 'Medium Visibility'
        ELSE 'High Visibility'
    END AS visibility_group,
    COUNT(*) AS total_records,
    ROUND(AVG(item_visibility), 4) AS average_visibility,
    ROUND(AVG(sales), 2) AS average_sales,
    ROUND(SUM(sales), 2) AS total_sales
FROM blinkit_sales
GROUP BY visibility_group
ORDER BY average_visibility;

SELECT
    CASE
        WHEN sales >= 200 THEN 'High Sales'
        WHEN sales >= 100 THEN 'Medium Sales'
        ELSE 'Low Sales'
    END AS sales_category,
    COUNT(*) AS total_records,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(AVG(sales), 2) AS average_sales
FROM blinkit_sales
GROUP BY sales_category
ORDER BY average_sales DESC;

SELECT
    outlet_type,
    ROUND(SUM(sales), 2) AS total_sales,
    RANK() OVER (
        ORDER BY SUM(sales) DESC
    ) AS sales_rank
FROM blinkit_sales
GROUP BY outlet_type;

select count(*) as total_records
from blinkit_sales;

select round(sum(sales),2) as total_sales
from blinkit_sales;

