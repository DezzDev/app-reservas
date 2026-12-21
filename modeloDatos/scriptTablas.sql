-- Algunas cuestiones importantes
-- 1. ¿Por qué he añadido UNIQUE (id, id_negocio)?

-- Aunque id ya es clave primaria, necesitamos que MySQL reconozca también la combinación (id, id_negocio) como clave candidata para poder referenciarla desde las claves foráneas compuestas.

-- 2. ¿Por qué profesional_servicio tiene id_negocio?

-- Porque permite garantizar mediante dos claves foráneas que el profesional y el servicio pertenecen al mismo negocio.

-- 3. ¿Por qué los bloqueos utilizan DATETIME?

-- Porque así podemos representar cualquier intervalo de indisponibilidad, por ejemplo, desde el lunes a las 10:00 hasta el martes a las 15:00, sin tener que combinar fechas y horas en varios campos.

-- 4. Restricciones a implementar

-- El script no impide por sí solo que un profesional tenga dos reservas cuyos horarios se solapen. El índice de la tabla reserva mejora las consultas, pero no evita los solapamientos.

-- Esa validación tendrás que realizarce mediante lógica transaccional en la aplicación o en la base de datos.

-- 5. Creación de usuario propietario del negocio 

-- El campo id_negocio es NOT NULL, por lo que primero se debe crear el negocio y después su usuario propietario, dentro de la misma transacción.

-- =====================================================
-- APP RESERVAS
-- Base de datos: MySQL 8.0.16 o superior
-- Motor: InnoDB
-- =====================================================

SET DEFAULT_STORAGE_ENGINE = InnoDB;

CREATE DATABASE IF NOT EXISTS app_reservas
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE app_reservas;

-- =====================================================
--  USUARIO
-- =====================================================

CREATE TABLE usuario (
    id INT UNSIGNED AUTO_INCREMENT,
    email VARCHAR(150) NOT NULL,
    password VARCHAR(255) NOT NULL,
    fecha_creacion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_negocio INT UNSIGNED NOT NULL,

    CONSTRAINT pk_usuario
        PRIMARY KEY (id),

    CONSTRAINT uq_usuario_email
        UNIQUE (email),

    CONSTRAINT fk_usuario_negocio
        FOREIGN KEY (id_negocio)
        REFERENCES negocio (id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT

);


-- =====================================================
--  NEGOCIO
-- =====================================================

CREATE TABLE negocio (
    id INT UNSIGNED AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(250) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    email_contacto VARCHAR(100) NOT NULL,
    antelacion_minima SMALLINT UNSIGNED NOT NULL DEFAULT 60,
    antelacion_maxima SMALLINT UNSIGNED NOT NULL DEFAULT 43200,
    limite_cancelacion SMALLINT UNSIGNED NOT NULL DEFAULT 120,
    slug VARCHAR(150) NOT NULL,

    CONSTRAINT pk_negocio
        PRIMARY KEY (id),

    CONSTRAINT uq_negocio_slug
        UNIQUE (slug),

    CONSTRAINT chk_negocio_antelacion
        CHECK (antelacion_maxima >= antelacion_minima)
);


-- =====================================================
--  PROFESIONAL
-- =====================================================

CREATE TABLE profesional (
    id INT UNSIGNED AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    apellidos VARCHAR(150) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    email VARCHAR(100) NOT NULL,
    id_negocio INT UNSIGNED NOT NULL,

    CONSTRAINT pk_profesional
        PRIMARY KEY (id),

    CONSTRAINT uq_profesional_id_negocio
        UNIQUE (id, id_negocio),

    CONSTRAINT fk_profesional_negocio
        FOREIGN KEY (id_negocio)
        REFERENCES negocio (id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);


-- =====================================================
--  SERVICIO
-- =====================================================

CREATE TABLE servicio (
    id INT UNSIGNED AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    precio DECIMAL(8,2) NOT NULL,
    duracion SMALLINT UNSIGNED NOT NULL,
    descripcion VARCHAR(500) NULL,
    id_negocio INT UNSIGNED NOT NULL,

    CONSTRAINT pk_servicio
        PRIMARY KEY (id),

    CONSTRAINT uq_servicio_id_negocio
        UNIQUE (id, id_negocio),

    CONSTRAINT fk_servicio_negocio
        FOREIGN KEY (id_negocio)
        REFERENCES negocio (id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT chk_servicio_precio
        CHECK (precio >= 0),

    CONSTRAINT chk_servicio_duracion
        CHECK (duracion > 0)
);


-- =====================================================
--  CLIENTE
-- =====================================================

CREATE TABLE cliente (
    id INT UNSIGNED AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    email VARCHAR(100) NOT NULL,
    id_negocio INT UNSIGNED NOT NULL,

    CONSTRAINT pk_cliente
        PRIMARY KEY (id),

    CONSTRAINT uq_cliente_id_negocio
        UNIQUE (id, id_negocio),

    CONSTRAINT fk_cliente_negocio
        FOREIGN KEY (id_negocio)
        REFERENCES negocio (id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);


-- =====================================================
--  ESTADO_RESERVA
-- =====================================================

CREATE TABLE estado_reserva (
    id INT UNSIGNED AUTO_INCREMENT,
    estado VARCHAR(30) NOT NULL,

    CONSTRAINT pk_estado_reserva
        PRIMARY KEY (id),

    CONSTRAINT uq_estado_reserva
        UNIQUE (estado)
);


-- =====================================================
--  HORARIO
-- =====================================================

CREATE TABLE horario (
    id INT UNSIGNED AUTO_INCREMENT,
    dia_semana TINYINT UNSIGNED NOT NULL,
    h_inicio TIME NOT NULL,
    h_fin TIME NOT NULL,
    f_desde DATE NOT NULL,
    f_hasta DATE NULL,
    id_negocio INT UNSIGNED NULL,
    id_profesional INT UNSIGNED NULL,

    CONSTRAINT pk_horario
        PRIMARY KEY (id),

    CONSTRAINT fk_horario_negocio
        FOREIGN KEY (id_negocio)
        REFERENCES negocio (id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_horario_profesional
        FOREIGN KEY (id_profesional)
        REFERENCES profesional (id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT chk_horario_propietario
        CHECK (
            (id_negocio IS NOT NULL AND id_profesional IS NULL)
            OR
            (id_negocio IS NULL AND id_profesional IS NOT NULL)
        ),

    CONSTRAINT chk_horario_dia
        CHECK (dia_semana BETWEEN 1 AND 7),

    CONSTRAINT chk_horario_horas
        CHECK (h_fin > h_inicio),

    CONSTRAINT chk_horario_fechas
        CHECK (f_hasta IS NULL OR f_hasta >= f_desde)
);


-- =====================================================
--  PROFESIONAL_SERVICIO
-- Relación N:M entre profesional y servicio.
-- id_negocio garantiza que ambos pertenecen
-- al mismo negocio mediante las FK compuestas.
-- =====================================================

CREATE TABLE profesional_servicio (
    id_profesional INT UNSIGNED NOT NULL,
    id_servicio INT UNSIGNED NOT NULL,
    id_negocio INT UNSIGNED NOT NULL,

    CONSTRAINT pk_profesional_servicio
        PRIMARY KEY (id_profesional, id_servicio),

    CONSTRAINT fk_ps_profesional_negocio
        FOREIGN KEY (id_profesional, id_negocio)
        REFERENCES profesional (id, id_negocio)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_ps_servicio_negocio
        FOREIGN KEY (id_servicio, id_negocio)
        REFERENCES servicio (id, id_negocio)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);


-- =====================================================
--  BLOQUE_INDISPONIBILIDAD
-- =====================================================

CREATE TABLE bloque_indisponibilidad (
    id INT UNSIGNED AUTO_INCREMENT,
    inicio DATETIME NOT NULL,
    fin DATETIME NOT NULL,
    motivo VARCHAR(150) NULL,
    id_profesional INT UNSIGNED NOT NULL,

    CONSTRAINT pk_bloque_indisponibilidad
        PRIMARY KEY (id),

    CONSTRAINT fk_bloque_profesional
        FOREIGN KEY (id_profesional)
        REFERENCES profesional (id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT chk_bloque_fechas
        CHECK (fin > inicio)
);


-- =====================================================
--  RESERVA
-- =====================================================

CREATE TABLE reserva (
    id INT UNSIGNED AUTO_INCREMENT,
    fecha DATE NOT NULL,
    duracion_acordada SMALLINT UNSIGNED NOT NULL,
    h_inicio TIME NOT NULL,
    h_finalizacion TIME NOT NULL,
    precio DECIMAL(8,2) NOT NULL,
    f_creacion DATETIME NOT NULL,
    id_estado_reserva INT UNSIGNED NOT NULL,
    id_negocio INT UNSIGNED NOT NULL,
    id_profesional INT UNSIGNED NOT NULL,
    id_cliente INT UNSIGNED NOT NULL,
    id_servicio INT UNSIGNED NOT NULL,

    CONSTRAINT pk_reserva
        PRIMARY KEY (id),

    CONSTRAINT fk_reserva_estado
        FOREIGN KEY (id_estado_reserva)
        REFERENCES estado_reserva (id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_reserva_negocio
        FOREIGN KEY (id_negocio)
        REFERENCES negocio (id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    -- Garantiza que el profesional pertenece al negocio.
    CONSTRAINT fk_reserva_profesional_negocio
        FOREIGN KEY (id_profesional, id_negocio)
        REFERENCES profesional (id, id_negocio)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    -- Garantiza que el cliente pertenece al negocio.
    CONSTRAINT fk_reserva_cliente_negocio
        FOREIGN KEY (id_cliente, id_negocio)
        REFERENCES cliente (id, id_negocio)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    -- Garantiza que el servicio pertenece al negocio.
    CONSTRAINT fk_reserva_servicio_negocio
        FOREIGN KEY (id_servicio, id_negocio)
        REFERENCES servicio (id, id_negocio)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    -- Garantiza que el profesional puede realizar
    -- el servicio reservado.
    CONSTRAINT fk_reserva_profesional_servicio
        FOREIGN KEY (id_profesional, id_servicio)
        REFERENCES profesional_servicio (id_profesional, id_servicio)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT chk_reserva_duracion
        CHECK (duracion_acordada > 0),

    CONSTRAINT chk_reserva_precio
        CHECK (precio >= 0),

    CONSTRAINT chk_reserva_horas
        CHECK (h_finalizacion > h_inicio),

    INDEX idx_reserva_profesional_fecha
        (id_profesional, fecha, h_inicio, h_finalizacion)
);

-- =====================================================
--  Datos iniciales, valores iniciales para la tabla estado_reserva
-- =====================================================

INSERT INTO estado_reserva (estado)
VALUES
    ('Confirmada'),
    ('Completada'),
    ('Cancelada'),
    ('No presentado');


