# 🔄 Data Transformer – Advanced SQL Project

## 📌 Project Overview

**Data Transformer** is an advanced SQL project designed to enhance practical knowledge of SQL operations and data manipulation techniques.

This project simulates a corporate data analysis system that manages customer information, sales transactions, and employee performance data.

It focuses on transforming, retrieving, and analyzing data using advanced SQL concepts such as Joins, Subqueries, Date Functions, String Manipulation Functions, Window Functions, and CASE Expressions.

## 🎯 Project Objectives

- Understand and implement different types of SQL Joins.
- Perform data analysis using Subqueries.
- Work with Date and String Manipulation Functions.
- Apply Window Functions for data analysis.
- Use CASE Expressions for conditional data categorization.
- Improve practical knowledge of advanced SQL queries.

## 🛠️ Technologies Used

- **Database:** MySQL
- **Tool:** MySQL Workbench
- **Language:** SQL

## 🗄️ Database Structure

Database Name: `DataTransformer`

The project contains three main tables:

### 1️⃣ Customers Table

Stores customer information.

| Column Name | Data Type |
|---|---|
| customerid | INT (Primary Key) |
| firstname | VARCHAR(50) |
| lastname | VARCHAR(50) |
| email | VARCHAR(100) |
| registrationdate | DATE |

### 2️⃣ Orders Table

Stores customer sales transactions.

| Column Name | Data Type |
|---|---|
| orderid | INT (Primary Key) |
| customerid | INT (Foreign Key) |
| orderdate | DATE |
| totalamount | DECIMAL(10,2) |

### 3️⃣ Employees Table

Stores employee information and salary details.

| Column Name | Data Type |
|---|---|
| employeeid | INT (Primary Key) |
| firstname | VARCHAR(50) |
| lastname | VARCHAR(50) |
| department | VARCHAR(50) |
| hiredate | DATE |
| salary | DECIMAL(10,2) |

## 📚 SQL Concepts Implemented

### 1. 🔗 Joins
- INNER JOIN – Retrieves matching customer and order records.
- LEFT JOIN – Retrieves all customers and their corresponding orders.
- RIGHT JOIN – Retrieves all orders and their corresponding customers.
- FULL OUTER JOIN – Simulated using LEFT JOIN, RIGHT JOIN, and UNION because MySQL does not directly support FULL OUTER JOIN.

### 2. 🔍 Subqueries
- Find customers who placed orders worth more than the average order amount.
- Find employees whose salaries are above the average salary.

### 3. 📅 Date Manipulation Functions
- YEAR() – Extracts the year from OrderDate.
- MONTH() – Extracts the month from OrderDate.
- DATEDIFF() – Calculates the difference between two dates.
- DATE_FORMAT() – Formats dates into a readable format.

### 4. 🔤 String Manipulation Functions
- CONCAT() – Combines first and last names.
- REPLACE() – Replaces a specific part of a string.
- UPPER() – Converts text into uppercase.
- LOWER() – Converts text into lowercase.
- TRIM() – Removes extra spaces from strings.

### 5. 📊 Window Functions
- SUM() OVER() – Calculates the running total for each customer.
- RANK() OVER() – Ranks orders based on their total amount.

### 6. ⚙️ CASE Expressions
- Assigns discounts based on order amounts.
- Categorizes employee salaries into High, Medium, and Low.

## 📸 Project Screenshots

### 🗄️ Database and Table Creation

![Database and Tables](screenshots/Screenshot%202026-12-17%20003132.png)

![Table Creation](screenshots/Screenshot%202026-12-17%20003158.png)

![Database Records](screenshots/Screenshot%202026-12-17%20003214.png)

### 🔗 Joins and Subqueries

![SQL Queries](screenshots/Screenshot%202026-12-17%20172150.png)

![Joins and Subqueries](screenshots/Screenshot%202026-12-17%20173908.png)

![Query Results](screenshots/Screenshot%202026-12-17%20173959.png)

### 📅 Date and String Manipulation

![Date Functions](screenshots/Screenshot%202026-12-17%20174015.png)

### 📊 Window Functions and CASE Expressions

![Window Functions](screenshots/Screenshot%202026-12-17%20174924.png)

![CASE Expressions](screenshots/Screenshot%202026-12-17%20175640.png)

## 🚀 Learning Outcomes

Through this project, I gained practical experience in:

- Creating and managing relational databases.
- Establishing relationships using Primary Keys and Foreign Keys.
- Retrieving and combining data from multiple tables.
- Writing advanced SQL queries using Subqueries.
- Manipulating dates and strings using built-in functions.
- Performing calculations using Window Functions.
- Applying conditional logic using CASE Expressions.

## 👩‍💻 Conclusion

The **Data Transformer** project provided hands-on experience with advanced SQL operations and data transformation techniques.

It helped strengthen my understanding of relational databases, complex queries, and data analysis using MySQL.

---

⭐ **Project:** Data Transformer  
💻 **Technology:** MySQL  
📚 **Category:** Advanced SQL  
