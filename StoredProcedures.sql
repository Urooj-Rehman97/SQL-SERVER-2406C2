USE db_2406c2;

SELECT * FROM employee;

-- Userdefined Stored Procedure

CREATE PROCEDURE GetEmployee
AS
BEGIN
SELECT * FROM employee;
END

GetEmployee;
EXECUTE GetEmployee;

-- Stored Procedures with single Parameter

CREATE PROCEDURE GetEmployeeById
@id int
AS
BEGIN
SELECT * FROM employee WHERE e_id = @id;
END

GetEmployeeById 1003;

-- Alter StoredProcedure
ALTER PROCEDURE GetEmployeeById
@id int
AS
BEGIN
SELECT e_Name, SALARY FROM employee WHERE e_id = @id;
END

GetEmployeeById 1005;

-- StoredProcedure with Multiparameter

CREATE PROCEDURE GetEmployeeByIdName
@id int,
@name VARCHAR (100)
AS
BEGIN
SELECT * FROM employee WHERE e_id = @id AND e_Name = @name;
END

GetEmployeeByIdName 1006, 'Syed Hassan';

-- System defined Stored Procedure
sp_helptext GetEmployeeById;

-- Stored Procedure with encryption
ALTER PROCEDURE GetEmployeeById
@id int
WITH ENCRYPTION
AS
BEGIN
SELECT e_Name, SALARY FROM employee WHERE e_id = @id;
END 