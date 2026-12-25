--From the table STUDENT perform the following queries:  
--Part – A: 
--1. Create a table valued function to display all student records.
create function Table_Valued_fn()
returns table
as
return select stdid,sname,city,spi,branch from student

select dbo.Table_Valued_fn()


--2. Create a table valued function that accepts CITY and returns all students from that city. 
--3. Create a table valued function that accepts BRANCH and returns all students of that branch. 
--4. Create a table valued function that accepts SPI and returns students whose SPI is greater than entered 
--SPI. 
--5. Create a table valued function that accepts MIN_SPI and MAX_SPI and returns students whose SPI lies between given range. 