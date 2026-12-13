CREATE OR REPLACE PROCEDURE show_products()

AS $$ DECLARE
   --variable
BEGIN
   --Process
   RAISE NOTICE 'This is a Notice';
   RAISE INFO 'This is a Info';
   RAISE WARNING 'This is a Warning';
   RAISE EXCEPTION 'This is a Error';

END;
$$ LANGUAGE plpgsql;

CALL show_products();