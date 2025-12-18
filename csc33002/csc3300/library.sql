/* 
pATREON:First NAMe, LASENAME, LIBARY CARD number, PHHONE NUMBER
items:description, monitary value, category, 
category:description, checkout period, 
transacitons:who checked it out, what they checkd out, when checked out, when it is due back
*/
CREATE TABLE tblCategory(
	CategoryName VARCHAR(20),
    Description VARCHAR(250),
    CheckoutPeriod int,
    Primary KEY(CategoryName)
);
Select * from tblCategory;
Insert into tblCategory values('DVDs','Digital something something','7');
Insert into tblCategory values('Laptops','No description needed','14');
Insert into tblCategory values('Books','pages','21');


CREATE TABLE tblItems(
	ItemID int,
	ItemName VARCHAR(25),
	Description VARCHAR(100),
    MonetaryValue float,
    Category VARCHAR(20),
    PRIMARY KEY(ItemID),
    Foreign Key(Category) REFERENCES tblCategory(CategoryName)
 );
 Select * from tblItems;
Insert into tblItems VALUES ('12345','Asus laptop','its a laptop','1000','Laptops');
Insert into tblItems VALUES ('23456','Harry Potter','ITs a movie','10.50','DVDs');
Insert into tblItems VALUES ('34567','Percy Jackson','It is a book','12.35','Books');
 
CREATE TABLE tblPatron(
	CardNumber int,
    FirstName VARCHAR (25),
    lastname VARCHAR (35),
    PhoneNumber VARCHAR(11),
    PRIMARY KEY (CardNumber)
);
Select * from tblPatron;
INSERT INTO tblPatron VALUES('9876','Levi','Spellmeyer','615-');
INSERT INTO tblPatron VALUES('8765','Theo','Malloy','931-');
INSERT INTO tblPatron VALUES('7654','Hursha','Kondee','615-');

#yyyy-mm-dd is the input for datetime  HH:MM:SS for 

CREATE TABLE tblTransactions(
	TransactionID int,
	DateCheckedOut DateTime,
    TurnInDate DateTime,
    CardNumber int,
    ItemID int,
    Primary key(TransactionID),
    FOREIGN KEY(CardNumber) references tblPatron,
	FOREIGN KEY(ItemID) REFERENCES tblItems
);
Insert Into tblTransactions values ('1','','','','');


