CREATE DATABASE db_2406c2;
USE db_2406c2;
CREATE TABLE Student(Id INT PRIMARY KEY IDENTITY(121,2), StdName VARCHAR(100) , StdEmail VARCHAR(100) UNIQUE);

INSERT INTO Student VALUES('Abc', 'abc@gmail.com'),
							('Xyz', 'xyz@gmail.com');

SELECT * FROM Student;