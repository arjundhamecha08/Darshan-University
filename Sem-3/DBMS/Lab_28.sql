--EMPLOYEE_LOG (LOGID, EID, OLDVALUE, NEWVALUE, FIELDNAME, OPERATIONTYPE, LOGDATE) 
--From the table EMPLOYEE perform the following queries:  
--Part – A: 
--1. Create trigger for printing message after employee record insertion. 
create trigger tr_employee_insertion
on employee
after insert
as begin
print 'Record Inserted Successfully'
end

 INSERT INTO employee VALUES
 (112,'ARJUN','DHAMECHA','STUDENT',12000.00,'Morbi','MALE',2026)

--2. Create trigger for printing message after employee record update.
create or alter trigger tr_employee_update
on employee
after update
as begin
print 'Record Updated Successfully'
end

update employee set SALARY = 0 where EID = 112

--3. Create trigger for printing message after employee record deletion.
create trigger tr_employee_deletion
on employee
after delete
as begin
print 'Record deleted Successfully'
end

delete from employee where EID = 112

--4. Create trigger for printing message after employee salary increment.
create or alter trigger tr_emp_salary_update
on employee
after update
as begin
if update(salary)
	begin
	if exists(
		select 1 from inserted i
		inner join deleted d on i.EID = d.EID
		where i.SALARY < d.SALARY
		)
		begin
			print 'Salary increment Successfully'
		end
	end
end
select * from employee

update employee set SALARY = 13600
where EID = 104

--5. Create trigger for automatically converting CITY names into uppercase during insertion. 
 create or alter trigger tr_city_uppercasse
on employee
after insert
as begin
update employee set CITY = UPPER(i.city)
from employee e inner join inserted i on i.EID = e.EID
end

insert into employee values
(112,'Arjun','Dhamecha','IT',13000,'morbi','male',2026)

--Part – B: 
--6. Create trigger for updating employee city and printing old city and new city name. 
create or alter trigger tr_update_employee_city
on employee
after update
as begin
	if update(city)
	begin
		select D.city as OLD_CITY,
				i.city as NEW_CITY
				from deleted D
				inner join inserted i 
				on i.eid = D.eid
	end
end

update employee set city = 'rajkot'
where EID = 112
--7. Create trigger for automatically setting CITY as 'RAJKOT' if no city value is entered during employee insertion. 
create or alter trigger tr_city_null_rajkot
on employee
after insert
as begin
	update employee set CITY = 'rajkot'
	from employee e inner join inserted i on i.EID = e.EID
	where i.city is null
end

insert into employee values
(113,'RAJ','PATEL','SERVER',12000,null,'MALE',2025)


--8. Create trigger for automatically adding current year in JOININGYEAR if no value is entered. 
create or alter trigger tr_current_joiningyear
on employee
after insert
as begin
	update employee set JOININGYEAR = year(getdate())
	from employee e inner join inserted i on i.EID = e.EID
	where i.JOININGYEAR is null
end

insert into employee values
(114,'RAJ','PATEL',null,12000,null,'MALE',null)
delete from employee where eid = 114

--9. Create trigger for printing employee full name after new employee insertion.
create or alter trigger tr_print_fullname
on employee
after insert
as begin
	select firstname + ' ' + lastname as fullname
	from inserted
end


--10. Create trigger for automatically assigning department as ‘GENERAL’ if DEPARTMENT value is NULL. 
 create or alter trigger tr_department_null_general
on employee
after insert
as begin
	update employee set DEPARTMENT = 'general'
	from employee e inner join inserted i on i.EID = e.EID
	where i.DEPARTMENT is null
end

--Part – C: 
--11. Create trigger for storing updated employee details such as EID, old salary, new salary, old department, new department, and update date into EMPLOYEE_UPDATE_LOG table. 
CREATE TABLE EMPLOYEE_UPDATE_LOG
(
    LOGID INT IDENTITY(1,1),
    EID INT,
    OLDSALARY INT,
    NEWSALARY INT,
    OLDDEPARTMENT VARCHAR(50),
    NEWDEPARTMENT VARCHAR(50),
    UPDATEDATE DATETIME
);

CREATE TRIGGER TR_EMPLOYEE_UPDATE_LOG
ON EMPLOYEE
AFTER UPDATE
AS
BEGIN
    INSERT INTO EMPLOYEE_UPDATE_LOG
    SELECT D.EID, D.SALARY, I.SALARY,
           D.DEPARTMENT, I.DEPARTMENT, GETDATE()
    FROM deleted D
    INNER JOIN inserted I ON D.EID = I.EID;
END;


--12. Create trigger for storing newly inserted employee details with insertion date into EMPLOYEE_INSERT_LOG table.
CREATE TABLE EMPLOYEE_INSERT_LOG
(
    LOGID INT IDENTITY(1,1),
    EID INT,
    FIRSTNAME VARCHAR(50),
    LASTNAME VARCHAR(50),
    DEPARTMENT VARCHAR(50),
    SALARY INT,
    CITY VARCHAR(50),
    GENDER VARCHAR(20),
    JOININGYEAR INT,
    INSERTDATE DATETIME
);

CREATE TRIGGER TR_EMPLOYEE_INSERT_LOG
ON EMPLOYEE
AFTER INSERT
AS
BEGIN
    INSERT INTO EMPLOYEE_INSERT_LOG
    SELECT EID, FIRSTNAME, LASTNAME, DEPARTMENT,
           SALARY, CITY, GENDER, JOININGYEAR, GETDATE()
    FROM inserted;
END;
--13. Create trigger for storing old and new FIRSTNAME values after employee name update into NAME_CHANGE_LOG table.
CREATE TABLE NAME_CHANGE_LOG
(
    LOGID INT IDENTITY(1,1),
    EID INT,
    OLDFIRSTNAME VARCHAR(50),
    NEWFIRSTNAME VARCHAR(50),
    CHANGEDATE DATETIME
);

CREATE TRIGGER TR_NAME_CHANGE
ON EMPLOYEE
AFTER UPDATE
AS
BEGIN
    IF UPDATE(FIRSTNAME)
    BEGIN
        INSERT INTO NAME_CHANGE_LOG
        SELECT D.EID, D.FIRSTNAME, I.FIRSTNAME, GETDATE()
        FROM deleted D
        INNER JOIN inserted I ON D.EID = I.EID
        WHERE D.FIRSTNAME <> I.FIRSTNAME;
    END
END;


--14. Create trigger for storing old city and new city details into CITY_UPDATE_LOG table after city update. 
CREATE TABLE CITY_UPDATE_LOG
(
    LOGID INT IDENTITY(1,1),
    EID INT,
    OLDCITY VARCHAR(50),
    NEWCITY VARCHAR(50),
    CHANGEDATE DATETIME
);

CREATE TRIGGER TR_CITY_UPDATE_LOG
ON EMPLOYEE
AFTER UPDATE
AS
BEGIN
    IF UPDATE(CITY)
    BEGIN
        INSERT INTO CITY_UPDATE_LOG
        SELECT D.EID, D.CITY, I.CITY, GETDATE()
        FROM deleted D
        INNER JOIN inserted I ON D.EID = I.EID
        WHERE ISNULL(D.CITY,'') <> ISNULL(I.CITY,'');
    END
END;

--15. Implement INSTEAD OF INSERT trigger on EMPLOYEE table to automatically remove extra spaces from FIRSTNAME and LASTNAME before insertion.
CREATE TRIGGER TR_EMPLOYEE_SPACE
ON EMPLOYEE
INSTEAD OF INSERT
AS
BEGIN
    INSERT INTO EMPLOYEE
    (
        EID, FIRSTNAME, LASTNAME, DEPARTMENT,
        SALARY, CITY, GENDER, JOININGYEAR
    )
    SELECT
        EID,
        LTRIM(RTRIM(FIRSTNAME)),
        LTRIM(RTRIM(LASTNAME)),
        DEPARTMENT,
        SALARY,
        CITY,
        GENDER,
        JOININGYEAR
    FROM inserted;
END;



INSERT INTO EMPLOYEE
VALUES
(101,'MAYANK','PATHAR','ADMIN',99000,'JAMNAGAR','MALE',2000);


SELECT * FROM EMPLOYEE;
SELECT * FROM EMPLOYEE_UPDATE_LOG;
SELECT * FROM EMPLOYEE_INSERT_LOG;
SELECT * FROM NAME_CHANGE_LOG;
SELECT * FROM CITY_UPDATE_LOG;