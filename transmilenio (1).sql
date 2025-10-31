-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 30-10-2025 a las 02:33:51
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
-- Base de datos: `transmilenio`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `buses`
--
/* Se crea una tabla llamada 'buses' ,que contenga la informacion 
de la ruta de a hacia donde va dirigido,y su tipo ya sea (alimentador o transmilenio*/
CREATE TABLE `buses` ( 
  `id_bus` int(11) NOT NULL,
  `nombre_bus` varchar(100) DEFAULT NULL,
  `tipo_bus` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `buses`
--
/*Aqui se agrega la informacion que tendra la tabla 'buses' ya creada,
como la ruta que tiene,y su tipo de bus*/
INSERT INTO `buses` (`id_bus`, `nombre_bus`, `tipo_bus`) VALUES
(1, 'Bus C15', 'Transmilenio'),
(2, 'Bus C15 ,  Bus 11-9', 'Transmilenio'),
(3, 'Bus C15 ', 'Transmilenio');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estaciones`
--
/*Se crea una tabla llamada 'estaciones' que nos permite ver y registrar
 las estaciones en la que se bajaria el susuario para llegar a su destino */
CREATE TABLE `estaciones` (
  `id_estacion` int(11) NOT NULL,
  `nombre_estacion` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `estaciones`
--
/*Aqui se registrarian las 'estaciones' en las cuales se bajara el usuario el bus
 y el destino que tiene */
INSERT INTO `estaciones` (`id_estacion`, `nombre_estacion`) VALUES
(1, 'Portal Suba');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `recarga`
--
/*Se crea una tabla llamada 'recarga' para saber que 
informacion nos mostrara la tabla */ 
CREATE TABLE `recarga` (
  `id_recarga` int(11) NOT NULL,
  `saldo` int(11) DEFAULT NULL,
  `fecha` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `recarga`
--
/*Aqui se veria la informacion de saldo y 
fecha de recarga de la tajerta */
INSERT INTO `recarga` (`id_recarga`, `saldo`, `fecha`) VALUES
(1, 30, '2025-11-10 00:00:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rutas`
--
/*Se crea una tabla 'rutas' para que el usuario sepa que ruta tomara el 
(transmilenio,alimentador),si para en la que el se bajara y los horarios 
en que los buses iniciaran y finalizaran su rrecorrido */
CREATE TABLE `rutas` (
  `id_ruta` int(11) NOT NULL,
  `nombre_ruta` varchar(50) DEFAULT NULL,
  `horario_inicio` time DEFAULT NULL,
  `horario_final` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `rutas`
--
/*Aqui ya agregamos la informacion a la tabla 'rutas' insertando 
la parada del bus y sus horario en el que estara disponible*/
INSERT INTO `rutas` (`id_ruta`, `nombre_ruta`, `horario_inicio`, `horario_final`) VALUES
(1, 'Portal Suba', '05:30:00', '11:00:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tarjetas`
--
/*Se crea la tabla 'tarjetas' para la conexion con las anteriores tablas,
que permite llevar una registro del historial de la tarjeta */
CREATE TABLE `tarjetas` (
  `id_tarjeta` int(11) NOT NULL,
  `numero_tarjeta` int(11) NOT NULL,
  `saldo` int(11) DEFAULT NULL,
  `nombre_pasajero` varchar(100) DEFAULT NULL,
  `documento` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tarjetas`
--
/* Aqui se registrari la informacion del dueño de la 'tarjeta' 
como su numero de tarjeta,su nombre,numero de documento y el saldo de esta */
INSERT INTO `tarjetas` (`id_tarjeta`, `numero_tarjeta`, `saldo`, `nombre_pasajero`, `documento`) VALUES
(1, 1034455500, 30, 'Nicol Neira Lopez', '1031646416');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `viaje`
--
/* Se crea una tabla 'viaje' para saber en su historial que viajes realiza 
el usuario y de cuanto tiempo y cada cuanto  */
CREATE TABLE `viaje` (
  `id_viaje` int(11) NOT NULL,
  `nombre_pasajero` varchar(100) DEFAULT NULL,
  `estacion_origen` varchar(100) DEFAULT NULL,
  `estacion_destino` varchar(100) DEFAULT NULL,
  `valor_pasaje` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `viaje`
--
/*Aqui se registran su estacion de origen y su destino final 
en que estacion o parada */ 
INSERT INTO `viaje` (`id_viaje`, `nombre_pasajero`, `estacion_origen`, `estacion_destino`, `valor_pasaje`) VALUES
(1, 'Nicol', 'Marly', 'Portal Suba', 3);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `buses`
--
ALTER TABLE `buses`
  ADD PRIMARY KEY (`id_bus`);

--
-- Indices de la tabla `estaciones`
--
ALTER TABLE `estaciones`
  ADD PRIMARY KEY (`id_estacion`);

--
-- Indices de la tabla `recarga`
--
ALTER TABLE `recarga`
  ADD PRIMARY KEY (`id_recarga`);

--
-- Indices de la tabla `rutas`
--
ALTER TABLE `rutas`
  ADD PRIMARY KEY (`id_ruta`);

--
-- Indices de la tabla `tarjetas`
--
ALTER TABLE `tarjetas`
  ADD PRIMARY KEY (`id_tarjeta`);

--
-- Indices de la tabla `viaje`
--
ALTER TABLE `viaje`
  ADD PRIMARY KEY (`id_viaje`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `buses`
--
ALTER TABLE `buses`
  MODIFY `id_bus` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `estaciones`
--
ALTER TABLE `estaciones`
  MODIFY `id_estacion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `recarga`
--
ALTER TABLE `recarga`
  MODIFY `id_recarga` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `rutas`
--
ALTER TABLE `rutas`
  MODIFY `id_ruta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `tarjetas`
--
ALTER TABLE `tarjetas`
  MODIFY `id_tarjeta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `viaje`
--
ALTER TABLE `viaje`
  MODIFY `id_viaje` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
