create database Day_8_advanced_sql;
use day_8_advanced_sql;
SELECT DATABASE();

 # Create Customers Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);


INSERT INTO customers VALUES
(1, 'Rahul', 'Pune'),
(2, 'Priya', 'Mumbai'),
(3, 'Amit', 'Sangli'),
(4, 'Sneha', 'Pune'),
(5, 'Rohan', 'Kolhapur');

select * from customers

USE Day_8_advanced_sql;

SELECT DATABASE();

CREATE TABLE IF NOT EXISTS products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 50000),
(102, 'Mobile', 'Electronics', 20000),
(103, 'Headphones', 'Electronics', 2000),
(104, 'Chair', 'Furniture', 5000),
(105, 'Table', 'Furniture', 8000);
SELECT * FROM products;
USE day8_advanced_sql;

SELECT DATABASE();

CREATE TABLE IF NOT EXISTS orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),
    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);

INSERT INTO orders VALUES
(1, 1, 101, 1, '2026-01-10'),
(2, 2, 102, 2, '2026-01-15'),
(3, 1, 103, 3, '2026-02-05'),
(4, 3, 104, 2, '2026-02-12'),
(5, 4, 105, 1, '2026-03-08'),
(6, 5, 101, 1, '2026-03-15'),
(7, 2, 103, 2, '2026-03-20'),
(8, 3, 102, 1, '2026-04-10'),
(9, 1, 104, 1, '2026-04-15'),
(10, 4, 101, 2, '2026-04-20');

SELECT * FROM customers;

SELECT * FROM products;

SELECT * FROM orders;
#INNER JOIN
-- Task 1: Customer Details with Orders
SELECT
    customers.customer_id,
    customers.customer_name,
    orders.order_id,
    orders.quantity,
    orders.order_date
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id;

-- Task 2: Customer Name and Product Name
SELECT
    c.customer_name,
    p.product_name,
    o.quantity,
    o.order_date
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN products p
ON o.product_id = p.product_id;

-- Task 3: Calculate Total Order Amount
SELECT
    c.customer_name,
    p.product_name,
    o.quantity,
    p.price,
    (o.quantity * p.price) AS total_amount
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN products p
ON o.product_id = p.product_id;

#Task 4: LEFT JOIN — Customers and Orders
SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    o.order_id,
    o.quantity,
    o.order_date
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;

#Task 5: Find Customers Who Have Not Placed Any Orders
SELECT
    c.customer_id,
    c.customer_name,
    c.city
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

#Task 6: LEFT JOIN with Products
SELECT
    p.product_id,
    p.product_name,
    p.category,
    o.order_id
FROM products p
LEFT JOIN orders o
ON p.product_id = o.product_id;

# Task 7: Find Products Having Price Greater Than Average Price
SELECT *
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);

#Task 8: Find Customers Who Have Placed Orders
SELECT *
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
);

#Task 9: Find the Most Expensive Product
SELECT *
FROM products
WHERE price = (
    SELECT MAX(price)
    FROM products
);

# Task 10: Find Customers Who Purchased a Laptop
SELECT *
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
    WHERE product_id = (
        SELECT product_id
        FROM products
        WHERE product_name = 'Laptop'
    )
);

#CTE (Common Table Expression)
#Task 11: Display All Customers Using CTE
WITH customer_data AS (
    SELECT *
    FROM customers
)
SELECT *
FROM customer_data;

#Task 12: Find Products Above Average Price Using CTE
USE Day_8_advanced_sql;

SELECT DATABASE();
WITH average_price AS (
    SELECT AVG(price) AS avg_price
    FROM products
)
SELECT
    product_name,
    category,
    price
FROM products
WHERE price > (
    SELECT avg_price
    FROM average_price
);

#Task 13: Calculate Customer Total Orders
WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(order_id) AS total_orders
    FROM orders
    GROUP BY customer_id
)
SELECT
    c.customer_name,
    co.total_orders
FROM customers c
INNER JOIN customer_orders co
ON c.customer_id = co.customer_id;

#Task 14: Calculate Customer Revenue
WITH customer_revenue AS (
    SELECT
        o.customer_id,
        SUM(o.quantity * p.price) AS total_revenue
    FROM orders o
    INNER JOIN products p
    ON o.product_id = p.product_id
    GROUP BY o.customer_id
)
SELECT
    c.customer_name,
    cr.total_revenue
FROM customers c
INNER JOIN customer_revenue cr
ON c.customer_id = cr.customer_id
ORDER BY cr.total_revenue DESC;

# task : 15 Window Function — ROW_NUMBER()
#Step 1: Basic ROW_NUMBER()
USE sqlday_8_advanced;

SELECT
    customer_id,
    customer_name,
    city,
    ROW_NUMBER() OVER (ORDER BY customer_id) AS row_num
FROM customers;

#Step 2: ROW_NUMBER() with Revenue
SELECT
    c.customer_name,
    SUM(o.quantity * p.price) AS total_revenue,
    ROW_NUMBER() OVER (
        ORDER BY SUM(o.quantity * p.price) DESC
    ) AS row_num
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN products p
ON o.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name;

#Step 3: ROW_NUMBER() with Category
SELECT
    product_name,
    category,
    price,
    ROW_NUMBER() OVER (
        PARTITION BY category
        ORDER BY price DESC
    ) AS row_num
FROM products;

#Task 16: RANK()
#Step 1: Basic RANK()
USE sqlday_8_advanced;

SELECT
    product_name,
    category,
    price,
    RANK() OVER (ORDER BY price DESC) AS product_rank
FROM products;

#Step 2: RANK() with Category
SELECT
    product_name,
    category,
    price,
    RANK() OVER (
        PARTITION BY category
        ORDER BY price DESC
    ) AS product_rank
FROM products;

#Step 3: Understand Ranking with Duplicate Values
SELECT
    product_name,
    price,
    RANK() OVER (ORDER BY price DESC) AS product_rank
FROM products;

#Task 17: DENSE_RANK()
USE sqlday_8_advanced;

SELECT
    product_name,
    category,
    price,
    DENSE_RANK() OVER (
        ORDER BY price DESC
    ) AS product_rank
FROM products;

#Step 2: Category-wise Ranking
SELECT
    product_name,
    category,
    price,
    DENSE_RANK() OVER (
        PARTITION BY category
        ORDER BY price DESC
    ) AS category_rank
FROM products;

#Task 18: LAG() Function
#Step 1: Monthly Revenue Calculate
USE sqlday_8_advanced;

WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS order_month,
        SUM(o.quantity * p.price) AS total_revenue
    FROM orders o
    INNER JOIN products p
        ON o.product_id = p.product_id
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT
    order_month,
    total_revenue
FROM monthly_revenue
ORDER BY order_month;

#Step 2:  USING LAG()  FIND Previous Month Revenue 
WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS order_month,
        SUM(o.quantity * p.price) AS total_revenue
    FROM orders o
    INNER JOIN products p
        ON o.product_id = p.product_id
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT
    order_month,
    total_revenue,
    LAG(total_revenue) OVER (
        ORDER BY order_month
    ) AS previous_month_revenue
FROM monthly_revenue
ORDER BY order_month;

#Task 19: LEAD() Function
#Step 1: USING LEAD()  FIND Next Month Revenue 
USE sqlday_8_advanced;

WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS order_month,
        SUM(o.quantity * p.price) AS total_revenue
    FROM orders o
    INNER JOIN products p
        ON o.product_id = p.product_id
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT
    order_month,
    total_revenue,
    LEAD(total_revenue) OVER (
        ORDER BY order_month
    ) AS next_month_revenue
FROM monthly_revenue
ORDER BY order_month;

# LAG() AND LEAD() COMBINE
WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS order_month,
        SUM(o.quantity * p.price) AS total_revenue
    FROM orders o
    INNER JOIN products p
        ON o.product_id = p.product_id
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT
    order_month,
    total_revenue,
    LAG(total_revenue) OVER (
        ORDER BY order_month
    ) AS previous_month_revenue,
    LEAD(total_revenue) OVER (
        ORDER BY order_month
    ) AS next_month_revenue
FROM monthly_revenue
ORDER BY order_month;

#Task 20: Month-over-Month (MoM) Growth
#Step 1: Monthly Revenue Calculate
USE sqlday_8_advanced;

WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS order_month,
        SUM(o.quantity * p.price) AS total_revenue
    FROM orders o
    INNER JOIN products p
        ON o.product_id = p.product_id
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT
    order_month,
    total_revenue
FROM monthly_revenue
ORDER BY order_month;

#Step 2: Calculate Previous Month Revenue
WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS order_month,
        SUM(o.quantity * p.price) AS total_revenue
    FROM orders o
    INNER JOIN products p
        ON o.product_id = p.product_id
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT
    order_month,
    total_revenue,
    LAG(total_revenue) OVER (
        ORDER BY order_month
    ) AS previous_month_revenue
FROM monthly_revenue
ORDER BY order_month;

#Step 3: Calculate MoM Growth Percentage
WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS order_month,
        SUM(o.quantity * p.price) AS total_revenue
    FROM orders o
    INNER JOIN products p
        ON o.product_id = p.product_id
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
),
revenue_comparison AS (
    SELECT
        order_month,
        total_revenue,
        LAG(total_revenue) OVER (
            ORDER BY order_month
        ) AS previous_month_revenue
    FROM monthly_revenue
)
SELECT
    order_month,
    total_revenue,
    previous_month_revenue,
    ROUND(
        (total_revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0) * 100,
        2
    ) AS mom_growth_percentage
FROM revenue_comparison
ORDER BY order_month;

#Task 21: Employee Salary Ranking
#Step 1: Create Employees Table
USE sqlday_8_advanced;

CREATE TABLE IF NOT EXISTS employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

INSERT INTO employees VALUES
(1, 'Rahul', 'IT', 50000),
(2, 'Priya', 'HR', 40000),
(3, 'Amit', 'IT', 60000),
(4, 'Sneha', 'Finance', 45000),
(5, 'Rohan', 'IT', 50000),
(6, 'Pooja', 'HR', 55000);

SELECT * FROM employees;

# RANK EMPLOYEE BY SALARY
SELECT
    employee_name,
    department,
    salary,
    RANK() OVER (
        ORDER BY salary DESC
    ) AS salary_rank
FROM employees;

#Department-wise Salary Ranking
SELECT
    employee_name,
    department,
    salary,
    RANK() OVER (
        PARTITION BY department
        ORDER BY salary DESC
    ) AS department_rank
FROM employees;

#Task 22: Top 3 Customers by Revenue
USE sqlday_8_advanced;

SELECT
    c.customer_name,
    SUM(o.quantity * p.price) AS total_revenue
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN products p
    ON o.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_revenue DESC;
#Step 2: Find Top 3 Customers
SELECT
    c.customer_name,
    SUM(o.quantity * p.price) AS total_revenue
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN products p
    ON o.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_revenue DESC
LIMIT 3;

#Task 23: Top 3 Products per Category
USE sqlday_8_advanced;

SELECT
    product_name,
    category,
    price
FROM products
ORDER BY category, price DESC;

#Step 2: Apply DENSE_RANK()
SELECT
    product_name,
    category,
    price,
    DENSE_RANK() OVER (
        PARTITION BY category
        ORDER BY price DESC
    ) AS product_rank
FROM products;

#Step 3: Find Top 3 Products
WITH ranked_products AS (
    SELECT
        product_name,
        category,
        price,
        DENSE_RANK() OVER (
            PARTITION BY category
            ORDER BY price DESC
        ) AS product_rank
    FROM products
)
SELECT
    product_name,
    category,
    price,
    product_rank
FROM ranked_products
WHERE product_rank <= 3
ORDER BY category, product_rank;

#  Customer Ranking
USE sqlday_8_advanced;

SELECT
    c.customer_name,
    SUM(o.quantity * p.price) AS total_revenue,
    RANK() OVER (
        ORDER BY SUM(o.quantity * p.price) DESC
    ) AS customer_rank
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN products p
    ON o.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name;

#Monthly Revenue
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS order_month,
    SUM(o.quantity * p.price) AS total_revenue
FROM orders o
INNER JOIN products p
    ON o.product_id = p.product_id
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY order_month;

#Previous Month Revenue
WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS order_month,
        SUM(o.quantity * p.price) AS total_revenue
    FROM orders o
    INNER JOIN products p
        ON o.product_id = p.product_id
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT
    order_month,
    total_revenue,
    LAG(total_revenue) OVER (
        ORDER BY order_month
    ) AS previous_month_revenue
FROM monthly_revenue
ORDER BY order_month;

#Month-over-Month Growth
WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS order_month,
        SUM(o.quantity * p.price) AS total_revenue
    FROM orders o
    INNER JOIN products p
        ON o.product_id = p.product_id
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
),
revenue_comparison AS (
    SELECT
        order_month,
        total_revenue,
        LAG(total_revenue) OVER (
            ORDER BY order_month
        ) AS previous_month_revenue
    FROM monthly_revenue
)
SELECT
    order_month,
    total_revenue,
    previous_month_revenue,
    ROUND(
        (total_revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0) * 100,
        2
    ) AS mom_growth_percentage
FROM revenue_comparison
ORDER BY order_month;

#Employee Salary Ranking
SELECT
    employee_name,
    department,
    salary,
    RANK() OVER (
        ORDER BY salary DESC
    ) AS salary_rank
FROM employees;