------------------------JOINS---------------------
USE MyDatabase
--Both customers and orders table no join
SELECT * FROM customers;
SELECT * FROM orders;

--All customers who have placed an order with 
--their order inner join
SELECT customers.id,
	customers.first_name,
	orders.order_id,
	orders.sales
FROM customers
	INNER JOIN orders 
	ON customers.id = orders.customer_id;

--using aliases for the same task
--All customers who have placed an order with 
--their order inner join
SELECT c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM customers AS c
	INNER JOIN orders AS o
	ON c.id = o.customer_id;

--all customers with orders including those without orders
--LEFT JOIN
SELECT c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM customers AS c
	LEFT JOIN orders AS o
	ON c.id = o.customer_id;

--JOINING THE OTHER WAY(Right Join)
SELECT c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM orders AS o
	LEFT JOIN customers AS c
	ON c.id = o.customer_id;

--all customers with orders including those without matching cutomers
--Right join
SELECT c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM customers AS c
	RIGHT JOIN orders AS o
	ON c.id = o.customer_id;

--JOINING THE OTHER WAY(Left Join)
SELECT c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM orders AS o
	Right JOIN customers AS c
	ON c.id = o.customer_id;

--all customers and all orders including all no matches
SELECT c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM orders AS o
	FULL JOIN customers AS c
	ON c.id = o.customer_id;

--all customers who has no orders
--LEFT ANTI JOIN
SELECT *
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
WHERE o.customer_id IS NULL;

--all customers who has no orders
--RIGHT ANTI JOIN
SELECT *
FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id
WHERE c.id IS NULL;

--all orders without matching customers
--Left Anti join
SELECT *
FROM orders AS o
LEFT JOIN customers AS c
ON c.id = o.customer_id
WHERE c.id IS NULL;

--customers without orders and orders without customers
--Full Anti Join
SELECT *
FROM customers AS c
FULL JOIN orders AS o
ON c.id = o.customer_id
WHERE c.id IS NULL
	OR o.customer_id IS NULL;

--All customers along with their orders, 
--but only the customers who have placed an order
--Not Inner Join
SELECT *
FROM customers AS c
FULL JOIN orders AS o
ON c.id = o.customer_id
WHERE o.customer_id IS NOT NULL
	AND c.id IS NOT NULL;

--All possible combo between customers and orders table
--cross join
SELECT *
FROM customers
CROSS JOIN orders;

USE SalesDB
--VIEW ALL TABLES FIRST
SELECT TOP 5 *
FROM Sales.Orders, 
Sales.Customers, 
Sales.Products, 
Sales.Employees;

--get all orders with customer, product and employee details for each order
--Order ID, Customers name, Product Name, Sales, Price, Sales Person's name
--Multi Join
SELECT o.OrderID,
	o.Sales,
	c.FirstName,
	c.LastName,
	p.Product,
	p.Price,
	e.FirstName,
	e.LastName
FROM Sales.Orders AS o
LEFT JOIN Sales.Customers AS c
ON o.CustomerID = c.CustomerID
LEFT JOIN Sales.Products AS p
ON o.ProductID = p.ProductID
LEFT JOIN Sales.Employees AS e
ON o.SalesPersonID = e.EmployeeID;

--better formatting
SELECT o.OrderID,
	o.Sales,
	CONCAT(c.FirstName, ' ', c.LastName) AS 'customer_name',
	p.Product,
	p.Price,
	CONCAT(e.FirstName, ' ', e.LastName) AS 'employee_name'
FROM Sales.Orders AS o
LEFT JOIN Sales.Customers AS c
ON o.CustomerID = c.CustomerID
LEFT JOIN Sales.Products AS p
ON o.ProductID = p.ProductID
LEFT JOIN Sales.Employees AS e
ON o.SalesPersonID = e.EmployeeID;


----------------SET OPERATIONS-------------------
--combine data of employees and customers
--UNION
SELECT FirstName,
	LastName
FROM Sales.Customers

UNION

SELECT FirstName,
	LastName 
FROM SALES.Employees;


--combine data of employees and customers includimg duplictaes
--UNION ALL
SELECT FirstName,
	LastName
FROM Sales.Customers

UNION ALL

SELECT FirstName,
	LastName 
FROM SALES.Employees;

--find employees who are not also customers
SELECT FirstName,
	LastName
FROM SALES.Employees

EXCEPT

SELECT FirstName,
	LastName
FROM SALES.Customers;

--employees who are customers
SELECT FirstName,
	LastName
FROM SALES.Employees

INTERSECT

SELECT FirstName,
	LastName
FROM SALES.Customers;

--get all orders from orders and orders archive without duplicates
SELECT 
'Orders' AS SourceTable,
*
FROM Sales.Orders
UNION
SELECT 
'Archive' AS SourceTable,
*
FROM Sales.OrdersArchive
ORDER BY OrderID;