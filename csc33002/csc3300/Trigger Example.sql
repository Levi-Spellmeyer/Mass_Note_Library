CREATE TABLE tblEmployeeSalary(
	employee_id varchar(15),
	first_name varchar(20),
	last_name varchar(35),
	occupation varchar(35),
	salary int,
    primary key (employee_id)
);
CREATE TABLE tblEmployeeDemographics(
	employee_id varchar(15),
	first_name varchar(20),
	last_name varchar(35),
	age int,
	gender varchar (10),
	birth_date date,
    PRIMARY KEY (employee_id)
);
DELIMITER $$
CREATE TRIGGER employee_insert
	AFTER INSERT ON tblEmployeeSalary
    FOR EACH ROW
BEGIN
	INSERT INTO tblEmployeeDemographics (employee_id, first_name, last_name)
    VALUES (NEW.employee_id, NEW.first_name, NEW.last_name);
END $$
DELIMITER ;

DELIMITER $$
CREATE TRIGGER employee_remove
	AFTER DELETE ON tblEmployeeSalary
    FOR EACH ROW
BEGIN
	DELETE FROM tblEmployeeDemographics WHERE employee_id = OLD.employee_id;
END $$
DELIMITER ;





