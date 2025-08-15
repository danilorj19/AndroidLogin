-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 07-08-2025 a las 23:59:14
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
-- Base de datos: `inventariodb`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `ID_cliente` int(10) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `apellido` varchar(50) NOT NULL,
  `telefono` varchar(15) NOT NULL,
  `correo` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cliente`
--

INSERT INTO `cliente` (`ID_cliente`, `nombre`, `apellido`, `telefono`, `correo`) VALUES
(1, 'Juan', 'Pérez', '3215602520', 'juan@correo.com'),
(2, 'Andrea', 'Zapata', '3202653639', 'andrea@ejemplo.com');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_orden_compra`
--

CREATE TABLE `detalle_orden_compra` (
  `ID_detalle_orden` int(10) NOT NULL,
  `ID_orden_compra` int(10) NOT NULL,
  `ID_producto` int(10) NOT NULL,
  `cantidad` int(100) NOT NULL,
  `subtotal` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle_orden_compra`
--

INSERT INTO `detalle_orden_compra` (`ID_detalle_orden`, `ID_orden_compra`, `ID_producto`, `cantidad`, `subtotal`) VALUES
(7, 16, 6, 12, 0),
(8, 17, 4, 5, 0),
(9, 18, 10, 4, 0),
(10, 19, 10, 5, 0),
(11, 20, 10, 1, 0),
(12, 21, 20, 3, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_orden_venta`
--

CREATE TABLE `detalle_orden_venta` (
  `ID_detalle_venta` int(11) NOT NULL,
  `ID_orden_venta` int(11) NOT NULL,
  `ID_producto` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_unitario` float NOT NULL,
  `subtotal` float GENERATED ALWAYS AS (`cantidad` * `precio_unitario`) STORED
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle_orden_venta`
--

INSERT INTO `detalle_orden_venta` (`ID_detalle_venta`, `ID_orden_venta`, `ID_producto`, `cantidad`, `precio_unitario`) VALUES
(2, 7, 12, 5, 5000),
(12, 17, 10, 2, 55000),
(13, 18, 10, 5, 55000),
(16, 23, 6, 5, 5000),
(17, 24, 10, 10, 55000),
(18, 25, 20, 2, 40000);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `orden_compra`
--

CREATE TABLE `orden_compra` (
  `ID_orden_compra` int(10) NOT NULL,
  `ID_proveedor` int(10) NOT NULL,
  `fecha` date NOT NULL,
  `estado` enum('Aprobado','Procesando','cancelado') NOT NULL,
  `total` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `orden_compra`
--

INSERT INTO `orden_compra` (`ID_orden_compra`, `ID_proveedor`, `fecha`, `estado`, `total`) VALUES
(16, 5, '2025-06-13', 'cancelado', 25000),
(17, 4, '2025-06-10', 'Aprobado', 20000),
(18, 3, '2025-06-05', 'Procesando', 800000),
(19, 3, '2025-06-24', 'Aprobado', 1200000),
(20, 5, '2025-06-16', 'Procesando', 50000),
(21, 5, '2025-08-03', 'Aprobado', 160000);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `orden_venta`
--

CREATE TABLE `orden_venta` (
  `ID_orden_venta` int(10) NOT NULL,
  `fecha` date NOT NULL,
  `ID_cliente` int(10) DEFAULT NULL,
  `estado` enum('pendiente','completada','cancelada') DEFAULT NULL,
  `total` float DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `orden_venta`
--

INSERT INTO `orden_venta` (`ID_orden_venta`, `fecha`, `ID_cliente`, `estado`, `total`) VALUES
(2, '2025-05-12', 1, NULL, NULL),
(7, '2025-06-09', 2, 'completada', 25000),
(17, '2025-06-19', 2, 'completada', 110000),
(18, '2025-06-24', 1, 'completada', 275000),
(23, '2025-07-02', 2, 'pendiente', 25000),
(24, '2025-07-03', 1, 'cancelada', 550000),
(25, '2025-08-04', 1, 'completada', 80000);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto`
--

CREATE TABLE `producto` (
  `ID_producto` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `stock` int(11) NOT NULL,
  `precio` float NOT NULL,
  `fecha` date NOT NULL,
  `ID_proveedor` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `producto`
--

INSERT INTO `producto` (`ID_producto`, `nombre`, `descripcion`, `stock`, `precio`, `fecha`, `ID_proveedor`) VALUES
(4, 'Mouse', 'Mouse Gamer', 8, 15000, '2025-06-06', NULL),
(6, 'Audifonos', 'Audífonos 3.5mm', 12, 5000, '2025-05-09', NULL),
(10, 'Teclado gamer', 'Teclado mecánico con luces RGB', 14, 55000, '2025-06-10', NULL),
(12, 'cable tipo c', 'cable trenzado 1.5 metros', 25, 10000, '2025-06-11', NULL),
(20, 'Teclado inalámbrico', 'Teclado inalámbrico conexión vía bluetooth', 2, 40000, '2025-08-03', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proveedor`
--

CREATE TABLE `proveedor` (
  `ID_proveedor` int(10) NOT NULL,
  `nombre_proveedor` varchar(255) NOT NULL,
  `telefono` varchar(15) NOT NULL,
  `correo` varchar(255) NOT NULL,
  `direccion` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `proveedor`
--

INSERT INTO `proveedor` (`ID_proveedor`, `nombre_proveedor`, `telefono`, `correo`, `direccion`) VALUES
(3, 'Accesorios. ejemplo', '6529853215', 'accesorios.ejemplo@.co', 'calle 123 #12-21'),
(4, 'venta_accesorios', '3202569874', 'venta_accesorios@ejemplo.es', 'Avenida las Palmas #12-45'),
(5, 'Gaming house', '6325698521', 'gaming@user.co', 'calle 48 diagonal estación Floresta');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `ID_usuario` int(10) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `clave` varchar(255) NOT NULL,
  `correo` varchar(255) NOT NULL,
  `rol` enum('Admin','Operario') NOT NULL,
  `apellido` varchar(255) NOT NULL,
  `documento` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`ID_usuario`, `nombre`, `clave`, `correo`, `rol`, `apellido`, `documento`) VALUES
(1, 'Danilo', '12345', 'ivan_drestrepo@soy.sena.edu.co', 'Admin', 'Restrepo', '1041149861'),
(4, 'Iván Danilo', '654321', 'danilorestrepo1@hotmail.com', 'Admin', 'Jaramillo', '93091918305'),
(10, 'Iván', '1234', 'ivan@ejemplo.com', 'Operario', 'Sánchez', '8457556');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`ID_cliente`),
  ADD UNIQUE KEY `telefono` (`telefono`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- Indices de la tabla `detalle_orden_compra`
--
ALTER TABLE `detalle_orden_compra`
  ADD PRIMARY KEY (`ID_detalle_orden`),
  ADD KEY `ID_orden_compra` (`ID_orden_compra`),
  ADD KEY `ID_producto` (`ID_producto`);

--
-- Indices de la tabla `detalle_orden_venta`
--
ALTER TABLE `detalle_orden_venta`
  ADD PRIMARY KEY (`ID_detalle_venta`),
  ADD KEY `ID_orden_venta` (`ID_orden_venta`),
  ADD KEY `ID_producto` (`ID_producto`);

--
-- Indices de la tabla `orden_compra`
--
ALTER TABLE `orden_compra`
  ADD PRIMARY KEY (`ID_orden_compra`),
  ADD KEY `ID_proveedor` (`ID_proveedor`);

--
-- Indices de la tabla `orden_venta`
--
ALTER TABLE `orden_venta`
  ADD PRIMARY KEY (`ID_orden_venta`),
  ADD KEY `fk_cliente` (`ID_cliente`);

--
-- Indices de la tabla `producto`
--
ALTER TABLE `producto`
  ADD PRIMARY KEY (`ID_producto`),
  ADD KEY `ID_proveedor` (`ID_proveedor`);

--
-- Indices de la tabla `proveedor`
--
ALTER TABLE `proveedor`
  ADD PRIMARY KEY (`ID_proveedor`),
  ADD UNIQUE KEY `telefono` (`telefono`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`ID_usuario`),
  ADD UNIQUE KEY `correo` (`correo`),
  ADD UNIQUE KEY `documento` (`documento`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `cliente`
--
ALTER TABLE `cliente`
  MODIFY `ID_cliente` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `detalle_orden_compra`
--
ALTER TABLE `detalle_orden_compra`
  MODIFY `ID_detalle_orden` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `detalle_orden_venta`
--
ALTER TABLE `detalle_orden_venta`
  MODIFY `ID_detalle_venta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT de la tabla `orden_compra`
--
ALTER TABLE `orden_compra`
  MODIFY `ID_orden_compra` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT de la tabla `orden_venta`
--
ALTER TABLE `orden_venta`
  MODIFY `ID_orden_venta` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de la tabla `producto`
--
ALTER TABLE `producto`
  MODIFY `ID_producto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `proveedor`
--
ALTER TABLE `proveedor`
  MODIFY `ID_proveedor` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `ID_usuario` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `detalle_orden_compra`
--
ALTER TABLE `detalle_orden_compra`
  ADD CONSTRAINT `detalle_orden_compra_ibfk_1` FOREIGN KEY (`ID_orden_compra`) REFERENCES `orden_compra` (`ID_orden_compra`),
  ADD CONSTRAINT `detalle_orden_compra_ibfk_2` FOREIGN KEY (`ID_producto`) REFERENCES `producto` (`ID_producto`);

--
-- Filtros para la tabla `detalle_orden_venta`
--
ALTER TABLE `detalle_orden_venta`
  ADD CONSTRAINT `detalle_orden_venta_ibfk_1` FOREIGN KEY (`ID_orden_venta`) REFERENCES `orden_venta` (`ID_orden_venta`),
  ADD CONSTRAINT `detalle_orden_venta_ibfk_2` FOREIGN KEY (`ID_producto`) REFERENCES `producto` (`ID_producto`);

--
-- Filtros para la tabla `orden_compra`
--
ALTER TABLE `orden_compra`
  ADD CONSTRAINT `orden_compra_ibfk_3` FOREIGN KEY (`ID_proveedor`) REFERENCES `proveedor` (`ID_proveedor`);

--
-- Filtros para la tabla `orden_venta`
--
ALTER TABLE `orden_venta`
  ADD CONSTRAINT `fk_cliente` FOREIGN KEY (`ID_cliente`) REFERENCES `cliente` (`ID_cliente`);

--
-- Filtros para la tabla `producto`
--
ALTER TABLE `producto`
  ADD CONSTRAINT `producto_ibfk_1` FOREIGN KEY (`ID_proveedor`) REFERENCES `proveedor` (`ID_proveedor`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
