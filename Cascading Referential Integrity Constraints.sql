USE db_2406c2;
CREATE TABLE customer(customer_id INT PRIMARY KEY IDENTITY(1,1), customer_name VARCHAR(100), customer_email VARCHAR(100) UNIQUE );
INSERT INTO customer VALUES('Hassan', 'hassan@gmail.com'),
					('Raza Sardar', 'raza@gmail.com'),
					('Ans', 'ans@gmail.com');

CREATE TABLE orders(order_id INT PRIMARY KEY IDENTITY(1,1), order_name VARCHAR(100), quantity INT, price INT , cus_id INT FOREIGN KEY REFERENCES customer(customer_id) );

INSERT INTO orders VALUES('Watch', 2, 10000, 2),
						 ('Bag', 1, 5000, 2),
						 ('Shoes', 2, 10000, 1),
						 ('T-shirt', 2, 2000, 3);

-- Without Cascading Referential Integrity Constraint
DELETE FROM customer WHERE customer_id = 2;

DROP TABLE orders;
DROP TABLE customer;
--Cascading Referential Integrity Constraint
-- cascade
CREATE TABLE orders(order_id INT PRIMARY KEY IDENTITY(1,1), order_name VARCHAR(100), quantity INT, price INT , cus_id INT FOREIGN KEY REFERENCES customer(customer_id) ON UPDATE cascade ON DELETE cascade);

DELETE FROM customer WHERE customer_id = 2;

SELECT * FROM orders;
SELECT * FROM customer;

-- set default
CREATE TABLE orders(order_id INT PRIMARY KEY IDENTITY(1,1), order_name VARCHAR(100), quantity INT, price INT , cus_id INT FOREIGN KEY REFERENCES customer(customer_id) ON UPDATE SET DEFAULT ON DELETE SET DEFAULT);

DELETE FROM customer WHERE customer_id = 1;

UPDATE customer SET customer_email = 'razasardar@gmail.com' WHERE customer_id = 2;

-- set NULL 
CREATE TABLE orders(order_id INT PRIMARY KEY IDENTITY(1,1), order_name VARCHAR(100), quantity INT, price INT , cus_id INT FOREIGN KEY REFERENCES customer(customer_id) ON UPDATE SET NULL ON DELETE SET NULL);
UPDATE customer SET customer_email = 'razasardar@gmail.com' WHERE customer_id = 2;
DELETE FROM customer WHERE customer_id = 1;


