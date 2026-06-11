USE nexshop_db;

-- Apago las foreign keys un momento porque si no no me deja borrar los datos de las tablas
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE movimientos_puntos;
TRUNCATE TABLE valoraciones_productos;
TRUNCATE TABLE tickets_soporte;
TRUNCATE TABLE detalles_devolucion_fisica;
TRUNCATE TABLE devoluciones_fisicas;
TRUNCATE TABLE detalles_venta_fisica;
TRUNCATE TABLE ventas_fisicas;
TRUNCATE TABLE detalles_envio;
TRUNCATE TABLE envios;
TRUNCATE TABLE detalles_pedido_online;
TRUNCATE TABLE pedidos_online;
TRUNCATE TABLE direcciones_clientes;
TRUNCATE TABLE clientes;
TRUNCATE TABLE promociones_productos;
TRUNCATE TABLE promociones;
TRUNCATE TABLE historial_precios;
TRUNCATE TABLE condiciones_proveedores;
TRUNCATE TABLE proveedores;
TRUNCATE TABLE transferencias_stock;
TRUNCATE TABLE stock_ubicaciones;
TRUNCATE TABLE productos;
TRUNCATE TABLE subcategorias;
TRUNCATE TABLE categorias;
TRUNCATE TABLE empleados;
TRUNCATE TABLE sedes;
-- Las vuelvo a activar para que todo siga funcionando bien
SET FOREIGN_KEY_CHECKS = 1;

-- Meto primero las sedes
INSERT INTO sedes (id_sede, nombre, tipo, ciudad, direccion) VALUES
(1, 'Central Logística Valencia', 'almacen_central', 'Valencia', 'Av. del Metal, 45, Pol. Ind. Vara de Quart'),
(2, 'NexShop Valencia', 'tienda', 'Valencia', 'Calle de Colón, 12'),
(3, 'NexShop Madrid', 'tienda', 'Madrid', 'Calle de Gran Vía, 38'),
(4, 'NexShop Barcelona', 'tienda', 'Barcelona', 'Passeig de Gràcia, 54');

-- Aquí meto los 47 empleados repartidos por las sedes, como me pidieron
INSERT INTO empleados (id_empleado, nombre, dni, email_corporativo, fecha_incorporacion, id_sede) VALUES
(1, 'Ana Ferrer', '12345678A', 'a.ferrer@nexshop.es', '2015-06-15', 1),
(2, 'David Cano', '23456789B', 'd.cano@nexshop.es', '2015-07-01', 1),
(3, 'Laura Pons', '34567890C', 'l.pons@nexshop.es', '2016-01-10', 1),
(4, 'Sergio Blanco', '45678901D', 's.blanco@nexshop.es', '2016-03-01', 1),
(5, 'Carlos Ruiz', '56789012E', 'c.ruiz@nexshop.es', '2017-02-15', 1),
(6, 'Elena Gomez', '67890123F', 'e.gomez@nexshop.es', '2017-05-10', 1),
(7, 'Javier Martin', '78901234G', 'j.martin@nexshop.es', '2018-09-01', 1),
(8, 'Marta Sanz', '89012345H', 'm.sanz@nexshop.es', '2018-11-15', 1),
(9, 'Pedro Lopez', '90123456I', 'p.lopez@nexshop.es', '2019-01-20', 1),
(10, 'Lucia Fernandez', '01234567J', 'l.fernandez@nexshop.es', '2019-04-05', 1),
(11, 'Antonio Garcia', '11223344K', 'a.garcia@nexshop.es', '2019-08-12', 1),
(12, 'Isabel Torres', '22334455L', 'i.torres@nexshop.es', '2020-02-18', 1),
(13, 'Miguel Angel', '33445566M', 'm.angel@nexshop.es', '2020-06-01', 1),
(14, 'Francisco Jose', '44556677N', 'f.jose@nexshop.es', '2020-10-15', 1),
(15, 'Sonia Marin', '55667788O', 's.marin@nexshop.es', '2021-03-22', 1),
(16, 'Jorge Herrera', '66778899P', 'j.herrera@nexshop.es', '2021-09-05', 1),
(17, 'Alicia Vega', '77889900Q', 'a.vega@nexshop.es', '2022-01-15', 1),
(18, 'Roberto Soler', '88990011R', 'r.soler@nexshop.es', '2015-08-01', 2),
(19, 'Belen Gil', '99001122S', 'b.gil@nexshop.es', '2016-04-12', 2),
(20, 'Juan Muñoz', '00112233T', 'j.munoz@nexshop.es', '2017-10-01', 2),
(21, 'Maria Jose', '11002233U', 'mj.sanchez@nexshop.es', '2018-03-20', 2),
(22, 'Raul Castro', '22003344V', 'r.castro@nexshop.es', '2019-06-15', 2),
(23, 'Silvia Ortis', '33004455W', 's.ortis@nexshop.es', '2020-05-10', 2),
(24, 'Vicente Mas', '44005566X', 'v.mas@nexshop.es', '2021-02-01', 2),
(25, 'Laura Giner', '55006677Y', 'l.giner@nexshop.es', '2021-11-15', 2),
(26, 'Tomas Belenguer', '66007788Z', 't.belenguer@nexshop.es', '2022-07-01', 2),
(27, 'Cristina Valls', '77008899A', 'c.valls@nexshop.es', '2023-01-10', 2),
(28, 'Alvaro Gimenez', '88009900B', 'a.gimenez@nexshop.es', '2015-10-05', 3),
(29, 'Nuria Diaz', '99000011C', 'n.diaz@nexshop.es', '2016-09-01', 3),
(30, 'Diego Ortiz', '00221133D', 'd.ortiz@nexshop.es', '2018-01-15', 3),
(31, 'Patricia Lara', '11220044E', 'p.lara@nexshop.es', '2018-07-22', 3),
(32, 'Manuel Perez', '22330055F', 'm.perez@nexshop.es', '2019-11-01', 3),
(33, 'Sandra Lopez', '33440066G', 's.lopez@nexshop.es', '2020-09-10', 3),
(34, 'Fernando Ramos', '44550077H', 'f.ramos@nexshop.es', '2021-05-18', 3),
(35, 'Monica Santos', '55660088I', 'm.santos@nexshop.es', '2022-03-01', 3),
(36, 'Ruben Carrasco', '66770099J', 'r.carrasco@nexshop.es', '2022-10-15', 3),
(37, 'Esther Ruiz', '77880000K', 'e.ruiz.madrid@nexshop.es', '2023-04-01', 3),
(38, 'Jaume Pujol', '88991100L', 'j.pujol@nexshop.es', '2015-11-20', 4),
(39, 'Montserrat Vila', '99002211M', 'm.vila@nexshop.es', '2016-11-01', 4),
(40, 'Jordi Serra', '00332244N', 'j.serra@nexshop.es', '2017-12-10', 4),
(41, 'Laia Martinez', '11330055O', 'l.martinez@nexshop.es', '2018-05-15', 4),
(42, 'Marc Costa', '22440066P', 'm.costa@nexshop.es', '2019-10-01', 4),
(43, 'Neus Vidal', '33550077Q', 'n.vidal@nexshop.es', '2020-07-22', 4),
(44, 'Albert Soler', '44660088R', 'a.soler.bcn@nexshop.es', '2021-04-12', 4),
(45, 'Mireia Balaguer', '55770099S', 'm.balaguer@nexshop.es', '2022-02-18', 4),
(46, 'Pau Claris', '66880000T', 'p.claris@nexshop.es', '2022-11-01', 4),
(47, 'Gemma Fluvià', '77990011U', 'g.fluvia@nexshop.es', '2023-06-01', 4);

-- Meto las categorías, subcategorías y unos cuantos productos de prueba
INSERT INTO categorias (id_categoria, nombre) VALUES
(1, 'Informática'),
(2, 'Telefonía'),
(3, 'Imagen y Sonido');

INSERT INTO subcategorias (id_subcategoria, nombre, id_categoria) VALUES
(1, 'Portátiles', 1),
(2, 'Tablets', 1),
(3, 'Smartphones', 2),
(4, 'Auriculares', 3),
(5, 'Televisores', 3);

INSERT INTO productos (id_producto, referencia, nombre, descripcion, id_subcategoria) VALUES
(1, 'PROD-PORT-GAME-01', 'Portátil Gaming Asus ROG Zephyrus', 'Portátil Gaming con Ryzen 9, 32GB RAM, 1TB SSD, RTX 4080.', 1),
(2, 'PROD-PORT-OFIC-02', 'Portátil HP ProBook 450 G9', 'Portátil ideal para oficina e informática básica, Intel i5, 16GB RAM, 512GB SSD.', 1),
(3, 'PROD-PORT-ULTR-03', 'Portátil LG Gram 14Z90Q', 'Portátil ultraligero de menos de 1kg, Intel i7, 16GB RAM, 1TB SSD.', 1),
(4, 'PROD-TABL-APPL-04', 'iPad Air 10.9 M1', 'Tablet Apple iPad Air de 5ª Generación, chip M1, 64GB WiFi.', 2),
(5, 'PROD-TABL-SAMS-05', 'Samsung Galaxy Tab S8', 'Tablet Android de gama alta, Pantalla 11", 128GB, Octa-Core.', 2),
(6, 'PROD-TEL-APPL-06', 'iPhone 14 Pro Max 256GB', 'Teléfono móvil inteligente Apple con chip A16 Bionic.', 3),
(7, 'PROD-TEL-SAMS-07', 'Samsung Galaxy S23 Ultra', 'Teléfono móvil inteligente con cámara de 200MP y S-Pen.', 3),
(8, 'PROD-TEL-XIAO-08', 'Xiaomi Redmi Note 12 Pro', 'Teléfono móvil inteligente de gama media, 8GB RAM, 256GB.', 3),
(9, 'PROD-SON-SONY-09', 'Auriculares Sony WH-1000XM5', 'Auriculares de diadema inalámbricos con cancelación de ruido líder.', 4),
(10, 'PROD-SON-APPL-10', 'AirPods Pro 2ª Generación', 'Auriculares in-ear con cancelación activa de ruido.', 4),
(11, 'PROD-TV-LG-11', 'Smart TV LG OLED 55C2', 'Televisor OLED de 55 pulgadas, resolución 4K UHD, HDR10.', 5),
(12, 'PROD-TV-SAMS-12', 'Smart TV Samsung Neo QLED 65"', 'Televisor de 65 pulgadas con tecnología Quantum Matrix 4K.', 5);

-- Meto el stock de los productos. Pongo algunos a 0 para probar cuando no quede stock
INSERT INTO stock_ubicaciones (id_producto, id_sede, cantidad_stock) VALUES
(1, 1, 100),
(1, 2, 5),
(1, 3, 2),
(1, 4, 0),
(2, 1, 150),
(2, 2, 15),
(2, 3, 10),
(2, 4, 12),
(3, 1, 80),
(3, 2, 8),
(3, 3, 4),
(3, 4, 6),
(4, 1, 200),
(4, 2, 25),
(4, 3, 20),
(4, 4, 18),
(5, 1, 120),
(5, 2, 12),
(5, 3, 8),
(5, 4, 10),
(6, 1, 300),
(6, 2, 30),
(6, 3, 45),
(6, 4, 35),
(7, 1, 250),
(7, 2, 22),
(7, 3, 18),
(7, 4, 24),
(8, 1, 500),
(8, 2, 50),
(8, 3, 48),
(8, 4, 60),
(9, 1, 150),
(9, 2, 12),
(9, 3, 15),
(9, 4, 14),
(10, 1, 400),
(10, 2, 40),
(10, 3, 38),
(10, 4, 42),
(11, 1, 50),
(11, 2, 4),
(11, 3, 3),
(11, 4, 2),
(12, 1, 40),
(12, 2, 2),
(12, 3, 2),
(12, 4, 1);

-- He puesto tres transferencias de stock para tener algo de historial
INSERT INTO transferencias_stock (id_transferencia, fecha, id_sede_origen, id_sede_destino, id_producto, cantidad, id_empleado_autoriza) VALUES
('1', '2026-05-10 09:30:00', 1, 4, 1, 5, 2),
('2', '2026-05-15 14:20:00', 2, 3, 6, 2, 18),
('3', '2026-06-01 11:00:00', 1, 2, 10, 20, 2);

-- Añado algunos proveedores y las condiciones que tenemos con ellos
INSERT INTO proveedores (id_proveedor, nombre, cif, telefono, id_empleado_representante) VALUES
(1, 'TechDistributor S.L.', 'B12345678', '963456789', 7),
(2, 'GlobalDevices Corp', 'A98765432', '+34600111222', 8),
(3, 'EuroTrade Electronics', 'B55566677', '915678901', 7);

INSERT INTO condiciones_proveedores (id_condicion, id_producto, id_proveedor, precio_coste, plazo_entrega_dias, fecha_inicio, fecha_fin) VALUES
(1, 1, 1, 1600.00, 3, '2025-01-01', '2025-12-31'),
(2, 1, 1, 1550.00, 2, '2026-01-01', NULL),
(3, 1, 2, 1580.00, 5, '2026-01-01', NULL),
(4, 6, 2, 900.00, 4, '2025-06-01', '2026-05-31'),
(5, 6, 2, 880.00, 3, '2026-06-01', NULL),
(6, 6, 3, 910.00, 2, '2026-01-01', NULL),
(7, 10, 3, 150.00, 1, '2026-01-01', NULL);

-- Historial de precios de venta al público
INSERT INTO historial_precios (id_precio_hist, id_producto, precio_base, fecha_inicio, fecha_fin) VALUES
(1, 1, 2199.99, '2025-01-01', '2025-12-31'),
(2, 1, 1999.99, '2026-01-01', NULL),
(3, 2, 799.99, '2025-01-01', NULL),
(4, 6, 1299.99, '2025-01-01', '2026-02-28'),
(5, 6, 1199.99, '2026-03-01', NULL),
(6, 9, 399.99, '2025-01-01', '2026-04-30'),
(7, 9, 349.99, '2026-05-01', NULL),
(8, 10, 279.99, '2026-01-01', NULL);

-- Añado las promociones y qué productos entran en cada una
INSERT INTO promociones (id_promocion, nombre, fecha_inicio, fecha_fin) VALUES
(1, 'Campaña Cumpleaños NexShop 2026', '2026-03-01', '2026-03-15'),
(2, 'Black Friday Anticipado 2026', '2026-11-20', '2026-11-30'),
(3, 'Día de la Tecnología (Junio 2026)', '2026-06-05', '2026-06-15');

INSERT INTO promociones_productos (id_promocion, id_producto, descuento_porcentaje) VALUES
(1, 6, 10.00),
(1, 10, 15.00),
(2, 1, 20.00),
(2, 11, 25.00),
(3, 1, 15.00),
(3, 4, 10.00),
(3, 10, 20.00);

-- Meto unos clientes con sus direcciones para hacer las pruebas de compra
INSERT INTO clientes (id_cliente, nombre, apellidos, email, contrasena_hash, fecha_nacimiento) VALUES
(1, 'Carlos', 'García Pérez', 'c.garcia@gmail.com', 'hash_pass_123', '1990-03-12'),
(2, 'Maria', 'López Fernández', 'maria.lopez@yahoo.es', 'hash_pass_456', '1985-07-22'),
(3, 'Javier', 'Sánchez Gomez', 'javi.sanchez@hotmail.com', 'hash_pass_789', '1995-12-05'),
(4, 'Laura', 'Martín Soler', 'laura.martin@gmail.com', 'hash_pass_000', '1992-06-08'),
(5, 'David', 'Ortega Ruiz', 'd.ortega@gmail.com', 'hash_pass_999', '1988-10-14');

INSERT INTO direcciones_clientes (id_direccion, id_cliente, tipo_direccion, calle, numero, piso, codigo_postal, ciudad, pais) VALUES
(1, 1, 'domicilio', 'Calle Mayor', '15', '3º B', '46001', 'Valencia', 'España'),
(2, 1, 'trabajo', 'Av. de Aragón', '24', 'Sede Tech', '46021', 'Valencia', 'España'),
(3, 2, 'domicilio', 'Calle Gran Vía', '142', '1º A', '28013', 'Madrid', 'España'),
(4, 3, 'domicilio', 'Carrer de Balmes', '88', '2º 2ª', '08008', 'Barcelona', 'España'),
(5, 3, 'otra', 'Carrer de Mallorca', '345', 'Ático', '08013', 'Barcelona', 'España'),
(6, 4, 'domicilio', 'Calle Colón', '5', '4º', '46004', 'Valencia', 'España');

-- Aquí meto los pedidos online y sus envíos
-- He tenido que dividir el pedido 1 en dos envíos porque los productos salen de almacenes distintos
INSERT INTO pedidos_online (id_pedido, id_cliente, fecha_pedido, estado_pedido, id_direccion_entrega) VALUES
(1, 1, '2026-06-06 10:15:00', 'enviado', 1);

INSERT INTO detalles_pedido_online (id_detalle_pedido, id_pedido, id_producto, cantidad, precio_unitario_aplicado, descuento_aplicado) VALUES
(1, 1, 1, 1, 1999.99, 300.00),
(2, 1, 10, 1, 279.99, 56.00);

INSERT INTO envios (id_envio, id_pedido, id_sede_origen, numero_seguimiento, transportista, fecha_estimada_entrega, estado_envio) VALUES
(1, 1, 3, 'TRACK-ASUS-9911', 'SEUR', '2026-06-09', 'en_transito'),
(2, 1, 1, 'TRACK-AIRP-9922', 'MRW', '2026-06-08', 'entregado');

INSERT INTO detalles_envio (id_envio, id_producto, cantidad) VALUES
(1, 1, 1),
(2, 10, 1);

INSERT INTO pedidos_online (id_pedido, id_cliente, fecha_pedido, estado_pedido, id_direccion_entrega) VALUES
(2, 2, '2026-03-05 18:40:00', 'entregado', 3);

INSERT INTO detalles_pedido_online (id_detalle_pedido, id_pedido, id_producto, cantidad, precio_unitario_aplicado, descuento_aplicado) VALUES
(3, 2, 6, 1, 1199.99, 120.00);

INSERT INTO envios (id_envio, id_pedido, id_sede_origen, numero_seguimiento, transportista, fecha_estimada_entrega, estado_envio) VALUES
(3, 2, 1, 'TRACK-IPH-8800', 'DHL', '2026-03-08', 'entregado');

INSERT INTO detalles_envio (id_envio, id_producto, cantidad) VALUES
(3, 6, 1);

INSERT INTO pedidos_online (id_pedido, id_cliente, fecha_pedido, estado_pedido, id_direccion_entrega) VALUES
(3, 3, '2026-06-08 12:00:00', 'pendiente', 4);

INSERT INTO detalles_pedido_online (id_detalle_pedido, id_pedido, id_producto, cantidad, precio_unitario_aplicado, descuento_aplicado) VALUES
(4, 3, 2, 1, 799.99, 0.00);

-- Registro algunas ventas físicas en tienda y una devolución
INSERT INTO ventas_fisicas (id_venta_fisica, id_cliente, id_sede_tienda, id_empleado_vendedor, fecha_venta, codigo_ticket) VALUES
(1, 1, 3, 30, '2026-05-20 17:30:00', 'TICK-MAD-20260520-001');

INSERT INTO detalles_venta_fisica (id_detalle_venta, id_venta_fisica, id_producto, cantidad, precio_unitario_aplicado) VALUES
(1, 1, 9, 1, 349.99);

INSERT INTO ventas_fisicas (id_venta_fisica, id_cliente, id_sede_tienda, id_empleado_vendedor, fecha_venta, codigo_ticket) VALUES
(2, NULL, 2, 20, '2026-05-25 11:15:00', 'TICK-VAL-20260525-099');

INSERT INTO detalles_venta_fisica (id_detalle_venta, id_venta_fisica, id_producto, cantidad, precio_unitario_aplicado) VALUES
(2, 2, 10, 2, 279.99);

INSERT INTO ventas_fisicas (id_venta_fisica, id_cliente, id_sede_tienda, id_empleado_vendedor, fecha_venta, codigo_ticket) VALUES
(3, 3, 4, 41, '2026-06-02 19:10:00', 'TICK-BCN-20260602-044');

INSERT INTO detalles_venta_fisica (id_detalle_venta, id_venta_fisica, id_producto, cantidad, precio_unitario_aplicado) VALUES
(3, 3, 4, 1, 450.00);

INSERT INTO devoluciones_fisicas (id_devolucion, id_venta_fisica, fecha_devolucion, id_empleado_autoriza) VALUES
(1, 3, '2026-06-03 10:00:00', 38);

INSERT INTO detalles_devolucion_fisica (id_devolucion, id_producto, cantidad) VALUES
(1, 4, 1);

-- Meto un par de tickets de soporte para ver si funciona la atención al cliente
INSERT INTO tickets_soporte (id_ticket, asunto, descripcion, fecha_apertura, estado, id_empleado_agente, id_cliente, id_pedido_online, fecha_cierre, resolucion_nota) VALUES
(1, 'Retraso en entrega Asus ROG', 'El cliente indica que el portátil no ha llegado en la fecha estimada.', '2026-06-08 09:00:00', 'en_gestion', 9, 1, 1, NULL, NULL),
(2, 'Consulta de puntos de fidelidad', 'El cliente quiere saber cómo canjear sus puntos acumulados.', '2026-05-15 10:00:00', 'resuelto', 10, 2, NULL, '2026-05-15 11:30:00', 'Se le explica que cada 100 puntos equivalen a 1€ de descuento en el checkout.');

-- Añado algunas opiniones de clientes sobre los productos
INSERT INTO valoraciones_productos (id_valoracion, id_cliente, id_producto, puntuacion, comentario, fecha_valoracion, es_compra_verificada) VALUES
(1, 1, 1, 5, 'Una bestia de portátil. Rendimiento excelente en juegos y diseño 3D.', '2026-06-08 20:00:00', TRUE),
(2, 2, 6, 4, 'Muy buen teléfono, la cámara es fantástica, aunque la batería podría durar un poco más.', '2026-03-10 12:00:00', TRUE),
(3, 3, 9, 5, 'Cancelación de ruido impresionante. Cómodos para llevar todo el día.', '2026-02-15 14:00:00', FALSE);

-- Al final meto los puntos de fidelización de los clientes. He calculado a mano los puntos de cada compra.
INSERT INTO movimientos_puntos (id_movimiento, id_cliente, fecha, cantidad_puntos, tipo_movimiento, id_pedido_online, id_venta_fisica) VALUES
(1, 1, '2026-06-06 10:15:00', 19240, 'ganado', 1, NULL),
(2, 1, '2026-05-20 17:30:00', 3500, 'ganado', NULL, 1),
(3, 2, '2026-03-05 18:40:00', 10799, 'ganado', 2, NULL),
(4, 2, '2026-03-25 12:00:00', -2000, 'canjeado', NULL, NULL),
(5, 3, '2026-06-02 19:10:00', 4500, 'ganado', NULL, 3),
(6, 3, '2026-06-03 10:00:00', -4500, 'canjeado', NULL, NULL);
