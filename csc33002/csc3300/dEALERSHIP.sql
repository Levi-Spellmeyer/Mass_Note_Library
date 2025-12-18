CREATE TABLE tblMake (
	MakeID VARCHAR(32),
	Description VARCHAR(50),
    Active BOOLEAN
);
ALTER TABLE tblMake ADD PRIMARY KEY(MakeID);
DESCRIBE tblMake;

CREATE TABLE tblModel(
	ModelID VARCHAR(32),
    Description VARCHAR(50),
	Status BOOLEAN,
    PRIMARY KEY (ModelID)    
);
DESCRIBE tblModel;


INSERT INTO tblVehicle VALUES ('ABCD1234','i334587','TOYCOM','371214',FALSE,2014);
INSERT INTO tblVehicle VALUES ('newkey','D4782632','DodgeChar','379244',False,2010);
INSERT INTO tblVehicle VALUES ('alsoanewkey','F2343423','FordTruck','312345',TRUE,2011);

INSERT INTO tblMake VALUES ('i334587','Toyota',TRUE);
INSERT INTO tblMake VALUES ('D4782632','Dodge',TRUE);
INSERT INTO tblMake VALUES ('F2343423','Ford',TRUE);

INSERT INTO tblModel VALUES ('TOYCOM','CAMRY',TRUE);
INSERT INTO tblModel VALUES ('DodgeChar','Charger',False);
INSERT INTO tblModel VALUES ('FordTruck','F-150',TRUE);


SELECT VIN, tblMake.Description AS Make, tblModel.Description AS Model, Mileage, year 
From tblVehicle 
LEFT JOIN tblMake ON tblVehicle.Make = tblMake.MakeID 
LEFT JOIN tblModel ON tblVehicle.Model = tblModel.ModelID;


CREATE TABLE tblVehicle(
	VIN VARCHAR(17),
    Make VARCHAR(32),
    Model VARCHAR(32),
    Mileage INT,
    New BOOLEAN,
    Year INT,
    PRIMARY KEY(VIN),
    FOREIGN KEY (Make) REFERENCES tblMake(MakeID),
	FOREIGN KEY (Model) REFERENCES tblModel(ModelID)
);


