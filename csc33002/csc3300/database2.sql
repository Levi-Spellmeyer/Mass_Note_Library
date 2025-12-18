CREATE TABLE tblTasks(
	TaskID VARCHAR(32),
    Description VARCHAR(4000),
    StatusID VARCHAR(32),
    LocationID VARCHAR(32),
    CategoryID VARCHAR(32),
    PriorityID	INT,
    DueDateTime DATETIME,
    LastEditDateTime DATETIME,
    DateTimeCompleted DATETIME,
    PRIMARY KEY (TaskID)
);
DROP TABLE tblTasks;
DESCRIBE tblTasks;

SELECT * FROM tbltasks;