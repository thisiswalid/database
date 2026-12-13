CREATE OR REPLACE PROCEDURE get_products(p_id INT)

AS $$
DECLARE
   p_name VARCHAR;

BEGIN
   SELECT name into p_name FROM products WHERE id = p_id;

   RAISE NOTICE 'product name: %', p_name;

END;
$$ LANGUAGE PLPGSQL;


CALL get_products(3)