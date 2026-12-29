-- Esquema del proyecto Sistema de Gestion de Ventas
-- Ejecutar primero, en una base de datos vacia.

-- MODULO 2 - CHECKPOINT 1
-- Proyecto: Sistema de Gestion de Ventas
-- Estudiante: Carlos Moreno
-- Base de datos: gestion_ventas

-- =====================================
-- TABLA 1: CLIENTES
-- =====================================

CREATE TABLE clientes (
    id_cliente INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    telefono VARCHAR(20),
    fecha_registro DATE DEFAULT CURRENT_DATE,

    CONSTRAINT chk_email
        CHECK (email LIKE '%@%')
);
-- =====================================
-- TABLA 2: PRODUCTOS
-- =====================================

CREATE TABLE productos (
    id_producto INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(255),
    precio DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,

    CONSTRAINT chk_precio
        CHECK (precio > 0),

    CONSTRAINT chk_stock
        CHECK (stock >= 0)
);
-- =====================================
-- TABLA 3: VENTAS
-- =====================================

CREATE TABLE ventas (
    id_venta INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    fecha_venta DATE DEFAULT CURRENT_DATE,

    CONSTRAINT fk_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES clientes(id_cliente),

    CONSTRAINT fk_producto
        FOREIGN KEY (id_producto)
        REFERENCES productos(id_producto),

    CONSTRAINT chk_cantidad
        CHECK (cantidad > 0)
);
