USE nexshop_db;

-- 1. Aquí traigo todos los datos de los empleados. Me dijeron que sirve para recursos humanos.
SELECT * FROM empleados;

-- 2. Saco el contacto de los clientes para que marketing les mande correos.
SELECT nombre, apellidos, email, fecha_nacimiento FROM clientes;

-- 3. Busco los pedidos que están en 'pendiente' para que los de logística los preparen rápido.
SELECT id_pedido, id_cliente, fecha_pedido, estado_pedido 
FROM pedidos_online 
WHERE estado_pedido = 'pendiente';

-- 4. Aquí hago un INNER JOIN para buscar portátiles o cosas de gaming. Creo que sirve para el buscador de la web.
SELECT p.id_producto, p.referencia, p.nombre AS producto_nombre, s.nombre AS subcategoria_nombre
FROM productos p
INNER JOIN subcategorias s ON p.id_subcategoria = s.id_subcategoria
WHERE p.nombre LIKE '%Portátil%' OR p.nombre LIKE '%Gaming%';

-- 5. Junto clientes con sus direcciones usando JOIN, pero solo los que se llaman con C.
SELECT c.id_cliente, CONCAT(c.nombre, ' ', c.apellidos) AS cliente_nombre, d.tipo_direccion, d.calle, d.numero, d.ciudad, d.pais
FROM clientes c
INNER JOIN direcciones_clientes d ON c.id_cliente = d.id_cliente
WHERE c.nombre LIKE 'C%';

-- 6. Esto me costó un poco: agrupo ventas de junio de 2026 y calculo el total sumando cantidades y precios.
SELECT p.id_pedido, p.fecha_pedido, CONCAT(c.nombre, ' ', c.apellidos) AS cliente, 
       SUM(d.cantidad) AS total_articulos_pedidos, 
       SUM(d.cantidad * d.precio_unitario_aplicado) AS total_importe_bruto
FROM pedidos_online p
INNER JOIN clientes c ON p.id_cliente = c.id_cliente
INNER JOIN detalles_pedido_online d ON p.id_pedido = d.id_pedido
WHERE p.fecha_pedido BETWEEN '2026-06-01 00:00:00' AND '2026-06-30 23:59:59'
GROUP BY p.id_pedido, p.fecha_pedido, c.nombre, c.apellidos;

-- 7. Saco los productos que valen entre 100 y 1000 euros. Uso BETWEEN porque me parece más limpio.
SELECT p.id_producto, p.nombre AS producto_nombre, cat.nombre AS categoria_nombre, hp.precio_base AS precio_actual
FROM productos p
INNER JOIN subcategorias s ON p.id_subcategoria = s.id_subcategoria
INNER JOIN categorias cat ON s.id_categoria = cat.id_categoria
INNER JOIN historial_precios hp ON p.id_producto = hp.id_producto
WHERE hp.fecha_fin IS NULL AND hp.precio_base BETWEEN 100.00 AND 1000.00;

-- 8. Tuve que usar LEFT JOIN por si algún producto no tiene stock registrado, y COALESCE para poner un 0 en vez de NULL.
SELECT p.id_producto, p.nombre AS producto_nombre, COALESCE(su.cantidad_stock, 0) AS stock_central
FROM productos p
LEFT JOIN stock_ubicaciones su ON p.id_producto = su.id_producto AND su.id_sede = 1
WHERE COALESCE(su.cantidad_stock, 0) < 150;

-- 9. Hago una subconsulta para sumar los puntos de cada cliente y luego los ordeno de menos a más.
SELECT c.id_cliente, CONCAT(c.nombre, ' ', c.apellidos) AS cliente_nombre, 
       (SELECT COALESCE(SUM(mp.cantidad_puntos), 0) 
        FROM movimientos_puntos mp 
        WHERE mp.id_cliente = c.id_cliente) AS saldo_puntos
FROM clientes c
ORDER BY saldo_puntos ASC;

-- 10. Creo una vista para tener los precios que valen hoy en día, y luego la uso para ordenar los productos de más caro a más barato.
CREATE OR REPLACE VIEW vista_precios_vigentes AS
SELECT id_producto, precio_base AS precio_vigente
FROM historial_precios
WHERE fecha_fin IS NULL;
SELECT p.id_producto, p.nombre AS producto_nombre, vpv.precio_vigente
FROM productos p
INNER JOIN vista_precios_vigentes vpv ON p.id_producto = vpv.id_producto
ORDER BY vpv.precio_vigente DESC;

-- 11. Cuento cuántas transferencias autorizó cada empleado usando una subconsulta. Solo muestro los que han hecho alguna.
SELECT e.id_empleado, e.nombre AS empleado_nombre, e.dni,
       (SELECT COUNT(*) 
        FROM transferencias_stock ts 
        WHERE ts.id_empleado_autoriza = e.id_empleado) AS total_transferencias_autorizadas
FROM empleados e
WHERE e.id_empleado IN (SELECT DISTINCT id_empleado_autoriza FROM transferencias_stock)
ORDER BY e.nombre ASC;

-- 12. Actualizo el estado del pedido número 3 a 'en_preparacion'.
UPDATE pedidos_online
SET estado_pedido = 'en_preparacion'
WHERE id_pedido = 3;

-- 13. Vinculo un ticket viejo de tienda física al cliente 2, y luego le meto los 5600 puntos en movimientos_puntos.
UPDATE ventas_fisicas
SET id_cliente = 2
WHERE codigo_ticket = 'TICK-VAL-20260525-099';
INSERT INTO movimientos_puntos (id_cliente, cantidad_puntos, tipo_movimiento, id_venta_fisica)
SELECT 2, 5600, 'ganado', id_venta_fisica
FROM ventas_fisicas
WHERE codigo_ticket = 'TICK-VAL-20260525-099';

-- 14. Esto es un reporte súper largo con JOINs para juntar puntos, pedidos web, compras físicas e incidencias.
SELECT 
    c.id_cliente,
    CONCAT(c.nombre, ' ', c.apellidos) AS cliente_nombre,
    vsc.saldo_puntos_actual AS puntos_fidelidad,
    COUNT(DISTINCT po.id_pedido) AS total_pedidos_online,
    COUNT(DISTINCT vf.id_venta_fisica) AS total_ventas_fisicas,
    MAX(ts.fecha_apertura) AS ultima_incidencia_fecha
FROM clientes c
INNER JOIN vista_saldo_clientes vsc ON c.id_cliente = vsc.id_cliente
LEFT JOIN pedidos_online po ON c.id_cliente = po.id_cliente
LEFT JOIN ventas_fisicas vf ON c.id_cliente = vf.id_cliente
LEFT JOIN tickets_soporte ts ON c.id_cliente = ts.id_cliente
GROUP BY c.id_cliente, c.nombre, c.apellidos, vsc.saldo_puntos_actual;
