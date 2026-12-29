-- Datos de prueba para Sistema de Gestion de Ventas
-- Ejecutar despues de schema.sql, en una base vacia.

INSERT INTO clientes (nombre, apellido, email, telefono)
VALUES
('Juan', 'Perez', 'juan.perez@gmail.com', '1123456789'),
('Maria', 'Gomez', 'maria.gomez@gmail.com', '1134567890'),
('Carlos', 'Lopez', 'carlos.lopez@gmail.com', '1145678901'),
('Ana', 'Martinez', 'ana.martinez@gmail.com', '1156789012'),
('Pedro', 'Fernandez', 'pedro.fernandez@gmail.com', '1167890123');
-- =====================================
-- DATOS DE PRUEBA: PRODUCTOS
-- =====================================

INSERT INTO productos (nombre, descripcion, precio, stock)
VALUES
('Notebook Lenovo', 'Notebook 15 pulgadas', 850000.00, 10),
('Mouse Logitech', 'Mouse inalambrico', 25000.00, 30),
('Teclado Redragon', 'Teclado mecanico', 65000.00, 20),
('Monitor Samsung', 'Monitor LED 24 pulgadas', 220000.00, 15),
('Auriculares Sony', 'Auriculares Bluetooth', 95000.00, 25);
-- =====================================
-- DATOS DE PRUEBA: VENTAS
-- =====================================

INSERT INTO ventas (id_cliente, id_producto, cantidad)
VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 1),
(4, 4, 2),
(5, 5, 3);
