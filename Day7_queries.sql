-- step 1: First execute the database selection
USE day7_sql;
-- Step 2: Check whether the customers table exists
SHOW TABLES;
-- Step 3: Check whether records were inserted
SELECT * FROM customers;
--  3 execute the Pune query
SELECT *
FROM customers
WHERE customer_city = 'Pune';

-- Step 6: Display customers in ascending order by name

SELECT *
FROM customers
ORDER BY customer_name ASC;
-- Step 7: Display customers in descending order by name

SELECT *
FROM customers
ORDER BY customer_name DESC;

-- Step 8: Display customers by ID in ascending order

SELECT *
FROM customers
ORDER BY customer_id ASC;

-- Step 9: Display customers by ID in descending order

SELECT *
FROM customers
ORDER BY customer_id DESC;

-- Step 10: Create products table

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    product_category VARCHAR(50),
    product_price DECIMAL(10,2),
    stock_quantity INT
);

SHOW TABLES;
-- Check table structure
describe products;

-- Step 11: Insert product records

INSERT INTO products
(product_id, product_name, product_category, product_price, stock_quantity)
VALUES
(1, 'Laptop', 'Electronics', 55000.00, 10),
(2, 'Mobile', 'Electronics', 20000.00, 15),
(3, 'Keyboard', 'Accessories', 800.00, 25),
(4, 'Mouse', 'Accessories', 500.00, 30),
(5, 'Chair', 'Furniture', 3500.00, 12);
show tables;

-- Step 12: Display all products
SELECT * FROM products;
SELECT *
FROM products
ORDER BY product_price ASC;
SELECT *
FROM products
ORDER BY product_price DESC;

-- Step 13: Create orders table

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    order_date DATE,
    quantity INT,
    total_amount DECIMAL(10,2),

    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Insert records into orders table

INSERT INTO orders
(order_id, customer_id, product_id, order_date, quantity, total_amount)
VALUES
(101, 1, 1, '2026-02-22', 500, 2000),
(102, 2, 2, '2026-02-23', 600, 3000),
(103, 3, 3, '2026-02-24', 700, 4000),
(104, 4, 4, '2026-02-25', 800, 5000),
(105, 5, 5, '2026-02-26', 900, 6000);

-- Step 15: Display all orders

SELECT * FROM orders;
-- Step 17: Count customers by city

SELECT customer_city, COUNT(*) AS total_customers
FROM customers
GROUP BY customer_city;

-- Step 18: Count product  category

-- Step 18: Count products by category

SELECT product_category, COUNT(*) AS total_products
FROM products
GROUP BY product_category;

-- Step 19: Calculate total sales amount

SELECT SUM(total_amount) AS total_sales
FROM orders;

-- Step 20: Calculate average order amount

SELECT AVG(total_amount) AS average_order
FROM orders;

-- Step 21: Count total orders

SELECT COUNT(*) AS total_orders
FROM orders;

-- Q15: Find Highest Priced Product
USE day7_sql;

DESCRIBE products;

SELECT *
FROM products
ORDER BY price DESC
LIMIT 1;

-- Q16: Find Unique Product Categories

SELECT DISTINCT product_category
FROM products;
--  GROUP BY
-- Q17: Count Products In Each Category

SELECT product_category,
COUNT(*) AS total_products
FROM products
GROUP BY product_category;

-- Q19: Maximum Price By Category

SELECT product_category,
MAX(product_price) AS highest_price
FROM products
GROUP BY product_category;
-- Q19: Maximum Price By Category

-- Q20: Minimum Price By Category

SELECT product_category,
MIN(product_price) AS lowest_price
FROM products
GROUP BY product_category;
-- Q18: Average Price By Category

SELECT product_category,
AVG(product_price) AS average_price
FROM products
GROUP BY product_category;

-- HAVING
-- Q21: Categories Having More Than 2 Products

SELECT product_category,
COUNT(*) AS total_products
FROM products
GROUP BY product_category
HAVING COUNT(*) > 2;

-- Q22: Find Unique Customer Cities

-- Q22: Find Unique Customer Cities

SELECT DISTINCT customer_city
FROM customers;
-- Q22: Find Unique Customer Cities

-- Q23: Find Unique Product Categories

SELECT DISTINCT product_category
FROM products;
-- Q24: Product Price Category

SELECT product_name,
product_price,
CASE
    WHEN product_price >= 30000 THEN 'Expensive'
    WHEN product_price >= 10000 THEN 'Medium'
    ELSE 'Cheap'
END AS price_category
FROM products;
-- WHERE – More Practice
-- Q25: Products Above 10000

SELECT *
FROM products
WHERE product_price > 10000;

-- Q26: Products Between 5000 And 30000

SELECT *
FROM products
WHERE product_price BETWEEN 5000 AND 30000;

-- Q27: Product Names Starting With L

SELECT *
FROM products
WHERE product_name LIKE 'L%';

-- ORDER BY
-- Q28: Products Price Ascending

SELECT *
FROM products
ORDER BY product_price ASC;

-- Q29: Products Price Descending

SELECT *
FROM products;

-- PRIMARY KEY and FOREIGN 

-- Q31: Check Customers Table Structure

DESCRIBE customers;
SELECT c.*
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;


-- Check Products Table Structure

DESCRIBE products;

-- Check Orders Table Structure

DESCRIBE orders;