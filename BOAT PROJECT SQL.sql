create database Boat_project;
use Boat_project;
select*from boat_customer;
select*from order_boat;
select*from product;
select * from `return`;
desc boat_customer;
## CHANGING DATA TYPE OF TABLE BOAT_CUSTOMER  ##
ALTER TABLE boat_customer
MODIFY COLUMN phone CHAR(10);
ALTER TABLE boat_customer
MODIFY COLUMN postal_code CHAR(6);
set sql_safe_updates=0;
UPDATE boat_customer
SET Registration_Date = STR_TO_DATE(Registration_Date, '%d-%m-%Y')
WHERE Registration_Date IS NOT NULL;
select version();
ALTER TABLE boat_customer
MODIFY COLUMN Registration_date date;
desc order_boat;
set sql_safe_updates=0;


UPDATE order_boat
SET order_date = STR_TO_DATE(order_date, '%d-%m-%Y')
WHERE order_date IS NOT NULL;


ALter table order_boat
modify column order_date date;


UPDATE order_boat 
SET shipped_date = STR_TO_DATE(order_date, '%d-%m-%Y')
WHERE shipped_date IS NOT NULL;


ALter table order_boat
modify column order_date date;


