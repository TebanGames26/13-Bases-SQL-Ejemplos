-- ===== BASE DE DATOS LIBRERÍA TRL: =====

CREATE DATABASE IF NOT EXISTS Base_Libreria_TRL; -- Se crea base de datos
USE Base_Libreria_TRL; -- Se usa base de datos
DROP DATABASE IF EXISTS Base_Libreria_TRL; -- Usar sólo para cambiar parámetros

-- Se crean tablas de base de datos:
CREATE TABLE IF NOT EXISTS estudiante(
	estudiante_id INT PRIMARY KEY NOT NULL,
    nombre VARCHAR(50),
    carrera VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS libro(
	libro_id VARCHAR(50) PRIMARY KEY NOT NULL,
    titulo VARCHAR(50),
    autor VARCHAR(50),
    anio DATE
);

CREATE TABLE IF NOT EXISTS prestamo(
	prestamo_id INT PRIMARY KEY NOT NULL,
    fecha DATE,
    fecha_dev DATE,
    estudiante_id INT NOT NULL,
    libro_id VARCHAR(50) NOT NULL,
    
    -- Se relacionan tablas con foráneas:
    FOREIGN KEY(estudiante_id) REFERENCES estudiante(estudiante_id),
    FOREIGN KEY(libro_id) REFERENCES libro(libro_id)
);

-- Se insertan datos en atributos, así:
INSERT INTO estudiante(estudiante_id, nombre, carrera) VALUES -- Inserción en tabla estudiantes
(1, 'Andrea Ortiz Giraldo', 'Ingeniería de Sistemas'),
(2, 'Juan Esteban García', 'Ingeniería de Software'),
(3, 'Salomé Rodríguez Gómez', 'Química Farmacéutica');

INSERT INTO libro(libro_id, titulo, autor, anio) VALUES -- Inserción en tabla libro
('ISBN 97895841429', 'El Olvido Que Seremos', 'Héctor Abad Faciolince', '2006-11-01'),
('ISBN 9580483620', 'Cien Años de Soledad', 'Gabriel García Márquez', '2004-10-15'),
('ISBN 97812784567', 'Luna Caliente', 'Mempo Giardinelli', '1967-05-14');

INSERT INTO prestamo(prestamo_id, fecha, fecha_dev, estudiante_id, libro_id) VALUES -- Inserción en tabla préstamo
(1, '2025-10-18', '2025-11-18', 1, 'ISBN 97895841429'),
(2, '2025-10-18', '2025-12-18', 2, 'ISBN 9580483620'),
(3, '2025-10-18', '2026-01-19', 3, 'ISBN 97812784567');

-- Se consultan datos de atributos, así:
SELECT * FROM estudiante;
SELECT * FROM libro WHERE anio >= '2001-01-01';
SELECT titulo FROM libro;
SELECT nombre FROM estudiante WHERE estudiante_id = 1;
