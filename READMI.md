# Transformer – SQL Data Transformation Project

## 📌 Project Overview
The **Transformer** project is based on SQL and focuses on database creation, data manipulation, data cleaning, and data analysis.

In this project, I created a database named `data_transformer` containing three tables: `customers`, `orders`, and `employees`.

The project demonstrates different SQL concepts and functions used to manage and transform data.

## 🗄️ Database Information

**Database Name:** `data_transformer`

### Tables

1. **Customers**
   - customer_id
   - firstname
   - lastname
   - email
   - registration_date

2. **Orders**
   - order_id
   - customer_id
   - order_date
   - total_amount

3. **Employees**
   - employee_id
   - firstname
   - lastname
   - department
   - hire_date
   - salary

## 🛠️ SQL Concepts Used

### 1. Database & Table Creation
- CREATE DATABASE
- USE
- CREATE TABLE
- PRIMARY KEY
- FOREIGN KEY

### 2. Data Manipulation
- INSERT INTO
- SELECT
- WHERE

### 3. SQL Joins
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- UNION

### 4. Subqueries
- Finding customers whose orders are greater than the average order amount.
- Finding employees whose salary is greater than the average salary.

### 5. Date Functions
- YEAR()
- MONTH()
- CURDATE()
- DATEDIFF()
- DATE_FORMAT()

### 6. String Functions
- CONCAT()
- REPLACE()
- UPPER()
- LOWER()
- TRIM()

### 7. Window Functions
- SUM() OVER()
- RANK() OVER()

## 📊 Project Features

- Created a relational database with three tables.
- Inserted sample customer, order, and employee records.
- Performed different types of SQL joins.
- Used subqueries to filter records based on average values.
- Extracted year and month from order dates.
- Calculated the difference between dates.
- Formatted dates into readable formats.
- Cleaned text using string functions.
- Generated running totals using window functions.
- Ranked orders based on total amount.

## 💻 Technologies Used

- MySQL
- SQL
- MySQL Workbench

## ▶️ How to Run the Project

1. Install MySQL or MySQL Workbench.
2. Open MySQL Workbench.
3. Copy the SQL project code.
4. Execute the SQL script.
5. Run the SELECT queries to view the results.

## 🎯 Learning Outcomes

Through this project, I learned how to:

- Create and manage relational databases.
- Work with multiple tables.
- Understand primary and foreign key relationships.
- Perform different types of joins.
- Write nested SQL queries.
- Use date and string functions.
- Apply aggregate and window functions.
- Perform basic data transformation and analysis.

## 👨‍💻 Project Name

**Transformer – SQL Data Transformation Project**

