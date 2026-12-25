-- INSERT

-- Q1. Insert a new category called 'Electronics'.
INSERT INTO Categories (CategoryName, Description)
VALUES ("Electronics", "Electronic Devices");

SELECT * FROM Categories;

SHOW CREATE TABLE Categories;
-- Q2. Insert a new supplier named 'Tech Supplies' from Germany.

INSERT INTO Suppliers(SupplierID, SupplierName,
ContactName, Address, City, PostalCode, Country, Phone)
VALUES (31, 'Tech Supplies',"null", "null", "null", "null" "Germany", "null");

SELECT * FROM Suppliers WHERE SupplierId = 31;
-- Q3. Insert a new order for customer Alfreds Futterkiste handled by employee 1.

INSERT INTO Orders (OrderID, CustomerID, EmployeeID, OrderDate, ShipperID)
VALUES (
	10445,
    (SELECT CustomerID FROM Customers WHERE CustomerName = 'Alfreds Futterkiste'),
    1,
    CURDATE(),
    3
);

select * from orders where OrderID = 10445;


-- UPDATE-- Q4. Update the country of customer 'Around the Horn' to 'Sweden'.
UPDATE Customers
Set Country = "Sweden"
WHERE CustomerName = "Around the Horn" And CustomerID = 4;
Select CustomerID, CustomerName, City, Country From Customers where CustomerID = 4;

-- Q5. Increase the price of all products in the Dairy Products category by 100%.
UPDATE Products
Set Price = Price * 2
WHERE CategoryID = (
	SELECT CategoryID
    FROM Categories
    WHERE CategoryName = 'Dariy Products'
);

SELECT ProductID, ProductName, Price
FROM Products
WHERE CAtegoryID = 4;

-- DELETE

-- Q6. Delete the category 'Electronics'.
SET SQL_SAFE_UPDATES = 0;
DELETE FROM Categories
WHERE CategoryName = 'Electronics';




-- Q7. Delete orders for CustomerID = 69.
SELECT CustomerID, CustomerName, City, Country
From Customers where CustomerID = 69;

Select o.OrderId, o.OrderDate, COUNT(od.OrderDetailID) AS DetailRows
FROM Orders o 
JOIN OrderDetails od ON od.OrderID = o.OrderID
Where o.CustomerID = 69
Group BY o.OrderID, o.OrderDate;

delete od FROM OrderDetails od 
JOIN ORDERS o on od.OrderID = o.OrderID
WHERE o.CustomerID = 69;

DELETE FROM Orders where CustomerID = 69;

DELETE FROM Customers where CustomerID = 69;



