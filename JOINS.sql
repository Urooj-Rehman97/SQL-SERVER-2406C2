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

SELECT * FROM courses;
SELECT * FROM Faculty;

SELECT * FROM Faculty INNER JOIN courses ON Faculty.CourseId = courses.CourseId;

SELECT FacultyName, CourseName FROM Faculty INNER JOIN courses ON Faculty.CourseId = courses.CourseId;
SELECT FacultyName, CourseName FROM Faculty INNER JOIN courses ON Faculty.CourseId = courses.CourseId WHERE Faculty.CourseId IN (4,2);

