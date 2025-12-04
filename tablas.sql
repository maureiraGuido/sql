-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         10.4.32-MariaDB - mariadb.org binary distribution
-- SO del servidor:              Win64
-- HeidiSQL Versión:             12.13.0.7147
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Volcando estructura de base de datos para proyecto
CREATE DATABASE IF NOT EXISTS `proyecto` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `proyecto`;

-- Volcando estructura para tabla proyecto.carrito
CREATE TABLE IF NOT EXISTS `carrito` (
  `id_carrito` int(11) NOT NULL AUTO_INCREMENT,
  `id_usuario` int(11) DEFAULT NULL,
  `estado` enum('abierto','cerrado') DEFAULT 'abierto',
  PRIMARY KEY (`id_carrito`),
  KEY `carrito_ibfk_1` (`id_usuario`),
  CONSTRAINT `carrito_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla proyecto.carrito: ~2 rows (aproximadamente)
INSERT INTO `carrito` (`id_carrito`, `id_usuario`, `estado`) VALUES
	(1, 1, 'abierto'),
	(2, 2, 'abierto');

-- Volcando estructura para tabla proyecto.compras
CREATE TABLE IF NOT EXISTS `compras` (
  `id_compra` int(11) NOT NULL AUTO_INCREMENT,
  `id_usuario` int(11) DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_compra`),
  KEY `compras_ibfk_1` (`id_usuario`),
  CONSTRAINT `compras_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla proyecto.compras: ~20 rows (aproximadamente)
INSERT INTO `compras` (`id_compra`, `id_usuario`, `total`, `fecha`) VALUES
	(1, 2, 55499.00, '2025-12-04 11:16:30'),
	(2, 2, 55499.00, '2025-12-04 11:16:33'),
	(3, 2, 55499.00, '2025-12-04 11:16:34'),
	(4, 2, 55499.00, '2025-12-04 11:16:35'),
	(5, 2, 55499.00, '2025-12-04 11:16:36'),
	(6, 2, 55499.00, '2025-12-04 11:16:37'),
	(7, 2, 55499.00, '2025-12-04 11:16:43'),
	(8, 2, 55499.00, '2025-12-04 11:16:46'),
	(9, 2, 55499.00, '2025-12-04 11:16:47'),
	(10, 2, 55499.00, '2025-12-04 11:16:48'),
	(11, 2, 55499.00, '2025-12-04 12:10:13'),
	(12, 2, 55499.00, '2025-12-04 12:11:51'),
	(13, 2, 9500.00, '2025-12-04 16:58:58'),
	(14, 2, 9500.00, '2025-12-04 17:05:01'),
	(15, 1, 45999.00, '2025-12-04 17:20:41'),
	(16, 1, 91998.00, '2025-12-04 17:44:37'),
	(17, 1, 91998.00, '2025-12-04 17:44:40'),
	(18, 1, 91998.00, '2025-12-04 17:44:40'),
	(19, 1, 91998.00, '2025-12-04 17:44:41'),
	(20, 1, 91998.00, '2025-12-04 17:44:46');

-- Volcando estructura para tabla proyecto.detalles_carrito
CREATE TABLE IF NOT EXISTS `detalles_carrito` (
  `id_detalle_carrito` int(11) NOT NULL AUTO_INCREMENT,
  `id_carrito` int(11) DEFAULT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `cantidad` int(11) DEFAULT NULL,
  `precio_unitario` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id_detalle_carrito`),
  KEY `detalles_carrito_ibfk_1` (`id_carrito`),
  KEY `detalles_carrito_ibfk_2` (`id_producto`),
  CONSTRAINT `detalles_carrito_ibfk_1` FOREIGN KEY (`id_carrito`) REFERENCES `carrito` (`id_carrito`) ON DELETE CASCADE,
  CONSTRAINT `detalles_carrito_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla proyecto.detalles_carrito: ~2 rows (aproximadamente)
INSERT INTO `detalles_carrito` (`id_detalle_carrito`, `id_carrito`, `id_producto`, `cantidad`, `precio_unitario`) VALUES
	(5, 2, 3, 1, 9500.00),
	(6, 1, 2, 2, 45999.00);

-- Volcando estructura para tabla proyecto.detalles_compra
CREATE TABLE IF NOT EXISTS `detalles_compra` (
  `id_detalle` int(11) NOT NULL AUTO_INCREMENT,
  `id_compra` int(11) DEFAULT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `cantidad` int(11) DEFAULT NULL,
  `precio_unitario` decimal(10,2) DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id_detalle`),
  KEY `detalles_compra_ibfk_1` (`id_compra`),
  KEY `detalles_compra_ibfk_2` (`id_producto`),
  CONSTRAINT `detalles_compra_ibfk_1` FOREIGN KEY (`id_compra`) REFERENCES `compras` (`id_compra`) ON DELETE CASCADE,
  CONSTRAINT `detalles_compra_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla proyecto.detalles_compra: ~32 rows (aproximadamente)
INSERT INTO `detalles_compra` (`id_detalle`, `id_compra`, `id_producto`, `cantidad`, `precio_unitario`, `subtotal`) VALUES
	(1, 1, 2, 1, 45999.00, 45999.00),
	(2, 1, 3, 1, 9500.00, 9500.00),
	(3, 2, 2, 1, 45999.00, 45999.00),
	(4, 2, 3, 1, 9500.00, 9500.00),
	(5, 3, 2, 1, 45999.00, 45999.00),
	(6, 3, 3, 1, 9500.00, 9500.00),
	(7, 4, 2, 1, 45999.00, 45999.00),
	(8, 4, 3, 1, 9500.00, 9500.00),
	(9, 5, 2, 1, 45999.00, 45999.00),
	(10, 5, 3, 1, 9500.00, 9500.00),
	(11, 6, 2, 1, 45999.00, 45999.00),
	(12, 6, 3, 1, 9500.00, 9500.00),
	(13, 7, 2, 1, 45999.00, 45999.00),
	(14, 7, 3, 1, 9500.00, 9500.00),
	(15, 8, 2, 1, 45999.00, 45999.00),
	(16, 8, 3, 1, 9500.00, 9500.00),
	(17, 9, 2, 1, 45999.00, 45999.00),
	(18, 9, 3, 1, 9500.00, 9500.00),
	(19, 10, 2, 1, 45999.00, 45999.00),
	(20, 10, 3, 1, 9500.00, 9500.00),
	(21, 11, 2, 1, 45999.00, 45999.00),
	(22, 11, 3, 1, 9500.00, 9500.00),
	(23, 12, 2, 1, 45999.00, 45999.00),
	(24, 12, 3, 1, 9500.00, 9500.00),
	(25, 13, 3, 1, 9500.00, 9500.00),
	(26, 14, 3, 1, 9500.00, 9500.00),
	(27, 15, 2, 1, 45999.00, 45999.00),
	(28, 16, 2, 2, 45999.00, 91998.00),
	(29, 17, 2, 2, 45999.00, 91998.00),
	(30, 18, 2, 2, 45999.00, 91998.00),
	(31, 19, 2, 2, 45999.00, 91998.00),
	(32, 20, 2, 2, 45999.00, 91998.00);

-- Volcando estructura para tabla proyecto.favoritos
CREATE TABLE IF NOT EXISTS `favoritos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_usuario` int(11) DEFAULT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `favoritos_ibfk_1` (`id_usuario`),
  KEY `favoritos_ibfk_2` (`id_producto`),
  CONSTRAINT `favoritos_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `favoritos_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla proyecto.favoritos: ~0 rows (aproximadamente)

-- Volcando estructura para tabla proyecto.products
CREATE TABLE IF NOT EXISTS `products` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  `precio` decimal(10,2) DEFAULT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  `creado` timestamp NOT NULL DEFAULT current_timestamp(),
  `stock` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla proyecto.products: ~2 rows (aproximadamente)
INSERT INTO `products` (`id`, `nombre`, `descripcion`, `precio`, `imagen`, `creado`, `stock`) VALUES
	(2, 'Nier automata', 'juegos de multiplataforma', 45999.00, '693098ed712ad_nier automata.jpg', '2025-12-03 20:09:17', 6),
	(3, 'Five Nights at Freddy’s 2', '\'Vuelve el terror en esta secuela con los animatronicos más aterradores ', 9500.00, '693099820ee10_fnaf2.jpg', '2025-12-03 20:11:46', 3);

-- Volcando estructura para tabla proyecto.tickets
CREATE TABLE IF NOT EXISTS `tickets` (
  `id_ticket` int(11) NOT NULL AUTO_INCREMENT,
  `id_compra` int(11) DEFAULT NULL,
  `numero_ticket` varchar(30) NOT NULL,
  `pdf_ruta` varchar(255) DEFAULT NULL,
  `fecha_emision` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_ticket`),
  UNIQUE KEY `numero_ticket` (`numero_ticket`),
  KEY `id_compra` (`id_compra`),
  CONSTRAINT `tickets_ibfk_1` FOREIGN KEY (`id_compra`) REFERENCES `compras` (`id_compra`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla proyecto.tickets: ~0 rows (aproximadamente)

-- Volcando estructura para tabla proyecto.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `rol` varchar(50) DEFAULT NULL,
  `token` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla proyecto.users: ~2 rows (aproximadamente)
INSERT INTO `users` (`id`, `nombre`, `email`, `password`, `rol`, `token`, `created_at`) VALUES
	(1, 'jere', 'maureirajeremy10@gmail.com', '$2y$10$sBZumevoIKgIBuNWS77H6eKRC8lTVKr.zndtb8I0zrlxCjFeJHSgG', 'cliente', 'ee016d31373379894794234805697d38', '2025-12-04 17:44:12'),
	(2, 'sofia', 'sofia1@gmail.com', '$2y$10$ddb3Ounewr0Mjxs7MIY5gOvs4V/t2XnPMxNJa7ETrAwNAM5itsSW.', 'admin', '829855af82b34e928c3fbdc43836d13a', '2025-12-04 17:24:32');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
