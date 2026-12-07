create database amazon ;
use amazon;
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Salary DECIMAL(10,2)
);
insert into employees
(employeesid,name,age,salary)
values
(1,'rahul',30,60000.000),
(2,'shubham',25,90000.0000);
select * from employees
update employees
set salary =700000.000
where employees=1;
delete from employees 
where employeesid =2;
select*from employees
SELECT Department, AVG(Salary)
FROM Employees
WHERE Age > 25
GROUP BY Department
HAVING AVG(Salary) > 50000;
select* from employees
ALTER TABLE Employees
ADD Department VARCHAR(50)
select*from employees
SELECT Department, AVG(Salary)
FROM Employees
WHERE Age > 25
GROUP BY Department
HAVING AVG(Salary) > 50000;
SELECT *
FROM Employees
LIMIT 2;
SELECT *
FROM Employees
WHERE Age > 25 AND Salary > 50000;
SELECT *
FROM Employees
WHERE Age < 30 OR Salary > 50000;
SELECT *
FROM Employees
WHERE NOT Age = 30;
SELECT *
FROM Employees
ORDER BY Salary ASC;
SELECT *
FROM Employees
ORDER BY Salary DESC;
SELECT Department, COUNT(*)
FROM Employees
GROUP BY Department;
SELECT SUM(Salary) FROM Employees;
SELECT AVG(Salary) FROM Employees;
SELECT MAX(Salary) FROM Employees;
SELECT MIN(Salary) FROM Employees;
SELECT COUNT(*) FROM Employees;
CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(50),
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);
SELECT Employees.Name, Departments.DeptName
FROM Employees
INNER JOIN Departments ON Employees.DeptID = Departments.DeptID;
SELECT Employees.Name, Departments.DeptName
FROM Employees
LEFT JOIN Departments ON Employees.DeptID = Departments.DeptID;
SELECT Employees.Name, Departments.DeptName
FROM Employees
RIGHT JOIN Departments ON Employees.DeptID = Departments.DeptID;
SELECT Employees.Name, Departments.DeptName
FROM Employees
FULL JOIN Departments ON Employees.DeptID = Departments.DeptID;
SELECT e1.Name AS Employee, e2.Name AS Manager
FROM Employees e1
JOIN Employees e2 ON e1.ManagerID = e2.EmployeeID;
SELECT Name, Salary FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);
SELECT YEAR(CURDATE()), MONTH(CURDATE()), DAY(CURDATE());
SELECT DATE_ADD(CURDATE(), INTERVAL 7 DAY); -- Adds 7 days
SELECT DATEDIFF('2024-12-31', CURDATE()); -- Days between two dates
SELECT DATE_FORMAT(CURDATE(), '%d-%m-%Y');
SELECT CONCAT('Hello', ' World');
SELECT SUBSTRING('Database', 1, 4);
SELECT REPLACE('Database', 'Data', 'Info');
SELECT UPPER('database');
SELECT TRIM('  Hello  ');
SELECT REPLACE(Description, 'old', 'new') FROM Products;
SELECT Name, Salary, RANK() OVER (ORDER BY Salary DESC) AS Rank FROM Employees;
SELECT Name, Salary, DENSE_RANK() OVER (ORDER BY Salary DESC) AS DenseRank FROM Employees;
SELECT Name, Salary,
    CASE
        WHEN Salary > 70000 THEN 'High'
        WHEN Salary BETWEEN 50000 AND 70000 THEN 'Medium'
        ELSE 'Low'
    END AS SalaryCategory
FROM Employees;

video link --https://drive.google.com/file/d/1H4TE0vPUxNbd40F2IrWb1zGhhNOhcaKD/view?usp=sharing



      
      
