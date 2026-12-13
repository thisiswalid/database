CREATE OR REPLACE FUNCTION get_products_by_id(p_id INT)
RETURNS TABLE(id INT, name VARCHAR, price NUMERIC, stock INT)

AS $$ BEGIN
   RETURN QUERY 
   SELECT p.id, p.name, p.price, p.stock FROM products AS P WHERE P.id = p_id;

END;
$$ LANGUAGE PLPGSQL;

SELECT * FROM get_products_by_id(6)