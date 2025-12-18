/* student table: tnum firstname lastname
	course: department, course num, crn */
    
CREATE TABLE tblStudent(
	TNumber VarChar(12),
    FirstName VARCHAR(25),
    LastName Varchar(35),
    Primary Key(TNumber)
);
insert into tblStudent values ('T00233','Levi', 'Spellmeyer');
insert into tblStudent values ('T00456','theo','m');
insert into tblStudent values ('T00345','ursha','K');

create table tblCourse(
	DepartmentName varchar(10),
    CourseNum int(7),
    CRN int(10),
    Primary key (CRN)
);
Insert into tblCourse values ('CS','2400','12345');
Insert into tblCourse values ('CS','2570','23456');
Insert into tblCourse values ('CS','1300','34567');

update tblCourse set DepartmentName='DS' where DepartmentName='CS';
select * from tblCourse;
Select count(*) as 'total rows' from tblCourse;
drop table tblCourse;
drop table tblStudent;