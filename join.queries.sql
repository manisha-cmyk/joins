-- File Name: joins_queries.sql
-- Purpose: SQL JOIN practice using Chinook database
-- Database: chinook

USE chinook;
-- INNER JOIN: Customers and their invoices
SELECT 
    c.CustomerId,
    c.FirstName,
    c.LastName,
    i.InvoiceId,
    i.InvoiceDate,
    i.Total
FROM customer c
INNER JOIN invoice i
    ON c.CustomerId = i.CustomerId;
-- LEFT JOIN: Customers who never placed an order
SELECT 
    c.CustomerId,
    c.FirstName,
    c.LastName
FROM customer c
LEFT JOIN invoice i
    ON c.CustomerId = i.CustomerId
WHERE i.InvoiceId IS NULL;
-- Revenue per product
SELECT 
    t.Name AS ProductName,
    g.Name AS Category,
    SUM(il.UnitPrice * il.Quantity) AS TotalRevenue
FROM invoiceline il
JOIN track t ON il.TrackId = t.TrackId
JOIN genre g ON t.GenreId = g.GenreId
GROUP BY t.Name, g.Name
ORDER BY TotalRevenue DESC;
