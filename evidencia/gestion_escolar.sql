-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3306
-- Tiempo de generación: 04-12-2026 a las 13:07:37
-- Versión del servidor: 9.1.0
-- Versión de PHP: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `gestion_escolar`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
CREATE TABLE IF NOT EXISTS `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
CREATE TABLE IF NOT EXISTS `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissions_group_id_b120cbf9` (`group_id`),
  KEY `auth_group_permissions_permission_id_84c5c92e` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
CREATE TABLE IF NOT EXISTS `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  KEY `auth_permission_content_type_id_2f476e4b` (`content_type_id`)
) ENGINE=MyISAM AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add Alumno', 1, 'add_alumno'),
(2, 'Can change Alumno', 1, 'change_alumno'),
(3, 'Can delete Alumno', 1, 'delete_alumno'),
(4, 'Can view Alumno', 1, 'view_alumno'),
(5, 'Can add log entry', 2, 'add_logentry'),
(6, 'Can change log entry', 2, 'change_logentry'),
(7, 'Can delete log entry', 2, 'delete_logentry'),
(8, 'Can view log entry', 2, 'view_logentry'),
(9, 'Can add permission', 3, 'add_permission'),
(10, 'Can change permission', 3, 'change_permission'),
(11, 'Can delete permission', 3, 'delete_permission'),
(12, 'Can view permission', 3, 'view_permission'),
(13, 'Can add group', 4, 'add_group'),
(14, 'Can change group', 4, 'change_group'),
(15, 'Can delete group', 4, 'delete_group'),
(16, 'Can view group', 4, 'view_group'),
(17, 'Can add user', 5, 'add_user'),
(18, 'Can change user', 5, 'change_user'),
(19, 'Can delete user', 5, 'delete_user'),
(20, 'Can view user', 5, 'view_user'),
(21, 'Can add content type', 6, 'add_contenttype'),
(22, 'Can change content type', 6, 'change_contenttype'),
(23, 'Can delete content type', 6, 'delete_contenttype'),
(24, 'Can view content type', 6, 'view_contenttype'),
(25, 'Can add session', 7, 'add_session'),
(26, 'Can change session', 7, 'change_session'),
(27, 'Can delete session', 7, 'delete_session'),
(28, 'Can view session', 7, 'view_session'),
(29, 'Can add Curso', 8, 'add_curso'),
(30, 'Can change Curso', 8, 'change_curso'),
(31, 'Can delete Curso', 8, 'delete_curso'),
(32, 'Can view Curso', 8, 'view_curso'),
(33, 'Can add Profesor', 9, 'add_profesor'),
(34, 'Can change Profesor', 9, 'change_profesor'),
(35, 'Can delete Profesor', 9, 'delete_profesor'),
(36, 'Can view Profesor', 9, 'view_profesor');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
CREATE TABLE IF NOT EXISTS `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `first_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
CREATE TABLE IF NOT EXISTS `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_user_id_6a12ed8b` (`user_id`),
  KEY `auth_user_groups_group_id_97559544` (`group_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
CREATE TABLE IF NOT EXISTS `auth_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permissions_user_id_a95ead1b` (`user_id`),
  KEY `auth_user_user_permissions_permission_id_1fbb5f2c` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
CREATE TABLE IF NOT EXISTS `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext COLLATE utf8mb4_unicode_ci,
  `object_repr` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action_flag` smallint UNSIGNED NOT NULL,
  `change_message` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6` (`user_id`)
) ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
CREATE TABLE IF NOT EXISTS `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=MyISAM AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'gestion_escolar', 'alumno'),
(2, 'admin', 'logentry'),
(3, 'auth', 'permission'),
(4, 'auth', 'group'),
(5, 'auth', 'user'),
(6, 'contenttypes', 'contenttype'),
(7, 'sessions', 'session'),
(8, 'gestion_escolar', 'curso'),
(9, 'gestion_escolar', 'profesor');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
CREATE TABLE IF NOT EXISTS `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2026-10-16 00:30:36.795496'),
(2, 'auth', '0001_initial', '2026-10-16 00:30:37.254631'),
(3, 'admin', '0001_initial', '2026-10-16 00:30:37.447440'),
(4, 'admin', '0002_logentry_remove_auto_add', '2026-10-16 00:30:37.453962'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-10-16 00:30:37.460202'),
(6, 'contenttypes', '0002_remove_content_type_name', '2026-10-16 00:30:37.521724'),
(7, 'auth', '0002_alter_permission_name_max_length', '2026-10-16 00:30:37.556981'),
(8, 'auth', '0003_alter_user_email_max_length', '2026-10-16 00:30:37.593864'),
(9, 'auth', '0004_alter_user_username_opts', '2026-10-16 00:30:37.600970'),
(10, 'auth', '0005_alter_user_last_login_null', '2026-10-16 00:30:37.632062'),
(11, 'auth', '0006_require_contenttypes_0002', '2026-10-16 00:30:37.633070'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2026-10-16 00:30:37.638149'),
(13, 'auth', '0008_alter_user_username_max_length', '2026-10-16 00:30:37.663634'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2026-10-16 00:30:37.695793'),
(15, 'auth', '0010_alter_group_name_max_length', '2026-10-16 00:30:37.722174'),
(16, 'auth', '0011_update_proxy_permissions', '2026-10-16 00:30:37.729231'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2026-10-16 00:30:37.757319'),
(18, 'gestion_escolar', '0001_initial', '2026-10-16 00:43:16.725629'),
(19, 'sessions', '0001_initial', '2026-10-16 00:43:16.760629'),
(20, 'gestion_escolar', '0002_curso', '2026-10-16 01:00:27.298088'),
(21, 'gestion_escolar', '0003_curso_ultima_actualizacion', '2026-10-16 04:19:32.844136'),
(22, 'gestion_escolar', '0004_alter_alumno_fecha_registro_and_more', '2026-10-16 04:31:33.079052'),
(23, 'gestion_escolar', '0005_alter_alumno_fecha_registro_and_more', '2026-10-16 04:34:35.629356'),
(24, 'gestion_escolar', '0006_remove_curso_codigo_remove_curso_nivel_and_more', '2026-12-04 04:24:27.224438'),
(25, 'gestion_escolar', '0007_remove_alumno_grado_alumno_curso', '2026-12-04 06:20:09.572295'),
(26, 'gestion_escolar', '0008_profesor', '2026-12-04 10:24:46.741530'),
(27, 'gestion_escolar', '0009_curso_profesor_jefe', '2026-12-04 11:05:37.875043');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_session`
--

DROP TABLE IF EXISTS `django_session`;
CREATE TABLE IF NOT EXISTS `django_session` (
  `session_key` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `session_data` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `gestion_escolar_alumno`
--

DROP TABLE IF EXISTS `gestion_escolar_alumno`;
CREATE TABLE IF NOT EXISTS `gestion_escolar_alumno` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `rut` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `apellido` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `telefono` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `direccion` longtext COLLATE utf8mb4_unicode_ci,
  `activo` tinyint(1) NOT NULL,
  `fecha_registro` datetime(6) DEFAULT NULL,
  `ultima_actualizacion` datetime(6) DEFAULT NULL,
  `curso_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `gestion_escolar_alumno_curso_id_19460de1` (`curso_id`)
) ENGINE=MyISAM AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `gestion_escolar_alumno`
--

INSERT INTO `gestion_escolar_alumno` (`id`, `rut`, `nombre`, `apellido`, `email`, `fecha_nacimiento`, `telefono`, `direccion`, `activo`, `fecha_registro`, `ultima_actualizacion`, `curso_id`) VALUES
(4, '21.460.389-6', 'Matias', 'Leal', 'finnxx20@gmail.com', '2020-12-01', '+56955554444', 'alla en la esquina', 1, '2026-12-04 04:35:46.715124', '2026-12-04 11:12:15.146330', 11),
(5, '21.460.555-k', 'juan', 'Henríquez', 'test@gmail.com', '2026-11-06', '+56955554444', 'si', 1, '2026-12-04 06:22:18.851816', '2026-12-04 11:16:40.603875', 8),
(42, '20.555.777-7', 'Diego', 'Sandoval Ruiz', 'diego.sandoval@alumnos.cl', '2017-09-17', '+56971110017', 'Grecia 88', 0, '2026-12-04 11:36:01.559497', '2026-12-04 11:36:01.559497', 7),
(41, '17.876.666-6', 'Amanda', 'Zúñiga Rojas', 'amanda.zuniga@alumnos.cl', '2012-05-09', '+56971110016', 'Pablo Neruda 405', 1, '2026-12-04 11:36:01.558495', '2026-12-04 11:36:01.558495', 12),
(40, '17.987.555-5', 'Cristóbal', 'Núñez Lagos', 'cristobal.nunez@alumnos.cl', '2012-01-30', '+56971110015', 'Recabarren 1190', 1, '2026-12-04 11:36:01.556499', '2026-12-04 11:36:01.556499', 12),
(39, '18.567.444-4', 'Maite', 'Bustos Palma', 'maite.bustos@alumnos.cl', '2013-08-15', '+56971110014', 'Inés de Suárez 610', 1, '2026-12-04 11:36:01.554499', '2026-12-04 11:36:01.554499', 11),
(38, '18.456.333-3', 'Maximiliano', 'Torres Vega', 'maximiliano.torres@alumnos.cl', '2013-03-27', '+56971110013', 'Lautaro 155', 1, '2026-12-04 11:36:01.552507', '2026-12-04 11:36:01.552507', 11),
(37, '18.876.222-2', 'Florencia', 'Pinto Herrera', 'florencia.pinto@alumnos.cl', '2014-12-19', '+56971110012', 'Carrera 980', 1, '2026-12-04 11:36:01.548502', '2026-12-04 11:36:01.548502', 10),
(36, '18.987.111-1', 'Agustín', 'Figueroa Mora', 'agustin.figueroa@alumnos.cl', '2014-06-02', '+56971110011', 'Balmaceda 320', 1, '2026-12-04 11:36:01.546497', '2026-12-04 11:36:01.546497', 10),
(35, '19.345.901-K', 'Martina', 'Salazar Cortés', 'martina.salazar@alumnos.cl', '2015-10-13', '+56971110010', 'Trizano 740', 1, '2026-12-04 11:36:01.544495', '2026-12-04 11:36:01.544495', 9),
(34, '19.234.890-9', 'Vicente', 'Gutiérrez Peña', 'vicente.gutierrez@alumnos.cl', '2015-04-21', '+56971110009', 'Prieto Norte 512', 1, '2026-12-04 11:36:01.542499', '2026-12-04 11:36:01.542499', 9),
(33, '19.765.432-8', 'Antonella', 'Díaz Valdés', 'antonella.diaz@alumnos.cl', '2016-07-08', '+56971110008', 'Las Lilas 104', 1, '2026-12-04 11:36:01.540498', '2026-12-04 11:36:01.540498', 8),
(32, '19.876.123-7', 'Joaquín', 'Ríos Ortiz', 'joaquin.rios@alumnos.cl', '2016-01-16', '+56971110007', 'Holandesa 670', 1, '2026-12-04 11:36:01.538498', '2026-12-04 11:36:01.538498', 8),
(31, '20.234.567-6', 'Isidora', 'Paredes Jara', 'isidora.paredes@alumnos.cl', '2017-11-29', '+56971110006', 'Vicente Pérez 230', 1, '2026-12-04 11:36:01.537494', '2026-12-04 11:36:01.537494', 7),
(30, '20.123.456-5', 'Benjamín', 'Castro Molina', 'benjamin.castro@alumnos.cl', '2017-05-11', '+56971110005', 'San Martín 410', 1, '2026-12-04 11:36:01.535496', '2026-12-04 11:36:01.535496', 7),
(29, '20.876.543-4', 'Emilia', 'Vidal Bravo', 'emilia.vidal@alumnos.cl', '2018-09-04', '+56971110004', 'Av. Andes 890', 1, '2026-12-04 11:36:01.533498', '2026-12-04 11:36:01.533498', 6),
(28, '20.987.654-3', 'Lucas', 'Mendoza Sáez', 'lucas.mendoza@alumnos.cl', '2018-02-18', '+56971110003', 'Pje. Arrayán 55', 0, '2026-12-04 11:36:01.531496', '2026-12-04 12:41:03.531143', 6),
(27, '21.456.789-2', 'Sofía', 'Navarro Cid', 'sofia.navarro@alumnos.cl', '2019-06-25', '+56971110002', 'El Roble 340', 1, '2026-12-04 11:36:01.530498', '2026-12-04 11:36:01.530498', 5),
(26, '21.345.678-1', 'Mateo', 'Alarcón Soto', 'mateo.alarcon@alumnos.cl', '2019-03-12', '+56971110001', 'Los Castaños 120', 0, '2026-12-04 11:36:01.528495', '2026-12-04 12:41:07.406711', 5),
(43, '19.666.888-8', 'Catalina', 'Maldonado Cruz', 'catalina.maldonado@alumnos.cl', '2016-02-14', '+56971110018', 'Yungay 274', 1, '2026-12-04 11:36:01.561495', '2026-12-04 12:41:00.069632', 8),
(44, '18.777.999-9', 'Ignacio', 'Carrasco León', 'ignacio.carrasco@alumnos.cl', '2014-11-06', '+56971110019', 'Miraflores 530', 1, '2026-12-04 11:36:01.564495', '2026-12-04 11:36:01.564495', 10),
(45, '17.654.321-0', 'Renata', 'Orellana Soto', 'renata.orellana@alumnos.cl', '2012-07-23', '+56971110020', 'Chiloé 912', 1, '2026-12-04 11:36:01.567497', '2026-12-04 11:36:01.567497', 12);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `gestion_escolar_curso`
--

DROP TABLE IF EXISTS `gestion_escolar_curso`;
CREATE TABLE IF NOT EXISTS `gestion_escolar_curso` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` longtext COLLATE utf8mb4_unicode_ci,
  `activo` tinyint(1) NOT NULL,
  `fecha_creacion` datetime(6) DEFAULT NULL,
  `ultima_actualizacion` datetime(6) DEFAULT NULL,
  `profesor_jefe_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `gestion_escolar_curso_profesor_jefe_id_36e310e8` (`profesor_jefe_id`)
) ENGINE=MyISAM AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `gestion_escolar_curso`
--

INSERT INTO `gestion_escolar_curso` (`id`, `nombre`, `descripcion`, `activo`, `fecha_creacion`, `ultima_actualizacion`, `profesor_jefe_id`) VALUES
(5, '1° Básico', 'Primer año básico', 1, '2026-12-04 06:01:23.694675', '2026-12-04 11:36:01.489499', 12),
(6, '2° Básico', 'Segundo año básico', 0, '2026-12-04 06:20:57.748877', '2026-12-04 11:36:01.492498', 1),
(7, '3° Básico', 'Tercer año básico', 1, '2026-12-04 06:21:02.724239', '2026-12-04 11:36:01.494495', 14),
(8, '4° Básico', 'Cuarto año básico', 1, '2026-12-04 06:21:06.360524', '2026-12-04 11:36:01.496500', 15),
(9, '5° Básico', 'Quinto año básico', 1, '2026-12-04 06:21:17.206643', '2026-12-04 11:36:01.497496', 16),
(10, '6° Básico', 'Sexto año básico', 1, '2026-12-04 06:21:21.106759', '2026-12-04 11:36:01.502515', 1),
(11, '7° Básico', 'Séptimo año básico', 1, '2026-12-04 06:21:25.009125', '2026-12-04 11:36:01.506507', 18),
(12, '8° Básico', 'Octavo año básico', 1, '2026-12-04 06:21:27.872615', '2026-12-04 11:36:01.510505', 19);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `gestion_escolar_profesor`
--

DROP TABLE IF EXISTS `gestion_escolar_profesor`;
CREATE TABLE IF NOT EXISTS `gestion_escolar_profesor` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `rut` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `apellido` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `telefono` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `direccion` longtext COLLATE utf8mb4_unicode_ci,
  `asignatura` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `activo` tinyint(1) NOT NULL,
  `fecha_registro` datetime(6) DEFAULT NULL,
  `ultima_actualizacion` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `gestion_escolar_profesor`
--

INSERT INTO `gestion_escolar_profesor` (`id`, `rut`, `nombre`, `apellido`, `email`, `fecha_nacimiento`, `telefono`, `direccion`, `asignatura`, `activo`, `fecha_registro`, `ultima_actualizacion`) VALUES
(1, '98.765.432-1', 'María', 'Tapia', 'maria.gonzalez@example.com', '1997-06-05', '+56955554444', 'si', 'Ciencias', 1, '2026-12-04 10:32:02.476515', '2026-12-04 10:32:02.476515'),
(20, '16.789.321-5', 'Daniela', 'Espinoza Reyes', 'daniela.espinoza@escuela.cl', '1990-08-09', '+56981234509', 'Portales 1045, Temuco', 'Ciencias', 0, '2026-12-04 11:36:01.484496', '2026-12-04 11:36:01.484496'),
(19, '15.234.987-2', 'Sebastián', 'Vargas Silva', 'sebastian.vargas@escuela.cl', '1988-01-14', '+56981234508', 'Bulnes 790, Temuco', 'Historia', 1, '2026-12-04 11:36:01.481505', '2026-12-04 11:36:01.481505'),
(18, '17.120.456-8', 'Javiera', 'Morales Núñez', 'javiera.morales@escuela.cl', '1993-05-28', '+56981234507', 'Montt 512, Temuco', 'Lenguaje', 1, '2026-12-04 11:36:01.478500', '2026-12-04 11:36:01.478500'),
(17, '14.998.123-6', 'Mauricio', 'Araya Pino', 'mauricio.araya@escuela.cl', '1985-12-03', '+56981234506', 'Claro Solar 340, Temuco', 'Matematicas', 1, '2026-12-04 11:36:01.472501', '2026-12-04 11:36:01.472501'),
(16, '16.412.890-3', 'Francisca', 'Herrera Lagos', 'francisca.herrera@escuela.cl', '1991-07-19', '+56981234505', 'Las Heras 930, Temuco', 'Ingles', 1, '2026-12-04 11:36:01.469497', '2026-12-04 11:36:01.469497'),
(15, '12.945.678-K', 'Rodrigo', 'Contreras León', 'rodrigo.contreras@escuela.cl', '1980-11-05', '+56981234504', 'Caupolicán 650, Temuco', 'Ciencias', 1, '2026-12-04 11:36:01.466501', '2026-12-04 11:36:01.466501'),
(14, '15.609.342-1', 'Valentina', 'Sepúlveda Díaz', 'valentina.sepulveda@escuela.cl', '1989-02-10', '+56981234503', 'O\'Higgins 1120, Temuco', 'Historia', 1, '2026-12-04 11:36:01.461500', '2026-12-04 11:36:01.461500'),
(13, '13.874.210-7', 'Andrés', 'Muñoz Vera', 'andres.munoz@escuela.cl', '1983-09-22', '+56981234502', 'Calle Prat 815, Temuco', 'Matematicas', 1, '2026-12-04 11:36:01.457501', '2026-12-04 11:36:01.457501'),
(12, '14.231.589-4', 'Camila', 'Rojas Soto', 'camila.rojas@escuela.cl', '1986-04-15', '+56981234501', 'Av. Alemania 420, Temuco', 'Lenguaje', 1, '2026-12-04 11:36:01.452503', '2026-12-04 11:36:01.452503'),
(21, '18.045.612-9', 'Tomás', 'Fuentes Guzmán', 'tomas.fuentes@escuela.cl', '1994-10-30', '+56981234510', 'Rodríguez 285, Temuco', 'Ingles', 0, '2026-12-04 11:36:01.487495', '2026-12-04 11:36:01.487495');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
