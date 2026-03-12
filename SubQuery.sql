USE db_2406c2;
CREATE TABLE employee(e_Id INT PRIMARY KEY IDENTITY(1001,1), e_Name VARCHAR(100), e_Email VARCHAR(100) UNIQUE, Age INT , SALARY INT, e_Address VARCHAR(255) );
INSERT INTO employee VALUES('Ans', 'ans@gmail.com', 20, 45000, 'Karachi'),
							('Sumaim', 'sumaim@gmail.com', 22, 40000, 'Nazimabad'),
							('Hassan', 'hassan@gmail.com', 22, 55000, 'North Nazimabad'),
							('Raza sardar', 'raza@gmail.com', 19, 35000, 'Gulshan'),
							('Ali Hassan', 'ali@gmail.com', 18, 45000, 'Garden'),
							('Syed Hassan', 'syedhassan@gmail.com', 20, 50000, 'Karachi');

SELECT * FROM employee;

-- SubQuery
-- Standalone
SELECT * FROM employee WHERE e_id IN (SELECT e_id FROM employee WHERE SALARY>45000);

-- Course Table
Create TABLE courses(CourseId INT PRIMARY KEY IDENTITY(1,1), CourseName VARCHAR(100) );
INSERT INTO courses VALUES('Angular'),('SQL SERVER'),('C#'),('ASP.NET');

-- Faculty Table
CREATE TABLE Faculty(FacultyId INT PRIMARY KEY IDENTITY(1,1), FacultyName VARCHAR(100), CourseId INT FOREIGN KEY REFERENCES courses(CourseId) );
INSERT INTO Faculty VALUES('Urooj Rehman', 4),
						  ('Fariha', 2),
						  ('Qurat ul Ain', 1),
						  ('Samra', 2),
						  ('Shum,aila',3);

SELECT * FROM courses;
SELECT * FROM Faculty;

SELECT * FROM Faculty INNER JOIN courses ON Faculty.CourseId = courses.CourseId;

SELECT FacultyName, CourseName FROM Faculty INNER JOIN courses ON Faculty.CourseId = courses.CourseId;
SELECT FacultyName, CourseName FROM Faculty INNER JOIN courses ON Faculty.CourseId = courses.CourseId WHERE Faculty.CourseId IN (4,2);

-- Co related 

SELECT F.FacultyName FROM Faculty AS F WHERE CourseId IN (SELECT F.FacultyId FROM Faculty WHERE CourseId = 2);
