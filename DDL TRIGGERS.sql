CREATE DATABASE trigger_2406c2;
USE trigger_2406c2;

CREATE TRIGGER ddl_trigger1 ON database FOR CREATE_TABLE
AS
BEGIN
print('Someone create new table in Existing Database');
END

CREATE TABLE test(Id INT PRIMARY KEY IDENTITY(1,1), Marks INT);

ALTER TRIGGER ddl_trigger2 ON DATABASE WITH ENCRYPTION FOR CREATE_PROCEDURE 
AS
BEGIN
print('Someone create new Procedure in Existing Database');

END

DROP TRIGGER ddl_trigger1;
--TRIGGER with ROLLback 
CREATE TRIGGER ddl_trigger3 ON DATABASE FOR CREATE_TABLE, ALTER_TABLE, DROP_TABLE 
AS
BEGIN
ROLLBACK;
print('You are not allowed to create alter or drop table');
END

CREATE TABLE result(id INT PRIMARY KEY IDENTITY(1,1), result VARCHAR(100));
DROP TABLE test;