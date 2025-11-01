create database assesmentbygpt;

use assesmentbygpt;

create table orders (
orderid int not null,
customerid int not null,
orderdate date not null,
totalamount int not null
);

select * from orders;

create table customers (
customerid int not null,
firstname varchar (50),
lastname varchar (50),
country varchar (50),
joindate date
);

select * from customers;

create table orderitems (
itemid int not null,
orderid int not null,
productname varchar(100),
quantity int not null,
priceperunit int not null
);

select * from orderitems;
-- Show all customers from the USA.

select * from customers where country = "USA";

-- Retrieve all orders placed after March 15, 2023.

select * from orders where orderdate > "2023-03-15";

-- Display the total number of customers in the database.

select count(customerid) as total_customers from customers;

-- List all unique countries of customers.

select distinct country from customers;

-- Show customer names and their join dates in descending order of join date.

select firstname, lastname, joindate from customers
order by joindate desc;

-- Find the total amount spent by each customer.
select c.customerid, c.firstname, c.lastname,
sum(o.totalamount) as total_amount
from customers c  
join orders o on c.customerid = o.customerid
group by c.customerid, c.firstname, c.lastname 
order by total_amount desc;  

-- List customers who have spent more than 400 in total.

select c.firstname, c.lastname, sum(o.totalamount) as total_spent
from customers c join orders o on c.customerid = o.customerid
group by c.firstname, c.lastname
having total_spent > 400; 

-- Show the most expensive item (highest price_per_unit).

-- select productname, priceperunit from orderitems
-- group by productname order by priceperunit desc limit 1;

SELECT * FROM OrderItems
ORDER BY priceperunit DESC
LIMIT 1;

-- Retrieve each order along with the number of items purchased in that order.

select o.orderid as orderedid, count(oi.orderid) as total_ordered_item
from orders o join orderitems oi on o.orderid = oi.orderid
group by orderedid order by total_ordered_item;

-- Join all three tables to show the customer name, product name, quantity, and order_date.

select c.firstname, c.lastname, oi.productname, oi.quantity, o.orderdate
from orders o join orderitems oi on o.orderid = oi.orderid
join customers c on c.customerid = o.customerid
group by o.orderdate; 

SELECT c.firstname, c.lastname, oi.productname, oi.quantity, o.orderdate
FROM orders o 
JOIN orderitems oi ON o.orderid = oi.orderid
JOIN customers c ON c.customerid = o.customerid;

-- Find the country that generated the highest total sales.
select c.country, sum(o.totalamount) as total_amount
from orders o join customers c
on o.customerid = c.customerid
group by c.country order by total_amount desc limit 1;

-- Get the average order value per customer.

select c.customerid, c.firstname, c.lastname,
round(avg(o.totalamount),2) as average_value
from customers c join orders o on o.customerid = c.customerid
group by  c.customerid, c.firstname, c.lastname
order by average_value desc;
;



