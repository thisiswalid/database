CREATE OR REPLACE PROCEDURE addd_product(p_name VARCHAR, p_slug VARCHAR, p_price NUMERIC, p_stock INT, p_desc TEXT)

AS $$

BEGIN
   INSERT INTO products(name, slug, price, stock, description)
   VALUES(p_name, p_slug, p_price, p_stock, p_desc);

END;
$$ LANGUAGE PLPGSQL;

CALL addd_product('Test Product', 'test-product', 500, 10, 'This is a test');

SELECT * FROM products