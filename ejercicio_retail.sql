CREATE DATABASE retail_project;

CREATE TABLE clientes (
id_cliente SERIAL PRIMARY KEY,
nombre_cliente VARCHAR(50) NOT NULL,
email VARCHAR(100) NOT NULL UNIQUE,
edad INTEGER CHECK (edad >= 18),
fecha_registro DATE
);

CREATE TABLE productos (
id_producto SERIAL PRIMARY KEY,
nombre_producto VARCHAR(100) NOT NULL,
categoria VARCHAR(50) NOT NULL,
precio DECIMAL(10,2) NOT NULL CHECK (precio > 0),
stock INTEGER NOT NULL CHECK (stock >= 0) 
); 

CREATE TABLE ventas (
id_venta SERIAL PRIMARY KEY,
id_cliente INTEGER,
id_producto INTEGER,
cantidad INTEGER CHECK (cantidad > 0), 
fecha_venta DATE DEFAULT CURRENT_DATE,

CONSTRAINT fk_cliente
FOREIGN KEY (id_cliente) 
REFERENCES clientes (id_cliente),

CONSTRAINT fk_producto
FOREIGN KEY (id_producto)
REFERENCES productos (id_producto)

);

BEGIN;

INSERT INTO clientes (nombre_cliente, email, edad, fecha_registro)
VALUES ('Juan Lopez', 'juan@mail.com', 22, '2026-08-01'),
       ('Valeria Losa', 'valeria@mail.com', 30, '2026-08-01'),
       ('Martin Mesa', 'martin@mail.com', 45, '2026-08-01'),
       ('Ana Marin', 'ana@mail.com', 34, '2026-08-01'),
       ('Maria Nela', 'maria@mail.com', 27, '2026-08-01');

COMMIT;

BEGIN;

INSERT INTO productos (nombre_producto, categoria, precio, stock)
VALUES ('Mouse inalámbrico', 'Electrónica', 25000.00, 15),
       ('Teclado', 'Electrónica', 35000.00, 20),
       ('Cuaderno A4', 'Librería', 10000.00, 35),
       ('Lapicera', 'Librería', 5000.00, 25),
       ('Auriculares', 'Electrónica', 38000.00, 10);

COMMIT;

BEGIN;

INSERT INTO ventas (id_cliente, id_producto, cantidad, fecha_venta)
VALUES
    (1, 1, 2, '2026-08-02'),
    (2, 3, 1, '2026-08-02'),
    (3, 2, 4, '2026-08-03'),
    (4, 5, 1, '2026-08-03'),
    (5, 4, 3, '2026-08-04');

COMMIT;

UPDATE productos
SET precio = precio * 1.10
WHERE categoria = 'Electrónica';

SELECT * FROM productos;

DELETE FROM ventas
WHERE id_venta = 5;

SELECT *
FROM ventas
WHERE id_venta = 5;