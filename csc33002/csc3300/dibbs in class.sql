CREATE TABLE tblUsers(
	UserID VARCHAR(50) NOT NULL,
    Email VARCHAR(250) NOT NULL,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Active BOOL,
    PRIMARY KEY(UserID)
);
ALTER TABLE tblUsers ADD COLUMN Password VARCHAR(250);
DESCRIBE tblUsers;
select * from tblUsers;

CREATE TABLE tblSessions(
	SessionID VARCHAR(59) NOT NULL,
    SessionDuration DATETIME NOT NULL,
    Email VARCHAR(250) NOT NULL,
    PRIMARY KEY(SessionID)
);
SELECT * FROM tblSessions;
SELECT COUNT(*) FROM tblusers WHERE upper(Email)=upper('myEmail.com') and upper(Password)=upper('good_pass');

CREATE TABLE tblClassrooms(
	ClassroomID INT AUTO_INCREMENT,
    RoomNumber VARCHAR(10) UNIQUE NOT NULL,
    Capacity INT NOT NULL,
    Equipment VARCHAR(500) NULL,
    Active BOOL DEFAULT TRUE,
    PRIMARY KEY (ClassroomID)
);
CREATE TABLE tblReservations(
	ReservationID INT AUTO_INCREMENT,
    ClassroomID INT NOT NULL,
    UserID VARCHAR(50) NOT NULL,
    SartDateTime  DATETIME NOT NULL,
    EndDateTime DATETIME NOT NULL,
    PRIMARY KEY (ReservationID),
    FOREIGN KEY (ClassroomID) REFERENCES tblClassrooms(ClassroomID),
    FOREIGN KEY (UserID) REFERENCES tblUsers(UserID)
);

INSERT into tblClassrooms (RoomNumber, Capacity, Equipment) VALUES ('BRUN110',30,'ProJector,WhiteBoard');
INSERT into tblClassrooms (RoomNumber, Capacity, Equipment, Active) VALUES ();
INSERT into tblClassrooms (RoomNumber, Capacity, Equipment, Active) VALUES ();
INSERT into tblClassrooms (RoomNumber, Capacity, Equipment, Active) VALUES ();
INSERT into tblClassrooms (RoomNumber, Capacity, Equipment, Active) VALUES ();
select * from tblClassrooms;
drop table tblclassrooms; 
drop table tblReservations;
