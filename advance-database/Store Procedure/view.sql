SELECT name, salary FROM employees WHERE positon = 'sales'


--- Create View
CREATE VIEW sales_employees AS 
SELECT name, salary FROM employees WHERE positon = 'sales'


SELECT * FROM sales_employees;


---- update view

CREATE OR REPLACE VIEW sales_employees AS 
SELECT name, salary, date_of_joining FROM employees WHERE positon = 'sales'

SELECT * FROM sales_employees


--- Delete View

DROP VIEW sales_employees;