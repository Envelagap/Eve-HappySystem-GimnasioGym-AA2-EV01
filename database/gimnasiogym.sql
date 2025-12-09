-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 09-12-2025 a las 06:53:13
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `gimnasiogym`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `entrenador`
--

CREATE TABLE `entrenador` (
  `id_entrenador` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) DEFAULT NULL,
  `especialidad` varchar(100) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `entrenador`
--

INSERT INTO `entrenador` (`id_entrenador`, `nombre`, `apellido`, `especialidad`, `telefono`, `correo`) VALUES
(1, 'Carlos', 'Méndez', 'Fuerza y Halterofilia', '310-555-1234', 'carlos.mendez@gimnasio.com'),
(2, 'Ana', 'Sánchez', 'Yoga y Flexibilidad', '320-555-5678', 'ana.sanchez@gimnasio.com'),
(3, 'Luis', 'Ramírez', 'Cardio y Resistencia', '300-555-9012', 'luis.ramirez@gimnasio.com'),
(4, 'Sofía', 'Vargas', 'Funcional y HIIT', '315-555-3344', 'sofia.vargas@gimnasio.com'),
(5, 'Javier', 'Gutiérrez', 'Nutrición Deportiva', '311-555-6677', 'javier.g@gimnasio.com'),
(6, 'Elena', 'Torres', 'Rehabilitación y Pilates', '318-555-8899', 'elena.torres@gimnasio.com');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `membresia`
--

CREATE TABLE `membresia` (
  `id_membresia` int(11) NOT NULL,
  `tipo` varchar(50) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `duracion` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `membresia`
--

INSERT INTO `membresia` (`id_membresia`, `tipo`, `precio`, `duracion`) VALUES
(1, 'Anual', 1200000.00, 365),
(2, 'Mensual', 120000.00, 30),
(3, 'Semanal', 40000.00, 7),
(4, 'Diaria', 10000.00, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pago`
--

CREATE TABLE `pago` (
  `id_pago` int(11) NOT NULL,
  `fecha_pago` datetime NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `id_socio` int(11) NOT NULL,
  `id_membresia` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pago`
--

INSERT INTO `pago` (`id_pago`, `fecha_pago`, `monto`, `id_socio`, `id_membresia`) VALUES
(21, '2025-11-01 09:00:00', 120000.00, 1, 2),
(22, '2025-10-25 11:30:00', 1200000.00, 2, 1),
(23, '2025-11-15 14:00:00', 40000.00, 3, 3),
(24, '2025-12-01 10:15:00', 10000.00, 4, 4),
(25, '2025-09-01 16:45:00', 120000.00, 5, 2),
(26, '2025-11-20 08:30:00', 120000.00, 6, 2),
(27, '2025-12-05 12:00:00', 1200000.00, 7, 1),
(28, '2025-11-10 17:00:00', 40000.00, 8, 3),
(29, '2025-12-08 09:45:00', 10000.00, 10, 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rutina`
--

CREATE TABLE `rutina` (
  `id_rutina` int(11) NOT NULL,
  `nombre_rutina` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `id_entrenador` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `rutina`
--

INSERT INTO `rutina` (`id_rutina`, `nombre_rutina`, `descripcion`, `id_entrenador`) VALUES
(1, 'Push Day Pesado', 'Enfoque en press de banca, press militar y extensiones de tríceps.', 1),
(2, 'Pull Day Hipertrofia', 'Remo con barra, dominadas y curl de bíceps con énfasis en volumen.', 1),
(3, 'Vinyasa Flow Avanzado', 'Secuencia de yoga dinámica y fluida para practicantes intermedios y avanzados.', 2),
(4, 'Entrenamiento de Maratón', 'Sesión larga de resistencia cardiovascular en elíptica o cinta con ritmo constante.', 3),
(5, 'Circuito de Agilidad', 'Entrenamiento funcional de alta intensidad utilizando conos, cuerdas y saltos.', 4),
(6, 'Recuperación Activa', 'Rutina ligera de estiramiento y movilidad para días de descanso o post-entrenamiento.', 5),
(7, 'Pilates Postural', 'Ejercicios de Pilates enfocados en la corrección de la postura y el fortalecimiento lumbar.', 6),
(8, 'Fuerza con Bandas', 'Rutina de resistencia ligera utilizando bandas elásticas para activar pequeños músculos estabilizadores.', 6);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `socio`
--

CREATE TABLE `socio` (
  `id_socio` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `socio`
--

INSERT INTO `socio` (`id_socio`, `nombre`, `apellido`, `fecha_nacimiento`, `telefono`, `correo`, `direccion`) VALUES
(1, 'Estefanía', 'Rojas', '1998-03-12', '310-111-2233', 'estefania.r@email.com', 'Carrera 10 #25-30'),
(2, 'José', 'Pérez', '1995-07-25', '320-444-5566', 'jose.perez@email.com', 'Avenida 3 #15A-12'),
(3, 'Jeiler', 'Méndez', '2001-01-05', '300-777-8899', 'jeiler.m@email.com', 'Calle 50 #8-45'),
(4, 'Evelin', 'Castro', '1990-11-30', '315-000-1122', 'evelin.c@email.com', 'Transversal 22 #100-50'),
(5, 'Stiven', 'Gómez', '1985-04-18', '311-333-4455', 'stiven.gomez@email.com', 'Diagonal 68 #4-70'),
(6, 'Luis', 'Diaz', '1999-09-01', '301-666-7788', 'luis.diaz@email.com', 'Calle 10 #20-05'),
(7, 'Maria', 'Hernández', '1996-02-14', '316-999-0011', 'maria.h@email.com', 'Carrera 7 #12-34'),
(8, 'Jeassy', 'López', '2003-08-28', '318-222-3344', 'jeassy.lopez@email.com', 'Avenida Principal #5-90'),
(10, 'Ramiro', 'Torres', '1993-06-19', '313-888-9900', 'ramito.t@email.com', 'Transversal 9 #33-66');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sociorutina`
--

CREATE TABLE `sociorutina` (
  `id_socio_rutina` int(11) NOT NULL,
  `fecha_asignacion` date NOT NULL,
  `fecha_expiracion` date DEFAULT NULL,
  `id_socio` int(11) NOT NULL,
  `id_rutina` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `sociorutina`
--

INSERT INTO `sociorutina` (`id_socio_rutina`, `fecha_asignacion`, `fecha_expiracion`, `id_socio`, `id_rutina`) VALUES
(1, '2025-12-01', NULL, 1, 1),
(2, '2025-12-05', NULL, 2, 3),
(3, '2025-12-01', NULL, 3, 2),
(4, '2025-12-03', NULL, 4, 7),
(5, '2025-12-15', NULL, 1, 4);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `entrenador`
--
ALTER TABLE `entrenador`
  ADD PRIMARY KEY (`id_entrenador`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- Indices de la tabla `membresia`
--
ALTER TABLE `membresia`
  ADD PRIMARY KEY (`id_membresia`),
  ADD UNIQUE KEY `tipo` (`tipo`);

--
-- Indices de la tabla `pago`
--
ALTER TABLE `pago`
  ADD PRIMARY KEY (`id_pago`),
  ADD KEY `id_socio` (`id_socio`),
  ADD KEY `id_membresia` (`id_membresia`);

--
-- Indices de la tabla `rutina`
--
ALTER TABLE `rutina`
  ADD PRIMARY KEY (`id_rutina`),
  ADD KEY `id_entrenador` (`id_entrenador`);

--
-- Indices de la tabla `socio`
--
ALTER TABLE `socio`
  ADD PRIMARY KEY (`id_socio`),
  ADD UNIQUE KEY `nombre` (`nombre`),
  ADD UNIQUE KEY `nombre_2` (`nombre`),
  ADD UNIQUE KEY `nombre_3` (`nombre`),
  ADD UNIQUE KEY `nombre_4` (`nombre`),
  ADD UNIQUE KEY `nombre_5` (`nombre`),
  ADD UNIQUE KEY `nombre_6` (`nombre`),
  ADD UNIQUE KEY `nombre_7` (`nombre`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- Indices de la tabla `sociorutina`
--
ALTER TABLE `sociorutina`
  ADD PRIMARY KEY (`id_socio_rutina`),
  ADD UNIQUE KEY `uk_socio_rutina` (`id_socio`,`id_rutina`,`fecha_asignacion`),
  ADD KEY `id_rutina` (`id_rutina`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `entrenador`
--
ALTER TABLE `entrenador`
  MODIFY `id_entrenador` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `membresia`
--
ALTER TABLE `membresia`
  MODIFY `id_membresia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `pago`
--
ALTER TABLE `pago`
  MODIFY `id_pago` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT de la tabla `rutina`
--
ALTER TABLE `rutina`
  MODIFY `id_rutina` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `sociorutina`
--
ALTER TABLE `sociorutina`
  MODIFY `id_socio_rutina` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `pago`
--
ALTER TABLE `pago`
  ADD CONSTRAINT `pago_ibfk_1` FOREIGN KEY (`id_socio`) REFERENCES `socio` (`id_socio`) ON UPDATE CASCADE,
  ADD CONSTRAINT `pago_ibfk_2` FOREIGN KEY (`id_membresia`) REFERENCES `membresia` (`id_membresia`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `rutina`
--
ALTER TABLE `rutina`
  ADD CONSTRAINT `rutina_ibfk_1` FOREIGN KEY (`id_entrenador`) REFERENCES `entrenador` (`id_entrenador`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `sociorutina`
--
ALTER TABLE `sociorutina`
  ADD CONSTRAINT `sociorutina_ibfk_1` FOREIGN KEY (`id_socio`) REFERENCES `socio` (`id_socio`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `sociorutina_ibfk_2` FOREIGN KEY (`id_rutina`) REFERENCES `rutina` (`id_rutina`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
