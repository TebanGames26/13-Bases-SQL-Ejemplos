-- ===== BASE DE DATOS TALLER MECÁNICO: =====

CREATE DATABASE IF NOT EXISTS taller_autos; -- Se crea base de datos
USE taller_autos; -- Se usa base de datos
DROP DATABASE IF EXISTS taller_autos; -- Se usa, sólo en caso de requerir cambiar parámetros.

-- Se crean tablas de base, con atributos:
CREATE TABLE IF NOT EXISTS cliente(
	cliente_id INT PRIMARY KEY NOT NULL,
    nombre VARCHAR(50),
    apellido VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS vehiculo(
	placa_vehiculo VARCHAR(50) PRIMARY KEY NOT NULL,
    marca VARCHAR(50),
    cliente_id INT NOT NULL,
    
    -- Se relacionan tablas con foránea:
    FOREIGN KEY(cliente_id) REFERENCES cliente(cliente_id)
);

CREATE TABLE IF NOT EXISTS reparacion(
	reparacion_id INT PRIMARY KEY NOT NULL,
    descripcion VARCHAR(255) NOT NULL,
    fecha DATE,
    placa_vehiculo VARCHAR(50) NOT NULL,
    
    -- Se relacionan tablas con foránea:
    FOREIGN KEY(placa_vehiculo) REFERENCES vehiculo(placa_vehiculo)
);

-- Se insertan datos en atributos, así:
INSERT INTO cliente(cliente_id, nombre, apellido) VALUES -- Inserción en tabla cliente
(1, 'Andrea', 'Ortiz Giraldo'),
(2, 'Juan Esteban', 'García Mendoza'),
(3, 'Andrés', 'Cepeda');

INSERT INTO vehiculo(placa_vehiculo, marca, cliente_id) VALUES -- Inserción en tabla vehículo
('JRX 374', 'Volkswagen', 1),
('PFK 862', 'Chevrolet', 2),
('VCC 697', 'Toyota', 3);

INSERT INTO reparacion(reparacion_id, descripcion, fecha, placa_vehiculo) VALUES -- Inserción en tabla reparación
(1, 'Cambiar bujías', '2025-10-18', 'JRX 374'),
(2, 'Cambiar motor, ¡qué pesar! :(', '2025-09-4', 'PFK 862'),
(3, 'Cambiar exosto', '2025-03-15', 'VCC 697');

-- Se hacen consultas de datos, así:
SELECT * FROM cliente; -- (La función '*', se utiliza para seleccionar TODOS los datos de la tabla.)
SELECT nombre FROM cliente;
SELECT reparacion_id, fecha FROM reparacion;
SELECT * FROM cliente WHERE cliente_id = 1; -- (La cláusula WHERE, se utilizar para especificar qué quiero consultar)
SELECT marca FROM vehiculo WHERE placa_vehiculo = 'JRX 374';
SELECT descripcion FROM reparacion WHERE reparacion_id > 1;
