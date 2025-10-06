
-- NIVEL 1 --------------------------------------------------------------------------------------------

-- EJERCICIO 1
-- Creamos la tabla credit_card:
CREATE TABLE credit_card(
id VARCHAR(15) PRIMARY KEY NOT NULL,
iban VARCHAR(50),
pan VARCHAR(40),
pin VARCHAR(10),
cvv VARCHAR(5),
expiring_date VARCHAR(10)
);

-- Después de insertar los valores, consultamos la tabla completa para ver que se han insertado correctamente:
SELECT * FROM credit_card;

-- Asignamos la foreign key en la tabla transaction referenciando a la columna id de la tabla credit_card:
ALTER TABLE transaction
ADD FOREIGN KEY (credit_card_id)
REFERENCES credit_card(id);



-- EJERCICIO 2
-- A través de este comando modificamos la fila:
UPDATE credit_card
SET iban="TR323456312213576817699999"
WHERE id="CcU-2938";

-- Al ejecutar la siguiente consulta, se puede comprobar que el cambio se ha realizado correctamente:
SELECT * FROM credit_card
WHERE id ="CcU-2938";



-- EJERCICIO 3:
-- Añadimos primero los id a la tablas padres, que son las de credit_card y company, porque si no no se podría agregar la fila en la tabla hija, 
-- ya que el CONSTRAINT no lo permitiría.
INSERT INTO credit_card (id)
VALUES("CcU-9999");

INSERT INTO company (id)
VALUES ("b-9999");

-- Finalmente añadimos la fila a la tabla transaction:
INSERT INTO transaction (id, credit_card_id, company_id, user_id, lat, longitude, amount, declined)
VALUES ("108B1D1D-5B23-A76C-55EF-C568E49A99DD", "CcU-9999", "b-9999", "9999", "829.999", "-117.999", "111.11", "0");

-- Realizando la siguiente consulta se puede comprobar que los datos se han introducido correctamente:
SELECT * FROM transaction 
WHERE credit_card_id = "CcU-9999";



-- EJERCICIO 4:
-- Mediante el siguiente comando, eliminamos la columna pan:
ALTER TABLE credit_card
DROP COLUMN pan;


-- NIVEL 2 --------------------------------------------------------------------------------------------

-- EJERCICIO 1:
-- A través del siguiente comando eliminamos de la base de datos el registro:
DELETE FROM transaction
WHERE id = "000447FE-B650-4DCF-85DE-C7ED0EE1CAAD";

-- Al ejecutar la siguiente consulta, podemos ver que el registro se ha borrado correctamente:
SELECT * FROM transaction
WHERE id = "000447FE-B650-4DCF-85DE-C7ED0EE1CAAD";



-- EJERCICIO 2:
-- Creamos una vista llamada VistaMarketing:
CREATE VIEW view_VistaMarketing AS
SELECT c.company_name, c.phone, c.country, ROUND(AVG(t.amount),2) AS media_compra
FROM company c JOIN transaction t
ON c.id = t.company_id
GROUP BY c.id
ORDER BY media_compra DESC;

-- Comprobamos que la consulta se ha creado correctamente:
SELECT * FROM view_vistamarketing;



-- EJERCICIO 3:
-- Filtramos la vista anterior por empresas que están en Alemania:
SELECT * FROM view_vistamarketing
WHERE country = "Germany";



-- NIVEL 3 --------------------------------------------------------------------------------------------

-- EJERCICIO 1:
-- Creamos la tabla data_user:
CREATE TABLE IF NOT EXISTS user (
	id CHAR(10) PRIMARY KEY,
	name VARCHAR(100),
	surname VARCHAR(100),
	phone VARCHAR(150),
	email VARCHAR(150),
	birth_date VARCHAR(100),
	country VARCHAR(150),
	city VARCHAR(150),
	postal_code VARCHAR(100),
	address VARCHAR(255)    
);

-- A continuación ejecutamos el código del archivo "datos introducir sprint3 user".

-- Después modificamos el tipo de dato de la columna id de la tabla user para que sea del mismo tipo que la columna user_id de transaction 
-- porque si no no podremos asignar FOREIGN KEY:
ALTER TABLE user
MODIFY id INT(11);

-- El nombre de la tabla en el diagrama mostrado no es el mismo que el nombre inicial, por lo cual la renombraremos:
RENAME TABLE user TO data_user;

-- Añadimos un registro en la tabla data_user con id 9999:
INSERT INTO data_user (id)
VALUES ("9999");

-- Después definimos que la columna user_id de la tabla transaction sea una FOREIGN KEY de la columna id de la tabla data_user:
ALTER TABLE transaction
ADD FOREIGN KEY (user_id)
REFERENCES data_user(id);

-- De la tabla company eliminamos la columna website:
ALTER TABLE company
DROP COLUMN website;

-- En la tabla credit_card añadimos una columna llamada fecha_actual:
ALTER TABLE credit_card
ADD COLUMN fecha_actual DATE;

-- En mi bd, la id de credit_card y la credit_card_id de transaction tienen el tipo de dato VARCHAR(15), mientras que en el diagrama final 
-- tienen VARCHAR(20), por lo que habrá que modificarlo, y para poder hacerlo hay que eliminar el vínculo entre las tablas.
ALTER TABLE transaction
DROP FOREIGN KEY transaction_ibfk_3;

-- Ahora sí podemos proceder a modificar el tipo de datos de ambas tablas:
ALTER TABLE credit_card
MODIFY id VARCHAR(20);

ALTER TABLE transaction
MODIFY credit_card_id VARCHAR(20);

-- Finalmente volvemos a establecer la columna credit_card_id de la tabla transaction como FOREIGN KEY de la columna id de la tabla credit_card:
ALTER TABLE transaction
ADD FOREIGN KEY (credit_card_id)
REFERENCES credit_card (id);

-- El siguiente paso será modificar algunos tipos de datos de la tabla credit_card.

-- El primer dato que cambiaremos será la cantidad de caracteres que permite el VARCHAR en la columna pin:
ALTER TABLE credit_card
MODIFY pin VARCHAR(4);

-- La columna cvv debe ser numérica y en nuestra bd es VARCHAR:
ALTER TABLE credit_card
MODIFY cvv INT;

-- Pasamos el VARCHAR de expiring_date de 10 a 20:
ALTER TABLE credit_card
MODIFY expiring_date VARCHAR(20);

-- En la tabla data_user cambiamos el nombre de la columna email a personal_email:
ALTER TABLE data_user
CHANGE email personal_email VARCHAR(150);



-- EJERCICIO 2:
-- Creamos la vista llamada “InformeTecnico":
CREATE VIEW InformeTecnico AS
SELECT t.id AS id_transaccion, d.name AS nombre_usuario, d.surname AS apellido_usuario, cr.iban, co.company_name AS nombre_compañia
FROM credit_card cr JOIN transaction t
ON cr.id = t.credit_card_id
JOIN data_user d
ON d.id = t.user_id
JOIN company co
ON co.id = t.company_id
ORDER BY id_transaccion DESC;

-- Comprobamos que la consulta se ha creado correctamente:
SELECT * FROM informetecnico;

