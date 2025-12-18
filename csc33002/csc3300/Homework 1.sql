CREATE TABLE tblInstructor(
	FirstName VARCHAR(25),
    LastName VARCHAR(35),
    InstructorEmail VARCHAR(55),
    InstructorID VARCHAR(25),
    PRIMARY KEY(Instructorid)
);
INSERT INTO tblInstructor VALUES('Ben','Burchfield','BurchField@tntech.edu',"T00345711"); #dev ops csc 2510
INSERT INTO tblInstructor VALUES('Cristina','Randal','Randal@tntech.edu',"T00345329");#design of alf 2400 csc
INSERT INTO tblInstructor VALUES('Prantar','Gnosh','Gnosh@tntech.edu',"T00123411"); #design of alg
INSERT INTO tblInstructor VALUES('Paul','Tinker','Tinker@tntech.edu',"T00309141"); #devops
INSERT INTO tblInstructor VALUES('Brandon','Vandergriff','Vandergriff@tntech.edu',"T00345094"); #1300
INSERT INTO tblInstructor VALUES('April','Crockett','Crockett@tntech.edu',"T00945711");


CREATE TABLE tblCourses (
	CourseCRN VARCHAR(10),
    CourseDepartment VARCHAR(5),
    CourseNumber INT,
    MaxCapacity INT,
    Instructor VARCHAR(25),
	PRIMARY KEY(CourseCRN),
	FOREIGN KEY (Instructor) REFERENCES tblInstructor(InstructorID)
);

INSERT INTO tblCourses VALUES('10740','CSC','1300','90','T00345094');
INSERT INTO tblCourses VALUES('80756','CSC','2400','40','T00123411');
INSERT INTO tblCourses VALUES('10693','CSC','2510','40','T00345711');

UPDATE tblCourses SET CourseDepartment='DS' WHERE CourseDepartment='CSC';

SELECT CourseCRN, CourseDepartment, FirstName, LastName
FROM tblCourses
LEFT JOIN tblInstructor on tblInstructor.InstructorID = tblCourses.Instructor;

DELETE FROM tblcourses WHERE Instructor IN (SELECT InstructorID FROM tblInstructor WHERE LastName = 'Burchfield');
DELETE FROM tblinstructor WHERE lastname='Burchfield';

#---------------------------------------------------------------------------
/* 
I decided to create only one table for this scenario to store
the most simple values from the instruction. Technically i could look
a layer deeper and create a table for the tickets themselves to store values
like date writte, payment amount, payment due date, etc. but the instructions only say to store
the amount of tickets recieved so I do not want over complicate the meaning of the instructions. The only thing 
i added that the instructions did not specify is the student ID or T# as it makes a good primary key.a

*/

CREATE TABLE tblTickets(
	StudentTNumber VARCHAR(10),
    StudentEmail VARCHAR(60),
    FirstName VARCHAR(25),
    LastName VARCHAR(35),
    NumTickets int,
    PRIMARY KEY(StudentTNumber)
);


INSERT INTO tblTickets VALUES('T00467366','lgspellmey42@tntech.edu','Levi','Spellmeyer',1);


update tblTickets set NumTickets='2' where StudentTNumber='T00467366';

update tblTickets set NumTickets='0';
