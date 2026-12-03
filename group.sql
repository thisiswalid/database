SELECT customer_name, SUM(amount) AS Amount FROM sales GROUP BY customer_name

SELECT city, sum(amount) FROM sales GROUP BY city

SELECT city, sum(amount) FROM sales GROUP BY city HAVING sum(amount) > 300000


SELECT DISTINCT city, customer_name, amount FROM sales

SELECT * FROM sales ORDER BY customer_name DESC

SELECT * FROM sales WHERE category IN ('Sports', 'Clothing')

SELECT * FROM sales WHERE category NOT IN ('Sports', 'Clothing')