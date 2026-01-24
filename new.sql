-- Please create column(s) first...
create table student1(
order_id int primary key,
customer_name varchar(100),
order_date date,
category varchar(100),
sub_category varchar(100),
product_name varchar(100),
quantity int,
unit_price int,
total_price int,
region varchar(100)
);

copy student1
from 'D:/Program Files/PostgreSQL/17/SQL_Sales_Dataset_200_Rows.csv'
delimiter ','
csv header;

select * from student1;

SELECT SUM(total_price) AS total_sales
FROM student1;

SELECT region, SUM(total_price) AS region_sales
FROM student1
GROUP BY region
ORDER BY region_sales DESC;

SELECT product_name, SUM(total_price) AS product_sales
FROM student1
GROUP BY product_name
ORDER BY product_sales DESC
LIMIT 5;

SELECT AVG(total_price) AS avg_order_value
FROM student1;

SELECT product_name, SUM(quantity) AS total_qty
FROM student1
GROUP BY product_name
ORDER BY total_qty DESC;

SELECT *
FROM student1
WHERE region = 'West';


