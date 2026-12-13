CREATE OR REPLACE PROCEDURE delete_pro(p_id INT)

AS $$

BEGIN
   DELETE FROM products WHERE id = p_id;

END;
$$ LANGUAGE PLPGSQL;

CALL delete_pro(35)

SELECT * FROM products


-- update

CREATE OR REPLACE PROCEDURE update_pprp(p_id INT, p_stok INT)

AS $$

BEGIN
   UPDATE products SET stock = p_stok WHERE id = p_id;

END;
$$ LANGUAGE PLPGSQL;

CALL update_pprp(34, 50)

SELECT * FROM products