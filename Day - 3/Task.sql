CREATE DATABASE RetailReturnsDB;


USE RetailReturnsDB;

CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(100),
    ParentCategoryID INT NULL,
    FOREIGN KEY (ParentCategoryID)
        REFERENCES Categories(CategoryID)
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    CategoryID INT,
    Price DECIMAL(10,2),
    TotalSold INT,
    FOREIGN KEY (CategoryID)
        REFERENCES Categories(CategoryID)
);

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50),
    Email VARCHAR(100)
);

CREATE TABLE Stores (
    StoreID INT PRIMARY KEY,
    StoreName VARCHAR(100),
    City VARCHAR(50)
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100),
    JobTitle VARCHAR(50),
    ManagerID INT NULL,
    StoreID INT,
    FOREIGN KEY (ManagerID)
        REFERENCES Employees(EmployeeID),
    FOREIGN KEY (StoreID)
        REFERENCES Stores(StoreID)
);

CREATE TABLE Returns (
    ReturnID INT PRIMARY KEY,
    ProductID INT,
    CustomerID INT,
    StoreID INT,
    ReturnDate DATE,
    ReturnQuantity INT,
    ReturnReason VARCHAR(100),

    FOREIGN KEY (ProductID)
        REFERENCES Products(ProductID),

    FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID),

    FOREIGN KEY (StoreID)
        REFERENCES Stores(StoreID)
);

CREATE TABLE Refunds (
    RefundID INT PRIMARY KEY,
    ReturnID INT NULL,
    RefundDate DATE,
    RefundAmount DECIMAL(10,2),
    RefundStatus VARCHAR(30),

    FOREIGN KEY (ReturnID)
        REFERENCES Returns(ReturnID)
);

INSERT INTO Categories VALUES
(1, 'Electronics', NULL),
(2, 'Mobiles', 1),
(3, 'Laptops', 1),
(4, 'Fashion', NULL),
(5, 'Mens Wear', 4),
(6, 'Womens Wear', 4),
(7, 'Home Appliances', NULL),
(8, 'Kitchen Appliances', 7);

INSERT INTO Products VALUES
(101, 'Samsung Mobile', 2, 20000, 100),
(102, 'iPhone', 2, 80000, 100),
(103, 'HP Laptop', 3, 50000, 100),
(104, 'Dell Laptop', 3, 60000, 50),
(105, 'Mens Shirt', 5, 1500, 100),
(106, 'Mens Jeans', 5, 2500, 100),
(107, 'Womens Dress', 6, 3000, 100),
(108, 'Womens Saree', 6, 5000, 100),
(109, 'Mixer Grinder', 8, 4000, 100),
(110, 'Microwave Oven', 7, 12000, 100);

INSERT INTO Customers VALUES
(1, 'Arun', 'Chennai', 'arun@gmail.com'),
(2, 'Priya', 'Coimbatore', 'priya@gmail.com'),
(3, 'Karthik', 'Salem', 'karthik@gmail.com'),
(4, 'Divya', 'Chennai', 'divya@gmail.com'),
(5, 'Rahul', 'Madurai', 'rahul@gmail.com'),
(6, 'Sneha', 'Coimbatore', 'sneha@gmail.com'),
(7, 'Vijay', 'Erode', 'vijay@gmail.com');

INSERT INTO Stores VALUES
(1, 'Chennai Central', 'Chennai'),
(2, 'Coimbatore Mall', 'Coimbatore'),
(3, 'Salem Plaza', 'Salem');

INSERT INTO Employees VALUES
(1, 'Ramesh', 'Store Manager', NULL, 1),
(2, 'Suresh', 'Assistant Manager', 1, 1),
(3, 'Anitha', 'Sales Executive', 2, 1),
(4, 'Kumar', 'Store Manager', NULL, 2),
(5, 'Meena', 'Sales Executive', 4, 2),
(6, 'Raj', 'Store Manager', NULL, 3),
(7, 'Priyanka', 'Sales Executive', 6, 3);

INSERT INTO Returns VALUES
(1, 101, 1, 1, '2026-01-10', 5, 'Defective'),
(2, 102, 2, 1, '2026-01-15', 15, 'Damaged'),
(3, 103, 3, 2, '2026-01-20', 20, 'Defective'),
(4, 104, 4, 2, '2026-02-05', 10, 'Wrong Product'),
(5, 105, 1, 1, '2026-02-10', 15, 'Size Issue'),
(6, 106, 5, 3, '2026-02-15', 5, 'Damaged'),
(7, 107, 2, 2, '2026-03-05', 20, 'Quality Issue'),
(8, 108, 3, 3, '2026-03-10', 10, 'Wrong Product'),
(9, 109, 6, 1, '2026-03-15', 5, 'Defective'),
(10, 110, 7, 2, '2026-03-20', 10, 'Damaged'),
(11, 101, 4, 1, '2026-04-05', 10, 'Defective'),
(12, 102, 5, 2, '2026-04-10', 5, 'Damaged'),
(13, 103, 6, 3, '2026-04-15', 10, 'Defective'),
(14, 105, 7, 1, '2026-04-20', 5, 'Size Issue'),
(15, 106, 1, 2, '2026-05-05', 10, 'Wrong Product');

INSERT INTO Refunds VALUES
(1, 1, '2026-01-12', 100000, 'Completed'),
(2, 2, '2026-01-17', 120000, 'Completed'),
(3, 3, '2026-01-22', 200000, 'Completed'),
(4, 4, '2026-02-07', 100000, 'Completed'),
(5, 5, '2026-02-12', 22500, 'Completed'),
(6, 6, '2026-02-17', 12500, 'Completed'),
(7, 7, '2026-03-07', 60000, 'Completed'),
(8, 9, '2026-03-17', 20000, 'Completed'),
(9, 10, '2026-03-22', 120000, 'Completed'),
(10, 11, '2026-04-07', 200000, 'Completed'),
(11, 12, '2026-04-12', 40000, 'Pending'),
(12, 13, '2026-04-17', 500000, 'Completed'),
(13, 14, '2026-04-22', 7500, 'Completed'),
(14, NULL, '2026-05-10', 15000, 'Completed');



-- Task 1 
-- 1.products with a return rate above 10 percent
SELECT p.ProductID,p.ProductName,p.TotalSold,
CAST(SUM(r.ReturnQuantity)*100.0/p.TotalSold AS DECIMAL(10,2)) as ReturnPercentage
FROM Products p
INNER JOIN Returns r ON p.ProductID = r.ProductID
GROUP BY p.ProductID,p.ProductName,p.TotalSold 
HAVING SUM(r.ReturnQuantity) * 100.0/p.TotalSold > 10;

--2. customers with returns but no refund
select c.customerID,c.customerName
from Customers c
inner join Returns r on r.CustomerID=c.CustomerID
left join Refunds rs on r.ReturnId=rs.ReturnID
WHERE rs.ReturnID IS NULL;

--3. stores with the highest refund value and employees and their managers
WITH StoreRefunds AS
(
    SELECT
        s.StoreID,
        s.StoreName,
        SUM(rs.RefundAmount) AS RefundValue
    FROM Stores s
    INNER JOIN Returns r
        ON s.StoreID = r.StoreID
    INNER JOIN Refunds rs
        ON r.ReturnID = rs.ReturnID
    WHERE rs.RefundStatus = 'Completed'
    GROUP BY s.StoreID, s.StoreName
)

SELECT
    sr.StoreID,
    sr.StoreName,
    sr.RefundValue,
    e.EmployeeName AS Employee,
    e.JobTitle AS EmployeeRole,
    m.EmployeeName AS Manager
FROM StoreRefunds sr
LEFT JOIN Employees e
    ON sr.StoreID = e.StoreID
LEFT JOIN Employees m
    ON e.ManagerID = m.EmployeeID

-- Task.2 Demonstrate the NULL pitfall with NOT IN and fix it with NOT EXISTS; 
-- use EXCEPT for the same result and compare.
-- NULL pitfall
SELECT *
FROM Categories
WHERE CategoryID NOT IN
(
    SELECT CategoryID
    FROM Categories
);
-- SQL cannot determine whether a value is NOT IN a list containing NULL.
-- This happens because the comparison produces UNKNOWN rather than TRUE,So no rows returned.

-- Using not null
SELECT *
FROM Categories c
WHERE NOT EXISTS
(
    SELECT p.CategoryID
    FROM Categories p
    WHERE p.ParentCategoryID = c.CategoryID
);
-- NOT EXISTS	Checks whether a matching row does not exist
-- NOT IN	Checks whether a value is absent from a list

--Task 3.Rank products by return count within each category using ROW_NUMBER and return the top three per category.]
  with RankProducts as (
  SELECT
        p.CategoryID,
        p.ProductID,
        p.ProductName,
        SUM(r.ReturnQuantity) AS TotalReturns,
        ROW_NUMBER() OVER
        (
            PARTITION BY p.CategoryID
            ORDER BY SUM(r.ReturnQuantity) DESC
        ) AS rn
    FROM Products p
    JOIN Returns r
        ON p.ProductID = r.ProductID
    GROUP BY
        p.CategoryID,
        p.ProductID,
        p.ProductName
   )
select * from RankProducts
where rn<=3;

--Task 4. Produce a month-on-month change in refunds with LAG and group totals using GROUPING SETS.

    SELECT
        MONTH(RefundDate) AS RefundMonth,
        SUM(RefundAmount) AS TotalAmount,
        SUM(RefundAmount) - lag(SUM(RefundAmount)) over(order by MONTH(RefundDate))as Difference
    FROM Refunds
    GROUP BY GROUPING SETS
    (
        (MONTH(RefundDate))
    )
-- Task 5.Write a recursive CTE for the product-category tree that shows the full category path of each product.

WITH CategoryTree AS
(
    
    SELECT
        CategoryID,
        CategoryName,
        ParentCategoryID,
        CAST(CategoryName AS VARCHAR(MAX)) AS CategoryPath
    FROM Categories
    WHERE ParentCategoryID IS NULL

    UNION ALL

    SELECT
        c.CategoryID,
        c.CategoryName,
        c.ParentCategoryID,
        CAST(ct.CategoryPath + ' > ' + c.CategoryName
             AS VARCHAR(MAX))
    FROM Categories c
    INNER JOIN CategoryTree ct
        ON c.ParentCategoryID = ct.CategoryID
)

SELECT *
FROM CategoryTree;


select * from Categories;