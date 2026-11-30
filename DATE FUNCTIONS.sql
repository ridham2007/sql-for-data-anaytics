
USE showroom;


-- Add purchase date column

ALTER TABLE suzuki
ADD COLUMN purchase_date DATE;


-- Insert sample purchase dates

UPDATE suzuki SET purchase_date = '2025-01-15' WHERE car_id = 1;
UPDATE suzuki SET purchase_date = '2025-02-20' WHERE car_id = 2;
UPDATE suzuki SET purchase_date = '2025-03-10' WHERE car_id = 3;
UPDATE suzuki SET purchase_date = '2025-04-05' WHERE car_id = 4;
UPDATE suzuki SET purchase_date = '2025-05-18' WHERE car_id = 5;
UPDATE suzuki SET purchase_date = '2025-06-25' WHERE car_id = 6;
UPDATE suzuki SET purchase_date = '2025-07-12' WHERE car_id = 7;
UPDATE suzuki SET purchase_date = '2025-08-08' WHERE car_id = 8;
UPDATE suzuki SET purchase_date = '2025-09-22' WHERE car_id = 9;
UPDATE suzuki SET purchase_date = '2025-10-30' WHERE car_id = 10;


-- Display current date

SELECT CURDATE() AS current_date;


-- Display current date and time

SELECT NOW() AS current_datetime;


-- Extract year from purchase date

SELECT car_name, YEAR(purchase_date) AS purchase_year
FROM suzuki;


-- Extract month from purchase date

SELECT car_name, MONTH(purchase_date) AS purchase_month
FROM suzuki;


-- Extract day from purchase date

SELECT car_name, DAY(purchase_date) AS purchase_day
FROM suzuki;


-- Find difference between purchase date and today

SELECT car_name, DATEDIFF(CURDATE(), purchase_date) AS days_difference
FROM suzuki;


-- Display purchase date in different format

SELECT car_name, DATE_FORMAT(purchase_date, '%d-%m-%Y') AS formatted_date
FROM suzuki;


-- Extract month name from purchase date

SELECT car_name, MONTHNAME(purchase_date) AS month_name
FROM suzuki;


-- Extract day name from purchase date

SELECT car_name, DAYNAME(purchase_date) AS day_name
FROM suzuki;


-- Find cars purchased in 2025

SELECT *
FROM suzuki
WHERE YEAR(purchase_date) = 2025;


-- Find cars purchased after June 2025

SELECT *
FROM suzuki
WHERE purchase_date > '2025-06-30';


-- Find cars purchased in a specific date range

SELECT *
FROM suzuki
WHERE purchase_date BETWEEN '2025-03-01' AND '2025-06-30';


-- Add 30 days to purchase date

SELECT car_name, DATE_ADD(purchase_date, INTERVAL 30 DAY) AS next_date
FROM suzuki;


-- Subtract 1 month from purchase date

SELECT car_name, DATE_SUB(purchase_date, INTERVAL 1 MONTH) AS previous_date
FROM suzuki;


-- Find difference in months between purchase date and today

SELECT car_name,
TIMESTAMPDIFF(MONTH, purchase_date, CURDATE()) AS months_difference
FROM suzuki;


-- Find difference in years between purchase date and today

SELECT car_name,
TIMESTAMPDIFF(YEAR, purchase_date, CURDATE()) AS years_difference
FROM suzuki;
