CREATE DATABASE db_2406c2;
USE db_2406c2;
CREATE TABLE employee(e_Id INT PRIMARY KEY IDENTITY(1001,1), e_Name VARCHAR(100), e_Email VARCHAR(100) UNIQUE, Age INT , SALARY INT, e_Address VARCHAR(255) );
INSERT INTO employee VALUES('Ans', 'ans@gmail.com', 20, 45000, 'Karachi'),
							('Sumaim', 'sumaim@gmail.com', 22, 40000, 'Nazimabad'),
							('Hassan', 'hassan@gmail.com', 22, 55000, 'North Nazimabad'),
							('Raza sardar', 'raza@gmail.com', 19, 35000, 'Gulshan'),
							('Ali Hassan', 'ali@gmail.com', 18, 45000, 'Garden'),
							('Syed Hassan', 'syedhassan@gmail.com', 20, 50000, 'Karachi');

SELECT * FROM employee;

-- Indexes
-- Non Clustered Index
SELECT * FROM employee WHERE SALARY >40000 AND SALARY<=55000;
CREATE INDEX index_salary ON employee  (SALARY ASC);

CREATE TABLE users(userId INT PRIMARY KEY, userName VARCHAR(255), userEmail VARCHAR(100) );
INSERT INTO users VALUES(12, 'Abc', 'abc@gmail.com');
INSERT INTO users VALUES(2, 'Abc', 'abc@gmail.com');
INSERT INTO users VALUES(15, 'Abc', 'abc@gmail.com');
INSERT INTO users VALUES(10, 'Abc', 'abc@gmail.com');

DROP INDEX employee.index_salary;

SELECT * FROM users;

DROP TABLE users;

CREATE TABLE users(userId INT , userName VARCHAR(255), userEmail VARCHAR(100) );

