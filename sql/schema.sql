CREATE DATABASE IF NOT EXISTS nexshop_db;
USE nexshop_db;

-- Apago esto un momento porque si no, al borrar las tablas me sale error de clave foránea.
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS movimientos_puntos;
DROP TABLE IF EXISTS valoraciones_productos;
DROP TABLE IF EXISTS tickets_soporte;
DROP TABLE IF EXISTS detalles_devolucion_fisica;
DROP TABLE IF EXISTS devoluciones_fisicas;
DROP TABLE IF EXISTS detalles_venta_fisica;
DROP TABLE IF EXISTS ventas_fisicas;
DROP TABLE IF EXISTS detalles_envio;
DROP TABLE IF EXISTS envios;
DROP TABLE IF EXISTS detalles_pedido_online;
DROP TABLE IF EXISTS pedidos_online;
DROP TABLE IF EXISTS direcciones_clientes;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS promociones_productos;
DROP TABLE IF EXISTS promociones;
DROP TABLE IF EXISTS historial_precios;
DROP TABLE IF EXISTS condiciones_proveedores;
DROP TABLE IF EXISTS proveedores;
DROP TABLE IF EXISTS transferencias_stock;
DROP TABLE IF EXISTS stock_ubicaciones;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS subcategorias;
DROP TABLE IF EXISTS categorias;
DROP TABLE IF EXISTS empleados;
DROP TABLE IF EXISTS sedes;

-- Las vuelvo a activar para que la base de datos funcione bien y no se rompa nada.
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE sedes (
    id_sede INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    tipo VARCHAR(20) NOT NULL,
    ciudad VARCHAR(100) NOT NULL,
    direccion VARCHAR(255) NOT NULL,
    CONSTRAINT chk_sede_tipo CHECK (tipo IN ('tienda', 'almacen_central'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE empleados (
    id_empleado INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    dni VARCHAR(20) NOT NULL UNIQUE,
    email_corporativo VARCHAR(150) NOT NULL UNIQUE,
    fecha_incorporacion DATE NOT NULL,
    id_sede INT NOT NULL,
    CONSTRAINT fk_empleados_sede FOREIGN KEY (id_sede) REFERENCES sedes(id_sede) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE subcategorias (
    id_subcategoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    id_categoria INT NOT NULL,
    CONSTRAINT fk_subcategorias_categoria FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE productos (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    referencia VARCHAR(50) NOT NULL UNIQUE,
    nombre VARCHAR(150) NOT NULL,
    descripcion TEXT NULL,
    id_subcategoria INT NOT NULL,
    CONSTRAINT fk_productos_subcategoria FOREIGN KEY (id_subcategoria) REFERENCES subcategorias(id_subcategoria) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE stock_ubicaciones (
    id_producto INT NOT NULL,
    id_sede INT NOT NULL,
    cantidad_stock INT NOT NULL DEFAULT 0,
    PRIMARY KEY (id_producto, id_sede),
    CONSTRAINT fk_stock_producto FOREIGN KEY (id_producto) REFERENCES productos(id_producto) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_stock_sede FOREIGN KEY (id_sede) REFERENCES sedes(id_sede) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_stock_cantidad CHECK (cantidad_stock >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE transferencias_stock (
    id_transferencia INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_sede_origen INT NOT NULL,
    id_sede_destino INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    id_empleado_autoriza INT NOT NULL,
    CONSTRAINT fk_transferencias_origen FOREIGN KEY (id_sede_origen) REFERENCES sedes(id_sede) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_transferencias_destino FOREIGN KEY (id_sede_destino) REFERENCES sedes(id_sede) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_transferencias_producto FOREIGN KEY (id_producto) REFERENCES productos(id_producto) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_transferencias_empleado FOREIGN KEY (id_empleado_autoriza) REFERENCES empleados(id_empleado) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_transferencias_cantidad CHECK (cantidad > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE proveedores (
    id_proveedor INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    cif VARCHAR(20) NOT NULL UNIQUE,
    telefono VARCHAR(20) NULL,
    id_empleado_representante INT NOT NULL,
    CONSTRAINT fk_proveedores_representante FOREIGN KEY (id_empleado_representante) REFERENCES empleados(id_empleado) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE condiciones_proveedores (
    id_condicion INT AUTO_INCREMENT PRIMARY KEY,
    id_producto INT NOT NULL,
    id_proveedor INT NOT NULL,
    precio_coste DECIMAL(10, 2) NOT NULL,
    plazo_entrega_dias INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NULL,
    CONSTRAINT fk_condiciones_producto FOREIGN KEY (id_producto) REFERENCES productos(id_producto) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_condiciones_proveedor FOREIGN KEY (id_proveedor) REFERENCES proveedores(id_proveedor) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_condiciones_coste CHECK (precio_coste >= 0),
    CONSTRAINT chk_condiciones_plazo CHECK (plazo_entrega_dias >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE historial_precios (
    id_precio_hist INT AUTO_INCREMENT PRIMARY KEY,
    id_producto INT NOT NULL,
    precio_base DECIMAL(10, 2) NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NULL,
    CONSTRAINT fk_historial_producto FOREIGN KEY (id_producto) REFERENCES productos(id_producto) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_historial_precio CHECK (precio_base >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE promociones (
    id_promocion INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE promociones_productos (
    id_promocion INT NOT NULL,
    id_producto INT NOT NULL,
    descuento_porcentaje DECIMAL(5, 2) NOT NULL,
    PRIMARY KEY (id_promocion, id_producto),
    CONSTRAINT fk_promoprod_promo FOREIGN KEY (id_promocion) REFERENCES promociones(id_promocion) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_promoprod_prod FOREIGN KEY (id_producto) REFERENCES productos(id_producto) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_promoprod_descuento CHECK (descuento_porcentaje BETWEEN 0 AND 100)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    contrasena_hash VARCHAR(255) NOT NULL,
    fecha_nacimiento DATE NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE direcciones_clientes (
    id_direccion INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    tipo_direccion VARCHAR(20) NOT NULL,
    calle VARCHAR(150) NOT NULL,
    numero VARCHAR(10) NOT NULL,
    piso VARCHAR(20) NULL,
    codigo_postal VARCHAR(15) NOT NULL,
    ciudad VARCHAR(100) NOT NULL,
    pais VARCHAR(100) NOT NULL,
    CONSTRAINT fk_direcciones_cliente FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_dir_tipo CHECK (tipo_direccion IN ('domicilio', 'trabajo', 'otra'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE pedidos_online (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    fecha_pedido DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    estado_pedido VARCHAR(30) NOT NULL,
    id_direccion_entrega INT NOT NULL,
    CONSTRAINT fk_pedidos_cliente FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_pedidos_direccion FOREIGN KEY (id_direccion_entrega) REFERENCES direcciones_clientes(id_direccion) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_pedido_estado CHECK (estado_pedido IN ('pendiente', 'en_preparacion', 'enviado', 'entregado', 'cancelado'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE detalles_pedido_online (
    id_detalle_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario_aplicado DECIMAL(10, 2) NOT NULL,
    descuento_aplicado DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    CONSTRAINT fk_detallesped_pedido FOREIGN KEY (id_pedido) REFERENCES pedidos_online(id_pedido) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_detallesped_producto FOREIGN KEY (id_producto) REFERENCES productos(id_producto) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_detped_cantidad CHECK (cantidad > 0),
    CONSTRAINT chk_detped_precio CHECK (precio_unitario_aplicado >= 0),
    CONSTRAINT chk_detped_descuento CHECK (descuento_aplicado >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE envios (
    id_envio INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT NOT NULL,
    id_sede_origen INT NOT NULL,
    numero_seguimiento VARCHAR(100) NULL,
    transportista VARCHAR(100) NULL,
    fecha_estimada_entrega DATE NULL,
    estado_envio VARCHAR(30) NOT NULL DEFAULT 'preparando',
    CONSTRAINT fk_envios_pedido FOREIGN KEY (id_pedido) REFERENCES pedidos_online(id_pedido) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_envios_sede FOREIGN KEY (id_sede_origen) REFERENCES sedes(id_sede) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_envios_estado CHECK (estado_envio IN ('preparando', 'en_transito', 'entregado', 'devolucion_recogida'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE detalles_envio (
    id_envio INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    PRIMARY KEY (id_envio, id_producto),
    CONSTRAINT fk_detenv_envio FOREIGN KEY (id_envio) REFERENCES envios(id_envio) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_detenv_producto FOREIGN KEY (id_producto) REFERENCES productos(id_producto) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_detenv_cantidad CHECK (cantidad > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE ventas_fisicas (
    id_venta_fisica INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NULL, 
    id_sede_tienda INT NOT NULL,
    id_empleado_vendedor INT NOT NULL,
    fecha_venta DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    codigo_ticket VARCHAR(100) NOT NULL UNIQUE,
    CONSTRAINT fk_ventas_cliente FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT fk_ventas_sede FOREIGN KEY (id_sede_tienda) REFERENCES sedes(id_sede) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_ventas_empleado FOREIGN KEY (id_empleado_vendedor) REFERENCES empleados(id_empleado) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE detalles_venta_fisica (
    id_detalle_venta INT AUTO_INCREMENT PRIMARY KEY,
    id_venta_fisica INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario_aplicado DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_detallesvf_venta FOREIGN KEY (id_venta_fisica) REFERENCES ventas_fisicas(id_venta_fisica) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_detallesvf_producto FOREIGN KEY (id_producto) REFERENCES productos(id_producto) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_detvf_cantidad CHECK (cantidad > 0),
    CONSTRAINT chk_detvf_precio CHECK (precio_unitario_aplicado >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE devoluciones_fisicas (
    id_devolucion INT AUTO_INCREMENT PRIMARY KEY,
    id_venta_fisica INT NOT NULL,
    fecha_devolucion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_empleado_autoriza INT NOT NULL,
    CONSTRAINT fk_devoluciones_venta FOREIGN KEY (id_venta_fisica) REFERENCES ventas_fisicas(id_venta_fisica) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_devoluciones_empleado FOREIGN KEY (id_empleado_autoriza) REFERENCES empleados(id_empleado) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE detalles_devolucion_fisica (
    id_devolucion INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    PRIMARY KEY (id_devolucion, id_producto),
    CONSTRAINT fk_detdev_devolucion FOREIGN KEY (id_devolucion) REFERENCES devoluciones_fisicas(id_devolucion) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_detdev_producto FOREIGN KEY (id_producto) REFERENCES productos(id_producto) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_detdev_cantidad CHECK (cantidad > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE tickets_soporte (
    id_ticket INT AUTO_INCREMENT PRIMARY KEY,
    asunto VARCHAR(150) NOT NULL,
    descripcion TEXT NOT NULL,
    fecha_apertura DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    estado VARCHAR(30) NOT NULL DEFAULT 'abierto',
    id_empleado_agente INT NOT NULL,
    id_cliente INT NOT NULL,
    id_pedido_online INT NULL, 
    fecha_cierre DATETIME NULL,
    resolucion_nota TEXT NULL,
    CONSTRAINT fk_tickets_empleado FOREIGN KEY (id_empleado_agente) REFERENCES empleados(id_empleado) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_tickets_cliente FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_tickets_pedido FOREIGN KEY (id_pedido_online) REFERENCES pedidos_online(id_pedido) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT chk_tickets_estado CHECK (estado IN ('abierto', 'en_gestion', 'resuelto'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE valoraciones_productos (
    id_valoracion INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_producto INT NOT NULL,
    puntuacion INT NOT NULL,
    comentario TEXT NULL,
    fecha_valoracion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    es_compra_verificada BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT fk_valoraciones_cliente FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_valoraciones_producto FOREIGN KEY (id_producto) REFERENCES productos(id_producto) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_valoracion_puntuacion CHECK (puntuacion BETWEEN 1 AND 5),
    CONSTRAINT uq_cliente_producto UNIQUE (id_cliente, id_producto)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE movimientos_puntos (
    id_movimiento INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    fecha DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    cantidad_puntos INT NOT NULL, 
    tipo_movimiento VARCHAR(20) NOT NULL,
    id_pedido_online INT NULL, 
    id_venta_fisica INT NULL, 
    CONSTRAINT fk_puntos_cliente FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_puntos_pedido FOREIGN KEY (id_pedido_online) REFERENCES pedidos_online(id_pedido) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT fk_puntos_venta FOREIGN KEY (id_venta_fisica) REFERENCES ventas_fisicas(id_venta_fisica) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT chk_puntos_tipo CHECK (tipo_movimiento IN ('ganado', 'canjeado'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE OR REPLACE VIEW vista_saldo_clientes AS
SELECT 
    c.id_cliente,
    c.nombre,
    c.apellidos,
    c.email,
    IFNULL(SUM(mp.cantidad_puntos), 0) AS saldo_puntos_actual
FROM clientes c
LEFT JOIN movimientos_puntos mp ON c.id_cliente = mp.id_cliente
GROUP BY c.id_cliente, c.nombre, c.apellidos, c.email;
