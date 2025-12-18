CREATE TABLE tblCustomerData(
	CustomerID VARCHAR(12),
    FirstName VARCHAR(25),
    LastName VARCHAR(35),
    PhoneNumber VARCHAR(7),
    PrimaryAddressID VARCHAR(85),
    OtherAddressID VARCHAR(85),
	PRIMARY KEY(CustomerID),
    FOREIGN KEY(PrimaryAddressID) REFERENCES tblAddress(AddressID),
	FOREIGN KEY(OtherAddressID) REFERENCES tblAddress(AddressID)
);
INSERT INTO tblAddress VALUES('A13579', '10 E Broad Street', 'Broad Street', 'TN', '38506', '931', 'Cookeville');
INSERT INTO tblCustomerData VALUES('C12345', 'Peter', 'Griffin', '5262125', 'A13579', 'A13579');
CREATE TABLE tblAddress(
	AddressID VARCHAR(85),
    Address VARCHAR(85),
	StreetName VARCHAR(85),
    State VARCHAR(30),
    ZipCode VARCHAR(5),
    AreaCode VARCHAR(3),
    City VARCHAR(25),
    PRIMARY KEY(AddressID)
);
CREATE TABLE tblOrderData(
	OrderNum INT,
    OrderedBy VARCHAR(25),
    OrderItem VARCHAR(20),
    Quantity INT,
    OrderDateTime DATETIME,
    Indicator BOOLEAN,
    PRIMARY KEY(OrderNum),
    FOREIGN KEY(OrderItem) REFERENCES tblItemData(ItemID)
);
CREATE TABLE tblItemData(
	ItemID VARCHAR(20),
	Description VARCHAR(100),
    Price FLOAT,
    PRIMARY KEY(ItemID)
);
INSERT INTO tblItemData VALUES('SausagePizza','Pizza with sausage on it','14.53');
INSERT INTO tblOrderData VALUES('1', 'SausagePizza', '2', '2024-09-25 02:00:00', FALSE);


UPDATE tblItemData SET Price=12.99 WHERE ItemID='SausagePizza';