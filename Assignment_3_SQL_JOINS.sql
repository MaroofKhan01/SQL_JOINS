/* Note : Create the following dummy tables in MySQL Workbench using CREATE FUNCTION-
   1.Customers
   2.Orders
   3.Payments
   4.Employees
*/
CREATE DATABASE Companey_Data;
 
USE Companey_Data; 
 
CREATE TABLE Customers(
CustomerID INT AUTO_INCREMENT PRIMARY KEY,
CustomerName VARCHAR(50),
City VARCHAR(20)
);

INSERT INTO Customers (CustomerName, City)
                      VALUES('John Smith', 'NewYork'),
							('Mary Johnson', 'Chicago'),
                            ('Peter Adams', 'Los Angeles'),
                            ('Nancy Miller', 'Houston'),
                            ('Robert White', 'Miami');
SELECT * FROM Customers; # To see table Customers 
						
CREATE TABLE Orders
                   ( 
                    OrderID INT PRIMARY KEY,
				    CustomerID INT, 
                    OrderDate DATE,
                    Amount INT,
                    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
                    );
                    
INSERT INTO Orders
				  VALUES(101, 1, '2024-10-01', 250),
						(102, 2, '2024-10-05', 300),
						(103, 1, '2024-10-07', 150),
						(104, 3, '2024-10-10', 450),
						(105, 5, '2024-10-12', 400);              
SELECT * FROM Orders; # To see table orders

CREATE TABLE Payments
                    (
                    PaymentID VARCHAR(50) PRIMARY KEY,
                    CustomerID INT,
                    PaymentDate DATE,
                    Amount INT
                    );
                    
INSERT INTO Payments 
			VALUES('P001', 1, '2024-10-02', 250),
                  ('P002', 2, '2024-10-06', 300),
				  ('P003', 3, '2024-10-11', 450),
				  ('P004', 4, '2024-10-15', 200);
SELECT * FROM Payments ; # To see table Payments                  
   
   
CREATE TABLE Employees (EmployeeID INT AUTO_INCREMENT PRIMARY KEY,
                        EmployeeName VARCHAR(20),
                        ManagerID INT);   
                        
INSERT INTO Employees (EmployeeName, ManagerID)
               VALUES('Alex Green', NULL),
                     ('Brian Lee', 1),
                     ('Carol Ray', 1),
                     ('David Kim', 2),
                     ('Eva Smith', 2);
SELECT * FROM Employees ; # To see table Payments                     
   

# Question 1. Retrieve all customers who have placed at least one order.

SELECT DISTINCT Customers.CustomerID,Customers.CustomerName,Customers.city
FROM Customers INNER JOIN Orders 
ON Customers.CustomerID = Orders.CustomerID;


# Question 2. Retrieve all customers and their orders, including customers who have not placed any orders.

SELECT Customers.CustomerID,Customers.CustomerName,Customers.city,
       Orders.OrderID, orders.OrderDate, Orders.Amount
FROM Customers LEFT JOIN Orders 
ON Customers.CustomerID = Orders.CustomerID;



# Question 3. Retrieve all orders and their corresponding customers, including orders placed by unknown
# customers.
 
SELECT o.OrderID, o.Orderdate, o.Amount, c.CustomerID, c.customerName, c.City
FROM Customers c 
RIGHT JOIN Orders o
ON c.CustomerID = o.CustomerID;


# Question 4. Display all customers and orders, whether matched or not.
SELECT *
FROM Customers  
FULL OUTER JOIN Orders 
ON Customers.CustomerID = Orders.CustomerID; # FULL OUTER JOIN is not supported 

# alternative 

SELECT c.CustomerID, c.CustomerName, c.City,
	   o.OrderID, o.OrderDate, o.Amount 
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID

UNION

SELECT c.CustomerID, c.CustomerName, c.City,
	   o.OrderID, o.OrderDate, o.Amount 
FROM Customers c
RIGHT JOIN Orders o
ON c.CustomerID = o.CustomerID
      

# Question 5. Find customers who have not placed any orders.

SELECT c.CustomerID, c.CustomerName, c.City
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID
WHERE O.OrderID IS NULL;

 
# Question 6. Retrieve customers who made payments but did not place any orders.

SELECT c.CustomerID, c.CustomerName, c.City
FROM Customers c
 INNER JOIN Payments p
ON c.CustomerID = p.CustomerID
LEFT JOIN Orders o
ON o.CustomerID = p.CustomerID
WHERE O.OrderID IS NULL;


# Question 7. Generate a list of all possible combinations between Customers and Orders.

SELECT *
FROM Customers c
CROSS JOIN Orders o; 


# Question 8. Show all customers along with order and payment amounts in one table.

SELECT c.CustomerID, c.CustomerName, c.City,
       o.OrderID, p.Amount 
FROM Customers c
INNER JOIN  Orders o
ON c.CustomerID = o.CustomerID
INNER JOIN Payments p
ON c.CustomerID = p.CustomerID;

# Question 9. Retrieve all customers who have both placed orders and made payments.

SELECT c.CustomerID, c.CustomerName, c.City
FROM Customers c
INNER JOIN  Orders o
ON c.CustomerID = o.CustomerID
INNER JOIN Payments p
ON c.CustomerID = p.CustomerID;