
--Create database
CREATE DATABASE EmployeeDB;

--DROP DATABASE EmployeeDB;

--modify database name
ALTER DATABASE EmployeeDB MODIFY NAME = EmployeeDetails_DB;

--To select Database
USE EmployeeDetails_DB;

--Table creation
CREATE TABLE Employees (
  EmployeeID INT PRIMARY KEY IDENTITY(1,1),
  Name       VARCHAR(50) NOT NULL,
  Department VARCHAR(30),
  Salary     DECIMAL(10,2)
);


INSERT INTO Employees (Name, Department, Salary)
VALUES 
('Akshay', 'HR', 60000),
('Bharath',   'IT', 75000),
('Charan', 'Finance', 82000);


--To drop table
--DROP TABLE Employees;


--To rename table name
--sp_rename (a system stored procedure) to rename objects like tables, columns, or indexes
EXEC sp_rename 'Employees', 'Staff';

--rename back
EXEC sp_rename 'Staff', 'Employees';

--To truncate table
--TRUNCATE TABLE Employees;

SELECT * INTO Employees_Copy FROM Employees;

-- Copy structure only
SELECT TOP 0 * INTO Employees_Empty FROM Employees;

--Temp table
CREATE TABLE #TempEmployees (
  EmployeeID INT,
  Name       VARCHAR(50),
  Salary     DECIMAL(10,2)
);

INSERT INTO #TempEmployees (EmployeeID, Name, Salary)
SELECT EmployeeID, Name, Salary FROM Employees;

SELECT * FROM #TempEmployees;


-- Add a column
ALTER TABLE Employees ADD HireDate DATE;

-- Modify a column
ALTER TABLE Employees ALTER COLUMN Department VARCHAR(50);

-- Drop a column
ALTER TABLE Employees DROP COLUMN HireDate;

SELECT EmployeeID, Name, Department, Salary
FROM Employees;

INSERT INTO Employees (Name, Department, Salary)
VALUES ('David', 'IT', 70000);

--Inserting multiple rows
INSERT INTO Employees (Name, Department, Salary)
VALUES 
('Anand', 'HR', 62000),
('Ganesh', 'Finance', 88000);

INSERT INTO Employees (Name, Department, Salary)
VALUES ('Anand', 'HR', 62000);

--To update

UPDATE Employees
SET Salary = Salary + 5000
WHERE Department = 'IT';


-- Using Order By
SELECT * 
FROM Employees
ORDER BY Salary DESC;

-- Get top 3 highest paid employees (Using offset and fetch)

SELECT *
FROM Employees
ORDER BY Salary DESC
OFFSET 0 ROWS FETCH NEXT 3 ROWS ONLY;

SELECT TOP 3 *
FROM Employees
ORDER BY Salary DESC;

--To delete a row
DELETE FROM Employees
WHERE Name = 'David';


--to remove duplicate rows
WITH Dups AS (
   SELECT *,
          ROW_NUMBER() OVER (PARTITION BY Name, Department, Salary ORDER BY EmployeeID) AS rn
   FROM Employees
)
DELETE FROM Dups WHERE rn > 1;


--where clause
SELECT * FROM Employees
WHERE Salary >= 70000 AND Department = 'IT';


--group by clause
SELECT Department, COUNT(*) AS EmpCount
FROM Employees
GROUP BY Department;

--Having clause
SELECT Department, COUNT(*) AS EmpCount
FROM Employees
GROUP BY Department
HAVING COUNT(*) > 1;


--With Clause
WITH HighEarners AS (
    SELECT Name, Department, Salary
    FROM Employees
    WHERE Salary > 80000
)
SELECT * FROM HighEarners;