-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 03-11-2025 a las 20:39:48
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
-- Base de datos: `proyecbd_caf`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cargo`
--

CREATE TABLE `cargo` (
  `cod_cargo` int(11) NOT NULL,
  `nom_cargo` varchar(30) NOT NULL,
  `descripcion_cargo` varchar(80) DEFAULT NULL,
  `salario_base` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cargo`
--

INSERT INTO `cargo` (`cod_cargo`, `nom_cargo`, `descripcion_cargo`, `salario_base`) VALUES
(1, 'sadasd', 'asdsad', 12322),
(2, 'Cajero', '', 2200),
(3, 'Mesero', 'Atenci√≥n de mes', 2000),
(4, 'Barista', 'Preparación de bebidas especializadas', 2800),
(5, 'Cocinero', 'Preparación de alimentos', 3000),
(6, 'Ayudante Cocina', 'Asistencia en cocina y limpieza', 1800),
(12, 'asdsad', 'asdsad', 123),
(12324, 'sadsad', 'asdsad', 12313);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categoria_producto`
--

CREATE TABLE `categoria_producto` (
  `cod_categoria` int(11) NOT NULL,
  `nom_categoria` varchar(40) NOT NULL,
  `descripcion_categoria` varchar(80) DEFAULT NULL,
  `activa` char(1) DEFAULT 'S'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categoria_producto`
--

INSERT INTO `categoria_producto` (`cod_categoria`, `nom_categoria`, `descripcion_categoria`, `activa`) VALUES
(1, 'Bebidas Calientes', 'Café, té, chocolate y bebidas temperadas', 'S'),
(2, 'Bebidas Frías', 'Jugos, refrescos, smoothies y bebidas heladas', 'S'),
(3, 'Postres y Dulces', 'Pasteles, tortas, galletas y repostería', 'S'),
(4, 'Desayunos', 'Panes, tostadas, cereales y comida matutina', 'S'),
(5, 'Almuerzos', 'Platos principales, ensaladas y comida fuerte', 'S'),
(6, 'Snacks', 'Aperitivos, bocadillos y comida ligera', 'S');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `cod_cliente` int(11) NOT NULL,
  `dni_cliente` varchar(8) DEFAULT NULL,
  `nom_cliente` varchar(40) NOT NULL,
  `apellido_cliente` varchar(40) NOT NULL,
  `telefono_cliente` varchar(15) DEFAULT NULL,
  `email_cliente` varchar(60) DEFAULT NULL,
  `direccion_cliente` varchar(100) DEFAULT NULL,
  `fecha_registro` date DEFAULT NULL,
  `cliente_frecuente` char(1) DEFAULT 'N'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cliente`
--

INSERT INTO `cliente` (`cod_cliente`, `dni_cliente`, `nom_cliente`, `apellido_cliente`, `telefono_cliente`, `email_cliente`, `direccion_cliente`, `fecha_registro`, `cliente_frecuente`) VALUES
(1, '11111111', 'Juan Carlos', 'Pérez Mendoza', '555-1001', 'juan.perez@email.com', 'Av. Principal 123, Lima', '2024-01-10', 'S'),
(2, '22222222', 'Laura Patricia', 'Silva Vargas', '555-1002', 'laura.silva@email.com', 'Calle Secundaria 456, Lima', '2024-02-15', 'S'),
(3, '123123', 'asdas', 'asdasd', '12312', 'sad@gmail.com', 'asd', '2025-11-03', 'S'),
(5, '12312322', 'asdsad', 'asdasd', '1231', 'asda', 'asd', '2025-11-03', 'S');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `compra_proveedor`
--

CREATE TABLE `compra_proveedor` (
  `cod_compra` int(11) NOT NULL,
  `num_compra` varchar(20) DEFAULT NULL,
  `fecha_compra` date NOT NULL,
  `total_compra` double NOT NULL,
  `estado_compra` varchar(20) DEFAULT 'Recibida',
  `observaciones` varchar(200) DEFAULT NULL,
  `cod_proveedor` int(11) NOT NULL,
  `cod_empleado` int(11) NOT NULL,
  `cod_tipo_pago` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `compra_proveedor`
--

INSERT INTO `compra_proveedor` (`cod_compra`, `num_compra`, `fecha_compra`, `total_compra`, `estado_compra`, `observaciones`, `cod_proveedor`, `cod_empleado`, `cod_tipo_pago`) VALUES
(4, '1', '2025-11-02', 346.92, 'Pagada', NULL, 1, 5, 5),
(5, '2', '2025-11-01', 42.48, 'Pagada', 'asdas', 2, 5, 5),
(6, '3', '2025-11-01', 42.48, 'Anulada', NULL, 2, 2, 1),
(7, '4', '2025-11-02', 168.74, 'Pagada', 'asdasd', 1, 5, 3),
(8, '5', '2025-11-02', 160.48, 'Anulada', 'asdsad', 1, 3, 2),
(9, '6', '2025-11-02', 225.38, 'Pagada', 'sadsad', 1, 5, 5),
(10, '7', '2025-11-02', 181.72, 'Pagada', 'sin azucar', 2, 5, 3),
(11, '8', '2025-11-02', 53.1, 'Pagada', 'asda', 5, 2, 5);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_compra`
--

CREATE TABLE `detalle_compra` (
  `cod_compra` int(11) NOT NULL,
  `cod_producto` int(11) NOT NULL,
  `cantidad_comprada` int(11) NOT NULL,
  `precio_compra` double NOT NULL,
  `subtotal_compra` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle_compra`
--

INSERT INTO `detalle_compra` (`cod_compra`, `cod_producto`, `cantidad_comprada`, `precio_compra`, `subtotal_compra`) VALUES
(4, 1, 3, 15, 45),
(4, 10, 5, 12, 225),
(4, 15, 1, 24, 24),
(5, 2, 3, 12, 36),
(6, 2, 3, 12, 36),
(7, 1, 1, 15, 15),
(7, 2, 3, 22, 66),
(7, 15, 1, 24, 24),
(7, 16, 1, 38, 38),
(8, 1, 4, 15, 60),
(8, 7, 1, 28, 28),
(8, 8, 3, 16, 48),
(9, 2, 4, 22, 88),
(9, 4, 1, 20, 20),
(9, 10, 1, 45, 45),
(9, 16, 1, 38, 38),
(10, 1, 1, 15, 15),
(10, 7, 1, 28, 28),
(10, 10, 1, 45, 45),
(10, 14, 1, 28, 28),
(10, 16, 1, 38, 38),
(11, 1, 3, 15, 45);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_factura`
--

CREATE TABLE `detalle_factura` (
  `cod_factura` int(11) NOT NULL,
  `cod_producto` int(11) NOT NULL,
  `cantidad_producto` int(11) NOT NULL,
  `precio_unitario` double NOT NULL,
  `subtotal_detalle` double NOT NULL,
  `observaciones_producto` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle_factura`
--

INSERT INTO `detalle_factura` (`cod_factura`, `cod_producto`, `cantidad_producto`, `precio_unitario`, `subtotal_detalle`, `observaciones_producto`) VALUES
(1, 2, 3, 22, 66, NULL),
(4, 1, 4, 15, 60, NULL),
(4, 11, 1, 30, 30, NULL),
(5, 2, 3, 22, 66, NULL),
(6, 1, 1, 15, 15, NULL),
(6, 2, 1, 22, 22, NULL),
(6, 4, 1, 20, 20, NULL),
(6, 10, 1, 45, 45, NULL),
(7, 1, 3, 15, 45, NULL),
(8, 1, 1, 15, 15, NULL),
(8, 2, 3, 22, 66, NULL),
(9, 2, 3, 22, 66, NULL),
(9, 10, 2, 45, 90, NULL),
(10, 10, 3, 45, 135, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleado`
--

CREATE TABLE `empleado` (
  `cod_empleado` int(11) NOT NULL,
  `cedula_empleado` varchar(15) DEFAULT NULL,
  `nom_empleado` varchar(40) NOT NULL,
  `apellido_empleado` varchar(40) NOT NULL,
  `telefono_empleado` varchar(15) DEFAULT NULL,
  `email_empleado` varchar(60) DEFAULT NULL,
  `fecha_contratacion` date DEFAULT NULL,
  `salario_actual` double DEFAULT NULL,
  `activo` char(1) DEFAULT 'S',
  `cod_cargo` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empleado`
--

INSERT INTO `empleado` (`cod_empleado`, `cedula_empleado`, `nom_empleado`, `apellido_empleado`, `telefono_empleado`, `email_empleado`, `fecha_contratacion`, `salario_actual`, `activo`, `cod_cargo`) VALUES
(1, '12345678', 'María Elena', 'González Ruiz', '555-0101', 'maria.gonzalez@javacoffee.com', '2023-01-15', 4500, 'S', 1),
(2, '23456789', 'Carlos Alberto', 'Rodríguez Silva', '555-0102', 'carlos.rodriguez@javacoffee.com', '2023-03-20', 2200, 'S', 2),
(3, '34567890', 'Ana Lucía', 'Martínez López', '555-0103', 'ana.martinez@javacoffee.com', '2023-05-10', 2000, 'S', 3),
(4, '45678901', 'Luis Fernando', 'López Torres', '555-0104', 'luis.lopez@javacoffee.com', '2023-02-28', 2800, 'S', 4),
(5, '56789012', 'Carmen Rosa', 'Díaz Morales', '555-0105', 'carmen.diaz@javacoffee.com', '2023-06-15', 3000, 'S', 5),
(8, '12312', 'asda', 'sadsa', '123', 'asd', '2025-11-03', 12, 'S', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `factura`
--

CREATE TABLE `factura` (
  `cod_factura` int(11) NOT NULL,
  `num_factura` varchar(20) NOT NULL,
  `fecha_factura` date NOT NULL,
  `hora_factura` time DEFAULT NULL,
  `subtotal` double NOT NULL,
  `descuento` double DEFAULT 0,
  `impuesto` double DEFAULT 0,
  `total_factura` double NOT NULL,
  `estado_factura` varchar(20) DEFAULT 'Pendiente',
  `observaciones` varchar(150) DEFAULT NULL,
  `cod_cliente` int(11) DEFAULT NULL,
  `cod_empleado` int(11) NOT NULL,
  `cod_mesa` int(11) DEFAULT NULL,
  `cod_tipo_pago` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `factura`
--

INSERT INTO `factura` (`cod_factura`, `num_factura`, `fecha_factura`, `hora_factura`, `subtotal`, `descuento`, `impuesto`, `total_factura`, `estado_factura`, `observaciones`, `cod_cliente`, `cod_empleado`, `cod_mesa`, `cod_tipo_pago`) VALUES
(1, '1', '2025-11-01', '14:08:02', 66, 0, 11.88, 77.88, 'Pagada', NULL, NULL, 3, NULL, 5),
(4, '4', '2025-11-02', '12:48:42', 90, 0, 16.2, 106.2, 'Pagada', NULL, 2, 3, NULL, 3),
(5, '5', '2025-11-02', '10:58:47', 66, 0, 11.88, 77.88, 'Pagada', NULL, 1, 5, 5, 5),
(6, '6', '2025-11-02', '12:40:32', 102, 0, 18.36, 120.36, 'Pagada', NULL, 2, 5, NULL, 3),
(7, '7', '2025-11-02', '11:58:06', 45, 0, 8.1, 53.1, 'Pagada', NULL, 2, 5, NULL, 5),
(8, '8', '2025-11-02', '12:00:43', 81, 0, 14.58, 95.58, 'Pagada', NULL, 2, 2, NULL, 2),
(9, '9', '2025-11-02', '12:05:05', 156, 0, 28.08, 184.08, 'Pagada', NULL, 2, 5, NULL, 5),
(10, '10', '2025-11-03', '00:14:16', 135, 0, 24.3, 159.3, 'Pagada', NULL, 1, 5, NULL, 5);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mesa`
--

CREATE TABLE `mesa` (
  `cod_mesa` int(11) NOT NULL,
  `numero_mesa` int(11) NOT NULL,
  `capacidad_personas` int(11) NOT NULL,
  `ubicacion_mesa` varchar(30) DEFAULT NULL,
  `estado_mesa` varchar(20) DEFAULT 'Disponible'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `mesa`
--

INSERT INTO `mesa` (`cod_mesa`, `numero_mesa`, `capacidad_personas`, `ubicacion_mesa`, `estado_mesa`) VALUES
(1, 1, 2, 'Ventana Principal', 'Ocupada'),
(4, 4, 2, 'Barra Café', 'Reservada'),
(5, 5, 4, 'Esquina Tranquila', 'Ocupada'),
(6, 6, 8, 'Sala Privada', 'Disponible'),
(7, 7, 2, 'Ventana Lateral', 'Ocupada'),
(8, 8, 4, 'Centro Derecha', 'Disponible'),
(9, 9, 12, 'Centro Sala', 'Disponible'),
(30, 30, 2, 'Ventana Principal', 'Disponible');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `personas`
--

CREATE TABLE `personas` (
  `ID_NOMBRE` int(11) NOT NULL,
  `NOMBRES` varchar(50) NOT NULL,
  `APELLIDOS` varchar(50) NOT NULL,
  `TELEFONO` varchar(50) NOT NULL,
  `CORREO` varchar(50) NOT NULL,
  `CONTRASENA` varchar(50) NOT NULL,
  `TIPO` varchar(50) NOT NULL,
  `CARGO` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `personas`
--

INSERT INTO `personas` (`ID_NOMBRE`, `NOMBRES`, `APELLIDOS`, `TELEFONO`, `CORREO`, `CONTRASENA`, `TIPO`, `CARGO`) VALUES
(1, 'Dedier', 'Bedoya', '963852741', 'dedier@gmail.com', 'dedi2006', 'Cliente', 'GERENTE'),
(2, 'Arian', 'Rojas', '987654321', 'ayran@gmail.com', 'aymarcito', 'Cliente', 'GERENTE'),
(3, 'Jair', 'Flores', '951753268', 'soli@gmail.com', 'chesster', 'Empleado', 'MESERO'),
(4, 'Diego', 'Mendoza', '987453216', 'jump@gmail.com', 'ñañito', 'Empleado', 'DELIVERY'),
(5, 'jhomer', 'carlosss', '987451236', 'chaos@gmail.com', 'chaos', 'Cliente', ''),
(6, 'asdsad', 'asdsad', '13123', '123@gmail.com', '1234', '', 'CAJA'),
(7, 'Diego', 'asd', '123', 'admin@gmail.com', '123', '', 'GERENTE'),
(8, 'sad', 'asd', 'asd', 'admin', '123', '', 'GERENTE'),
(9, 'asdsa', 'asdsad', '12', '1@gmail.com', '1234', 'Empleado', 'CAJA');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto`
--

CREATE TABLE `producto` (
  `cod_producto` int(11) NOT NULL,
  `nom_producto` varchar(50) NOT NULL,
  `descripcion_producto` varchar(100) DEFAULT NULL,
  `precio_unitario` double NOT NULL,
  `stock_actual` int(11) DEFAULT 0,
  `stock_minimo` int(11) DEFAULT 5,
  `fecha_registro` date DEFAULT NULL,
  `disponible` char(1) DEFAULT 'S',
  `cod_categoria` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `producto`
--

INSERT INTO `producto` (`cod_producto`, `nom_producto`, `descripcion_producto`, `precio_unitario`, `stock_actual`, `stock_minimo`, `fecha_registro`, `disponible`, `cod_categoria`) VALUES
(1, 'Café Americano', 'Café negro tradicional, aromático y fuerte', 15, 76, 10, '2024-01-15', 'S', 1),
(2, 'Cappuccino', 'Café espresso con leche espumosa y canela', 22, 48, 8, '2024-01-15', 'S', 1),
(3, 'Latte Vainilla', 'Café con leche suave y esencia de vainilla', 25, 45, 6, '2024-01-15', 'N', 1),
(4, 'Chocolate Caliente', 'Chocolate cremoso con marshmallows', 20, 35, 5, '2024-01-15', 'S', 1),
(5, 'Té Verde', 'Té natural antioxidante con miel', 12, 40, 8, '2024-01-15', 'N', 1),
(6, 'Jugo Naranja Natural', 'Jugo de naranja recién exprimido', 18, 25, 5, '2024-01-15', 'S', 2),
(7, 'Smoothie de Fresa', 'Batido natural de fresa con yogurt', 28, 21, 4, '2024-01-15', 'S', 2),
(8, 'Limonada Especial', 'Limonada con hierbas y menta fresca', 16, 30, 6, '2024-01-15', 'S', 2),
(9, 'Frappé de Café', 'Café helado batido con crema', 32, 18, 3, '2024-01-15', 'S', 2),
(10, 'Cheesecake de Fresa', 'Pastel de queso con fresas frescas', 45, 9, 2, '2024-01-15', 'S', 3),
(11, 'Brownie de Chocolate', 'Brownie casero con nueces', 30, 10, 3, '2024-01-15', 'S', 3),
(12, 'Tiramisu', 'Postre italiano con café y mascarpone', 42, 7, 2, '2024-01-15', 'S', 3),
(13, 'Sandwich Club', 'Pan tostado con pollo, tocino y verduras', 35, 25, 5, '2024-01-15', 'S', 4),
(14, 'Tostadas Francesas', 'Tostadas doradas con miel y frutas', 28, 21, 4, '2024-01-15', 'S', 4),
(15, 'Croissant Jamón y Queso', 'Croissant relleno horneado', 24, 20, 4, '2024-01-15', 'S', 4),
(16, 'Ensalada César', 'Ensalada con pollo, crutones y aderezo', 38, 17, 3, '2024-01-15', 'S', 5),
(17, 'Pasta Alfredo', 'Pasta con salsa blanca y pollo', 42, 12, 3, '2024-01-15', 'S', 5),
(18, 'adsad', 'asdad', 12, 22, 1, '2025-11-01', '1', 1),
(19, 'asdsad', 'asdsad', 12, 12, 2, '2025-11-02', '1', 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proveedor`
--

CREATE TABLE `proveedor` (
  `cod_proveedor` int(11) NOT NULL,
  `ruc_proveedor` varchar(15) DEFAULT NULL,
  `nom_empresa` varchar(60) NOT NULL,
  `contacto_proveedor` varchar(50) DEFAULT NULL,
  `telefono_proveedor` varchar(15) DEFAULT NULL,
  `email_proveedor` varchar(60) DEFAULT NULL,
  `direccion_proveedor` varchar(100) DEFAULT NULL,
  `fecha_registro` date DEFAULT NULL,
  `activo` char(1) DEFAULT 'S'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `proveedor`
--

INSERT INTO `proveedor` (`cod_proveedor`, `ruc_proveedor`, `nom_empresa`, `contacto_proveedor`, `telefono_proveedor`, `email_proveedor`, `direccion_proveedor`, `fecha_registro`, `activo`) VALUES
(1, '20123456789', 'Comercial Andina S.A.C.', 'Luis Pérez', '98765', 'contacto@andina.com', 'Av. Los Olivos 456, Lima', '2025-11-01', 'S'),
(2, '20567891234', 'Distribuidora El Sol E.I.R.L.', 'María Torres', '912345678', 'ventas@elsol.pe', 'Jr. Grau 789, Huánuco', '2025-10-28', 'S'),
(3, '20456789012', 'Proveedora del Norte S.A.C.', 'Carlos Gómez', '945671234', 'cgomez@pnorte.com', 'Calle Lima 123, Trujillo', '2025-09-15', 'S'),
(4, '20678901234', 'Importaciones Rivera S.A.C.', 'Ana Rivera', '954321678', 'ana@riveraimport.pe', 'Av. Grau 230, Arequipa', '2025-08-10', 'S'),
(5, '20789012345', 'Agroindustrial Pacífico', 'José Díaz', '998765432', 'info@agropacifico.pe', 'Panamericana Norte Km 100, Chiclayo', '2025-07-05', 'S');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipo_pago`
--

CREATE TABLE `tipo_pago` (
  `cod_tipo_pago` int(11) NOT NULL,
  `nom_tipo_pago` varchar(25) NOT NULL,
  `descripcion_pago` varchar(60) DEFAULT NULL,
  `activo` char(1) DEFAULT 'S'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tipo_pago`
--

INSERT INTO `tipo_pago` (`cod_tipo_pago`, `nom_tipo_pago`, `descripcion_pago`, `activo`) VALUES
(2, 'Tarjeta Débito', 'Pago con tarjeta de débito bancaria', 'S'),
(3, 'Tarjeta Credito', 'Pago con tarjeta de credito', 'S'),
(5, 'Billetera Digital', 'Pago con apps móviles', 'S');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cargo`
--
ALTER TABLE `cargo`
  ADD PRIMARY KEY (`cod_cargo`);

--
-- Indices de la tabla `categoria_producto`
--
ALTER TABLE `categoria_producto`
  ADD PRIMARY KEY (`cod_categoria`);

--
-- Indices de la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`cod_cliente`),
  ADD UNIQUE KEY `cedula_cliente` (`dni_cliente`);

--
-- Indices de la tabla `compra_proveedor`
--
ALTER TABLE `compra_proveedor`
  ADD PRIMARY KEY (`cod_compra`),
  ADD UNIQUE KEY `num_compra` (`num_compra`),
  ADD KEY `cod_proveedor` (`cod_proveedor`),
  ADD KEY `cod_empleado` (`cod_empleado`);

--
-- Indices de la tabla `detalle_compra`
--
ALTER TABLE `detalle_compra`
  ADD PRIMARY KEY (`cod_compra`,`cod_producto`),
  ADD KEY `cod_producto` (`cod_producto`);

--
-- Indices de la tabla `detalle_factura`
--
ALTER TABLE `detalle_factura`
  ADD PRIMARY KEY (`cod_factura`,`cod_producto`),
  ADD KEY `cod_producto` (`cod_producto`);

--
-- Indices de la tabla `empleado`
--
ALTER TABLE `empleado`
  ADD PRIMARY KEY (`cod_empleado`),
  ADD UNIQUE KEY `cedula_empleado` (`cedula_empleado`),
  ADD KEY `cod_cargo` (`cod_cargo`);

--
-- Indices de la tabla `factura`
--
ALTER TABLE `factura`
  ADD PRIMARY KEY (`cod_factura`),
  ADD UNIQUE KEY `num_factura` (`num_factura`),
  ADD KEY `cod_cliente` (`cod_cliente`),
  ADD KEY `cod_empleado` (`cod_empleado`),
  ADD KEY `cod_mesa` (`cod_mesa`),
  ADD KEY `cod_tipo_pago` (`cod_tipo_pago`);

--
-- Indices de la tabla `mesa`
--
ALTER TABLE `mesa`
  ADD PRIMARY KEY (`cod_mesa`),
  ADD UNIQUE KEY `numero_mesa` (`numero_mesa`);

--
-- Indices de la tabla `personas`
--
ALTER TABLE `personas`
  ADD PRIMARY KEY (`ID_NOMBRE`);

--
-- Indices de la tabla `producto`
--
ALTER TABLE `producto`
  ADD PRIMARY KEY (`cod_producto`),
  ADD KEY `cod_categoria` (`cod_categoria`);

--
-- Indices de la tabla `proveedor`
--
ALTER TABLE `proveedor`
  ADD PRIMARY KEY (`cod_proveedor`),
  ADD UNIQUE KEY `ruc_proveedor` (`ruc_proveedor`);

--
-- Indices de la tabla `tipo_pago`
--
ALTER TABLE `tipo_pago`
  ADD PRIMARY KEY (`cod_tipo_pago`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `cliente`
--
ALTER TABLE `cliente`
  MODIFY `cod_cliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `compra_proveedor`
--
ALTER TABLE `compra_proveedor`
  MODIFY `cod_compra` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `detalle_factura`
--
ALTER TABLE `detalle_factura`
  MODIFY `cod_factura` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `empleado`
--
ALTER TABLE `empleado`
  MODIFY `cod_empleado` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `factura`
--
ALTER TABLE `factura`
  MODIFY `cod_factura` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `personas`
--
ALTER TABLE `personas`
  MODIFY `ID_NOMBRE` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `proveedor`
--
ALTER TABLE `proveedor`
  MODIFY `cod_proveedor` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `compra_proveedor`
--
ALTER TABLE `compra_proveedor`
  ADD CONSTRAINT `compra_proveedor_ibfk_1` FOREIGN KEY (`cod_proveedor`) REFERENCES `proveedor` (`cod_proveedor`),
  ADD CONSTRAINT `compra_proveedor_ibfk_2` FOREIGN KEY (`cod_empleado`) REFERENCES `empleado` (`cod_empleado`);

--
-- Filtros para la tabla `detalle_compra`
--
ALTER TABLE `detalle_compra`
  ADD CONSTRAINT `detalle_compra_ibfk_1` FOREIGN KEY (`cod_compra`) REFERENCES `compra_proveedor` (`cod_compra`),
  ADD CONSTRAINT `detalle_compra_ibfk_2` FOREIGN KEY (`cod_producto`) REFERENCES `producto` (`cod_producto`);

--
-- Filtros para la tabla `detalle_factura`
--
ALTER TABLE `detalle_factura`
  ADD CONSTRAINT `detalle_factura_ibfk_1` FOREIGN KEY (`cod_factura`) REFERENCES `factura` (`cod_factura`),
  ADD CONSTRAINT `detalle_factura_ibfk_2` FOREIGN KEY (`cod_producto`) REFERENCES `producto` (`cod_producto`);

--
-- Filtros para la tabla `empleado`
--
ALTER TABLE `empleado`
  ADD CONSTRAINT `empleado_ibfk_1` FOREIGN KEY (`cod_cargo`) REFERENCES `cargo` (`cod_cargo`);

--
-- Filtros para la tabla `factura`
--
ALTER TABLE `factura`
  ADD CONSTRAINT `factura_ibfk_1` FOREIGN KEY (`cod_cliente`) REFERENCES `cliente` (`cod_cliente`),
  ADD CONSTRAINT `factura_ibfk_2` FOREIGN KEY (`cod_empleado`) REFERENCES `empleado` (`cod_empleado`),
  ADD CONSTRAINT `factura_ibfk_3` FOREIGN KEY (`cod_mesa`) REFERENCES `mesa` (`cod_mesa`),
  ADD CONSTRAINT `factura_ibfk_4` FOREIGN KEY (`cod_tipo_pago`) REFERENCES `tipo_pago` (`cod_tipo_pago`);

--
-- Filtros para la tabla `producto`
--
ALTER TABLE `producto`
  ADD CONSTRAINT `producto_ibfk_1` FOREIGN KEY (`cod_categoria`) REFERENCES `categoria_producto` (`cod_categoria`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
