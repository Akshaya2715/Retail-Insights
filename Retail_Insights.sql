--Project Title: Retail Insights - Stock Health Report
--Schema
CREATE TABLE Categories(
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(50)
);

CREATE TABLE Products(
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    CategoryID INT,
    ExpiryDate DATE,
    StockCount INT,
    Price DECIMAL(10,2),
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

CREATE TABLE SalesTransactions(
    TransactionID INT PRIMARY KEY,
    ProductID INT,
    Quantity INT,
    SaleDate DATE,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

--Insertion
-- Categories
INSERT INTO Categories VALUES(1,'Dairy'),(2,'Beverages'),(3,'Snacks');

-- Products
INSERT INTO Products VALUES(101,'Milk',1,SYSDATE+3,80,50),(102,'Cheese',1,SYSDATE+10,40,120),
(103,'Juice',2,SYSDATE+5,60,30),(104,'Chips',3,SYSDATE+20,100,20),(105,'Butter',1,SYSDATE+2,70,90);

-- Sales Transactions
INSERT INTO SalesTransactions VALUES(1,101,10,SYSDATE-5),(2,103,5,SYSDATE-10),(3,104,20,SYSDATE-70);

--Query
--Expiring Soon report
SELECT ProductName,ExpiryDate,StockCount FROM Products
WHERE ExpiryDate BETWEEN SYSDATE AND SYSDATE+7
AND StockCount>50;

--Dead Stock Analysis
SELECT p.ProductID,p.ProductName FROM Products p
LEFT JOIN SalesTransactions s
ON p.ProductID=s.ProductID
AND s.SaleDate>=SYSDATE-60
WHERE s.ProductID IS NULL;

--Last Month Revenue Contribution
SELECT g.CategoryName,SUM(p.Price*s.Quantity) AS TotalRevenue FROM Categories g
JOIN Products p ON g.CategoryID = p.CategoryID
JOIN SalesTransactions s ON p.ProductID = s.ProductID
WHERE s.SaleDate>=ADD_MONTHS(SYSDATE,-1)
GROUP BY g.CategoryName
ORDER BY TotalRevenue DESC;