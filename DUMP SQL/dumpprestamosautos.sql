-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 01-10-2025 a las 16:50:36
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `prestamosautos`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cars`
--

CREATE TABLE `cars` (
  `id` int(11) NOT NULL,
  `marca` varchar(50) NOT NULL,
  `modelo` varchar(50) NOT NULL,
  `version` varchar(100) DEFAULT NULL,
  `ano` int(11) DEFAULT NULL,
  `kilometraje` int(11) DEFAULT NULL,
  `estado` enum('Disponible','Prestado','Vendido') NOT NULL DEFAULT 'Disponible',
  `patente` varchar(15) NOT NULL,
  `chasis` varchar(50) DEFAULT NULL,
  `motor` varchar(50) DEFAULT NULL,
  `garantia` tinyint(1) DEFAULT 1,
  `sector` enum('Ventas','Servicios','Taller') DEFAULT NULL,
  `categoria` enum('Sustituto','Dueño','Demo') NOT NULL,
  `sucursal` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cars`
--

INSERT INTO `cars` (`id`, `marca`, `modelo`, `version`, `ano`, `kilometraje`, `estado`, `patente`, `chasis`, `motor`, `garantia`, `sector`, `categoria`, `sucursal`, `created_at`, `updated_at`) VALUES
(3, 'Volkswagen', 'T-Cross', 'Trendline 170 TSI', 2025, 7, 'Disponible', '2FSX6', '1234abcd', 'ms54788', 1, 'Ventas', 'Dueño', 'Adolfo de la Vega 379', '2025-09-18 20:58:16', '2025-09-29 11:22:07'),
(6, 'Volkswagen', 'Tera', 'Outfit', 2025, 12, 'Disponible', '2FSX6ss', '12345ABCss', 'XYZ987ss', 1, 'Servicios', 'Dueño', 'Adolfo de la Vega 379', '2025-09-29 12:29:05', '2025-09-29 12:29:05'),
(8, 'Volkswagen', 'T-Cross', 'Comfortline 1.4 TSI', 2025, 55, 'Disponible', '123asd654', 'lkjhgf098', 'aaassdd', 1, 'Ventas', 'Demo', 'Adolfo de la Vega 379', '2025-09-29 13:00:33', '2025-10-01 13:41:56'),
(10, 'Volkswagen', 'Amarok', 'V6 Hero', 2025, 55, 'Disponible', '123asd65422', 'lkjhgf09833', 'aaassdd', 1, 'Ventas', 'Demo', 'Adolfo de la Vega 379', '2025-09-29 13:00:57', '2025-10-01 13:51:50'),
(12, 'Volkswagen', 'Amarok', 'V6 Hero', 2025, 55, 'Disponible', '123ghj', 'hgf678', 'aaassdd22', 0, 'Servicios', 'Sustituto', 'Adolfo de la Vega 379', '2025-09-29 13:01:40', '2025-09-29 13:01:40'),
(14, 'Volkswagen', 'Vento', 'GLI', 2023, 8, 'Disponible', 'SO345LO', '45SO45LO', '2025SOLO', 1, 'Ventas', 'Sustituto', 'Adolfo de la Vega 379', '2025-09-29 13:08:04', '2025-09-29 13:08:04');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `car_photos`
--

CREATE TABLE `car_photos` (
  `id` int(11) NOT NULL,
  `car_id` int(11) NOT NULL,
  `photo_url` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `car_photos`
--

INSERT INTO `car_photos` (`id`, `car_id`, `photo_url`, `created_at`) VALUES
(13, 3, 'data:image/jpeg;base64', '2025-09-26 15:07:27'),
(14, 3, '/9j/4AAQSkZJRgABAQEBMAEwAAD/4gvgSUNDX1BST0ZJTEUAAQEAAAvQAAAAAAIAAABtbnRyUkdCIFhZWiAH3wACAA8AAAAAAABhY3NwAAAAAAAAAAAAAAAAAAAAAAAAAAEAAAAAAAAAAAAA9tYAAQAAAADTLQAAAAA9DrLerpOXvptnJs6MCkPOAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABBkZXNj', '2025-09-26 15:07:27'),
(15, 3, 'data:image/jpeg;base64', '2025-09-26 15:07:27'),
(16, 3, '/9j/4AAQSkZJRgABAQAAAQABAAD/4gHYSUNDX1BST0ZJTEUAAQEAAAHIbGNtcwIQAABtbnRyUkdCIFhZWiAH4gADABQACQAOAB1hY3NwTVNGVAAAAABzYXdzY3RybAAAAAAAAAAAAAAAAAAA9tYAAQAAAADTLWhhbmSdkQA9QICwPUB0LIGepSKOAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAlkZXNj', '2025-09-26 15:07:27'),
(17, 6, 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAfQAAAH0CAYAAADL1t+KAAAQAElEQVR4AeydB4AUNRfHX5Jp267SFRQEC6hYsCEWxIqFz8LZAEFUVEQBKQqWs4JdQUSkqVQPARFFEBQQ7NhQsIAC0stxZcv05HtzFAEBaUe5y7DZnZ3JvLz8spN/XrK3UJCbJCAJSAKSgCQgCRzyBKSgH/JNKCsgCUgCkoAkIAkAlK6gS8KSgCQgC', '2025-09-29 12:29:05'),
(18, 6, 'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQEBMAEwAAD/4gvgSUNDX1BST0ZJTEUAAQEAAAvQAAAAAAIAAABtbnRyUkdCIFhZWiAH3wACAA8AAAAAAABhY3NwAAAAAAAAAAAAAAAAAAAAAAAAAAEAAAAAAAAAAAAA9tYAAQAAAADTLQAAAAA9DrLerpOXvptnJs6MCkPOAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABBkZXNj', '2025-09-29 12:29:05'),
(19, 8, 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAfQAAAH0CAYAAADL1t+KAAAQAElEQVR4AeydB4AUNRfHX5Jp267SFRQEC6hYsCEWxIqFz8LZAEFUVEQBKQqWs4JdQUSkqVQPARFFEBQQ7NhQsIAC0stxZcv05HtzFAEBaUe5y7DZnZ3JvLz8spN/XrK3UJCbJCAJSAKSgCQgCRzyBKSgH/JNKCsgCUgCkoAkIAkAlK6gS8KSgCQgC', '2025-09-29 13:00:33'),
(20, 8, 'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/4gHYSUNDX1BST0ZJTEUAAQEAAAHIbGNtcwIQAABtbnRyUkdCIFhZWiAH4gADABQACQAOAB1hY3NwTVNGVAAAAABzYXdzY3RybAAAAAAAAAAAAAAAAAAA9tYAAQAAAADTLWhhbmSdkQA9QICwPUB0LIGepSKOAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAlkZXNj', '2025-09-29 13:00:33'),
(21, 10, 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAfQAAAH0CAYAAADL1t+KAAAQAElEQVR4AeydB4AUNRfHX5Jp267SFRQEC6hYsCEWxIqFz8LZAEFUVEQBKQqWs4JdQUSkqVQPARFFEBQQ7NhQsIAC0stxZcv05HtzFAEBaUe5y7DZnZ3JvLz8spN/XrK3UJCbJCAJSAKSgCQgCRzyBKSgH/JNKCsgCUgCkoAkIAkAlK6gS8KSgCQgC', '2025-09-29 13:00:57'),
(22, 10, 'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/4gHYSUNDX1BST0ZJTEUAAQEAAAHIbGNtcwIQAABtbnRyUkdCIFhZWiAH4gADABQACQAOAB1hY3NwTVNGVAAAAABzYXdzY3RybAAAAAAAAAAAAAAAAAAA9tYAAQAAAADTLWhhbmSdkQA9QICwPUB0LIGepSKOAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAlkZXNj', '2025-09-29 13:00:57'),
(23, 12, 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAfQAAAH0CAYAAADL1t+KAAAQAElEQVR4AeydB4AUNRfHX5Jp267SFRQEC6hYsCEWxIqFz8LZAEFUVEQBKQqWs4JdQUSkqVQPARFFEBQQ7NhQsIAC0stxZcv05HtzFAEBaUe5y7DZnZ3JvLz8spN/XrK3UJCbJCAJSAKSgCQgCRzyBKSgH/JNKCsgCUgCkoAkIAkAlK6gS8KSgCQgC', '2025-09-29 13:01:40'),
(24, 12, 'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/4gHYSUNDX1BST0ZJTEUAAQEAAAHIbGNtcwIQAABtbnRyUkdCIFhZWiAH4gADABQACQAOAB1hY3NwTVNGVAAAAABzYXdzY3RybAAAAAAAAAAAAAAAAAAA9tYAAQAAAADTLWhhbmSdkQA9QICwPUB0LIGepSKOAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAlkZXNj', '2025-09-29 13:01:40'),
(25, 14, 'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQEBMAEwAAD/4gvgSUNDX1BST0ZJTEUAAQEAAAvQAAAAAAIAAABtbnRyUkdCIFhZWiAH3wACAA8AAAAAAABhY3NwAAAAAAAAAAAAAAAAAAAAAAAAAAEAAAAAAAAAAAAA9tYAAQAAAADTLQAAAAA9DrLerpOXvptnJs6MCkPOAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABBkZXNj', '2025-09-29 13:08:04'),
(26, 14, 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAfQAAAH0CAYAAADL1t+KAAAQAElEQVR4AeydB4AUNRfHX5Jp267SFRQEC6hYsCEWxIqFz8LZAEFUVEQBKQqWs4JdQUSkqVQPARFFEBQQ7NhQsIAC0stxZcv05HtzFAEBaUe5y7DZnZ3JvLz8spN/XrK3UJCbJCAJSAKSgCQgCRzyBKSgH/JNKCsgCUgCkoAkIAkAlK6gS8KSgCQgC', '2025-09-29 13:08:04');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clients`
--

CREATE TABLE `clients` (
  `id` int(11) NOT NULL,
  `nombreCompleto` varchar(100) NOT NULL,
  `fechaNacimiento` date DEFAULT NULL,
  `dni` varchar(15) NOT NULL,
  `carnetManejo` varchar(20) DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `celular` varchar(25) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `cuil` varchar(15) DEFAULT NULL,
  `estadoCivil` enum('Soltero/a','Casado/a','Divorciado/a','Viudo/a','Otro') DEFAULT NULL,
  `fotoCarnetFrente` varchar(255) DEFAULT NULL,
  `fotoCarnetDorso` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `clients`
--

INSERT INTO `clients` (`id`, `nombreCompleto`, `fechaNacimiento`, `dni`, `carnetManejo`, `direccion`, `celular`, `email`, `cuil`, `estadoCivil`, `fotoCarnetFrente`, `fotoCarnetDorso`, `created_at`, `updated_at`) VALUES
(2, 'Juan Moreno', '2025-09-16', '333434', '3443555', 'Av. Siemjgjggjjhgjhg', '11-5555-1234', 'jhffjhf.perez@example.com', '3317775555', 'Divorciado/a', 'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQEBMAEwAAD/4gvgSUNDX1BST0ZJTEUAAQEAAAvQAAAAAAIAAABtbnRyUkdCIFhZWiAH3wACAA8AAAAAAABhY3NwAAAAAAAAAAAAAAAAAAAAAAAAAAEAAAAAAAAAAAAA9tYAAQAAAADTLQAAAAA9DrLerpOXvptnJs6MCkPOAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABBkZXNj', 'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/4gHYSUNDX1BST0ZJTEUAAQEAAAHIbGNtcwIQAABtbnRyUkdCIFhZWiAH4gADABQACQAOAB1hY3NwTVNGVAAAAABzYXdzY3RybAAAAAAAAAAAAAAAAAAA9tYAAQAAAADTLWhhbmSdkQA9QICwPUB0LIGepSKOAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAlkZXNj', '2025-09-18 20:13:38', '2025-09-18 20:19:47'),
(3, 'adasd', '2025-09-07', '123213', '7878', 'asasdjhdkjh', '2314564', 'lucaslopez@gmail.com', '456456', 'Soltero/a', 'uploads\\fotoCarnetFrente-1758233542397.png', 'uploads\\fotoCarnetDorso-1758233542426.png', '2025-09-18 22:02:05', '2025-09-18 22:12:22'),
(4, 'aaaaaaaaaaaaaaa', '2025-09-07', '2222222222222', '55555555555555555', 'ffffffffffffffffffffffffffff', '444444444444', 'juan.perez@44example.com', '344444444444444', 'Soltero/a', 'uploads\\fotoCarnetFrente-1758233928065.jpg', 'uploads\\fotoCarnetDorso-1758233928070.png', '2025-09-18 22:18:48', '2025-09-18 22:18:48');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `prestaciones`
--

CREATE TABLE `prestaciones` (
  `id` int(11) NOT NULL,
  `car_id` int(11) NOT NULL,
  `client_id` int(11) NOT NULL,
  `loanDate` date NOT NULL,
  `returnDate` date DEFAULT NULL,
  `status` enum('Activa','Finalizada','Finalizada y firmada') NOT NULL,
  `gestionadoPor` varchar(100) DEFAULT NULL,
  `autorizadoPor` varchar(100) DEFAULT NULL,
  `ficha_escaneada_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `ficha_firmada_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `prestaciones`
--

INSERT INTO `prestaciones` (`id`, `car_id`, `client_id`, `loanDate`, `returnDate`, `status`, `gestionadoPor`, `autorizadoPor`, `ficha_escaneada_url`, `created_at`, `updated_at`, `ficha_firmada_path`) VALUES
(3, 3, 2, '2025-09-18', '2025-09-19', 'Finalizada', 'Nico', 'Sofia Yacumo', NULL, '2025-09-18 22:17:17', '2025-09-19 13:14:33', NULL),
(4, 3, 3, '2025-09-22', '2025-09-26', 'Finalizada', 'Yo', 'Otro', NULL, '2025-09-22 15:29:08', '2025-09-26 13:54:13', NULL),
(5, 3, 3, '2025-09-26', '2025-09-29', 'Finalizada y firmada', 'sofia', 'nico', 'uploads\\fichaPrestamo-1759144927298-175030591.jpg', '2025-09-26 14:43:44', '2025-09-29 11:22:07', NULL),
(6, 10, 2, '2025-10-01', '2025-10-01', 'Finalizada', 'Yo', 'Otro', NULL, '2025-10-01 11:23:23', '2025-10-01 12:18:25', NULL),
(8, 8, 3, '2025-10-01', '2025-10-01', '', 'sofia', 'nico', NULL, '2025-10-01 13:37:27', '2025-10-01 13:37:54', 'uploads\\fichaFirmada-1759325874944.png'),
(10, 8, 2, '2025-10-01', '2025-10-01', '', 'Sofi', 'Nico', NULL, '2025-10-01 13:41:33', '2025-10-01 13:41:56', 'uploads\\fichaFirmada-1759326116761.jpg'),
(11, 10, 2, '2025-10-01', '2025-10-01', '', 'nico', 'Nico', NULL, '2025-10-01 13:46:29', '2025-10-01 13:46:54', 'uploads\\fichaFirmada-1759326414327.png'),
(12, 10, 2, '2025-10-01', '2025-10-01', '', 'So', 'Ni', NULL, '2025-10-01 13:51:27', '2025-10-01 13:51:50', 'uploads\\fichaFirmada-1759326710114.jpg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `prestacion_fotos`
--

CREATE TABLE `prestacion_fotos` (
  `id` int(11) NOT NULL,
  `prestacion_id` int(11) NOT NULL,
  `photo_url` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `prestacion_fotos`
--

INSERT INTO `prestacion_fotos` (`id`, `prestacion_id`, `photo_url`, `created_at`) VALUES
(1, 6, 'uploads\\fotosDevolucion-1759321095024.png', '2025-10-01 12:18:15'),
(2, 6, 'uploads\\fotosDevolucion-1759321095029.jpg', '2025-10-01 12:18:15'),
(7, 8, 'uploads\\fotosDevolucion-1759325865542.png', '2025-10-01 13:37:45'),
(8, 8, 'uploads\\fotosDevolucion-1759325865545.jpg', '2025-10-01 13:37:45'),
(11, 10, 'uploads\\fotosDevolucion-1759326106888.png', '2025-10-01 13:41:46'),
(12, 10, 'uploads\\fotosDevolucion-1759326106890.jpg', '2025-10-01 13:41:46'),
(13, 11, 'uploads\\fotosDevolucion-1759326404511.png', '2025-10-01 13:46:44'),
(14, 11, 'uploads\\fotosDevolucion-1759326404513.jpg', '2025-10-01 13:46:44'),
(15, 12, 'uploads\\fotosDevolucion-1759326700659.jpg', '2025-10-01 13:51:40'),
(16, 12, 'uploads\\fotosDevolucion-1759326700670.png', '2025-10-01 13:51:40');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('Admin','Ventas','Posventa') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `users`
--

INSERT INTO `users` (`id`, `username`, `password_hash`, `role`, `created_at`) VALUES
(1, 'sofiaadmin', '$2b$10$xVy0Wp2d/Fi1PHtfM/qaH.5a.FO14om08lu72flMlwPiCV5Yw6CN2', 'Admin', '2025-09-18 21:15:48'),
(2, 'Matias', '$2b$10$ABUIQilzO9/U6W2oO9AKgu88AHlCLI7Ee3rxg2wgT5DQr71BTtk92', 'Admin', '2025-09-18 21:28:37'),
(3, 'maxi', '$2b$10$3z2ITNbfKwPJ2iPbcKLx5.dOVdMqGoH39paG3.4ZY/0DnwQOsqzRC', 'Posventa', '2025-09-19 13:24:00');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cars`
--
ALTER TABLE `cars`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `patente` (`patente`),
  ADD UNIQUE KEY `chasis` (`chasis`);

--
-- Indices de la tabla `car_photos`
--
ALTER TABLE `car_photos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `car_id` (`car_id`);

--
-- Indices de la tabla `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `dni` (`dni`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `cuil` (`cuil`);

--
-- Indices de la tabla `prestaciones`
--
ALTER TABLE `prestaciones`
  ADD PRIMARY KEY (`id`),
  ADD KEY `car_id` (`car_id`),
  ADD KEY `client_id` (`client_id`);

--
-- Indices de la tabla `prestacion_fotos`
--
ALTER TABLE `prestacion_fotos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `prestacion_id` (`prestacion_id`);

--
-- Indices de la tabla `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `cars`
--
ALTER TABLE `cars`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `car_photos`
--
ALTER TABLE `car_photos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT de la tabla `clients`
--
ALTER TABLE `clients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `prestaciones`
--
ALTER TABLE `prestaciones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `prestacion_fotos`
--
ALTER TABLE `prestacion_fotos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `car_photos`
--
ALTER TABLE `car_photos`
  ADD CONSTRAINT `car_photos_ibfk_1` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `prestaciones`
--
ALTER TABLE `prestaciones`
  ADD CONSTRAINT `prestaciones_ibfk_1` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`),
  ADD CONSTRAINT `prestaciones_ibfk_2` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`);

--
-- Filtros para la tabla `prestacion_fotos`
--
ALTER TABLE `prestacion_fotos`
  ADD CONSTRAINT `prestacion_fotos_ibfk_1` FOREIGN KEY (`prestacion_id`) REFERENCES `prestaciones` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
