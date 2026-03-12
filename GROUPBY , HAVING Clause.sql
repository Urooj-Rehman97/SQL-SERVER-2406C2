USE db_2406C2;

-- GROUP BY
SELECT e_Address, SUM(SALARY) AS Total_SALARY FROM employee GROUP BY e_address;
SELECT e_Address, SUM(SALARY) AS Total_SALARY FROM employee GROUP BY e_address HAVING e_Address = 'Karachi';