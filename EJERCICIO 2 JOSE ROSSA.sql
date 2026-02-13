--Jose rossa 0909-23-8514
SET SERVEROUTPUT ON
DECLARE
  i NUMBER;
BEGIN
  -- limpiar la tabla
  DELETE FROM cliente;

  -- insertar 10 registros
  i := 1;
  WHILE i <= 10 LOOP
    INSERT INTO cliente (id_cliente, nombre)
    VALUES (i, 'Juan' || i);
    i := i + 1;
  END LOOP;

  COMMIT;
  DBMS_OUTPUT.PUT_LINE('Todo bien, COMMIT hecho.');

EXCEPTION
  WHEN OTHERS THEN
    ROLLBACK;
    DBMS_OUTPUT.PUT_LINE('Error, ROLLBACK ejecutado: ' || SQLERRM);
END;
/