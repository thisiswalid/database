--- syntex

CREATE OR REPLACE PROCEDURE procedure_name(params)
AS $$ DECLARE 
   -- VARIABLE
BEGIN
   --LOGIC

END;
$$ LANGUAGE PLPGSQL;


--function vs SP

-- CREATE OR REPLACE PROCEDURE
-- params1
-- DECLARE (variables)
-- BEGIN....Logic.......END
-- LANGUAGE plpgsql

-- Function VS SP

-- Function: Value Return করে
-- SP: Value Return করে না

-- Function: SELECT দিয়ে Call হয়