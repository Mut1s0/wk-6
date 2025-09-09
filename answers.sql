-- ============================================
-- Assignment: Joins and Relationships
-- Database: salesdb
-- ============================================

-- Question 1 🧑‍💼
-- Get employee details (firstName, lastName, email, officeCode)
-- Use INNER JOIN between employees and offices on officeCode
SELECT e.firstName, e.lastName, e.email, o.officeCode
FROM employees AS e
INNER JOIN offices AS o ON e.officeCode = o.officeCode;

-- Question 2 🛍️
-- Get product details (productName, productVendor, productLine)
-- Use LEFT JOIN between products and productlines on productLine
SELECT p.productName, p.productVendor, pl.productLine
FROM products AS p
LEFT JOIN productlines AS pl ON p.productLine = pl.productLine;

-- Question 3 📦
-- Retrieve order details (orderDate, shippedDate, status, customerNumber) for first 10 orders
-- Use RIGHT JOIN between customers and orders on customerNumber
SELECT o.orderDate, o.shippedDate, o.status, o.customerNumber
FROM customers AS c
RIGHT JOIN orders AS o ON c.customerNumber = o.customerNumber
LIMIT 10;