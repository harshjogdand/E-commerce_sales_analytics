-- Task 3 – Basic Sales Queries

-- Find the total number of orders.
select count(distinct order_id) as total_orders 
from orders;

-- Find the total quantity of products sold.
select sum(quantity) as total_quantity_sold 
from orders;

-- Find the total number of customers.
select count(*) 
from customers;

-- Find the number of orders for each order status.
select order_status,count(*) 
from orders 
group by order_status;

-- Find the total quantity sold for each order status.
select order_status, sum(quantity) 
from orders 
group by order_status;

-- Find the number of orders placed on each date.
select order_date, count(*) 
from orders 
group by order_date 
order by count(*) desc;

-- Find the monthly order count.
select date_format(order_date, '%Y-%m') as month, 
count(distinct order_id) as order_count 
from orders 
group by date_format(order_date, '%Y-%m') 
order by month;

-- Find the total sales/revenue.
select sum(o.quantity * p.price *(1-o.discount / 100)) as total_revenue
from orders o
join products p
on o.product_id=p.product_id ;
