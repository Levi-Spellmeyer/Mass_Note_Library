CREATE TABLE tblBooks(
	BookID INT AUTO_INCREMENT NOT NULL,
    Title VARCHAR(100),
    Author VARCHAR(50),
	Price DECIMAL(5,2),
    Stock INT,
    PRIMARY KEY(BookID)
);
CREATE TABLE tblCustomers(
	CustomerID INT AUTO_INCREMENT NOT NULL,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    RegistrationDate DATE,
    PRIMARY KEY(CustomerID)
);
drop table tblCu
CREATE TABLE tblOrders(
	OrderID INT AUTO_INCREMENT NOT NULL,
	CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(8,2),
	PRIMARY KEY(OrderID),
    FOREIGN KEY(CustomerID) REFERENCES tblCustomers(CustomerID)
		ON DELETE CASCADE
);
drop table tblorderdetails;
CREATE TABLE tblOrderDetails(
	OrderDetailsID INT AUTO_INCREMENT NOT NULL,
    OrderID INT,
    BookID INT,
    Qty INT,
    UnitPrice DECIMAL(5,2),
	PRIMARY KEY(OrderDetailsID),
	FOREIGN KEY(OrderID) REFERENCES tblOrders(OrderID)
		ON DELETE CASCADE,
	FOREIGN KEY(BookID) REFERENCES tblBooks(BookID)
		ON DELETE CASCADE
);

INSERT INTO tblBooks (Title, Author, Price, Stock) VALUES('Percy Jackson','Rick Riordon',12.50,2);
INSERT INTO tblBooks (Title, Author, Price, Stock) VALUES('The Innocent Man', 'John Grisham',19.75,10);
INSERT INTO tblBooks (Title, Author, Price, Stock) VALUES('Rougue Lawyer','John Grisham',15.34,8);
INSERT INTO tblBooks (Title, Author, Price, Stock) VALUES('Moby Dick','Herman Melville',20.00,1);
INSERT INTO tblBooks (Title, Author, Price, Stock) VALUES('Project Unlonely','Jeremy Nobel',15.00,12);

INSERT INTO tblCustomers (FirstName, LastName, Email, RegistrationDate) VALUES('Levi','Spellmeyer','LSpellmeyer@gmail.com', '2020-04-15');
INSERT INTO tblCustomers (FirstName, LastName, Email, RegistrationDate) VALUES('Hursha','Kondee','HKondee@gmail.com', '2012-06-01');
INSERT INTO tblCustomers (FirstName, LastName, Email, RegistrationDate) VALUES('Theo','Malloy','TMalloy@gmail.com', '2016-12-12');

INSERT INTO tblOrders (CustomerID, OrderDate, TotalAmount) VALUES(1,'2024-08-10',(12.50 * 1));
INSERT INTO tblOrders (CustomerID, OrderDate, TotalAmount) VALUES(1,'2024-01-19',(19.75 * 2));
INSERT INTO tblOrders (CustomerID, OrderDate, TotalAmount) VALUES(2,'2024-10-08',(15.00 * 2));
INSERT INTO tblOrders (CustomerID, OrderDate, TotalAmount) VALUES(2,'2024-10-01',(15.34 * 1));
INSERT INTO tblOrders (CustomerID, OrderDate, TotalAmount) VALUES(3,'2024-09-20',(15.34 * 2));
INSERT INTO tblOrders (CustomerID, OrderDate, TotalAmount) VALUES(3,'2024-10-07',(12.50 * 1));
# remember that currdate() enters date as a valule

INSERT INTO tblOrderDetails (OrderID, BookID, Qty, UnitPrice) VALUES(1,1,1,12.50);
INSERT INTO tblOrderDetails (OrderID, BookID, Qty, UnitPrice) VALUES(2,2,2,19.75);
INSERT INTO tblOrderDetails (OrderID, BookID, Qty, UnitPrice) VALUES(3,5,1,15.00);
INSERT INTO tblOrderDetails (OrderID, BookID, Qty, UnitPrice) VALUES(4,3,1,15.34);
INSERT INTO tblOrderDetails (OrderID, BookID, Qty, UnitPrice) VALUES(5,3,2,15.34);
INSERT INTO tblOrderDetails (OrderID, BookID, Qty, UnitPrice) VALUES(6,1,1,12.50);

SELECT FirstName, LastName, RegistrationDate FROM tblCustomers;

SELECT CONCAT(FirstName, ' ', LastName) AS FullName, OrderDate, TotalAmount FROM tblOrders INNER JOIN tblCustomers ON tblOrders.CustomerID=tblCustomers.CustomerID;

SELECT FirstName, LastName, SUM(TotalAmount) AS 'Total Amount' FROM tblOrders LEFT JOIN tblCustomers ON tblOrders.CustomerID=tblCustomers.CustomerID GROUP BY tblOrders.CustomerID;

SELECT Title, Price as 'Price' FROM tblBooks ORDER BY Price DESC;

SELECT COUNT(DISTINCT(CustomerID)) as 'Unique Customers' FROM tblOrders;

SELECT Title FROM tblBooks WHERE NOT EXISTS ( Select * FROM tblorderdetails WHERE tblBooks.BookID=tblOrderDetails.BookID);

UPDATE tblBooks SET Price=(Price * 1.10) WHERE Title='Moby Dick';

DELETE FROM tblCustomers WHERE CustomerID=2;  

SELECT concat(FirstName, " ", LastName) AS FullName, SUM(TotalAmount) AS Total FROM tblCustomers RIGHT JOIN tblOrders ON tblCustomers.CustomerID=tblOrders.CustomerID GROUP BY tblcustomers.CustomerID ORDER BY Total DESC LIMIT 3;

#in class stuff below
SELECT FirstName, LastName FROM tblCustomers RIGHT JOIN tblOrders ON tblCustomers.CustomerID=tblOrders.CustomerID GROUP BY tblOrders.CustomerID ORDER BY SUM(TotalAmount) DESC LIMIT 3;





SELECT CONCAT(tblCustomers.FirstName, ' ' ,tblCustomers.LastName) AS FullName, tblOrders.OrderDate, tblOrders.TotalAmount FROM tblOrders INNER JOIN tblCustomers ON tblOrders.CustomerID = tblCustomers.CustomerID;

SELECT tblBooks.Title FROM tblBooks WHERE tblBooks.BookID NOT IN (SELECT DISTINCT(BookID) FROM tblOrderDetails);

SELECT CONCAT(tblCustomers.FirstName, ' ' ,tblCustomers.LastName) AS FullName, SUM(tblOrders.TotalAmount) AS TotalSpent FROM tblOrders INNER JOIN tblCustomers ON tblOrders.CustomerID = tblCustomers.CustomerID GROUP BY tblCustomers.CustomerID ORDER BY tblCustomers.LastName DESC;

UPDATE tblBooks SET Price = (Price *1.1) WHERE BookID = 3;

SELECT tblCustomers.FirstName, tblCustomers.LastName FROM tblCustomers JOIN tblOrders ON tblCustomers.CustomerID = tblOrders.CustomerID GROUP BY tblOrders.CustomerID Order BY SUM(TotalAmount) DESC LIMIT 3;