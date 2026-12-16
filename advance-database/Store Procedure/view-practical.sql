CREATE TABLE orders (
   id BIGSERIAL PRIMARY KEY,
   customer_id BIGINT NOT NULL,
   product_id BIGINT NOT NULL,
   quantity INT NOT NULL,

   CONSTRAINT fk_customer FOREIGN KEY (customer_id) REFERENCES customers(id),
   CONSTRAINT fk_product FOREIGN KEY (product_id) REFERENCES products (id)
   
);

INSERT INTO orders (customer_id, product_id, quantity) VALUES
(1, 14, 2),
(3, 13, 1),
(5, 6, 1),
(7, 15, 3),
(2, 16, 4),
(8, 17, 2),
(1, 18, 1),
(5, 7, 1),
(3, 14, 1),
(2, 15, 2);

SELECT * FROM orders;


SELECT 
o.id AS order_id,
c.name AS customer_name,
p.name AS product_name,
o.quantity AS product_qty,
p.price As price,

o.quantity * p.price AS total

FROM orders AS o
INNER JOIN customers AS c ON c.id = o.customer_id
INNER JOIN products AS p ON p.id = o.product_id



--- View Create
CREATE VIEW order_details AS 
SELECT 
o.id AS order_id,
c.name AS customer_name,
c.city AS city,
p.name AS product_name,
o.quantity AS quantity,
p.price AS product_price,

o.quantity * p.price AS total_amount

FROM orders AS o
INNER JOIN customers AS c ON c.id = o.customer_id
INNER JOIN products AS p ON p.id = o.product_id


SELECT * FROM order_details

SELECT * FROM order_summary WHERE total <= 4500;
