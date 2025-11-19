create database btvnss08;
use btvnss08;
create table products(
product_id int primary key,
product_name varchar(100),
price decimal,
stock_quantity int
);
create table customers(
customer_id int primary key,
customer_name varchar(100),
city varchar(100)
);
create table orders(
order_id int primary key,
customer_id int,
foreign key (customer_id) references customers(customer_id),
order_date date,
total_amount decimal
);
-- 1. Sử dụng COUNT
select count(*) as total_products
from products;
-- 2. Sử dụng SUM:
select sum(total_amount) as total_revenue
from orders;
-- 3. Sử dụng AVG
select avg(total_amount) as average_price
from products;
-- 4. Sử dụng MIN và MAX
select min(total_amount) as min_order_amount,max(price) as max_order_amount
from orders;
-- 5. Kết hợp với WHERE
select count(*) as hanoi_customers_count
from customers
where city = 'Hanoi';