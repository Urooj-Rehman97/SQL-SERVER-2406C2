USE db_2406c2;

CREATE TABLE emp(emp_id INT, dept_id INT, emp_name VARCHAR(100), dept_name VARCHAR(100), PRIMARY KEY(emp_id,dept_id));
INSERT INTO emp VALUES(1,1, 'abc','admin'),
					(2,1, 'abc','admin'),
					(3,2, 'abc','academics'),
					(1,1, 'abc','admin');