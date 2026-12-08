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

SELECT * FROM products;