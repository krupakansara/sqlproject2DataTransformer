CREATE DATABASE DataTransformer;

USE DataTransformer;

--customer table
CREATE TABLE Customers(
customerid INT PRIMARY KEY,
firstname VARCHAR(50),
lastname VARCHAR(50),
email VARCHAR(100),
registrationdate DATE
);

--orders table
CREATE TABLE Orders
(
  orderid INT PRIMARY KEY,
  customerid INT,
  orderdate DATE,
  totalamount DECIMAL(10,2),
  FOREIGN KEY(customerid) REFERENCES Customers(customerid)
  );
  
  --employee table
  CREATE TABLE Employees(
  employeeid INT PRIMARY KEY,
  firstname VARCHAR(50),
  lastname VARCHAR(50),
  department VARCHAR(50),
  hiredate DATE,
  salary DECIMAL(10,2)
  );
  
SHOW TABLES;

--INSERTING
--INSERT INTO CUSTOMERS

INSERT INTO Customers (customerid, firstname, lastname, email, registrationdate) VALUES
(1, "Shrivika", "singhania", "shrivika@gmail.com", "2025-01-15"),
(2, "Aarav", "Saksena", "aarav@gmail.com", "2025-02-20"),
(3, "Veer", "Singhania", "veer@gmail.com", "2025-03-10"),
(4, "Shanaya", "Patel", "shanaya@gmail.com", "2025-04-05"),
(5, "Ananya", "Shah", "ananya@gmail.com", "2025-05-18");

--insert into orders
INSERT INTO Orders (orderid, customerid, orderdate,totalamount) VALUES
(101, 1, "2025-06-10", 5000),
(102, 2 , "2025-06-15", 2500),
(103, 1, "2025-07-20", 8000),
(104,3, "2025-08-05", 1500),
(105, 4, "2025-09-12", 10000),
(106, 2, "2025-09-12", 4000),
(107, 3, "2025-11-15", 750);

--INSERT INTO EMPLOYEES 
INSERT INTO Employees (employeeid, firstname, lastname, department, hiredate, salary)VALUES
(1, "Hazel", "Sharma", "IT", "2020-01-15", 75000),
(2, "Vedang", "Patel", "HR", "2021-03-20", 45000),
(3, "Agastya", "Mehta", "Finance", "2019-06-10", 90000),
(4, "Eva", "Desai", "IT", "2022-08-05", 60000),
(5, "Rajveer", "Joshi", "Sales", "2023-02-18", 35000);

SELECT * FROM Customers;

SELECT * FROM Orders;

SELECT * FROM Employees;

--join operations
--INNER JOIN

SELECT
Orders.orderid,
Customers.customerid,
Customers.firstname,
CUstomers.lastname,
Orders.orderdate, 
Orders.totalamount
FROM Orders
INNER JOIN Customers
ON Orders.customerid = Customers.customerid;

--LEFT JOIN
SELECT 
Customers.customerid,
Customers.firstname,
Customers.lastname,
Orders.orderid,
Orders.totalamount
FROM Customers
LEFT JOIN Orders
ON Customers.customerid = Orders.customerid;

--RIGHT JOIN
SELECT 
Orders.orderid,
Orders.totalamount,
customers.firstname,
customers.lastname
FROM Customers
RIGHT JOIN Orders
ON Customers.customerid = Orders.customerID;

--FULL OUTER JOIN
SELECT 
Customers.customerid,
Customers.firstname,
Orders.orderid,
Orders.totalamount
FROM Customers
LEFT JOIN Orders
ON Customers.customerid = Orders.customerid

UNION 

SELECT 
Customers.customerid,
Customers.firstname,
Orders.orderid,
Orders.totalamount
FROM Customers
RIGHT JOIN Orders
ON Customers.customerid = Orders.customerid;

--SUBQUERIES
--find customers who have placed orders worth more than 
--the average order amount
SELECT DISTINCT 
Customers.customerid,
Customers.firstname,
Customers.lastname
FROM Customers
JOIN Orders
ON Customers.customerid = Orders.customerid
WHERE  Orders.totalamount > (
SELECT AVG(totalamount)
FROM Orders
);

--FIND EMPLOYEES WITH SALARIES ABOVE THE AVERAGE SALARY.

SELECT * FROM Employees
WHERE salary > (
SELECT AVG(salary)
FROM employees
);

--DATA MANIPULATION FUNCTIONS
-EXTRACT YEAR AND MONTH FROM ORDERDATE

SELECT orderid, 
orderdate,
YEAR(orderdate) AS orderyear,
MONTH(orderdate) AS  Ordermonth
FROM Orders;

--calculate the difference in days between orderdate and current date
SELECT orderid, orderdate, DATEDIFF(CURDATE(), orderdate) as DaysDiffernce
FROM Orders;

--format orderdate into DD-MMM-YYYY

SELECT orderid, 
orderdate,
DATE_FORMAT(orderdate, "%d-%b-%Y") AS  formatteddate
FROM orders;

--STRING MANIPULATION
--Concatenate firtname and lastname to form a full name
SELECT customerid, CONCAT(firstname, " ", lastname) AS Fullname 
FROM Customers;

--replace part of string
SELECT  email, REPLACE (Email, "gmail.com", "example.com") as updatedemail
FROM Customers;

--convert firstname to uppercase and lastname to lowercase
SELECT 
UPPER(firstname) AS Uppercasename,
LOWER(lastname) AS LowercaseaName
FROM Customers;

--remove extra spaces from the email field
SELECT email, TRIM(email) AS Cleanemail
FROM Customers;

---WINDOWS FUNCTION
--calculate the running total of totalamount for each customer
SELECT 
orderid,
customerid,
orderdate,
totalamount,
SUM(totalamount) OVER (
PARTITION BY customerid
ORDER BY orderdate
) AS  runningtotal
FROM Orders;

--rank orders based on totalamount using RANK().
SELECT 
orderid,
customerid,
totalamount,
RANK() OVER (
ORDER BY totalamount DESC 
) AS Orderrank 
FROM Orders;

--CASE EXPRESSION
--assign discounts based on totalamount

SELECT orderid,
totalamount,
CASE 
 WHEN totalamount >= 1000
 THEN totalamount * 0.10
 ELSE 0
 END AS Discount
 FROM Orders;
 
 --categories employee salaries as high, medium, low
 SELECT
 employeeid,
 firstname,
 lastname,
 salary,
 CASE
 WHEN salary >= 70000 THEN "High"
 WHEN salary >= 40000 THEN  "Medium"
 ELSE "Low"
 END AS Salarycategory
 FROM employees;
 
 
 























  
  
  




