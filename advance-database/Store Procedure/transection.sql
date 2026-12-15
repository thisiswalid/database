CREATE OR REPLACE PROCEDURE trans_stock(
   source_id INT, ---stock Decrease
   destination_id INT, ---- stock increase
   quantity INT --- stock quantity
)

AS $$
BEGIN
   ----Stock Decrease Action 01 
   UPDATE products SET stock = stock - quantity WHERE id = source_id;

   ----Stock increase. Action 02 
   UPDATE products SET stock = stock + quantity WHERE id = destination_id;


   --- Commit
   COMMIT;


END
$$ LANGUAGE PLPGSQL;

SELECT * FROM products



CALL trans_stock(3,4,10)