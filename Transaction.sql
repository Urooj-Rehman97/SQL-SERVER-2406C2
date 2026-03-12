USE db_2406c2;
CREATE TABLE employee(e_Id INT PRIMARY KEY IDENTITY(1001,1), e_Name VARCHAR(100), e_Email VARCHAR(100) UNIQUE, Age INT , SALARY INT, e_Address VARCHAR(255) );
INSERT INTO employee VALUES('Ans', 'ans@gmail.com', 20, 45000, 'Karachi'),
							('Sumaim', 'sumaim@gmail.com', 22, 40000, 'Nazimabad'),
							('Hassan', 'hassan@gmail.com', 22, 55000, 'North Nazimabad'),
							('Raza sardar', 'raza@gmail.com', 19, 35000, 'Gulshan'),
							('Ali Hassan', 'ali@gmail.com', 18, 45000, 'Garden'),
							('Syed Hassan', 'syedhassan@gmail.com', 20, 50000, 'Karachi');

SELECT * FROM employee;

UPDATE employee SET e_Email = 'sumaim123@gmail.com' WHERE e_Id = 1002;

BEGIN TRANSACTION
UPDATE employee SET e_Email = 'ans@gmail.com' WHERE e_Id = 1001;

ROLLBACK TRANSACTION
COMMIT TRANSACTION