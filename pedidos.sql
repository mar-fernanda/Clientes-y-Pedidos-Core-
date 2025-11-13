CREATE DATABASE IF NOT EXISTS tienda_clientes;
USE tienda_clientes;

CREATE TABLE IF NOT EXISTS clientes (
    id INT PRIMARY KEY,
    nombre VARCHAR(100),
    direccion VARCHAR(200),
    telefono VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS pedidos (
    id INT PRIMARY KEY,
    cliente_id INT,
    fecha DATE,
    total DECIMAL(10,2),
    FOREIGN KEY (cliente_id) REFERENCES clientes(id) ON DELETE CASCADE
);
INSERT INTO clientes (id, nombre, direccion, telefono) VALUES
(1, 'Jorge Oses', 'Quinta sur 1', '1111111'),
(2, 'Chelsea Oses', 'Manuel Rivera 2', '2222222'),
(3, 'Yuri Oses', 'Valles de San Clemente,Calle 3', '3333333'),
(4, 'Arale Oses', 'Cuarta sur 4', '4444444'),
(5, 'Tadeo Oses', 'Santiago Lovelock 5', '5555555');

INSERT INTO pedidos (id, cliente_id, fecha, total) VALUES
(1, 1, '2025-01-10', 50.00),
(2, 1, '2025-01-15', 20.00),
(3, 2, '2025-01-20', 100.00),
(4, 2, '2025-02-01', 75.00),
(5, 3, '2025-02-10', 40.00),
(6, 3, '2025-02-12', 30.00),
(7, 4, '2025-03-01', 200.00),
(8, 4, '2025-03-05', 150.00),
(9, 5, '2025-03-10', 60.00),
(10, 5, '2025-03-11', 80.00);

SELECT c.*, p.* 
FROM clientes c
LEFT JOIN pedidos p ON c.id = p.cliente_id;

SELECT * FROM pedidos WHERE cliente_id = 2;  

SELECT c.id, c.nombre, SUM(p.total) AS total_pedidos
FROM clientes c
LEFT JOIN pedidos p ON c.id = p.cliente_id
GROUP BY c.id, c.nombre;

DELETE FROM clientes WHERE id = 3;

SELECT c.id, c.nombre, COUNT(p.id) AS cantidad_pedidos
FROM clientes c
LEFT JOIN pedidos p ON c.id = p.cliente_id
GROUP BY c.id, c.nombre
ORDER BY cantidad_pedidos DESC
LIMIT 3;