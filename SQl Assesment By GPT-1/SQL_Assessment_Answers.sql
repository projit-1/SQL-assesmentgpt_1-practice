-- SQL Assessment Answers Script

-- 1. Show all customers from the USA
SELECT * 
FROM Customers
WHERE country = 'USA';

-- 2. Retrieve all orders placed after March 15, 2023
SELECT * 
FROM Orders
WHERE order_date > '2023-03-15';

-- 3. Display the total number of customers
SELECT COUNT(*) AS total_customers
FROM Customers;

-- 4. List all unique countries of customers
SELECT DISTINCT country 
FROM Customers;

-- 5. Show customer names and their join dates in descending order
SELECT first_name, last_name, join_date
FROM Customers
ORDER BY join_date DESC;

-- 6. Find the total amount spent by each customer
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(o.total_amount) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;

-- 7. List customers who have spent more than 400 in total
SELECT 
    c.first_name,
    c.last_name,
    SUM(o.total_amount) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.first_name, c.last_name
HAVING SUM(o.total_amount) > 400;

-- 8. Show the most expensive item
SELECT *
FROM Order_Items
ORDER BY price_per_unit DESC
LIMIT 1;

-- 9. Retrieve each order with the number of items purchased
SELECT 
    o.order_id,
    COUNT(oi.item_id) AS total_items
FROM Orders o
JOIN Order_Items oi ON o.order_id = oi.order_id
GROUP BY o.order_id;

-- 10. Join all three tables: customer name, product name, quantity, and order_date
SELECT 
    c.first_name,
    c.last_name,
    o.order_date,
    oi.product_name,
    oi.quantity
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Items oi ON o.order_id = oi.order_id
ORDER BY o.order_date;

-- 11. Find the country that generated the highest total sales
SELECT 
    c.country,
    SUM(o.total_amount) AS total_sales
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.country
ORDER BY total_sales DESC
LIMIT 1;

-- 12. Get the average order value per customer
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    AVG(o.total_amount) AS avg_order_value
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;
