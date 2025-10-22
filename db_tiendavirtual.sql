-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 26-05-2024 a las 23:13:04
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
-- Base de datos: `db_tiendavirtual`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categoria`
--

CREATE TABLE `categoria` (
  `idcategoria` bigint(20) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `descripcion` text NOT NULL,
  `portada` varchar(100) NOT NULL,
  `datecreated` datetime NOT NULL DEFAULT current_timestamp(),
  `ruta` varchar(255) NOT NULL,
  `status` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;

--
-- Volcado de datos para la tabla `categoria`
--

INSERT INTO `categoria` (`idcategoria`, `nombre`, `descripcion`, `portada`, `datecreated`, `ruta`, `status`) VALUES
(1, 'Chaquetas', 'Lo mejor en moda', 'img a4120bf1f1163496cbbbed6a34cc2bb1.jpg', '2020-10-23 03:14:08', 'chaquetas', 1),
(2, 'Blusas', 'Las chicas perfectas', 'img 772f83852f3b28ecfd3ae2e8014bcc63.jpg', '2020-10-23 03:17:26', 'blusas', 1),
(3, 'Jeans', 'Lo mejor en Jeans', 'img f57806f9d730c1f09f4f661dfe0bdd51.jpg', '2020-10-23 03:17:42', 'jeans', 1),
(4, 'Caballero', 'Productos para caballeros', 'img 08406911f74a77add74be6a382b0df98.jpg', '2020-10-28 03:45:12', 'caballero', 1),
(5, 'Damas', 'Productos para damas', 'img 7ba73833f001f4aa34429c0425d483ed.jpg', '2020-10-30 03:05:09', 'damas', 1),
(6, 'Accesorios', 'Accesorios varios', 'img f486a681ce92dbfc49e8b5ad5dbb514a.jpg', '2020-11-14 00:21:15', 'accesorios', 1),
(7, 'Categoria ejemplo', 'Descripción categoría ejemplo', 'img eadc5f1748df30d5d28a0a0b48dc55ce.jpg', '2020-12-05 22:38:27', 'categoria-ejemplo', 1),
(8, 'Caterogía 20', 'Descripción', 'img 52a8c2dc78d3c3c9a99d46f0cd7a459e.jpg', '2020-12-05 23:00:16', 'caterogia-20', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_pedido`
--

CREATE TABLE `detalle_pedido` (
  `id` bigint(20) NOT NULL,
  `personaid` bigint(20) NOT NULL,
  `pedidoid` bigint(20) NOT NULL,
  `productoid` bigint(20) NOT NULL,
  `precio` decimal(11,2) NOT NULL,
  `cantidad` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;

--
-- Volcado de datos para la tabla `detalle_pedido`
--

INSERT INTO `detalle_pedido` (`id`, `personaid`, `pedidoid`, `productoid`, `precio`, `cantidad`) VALUES
(1, 0, 3, 12, 110.00, 1),
(2, 0, 4, 7, 100.00, 1),
(3, 0, 4, 8, 50.00, 2),
(4, 0, 4, 5, 1000.00, 3),
(5, 0, 5, 7, 100.00, 1),
(6, 0, 5, 4, 50.00, 2),
(7, 0, 6, 8, 50.00, 8),
(8, 0, 6, 12, 110.00, 1),
(9, 0, 7, 12, 110.00, 2),
(10, 0, 7, 8, 50.00, 1),
(11, 0, 8, 7, 100.00, 2),
(12, 0, 9, 12, 110.00, 1),
(13, 0, 10, 12, 110.00, 1),
(14, 0, 11, 5, 1000.00, 1),
(15, 0, 12, 12, 110.00, 1),
(16, 0, 13, 12, 110.00, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_temp`
--

CREATE TABLE `detalle_temp` (
  `id` bigint(20) NOT NULL,
  `personaid` bigint(20) NOT NULL,
  `productoid` bigint(20) NOT NULL,
  `precio` decimal(11,2) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `transaccionid` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;

--
-- Volcado de datos para la tabla `detalle_temp`
--

INSERT INTO `detalle_temp` (`id`, `personaid`, `productoid`, `precio`, `cantidad`, `transaccionid`) VALUES
(31, 22, 7, 100.00, 1, '22hd270dcipmpnqj5v7pbqqm1m'),
(32, 22, 8, 50.00, 1, '22hd270dcipmpnqj5v7pbqqm1m'),
(55, 1, 12, 110.00, 1, 'rpmjea95b9lrj4qagsvkun9voj'),
(56, 1, 5, 1000.00, 1, 'rpmjea95b9lrj4qagsvkun9voj'),
(69, 22, 12, 110.00, 1, '4uuti75161fut53p8587uo7cec'),
(70, 22, 8, 50.00, 1, '4uuti75161fut53p8587uo7cec'),
(93, 22, 7, 100.00, 1, 'p8246btp973ee6mbl32uddv045'),
(94, 22, 8, 50.00, 2, 'p8246btp973ee6mbl32uddv045'),
(95, 22, 5, 1000.00, 3, 'p8246btp973ee6mbl32uddv045'),
(100, 22, 7, 100.00, 1, 'vb2tmsej62nt8nrsojkp5kv8rb'),
(101, 22, 4, 50.00, 2, 'vb2tmsej62nt8nrsojkp5kv8rb'),
(104, 22, 8, 50.00, 8, 'h5vvgv7aloi0k5f045rcg2af13'),
(105, 22, 12, 110.00, 1, 'h5vvgv7aloi0k5f045rcg2af13'),
(106, 22, 12, 110.00, 2, '6v7n37bs047t8c2subh4d6t63p'),
(107, 22, 8, 50.00, 1, '6v7n37bs047t8c2subh4d6t63p'),
(108, 22, 7, 100.00, 2, 'qbkl8gumk0nvddeqblaa8fbo7p'),
(109, 22, 12, 110.00, 1, 'aje9nusqaer8kkqbb0q4v530de'),
(110, 22, 12, 110.00, 1, 'molp4u6bcg0cp8d2mbjcfeajk3'),
(111, 22, 5, 1000.00, 1, 'is6vbemmito0fa5rh3gd481bmg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `imagen`
--

CREATE TABLE `imagen` (
  `id` bigint(20) NOT NULL,
  `productoid` bigint(20) NOT NULL,
  `img` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;

--
-- Volcado de datos para la tabla `imagen`
--

INSERT INTO `imagen` (`id`, `productoid`, `img`) VALUES
(39, 12, 'pro_d33cff827114665379b37cac8ab06908.jpg'),
(40, 11, 'pro_f81953ddeb7483550862f9652a97fc62.jpg'),
(41, 10, 'pro_4578240c6649a236de4a6be5b92e4e45.jpg'),
(42, 9, 'pro_3a0e72841aa08941f5e181868657203e.jpg'),
(43, 8, 'pro_520d4792883494b33f56cb6aff48932e.jpg'),
(44, 7, 'pro_21ad0352416deba46859867f55990eb3.jpg'),
(45, 6, 'pro_52a8c2dc78d3c3c9a99d46f0cd7a459e.jpg'),
(46, 5, 'pro_98f11ead16064a0a1c2a96900ade61de.jpg'),
(47, 4, 'pro_cf74de4513e92e92397f2c0a829e70eb.jpg'),
(48, 3, 'pro_52a8c2dc78d3c3c9a99d46f0cd7a459e.jpg'),
(49, 2, 'pro_491ed55d941281b62d8f1fcf5ebe4554.jpg'),
(50, 1, 'pro_aa4a4db963dbd0eb453971ea7964ca95.jpg'),
(51, 14, 'pro_6501ad4615b9a05d9e676d805407d8be.jpg'),
(52, 13, 'pro_06a4922f4569ccc1229ddc072fb6c27d.jpg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `modulo`
--

CREATE TABLE `modulo` (
  `idmodulo` bigint(20) NOT NULL,
  `titulo` varchar(50) NOT NULL,
  `descripcion` text NOT NULL,
  `status` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;

--
-- Volcado de datos para la tabla `modulo`
--

INSERT INTO `modulo` (`idmodulo`, `titulo`, `descripcion`, `status`) VALUES
(1, 'Dashboard', 'Dashboard', 1),
(2, 'Usuarios', 'Usuarios del sistema', 1),
(3, 'Clientes', 'Clientes de tienda', 1),
(4, 'Productos', 'Todos los productos', 1),
(5, 'Pedidos', 'Pedidos', 1),
(6, 'Caterogías', 'Caterogías Productos', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedido`
--

CREATE TABLE `pedido` (
  `idpedido` bigint(20) NOT NULL,
  `referenciacobro` varchar(255) DEFAULT NULL,
  `idtransaccionpaypal` varchar(255) DEFAULT NULL,
  `datospaypal` text DEFAULT NULL,
  `personaid` bigint(20) NOT NULL,
  `fecha` datetime NOT NULL DEFAULT current_timestamp(),
  `costo_envio` decimal(10,2) NOT NULL DEFAULT 0.00,
  `monto` decimal(11,2) NOT NULL,
  `tipopagoid` bigint(20) NOT NULL,
  `direccion_envio` text DEFAULT NULL,
  `status` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;

--
-- Volcado de datos para la tabla `pedido`
--

INSERT INTO `pedido` (`idpedido`, `referenciacobro`, `idtransaccionpaypal`, `datospaypal`, `personaid`, `fecha`, `costo_envio`, `monto`, `tipopagoid`, `direccion_envio`, `status`) VALUES
(1, NULL, '5KR01063D6030813K', '{\"id\":\"5UN72700TX039625P\",\"intent\":\"CAPTURE\",\"status\":\"COMPLETED\",\"purchase_units\":[{\"reference_id\":\"default\",\"amount\":{\"currency_code\":\"USD\",\"value\":\"120.00\"},\"payee\":{\"email_address\":\"sb-lnnvq30721307@business.example.com\",\"merchant_id\":\"ZH4MQ6T346CV6\"},\"description\":\"Compra de articulos en Tienda Virtual HgM Sistemas por $120\",\"shipping\":{\"name\":{\"full_name\":\"John Doe\"},\"address\":{\"address_line_1\":\"Free Trade Zone\",\"admin_area_2\":\"Buenos Aires\",\"admin_area_1\":\"Buenos Aires\",\"postal_code\":\"B1675\",\"country_code\":\"AR\"}},\"payments\":{\"captures\":[{\"id\":\"5KR01063D6030813K\",\"status\":\"COMPLETED\",\"amount\":{\"currency_code\":\"USD\",\"value\":\"120.00\"},\"final_capture\":true,\"seller_protection\":{\"status\":\"ELIGIBLE\",\"dispute_categories\":[\"ITEM_NOT_RECEIVED\",\"UNAUTHORIZED_TRANSACTION\"]},\"create_time\":\"2024-05-14T02:48:39Z\",\"update_time\":\"2024-05-14T02:48:39Z\"}]}}],\"payer\":{\"name\":{\"given_name\":\"John\",\"surname\":\"Doe\"},\"email_address\":\"sb-homin30773287@personal.example.com\",\"payer_id\":\"LWK6DEBDCMHME\",\"address\":{\"country_code\":\"AR\"}},\"create_time\":\"2024-05-14T02:48:30Z\",\"update_time\":\"2024-05-14T02:48:39Z\",\"links\":[{\"href\":\"https://api.sandbox.paypal.com/v2/checkout/orders/5UN72700TX039625P\",\"rel\":\"self\",\"method\":\"GET\"}]}', 22, '2024-05-13 23:48:41', 0.00, 120.00, 1, 'rueda, rosario', 'Completo'),
(2, NULL, '63K43908S36589912', '{\"id\":\"4DE82990SF744714N\",\"intent\":\"CAPTURE\",\"status\":\"COMPLETED\",\"purchase_units\":[{\"reference_id\":\"default\",\"amount\":{\"currency_code\":\"USD\",\"value\":\"120.00\"},\"payee\":{\"email_address\":\"sb-lnnvq30721307@business.example.com\",\"merchant_id\":\"ZH4MQ6T346CV6\"},\"description\":\"Compra de articulos en Tienda Virtual HgM Sistemas por $120\",\"shipping\":{\"name\":{\"full_name\":\"John Doe\"},\"address\":{\"address_line_1\":\"Free Trade Zone\",\"admin_area_2\":\"Buenos Aires\",\"admin_area_1\":\"Buenos Aires\",\"postal_code\":\"B1675\",\"country_code\":\"AR\"}},\"payments\":{\"captures\":[{\"id\":\"63K43908S36589912\",\"status\":\"COMPLETED\",\"amount\":{\"currency_code\":\"USD\",\"value\":\"120.00\"},\"final_capture\":true,\"seller_protection\":{\"status\":\"ELIGIBLE\",\"dispute_categories\":[\"ITEM_NOT_RECEIVED\",\"UNAUTHORIZED_TRANSACTION\"]},\"create_time\":\"2024-05-14T02:50:39Z\",\"update_time\":\"2024-05-14T02:50:39Z\"}]}}],\"payer\":{\"name\":{\"given_name\":\"John\",\"surname\":\"Doe\"},\"email_address\":\"sb-homin30773287@personal.example.com\",\"payer_id\":\"LWK6DEBDCMHME\",\"address\":{\"country_code\":\"AR\"}},\"create_time\":\"2024-05-14T02:50:32Z\",\"update_time\":\"2024-05-14T02:50:39Z\",\"links\":[{\"href\":\"https://api.sandbox.paypal.com/v2/checkout/orders/4DE82990SF744714N\",\"rel\":\"self\",\"method\":\"GET\"}]}', 22, '2024-05-13 23:50:40', 0.00, 120.00, 1, 'rueda, rosario', 'Completo'),
(3, NULL, '5W098314AL242503V', '{\"id\":\"23E47823AS378370V\",\"intent\":\"CAPTURE\",\"status\":\"COMPLETED\",\"purchase_units\":[{\"reference_id\":\"default\",\"amount\":{\"currency_code\":\"USD\",\"value\":\"120.00\"},\"payee\":{\"email_address\":\"sb-lnnvq30721307@business.example.com\",\"merchant_id\":\"ZH4MQ6T346CV6\"},\"description\":\"Compra de articulos en Tienda Virtual HgM Sistemas por $120\",\"shipping\":{\"name\":{\"full_name\":\"John Doe\"},\"address\":{\"address_line_1\":\"Free Trade Zone\",\"admin_area_2\":\"Buenos Aires\",\"admin_area_1\":\"Buenos Aires\",\"postal_code\":\"B1675\",\"country_code\":\"AR\"}},\"payments\":{\"captures\":[{\"id\":\"5W098314AL242503V\",\"status\":\"COMPLETED\",\"amount\":{\"currency_code\":\"USD\",\"value\":\"120.00\"},\"final_capture\":true,\"seller_protection\":{\"status\":\"ELIGIBLE\",\"dispute_categories\":[\"ITEM_NOT_RECEIVED\",\"UNAUTHORIZED_TRANSACTION\"]},\"create_time\":\"2024-05-14T02:53:17Z\",\"update_time\":\"2024-05-14T02:53:17Z\"}]}}],\"payer\":{\"name\":{\"given_name\":\"John\",\"surname\":\"Doe\"},\"email_address\":\"sb-homin30773287@personal.example.com\",\"payer_id\":\"LWK6DEBDCMHME\",\"address\":{\"country_code\":\"AR\"}},\"create_time\":\"2024-05-14T02:53:09Z\",\"update_time\":\"2024-05-14T02:53:17Z\",\"links\":[{\"href\":\"https://api.sandbox.paypal.com/v2/checkout/orders/23E47823AS378370V\",\"rel\":\"self\",\"method\":\"GET\"}]}', 22, '2024-05-13 23:53:18', 0.00, 120.00, 1, 'rueda, rosario', 'Completo'),
(4, NULL, '5B808576E16864717', '{\"id\":\"0XL08163BT466591C\",\"intent\":\"CAPTURE\",\"status\":\"COMPLETED\",\"purchase_units\":[{\"reference_id\":\"default\",\"amount\":{\"currency_code\":\"USD\",\"value\":\"3210.00\"},\"payee\":{\"email_address\":\"sb-lnnvq30721307@business.example.com\",\"merchant_id\":\"ZH4MQ6T346CV6\"},\"description\":\"Compra de articulos en Tienda Virtual HgM Sistemas por $3210\",\"shipping\":{\"name\":{\"full_name\":\"John Doe\"},\"address\":{\"address_line_1\":\"Free Trade Zone\",\"admin_area_2\":\"Buenos Aires\",\"admin_area_1\":\"Buenos Aires\",\"postal_code\":\"B1675\",\"country_code\":\"AR\"}},\"payments\":{\"captures\":[{\"id\":\"5B808576E16864717\",\"status\":\"COMPLETED\",\"amount\":{\"currency_code\":\"USD\",\"value\":\"3210.00\"},\"final_capture\":true,\"seller_protection\":{\"status\":\"ELIGIBLE\",\"dispute_categories\":[\"ITEM_NOT_RECEIVED\",\"UNAUTHORIZED_TRANSACTION\"]},\"create_time\":\"2024-05-14T03:09:43Z\",\"update_time\":\"2024-05-14T03:09:43Z\"}]}}],\"payer\":{\"name\":{\"given_name\":\"John\",\"surname\":\"Doe\"},\"email_address\":\"sb-homin30773287@personal.example.com\",\"payer_id\":\"LWK6DEBDCMHME\",\"address\":{\"country_code\":\"AR\"}},\"create_time\":\"2024-05-14T03:09:30Z\",\"update_time\":\"2024-05-14T03:09:43Z\",\"links\":[{\"href\":\"https://api.sandbox.paypal.com/v2/checkout/orders/0XL08163BT466591C\",\"rel\":\"self\",\"method\":\"GET\"}]}', 22, '2024-05-14 00:09:45', 0.00, 3.00, 1, 'gaboto, rosario', 'Completo'),
(5, NULL, NULL, NULL, 22, '2024-05-14 09:08:03', 0.00, 210.00, 2, 'Maipu, Rosario', 'Pendiente'),
(6, NULL, NULL, NULL, 22, '2024-05-15 00:52:15', 10.00, 520.00, 4, 'Gaboto 601, Rosario', 'Pendiente'),
(7, NULL, NULL, NULL, 22, '2024-05-15 00:58:17', 10.00, 280.00, 2, 'rueda, rosario', 'Pendiente'),
(8, NULL, NULL, NULL, 22, '2024-05-15 08:39:24', 10.00, 210.00, 2, 'Rueda, Rosario', 'Pendiente'),
(9, NULL, NULL, NULL, 22, '2024-05-15 22:34:31', 10.00, 120.00, 2, 'rueda, rosario', 'Pendiente'),
(10, NULL, NULL, NULL, 22, '2024-05-15 22:39:09', 10.00, 120.00, 2, 'rueda, reosaio', 'Pendiente'),
(11, NULL, NULL, NULL, 22, '2024-05-15 22:48:00', 10.00, 1.00, 2, 'gaboto, rueda', 'Pendiente'),
(12, NULL, NULL, NULL, 22, '2024-05-15 23:03:51', 20.00, 130.00, 2, 'rueda, rosario', 'Pendiente'),
(13, NULL, NULL, NULL, 22, '2024-05-15 23:41:35', 20.00, 130.00, 3, 'Gaboto, Rosario', 'Pendiente');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `permisos`
--

CREATE TABLE `permisos` (
  `idpermiso` bigint(20) NOT NULL,
  `rolid` bigint(20) NOT NULL,
  `moduloid` bigint(20) NOT NULL,
  `r` int(11) NOT NULL DEFAULT 0,
  `w` int(11) NOT NULL DEFAULT 0,
  `u` int(11) NOT NULL DEFAULT 0,
  `d` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;

--
-- Volcado de datos para la tabla `permisos`
--

INSERT INTO `permisos` (`idpermiso`, `rolid`, `moduloid`, `r`, `w`, `u`, `d`) VALUES
(350, 2, 1, 1, 0, 0, 0),
(351, 2, 2, 0, 0, 0, 0),
(352, 2, 3, 0, 0, 0, 0),
(353, 2, 4, 0, 0, 0, 0),
(354, 2, 5, 0, 0, 0, 0),
(355, 2, 6, 0, 0, 0, 0),
(596, 3, 1, 1, 0, 0, 0),
(597, 3, 2, 0, 0, 0, 0),
(598, 3, 3, 0, 0, 0, 0),
(599, 3, 4, 0, 0, 0, 0),
(600, 3, 5, 0, 0, 0, 0),
(601, 3, 6, 0, 0, 0, 0),
(608, 1, 1, 1, 1, 1, 1),
(609, 1, 2, 1, 1, 1, 1),
(610, 1, 3, 1, 1, 1, 1),
(611, 1, 4, 1, 1, 1, 1),
(612, 1, 5, 1, 1, 1, 1),
(613, 1, 6, 1, 1, 1, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `persona`
--

CREATE TABLE `persona` (
  `idpersona` bigint(20) NOT NULL,
  `identificacion` varchar(30) DEFAULT NULL,
  `nombres` varchar(80) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `telefono` bigint(20) NOT NULL,
  `email_user` varchar(100) NOT NULL,
  `password` varchar(75) NOT NULL,
  `nit` varchar(20) DEFAULT NULL,
  `nombrefiscal` varchar(80) DEFAULT NULL,
  `direccionfiscal` varchar(100) DEFAULT NULL,
  `token` varchar(100) DEFAULT NULL,
  `rolid` bigint(20) NOT NULL,
  `datecreated` datetime NOT NULL DEFAULT current_timestamp(),
  `status` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;

--
-- Volcado de datos para la tabla `persona`
--

INSERT INTO `persona` (`idpersona`, `identificacion`, `nombres`, `apellidos`, `telefono`, `email_user`, `password`, `nit`, `nombrefiscal`, `direccionfiscal`, `token`, `rolid`, `datecreated`, `status`) VALUES
(1, '23674635', 'Hernan', 'Menna', 1234567, 'hgmenna@hotmail.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '24252622', 'HgM Sistemas', 'Rosario - Argentina', '', 1, '2020-08-13 00:51:44', 1),
(2, '131313131313', 'Carlos', 'Hernández', 121212121, 'carlos@info.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '', '', '', '2c52a34f7988a0afc63e-dfe4badca8d2cb2b93e6-94824d050567a0ccd851-56165c5603c4ca020', 2, '2020-08-13 00:54:08', 1),
(3, '879846545454', 'Pablo', 'Arana', 784858856, 'pablo@info.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '', '', '', '', 3, '2020-08-14 01:42:34', 1),
(4, '65465465', 'Jorge David', 'Arana', 987846545, 'jorge@info.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '', '', '', '', 1, '2020-08-22 00:27:17', 1),
(5, '4654654', 'Carme Elena', 'Arana', 12121221, 'carmen@infom.com', 'be63ad947e82808780278e044bcd0267a6ac6b3cd1abdb107cc10b445a182eb0', '', '', '', '', 2, '2020-08-22 00:35:04', 1),
(6, '8465484', 'Alex Fernando', 'Méndez', 222222222, 'alex@info.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '', '', '', '', 3, '2020-08-22 00:48:50', 1),
(7, '54684987', 'Francisco', 'Herrera', 6654456545, 'francisco@info.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '', '', '', '', 2, '2020-08-22 01:55:57', 1),
(8, '54646849844', 'Axel Gudiel', 'Vela', 654687454, 'axel@info.com', '993fdea29acd1f7c6a6423c038601b175bb282382fc85b306a85f134fff4a63e', '', '', '', '', 3, '2020-09-07 01:30:52', 1),
(9, '46548454', 'Alan', 'Arenales', 45687954, 'alan@info.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'CF', 'Alan', 'Ciudad', '', 7, '2020-10-11 01:30:23', 1),
(10, '89898989', 'Mary', 'Arana', 232323, 'mary@info.com', '959b633150ca56bdbe8eefb0b510d720ec00714fc3f6160832dd2ae0c0a0611b', 'CF', 'Marta Cardona', 'Ciudad de Guatemala', '', 7, '2020-10-11 01:43:30', 1),
(11, '54789656458', 'Joel Eduardo', 'Cabrera', 54124528, 'joel@joel.com', '96cae35ce8a9b0244178bf28e4966c2ce1b8385723a96a6b838858cdd6ca0a1e', 'CF', 'Joel Eduardo', 'Antigua Guatemala', '', 7, '2020-10-11 01:44:30', 1),
(12, '56874654', 'Pablo', 'Herrera', 65468464, 'pabloh@info.com', '7213f0b87347be4a36e70f9a9eeca3dfc48da72c6ef346871e36e6d53c5572c1', 'CF', 'Pablo', 'Antigua Guatemala', '', 7, '2020-10-11 01:59:45', 1),
(13, '46584645', 'Elena', 'Rosales', 46876454, 'elena123@info.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '', '', '', '', 7, '2020-12-03 04:23:40', 1),
(14, '654654654547', 'Alexa', 'Cardona', 487546878, 'alexa@info.com', '74d7f333ede0080c542c95522969be8dbc5a127d4cd3b1f765944e318f087bec', '', '', '', '', 2, '2020-12-04 01:49:58', 1),
(15, '6546546545', 'Alan', 'Estrada', 464564564, 'aaaa@info.com', '739ed90c2e5568537d3b3e37550d467e8469a9c2efee57b8ea0faf50bc54f8a2', '', '', '', '', 2, '2020-12-04 02:45:37', 1),
(16, '65465465478', 'Jorge', 'Mendoza', 6545644, 'jmendoza@info.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'CF', 'Jorge Mendoza', 'Ciudad', '', 2, '2020-12-05 01:58:08', 1),
(17, '65465455', 'Jorge', 'Mendoza', 6545644, 'jjjj@info.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'CF', 'Jorge Mendoza', 'Ciudad', '', 2, '2020-12-05 01:59:25', 1),
(18, '46584654711', 'Arnold', 'Gutierrez', 78465454, 'arnold@info.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'CF', 'Arnold', 'Ciudad', '', 7, '2020-12-05 02:02:31', 1),
(19, '64894654', 'Julieta', 'Estrada', 4654564, 'julieta@info.com', 'b6602f58690ca41488e97cd28153671356747c951c55541b6c8d8b8493eb7143', 'CF', 'Julieta', 'Ciudad', '', 7, '2020-12-05 02:22:30', 1),
(20, '', 'Jon', 'Beta', 456546545, 'jon@info.com', '423d557f5d78958e981a85aed290d2d4d5453f9b2857e6b9d34bac1a19e3d740', '', '', '', '', 7, '2020-12-28 03:36:39', 1),
(21, '', 'Ale', 'Pérez', 4654798878, 'ale@info.com', '973b0c9703e6ee636d7f6afbbb0fd2a4934fea984e7565a77dbbd53b53129e9c', '', '', '', '', 7, '2020-12-28 03:42:23', 1),
(22, '111111', 'Cliente', 'Nueve', 222222, 'cliente@mail.com', '5994471abb01112afcc18159f6cc74b4f511b99806da59b3caf5a9c173cacfc5', '222222222', 'Cliente Nuevo srl', 'Calle nro', NULL, 7, '2024-05-08 00:23:53', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto`
--

CREATE TABLE `producto` (
  `idproducto` bigint(20) NOT NULL,
  `categoriaid` bigint(20) NOT NULL,
  `codigo` varchar(30) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `descripcion` text NOT NULL,
  `precio` decimal(11,2) NOT NULL,
  `stock` int(11) NOT NULL,
  `imagen` varchar(100) NOT NULL,
  `datecreated` datetime NOT NULL DEFAULT current_timestamp(),
  `ruta` varchar(255) NOT NULL,
  `status` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;

--
-- Volcado de datos para la tabla `producto`
--

INSERT INTO `producto` (`idproducto`, `categoriaid`, `codigo`, `nombre`, `descripcion`, `precio`, `stock`, `imagen`, `datecreated`, `ruta`, `status`) VALUES
(1, 4, '45684545', 'Producto 1', '<p>Descripci&oacute;n producto 1</p>', 200.00, 10, '', '2020-11-15 00:57:57', 'producto-1', 1),
(2, 3, '465456465', 'Producto 1', '<p>Descripci&oacute;n producto</p> <ul> <li>Uno</li> <li>Dos</li> </ul>', 110.00, 10, '', '2020-11-15 03:13:35', 'producto-1', 1),
(3, 1, '4654654', 'Producto Uno', '<p>Descripci&oacute;n producto uno</p> <table style=\"border-collapse: collapse; width: 100%;\" border=\"1\"> <tbody> <tr> <td style=\"width: 48.0244%;\">N&uacute;mero</td> <td style=\"width: 48.022%;\">Descripc&iacute;&oacute;n</td> </tr> <tr> <td style=\"width: 48.0244%;\">Uno</td> <td style=\"width: 48.022%;\">Peque&ntilde;o</td> </tr> <tr> <td style=\"width: 48.0244%;\">Dos</td> <td style=\"width: 48.022%;\">Mediano</td> </tr> <tr> <td style=\"width: 48.0244%;\">Tres</td> <td style=\"width: 48.022%;\">Grande</td> </tr> </tbody> </table>', 200.00, 50, '', '2020-11-15 03:19:15', 'producto-uno', 1),
(4, 2, '45654654', 'Producto 4', '<p>Descripci&oacute; producto</p>', 50.00, 0, '', '2020-11-23 02:59:44', 'producto-4', 1),
(5, 5, '6546546545', 'Producto 5', '<p>Aqu&iacute; va la descripci&oacute;n del producto</p> <ul> <li>Grande</li> <li>Peque&ntilde;o</li> <li>Mediano</li> </ul>', 1000.00, 10, '', '2020-11-23 03:22:35', 'producto-5', 1),
(6, 4, '646546547877', 'Producto 6', '<p>Descripci&oacute;n producto seis</p> <ul> <li>Uno</li> <li>Dos</li> <li>Tres</li> </ul> <p>&nbsp;</p>', 50.00, 10, '', '2020-11-23 03:38:55', 'producto-6', 1),
(7, 5, '65465454', 'Producto 7', '<p>Datos del producto</p>', 100.00, 10, '', '2020-11-23 03:39:59', 'producto-7', 1),
(8, 5, '6546545', 'Producto 8', '<p>Descripc&iacute;on</p>', 50.00, 10, '', '2020-11-23 03:43:29', 'producto-8', 1),
(9, 2, '546455456', 'Producto Nuevo', '<p>Datos del producto</p>', 120.00, 50, '', '2020-12-01 12:52:33', 'producto-nuevo', 1),
(10, 1, '654546544', 'Producto Nuevo', '<p>Descripc&oacute;n</p>', 100.00, 0, '', '2020-12-02 03:52:09', 'producto-nuevo', 1),
(11, 1, '4657897897', 'Producto Prueba AX-12', '<p>Descripcipci&oacute;n producto prueba</p> <ul> <li>Uno</li> <li>Dos</li> <li>Tres</li> </ul> <p>&nbsp;</p>', 100.00, 50, '', '2020-12-06 02:30:02', 'producto-prueba-ax-12', 1),
(12, 1, '4894647878', 'Chaqueta Azúl', '<p>Descripci&oacute;n producto ejemplo</p> <ul> <li>Uno</li> <li>Dos</li> <li>Tres</li> </ul>', 110.00, 10, '', '2020-12-11 02:23:22', 'chaqueta-azul', 1),
(13, 1, '4654654564', 'Producto nuevo Ruta AX-1', '<p>Descripci&oacute;n producto Nuevo</p>', 100.00, 5, '', '2020-12-18 00:44:28', 'producto-nuevo-ruta-ax-1', 1),
(14, 1, '12345678', 'Chaqueta de Mujer', '<p>Descripcion Chaqueta de Mujer</p>', 15600.00, 2, '', '2024-05-15 23:45:29', 'chaqueta-de-mujer', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reembolso`
--

CREATE TABLE `reembolso` (
  `id` bigint(20) NOT NULL,
  `pedidoid` bigint(20) NOT NULL,
  `idtransaccion` varchar(255) NOT NULL,
  `datosreembolso` text NOT NULL,
  `observacion` varchar(150) NOT NULL,
  `status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rol`
--

CREATE TABLE `rol` (
  `idrol` bigint(20) NOT NULL,
  `nombrerol` varchar(50) NOT NULL,
  `descripcion` text NOT NULL,
  `status` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;

--
-- Volcado de datos para la tabla `rol`
--

INSERT INTO `rol` (`idrol`, `nombrerol`, `descripcion`, `status`) VALUES
(1, 'Administrador', 'Acceso a todo el sistema', 1),
(2, 'Supervisores', 'Supervisor de tienda', 1),
(3, 'Vendedores', 'Acceso a módulo ventas', 1),
(4, 'Servicio al cliente', 'Servicio al cliente sistema', 1),
(5, 'Bodega', 'Bodega', 1),
(6, 'Resporteria', 'Resporteria Sistema', 2),
(7, 'Cliente', 'Clientes tienda', 1),
(8, 'Ejemplo rol', 'Ejemplo rol sitema', 1),
(9, 'Coordinador', 'Coordinador', 1),
(10, 'Consulta Ventas', 'Consulta Ventas', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipopago`
--

CREATE TABLE `tipopago` (
  `idtipopago` bigint(20) NOT NULL,
  `tipopago` varchar(100) NOT NULL,
  `status` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_swedish_ci;

--
-- Volcado de datos para la tabla `tipopago`
--

INSERT INTO `tipopago` (`idtipopago`, `tipopago`, `status`) VALUES
(1, 'PayPal', 1),
(2, 'Efectivo', 1),
(3, 'Tarjeta', 1),
(4, 'Cheque', 1),
(5, 'Despósito Bancario', 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`idcategoria`);

--
-- Indices de la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pedidoid` (`pedidoid`),
  ADD KEY `productoid` (`productoid`),
  ADD KEY `persona` (`personaid`);

--
-- Indices de la tabla `detalle_temp`
--
ALTER TABLE `detalle_temp`
  ADD PRIMARY KEY (`id`),
  ADD KEY `productoid` (`productoid`),
  ADD KEY `personaid` (`personaid`);

--
-- Indices de la tabla `imagen`
--
ALTER TABLE `imagen`
  ADD PRIMARY KEY (`id`),
  ADD KEY `productoid` (`productoid`);

--
-- Indices de la tabla `modulo`
--
ALTER TABLE `modulo`
  ADD PRIMARY KEY (`idmodulo`);

--
-- Indices de la tabla `pedido`
--
ALTER TABLE `pedido`
  ADD PRIMARY KEY (`idpedido`),
  ADD KEY `personaid` (`personaid`),
  ADD KEY `tipopagoid` (`tipopagoid`);

--
-- Indices de la tabla `permisos`
--
ALTER TABLE `permisos`
  ADD PRIMARY KEY (`idpermiso`),
  ADD KEY `rolid` (`rolid`),
  ADD KEY `moduloid` (`moduloid`);

--
-- Indices de la tabla `persona`
--
ALTER TABLE `persona`
  ADD PRIMARY KEY (`idpersona`),
  ADD KEY `rolid` (`rolid`);

--
-- Indices de la tabla `producto`
--
ALTER TABLE `producto`
  ADD PRIMARY KEY (`idproducto`),
  ADD KEY `categoriaid` (`categoriaid`);

--
-- Indices de la tabla `reembolso`
--
ALTER TABLE `reembolso`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pedidoid` (`pedidoid`);

--
-- Indices de la tabla `rol`
--
ALTER TABLE `rol`
  ADD PRIMARY KEY (`idrol`);

--
-- Indices de la tabla `tipopago`
--
ALTER TABLE `tipopago`
  ADD PRIMARY KEY (`idtipopago`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categoria`
--
ALTER TABLE `categoria`
  MODIFY `idcategoria` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `detalle_temp`
--
ALTER TABLE `detalle_temp`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=112;

--
-- AUTO_INCREMENT de la tabla `imagen`
--
ALTER TABLE `imagen`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT de la tabla `modulo`
--
ALTER TABLE `modulo`
  MODIFY `idmodulo` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `pedido`
--
ALTER TABLE `pedido`
  MODIFY `idpedido` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de la tabla `permisos`
--
ALTER TABLE `permisos`
  MODIFY `idpermiso` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=614;

--
-- AUTO_INCREMENT de la tabla `persona`
--
ALTER TABLE `persona`
  MODIFY `idpersona` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT de la tabla `producto`
--
ALTER TABLE `producto`
  MODIFY `idproducto` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `reembolso`
--
ALTER TABLE `reembolso`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `rol`
--
ALTER TABLE `rol`
  MODIFY `idrol` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `tipopago`
--
ALTER TABLE `tipopago`
  MODIFY `idtipopago` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  ADD CONSTRAINT `detalle_pedido_ibfk_1` FOREIGN KEY (`pedidoid`) REFERENCES `pedido` (`idpedido`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `detalle_pedido_ibfk_2` FOREIGN KEY (`productoid`) REFERENCES `producto` (`idproducto`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `detalle_temp`
--
ALTER TABLE `detalle_temp`
  ADD CONSTRAINT `detalle_temp_ibfk_1` FOREIGN KEY (`productoid`) REFERENCES `producto` (`idproducto`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `detalle_temp_ibfk_2` FOREIGN KEY (`personaid`) REFERENCES `persona` (`idpersona`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `imagen`
--
ALTER TABLE `imagen`
  ADD CONSTRAINT `imagen_ibfk_1` FOREIGN KEY (`productoid`) REFERENCES `producto` (`idproducto`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `pedido`
--
ALTER TABLE `pedido`
  ADD CONSTRAINT `pedido_ibfk_1` FOREIGN KEY (`personaid`) REFERENCES `persona` (`idpersona`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pedido_ibfk_2` FOREIGN KEY (`tipopagoid`) REFERENCES `tipopago` (`idtipopago`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `permisos`
--
ALTER TABLE `permisos`
  ADD CONSTRAINT `permisos_ibfk_1` FOREIGN KEY (`rolid`) REFERENCES `rol` (`idrol`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `permisos_ibfk_2` FOREIGN KEY (`moduloid`) REFERENCES `modulo` (`idmodulo`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `persona`
--
ALTER TABLE `persona`
  ADD CONSTRAINT `persona_ibfk_1` FOREIGN KEY (`rolid`) REFERENCES `rol` (`idrol`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `producto`
--
ALTER TABLE `producto`
  ADD CONSTRAINT `producto_ibfk_1` FOREIGN KEY (`categoriaid`) REFERENCES `categoria` (`idcategoria`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `reembolso`
--
ALTER TABLE `reembolso`
  ADD CONSTRAINT `reembolso_ibfk_1` FOREIGN KEY (`pedidoid`) REFERENCES `pedido` (`idpedido`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
