USE db_2406c2;
CREATE TABLE customer(cus_id INT IDENTITY(1,1), cus_name VARCHAR(100), cus_email VARCHAR(100) UNIQUE);

INSERT INTO Customer VALUES('Usama', 'usama@gmail.com');

SELECT * FROM customer;

-- Triggers
-- DML Triggers
-- After Trigger

CREATE TRIGGER customer_insert ON customer AFTER INSERT
AS 
BEGIN
print('New Record Inserted Successfully');
END

INSERT INTO Customer VALUES('Ali', 'ali@gmail.com');

-- ALTER TRIGGER

ALTER TRIGGER customer_insert ON customer AFTER INSERT
AS 
BEGIN
SELECT * FROM inserted;
END

INSERT INTO customer VALUES('abc', 'abc123@gmail.com');

-- AFTER Delete
CREATE TRIGGER customer_delete ON customer AFTER DELETE 
AS
BEGIN
SELECT * FROM deleted;
END

DELETE  FROM customer WHERE customer_id = 2;

CREATE TABLE customer_insert_audit(audit_id INT PRIMARY KEY IDENTITY(1,1), audit_info VARCHAR(255)); 

SELECT * FROM customer_insert_audit;

CREATE TRIGGER insert_audit ON customer AFTER INSERT
AS
BEGIN
DECLARE @id INT
SELECT @id = customer_id FROM inserted; 
INSERT INTO customer_insert_audit VALUES('Customer with '+ CAST(@id as VARCHAR(50))  +'inserted at '+ CAST(GETDATE() as VARCHAR(200)));
END

INSERT INTO customer VALUES('Hamza', 'hamza@gmail.com');

ALTER TRIGGER insert_audit ON customer AFTER INSERT 
AS
BEGIN
DECLARE @name VARCHAR(100)
SELECT @name = customer_name FROM inserted; 
INSERT INTO customer_insert_audit VALUES('Customer '+ @name  +' inserted at '+ CAST(GETDATE() as VARCHAR(200)));
END

INSERT INTO customer VALUES('Aley Raza', 'aleyraza@gmail.com');


CREATE TABLE customer_delete_audit(audit_id INT PRIMARY KEY IDENTITY(1,1), audit_info VARCHAR(255)); 
SELECT * FROM customer_delete_audit;

ALTER TRIGGER delete_audit ON customer AFTER DELETE
AS
BEGIN
DECLARE @name VARCHAR(100)
SELECT @name = customer_name FROM deleted; 
INSERT INTO customer_delete_audit VALUES('Existing Customer '+ @name  +' removed at '+ CAST(GETDATE() as VARCHAR(200)));
END

DELETE FROM customer WHERE customer_id = 20;

CREATE TRIGGER customer_update ON customer AFTER UPDATE
AS
BEGIN
print('Record Updated Successfully')
END

UPDATE customer SET customer_email = 'usama123@gmail.com' WHERE customer_id = 4;

-- INSTEAD OF DML TRIGGER
-- INSTEAD OF INSERT

CREATE TRIGGER cus_insteadofinsert ON customer INSTEAD OF INSERT
AS BEGIN
print('You are not allowed to insert new record');
END

INSERT INTO customer VALUES('Faizan','faizan@gmail.com');

-- INSTEAD Of DELETE
CREATE TRIGGER cus_insteadofdelete ON customer INSTEAD OF DELETE
AS BEGIN
print('You are not allowed to delete any record');
END

DELETE FROM customer WHERE customer_id = 4;

