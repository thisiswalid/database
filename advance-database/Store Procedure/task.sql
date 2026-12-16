-- আজকের ৫ মিনিটের অনুশীলন: view + function
-- একটা করে query বেছে চালাও, পুরো ফাইল একসঙ্গে চালিয়ো না।

-- ১) সব অর্ডার একসঙ্গে দেখো
-- SELECT * FROM order_details ORDER BY order_id;

-- ২) শুধু ৩ নম্বর অর্ডারটা input দিয়ে আনো
-- SELECT * FROM get_order_details(3);

-- ৩) নতুন জিনিস: যেসব গ্রাহক এখনো কোনো অর্ডার করেনি
-- LEFT JOIN বাম টেবিলের সবাইকে রাখে, মিল না থাকলে ডান দিক NULL হয়।
-- তাই o.id IS NULL মানেই ওই গ্রাহকের কোনো অর্ডার নেই।
-- SELECT c.id, c.name, c.city
-- FROM customers c
-- LEFT JOIN orders o ON o.customer_id = c.id
-- WHERE o.id IS NULL;

-- ৪) সবচেয়ে বেশি টাকার কেনাকাটা করা গ্রাহক
-- SELECT * FROM customer_order_summary LIMIT 1;

-- নিজে চেষ্টা করো:
-- একই LEFT JOIN ব্যবহার করে বের করো কোন পণ্যগুলো এখনো কেউ কেনেনি।
-- ইঙ্গিত: বাম টেবিল হবে products, ডান টেবিল orders,
-- আর শর্ত হবে o.id IS NULL।

---task 1:
SELECT * FROM order_details ORDER BY order_id

--- task : 2

CREATE OR REPLACE FUNCTION get_order_details(p_order_id INT)
RETURNS TABLE(
   order_id BIGINT,
   customer_name VARCHAR,   
   city VARCHAR,
   product_name VARCHAR,
   quantity INT,
   price NUMERIC,
   total_amount NUMERIC
)

AS $$
BEGIN
   RETURN QUERY
   SELECT * FROM order_details AS od WHERE od.order_id = p_order_id;
END;
$$ LANGUAGE PLPGSQL;

SELECT * FROM order_details

SELECT * FROM get_order_details(3)

---task : 3

CREATE View null_order AS
SELECT 
c.id,
c.name,
c.city
FROM customers AS c LEFT JOIN orders AS o ON c.id = o.customer_id WHERE o.id IS NULL;

SELECT * FROM null_order;

--- task: 4

CREATE View unsold_products  AS
SELECT
p.id AS product_id,
p.name AS product_name,
p.price AS product_price,
p.stock As product_stock
FROM products AS p LEFT JOIN orders AS o ON p.id = o.product_id WHERE o.id IS NULL;

SELECT * FROM unsold_products ;
