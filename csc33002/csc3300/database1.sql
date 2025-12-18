CREATE TABLE tblUsers (
	Email VARCHAR(320),
	FirstName VARCHAR(25),
    LastName VARCHAR(35),
    Password VARCHAR(250),
    Primary KEY (Email)
);
Select * from tblusers WHERE FirstName like 'Ba%';

INSERT INTO tblusers VALUES ('bsimpson@springfieldelementart','Bart','SImpson','eatmyshorts');
INSERT INTO tblusers VALUES ('lgspellmey@tntech.edu','Levi','Spellmeyer','somethingsomething');
INSERT INTO tblusers VALUES ('simpson@springfieldelementart','Bart','SImpson','eatmyshorts');
INSERT INTO tblusers VALUES ('lsimpson@springfieldelementart','Barter','Simpsen','eatmyshirts');
DELETE FROM tblusers Where FirstName like 'Ba%';
update tblusers set Password='keepyourfingeroffmybutterfinger' WHERE Email='bsimpson@springfieldelementart';
SELECT * from tblCharacters;
DESCRIBE tblCharacters;
DROP TABLE tblCharacters; 
select * from tblCharacters;
INSERT INTO tblCharacters (CharacterID,Firstname,Lastname) Values ('abc123','sterlingg','archer');
insert into tblCharacters (FirstName,LastName,ShowTitle,CharacterID) Values ('Bart','simpson','THE simpsons','abcd433');

DELETE from tblCharacters where FirstName='Bart';
Update tblCharacters set ShowTitle='Archer' where FirstName='sterlingg';
update tblCharacters set FirstName='Lana', LastName='Kane' where CharacterID='abc123';

Drop TABLE tblCharacters;
CREATE TABLE tblCharacters(
	CharacterID VARCHAR(50),
    FirstName VARCHAR(25),
    LastName VARCHAR(35),
    ShowTitile VARCHAR(100),
    PRIMARY KEY (CharacterID)
);
INSERT INTO tblCharacters Values ('abc123','Bart','Simpson','The Simpsons');
INSERT INTO tblCharacters Values ('abc124','Han','Solo','Star wars');
INSERT INTO tblCharacters Values ('abc125','Gumball','Waterson','The Amazing world of gumball');
INSERT INTO tblCharacters Values ('abc126','Dexter','morgan','Dexter');
Select * from tblCharacters;
drop table tblCharacters;
SELECT FirstName, lastname from tblcharacters;

CREATE TABLE tblShows(
	ShowID varchar(25), 
    ShowTitle varchar(250),
    StartYear INT,
    PRIMARY KEY (ShowID)
);
CREATE table tblcharacters (
	CharacterID varchar(25),
    FirstName varchar(25),
    LastName varchar(35),
    ShowID varchar(25),
    PRIMARY KEY (CharacterID),
    FOREIGN KEY (ShowID) REFERENCES tblShows(ShowID)
);
INSERT into tblShows VALUES ('Tnmnt','Teenage mutant ninja turtules',1987);
INSERT into tblShows VALUES ('TSimp1','The Simpsons','1989');
INSERT into tblShows VALUES ('Fut1','Futurama',True);

Select * from tblShows;
update tblShows set StartYear = 1999 where showID = 'Fut1';
Insert into tblCharacters values('Mike87','Michalangelo','Turtle','Tnmnt');
Insert into tblCharacters values('Leo87','Leonardo','Turtle','Tnmnt');
Insert into tblCharacters values('Bend99','Bender','Rodriguez','Fut1');

SELECT * FROM tblCharacters right JOIN tblShows ON tblcharacters.ShowID = tblShows.ShowID;
select * from tblShows left join tblCharacters on tblShows.showID = tblCharacters.ShowID where tblShows.ShowID = 'TSimp1';

Create table tblArtists(
	ArtistID varchar(32),
    Name varchar(100),
    Genre varchar(32),
    PRIMARY KEY(ArtistID)    
);
Create table tblGenre(
	GenreID varchar(32),
    GenreDescription varchar(50),
    Primary key(GenreID)
);
create table tblALbum(
	AlbumID varchar(32),
    AlbumName varchar(100),
	PrimaryArtist varchar(32),
    PrimartGenre varchar(32),
    Primary Key(AlbumID),
    foreign key (PrimaryArtist) references tblArtits(ArtistID),
    foreign key (Genre) References tblGenres(GenreID)
);

#-------------------------------------------------- order by statements
select * from tblcharacters where LastName='turtle' order by LastName;  #desc or asc
insert into tblCharacters values('SPL01', 'Splinter','Turdle','Tnmnt');

Select * from tblcharacters where LastName like 'tur%' order by LastName;
Select * from tblcharacters where Firstname like '%l%' or FirstName like '%e%' order by FirstName;

Select * from tblcharacters where Firstname like '%l%' or FirstName like '%e%' or lastName='Turtle' order by FirstName;

Select * from tblcharacters where (Firstname like '%l%' or FirstName like '%e%') and lastname='Turtle';
#Select count(*) as 'Number of characters'

#----------------------------------------------------------------

Create table tblOrderItems(
	Qty int,
    Description varchar(50),
    Price Decimal(5,2) #5 characters 2 decimals
);
Select * from tblOrderItems;

Insert into tblOrderItems values(1, 'Chilli dog', 2.19);
Insert into tblOrderItems values(3,'Chicago dog',2.63);
Insert into tblOrderItems values(14,'Origional dog',4.99);
Insert into tblOrderItems values(6,'Hot link',4.00);
Insert into tblOrderItems values(1,'Gator dog',10.50);
Insert into tblOrderItems values(13,'Origional dog',4.99);

Select Qty, Price from tblOrderItems;
Select (Qty * Price) AS 'Total Price' from tblOrderItems Where description = 'Chilli dog';

Select *, (Qty * Price) TotalPrice from tblOrderItems;


select * from tblOrderItems where Description like '%origional%';
select SUM(Qty) from tblOrderItems where Description like '%origional%';
select SUM(Description) from tblOrderItems where Description like '%origional%';

Update tblOrderItems set Description='Good Burger Dogs' where Description like 'Origional%';
select * from tblOrderItems;
update tblOrderItems set Price='5.25' where Description ='Hot Link';

select Description, Price, (Price * .9) as 'TTU price' from tblOrderItems;
Select * from tblOrderItems where (Price * Qty) > 8;

Select Distinct(Upper(Description)) from tblOrderItems where Price > 4 order by Description;
Select Distinct Description, price from tblOrderItems Where Price > 4;

delete from tblOrderItems where Description like '%link%';
select distinct * from tblOrderItems;

select description, sum(Qty) as Testing From tblOrderItems
Group by Description having sum(Qty) > 10;					# having vs where only difference is having is used for group by statements


create table tblParts(
	PartID VARCHAR(32),
	Description VARCHAR(100),
    Quantity int,
    CarID VArchar(32),
    PRIMARY KEY (PartID),
    Foreign key (CarID) references tblCars(CarID)
);
CREATE TABLE tblCars(
	CarID VARCHAR(32),
    Make VARCHAR(25),
    Model VARCHAR(25),
    Year INT,
    PRIMARY KEY(CarID)
);
insert into tblCars values('D1','Dodge','Charger', 2014);
insert into tblCars values('F1','Ford','Ranger',2000);
insert into tblCars values('V1','Volkswagon','Beetle',2014);
Select * from tblCars;

insert into tblParts values ('Start01','Starter',12,'D1');
insert into tblParts values ('valve01','valve',2,'D1');
insert into tblParts values ('hood09','hood',7,'D1');
insert into tblParts values ('Start02','Starter',25,'F1');
insert into tblParts values ('Tire','Starter',18,'F1');
insert into tblParts values ('Nit007','Nitrous',2,'F1');
insert into tblParts values ('E1','Emblem',3,'V1');
insert into tblParts values ('Rack02','Roof Rack',5,'V1');
insert into tblParts values ('W8','Back window',4,'V1');

select * from tblParts where Quantity < 10;
select Description, sum(Quantity) as 'In Inventory' from tblParts group by Description; 
Select Quantity, Description, Make, Model, Year from tblParts left join tblCars on tblParts.CarID = tblCars.CarID;

Select Count(Distinct(Make)) from tblCars;

Select Count(*) as Entries from tblParts;

Select Sum(Quantity) as 'Total Starters' From tblParts where Description = 'Starter';
Select sum(Quantity) From tblParts group by Description having Description = 'Starter' or Description = 'Hood';

update tblParts set Quantity=3 where Description='Starter';
select * from tblParts;
Select Distinct(upper(Description)) as 'oops caps' from tblParts;

Select tblParts.* from tblParts left join tblCars on tblParts.CarID = tblCars.CarID where Make='Dodge';
Select * from tblParts where CarID IN (Select CarID from tblCars Where Make='Dodge');
Select * from tblCars where Make in ('Dodge','Ford');
Select * from tblCars where Make like '%y%';
#-------------------------------------------------------------------------------
Create table tblChicken(
	ChickenID int NOT NULL auto_increment,
    Name Varchar(25),
	Primary Key(ChickenID)
);
ALTER TABLE tblChicken auto_increment=100;
INSERT INTO tblChicken (Name) VALUES('Robert');
Select * from tblChicken;
Delete From tblChicken where Name='Bob';
#-------------------------------------------------------------------------------
