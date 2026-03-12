USE db_2406c2;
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

SELECT F.FacultyId, F.FacultyName, C.CourseId FROM Faculty AS F INNER JOIN courses AS C ON F.CourseId = C.CourseId;

-- Create View
CREATE VIEW view1
AS
SELECT F.FacultyId, F.FacultyName, C.CourseId FROM Faculty AS F INNER JOIN courses AS C ON F.CourseId = C.CourseId;

SELECT * FROM view1;

-- ALter Existing View

ALTER VIEW view1
AS
SELECT  F.FacultyName, C.CourseId FROM Faculty AS F INNER JOIN courses AS C ON F.CourseId = C.CourseId;
