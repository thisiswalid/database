CREATE OR REPLACE PROCEDURE print_nmbe()

AS $$ DECLARE
   counter INT := 1;
BEGIN

   LOOP
   RAISE NOTICE 'counting number = %', counter;
   counter := counter + 1;
   EXIT WHEN counter > 100;


   END LOOP;

END;
$$ LANGUAGE PLPGSQL;

CALL print_nmbe();