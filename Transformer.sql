CREATE DATABASE data_transformer;

USE data_transformer;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    firstname VARCHAR(50),
    lastname VARCHAR(50),
   email VARCHAR(100),
registration_date DATE
);

INSERT INTO customers VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2022-03-15'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '2021-11-02'),
(3, 'raj', 'yadav', '  raj.yadav@email.com  ', '2023-01-10'),
(4, 'vijay', 'solanki', 'vijay.solanki@email.com', '2023-06-20'),
(5, 'shanti', 'mer', 'shanti.mer@email.com', '2024-02-05');

SELECT * FROM customers;

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO orders VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75),
(103, 1, '2023-08-15', 1250.00),
(104, 3, '2024-01-10', 750.00),
(105, 4, '2024-03-22', 1800.00),
(106, NULL, '2024-04-05', 600.00);

SELECT * FROM orders;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    firstname VARCHAR(50),
    lastname VARCHAR(50),
    department VARCHAR(50),
    hire_date DATE,
    salary DECIMAL(10,2)
);

INSERT INTO employees VALUES
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000),
(3, 'Rahul', 'Mehta', 'IT', '2019-07-01', 75000),
(4, 'Kiran', 'Rao', 'Finance', '2022-09-12', 42000),
(5, 'Anita', 'Verma', 'IT', '2018-05-25', 90000);

SELECT * FROM employees;

SELECT o.order_id AS order_id, c.customer_id AS customer_id, c.firstname AS firstname, c.lastname As lastname, o.order_date AS order_date, o.total_amount AS total_amount FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id;

SELECT c.customer_id AS customer_id, c.firstname AS firstname, c.lastname AS lastname, o.order_id AS order_id, o.total_amount AS total_amount FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;

SELECT o.order_id AS order_id, o.customer_id AS customer_id, c.firstname AS firstname, c.lastname AS lastname, o.total_amount AS total_amount FROM customers c
RIGHT JOIN orders o
ON c.customer_id = o.customer_id;

SELECT
    c.customer_id AS customer_id,
    c.firstname AS firstname,
    c.lastname AS lastname,
    o.order_id,
    o.total_amount
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id

UNION

SELECT
    c.customer_id AS customer_id,
    c.firstname AS firstname,
    c.lastname AS lastname,
    o.order_id AS order_id,
    o.total_amount AS total_amount
FROM customers c
RIGHT JOIN orders o
ON c.customer_id = o.customer_id;

SELECT *
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
    WHERE total_amount > (
        SELECT AVG(total_amount)
        FROM orders
    )
    AND customer_id IS NOT NULL
);

SELECT *
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);

SELECT
    order_id,
    order_date,
    YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month
FROM orders;

SELECT
    order_id,
    order_date,
    CURDATE() AS CurrentDate,
    DATEDIFF(CURDATE(), order_date) AS DaysDifference
FROM orders;

SELECT
    order_id,
    DATE_FORMAT(order_date, '%d-%b-%Y') AS FormattedDate
FROM orders;

SELECT
    customer_id,
    CONCAT(firstname, ' ', lastname) AS full_name
FROM customers;

SELECT
    customer_id,
    REPLACE(firstname, 'John', 'Jonathan') AS updated_name
FROM customers;

SELECT
    UPPER(firstname) AS first_name,
    LOWER(lastname) AS last_name
FROM customers;

SELECT
    customer_id,
    TRIM(email) AS clean_email
FROM customers;

 SELECT
     order_id,
     order_date,
     total_amount,
    SUM(total_amount) OVER (
        ORDER BY order_date, order_id
     ) AS running_total
 FROM orders;

SELECT
order_id,
   total_amount,
   RANK() OVER (ORDER BY total_amount DESC) AS order_rank
FROM orders;