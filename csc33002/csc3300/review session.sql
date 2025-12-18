# team that they play for, the state that team is in, players first name
# player last name, position, jersey number
#  States, teams, players, positions
CREATE TABLE tblSchool(
	SchoolID varchar(25),
    Name varchar(50),
    StateID varchar(25),
    Primary KEY(SchoolID),
    foreign key (StateID) REFERENCES tblStates(StateID)
);
Insert INTO tblSchool values('TnTech001', 'TN TECH', 'TN1');

CREATE TABLE tblStates(
	StateID varchar(25),
    StateName varchar(35),
    Primary Key(StateID)
);
insert into tblStates values('TN1','Tennessee');

CREATE TABLE tblPlayer(
	PlayerID varchar(25),
    FirstName varchar(25),
    LastName varchar(35),
    JerseyNum int,
    PositionID varchar(25),
    SchoolID varchar(25),
    Primary KEY(PlayerID),
    FOREIGN KEY(PositionID) references tblPositions(PositionID),
    FOREIGN KEY(SchoolID) REFERENCES tblSchool(SchoolID)
);
INSERT INTO tblPlayer VALUES('7', 'Levi', 'Spellmeyer', '37', 'QB1', 'TnTech001');

CREATE TABLE tblPositions(
	PositionID varchar(25),
    PositionName varchar(20),
    Primary KEY(PositionID)
);
insert into tblPositions values ('QB1','Quarterback');

Select StateName from tblStates left join tblSchool on tblStates.StateID=tblSchool.StateID
Right join tblPlayer on tblSchool.SchoolID=tblPlayer.SchoolID where FirstName='Levi';