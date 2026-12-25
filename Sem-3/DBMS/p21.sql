--1. Display all students whose SPI is greater than 8.
WITH HighSPI AS (
    SELECT *
    FROM STUDENT
    WHERE SPI > 8
)
SELECT *
FROM HighSPI;

--2. Display average SPI of all students.
WITH AverageSPI AS (
    SELECT AVG(SPI) AS AVG_SPI
    FROM STUDENT
)
SELECT *
FROM AverageSPI;

--3. Display total number of students in each branch.
WITH BranchCount AS (
    SELECT BRANCH, COUNT(*) AS TOTAL_STUDENTS
    FROM STUDENT
    GROUP BY BRANCH
)
SELECT *
FROM BranchCount;

--4. Display students who belong to RAJKOT city.
WITH RajkotStudents AS (
    SELECT *
    FROM STUDENT
    WHERE UPPER(CITY) = 'RAJKOT'
)
SELECT *
FROM RajkotStudents;

--5. Find branch names that appear more than once.
WITH BranchFrequency AS (
    SELECT BRANCH, COUNT(*) AS TOTAL
    FROM STUDENT
    GROUP BY BRANCH

)
SELECT BRANCH, TOTAL
FROM BranchFrequency
WHERE TOTAL > 1;

--6. Display row number for each student.
WITH StudentRows AS (
    SELECT *,
           ROW_NUMBER() OVER (ORDER BY STDID) AS ROW_NUM
    FROM STUDENT
)
SELECT *
FROM StudentRows;

--7. Display top 3 students based on SPI.
WITH TopStudents AS (
    SELECT *,
           ROW_NUMBER() OVER (ORDER BY SPI DESC) AS RN
    FROM STUDENT
)
SELECT *
FROM TopStudents
WHERE RN <= 3;

--8. Display students having maximum SPI.
WITH MaxSPI AS (
    SELECT MAX(SPI) AS MAX_SPI
    FROM STUDENT
)
SELECT S.*
FROM STUDENT S
JOIN MaxSPI M
    ON S.SPI = M.MAX_SPI;

--9. Display students having minimum SPI.
WITH MinSPI AS (
    SELECT MIN(SPI) AS MIN_SPI
    FROM STUDENT
)
SELECT S.*
FROM STUDENT S
JOIN MinSPI M
    ON S.SPI = M.MIN_SPI;

--10. Display branch-wise rank of students.
WITH BranchRank AS (
    SELECT *,
           RANK() OVER (
               PARTITION BY BRANCH
               ORDER BY SPI DESC
           ) AS BRANCH_RANK
    FROM STUDENT
)
SELECT *
FROM BranchRank
ORDER BY BRANCH, BRANCH_RANK;

--Part B: SQL Queries (11–14)

--11. Display average SPI of students belonging to Computer branch.
WITH ComputerAverage AS (
    SELECT AVG(SPI) AS AVG_SPI
    FROM STUDENT
    WHERE BRANCH = 'Computer'
)
SELECT *
FROM ComputerAverage;
 
--12. Display students whose SPI is greater than the average SPI of their branch.
WITH BranchAverage AS (
    SELECT BRANCH, AVG(SPI) AS AVG_SPI
    FROM STUDENT
    GROUP BY BRANCH
)
SELECT S.*
FROM STUDENT S
JOIN BranchAverage B
    ON S.BRANCH = B.BRANCH
WHERE S.SPI > B.AVG_SPI;

--13. Display branches having more than 2 students.
WITH BranchCount AS (
    SELECT BRANCH, COUNT(*) AS TOTAL_STUDENTS
    FROM STUDENT
    GROUP BY BRANCH
)
SELECT *
FROM BranchCount
WHERE TOTAL_STUDENTS > 2;

--14. Display branches having average SPI between 7 and 9.
WITH BranchAverage AS (
    SELECT BRANCH, AVG(SPI) AS AVG_SPI
    FROM STUDENT
    GROUP BY BRANCH
)
SELECT *
FROM BranchAverage
WHERE AVG_SPI BETWEEN 7 AND 9;

--15. Display students whose SPI is lower than overall average SPI.
WITH OverallAverage AS (
    SELECT AVG(SPI) AS AVG_SPI
    FROM STUDENT
)
SELECT S.*
FROM STUDENT S
CROSS JOIN OverallAverage O
WHERE S.SPI < O.AVG_SPI;



--Part C

--16. Display branches having exactly one student.
WITH BranchCount AS (
    SELECT BRANCH, COUNT(*) AS TOTAL_STUDENTS
    FROM STUDENT
    GROUP BY BRANCH
)
SELECT BRANCH
FROM BranchCount
WHERE TOTAL_STUDENTS = 1;

--17. Display branch having the highest average SPI.
WITH BranchAverage AS (
    SELECT BRANCH, AVG(SPI) AS AVG_SPI
    FROM STUDENT
    GROUP BY BRANCH
),
RankedBranches AS (
    SELECT BRANCH, AVG_SPI,
           RANK() OVER (ORDER BY AVG_SPI DESC) AS RN
    FROM BranchAverage
)
SELECT BRANCH, AVG_SPI
FROM RankedBranches
WHERE RN = 1;

--18. Display branch having the lowest average SPI.
WITH BranchAverage AS (
    SELECT BRANCH, AVG(SPI) AS AVG_SPI
    FROM STUDENT
    GROUP BY BRANCH
),
RankedBranches AS (
    SELECT BRANCH, AVG_SPI,
           RANK() OVER (ORDER BY AVG_SPI ASC) AS RN
    FROM BranchAverage
)
SELECT BRANCH, AVG_SPI
FROM RankedBranches
WHERE RN = 1;

--19. Display students whose SPI is lower than branch average SPI.
WITH BranchAverage AS (
    SELECT BRANCH, AVG(SPI) AS AVG_SPI
    FROM STUDENT
    GROUP BY BRANCH
)
SELECT S.*
FROM STUDENT S
JOIN BranchAverage B
    ON S.BRANCH = B.BRANCH
WHERE S.SPI < B.AVG_SPI;

--20. Display branches having the maximum number of students.
WITH BranchCount AS (
    SELECT BRANCH, COUNT(*) AS TOTAL_STUDENTS
    FROM STUDENT
    GROUP BY BRANCH
),
RankedBranches AS (
    SELECT BRANCH, TOTAL_STUDENTS,
           RANK() OVER (
               ORDER BY TOTAL_STUDENTS DESC
           ) AS RN
    FROM BranchCount
)
SELECT BRANCH, TOTAL_STUDENTS
FROM RankedBranches
WHERE RN = 1;