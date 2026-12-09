CREATE OR REPLACE FUNCTION getProducts()
RETURNS TABLE(id INT, name VARCHAR, slug VARCHAR, price NUMERIC, stock INT, description TEXT)
AS $$
BEGIN
   RETURN QUERY
   SELECT p.id, p.name, p.slug, p.price, p.stock, p.description
   FROM products AS p;
END;
$$ LANGUAGE plpgsql; 

SELECT * FROM getproducts()



CREATE OR REPLACE FUNCTION total_products()
RETURNS INTEGER

AS $$ 
DECLARE 
   total INTEGER;
BEGIN
   --Business Login 
   SELECT COUNT(*) INTO total FROM products;
   RETURN total;

END; 
$$ LANGUAGE PLPGSQL;

SELECT * FROM total_products();