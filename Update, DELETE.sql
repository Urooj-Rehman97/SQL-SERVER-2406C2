CREATE DATABASE db_2406c2;
USE db_2406c2;
CREATE TABLE Student(Id INT PRIMARY KEY IDENTITY(121,2), StdName VARCHAR(100) , StdEmail VARCHAR(100) UNIQUE);

INSERT INTO Student VALUES('Abc', 'abc@gmail.com'),
							('Xyz', 'xyz@gmail.com');

SELECT * FROM Student;

-- Update Query

UPDATE Student SET StdName = 'Abcd' WHERE Id = 121;

-- Delete Query

DELETE FROM Student WHERE Id = 123;

-- ALTER
-- Add New Column

ALTER TABLE Student ADD Age INT CHECK(Age>18);

-- Modify Existing Column

ALTER TABLE Student ALTER COLUMN StdName VARCHAR(120);
ALTER TABLE Student ALTER COLUMN Age INT;

-- DROP Existing Column
ALTER TABLE Student DROP COLUMN StdName;

