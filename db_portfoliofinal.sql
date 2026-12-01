-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 01, 2026 at 02:42 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_portfoliofinal`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `auth_permission`
--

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
(25, 'Can add contact message', 8, 'add_contactmessage'),
(26, 'Can change contact message', 8, 'change_contactmessage'),
(27, 'Can delete contact message', 8, 'delete_contactmessage'),
(28, 'Can view contact message', 8, 'view_contactmessage'),
(29, 'Can add education', 9, 'add_education'),
(30, 'Can change education', 9, 'change_education'),
(31, 'Can delete education', 9, 'delete_education'),
(32, 'Can view education', 9, 'view_education'),
(33, 'Can add experience', 10, 'add_experience'),
(34, 'Can change experience', 10, 'change_experience'),
(35, 'Can delete experience', 10, 'delete_experience'),
(36, 'Can view experience', 10, 'view_experience'),
(37, 'Can add profile', 13, 'add_profile'),
(38, 'Can change profile', 13, 'change_profile'),
(39, 'Can delete profile', 13, 'delete_profile'),
(40, 'Can view profile', 13, 'view_profile'),
(41, 'Can add project', 14, 'add_project'),
(42, 'Can change project', 14, 'change_project'),
(43, 'Can delete project', 14, 'delete_project'),
(44, 'Can view project', 14, 'view_project'),
(45, 'Can add skill', 15, 'add_skill'),
(46, 'Can change skill', 15, 'change_skill'),
(47, 'Can delete skill', 15, 'delete_skill'),
(48, 'Can view skill', 15, 'view_skill'),
(49, 'Can add About Me', 7, 'add_aboutme'),
(50, 'Can change About Me', 7, 'change_aboutme'),
(51, 'Can delete About Me', 7, 'delete_aboutme'),
(52, 'Can view About Me', 7, 'view_aboutme'),
(53, 'Can add Home', 11, 'add_home'),
(54, 'Can change Home', 11, 'change_home'),
(55, 'Can delete Home', 11, 'delete_home'),
(56, 'Can view Home', 11, 'view_home'),
(57, 'Can add Navbar Title', 12, 'add_navbarbrand'),
(58, 'Can change Navbar Title', 12, 'change_navbarbrand'),
(59, 'Can delete Navbar Title', 12, 'delete_navbarbrand'),
(60, 'Can view Navbar Title', 12, 'view_navbarbrand');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$1500000$pbfOOSSJ13klg0ij2T7zTS$EtKvwSydE6yzCi9VcN8uqz2LQqc7IMhMrYSt+neI7TQ=', '2026-11-30 04:54:19.383175', 1, 'admin', '', '', '', 1, 1, '2026-11-29 12:40:13.450465');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `core_contactmessage`
--

CREATE TABLE `core_contactmessage` (
  `id` bigint(20) NOT NULL,
  `naran_visitante` varchar(150) NOT NULL,
  `email_visitante` varchar(254) NOT NULL,
  `assuntu` varchar(200) NOT NULL,
  `mensajen` longtext NOT NULL,
  `data_haruka` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `core_contactmessage`
--

INSERT INTO `core_contactmessage` (`id`, `naran_visitante`, `email_visitante`, `assuntu`, `mensajen`, `data_haruka`) VALUES
(1, 'Domenica Triqusta Maia', 'domenicamaia@gmail.com', 'Avaliasaun Website Portfóliu Pessoál', 'Ola Juvelino, parabéns ba website portfóliu ne\'ebé furak no dinámiku. Sistema ho Python, Django no MySQL funsiona ho di\'ak tebes!', '2026-11-29 14:20:27.349692'),
(2, 'Felicidade ', 'felicidade@gmail.com', 'Avaliasaun Website Portfóliu Pessoál', 'website a\'at los', '2026-11-29 14:22:47.581090');

-- --------------------------------------------------------

--
-- Table structure for table `core_education`
--

CREATE TABLE `core_education` (
  `id` bigint(20) NOT NULL,
  `naran_instituisaun` varchar(200) NOT NULL,
  `nivel_edukasaun` varchar(100) NOT NULL,
  `tinan_hahu` int(11) NOT NULL,
  `tinan_remata` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `core_education`
--

INSERT INTO `core_education` (`id`, `naran_instituisaun`, `nivel_edukasaun`, `tinan_hahu`, `tinan_remata`) VALUES
(1, 'Universidade Nacional Timor Lorosa\'e (UNTL), Faculdade De Engenaria Ciencia E Tecnologia (FECT), Departamentu De Engenaria Informatica (DEI), HERA, DILI, TIMOR-LESTE', 'Ensino Superior Engenaria Informatica', 2025, '2030-2031'),
(2, 'Escola Secundaria Tecnica Vocassional Catolica Mater - Missericordiae (ESTVC-MM) ERMERA, GLENO, LAUALA', 'Ensinu Sekundáriu Tecnica Vocasional', 2022, '2024');

-- --------------------------------------------------------

--
-- Table structure for table `core_experience`
--

CREATE TABLE `core_experience` (
  `id` bigint(20) NOT NULL,
  `naran_empresa` varchar(200) NOT NULL,
  `kargu_servisu` varchar(150) NOT NULL,
  `data_hahu` date NOT NULL,
  `data_remata` date DEFAULT NULL,
  `deskrisaun` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `core_experience`
--

INSERT INTO `core_experience` (`id`, `naran_empresa`, `kargu_servisu`, `data_hahu`, `data_remata`, `deskrisaun`) VALUES
(1, 'Fundasaun Hadomi Timor (FHT), Farol, Timor-Leste', 'Estajiáriu Chefe, Kontrola Servisu Durante Estaziu', '2024-01-15', '2024-04-15', 'Kontrola Aula ba Estudante FHT, halo lista prezensa aula ba kursu sira hanesan Korea,Ingles nomos halo manutensaun ba komputador sira no seluk seluk tan.');

-- --------------------------------------------------------

--
-- Table structure for table `core_navbarbrand`
--

CREATE TABLE `core_navbarbrand` (
  `id` bigint(20) NOT NULL,
  `titulu_navbar` varchar(120) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `core_navbarbrand`
--

INSERT INTO `core_navbarbrand` (`id`, `titulu_navbar`) VALUES
(1, 'Ola! Juvelino Portofolio26');

-- --------------------------------------------------------

--
-- Table structure for table `core_profile`
--

CREATE TABLE `core_profile` (
  `id` bigint(20) NOT NULL,
  `naran_kompletu` varchar(150) NOT NULL,
  `fotografia` varchar(100) NOT NULL,
  `titulu_profisaun` varchar(150) NOT NULL,
  `introdusaun_badak` longtext NOT NULL,
  `biografia` longtext NOT NULL,
  `data_moris` date DEFAULT NULL,
  `fatin_moris` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `telefone` varchar(30) NOT NULL,
  `foto_sampul` varchar(100) DEFAULT NULL,
  `foto_sampul_avatar` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `core_profile`
--

INSERT INTO `core_profile` (`id`, `naran_kompletu`, `fotografia`, `titulu_profisaun`, `introdusaun_badak`, `biografia`, `data_moris`, `fatin_moris`, `email`, `telefone`, `foto_sampul`, `foto_sampul_avatar`) VALUES
(1, 'Juvelino Jacinto Faria', 'profile/jf.jpeg', 'Full-Stack Web Developer & Estudante Informática', 'Bem-vindu mai ha\'u-nia portfóliu dijitál. Ha\'u dezenvolve aplikasaun web modernu, dinámiku no seguru ho Python, Django, MySQL, HTML5, CSS3, JavaScript no Bootstrap 5.', 'Ha\'u naran Juvelino Jacinto Faria, estudante Informática iha Timor-Leste. Ha\'u iha interese maka\'as iha dezenvolvimentu aplikasaun web Full-Stack uza Python, Django, no database MySQL, hodi kria sistema ne\'ebé modernu, seguru no fasil atu uza.', '2005-03-18', 'Riheu, Ermera, Timor-Leste', '25074juvelinojacintofaria@gmail.com', '+67075941287', 'sampul/WhatsApp_Image_2026-11-28_at_04_cnNJJjB.14.36.jpeg', 'sampul_avatar/DEI_YyVFhIV.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `core_project`
--

CREATE TABLE `core_project` (
  `id` bigint(20) NOT NULL,
  `naran_projetu` varchar(200) NOT NULL,
  `deskrisaun` longtext NOT NULL,
  `fotografia` varchar(100) NOT NULL,
  `teknolojia` varchar(200) NOT NULL,
  `link_projetu` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `core_project`
--

INSERT INTO `core_project` (`id`, `naran_projetu`, `deskrisaun`, `fotografia`, `teknolojia`, `link_projetu`) VALUES
(3, 'Sistema Informação Académica - FECT UNTL', 'Dezenhu no dezenvolvimentu interface web ba Sistema Informação Académica Faculdade de Engenharia, Ciência e Tecnologia (FECT - UNTL), inklui menu navegasaun departamentu no tabela dadus estatístiku estudante ativu kada tinan.', 'projects/UNTL_Student_Statistics_Dashboard_8N5EIuh.png', 'HTML5, CSS3, Bootstrap, JavaScript, GitHub Pages', 'https://juvelino-83.github.io/jldf/'),
(5, 'Kria Pájina Koneksaun HTML no CSS', 'Dezenvolvimentu pájina web edukativu hodi aprezenta konseitu báziku kona-ba koneksaun HTML (HyperText Markup Language) no CSS (Cascading Style Sheets), kompletu ho menu navegasaun (Home, About, Gallery, Blog, Contact) no kartaun leitura.', 'projects/HTML__CSS_Learning_Website_Mockup_AtCkVhR.png', 'HTML5, CSS3, GitHub Pages', 'https://juvelino-83.github.io/faria/'),
(6, 'Website Portfóliu Dijitál & Blog (Blogger)', 'Dezenvolve no personaliza website portfóliu pessoál iha plataforma Blogger (juvelino02.blogspot.com). Interface modernu no responsivu ho menu navegasaun kompletu (Home, Perfil, Abilidade, Projetu, Kontaktu), perfil sirkulár, no opsaun muda tema Dark/Light mode.', 'projects/Neon_Blue_Portfolio_Hero_Section_ATdrRe1.png', 'HTML5, CSS3, JavaScript, Blogger XML, UI/UX', 'https://juvelinofaria.blogspot.com/'),
(8, 'Website Portfóliu Pessoál (Trabalho Final)', 'Aplikasaun web portfóliu pessoál dinámiku ho Python, Django, MySQL, HTML5, CSS3, JavaScript no Bootstrap 5, inklui painel administrasaun ba jestaun konteúdu.', 'projects/Juvelinos_Maroon_and_Gold_Portfolio_fgXvwOn.png', 'Python, Django, MySQL, HTML5, CSS3, JavaScript, Bootstrap 5', 'http://127.0.0.1:8000');

-- --------------------------------------------------------

--
-- Table structure for table `core_skill`
--

CREATE TABLE `core_skill` (
  `id` bigint(20) NOT NULL,
  `naran_skill` varchar(100) NOT NULL,
  `nivel_persentajen` int(11) NOT NULL,
  `fotografia` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `core_skill`
--

INSERT INTO `core_skill` (`id`, `naran_skill`, `nivel_persentajen`, `fotografia`) VALUES
(1, 'Python', 40, 'skills/WhatsApp_Image_2026-11-28_at_04_ulFVDmt.14.11_1.jpeg'),
(2, 'PHP', 50, 'skills/WhatsApp_Image_2026-11-28_at_04.14.12_1.jpeg'),
(3, 'HTML', 50, 'skills/WhatsApp_Image_2026-11-28_at_04_8CZlIZF.14.12.jpeg'),
(4, 'Django', 50, 'skills/WhatsApp_Image_2026-11-28_at_04_tUpgb6i.14.35.jpeg'),
(5, 'CSS', 50, 'skills/WhatsApp_Image_2026-11-28_at_04_z7xqa3c.14.13_1.jpeg'),
(6, 'MYSQL', 50, 'skills/WhatsApp_Image_2026-11-28_at_04_ZhyBAeV.14.13.jpeg'),
(7, 'JavaScript', 20, 'skills/WhatsApp_Image_2026-11-28_at_04_wKzowXL.14.37.jpeg');

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_admin_log`
--

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(3, '2026-11-29 13:10:32.601923', '1', 'Juvelino Jacinto Faria', 2, '[{\"changed\": {\"fields\": [\"Introdusaun badak\"]}}]', 13, 1),
(4, '2026-11-29 13:14:14.640149', '1', 'Juvelino Jacinto Faria', 2, '[{\"changed\": {\"fields\": [\"Introdusaun badak\"]}}]', 13, 1),
(5, '2026-11-29 13:19:25.604538', '1', 'Ensino Superior Engenaria Informatica - Universidade Nacional Timor Lorosa\'e (UNTL), Faculdade De Engenaria Ciencia E Tecnologia (FECT), Departamentu De Engenaria Informatica (DEI), HERA, DILI, TIMOR-', 2, '[{\"changed\": {\"fields\": [\"Naran instituisaun\", \"Nivel edukasaun\", \"Tinan hahu\", \"Tinan remata\"]}}]', 9, 1),
(6, '2026-11-29 13:20:05.529409', '1', 'Ensino Superior Engenaria Informatica - Universidade Nacional Timor Lorosa\'e (UNTL), Faculdade De Engenaria Ciencia E Tecnologia (FECT), Departamentu De Engenaria Informatica (DEI), HERA, DILI, TIMOR-', 2, '[]', 9, 1),
(7, '2026-11-29 13:20:51.496212', '2', 'Ensinu Sekundáriu Tecnica Vocasional (Siénsia no Teknolojia) - Escola Secundaria Tecnica Vocassional Catolica Mater - Missericordiae (ESTVC-MM) ERMERA, GLENO, LAUALA', 1, '[{\"added\": {}}]', 9, 1),
(8, '2026-11-29 13:22:10.447904', '1', 'Ensinu Sekundáriu Tecnica (Siénsia no Teknolojia) - Escola Secundaria Tecnica Vocassional Catolica Mater - Missericordiae (ESTVC-MM) ERMERA, GLENO, LAUALA', 2, '[{\"changed\": {\"fields\": [\"Naran instituisaun\", \"Nivel edukasaun\", \"Tinan hahu\", \"Tinan remata\"]}}]', 9, 1),
(9, '2026-11-29 13:23:07.219324', '1', 'Ensino Superior Engenaria Informatica - Universidade Nacional Timor Lorosa\'e (UNTL), Faculdade De Engenaria Ciencia E Tecnologia (FECT), Departamentu De Engenaria Informatica (DEI), HERA, DILI, TIMOR-', 2, '[{\"changed\": {\"fields\": [\"Naran instituisaun\", \"Nivel edukasaun\", \"Tinan hahu\", \"Tinan remata\"]}}]', 9, 1),
(10, '2026-11-29 13:24:05.541826', '2', 'Ensinu Sekundáriu Tecnica Vocasional - Escola Secundaria Tecnica Vocassional Catolica Mater - Missericordiae (ESTVC-MM) ERMERA, GLENO, LAUALA', 2, '[{\"changed\": {\"fields\": [\"Nivel edukasaun\"]}}]', 9, 1),
(11, '2026-11-29 13:25:27.946476', '1', 'Python & Django Full-Stack', 2, '[{\"changed\": {\"fields\": [\"Fotografia\", \"Nivel persentajen\"]}}]', 15, 1),
(12, '2026-11-29 13:26:02.733300', '2', 'PHP', 1, '[{\"added\": {}}]', 15, 1),
(13, '2026-11-29 13:28:40.284804', '3', 'HTML', 1, '[{\"added\": {}}]', 15, 1),
(14, '2026-11-29 13:29:31.474667', '4', 'Django', 1, '[{\"added\": {}}]', 15, 1),
(15, '2026-11-29 13:30:01.888659', '5', 'CSS', 1, '[{\"added\": {}}]', 15, 1),
(16, '2026-11-29 13:30:34.479328', '6', 'MYSQL', 1, '[{\"added\": {}}]', 15, 1),
(17, '2026-11-29 13:31:22.910997', '7', 'JavaScript', 1, '[{\"added\": {}}]', 15, 1),
(18, '2026-11-29 13:32:23.860485', '1', 'Juvelino Jacinto Faria', 2, '[{\"changed\": {\"fields\": [\"Foto sampul avatar\"]}}]', 13, 1),
(19, '2026-11-29 13:35:17.679656', '1', 'Website Portfóliu Pessoál (Trabalho Final)', 2, '[{\"changed\": {\"fields\": [\"Fotografia\"]}}]', 14, 1),
(20, '2026-11-29 13:41:40.720926', '1', 'Estajiáriu Chefe, Kontrola Servisu Durante Estaziu iha Fundasaun Hadomi Timor (FHT), Farol, Timor-Leste', 1, '[{\"added\": {}}]', 10, 1),
(21, '2026-11-29 14:10:32.787652', '2', 'Sistema Jestaun Dadus Akadémiku', 1, '[{\"added\": {}}]', 14, 1),
(22, '2026-11-29 14:12:43.838321', '2', 'Sistema Jestaun Dadus Akadémiku', 2, '[{\"changed\": {\"fields\": [\"Link projetu\"]}}]', 14, 1),
(23, '2026-11-29 14:21:32.773923', '1', 'Domenica Triqusta Maia - Avaliasaun Website Portfóliu Pessoál', 2, '[]', 8, 1),
(24, '2026-11-29 14:23:06.546356', '2', 'Felicidade  - Avaliasaun Website Portfóliu Pessoál', 2, '[]', 8, 1),
(25, '2026-11-29 14:35:53.202033', '3', 'Website Portfóliu Dijitál & Blog (Blogger)', 1, '[{\"added\": {}}]', 14, 1),
(26, '2026-11-29 14:37:01.162973', '3', 'Website Portfóliu Dijitál & Blog (Blogger)', 2, '[{\"changed\": {\"fields\": [\"Link projetu\"]}}]', 14, 1),
(27, '2026-11-29 14:47:09.511956', '2', 'Repozitóriu Kódigu & Projetu Web (GitHub)', 2, '[{\"changed\": {\"fields\": [\"Naran projetu\", \"Deskrisaun\", \"Fotografia\", \"Teknolojia\", \"Link projetu\"]}}]', 14, 1),
(28, '2026-11-29 14:57:20.705655', '2', 'Repozitóriu Kódigu & Projetu Web (GitHub)', 2, '[{\"changed\": {\"fields\": [\"Fotografia\"]}}]', 14, 1),
(29, '2026-11-29 15:10:57.213018', '1', 'Website Portfóliu Pessoál (Trabalho Final)', 2, '[{\"changed\": {\"fields\": [\"Fotografia\"]}}]', 14, 1),
(30, '2026-11-29 15:15:15.432881', '2', 'Repozitóriu Kódigu & Projetu Web (GitHub)', 2, '[{\"changed\": {\"fields\": [\"Fotografia\"]}}]', 14, 1),
(31, '2026-11-29 15:25:51.916461', '3', 'Website Portfóliu Dijitál & Blog (Blogger)', 2, '[{\"changed\": {\"fields\": [\"Fotografia\"]}}]', 14, 1),
(32, '2026-11-29 15:34:13.209733', '2', 'Repozitóriu Kódigu & Projetu Web (GitHub)', 3, '', 14, 1),
(33, '2026-11-29 15:36:57.630755', '4', 'Repozitóriu Kódigu & Projetu Web (GitHub)', 1, '[{\"added\": {}}]', 14, 1),
(34, '2026-11-29 15:39:48.098434', '1', 'Website Portfóliu Pessoál (Trabalho Final)', 3, '', 14, 1),
(35, '2026-11-29 15:41:03.997245', '5', 'Website Portfóliu Pessoál (Trabalho Final)', 1, '[{\"added\": {}}]', 14, 1),
(36, '2026-11-29 15:44:06.923746', '5', 'Website Portfóliu Pessoál (Trabalho Final)', 2, '[{\"changed\": {\"fields\": [\"Teknolojia\"]}}]', 14, 1),
(37, '2026-11-30 00:05:44.276469', '1', 'Python', 2, '[{\"changed\": {\"fields\": [\"Naran skill\"]}}]', 15, 1),
(38, '2026-11-30 04:03:34.141409', '1', 'Juvelino Jacinto Faria', 2, '[{\"changed\": {\"fields\": [\"Fotografia\"]}}]', 13, 1),
(39, '2026-11-30 04:04:06.386765', '1', 'Juvelino Jacinto Faria', 2, '[{\"changed\": {\"fields\": [\"Foto sampul avatar\"]}}]', 13, 1),
(40, '2026-11-30 04:06:02.904518', '4', 'Repozitóriu Kódigu & Projetu Web (GitHub)', 2, '[{\"changed\": {\"fields\": [\"Fotografia\"]}}]', 14, 1),
(41, '2026-11-30 04:08:14.450442', '2', 'PHP', 2, '[{\"changed\": {\"fields\": [\"Fotografia\"]}}]', 15, 1),
(42, '2026-11-30 04:08:37.083696', '1', 'Python', 2, '[{\"changed\": {\"fields\": [\"Fotografia\"]}}]', 15, 1),
(43, '2026-11-30 04:50:28.860768', '6', 'Sistema Informação Académica - FECT UNTL', 1, '[{\"added\": {}}]', 14, 1),
(44, '2026-11-30 04:51:51.971746', '4', 'Repozitóriu Kódigu & Projetu Web (GitHub)', 3, '', 14, 1),
(45, '2026-11-30 04:57:37.661161', '6', 'Website Portfóliu Pessoál (Trabalho Final)', 2, '[{\"changed\": {\"fields\": [\"Naran projetu\", \"Deskrisaun\", \"Fotografia\", \"Teknolojia\", \"Link projetu\"]}}]', 14, 1),
(46, '2026-11-30 05:00:17.200320', '5', 'Sistema Informação Académica - FECT UNTL', 2, '[{\"changed\": {\"fields\": [\"Naran projetu\", \"Deskrisaun\", \"Fotografia\", \"Teknolojia\", \"Link projetu\"]}}]', 14, 1),
(47, '2026-11-30 05:06:16.577133', '5', 'Website Portfóliu Dijitál & Blog (Blogger)', 2, '[{\"changed\": {\"fields\": [\"Naran projetu\", \"Deskrisaun\", \"Fotografia\", \"Teknolojia\", \"Link projetu\"]}}]', 14, 1),
(48, '2026-11-30 05:06:40.143776', '3', 'Sistema Informação Académica - FECT UNTL', 2, '[{\"changed\": {\"fields\": [\"Naran projetu\", \"Deskrisaun\", \"Fotografia\", \"Teknolojia\", \"Link projetu\"]}}]', 14, 1),
(49, '2026-11-30 05:21:18.291315', '7', 'Kria Pájina Koneksaun HTML no CSS', 1, '[{\"added\": {}}]', 14, 1),
(50, '2026-11-30 05:38:41.162931', '7', 'Kria Pájina Koneksaun HTML no CSS', 3, '', 14, 1),
(51, '2026-11-30 05:38:55.587399', '5', 'Kria Pájina Koneksaun HTML no CSS', 2, '[{\"changed\": {\"fields\": [\"Naran projetu\", \"Deskrisaun\", \"Teknolojia\", \"Link projetu\"]}}]', 14, 1),
(52, '2026-11-30 05:39:17.212323', '6', 'Website Portfóliu Dijitál & Blog (Blogger)', 2, '[{\"changed\": {\"fields\": [\"Naran projetu\", \"Deskrisaun\", \"Fotografia\", \"Teknolojia\", \"Link projetu\"]}}]', 14, 1),
(53, '2026-11-30 05:40:57.703576', '5', 'Kria Pájina Koneksaun HTML no CSS', 2, '[{\"changed\": {\"fields\": [\"Fotografia\"]}}]', 14, 1),
(54, '2026-11-30 05:45:55.172681', '8', 'Website Portfóliu Pessoál (Trabalho Final)', 1, '[{\"added\": {}}]', 14, 1);

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(2, 'auth', 'group'),
(3, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(7, 'core', 'aboutme'),
(8, 'core', 'contactmessage'),
(9, 'core', 'education'),
(10, 'core', 'experience'),
(11, 'core', 'home'),
(12, 'core', 'navbarbrand'),
(13, 'core', 'profile'),
(14, 'core', 'project'),
(15, 'core', 'skill'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2026-11-29 12:38:04.016224'),
(2, 'auth', '0001_initial', '2026-11-29 12:38:05.438065'),
(3, 'admin', '0001_initial', '2026-11-29 12:38:05.669741'),
(4, 'admin', '0002_logentry_remove_auto_add', '2026-11-29 12:38:05.681744'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-11-29 12:38:05.703358'),
(6, 'contenttypes', '0002_remove_content_type_name', '2026-11-29 12:38:05.973469'),
(7, 'auth', '0002_alter_permission_name_max_length', '2026-11-29 12:38:06.196092'),
(8, 'auth', '0003_alter_user_email_max_length', '2026-11-29 12:38:06.225548'),
(9, 'auth', '0004_alter_user_username_opts', '2026-11-29 12:38:06.237540'),
(10, 'auth', '0005_alter_user_last_login_null', '2026-11-29 12:38:06.324803'),
(11, 'auth', '0006_require_contenttypes_0002', '2026-11-29 12:38:06.329426'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2026-11-29 12:38:06.339659'),
(13, 'auth', '0008_alter_user_username_max_length', '2026-11-29 12:38:06.369223'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2026-11-29 12:38:06.400699'),
(15, 'auth', '0010_alter_group_name_max_length', '2026-11-29 12:38:06.461370'),
(16, 'auth', '0011_update_proxy_permissions', '2026-11-29 12:38:06.470040'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2026-11-29 12:38:06.512982'),
(18, 'core', '0001_initial', '2026-11-29 12:38:07.733497'),
(19, 'core', '0002_skill_fotografia_alter_contactmessage_id_and_more', '2026-11-29 12:38:08.041905'),
(20, 'core', '0003_profile_foto_sampul_profile_foto_sampul_avatar', '2026-11-29 12:38:08.060771'),
(21, 'core', '0004_aboutme_home', '2026-11-29 12:38:08.080292'),
(22, 'core', '0005_navbarbrand', '2026-11-29 12:38:08.107623'),
(23, 'core', '0006_alter_aboutme_options_alter_home_options_and_more', '2026-11-29 12:38:08.142658'),
(24, 'sessions', '0001_initial', '2026-11-29 12:38:08.204834');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('gz0xgzdyn2bh472626bf2cswuru4vuuk', '.eJxVjDkOwjAQAP-yNbLiI7Y3JT1vsNbH4gBypDipEH9HkVJAOzOaNwTatxr2XtYwZ5hAwuWXRUrP0g6RH9Tui0hL29Y5iiMRp-3ituTyup7t36BSrzCBjx6VNl6b0bJFa1QZkdzgiKLJOmHSEi2iS156xzygltmyYqfJSFbw-QK0FTbc:1xXtP9:GGj8EVEaxaAoYJWgS4b92660gF6vJ6MMKicLj44sbwM', '2026-12-14 04:54:19.388719'),
('sfdhcj2j1vcf084dxzr2plt60j16lbxi', '.eJxVjDkOwjAQAP-yNbLiI7Y3JT1vsNbH4gBypDipEH9HkVJAOzOaNwTatxr2XtYwZ5hAwuWXRUrP0g6RH9Tui0hL29Y5iiMRp-3ituTyup7t36BSrzCBjx6VNl6b0bJFa1QZkdzgiKLJOmHSEi2iS156xzygltmyYqfJSFbw-QK0FTbc:1xXsaA:DrvCwvfthP3eTD5Zyk-tpTxD3TWi_GjXZT17eTk5FLc', '2026-12-14 04:01:38.673358');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `core_contactmessage`
--
ALTER TABLE `core_contactmessage`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `core_education`
--
ALTER TABLE `core_education`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `core_experience`
--
ALTER TABLE `core_experience`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `core_navbarbrand`
--
ALTER TABLE `core_navbarbrand`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `core_profile`
--
ALTER TABLE `core_profile`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `core_project`
--
ALTER TABLE `core_project`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `core_skill`
--
ALTER TABLE `core_skill`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `core_contactmessage`
--
ALTER TABLE `core_contactmessage`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `core_education`
--
ALTER TABLE `core_education`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `core_experience`
--
ALTER TABLE `core_experience`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `core_navbarbrand`
--
ALTER TABLE `core_navbarbrand`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `core_profile`
--
ALTER TABLE `core_profile`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `core_project`
--
ALTER TABLE `core_project`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `core_skill`
--
ALTER TABLE `core_skill`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
