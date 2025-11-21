SELECT COUNT(*) AS total_orders
FROM Orders;
SELECT SUM(quantity) AS total_products_sold
FROM Orders;
SELECT AVG(price) AS average_price
FROM Orders;
SELECT MIN(price) AS min_price
FROM Orders;
SELECT MAX(price) AS max_price
FROM Orders;
SELECT country, COUNT(*) AS orders_per_country
FROM Orders
GROUP BY country;
SELECT country, AVG(price) AS avg_price_per_country
FROM Orders
GROUP BY country;
