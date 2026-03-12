USE db_2406c2;
CREATE TABLE employee(e_Id INT PRIMARY KEY IDENTITY(1001,1), e_Name VARCHAR(100), e_Email VARCHAR(100) UNIQUE, Age INT , SALARY INT, e_Address VARCHAR(255) );
INSERT INTO employee VALUES('Ans', 'ans@gmail.com', 20, 45000, 'Karachi'),
							('Sumaim', 'sumaim@gmail.com', 22, 40000, 'Nazimabad'),
							('Hassan', 'hassan@gmail.com', 22, 55000, 'North Nazimabad'),
							('Raza sardar', 'raza@gmail.com', 19, 35000, 'Gulshan'),
							('Ali Hassan', 'ali@gmail.com', 18, 45000, 'Garden'),
							('Syed Hassan', 'syedhassan@gmail.com', 20, 50000, 'Karachi');


SELECT * FROM employee;

SELECT e_Name, Age FROM employee;

SELECT * FROM employee WHERE e_id = 1004;
SELECT * FROM employee WHERE Age = 22;
SELECT e_Name, e_Address FROM employee WHERE Age = 22;

-- Operators
-- AND Operator

SELECT * FROM employee Where Age = 20 AND Salary = 45000;

-- OR Operator
SELECT * FROM employee Where Age = 20 OR Salary = 45000;

-- IN Operator
SELECT * FROM employee WHERE e_Id IN (1002,1004,1006);

-- BETWEEN Operator

SELECT * FROM employee WHERE e_Id BETWEEN 1002 AND 1005;

SELECT * FROM employee WHERE Age BETWEEN 20 AND 25;

-- Top Operator
SELECT  TOP 3 * FROM employee ;

-- Lowest Salary
SELECT TOP 3 * FROM employee  ORDER BY SALARY ASC;

-- Top 3 Highest Salary
SELECT TOP 3 * FROM employee  ORDER BY SALARY Desc;

-- LIKE Operator

SELECT * FROM employee WHERE e_Name LIKE '_a%';

SELECT * FROM employee WHERE e_Name LIKE '%a%';
SELECT * FROM employee WHERE e_Name LIKE '%a_';
SELECT * FROM employee WHERE e_Name LIKE '%a';




