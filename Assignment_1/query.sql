---Create Database "shop_db"
CREATE DATABASE shop_db;

--- Customers Table
CREATE TABLE customers (
   id BIGSERIAL PRIMARY KEY,
   name VARCHAR(50) NOT NULL,
   email VARCHAR(100) UNIQUE NOT NULL,
   mobile VARCHAR(15) NOT NULL,
   created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
   updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
)

--- Create Category with sub category
CREATE TABLE categories (
   id BIGSERIAL PRIMARY KEY,
   name VARCHAR(100) NOT NULL,
   parent_id BIGINT,

   CONSTRAINT fk_parent_category
      FOREIGN KEY (parent_id)
      REFERENCES categories(id)
      ON DELETE RESTRICT,
   
   CONSTRAINT unique_category_per_parent
   UNIQUE (name, parent_id)
);

INSERT INTO categories (name)
VALUES ( 'Electronics'),
('Clothing'),
('Books')

INSERT INTO categories(name, parent_id)
VALUES
('mobile', 1),
('Laptop', 1),
('T-shirt', 2),
('Pant', 2),
('Math', 3),
('Science', 3)

SELECT * FROM categories


SELECT
R.name AS root_category,
S.name AS sub_category

FROM categories AS R 
JOIN categories AS S

ON R.id = S.parent_id 


--- Products Table
CREATE TABLE products (
   id BIGSERIAL PRIMARY KEY,
   category_id BIGINT NOT NULL,

   FOREIGN KEY (category_id)
      REFERENCES categories(id)
      ON DELETE RESTRICT,

   name VARCHAR(150) NOT NULL,
   description TEXT NOT NULL,
   price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
   stock INT NOT NULL CHECK (stock >= 0),
   attributes JSONB,

   created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
   updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


--- Create Order Table
CREATE TABLE orders(
   id BIGSERIAL PRIMARY KEY,
   customer_id BIGINT NOT NULL,
   order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
   status VARCHAR(30) NOT NULL DEFAULT 'Pending',

   FOREIGN KEY (customer_id) 
      REFERENCES customers(id) 
      ON DELETE RESTRICT
)

--- Create Order_items Table
CREATE TABLE order_items (
   id BIGSERIAL PRIMARY KEY,

   order_id BIGINT NOT NULL,
   product_id BIGINT NOT NULL,

   quantity INT NOT NULL CHECK (quantity > 0),
   unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),

   FOREIGN KEY (order_id)
      REFERENCES orders(id)
      ON DELETE RESTRICT,

   FOREIGN KEY (product_id)
      REFERENCES products(id)
      ON DELETE RESTRICT
);


-- Create Payment Table
CREATE TABLE payments (
   id BIGSERIAL PRIMARY KEY,

   order_id BIGINT NOT NULL,
   amount NUMERIC(10,2) NOT NULL CHECK (amount >= 0),

   payment_method VARCHAR(50) NOT NULL,
   payment_status VARCHAR(30) NOT NULL DEFAULT 'Pending',

   transaction_id VARCHAR(100) UNIQUE,

   payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

   FOREIGN KEY (order_id)
      REFERENCES orders(id)
      ON DELETE RESTRICT
);

--- 10 customers data insert
-- Inserts 10 sample customers into the customers table.
INSERT INTO customers (name, email, mobile)
VALUES
('Rahim Ahmed', 'rahim@gmail.com', '01710000001'),
('Karim Hasan', 'karim@gmail.com', '01710000002'),
('Sakib Khan', 'sakib@gmail.com', '01710000003'),
('Nusrat Jahan', 'nusrat@gmail.com', '01710000004'),
('Mim Akter', 'mim@gmail.com', '01710000005'),
('Tanvir Hossain', 'tanvir@gmail.com', '01710000006'),
('Rafi Islam', 'rafi@gmail.com', '01710000007'),
('Sumaiya Rahman', 'sumaiya@gmail.com', '01710000008'),
('Fahim Chowdhury', 'fahim@gmail.com', '01710000009'),
('Ayesha Begum', 'ayesha@gmail.com', '01710000010');

SELECT * FROM customers


-- Displays category IDs and their parent relationships.
SELECT id, name, parent_id
FROM categories
ORDER BY id;


-- Category Tabel data insert
INSERT INTO categories (name, parent_id)
VALUES ('Novel', 3);

SELECT * FROM categories;


--- Products Table data insert

INSERT INTO products
(category_id, name, description, price, stock, attributes)
VALUES
(4, 'Samsung Galaxy A15', 'Samsung Android smartphone', 18000, 20,
'{"size": "6.5 inch", "color": "Black"}'),

(4, 'iPhone 13', 'Apple smartphone', 55000, 15,
'{"size": "6.1 inch", "color": "Blue"}'),

(5, 'HP Pavilion 15', 'HP laptop for daily use', 65000, 10,
'{"size": "15.6 inch", "color": "Silver"}'),

(5, 'Dell Inspiron 15', 'Dell laptop for office work', 58000, 12,
'{"size": "15.6 inch", "color": "Black"}'),

(6, 'Men T-shirt', 'Cotton casual T-shirt', 500, 50,
'{"size": "M", "color": "Black"}'),

(6, 'Polo T-shirt', 'Casual polo T-shirt', 800, 40,
'{"size": "L", "color": "Blue"}'),

(7, 'Jeans Pant', 'Men denim jeans pant', 1500, 30,
'{"size": "32", "color": "Blue"}'),

(7, 'Formal Pant', 'Men formal office pant', 1800, 25,
'{"size": "34", "color": "Black"}'),

(8, 'Higher Mathematics', 'Mathematics textbook', 450, 35,
'{"size": "A4", "color": "White"}'),

(10, 'English Novel', 'A fiction novel book', 350, 20,
'{"size": "Paperback", "color": "White"}');


SELECT * FROM products

-- Order Table data insert
-- Inserts 10 sample orders for existing customers.
INSERT INTO orders (customer_id, status)
VALUES
(1, 'Pending'),
(2, 'Paid'),
(3, 'Processing'),
(4, 'Paid'),
(5, 'Pending'),
(6, 'Shipped'),
(7, 'Paid'),
(8, 'Processing'),
(9, 'Pending'),
(10, 'Paid');

SELECT * FROM orders


--- orders item dable data insert
INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 18000),
(1, 5, 2, 500),
(2, 3, 1, 65000),
(3, 2, 1, 55000),
(4, 6, 3, 800),
(5, 7, 2, 1500),
(6, 4, 1, 58000),
(7, 8, 1, 1800),
(8, 9, 2, 450),
(9, 10, 1, 350),
(10, 5, 1, 500);

SELECT * FROM order_items

-- Payments table data insert
INSERT INTO payments
(order_id, amount, payment_method, payment_status, transaction_id)
VALUES
(1, 19000, 'bKash', 'Paid', 'TXN001'),
(2, 65000, 'Card', 'Paid', 'TXN002'),
(3, 55000, 'Cash', 'Paid', 'TXN003'),
(4, 2400, 'Nagad', 'Paid', 'TXN004'),
(5, 3000, 'bKash', 'Pending', 'TXN005'),
(6, 58000, 'Card', 'Paid', 'TXN006'),
(7, 1800, 'Cash', 'Paid', 'TXN007'),
(8, 900, 'Nagad', 'Paid', 'TXN008'),
(9, 350, 'bKash', 'Pending', 'TXN009'),
(10, 500, 'Cash', 'Paid', 'TXN010');

SELECT * FROM payments


--- Invalid INSERT test for product ---
INSERT INTO products
(category_id, name, description, price, stock)
VALUES
(4, 'Test Product', 'Testing negative price', -500, 10);   --- (-500) is false



---- Invalid INSERT data for category --
INSERT INTO products
(category_id, name, description, price, stock)
VALUES
(9999, 'Test Product', 'Testing invalid category', 500, 10);   --- (9999) is false


---- Invalid INSERT data for customer ---- Tests whether duplicate customer emails are blocked.
INSERT INTO customers (name, email, mobile)
VALUES ('Test User', 'rahim@gmail.com', '01999999999'); --- unique email required




--- Indexing---


--- যখন আমরা কোনো Parent Category এর সব Subcategory খুঁজব, তখন parent_id দিয়ে search করব
CREATE INDEX idx_categories_parent_id ON categories(parent_id);


--- Customer যখন product এর নাম দিয়ে search করবে
CREATE INDEX idx_products_name ON products(name);



--- Customer শুধু একটি category-এর product দেখতে চায়
CREATE INDEX idx_products_category_id ON products(category_id);



-- Customer তার আগের সব Order দেখতে চাইলে 
CREATE INDEX idx_orders_customer_id ON orders(customer_id);



--- আমরা নির্দিষ্ট তারিখের Order দেখতে চাইলে 
CREATE INDEX idx_orders_order_date ON orders(order_date);



--- একটি Order-এর মধ্যে একাধিক Product থাকতে পারে তাই order id  দিয়ে দেখবে 
CREATE INDEX idx_order_items_order_id ON order_items(order_id);



--- একটি Product কোন কোন Order এ বিক্রি হয়েছে, সেটা দেখতে চাই
CREATE INDEX idx_order_items_product_id ON order_items(product_id);



--- Order দিয়ে Payment Information দেখতে চাইলে 
CREATE INDEX idx_payments_order_id ON payments(order_id);



--- Tabile Join




---- প্রতিটি অর্ডারের কাস্টমারের নাম, প্রোডাক্টের নাম, মোট দাম ও তারিখসহ একটি লিস্ট দেখান
SELECT 
c.name AS name,
p.name AS product_name,
oi.quantity,
oi.unit_price,
(oi.quantity * oi.unit_price) AS subtotal,
o.order_date
FROM customers AS c 
INNER JOIN orders AS o ON c.id = o.customer_id 
INNER JOIN order_items AS oi ON o.id = oi.order_id
INNER JOIN products AS p ON oi.product_id = p.id



--- ক্যাটাগরি অনুযায়ী মোট বিক্রি

SELECT 
c.name AS category_name,
SUM(oi.quantity * oi.unit_price) AS total
FROM
categories AS c 
INNER JOIN products AS p ON c.id = p.category_id
INNER JOIN order_items AS oi ON p.id = oi.product_id
GROUP BY
c.name
ORDER BY total DESC


--- যেসব customer মোট ৫০০০ টাকার বেশি খরচ করেছে

SELECT 
c.id,
c.name AS customer_name,
sum(oi.quantity * oi.unit_price) AS total_spending

FROM customers AS c
INNER JOIN orders AS o ON c.id = o.customer_id
INNER JOIN order_items AS oi on o.id = oi.order_id
GROUP BY c.id, c.name
HAVING SUM(oi.quantity * oi.unit_price) > 5000
ORDER BY total_spending DESC



--- unsold product

SELECT 
p.name AS product_name,
p.description,
p.price,
p.stock

FROM products as p 
LEFT JOIN order_items AS oi ON p.id = oi.product_id WHERE oi.product_id IS NULL



-- প্রোডাক্ট লিস্টে পেজিনেশন করুন

--- 1st Pagination

SELECT *
FROM products
ORDER BY id
LIMIT 10 OFFSET 0;


--- 2nd Pagination

SELECT *
FROM products
ORDER BY id
LIMIT 10 OFFSET 10;



--- 3rd pagination

SELECT *
FROM products
ORDER BY id
LIMIT 10 OFFSET 20;




-- Full Text Search

-- GIN index
CREATE INDEX idx_products_search
ON products
USING GIN (
   to_tsvector('english', description)
);


SELECT
   id,
   name,
   description
FROM products
WHERE to_tsvector('english', description)
      @@ plainto_tsquery('english', 'smartphone');





--- Function

--- get total sales amount
CREATE OR REPLACE FUNCTION get_total_sales()
RETURNS NUMERIC AS $$
BEGIN
   RETURN (
      SELECT COALESCE(SUM(quantity * unit_price), 0)
      FROM order_items
   );
END;
$$ LANGUAGE plpgsql;

SELECT  get_total_sales()


--- products stock status

CREATE OR REPLACE FUNCTION get_stock_status(p_id INT)
RETURNS VARCHAR
AS $$
DECLARE
   product_stock INT;
BEGIN 
   SELECT
   stock INTO product_stock
   FROM products
   WHERE id = p_id;
   if product_stock IS NULL THEN
      RETURN 'Product not found';
   ELSEIF product_stock = 0 THEN
      RETURN 'Out of stock';
   ELSEIF product_stock < 10 THEN
      RETURN 'Low stock';
   ELSE
      RETURN 'In stock';
   END IF;
END;
$$ LANGUAGE PLPGSQL;

SELECT get_stock_status(10) 