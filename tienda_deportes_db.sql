-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         13.1.2-MariaDB - MariaDB Server
-- SO del servidor:              Win64
-- HeidiSQL Versión:             12.21.0.7344
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Volcando estructura de base de datos para tienda_deportes_db
CREATE DATABASE IF NOT EXISTS `tienda_deportes_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci;
USE `tienda_deportes_db`;

-- Volcando estructura para tabla tienda_deportes_db.auth_group
CREATE TABLE IF NOT EXISTS `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla tienda_deportes_db.auth_group: ~0 rows (aproximadamente)

-- Volcando estructura para tabla tienda_deportes_db.auth_group_permissions
CREATE TABLE IF NOT EXISTS `auth_group_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla tienda_deportes_db.auth_group_permissions: ~0 rows (aproximadamente)

-- Volcando estructura para tabla tienda_deportes_db.auth_permission
CREATE TABLE IF NOT EXISTS `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla tienda_deportes_db.auth_permission: ~56 rows (aproximadamente)
INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
	(1, 'Can add log entry', 1, 'add_logentry'),
	(2, 'Can change log entry', 1, 'change_logentry'),
	(3, 'Can delete log entry', 1, 'delete_logentry'),
	(4, 'Can view log entry', 1, 'view_logentry'),
	(5, 'Can add permission', 3, 'add_permission'),
	(6, 'Can change permission', 3, 'change_permission'),
	(7, 'Can delete permission', 3, 'delete_permission'),
	(8, 'Can view permission', 3, 'view_permission'),
	(9, 'Can add group', 2, 'add_group'),
	(10, 'Can change group', 2, 'change_group'),
	(11, 'Can delete group', 2, 'delete_group'),
	(12, 'Can view group', 2, 'view_group'),
	(13, 'Can add user', 4, 'add_user'),
	(14, 'Can change user', 4, 'change_user'),
	(15, 'Can delete user', 4, 'delete_user'),
	(16, 'Can view user', 4, 'view_user'),
	(17, 'Can add content type', 5, 'add_contenttype'),
	(18, 'Can change content type', 5, 'change_contenttype'),
	(19, 'Can delete content type', 5, 'delete_contenttype'),
	(20, 'Can view content type', 5, 'view_contenttype'),
	(21, 'Can add session', 6, 'add_session'),
	(22, 'Can change session', 6, 'change_session'),
	(23, 'Can delete session', 6, 'delete_session'),
	(24, 'Can view session', 6, 'view_session'),
	(25, 'Can add empleado', 10, 'add_empleado'),
	(26, 'Can change empleado', 10, 'change_empleado'),
	(27, 'Can delete empleado', 10, 'delete_empleado'),
	(28, 'Can view empleado', 10, 'view_empleado'),
	(29, 'Can add campana_ marketing', 7, 'add_campana_marketing'),
	(30, 'Can change campana_ marketing', 7, 'change_campana_marketing'),
	(31, 'Can delete campana_ marketing', 7, 'delete_campana_marketing'),
	(32, 'Can view campana_ marketing', 7, 'view_campana_marketing'),
	(33, 'Can add pagos_msi', 11, 'add_pagos_msi'),
	(34, 'Can change pagos_msi', 11, 'change_pagos_msi'),
	(35, 'Can delete pagos_msi', 11, 'delete_pagos_msi'),
	(36, 'Can view pagos_msi', 11, 'view_pagos_msi'),
	(37, 'Can add ventas', 14, 'add_ventas'),
	(38, 'Can change ventas', 14, 'change_ventas'),
	(39, 'Can delete ventas', 14, 'delete_ventas'),
	(40, 'Can view ventas', 14, 'view_ventas'),
	(41, 'Can add devolucion_ garantia', 9, 'add_devolucion_garantia'),
	(42, 'Can change devolucion_ garantia', 9, 'change_devolucion_garantia'),
	(43, 'Can delete devolucion_ garantia', 9, 'delete_devolucion_garantia'),
	(44, 'Can view devolucion_ garantia', 9, 'view_devolucion_garantia'),
	(45, 'Can add reportes', 12, 'add_reportes'),
	(46, 'Can change reportes', 12, 'change_reportes'),
	(47, 'Can delete reportes', 12, 'delete_reportes'),
	(48, 'Can view reportes', 12, 'view_reportes'),
	(49, 'Can add stock', 13, 'add_stock'),
	(50, 'Can change stock', 13, 'change_stock'),
	(51, 'Can delete stock', 13, 'delete_stock'),
	(52, 'Can view stock', 13, 'view_stock'),
	(53, 'Can add cliente', 8, 'add_cliente'),
	(54, 'Can change cliente', 8, 'change_cliente'),
	(55, 'Can delete cliente', 8, 'delete_cliente'),
	(56, 'Can view cliente', 8, 'view_cliente');

-- Volcando estructura para tabla tienda_deportes_db.auth_user
CREATE TABLE IF NOT EXISTS `auth_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla tienda_deportes_db.auth_user: ~0 rows (aproximadamente)

-- Volcando estructura para tabla tienda_deportes_db.auth_user_groups
CREATE TABLE IF NOT EXISTS `auth_user_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla tienda_deportes_db.auth_user_groups: ~0 rows (aproximadamente)

-- Volcando estructura para tabla tienda_deportes_db.auth_user_user_permissions
CREATE TABLE IF NOT EXISTS `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla tienda_deportes_db.auth_user_user_permissions: ~0 rows (aproximadamente)

-- Volcando estructura para tabla tienda_deportes_db.campana_marketing
CREATE TABLE IF NOT EXISTS `campana_marketing` (
  `id_campana` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_campana` varchar(150) NOT NULL,
  `segmento_objetivo` varchar(150) NOT NULL,
  `codigo_cupon` varchar(50) NOT NULL,
  `porcentaje_descuento` decimal(5,2) NOT NULL,
  `puntos_requeridos` int(11) NOT NULL,
  `pixel_analitica` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_campana`),
  UNIQUE KEY `codigo_cupon` (`codigo_cupon`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla tienda_deportes_db.campana_marketing: ~2 rows (aproximadamente)
INSERT INTO `campana_marketing` (`id_campana`, `nombre_campana`, `segmento_objetivo`, `codigo_cupon`, `porcentaje_descuento`, `puntos_requeridos`, `pixel_analitica`) VALUES
	(1, 'Temporada Maratón 15%', 'Running y Gimnasio', 'DEPORTE15', 15.00, 100, 'PX-MARATON-2026'),
	(2, 'Torneo Apertura 20%', 'Fútbol', 'GOL20', 20.00, 200, 'PX-FUTBOL-2026');

-- Volcando estructura para tabla tienda_deportes_db.cliente
CREATE TABLE IF NOT EXISTS `cliente` (
  `id_cliente` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(150) NOT NULL,
  `correo` varchar(254) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `contrasena` varchar(255) NOT NULL,
  `puntos` int(11) NOT NULL,
  `tarjeta_vinculada` varchar(100) DEFAULT NULL,
  `intereses_deportivos` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id_cliente`),
  UNIQUE KEY `correo` (`correo`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla tienda_deportes_db.cliente: ~3 rows (aproximadamente)
INSERT INTO `cliente` (`id_cliente`, `nombre`, `correo`, `telefono`, `contrasena`, `puntos`, `tarjeta_vinculada`, `intereses_deportivos`) VALUES
	(1, 'Miguel Villegas', 'cliente@tienda.com', '5512345678', 'pbkdf2_sha256$1500000$epkYEfgjRaEmi38dDETTPS$Fnx9Qv2zcHIc5sK09Xd0IO0x2ZZ6Qu+4iKzyGPcYdmc=', 615, '**** **** **** 4821', 'Fútbol, Running, Gimnasio'),
	(2, 'Adrián Uribe', 'elvitor@gmail.com', '5500690069', 'pbkdf2_sha256$1500000$zu8S4cUE68BWPOMh7KXO4m$8uTM3drIiG7qad9EZBbp/GeQvK8k2Qq8e2X4cYVKvRQ=', 50, '40403030202005051', 'Gimnasio'),
	(3, 'Adrian uribel', 'egd4240@gmail.com', '5500690069', 'pbkdf2_sha256$1500000$5yiNUH2Q1opMb84FwgiUuo$UfHQRWMjWKgemmdWYE7yOadF4RenEc4szrpORdpm/yU=', 836, '4040303020205051', 'gimnacio');

-- Volcando estructura para tabla tienda_deportes_db.devolucion_garantia
CREATE TABLE IF NOT EXISTS `devolucion_garantia` (
  `id_solicitud` int(11) NOT NULL AUTO_INCREMENT,
  `tipo_tramite` varchar(50) NOT NULL,
  `motivo` longtext NOT NULL,
  `fecha_solicitud` datetime(6) NOT NULL,
  `estado` varchar(30) NOT NULL,
  `id_cliente` int(11) NOT NULL,
  `id_venta` int(11) NOT NULL,
  PRIMARY KEY (`id_solicitud`),
  KEY `devolucion_garantia_id_cliente_7892b346_fk_cliente_id_cliente` (`id_cliente`),
  KEY `devolucion_garantia_id_venta_a6f03aa4_fk_ventas_id_venta` (`id_venta`),
  CONSTRAINT `devolucion_garantia_id_cliente_7892b346_fk_cliente_id_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`),
  CONSTRAINT `devolucion_garantia_id_venta_a6f03aa4_fk_ventas_id_venta` FOREIGN KEY (`id_venta`) REFERENCES `ventas` (`id_venta`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla tienda_deportes_db.devolucion_garantia: ~1 rows (aproximadamente)
INSERT INTO `devolucion_garantia` (`id_solicitud`, `tipo_tramite`, `motivo`, `fecha_solicitud`, `estado`, `id_cliente`, `id_venta`) VALUES
	(1, 'Cambio físico', 'Solicito cambio de talla de 27.5 a 28.0 cm.', '2026-12-08 21:50:02.501583', 'Aprobada', 1, 1);

-- Volcando estructura para tabla tienda_deportes_db.django_admin_log
CREATE TABLE IF NOT EXISTS `django_admin_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) unsigned NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla tienda_deportes_db.django_admin_log: ~0 rows (aproximadamente)

-- Volcando estructura para tabla tienda_deportes_db.django_content_type
CREATE TABLE IF NOT EXISTS `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla tienda_deportes_db.django_content_type: ~14 rows (aproximadamente)
INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
	(1, 'admin', 'logentry'),
	(2, 'auth', 'group'),
	(3, 'auth', 'permission'),
	(4, 'auth', 'user'),
	(5, 'contenttypes', 'contenttype'),
	(6, 'sessions', 'session'),
	(7, 'tienda', 'campana_marketing'),
	(8, 'tienda', 'cliente'),
	(9, 'tienda', 'devolucion_garantia'),
	(10, 'tienda', 'empleado'),
	(11, 'tienda', 'pagos_msi'),
	(12, 'tienda', 'reportes'),
	(13, 'tienda', 'stock'),
	(14, 'tienda', 'ventas');

-- Volcando estructura para tabla tienda_deportes_db.django_migrations
CREATE TABLE IF NOT EXISTS `django_migrations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla tienda_deportes_db.django_migrations: ~19 rows (aproximadamente)
INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
	(1, 'contenttypes', '0001_initial', '2026-12-03 23:23:03.628368'),
	(2, 'auth', '0001_initial', '2026-12-03 23:23:04.727251'),
	(3, 'admin', '0001_initial', '2026-12-03 23:23:04.995740'),
	(4, 'admin', '0002_logentry_remove_auto_add', '2026-12-03 23:23:05.035368'),
	(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-12-03 23:23:05.114318'),
	(6, 'contenttypes', '0002_remove_content_type_name', '2026-12-03 23:23:05.349115'),
	(7, 'auth', '0002_alter_permission_name_max_length', '2026-12-03 23:23:05.450664'),
	(8, 'auth', '0003_alter_user_email_max_length', '2026-12-03 23:23:05.568728'),
	(9, 'auth', '0004_alter_user_username_opts', '2026-12-03 23:23:05.599867'),
	(10, 'auth', '0005_alter_user_last_login_null', '2026-12-03 23:23:05.728790'),
	(11, 'auth', '0006_require_contenttypes_0002', '2026-12-03 23:23:05.731873'),
	(12, 'auth', '0007_alter_validators_add_error_messages', '2026-12-03 23:23:05.752035'),
	(13, 'auth', '0008_alter_user_username_max_length', '2026-12-03 23:23:05.855006'),
	(14, 'auth', '0009_alter_user_last_name_max_length', '2026-12-03 23:23:05.929215'),
	(15, 'auth', '0010_alter_group_name_max_length', '2026-12-03 23:23:05.995082'),
	(16, 'auth', '0011_update_proxy_permissions', '2026-12-03 23:23:06.044483'),
	(17, 'auth', '0012_alter_user_first_name_max_length', '2026-12-03 23:23:06.121716'),
	(18, 'sessions', '0001_initial', '2026-12-03 23:23:06.198904'),
	(19, 'tienda', '0001_initial', '2026-12-08 20:00:42.464113');

-- Volcando estructura para tabla tienda_deportes_db.django_session
CREATE TABLE IF NOT EXISTS `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla tienda_deportes_db.django_session: ~1 rows (aproximadamente)
INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
	('pc8kwkow40davsr7arqnvybd786khxl1', 'eyJ1c3VhcmlvX2lkIjozLCJ1c3VhcmlvX25vbWJyZSI6IkFkcmlhbiB1cmliZWwiLCJyb2wiOiJDbGllbnRlIn0:1xb72x:uNpg16-L919IBpnoeMPHd-mxkSbjfHwDjkIUSlyEkW0', '2026-12-23 02:04:43.936449');

-- Volcando estructura para tabla tienda_deportes_db.empleado
CREATE TABLE IF NOT EXISTS `empleado` (
  `id_empleado` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(150) NOT NULL,
  `correo_electronico` varchar(254) NOT NULL,
  `contrasena` varchar(255) NOT NULL,
  `cargo` varchar(50) NOT NULL,
  `horario_asignado` varchar(100) NOT NULL,
  `puntos_empleado` int(11) NOT NULL,
  `estado` varchar(30) NOT NULL,
  PRIMARY KEY (`id_empleado`),
  UNIQUE KEY `correo_electronico` (`correo_electronico`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla tienda_deportes_db.empleado: ~4 rows (aproximadamente)
INSERT INTO `empleado` (`id_empleado`, `nombre`, `correo_electronico`, `contrasena`, `cargo`, `horario_asignado`, `puntos_empleado`, `estado`) VALUES
	(1, 'Carlos Mendoza', 'admin@tienda.com', 'pbkdf2_sha256$1500000$epkYEfgjRaEmi38dDETTPS$Fnx9Qv2zcHIc5sK09Xd0IO0x2ZZ6Qu+4iKzyGPcYdmc=', 'Administrador', 'Completo (09:00 - 18:00)', 500, 'Activo'),
	(2, 'Laura Ramírez', 'gerente@tienda.com', 'pbkdf2_sha256$1500000$epkYEfgjRaEmi38dDETTPS$Fnx9Qv2zcHIc5sK09Xd0IO0x2ZZ6Qu+4iKzyGPcYdmc=', 'Gerente', 'Completo (10:00 - 19:00)', 350, 'Activo'),
	(3, 'Diego Torres', 'vendedor@tienda.com', 'pbkdf2_sha256$1500000$epkYEfgjRaEmi38dDETTPS$Fnx9Qv2zcHIc5sK09Xd0IO0x2ZZ6Qu+4iKzyGPcYdmc=', 'Vendedor', 'Matutino (09:00 - 17:00)', 235, 'Activo'),
	(4, 'Sofía Herrera', 'almacen@tienda.com', 'pbkdf2_sha256$1500000$epkYEfgjRaEmi38dDETTPS$Fnx9Qv2zcHIc5sK09Xd0IO0x2ZZ6Qu+4iKzyGPcYdmc=', 'Almacenista', 'Matutino (08:00 - 16:00)', 180, 'Activo');

-- Volcando estructura para tabla tienda_deportes_db.pagos_msi
CREATE TABLE IF NOT EXISTS `pagos_msi` (
  `id_plan` int(11) NOT NULL AUTO_INCREMENT,
  `monto_total` decimal(10,2) NOT NULL,
  `mensualidad` decimal(10,2) NOT NULL,
  `meses_totales` int(11) NOT NULL,
  `meses_restantes` int(11) NOT NULL,
  `fecha_limite` date NOT NULL,
  `estado` varchar(30) NOT NULL,
  `id_cliente` int(11) NOT NULL,
  `id_venta` int(11) NOT NULL,
  PRIMARY KEY (`id_plan`),
  KEY `pagos_msi_id_cliente_c210edbd_fk_cliente_id_cliente` (`id_cliente`),
  KEY `pagos_msi_id_venta_9bdde88d_fk_ventas_id_venta` (`id_venta`),
  CONSTRAINT `pagos_msi_id_cliente_c210edbd_fk_cliente_id_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`),
  CONSTRAINT `pagos_msi_id_venta_9bdde88d_fk_ventas_id_venta` FOREIGN KEY (`id_venta`) REFERENCES `ventas` (`id_venta`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla tienda_deportes_db.pagos_msi: ~2 rows (aproximadamente)
INSERT INTO `pagos_msi` (`id_plan`, `monto_total`, `mensualidad`, `meses_totales`, `meses_restantes`, `fecha_limite`, `estado`, `id_cliente`, `id_venta`) VALUES
	(1, 2124.15, 708.05, 3, 2, '2026-12-28', 'Al corriente', 1, 1),
	(2, 1062.50, 354.17, 3, 2, '2027-02-06', 'Al corriente', 1, 2),
	(3, 6372.45, 1062.08, 6, 6, '2027-01-07', 'Al corriente', 3, 5);

-- Volcando estructura para tabla tienda_deportes_db.reportes
CREATE TABLE IF NOT EXISTS `reportes` (
  `id_reporte` int(11) NOT NULL AUTO_INCREMENT,
  `area_afectada` varchar(100) NOT NULL,
  `tipo_reporte` varchar(80) NOT NULL,
  `descripcion` longtext NOT NULL,
  `calificacion` int(11) DEFAULT NULL,
  `fecha_reporte` datetime(6) NOT NULL,
  `estado` varchar(30) NOT NULL,
  `id_cliente` int(11) DEFAULT NULL,
  `id_empleado` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_reporte`),
  KEY `reportes_id_cliente_9d54d1b1_fk_cliente_id_cliente` (`id_cliente`),
  KEY `reportes_id_empleado_1e4c25a8_fk_empleado_id_empleado` (`id_empleado`),
  CONSTRAINT `reportes_id_cliente_9d54d1b1_fk_cliente_id_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`),
  CONSTRAINT `reportes_id_empleado_1e4c25a8_fk_empleado_id_empleado` FOREIGN KEY (`id_empleado`) REFERENCES `empleado` (`id_empleado`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla tienda_deportes_db.reportes: ~3 rows (aproximadamente)
INSERT INTO `reportes` (`id_reporte`, `area_afectada`, `tipo_reporte`, `descripcion`, `calificacion`, `fecha_reporte`, `estado`, `id_cliente`, `id_empleado`) VALUES
	(1, 'Inventario / Stock', 'Alerta de seguridad', 'Stock bajo en Guantes Portero Pro Grip (solo 3 unidades restantes).', NULL, '2026-12-08 21:50:02.506978', 'Abierto', NULL, 4),
	(2, 'Tienda en Línea', 'Encuesta de satisfacción', 'Excelente atención en caja y rapidez en la entrega.', 5, '2026-12-08 21:50:02.593652', 'Resuelto', 1, NULL),
	(3, 'Tienda en Línea', 'Encuesta de satisfacción', 'Ahora puedo ponerme mamey con estas mancuernas ultra cómodas.', 5, '2026-12-08 22:45:09.214699', 'Abierto', 1, NULL),
	(4, 'Tienda en Línea', 'Encuesta de satisfacción', 'buen servisio', 4, '2026-12-09 02:01:04.096794', 'Abierto', 3, NULL);

-- Volcando estructura para tabla tienda_deportes_db.stock
CREATE TABLE IF NOT EXISTS `stock` (
  `id_producto` int(11) NOT NULL AUTO_INCREMENT,
  `codigo_barras` varchar(50) NOT NULL,
  `nombre_producto` varchar(150) NOT NULL,
  `categoria_deportiva` varchar(100) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `estado` varchar(30) NOT NULL,
  `dias_garantia` int(11) NOT NULL,
  PRIMARY KEY (`id_producto`),
  UNIQUE KEY `codigo_barras` (`codigo_barras`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla tienda_deportes_db.stock: ~6 rows (aproximadamente)
INSERT INTO `stock` (`id_producto`, `codigo_barras`, `nombre_producto`, `categoria_deportiva`, `cantidad`, `precio`, `estado`, `dias_garantia`) VALUES
	(1, '7501001001', 'Tenis Running Pro X', 'Running', 21, 2499.00, 'Disponible', 90),
	(2, '7501001002', 'Balón Fútbol Oficial #5', 'Fútbol', 38, 799.00, 'Disponible', 30),
	(3, '7501001003', 'Mancuernas Hexagonales 10kg (Par)', 'Gimnasio', 14, 1250.00, 'Disponible', 180),
	(4, '7501001004', 'Playera Dry-Fit Entrenamiento', 'Ropa Deportiva', 50, 499.00, 'Disponible', 30),
	(5, '7501001005', 'Raqueta Tenis Carbono Lite', 'Tenis', 8, 3200.00, 'Disponible', 365),
	(6, '7501001006', 'Guantes Portero Pro Grip', 'Fútbol', 13, 950.00, 'Disponible', 60);

-- Volcando estructura para tabla tienda_deportes_db.ventas
CREATE TABLE IF NOT EXISTS `ventas` (
  `id_venta` int(11) NOT NULL AUTO_INCREMENT,
  `folio_ticket` varchar(50) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `tipo_pago` varchar(50) NOT NULL,
  `fecha_venta` datetime(6) NOT NULL,
  `facturacion_fiscal` tinyint(1) NOT NULL,
  `id_campana` int(11) DEFAULT NULL,
  `id_cliente` int(11) NOT NULL,
  `id_empleado` int(11) DEFAULT NULL,
  `id_producto` int(11) NOT NULL,
  PRIMARY KEY (`id_venta`),
  UNIQUE KEY `folio_ticket` (`folio_ticket`),
  KEY `ventas_id_campana_50f5a90a_fk_campana_marketing_id_campana` (`id_campana`),
  KEY `ventas_id_cliente_e685d518_fk_cliente_id_cliente` (`id_cliente`),
  KEY `ventas_id_empleado_100b8983_fk_empleado_id_empleado` (`id_empleado`),
  KEY `ventas_id_producto_54e1cc49_fk_stock_id_producto` (`id_producto`),
  CONSTRAINT `ventas_id_campana_50f5a90a_fk_campana_marketing_id_campana` FOREIGN KEY (`id_campana`) REFERENCES `campana_marketing` (`id_campana`),
  CONSTRAINT `ventas_id_cliente_e685d518_fk_cliente_id_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`),
  CONSTRAINT `ventas_id_empleado_100b8983_fk_empleado_id_empleado` FOREIGN KEY (`id_empleado`) REFERENCES `empleado` (`id_empleado`),
  CONSTRAINT `ventas_id_producto_54e1cc49_fk_stock_id_producto` FOREIGN KEY (`id_producto`) REFERENCES `stock` (`id_producto`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla tienda_deportes_db.ventas: ~4 rows (aproximadamente)
INSERT INTO `ventas` (`id_venta`, `folio_ticket`, `cantidad`, `total`, `tipo_pago`, `fecha_venta`, `facturacion_fiscal`, `id_campana`, `id_cliente`, `id_empleado`, `id_producto`) VALUES
	(1, 'TCK-2026-0001', 1, 2124.15, 'MSI', '2026-12-08 21:50:02.455212', 1, 1, 1, 3, 1),
	(2, 'TCK-1F4A8110', 1, 1062.50, 'MSI', '2026-12-08 22:42:53.043341', 1, 1, 1, NULL, 3),
	(3, 'TCK-11D019E6', 2, 1598.00, 'Efectivo', '2026-12-08 22:47:13.179264', 0, NULL, 1, 3, 2),
	(4, 'TCK-0DBBB8E9', 1, 2499.00, 'Tarjeta Contado', '2026-12-09 01:58:01.874466', 0, NULL, 3, NULL, 1),
	(5, 'TCK-8DFC133D', 3, 6372.45, 'MSI', '2026-12-09 02:00:34.363604', 0, 1, 3, NULL, 1);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
