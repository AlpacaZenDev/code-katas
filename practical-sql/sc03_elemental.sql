/* ============================================================
   Segunda ronda de ejercicios con Northwind,
   manteniendo la progresión de la primera práctica.
   ============================================================ */

/* PostgreSQL – Práctica 2 */

/* Nivel: Básico – Intermedio inicial */
/* Base de datos: Northwind */
/* Modalidad: Resolución individual, sin JOIN ni subconsultas inicialmente. */


/* ============================================================
   GRUPO 1. SELECT, DISTINCT Y ALIAS
   Tabla: customers
   ============================================================ */

-- 1. Mostrar el código, nombre de empresa y país de todos los clientes.
SELECT c.customer_id, c.company_name, c.country FROM customers c;

-- 2. Mostrar los diferentes países registrados en customers, sin repetirlos.
SELECT DISTINCT(c.country) FROM customers c ORDER BY c.country ASC;
SELECT DISTINCT c.country FROM customers c ORDER BY c.country; -- Esta es la manera correcta de escribirlo

-- 3. Mostrar los diferentes países y ciudades registrados.
SELECT DISTINCT c.city, c.country FROM customers c ORDER BY c.country, c.city;

-- 4. Mostrar el nombre de empresa utilizando el alias cliente.
SELECT c.company_name AS "Cliente" FROM customers c ORDER BY c.company_name;

-- 5. Mostrar los clientes cuyo contacto tenga el cargo Owner.
SELECT c.company_name AS "Cliente" FROM customers c WHERE c.contact_title LIKE 'Owner';
SELECT c.customer_id AS "Cliente" FROM customers c WHERE c.contact_title = 'Owner' -- Solución recomendada


/* ============================================================
   GRUPO 2. WHERE Y OPERADORES LÓGICOS
   Tabla: products
   ============================================================ */

-- 6. Mostrar los productos cuyo precio sea mayor o igual a 25.
SELECT p.product_id, p.product_name, p.unit_price FROM products p WHERE p.unit_price >= 25;

-- 7. Buscar productos cuyo precio sea inferior a 20 y tengan más de 10 unidades en stock.
SELECT p.product_id, p.product_name, p.unit_price, p.units_in_stock FROM products p WHERE p.unit_price < 20 AND p.units_in_stock > 10;

-- 8. Mostrar productos cuyo precio sea inferior a 15 o superior a 80.
SELECT p.product_id, p.product_name, p.unit_price FROM products p WHERE p.unit_price < 15 OR p.unit_price > 80;

-- 9. Buscar productos que no pertenezcan a la categoría 1.
SELECT p.product_id, p.product_name, p.category_id FROM products p WHERE p.category_id <> 1;

-- 10. Mostrar productos cuyo proveedor (supplier_id) sea 1, 2 o 3.
SELECT p.product_id, p.product_name, p.supplier_id FROM products p WHERE p.supplier_id IN (1, 2, 3); -- Un espacio entre IN y el paréntesis mejora la legibilidad

-- 11. Mostrar productos que no estén descontinuados.
SELECT p.product_id, p.product_name, p.discontinued FROM products p WHERE p.discontinued IN (0); -- Válido, pero mejor usar igualdad simple.
-- SELECT * FROM products p WHERE p.discontinued LIKE '0'; -- por qué no puedo usar like? → LIKE es sólo para comparar textos.
SELECT p.product_id, p.product_name, p.discontinued FROM products p WHERE p.discontinued = '0'; -- Cuando se compara un solo valor, usar igualdad simple es más claro que IN (0);


/* ============================================================
   GRUPO 3. LIKE, IN, BETWEEN Y NULL
   Tabla: customers
   ============================================================ */

-- 12. Buscar clientes cuyo nombre de empresa termine con la palabra Ltd.
SELECT c.customer_id, c.company_name FROM customers c WHERE c.company_name LIKE '%Ltd%';

-- 13. Buscar clientes cuyo nombre de contacto contenga la letra a.
SELECT c.customer_id, c.contact_name FROM customers c WHERE c.contact_name LIKE '%a%';

-- 14. Mostrar clientes cuyo país sea France, Germany o Spain.
SELECT c.customer_id, c.company_name AS "Cliente", c.country FROM customers c WHERE c.country IN('France', 'Germany', 'Spain')

-- 15. Mostrar clientes cuyo campo region no sea NULL.
SELECT c.customer_id, c.contact_name, c.region FROM customers c WHERE c.region IS NOT NULL

/* Tabla: products */

-- 16. Mostrar productos cuyo precio esté entre 15 y 40.
SELECT p.product_id, p.product_name, p.unit_price FROM products p WHERE p.unit_price BETWEEN 15 AND 40 ORDER BY p.unit_price;

-- 17. Buscar productos cuyo nombre comience con C.
SELECT p.product_id, p.product_name FROM products p WHERE p.product_name LIKE 'C%';

-- 18. Mostrar productos cuyo nombre no contenga la palabra Chocolate.
SELECT p.product_id, p.product_name FROM products p WHERE p.product_name NOT LIKE 'Chocolate';

/* ============================================================
   GRUPO 4. ORDER BY Y LIMIT
   Tabla: products
   ============================================================ */

-- 19. Mostrar los cinco productos más baratos.
SELECT p.product_id, p.product_name, p.unit_price FROM products p ORDER BY p.unit_price LIMIT 5;

-- 20. Mostrar los cinco productos con mayor cantidad de unidades en stock.
SELECT p.product_id, p.product_name, p.units_in_stock  FROM products p ORDER BY p.units_in_stock DESC LIMIT 5;

-- 21. Mostrar los productos ordenados primero por categoría y luego por precio descendente.
SELECT p.product_id, p.product_name, p.category_id, p.unit_price FROM products p ORDER BY p.category_id, p.unit_price DESC;

/* Tabla: orders */

-- 22. Mostrar los diez pedidos más recientes.
SELECT o.order_id, o.customer_id, o.order_date FROM orders o ORDER BY o.order_date DESC LIMIT 10;

-- 23. Mostrar los pedidos ordenados por país de destino (ship_country) y fecha de pedido descendente.
SELECT o.order_id, o.customer_id, o.employee_id, o.ship_country, o.order_date FROM orders o ORDER BY o.ship_country, o.order_date DESC;


/* ============================================================
   GRUPO 5. FUNCIONES DE AGREGACIÓN
   Tabla: products
   ============================================================ */

-- 24. Contar cuántos productos están registrados.
-- 25. Calcular el precio promedio de los productos.
-- 26. Obtener el precio máximo y mínimo en una misma consulta.
-- 27. Calcular el total de unidades disponibles en stock (units_in_stock).
-- 28. Contar cuántos productos están descontinuados.

/* Tabla: orders */

-- 29. Obtener la fecha del pedido más antiguo.
-- 30. Obtener la fecha del pedido más reciente.


/* ============================================================
   GRUPO 6. PRIMER ACERCAMIENTO A GROUP BY
   Aquí introduciremos una sintaxis nueva.
   Tabla: products
   ============================================================ */

-- 31. Contar cuántos productos existen por cada categoría.
-- 32. Calcular el precio promedio de los productos por categoría.
-- 33. Mostrar cuántos productos tiene cada proveedor.
-- 34. Obtener el precio máximo de cada categoría.

/* Tabla: orders */

-- 35. Contar cuántos pedidos realizó cada cliente.
-- 36. Contar cuántos pedidos existen por cada país de destino.


/* ============================================================
   REGLAS DE RESOLUCIÓN
   ============================================================ */

-- SELECT y FROM .............. Permitidos
-- WHERE ...................... Permitido
-- DISTINCT ................... Permitido
-- LIKE / ILIKE ............... Permitidos
-- IN / BETWEEN ............... Permitidos
-- ORDER BY / LIMIT ........... Permitidos
-- Funciones agregadas ........ Permitidas
-- GROUP BY ................... Solo desde el grupo 6
-- JOIN ....................... Todavía no
-- Subconsultas ............... Todavía no


/* ============================================================
   METODOLOGÍA DE EVALUACIÓN
   ============================================================ */

-- 1. Resuelves un grupo.
-- 2. Me compartes tus consultas.
-- 3. Califico cada ejercicio.
-- 4. Señalo errores y oportunidades de mejora.
-- 5. No adelanto soluciones de ejercicios que todavía no has intentado.


/* ============================================================
   RECOMENDACIÓN
   ============================================================ */

-- Resuelve los grupos 1 al 5 para consolidar lo aprendido.
-- El grupo 6 representa el siguiente salto conceptual:
-- pasar de consultar registros individuales a obtener
-- información agrupada.

-- No necesitas resolver los 36 ejercicios de una sola vez.
-- Trabaja por grupos.