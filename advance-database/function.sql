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

SELECT * FROM products;



CREATE OR REPLACE FUNCTION add_product(
   p_name VARCHAR,
   p_slug VARCHAR,
   p_price NUMERIC,
   p_stock INTEGER,
   p_description TEXT
)
RETURNS VARCHAR
AS $$ 
DECLARE
   result VARCHAR;
BEGIN

   INSERT INTO products(name, slug, price, stock, description)
   VALUES(p_name, p_slug, p_price, p_stock, p_description);

   result := 'Success';
   RETURN result;
   EXCEPTION
      WHEN OTHERS THEN
      result := 'ERROR' || SQLERRM;
      RETURN result;
END;
$$ LANGUAGE PLPGSQL;


SELECT add_product('topu', 'details', '34000', 34, 'descriptonahjfa' )


SELECT * FROM products


# update function

CREATE OR REPLACE FUNCTION update_product(p_id INT, p_stock INT)
RETURNS VARCHAR

AS $$ 
BEGIN
   UPDATE products SET stock = p_stock WHERE id = p_id;
   RETURN 'Success';

   EXCEPTION 
   WHEN OTHERS THEN
   RETURN SQLERRM;

END;
$$ LANGUAGE PLPGSQL;

SELECT update_product(1, 20000)


# delete functin
CREATE OR REPLACE FUNCTION delete_products(p_id INT)
RETURNS VARCHAR

AS $$ BEGIN
   DELETE FROM products WHERE id = p_id;
   RETURN 'Deleted';

   EXCEPTION
      WHEN OTHERS THEN
         RETURN SQLERRM;

END;
$$ LANGUAGE PLPGSQL;

SELECT delete_products('DD')

SELECT * FROM products ORDER BY id ASC
