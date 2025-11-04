-- ===== BASE DE DATOS ACADEMIA EDUSER: =====

CREATE DATABASE IF NOT EXISTS Base_Academia_EduSer; -- Se crea base de datos
USE Base_Academia_EduSer; -- Se usa base de datos
DROP DATABASE IF EXISTS Base_Academia_EduSer;

-- Se crean tablas de base con atributos:
CREATE TABLE IF NOT EXISTS estudiantes(
	id_estudiante INT PRIMARY KEY NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    correo VARCHAR(50) NOT NULL,
    telefono VARCHAR(50) NOT NULL,
    fecha_reg DATE
);

CREATE TABLE IF NOT EXISTS cursos(
	id_curso INT PRIMARY KEY NOT NULL,
    nombre_curso VARCHAR(50),
    descripcion VARCHAR(255),
    duracion_horas INT NOT NULL,
    nivel VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS profesores(
	id_profesor INT PRIMARY KEY NOT NULL,
    nombre_prof VARCHAR(50),
    especialidad VARCHAR(50),
    correo VARCHAR(50) NOT NULL,
    telefono VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS inscripciones(
	id_estudiante INT NOT NULL,
    id_curso INT NOT NULL,
    fecha_insc DATE,
    estado VARCHAR(50),
    nota_final DECIMAL(3, 1) NOT NULL,
    
    -- Se relacionan tablas con foráneas:
    FOREIGN KEY(id_estudiante) REFERENCES estudiantes(id_estudiante),
    FOREIGN KEY(id_curso) REFERENCES cursos(id_curso)
);

CREATE TABLE IF NOT EXISTS asignaciones(
	id_profesor INT NOT NULL,
    id_curso INT NOT NULL,
    fecha_asig DATE,
    rol VARCHAR(50),
    horas_dictadas INT NOT NULL,
    
    -- Se relacionan tablas con foráneas:
    FOREIGN KEY(id_profesor) REFERENCES profesores(id_profesor),
    FOREIGN KEY(id_curso) REFERENCES cursos(id_curso)
);

-- Se insertan datos en atributos, así:
INSERT INTO estudiantes(id_estudiante, nombre, correo, telefono, fecha_reg) VALUES -- Inserción en tabla estudiantes
(1, 'Salomé Rodríguez Gómez', 'salito22@gmail.com', '3155768326', '2022-09-22'),
(2, 'Juan Esteban García', 'estebangm0211@gmail.com', '3134924528', '2024-01-3'),
(3, 'Eduardo Jiménez', 'educito98@gmail.com', '3129847658', '2023-12-12');

INSERT INTO cursos(id_curso, nombre_curso, descripcion, duracion_horas, nivel) VALUES -- Inserción en tabla estudiantes
(1, 'Bases de Datos I', 'Creación, inserción, manejo y consultas de bases.', 85, 'Básico'),
(2, 'Programación II', 'Definición de variables, lógica, POO básica todo en Python', 80, 'Intermedio'),
(3, 'Diseño Web', 'Manejo del DOM, JS, HTML y CSS', 55, 'Básico'); 

INSERT INTO profesores(id_profesor, nombre_prof, especialidad, correo, telefono) VALUES -- Inserción en tabla estudiantes
(1, 'Andrea Ortiz Giraldo', 'Bases de Datos', 'andre27@gmail.com', '3215689467'),
(2, 'Ricardo Andrés Murillo', 'Diseño Web', 'richie.a@gmail.com', '3156932146'),
(3, 'Ghadi Safir', 'Programación', 'ghadi.sf@ciaf.edu.co', '3148833738');

INSERT INTO inscripciones(id_estudiante, id_curso, fecha_insc, estado, nota_final) VALUES -- Inserción en tabla estudiantes
(1, 1, '2025-01-1', 'Finalizada', 4.2),
(2, 2, '2025-01-1', 'Finalizada', 4.6),
(3, 3, '2025-01-1', 'Cancelada', 0.0);

INSERT INTO asignaciones(id_profesor, id_curso, fecha_asig, rol, horas_dictadas) VALUES -- Inserción en tabla estudiantes
(1, 1, '2025-02-4', 'Principal', 55),
(2, 3, '2024-05-1', 'Principal', 48),
(3, 2, '2024-08-3', 'Principal', 122);

-- Consultas de datos solicitadas:
SELECT * FROM estudiantes;
SELECT nombre_prof FROM profesores;
SELECT nombre_curso, descripcion FROM cursos;
SELECT * FROM profesores WHERE id_profesor = 1;
SELECT nombre FROM estudiantes WHERE id_estudiante = 1;
SELECT descripcion FROM cursos WHERE id_curso > 2;
