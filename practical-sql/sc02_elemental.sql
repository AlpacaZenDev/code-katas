/*
Reglas de la práctica
- No utilizar JOIN todavía.
- No utilizar subconsultas.
- Resolver cada ejercicio mediante una consulta SQL.
- Utilizar exclusivamente sintaxis compatible con PostgreSQL.
*/

/* Práctica 1: Consultas básicas */

-- 1. Mostrar todos los registros de customers.
SELECT
    *
FROM
    customers c;

-- 2.  Mostrar únicamente customer_id, company_name y city.
SELECT
    customer_id
    , company_name
    , city
FROM
    customers c;

-- 3. Buscar los clientes que pertenecen a la ciudad de London.
SELECT
    *
FROM
    customers c
WHERE
    c.city = 'London';

-- 4. Mostrar los clientes cuyo país sea Germany.
SELECT
    *
FROM
    customers c
WHERE
    c.country = 'Germany'; 

-- 5. Buscar los clientes cuyo nombre de empresa comience con la letra A.
SELECT
    *
FROM
    customers c
WHERE
    c.company_name LIKE 'A%';

-- 6. Mostrar los clientes cuyo campo region sea NULL.
SELECT
    *
FROM
    customers c
WHERE
    c.region IS NULL;


/* Práctica 2: Filtros y operadores */

-- 7. Mostrar los productos cuyo precio (unit_price) sea mayor que 20.
SELECT
    *
FROM
    products p
WHERE
    p.unit_price > 20;


-- 8. Buscar productos con precios entre 10 y 50.
SELECT
    *
FROM
    products p
WHERE
    p.unit_price BETWEEN 10 AND 50;


-- 9. Mostrar productos que pertenezcan a las categorías 1, 3 o 5.
SELECT
    *
FROM
    products p
WHERE
    p.category_id IN(1, 3, 5);


-- 10. Buscar productos cuyo nombre contenga la palabra Chai.
SELECT
    *
FROM
    products p
WHERE
    p.product_name LIKE '%Chai%';


-- 11. Mostrar productos que tengan existencias (units_in_stock) inferiores a 10.
SELECT
    *
FROM
    products p
WHERE
    p.units_in_stock < 10;


-- 12. Mostrar productos descontinuados (discontinued = 1).
SELECT
    *
FROM
    products p
WHERE
    p.discontinued = 1;

/*Práctica 3: Ordenamiento y limitación
Tabla: orders
*/
--13. Mostrar los pedidos ordenados por fecha, del más reciente al más antiguo.
SELECT
    *
FROM
    orders o
ORDER BY
    o.order_date DESC;

--14. Mostrar los primeros 5 pedidos.
SELECT
    *
FROM
    orders o
ORDER BY
    o.order_date ASC
LIMIT 5;
-- ! Observación: el enunciado es ambiguo.

--15. Mostrar los 10 productos más caros.
SELECT
    product_id
    , product_name
    , unit_price
FROM
    products p
ORDER BY
    p.unit_price DESC
LIMIT 10;

--16. Mostrar los clientes ordenados alfabéticamente por nombre de empresa.
SELECT
    customer_id
    , contact_name
    , company_name
FROM
    customers c
ORDER BY
    c.company_name ASC;

/*Práctica 4: Funciones de agregación
Tabla: products*/
--17. Calcular cuántos productos existen.
SELECT count(*) FROM products p;

--18. Obtener el precio promedio de los productos.
SELECT AVG(unit_price) FROM products p;

--19. Encontrar el producto más caro.
SELECT MAX(unit_price) FROM products p; -- Retorna todos los productos si el máximo valor coincide.
SELECT p.product_id, p.product_name, p.unit_price FROM products p ORDER BY p.unit_price DESC LIMIT 1; -- ! No recomendable pues siempre retorna 1 registro.
SELECT product_id, product_name, unit_price FROM products p WHERE p.unit_price = (SELECT MAX(p2.unit_price) FROM products p2); 

--20. Encontrar el producto más barato.
SELECT p.unit_price, p.product_name FROM  products p ORDER BY p.unit_price ASC LIMIT 1;
SELECT MIN(p.unit_price) FROM products p;
SELECT product_id, product_name, unit_price FROM products p WHERE p.unit_price = (SELECT MIN(p2.unit_price) FROM products p2);

/*Tabla: orders*/
--21. Contar cuántos pedidos existen.
SELECT count(*) FROM orders o;
SELECT * FROM orders o;

--22. Obtener la fecha del pedido más reciente.
SELECT o.customer_id, o.order_id, o.order_date FROM orders o WHERE o.order_date = (SELECT MAX(o2.order_date) FROM orders o2);
SELECT MAX(o.order_date) FROM orders o;





