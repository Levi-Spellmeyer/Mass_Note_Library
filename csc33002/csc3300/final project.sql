CREATE TABLE tblSchools(
	SchoolID VARCHAR(50) NOT NULL,
    Name VARCHAR(200) NOT NULL,
    City VARCHAR(50) NOT NULL,
    State VARCHAR(2) NOT NULL,
    Domain VARCHAR(200),
    Status BOOL NOT NULL,
    
    PRIMARY KEY(SchoolID)
);
select * from tblschools;
INSERT INTO tblSchools VALUES ('T001','Tennessee Tech','Cookeville','TN','www.tntech.edu','1');
INSERT INTO tblSchools VALUES ('M001','Middle Tennessee State University','Murfreesboro','TN','www.MTSU.edu','1');
INSERT INTO tblSchools VALUES ('T001?','Fake School does not exist','Nowhere','KY','www.random.edu','0');



CREATE TABLE tblFaculty(
	FacultyID VARCHAR(50) NOT NULL,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Salutation VARCHAR(5),
    Email VARCHAR(254) NOT NULL,
    Username VARCHAR(100) NOT NULL,
    Password VARCHAR(50) NOT NULL,
    PhoneNumber VARCHAR(15),
    ProfilePic VARCHAR(500),
    SchoolID VARCHAR(50) NOT NULL,

	PRIMARY KEY (FacultyID),
    FOREIGN KEY (SchoolID) REFERENCES tblSchools(SchoolID)
);
select * from tblFaculty;


CREATE TABLE tblSessions(
	SessionID VARCHAR(36),
    FacultyID VARCHAR(50),
    
    PRIMARY KEY (SessionID),
	FOREIGN KEY (FacultyID) REFERENCES tblFaculty(FacultyID)
);
select * from tblSessions;

CREATE TABLE tblHours(
	OHourID VARCHAR(25),
    DayID INT NOT NULL,
    FacultyID VARCHAR(50) NOT NULL,
    StartTime TIME NOT NULL,
    EndTime TIME NOT NULL,
    
    PRIMARY KEY (FacultyID),
    FOREIGN KEY (DayID) REFERENCES tblDaysOfWeek (DayID),
    FOREIGN KEY (FacultyID) REFERENCES tblFaculty(FacultyID)
);
SELECT StartTime, EndTime, Day FROM tblHours 
LEFT JOIN tblDaysOfWeek ON tblHours.DayID = tblDaysOfWeek.DayID WHERE FacultyID = "F002";
Select * from tblHours;
SELECT * FROM tblHours WHERE tblHours.DayID=4 AND tblHours.FacultyID='F002';
Update tblHours SET StartTime ='12:00:00', EndTime ='01:00:00' WHERE tblHours.OHourID=2;
drop table tblHours;
insert into tblHours (DayID,FacultyID,StartTime,EndTime) Values (4,'F002','12:00:00','1:00:00'),(4,'F002','3:50:00','5:00:00');


CREATE TABLE tblDaysOfWeek(
	DayID INT NOT NULL,
    Day VARCHAR(15) NOT NULL,
	PRIMARY KEY (DayID)
);
INSERT INTO tblDaysOfWeek VALUES (1,'Monday');
INSERT INTO tblDaysOfWeek VALUES (2,'Tuesday');
INSERT INTO tblDaysOfWeek VALUES (3,'Wednesday');
INSERT INTO tblDaysOfWeek VALUES (4,'Thursday');
INSERT INTO tblDaysOfWeek VALUES (5,'Friday');
drop table tblHours;
select * from tblHours;


CREATE TABLE tblNotes(
	NoteID VARCHAR(25),
    StudentEmail VARCHAR(254) NOT NULL,
    Contents VARCHAR(500) NOT NULL,
    FacultyID VARCHAR(50) NOT NULL,
    StatusID INT NOT NULL,
    
    PRIMARY KEY (NoteID),
    FOREIGN KEY (StatusID) REFERENCES tblNoteStatus(StatusID),
    FOREIGN KEY (FacultyID) REFERENCES tblFaculty(FacultyID)
);
Select * from tblNotes;
select StudentEmail,Contents,StatusName as Status from tblNotes left join tblnotestatus on tblNotes.StatusID = tblNotestatus.StatusID where FacultyID='F001';
Select * from tblNotes WHERE FacultyID = 'F001';


CREATE TABLE tblNoteStatus(
	StatusID INT AUTO_INCREMENT,
    StatusName varchar(20),
    
    PRIMARY KEY (StatusID)
 );
select * from tblnotestatus;
INSERT INTO tblNoteStatus (StatusName) VALUES ('Unread');
INSERT INTO tblNoteStatus (StatusName) VALUES ('Read');
INSERT INTO tblNoteStatus (StatusName) VALUES ('Follow-Up');
INSERT INTO tblNoteStatus (StatusName) VALUES ('Archived');