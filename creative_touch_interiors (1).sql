-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 13, 2026 at 05:05 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `creative_touch_interiors`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_users`
--

CREATE TABLE `admin_users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `role` enum('admin','super_admin','receptionist') NOT NULL DEFAULT 'admin',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_users`
--

INSERT INTO `admin_users` (`id`, `username`, `password`, `name`, `email`, `profile_image`, `role`, `created_at`, `updated_at`) VALUES
(5, 'harsh', '$2y$10$qWrm84lsqwZ3a1ZUoWbseOEziRUInTql6purqQtzNBNBsQG6ijqu6', 'DON_65', 'harsh@gmail.com', 'uploads/profiles/admin_5_68c733c8f2a0f6c6961f033da2d33086.png', 'super_admin', '2026-08-14 03:48:40', '2026-10-10 11:51:14'),
(10, 'het rana', '$2y$10$NhPGmeA5BIYqvjWx5tRVY.tVqozj71Sk6MQ.sqbQlh1bQH92N1mWG', 'het rana', 'het@gmail.com', 'uploads/profiles/admin_10_3f66745762a986c88653150b6c879a86.png', 'admin', '2026-10-01 16:07:23', '2026-10-10 11:55:42'),
(24, 'priya_frontdesk', '$2y$10$pRrKBra0SKW2KZwfq6R29u8xfPheSRNiWyCczkesTK7u8ILeFt/Z2', 'Priya Sharma', 'reception@creativetouch.in', NULL, 'receptionist', '2026-10-09 03:24:17', '2026-10-09 03:24:17');

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `type` enum('promotion','announcement','update','notice','system') NOT NULL DEFAULT 'announcement',
  `cover_image` varchar(255) DEFAULT NULL,
  `priority` enum('normal','important','urgent') NOT NULL DEFAULT 'normal',
  `cta_text` varchar(100) DEFAULT NULL,
  `cta_url` varchar(255) DEFAULT NULL,
  `start_at` datetime DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL,
  `status` enum('draft','published','expired','archived') NOT NULL DEFAULT 'draft',
  `views_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `unique_views_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `announcements`
--

INSERT INTO `announcements` (`id`, `title`, `message`, `type`, `cover_image`, `priority`, `cta_text`, `cta_url`, `start_at`, `expires_at`, `status`, `views_count`, `unique_views_count`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, '🎉 10% OFF Selected Interior Services', 'Get 10% OFF on selected interior design services across bespoke residential and commercial fit-outs. Our team will tailor every space to perfection with curated finishes, sensory lighting, and turnkey precision.', 'promotion', NULL, 'urgent', 'Get a Quote', 'consultation.php', '2026-10-05 00:00:00', '2026-10-31 23:59:59', 'published', 1288, 937, NULL, 5, '2026-10-10 11:45:54', '2026-10-10 12:42:45', '2026-10-10 12:42:45'),
(2, '📢 New Service Available: Modular Kitchen Design', 'State-of-the-art modular kitchen design and installation is now officially available at Creative Touch Interiors. Experience ergonomic Italian hardware, waterproof marine ply joinery, and quartz island counters tailored for your lifestyle.', 'update', NULL, 'important', 'Explore Services', 'services.php', '2026-10-07 00:00:00', '2026-11-30 23:59:59', 'published', 852, 610, NULL, 5, '2026-10-10 11:45:54', '2026-10-10 12:42:39', '2026-10-10 12:42:39'),
(3, '✨ Festival Styling & Turnkey Booking Notice', 'Reserve your festive season design consultation early to guarantee pre-holiday handover slots. Complimentary 3D spatial render included with all full-home interior packages.', 'notice', NULL, 'normal', 'Book Consultation', 'consultation.php', '2026-10-09 00:00:00', '2026-11-15 18:00:00', 'published', 420, 315, NULL, 5, '2026-10-10 11:45:54', '2026-10-10 12:42:41', '2026-10-10 12:42:41'),
(19, '✨ Project Category Badge UI Updated', 'We’ve polished the Project Category Badges across Creative Touch Interiors with a cleaner, lighter glassmorphism design. The new blue-and-white badge style provides better readability, a more premium appearance, and a stronger visual match with our existing website design across desktop, tablet, and mobile', 'update', 'uploads/announcements/announcement_c11d38d7bc16835d40a29ff730cf95fe.png', 'normal', 'Get a Quote', 'consultation.php', '2026-10-11 14:41:00', NULL, 'published', 1, 1, 5, 5, '2026-10-10 12:43:54', '2026-10-11 09:10:37', '2026-10-11 09:10:37'),
(23, '✨ Project Category Badge UI Updated', 'We’ve polished the Project Category Badges across Creative Touch Interiors with a cleaner, lighter glassmorphism design. The new blue-and-white badge style provides better readability, a more premium appearance, and a stronger visual match with our existing website design across desktop, tablet, and mobile.', 'announcement', 'uploads/announcements/announcement_293e7013722871d99b9f5a53f9508632.png', 'normal', 'Get a Quote', 'consultation.php', '2026-10-11 14:40:00', NULL, 'published', 0, 0, 5, 5, '2026-10-11 09:11:08', '2026-10-11 09:11:14', NULL),
(24, '✨ Room Dimension Calculator Improved', 'We’ve upgraded the Room Dimension Calculator for a cleaner and smarter quotation experience. You can now calculate multiple rooms, view a live area summary, apply the calculated total directly to your carpet area, manually adjust the value when needed, and manage rooms more easily with improved validation and responsive design.', 'announcement', 'uploads/announcements/announcement_01883aec73cedbfeed5e2a5a6cedec9e.png', 'normal', 'Get a Quote', 'consultation.php', '2026-10-11 18:42:00', NULL, 'published', 0, 0, 5, 5, '2026-10-11 13:13:24', '2026-10-11 13:13:24', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `announcement_views`
--

CREATE TABLE `announcement_views` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `announcement_id` int(11) NOT NULL,
  `visitor_hash` char(64) NOT NULL,
  `viewed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `announcement_views`
--

INSERT INTO `announcement_views` (`id`, `announcement_id`, `visitor_hash`, `viewed_at`) VALUES
(4, 1, '40359b889c153a326f9d358edb29d268d6fccfae306276b1199cda1f680c36cc', '2026-10-10 12:06:51'),
(23, 19, '40359b889c153a326f9d358edb29d268d6fccfae306276b1199cda1f680c36cc', '2026-10-10 12:48:03');

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `category` varchar(100) NOT NULL DEFAULT 'Interior Architecture',
  `excerpt` text NOT NULL,
  `content` longtext NOT NULL,
  `featured_image` varchar(255) DEFAULT NULL,
  `author` varchar(100) NOT NULL DEFAULT 'Harsh Chotaliya',
  `reading_time` varchar(20) NOT NULL DEFAULT '5 min read',
  `featured` tinyint(1) NOT NULL DEFAULT 0,
  `status` enum('published','draft') NOT NULL DEFAULT 'published',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `blogs`
--

INSERT INTO `blogs` (`id`, `title`, `slug`, `category`, `excerpt`, `content`, `featured_image`, `author`, `reading_time`, `featured`, `status`, `created_at`, `updated_at`) VALUES
(1, 'The Art of Sensory Lighting in Modern Penthouse Architecture', 'sensory-lighting-modern-penthouse-architecture', 'Lighting Design', 'How circadian color temperatures, concealed LED coves, and architectural shadowplay transform large luxury living spaces from static rooms into living sanctuaries.', '<p>Lighting is not merely illumination; it is the fundamental medium through which architectural volumes reveal their character. In contemporary high-rise penthouses, expansive glazing presents unique daylight dynamics that demand a responsive, layered artificial lighting strategy.</p><h3>1. Circadian Equilibrium</h3><p>We approach lighting through the lens of circadian rhythm biology. By programming 2700K warm ambient tones during evening transitions and transitioning to crisp 4000K indirect coves during midday focus hours, the interior actively supports the human nervous system.</p><blockquote>&quot;Light creates atmosphere and the feel of a space, as well as being the expression of a structure itself.&quot;</blockquote><h3>2. Concealed Architectural Coves</h3><p>Direct glare is the antithesis of luxury. By embedding high-CRI fixtures within perimeter ceiling reveals and fluted wall panel bases, surfaces appear to float weightlessly while bouncing soft, glare-free light across textured limestone and Italian travertine.</p><h3>3. The Role of Shadow</h3><p>Equally critical is the intentional preservation of shadow. Deep charcoal finishes combined with narrow-beam 15° accent spots highlight curated sculptures and textured joinery, imparting cinematic depth to the entire spatial composition.</p>', 'uploads/projects/1786870500_project_05.jpg', 'Harsh Chotaliya', '5 min read', 1, 'published', '2026-08-16 10:00:00', '2026-10-01 15:28:01'),
(2, 'Biophilic Materiality: Sustainable Indian Teak & Stone Fusion', 'biophilic-materiality-teak-stone-fusion', 'Materials & Craft', 'Exploring the tactile harmony of reclaimed CP teakwood, honed Kota stone, and patinated architectural brass in bespoke residential estates.', '<p>Modern luxury is no longer defined by synthetic gloss, but by authenticity of materiality. In our Gujarat residential commissions, we consistently return to earth-born materials that acquire beauty and patina with time.</p><h3>The Warmth of Reclaimed Teak</h3><p>Central Province teakwood provides unmatched dimensional stability and rich, golden-brown grain patterns. When paired with matte natural oils rather than heavy polyurethanes, the wood breathes, releasing subtle organic fragrances while offering a velvety tactile touch.</p><h3>Grounding with Honed Stone</h3><p>Balancing the warmth of timber requires grounding elements. Honed Kota limestone and leather-finished grey granite create thermal mass and sensory contrast underfoot, grounding open floorplans with quiet architectural gravity.</p>', 'uploads/projects/1786869078_project_01.jpg', 'Het Rana', '4 min read', 1, 'published', '2026-08-18 11:30:00', '2026-08-18 11:30:00'),
(3, 'Precision Ergonomics: The Anatomy of a German Modular Kitchen', 'precision-ergonomics-german-modular-kitchen', 'Modular Kitchens', 'A deep dive into 60cm modular grids, servo-drive automation, antibacterial quartz surfaces, and concealed pantry engineering.', '<p>The modern luxury kitchen is a high-performance culinary laboratory masked in sculptural minimalism. Our design methodology centers around the golden work triangle, augmented by custom German Blum hardware and seamless quartz integration.</p><h3>The 60cm Metric Grid</h3><p>Every drawer, cabinet carcass, and appliance reveal adheres to rigorous architectural alignments. Pocket doors effortlessly glide into perimeter pockets, concealing prep counters and heavy appliances when entertaining guests.</p><h3>Sensory Tactility & Durability</h3><p>Anti-fingerprint thermal laminates combined with 20mm bookmatched quartz countertops resist heat, staining, and impact, ensuring that precision ergonomics remain pristine for decades.</p>', 'uploads/1786887286_gallery_11.jpg', 'Harsh Chotaliya', '6 min read', 0, 'published', '2026-08-20 14:15:00', '2026-08-20 14:15:00'),
(4, 'Acoustic Sanctuary: Designing Silent Suites in Urban Centers', 'acoustic-sanctuary-designing-silent-suites', 'Residential', 'How decoupled stud walls, micro-perforated acoustic timber, and triple-glazed envelopes insulate master bedroom suites from city vibration.', '<p>Noise pollution is the silent saboteur of residential wellbeing in fast-growing metropolitan centers. In designing primary bedroom suites, sound attenuation is treated as an architectural cornerstone rather than an afterthought.</p><h3>Decoupled Wall Assemblies</h3><p>By employing resilient acoustic channels, dense mineral wool batts, and dual-layer acoustic gypsum, sound transmission class (STC) ratings exceed 55dB, creating profound auditory peace.</p><h3>Textile Integration</h3><p>Custom upholstered headboard walls in wool bouclé and acoustic fabric ceiling baffles absorb high-frequency flutter echoes, wrapping the suite in cocoon-like serenity.</p>', 'uploads/1786887149_gallery_06.jpg', 'Het Rana', '4 min read', 0, 'published', '2026-08-22 09:45:00', '2026-10-01 15:28:01');

-- --------------------------------------------------------

--
-- Table structure for table `consultations`
--

CREATE TABLE `consultations` (
  `id` int(11) NOT NULL,
  `client_name` varchar(100) NOT NULL,
  `client_email` varchar(100) NOT NULL,
  `client_phone` varchar(20) DEFAULT NULL,
  `subject` varchar(255) DEFAULT 'General Consultation',
  `consultation_date` date NOT NULL,
  `consultation_time` time NOT NULL,
  `status` enum('pending','confirmed','completed','cancelled') NOT NULL DEFAULT 'pending',
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `consultations`
--

INSERT INTO `consultations` (`id`, `client_name`, `client_email`, `client_phone`, `subject`, `consultation_date`, `consultation_time`, `status`, `notes`, `created_at`, `updated_at`) VALUES
(12, 'Annie', 'annie240407@gmail.com', '9825140298', 'Consultation: Full home (Villa)', '2026-09-05', '10:00:00', 'confirmed', 'City: surat | Property: villa | Type: full_home | Area: 10000 sq ft | Budget: 50+ Lakhs | Style: luxury\n\ni need good and best work this reson i am come to you', '2026-08-26 07:12:39', '2026-08-26 07:15:34');

-- --------------------------------------------------------

--
-- Table structure for table `contact_inquiries`
--

CREATE TABLE `contact_inquiries` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `subject` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `status` enum('new','read','replied','closed') NOT NULL DEFAULT 'new',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact_inquiries`
--

INSERT INTO `contact_inquiries` (`id`, `name`, `email`, `phone`, `subject`, `message`, `status`, `created_at`, `updated_at`) VALUES
(1, 'het', 'het@gmail.com', '00000 00000', 'house', 'do fast work', 'closed', '2026-08-26 06:06:55', '2026-08-26 07:05:11'),
(3, 'Annie', 'annie240407@gmail.com', '9825140298', 'my quote update', 'how many time need for check my quote', 'replied', '2026-08-26 07:13:26', '2026-08-26 07:15:19');

-- --------------------------------------------------------

--
-- Table structure for table `gallery_images`
--

CREATE TABLE `gallery_images` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `project_id` int(11) DEFAULT NULL,
  `featured` tinyint(1) NOT NULL DEFAULT 0,
  `order_index` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `gallery_images`
--

INSERT INTO `gallery_images` (`id`, `title`, `image_path`, `category`, `project_id`, `featured`, `order_index`, `created_at`, `updated_at`) VALUES
(1, 'Elegant Family Living Room', 'uploads/1786885208_gallery_01.jpg', 'living_room', 10, 1, 0, '2026-08-16 13:00:08', '2026-08-16 13:00:08'),
(2, 'Warm Contemporary Living Space', 'uploads/1786886853_gallery_02.jpg', 'living_room', 10, 0, 0, '2026-08-16 13:27:33', '2026-08-16 13:27:33'),
(3, 'Classic Comfort Living Room', 'uploads/1786887080_gallery_03.jpg', 'living_room', 10, 1, 0, '2026-08-16 13:31:20', '2026-08-16 13:31:20'),
(4, 'Luxury Victorian Living Room', 'uploads/1786887116_gallery_04.jpg', 'living_room', 10, 0, 0, '2026-08-16 13:31:56', '2026-08-16 13:31:56'),
(5, 'Designer Open Living Area', 'uploads/1786887131_gallery_05.jpg', 'living_room', 10, 0, 0, '2026-08-16 13:32:11', '2026-08-16 13:32:11'),
(6, 'Coastal Master Bedroom', 'uploads/1786887149_gallery_06.jpg', 'bedroom', 16, 1, 0, '2026-08-16 13:32:29', '2026-08-16 13:32:29'),
(7, 'Warm Southwestern Bedroom', 'uploads/1786887168_gallery_07.jpg', 'bedroom', 16, 0, 0, '2026-08-16 13:32:48', '2026-08-16 13:32:48'),
(8, 'Contemporary Master Suite', 'uploads/1786887188_gallery_08.jpg', 'bedroom', 16, 1, 0, '2026-08-16 13:33:08', '2026-08-16 13:33:08'),
(9, 'Bright Modern Bedroom', 'uploads/1786887225_gallery_09.jpg', 'bedroom', 16, 0, 0, '2026-08-16 13:33:45', '2026-08-16 13:33:45'),
(10, 'Nature Inspired Bedroom', 'uploads/1786887248_gallery_10.jpg', 'bedroom', 16, 0, 0, '2026-08-16 13:34:08', '2026-08-16 13:34:08'),
(11, 'Rustic Wood Kitchen', 'uploads/1786887286_gallery_11.jpg', 'kitchen', 10, 1, 0, '2026-08-16 13:34:46', '2026-08-16 13:34:46'),
(12, 'Contemporary White Kitchen', 'uploads/1786887299_gallery_12.jpg', 'kitchen', 10, 0, 0, '2026-08-16 13:34:59', '2026-08-16 13:34:59'),
(13, 'Modern Black Kitchen', 'uploads/1786887318_gallery_13.jpg', 'kitchen', 10, 1, 0, '2026-08-16 13:35:18', '2026-08-16 13:35:18'),
(14, 'Coastal Open Kitchen', 'uploads/1786887332_gallery_14.jpg', 'kitchen', 10, 0, 0, '2026-08-16 13:35:32', '2026-08-16 13:35:32'),
(15, 'Minimalist Family Kitchen', 'uploads/1786887347_gallery_15.jpg', 'kitchen', 10, 0, 0, '2026-08-16 13:35:47', '2026-08-16 13:35:47'),
(16, 'Classic White Bathroom', 'uploads/1786887368_gallery_16.jpg', 'bathroom', 16, 1, 0, '2026-08-16 13:36:08', '2026-08-16 13:36:08'),
(17, 'Modern Luxury Bathroom', 'uploads/1786887381_gallery_17.jpg', 'bathroom', 16, 0, 0, '2026-08-16 13:36:21', '2026-08-16 13:36:21'),
(18, 'Bright Contemporary Bathroom', 'uploads/1786887396_gallery_18.jpg', 'bathroom', 16, 0, 0, '2026-08-16 13:36:36', '2026-08-16 13:36:36'),
(19, 'Premium Modern Bathroom', 'uploads/1786887412_gallery_19.jpg', 'bathroom', 16, 1, 0, '2026-08-16 13:36:52', '2026-08-16 13:36:52'),
(20, 'Elegant Double Vanity Bathroom', 'uploads/1786887426_gallery_20.jpg', 'bathroom', 16, 0, 0, '2026-08-16 13:37:06', '2026-08-16 13:37:06'),
(21, 'Modern Open Office', 'uploads/1786887440_gallery_21.jpg', 'office', 13, 1, 0, '2026-08-16 13:37:20', '2026-08-16 13:37:20'),
(22, 'Executive Industrial Office', 'uploads/1786887453_gallery_22.jpg', 'office', 13, 0, 0, '2026-08-16 13:37:33', '2026-08-16 13:37:33'),
(23, 'Creative Industrial Workspace', 'uploads/1786887464_gallery_23.jpg', 'office', 13, 0, 0, '2026-08-16 13:37:44', '2026-08-16 13:37:44'),
(24, 'Warm Professional Workspace', 'uploads/1786887479_gallery_24.jpg', 'office', 13, 0, 0, '2026-08-16 13:37:59', '2026-08-16 13:37:59'),
(25, 'Contemporary Private Office', 'uploads/1786887492_gallery_25.jpg', 'office', 13, 1, 0, '2026-08-16 13:38:12', '2026-08-16 13:38:12');

-- --------------------------------------------------------

--
-- Table structure for table `leads`
--

CREATE TABLE `leads` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `property_type` varchar(100) DEFAULT NULL,
  `project_type` varchar(100) DEFAULT NULL,
  `area` varchar(50) DEFAULT NULL,
  `budget` varchar(50) DEFAULT NULL,
  `design_preference` varchar(100) DEFAULT NULL,
  `expected_start_date` date DEFAULT NULL,
  `message` text DEFAULT NULL,
  `status` enum('new','contacted','qualified','converted','lost') NOT NULL DEFAULT 'new',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `leads`
--

INSERT INTO `leads` (`id`, `name`, `email`, `phone`, `city`, `property_type`, `project_type`, `area`, `budget`, `design_preference`, `expected_start_date`, `message`, `status`, `created_at`, `updated_at`) VALUES
(23, 'Annie', 'annie240407@gmail.com', '9825140298', 'surat', 'villa', 'full_home', '10000', '50+', 'luxury', '2026-09-05', 'i need good and best work this reson i am come to you', 'contacted', '2026-08-26 07:12:39', '2026-08-26 07:15:13');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `id` int(11) NOT NULL,
  `email` varchar(100) NOT NULL,
  `token` varchar(128) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `expires_at` datetime NOT NULL,
  `used` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `projects`
--

CREATE TABLE `projects` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `category` enum('residential','commercial','office','retail') NOT NULL,
  `location` varchar(255) DEFAULT NULL,
  `area` varchar(50) DEFAULT NULL,
  `design_style` varchar(100) DEFAULT NULL,
  `completion_date` date DEFAULT NULL,
  `budget` decimal(15,2) DEFAULT NULL,
  `status` enum('completed','in_progress','planned') NOT NULL DEFAULT 'planned',
  `featured` tinyint(1) NOT NULL DEFAULT 0,
  `images` longtext DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `projects`
--

INSERT INTO `projects` (`id`, `title`, `slug`, `description`, `image`, `category`, `location`, `area`, `design_style`, `completion_date`, `budget`, `status`, `featured`, `images`, `created_at`, `updated_at`) VALUES
(10, 'Serene Oak Residence', 'serene-oak-residence', 'Warm wood finishes, neutral tones, custom storage and clean architectural lines create a comfortable modern family residence.', 'uploads/projects/1786869078_project_01.jpg', 'residential', 'Surat, Gujarat', '1,850 sq.ft', 'Modern', '2025-03-15', 1850000.00, 'completed', 1, NULL, '2026-08-16 08:31:18', '2026-08-16 08:31:18'),
(12, 'Urban Vista Showroom', 'urban-vista-showroom', 'A contemporary retail environment with open display zones, feature lighting, premium finishes and a clear customer circulation path.', 'uploads/projects/1786869187_project_02.jpg', 'retail', 'Ahmedabad, Gujarat', '2,400 sq.ft', 'Contemporary', '2025-06-28', 2480000.00, 'completed', 1, NULL, '2026-08-16 08:33:07', '2026-08-16 08:33:07'),
(13, 'Nexus Business Hub', 'nexus-business-hub', 'A professional office focused on efficient workstations, collaborative areas, acoustic comfort and a clean modern aesthetic.', 'uploads/projects/1786869288_project_03.jpg', 'office', 'Mumbai, Maharashtra', '3,200 sq.ft', 'Minimalist', '2025-11-10', 3250000.00, 'completed', 1, NULL, '2026-08-16 08:34:48', '2026-08-16 08:34:48'),
(15, 'Grand Avenue Lounge', 'grand-avenue-lounge', 'A commercial interior combining textured surfaces, statement lighting, contemporary furniture and functional customer areas.', 'uploads/projects/1786870369_project_04.jpg', 'commercial', 'Pune, Maharashtra', '2,750 sq.ft', 'Industrial', '2026-02-20', 2740000.00, 'completed', 1, NULL, '2026-08-16 08:52:49', '2026-08-16 14:54:03'),
(16, 'Palm Grove Villa', 'palm-grove-villa', 'A spacious family villa using soft textures, practical zoning, layered lighting and contemporary furnishings.', 'uploads/projects/1786870500_project_05.jpg', 'residential', 'Vadodara, Gujarat', '2,650 sq.ft', 'Contemporary', '2025-04-12', 2620000.00, 'completed', 1, NULL, '2026-08-16 08:55:00', '2026-08-16 14:54:15'),
(18, 'Metroline Fashion Store', 'metroline-fashion-store', 'A modern fashion retail space with organized display walls, accent lighting, fitting areas and a premium customer experience.', 'uploads/projects/1786879506_project_06.jpg', 'retail', 'Mumbai, Maharashtra', '1,900 sq.ft', 'Modern', '2025-08-05', 2160000.00, 'completed', 0, NULL, '2026-08-16 11:25:06', '2026-08-16 11:25:06'),
(20, 'Vertex Corporate Suite', 'vertex-corporate-suite', 'A bright corporate workspace with simple furniture, natural finishes, flexible meeting areas and a calm professional atmosphere.', 'uploads/projects/1786884033_project_07.jpg', 'office', 'Surat, Gujarat', '2,850 sq.ft', 'Scandinavian', '2025-09-18', 2575000.00, 'completed', 0, NULL, '2026-08-16 12:40:33', '2026-08-16 12:40:33'),
(21, 'Heritage Comfort Home', 'heritage-comfort-home', 'A refined home interior blending traditional detailing with practical storage, comfortable furniture and warm ambient lighting.', 'uploads/projects/1786884090_project_08.jpg', 'residential', 'Rajkot, Gujarat', '2,100 sq.ft', 'Traditional', '2026-06-30', 2090000.00, 'completed', 0, NULL, '2026-08-16 12:41:30', '2026-08-16 12:41:30'),
(22, 'Cedar Court Residence', 'cedar-court-residence', 'A compact residence designed around clean forms, uncluttered spaces, functional storage and soft neutral finishes.', 'uploads/projects/1786884144_project_09.jpg', 'residential', 'Pune, Maharashtra', '1,550 sq.ft', 'Minimalist', '2026-05-22', 1540000.00, 'completed', 0, NULL, '2026-08-16 12:42:24', '2026-08-16 12:42:24'),
(23, 'Luxe Avenue Boutique', 'luxe-avenue-boutique', 'A boutique interior featuring premium display fixtures, elegant lighting, textured walls and an inviting customer layout.', 'uploads/projects/1786884201_project_10.jpg', 'retail', 'Ahmedabad, Gujarat', '2,150 sq.ft', 'Contemporary', '2025-10-14', 2390000.00, 'completed', 0, NULL, '2026-08-16 12:43:21', '2026-08-16 12:43:21'),
(24, 'Skyline Business Centre', 'skyline-business-centre', 'A modern business centre planned with executive cabins, open work areas, meeting rooms and a welcoming reception zone.', 'uploads/projects/1786884258_project_11.jpg', 'office', 'Pune, Maharashtra', '3,600 sq.ft', 'Modern', '2026-06-08', 3680000.00, 'in_progress', 0, NULL, '2026-08-16 12:44:18', '2026-08-16 12:44:18'),
(25, 'Amber House Residence', 'amber-house-residence', 'A modern family home with warm materials, functional cabinetry, balanced lighting and comfortable living spaces.', 'uploads/projects/1786884314_project_12.jpg', 'residential', 'Surat, Gujarat', '1,980 sq.ft', 'Modern', '2026-07-16', 1980000.00, 'in_progress', 0, NULL, '2026-08-16 12:45:14', '2026-08-16 12:45:14'),
(26, 'Urban Craft Store', 'urban-craft-store', 'An industrial-inspired retail store using textured finishes, open shelving, focused lighting and practical product displays.', 'uploads/projects/1786884374_project_13.jpg', 'retail', 'Vadodara, Gujarat', '1,700 sq.ft', 'Industrial', '2025-12-03', 1795000.00, 'completed', 0, NULL, '2026-08-16 12:46:14', '2026-08-16 12:46:14'),
(27, 'Primework Office', 'primework-office', 'A contemporary office layout with collaborative work zones, private cabins, a compact pantry and efficient storage.', 'uploads/projects/1786884447_project_14.jpg', 'office', 'Rajkot, Gujarat', '2,450 sq.ft', 'Contemporary', '2026-03-25', 2280000.00, 'planned', 0, NULL, '2026-08-16 12:47:27', '2026-08-18 06:19:39'),
(28, 'Riverside Family Home', 'riverside-family-home', 'A light Scandinavian-inspired home using natural textures, simple furniture, soft tones and functional family spaces.', 'uploads/projects/1786884502_project_15.jpg', 'residential', 'Nashik, Maharashtra', '2,300 sq.ft', 'Scandinavian', '2026-02-11', 2150000.00, 'completed', 0, NULL, '2026-08-16 12:48:22', '2026-08-16 12:48:22'),
(29, 'Central Square Café', 'central-square-cafe', 'A welcoming commercial café interior with comfortable seating, feature lighting, practical service areas and contemporary finishes.', 'uploads/projects/1786884560_project_16.jpg', 'commercial', 'Ahmedabad, Gujarat', '2,050 sq.ft', 'Contemporary', '2025-08-19', 1925000.00, 'completed', 0, NULL, '2026-08-16 12:49:20', '2026-10-01 15:28:01'),
(30, 'Oakline Residence', 'oakline-residence', 'A planned modern residence with open living zones, custom joinery, layered lighting and a practical family-oriented layout.', 'uploads/projects/1786884614_project_17.jpg', 'residential', 'Mumbai, Maharashtra', '2,750 sq.ft', 'Modern', '2026-08-07', 2960000.00, 'planned', 0, NULL, '2026-08-16 12:50:14', '2026-08-16 12:50:14'),
(31, 'Studio 24 Retail', 'studio-24-retail', 'A minimalist retail concept emphasizing clean display lines, efficient circulation, subtle lighting and a spacious visual presentation.', 'uploads/projects/1786884677_project_18.jpg', 'retail', 'Surat, Gujarat', '1,480 sq.ft', 'Minimalist', '2026-04-24', 1475000.00, 'in_progress', 0, NULL, '2026-08-16 12:51:17', '2026-08-16 12:51:17'),
(32, 'Summit Workspace', 'summit-workspace', 'A large office concept combining exposed textures, flexible work areas, meeting spaces and contemporary industrial detailing.', 'uploads/projects/1786884729_project_19.jpg', 'office', 'Mumbai, Maharashtra', '4,100 sq.ft', 'Industrial', '2026-05-09', 4120000.00, 'completed', 0, NULL, '2026-08-16 12:52:09', '2026-08-26 07:24:12'),
(33, 'Greenfield Residence', 'greenfield-residence', 'A contemporary residence featuring balanced proportions, custom storage, warm lighting and comfortable everyday living spaces.', 'uploads/projects/1786884780_project_20.jpg', 'residential', 'Vadodara, Gujarat', '2,500 sq.ft', 'Contemporary', '2026-07-31', 2430000.00, 'completed', 0, NULL, '2026-08-16 12:53:00', '2026-08-26 07:23:18');

-- --------------------------------------------------------

--
-- Table structure for table `quote_requests`
--

CREATE TABLE `quote_requests` (
  `id` int(11) NOT NULL,
  `quote_number` varchar(50) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `customer_name` varchar(150) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(30) NOT NULL,
  `alternate_phone` varchar(30) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `city` varchar(100) NOT NULL,
  `state` varchar(100) NOT NULL DEFAULT 'Gujarat',
  `pincode` varchar(20) NOT NULL DEFAULT '395001',
  `project_type` varchar(100) NOT NULL,
  `property_type` varchar(100) NOT NULL,
  `project_location` varchar(255) DEFAULT NULL,
  `approx_area` decimal(10,2) NOT NULL DEFAULT 0.00,
  `measurement_status` enum('known','unknown') NOT NULL DEFAULT 'known',
  `rooms_count` int(11) NOT NULL DEFAULT 1,
  `floors_count` int(11) NOT NULL DEFAULT 1,
  `expected_start_date` date DEFAULT NULL,
  `expected_completion_date` date DEFAULT NULL,
  `design_style` varchar(100) DEFAULT NULL,
  `preferred_theme` varchar(150) DEFAULT NULL,
  `budget_range` varchar(100) NOT NULL DEFAULT '???10L - ???25L',
  `package_type` varchar(50) NOT NULL DEFAULT 'Standard',
  `package_multiplier` decimal(5,2) NOT NULL DEFAULT 1.00,
  `material_preference` varchar(150) DEFAULT NULL,
  `material_multiplier` decimal(5,2) NOT NULL DEFAULT 1.00,
  `special_requirements` text DEFAULT NULL,
  `additional_notes` text DEFAULT NULL,
  `attachment_path` varchar(255) DEFAULT NULL,
  `attachment_name` varchar(255) DEFAULT NULL,
  `status` enum('new','under_review','contacted','site_visit_scheduled','estimation_prepared','quote_sent','approved','in_progress','project_started','completed','rejected') NOT NULL DEFAULT 'new',
  `submission_token` varchar(64) DEFAULT NULL,
  `base_rate_per_sqft` decimal(10,2) NOT NULL DEFAULT 0.00,
  `base_cost` decimal(12,2) NOT NULL DEFAULT 0.00,
  `service_cost` decimal(12,2) NOT NULL DEFAULT 0.00,
  `material_cost` decimal(12,2) NOT NULL DEFAULT 0.00,
  `additional_cost` decimal(12,2) NOT NULL DEFAULT 0.00,
  `discount_type` enum('none','flat','percentage') NOT NULL DEFAULT 'none',
  `discount_value` decimal(10,2) NOT NULL DEFAULT 0.00,
  `discount_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `tax_percentage` decimal(5,2) NOT NULL DEFAULT 18.00,
  `tax_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `estimated_total` decimal(12,2) NOT NULL DEFAULT 0.00,
  `estimation_notes` text DEFAULT NULL,
  `site_visit_date` date DEFAULT NULL,
  `site_visit_time` time DEFAULT NULL,
  `site_visit_notes` text DEFAULT NULL,
  `admin_notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quote_rooms`
--

CREATE TABLE `quote_rooms` (
  `id` int(11) NOT NULL,
  `quote_id` int(11) NOT NULL,
  `room_name` varchar(100) NOT NULL,
  `length_ft` decimal(10,2) NOT NULL DEFAULT 0.00,
  `width_ft` decimal(10,2) NOT NULL DEFAULT 0.00,
  `area_sqft` decimal(10,2) NOT NULL DEFAULT 0.00,
  `notes` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quote_services`
--

CREATE TABLE `quote_services` (
  `id` int(11) NOT NULL,
  `quote_id` int(11) NOT NULL,
  `room_id` int(11) DEFAULT NULL,
  `room_name` varchar(100) DEFAULT NULL,
  `service_id` int(11) NOT NULL,
  `service_title` varchar(255) NOT NULL,
  `service_type` enum('area_based','quantity_based','fixed_price') NOT NULL DEFAULT 'fixed_price',
  `unit_rate` decimal(10,2) NOT NULL DEFAULT 0.00,
  `quantity` decimal(10,2) NOT NULL DEFAULT 1.00,
  `area_sqft` decimal(10,2) NOT NULL DEFAULT 0.00,
  `material_multiplier` decimal(5,2) NOT NULL DEFAULT 1.00,
  `wastage_percent` decimal(5,2) NOT NULL DEFAULT 0.00,
  `wastage_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `min_charge` decimal(10,2) NOT NULL DEFAULT 0.00,
  `base_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `final_service_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `service_rate` decimal(10,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quote_status_history`
--

CREATE TABLE `quote_status_history` (
  `id` int(11) NOT NULL,
  `quote_id` int(11) NOT NULL,
  `previous_status` varchar(50) DEFAULT NULL,
  `new_status` varchar(50) NOT NULL,
  `changed_by_type` enum('admin','user','system') NOT NULL DEFAULT 'admin',
  `changed_by_name` varchar(100) DEFAULT NULL,
  `comment` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `service_type` enum('area_based','quantity_based','fixed_price') NOT NULL DEFAULT 'area_based',
  `icon` varchar(50) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `price_range` varchar(100) DEFAULT NULL,
  `starting_price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `unit_rate` decimal(10,2) NOT NULL DEFAULT 0.00,
  `min_charge` decimal(10,2) NOT NULL DEFAULT 0.00,
  `default_wastage_percent` decimal(5,2) NOT NULL DEFAULT 0.00,
  `featured` tinyint(1) NOT NULL DEFAULT 0,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `title`, `slug`, `description`, `category`, `service_type`, `icon`, `image`, `price_range`, `starting_price`, `unit_rate`, `min_charge`, `default_wastage_percent`, `featured`, `status`, `is_active`, `created_at`, `updated_at`) VALUES
(8, 'Complete Home Interior Design', 'complete-home-interior-design', 'End-to-end residential planning covering layout development, furniture selection, lighting concepts, material coordination and final styling.\r\n', 'Residential', 'area_based', '🏠', NULL, '₹8L – ₹25L', 800000.00, 650.00, 500000.00, 5.00, 1, 'active', 1, '2026-08-16 13:49:05', '2026-10-01 15:28:00'),
(9, 'Living Room Styling', 'living-room-styling', 'Living spaces planned with seating arrangements, media units, accent walls, decorative lighting and coordinated finishes.\r\n', 'Residential', 'area_based', '🛋️', NULL, '₹1.2L – ₹4.5L', 120000.00, 350.00, 90000.00, 5.00, 0, 'active', 1, '2026-08-16 13:49:28', '2026-10-01 15:28:00'),
(10, 'Master Bedroom Planning', 'master-bedroom-planning', 'Master bedroom solutions including wardrobe planning, bedside storage, lighting layers and a comfortable furniture arrangement.\r\n', 'Residential', 'area_based', '🛏️', NULL, '₹1.4L – ₹5L', 140000.00, 380.00, 100000.00, 5.00, 0, 'active', 1, '2026-08-16 13:49:59', '2026-10-01 15:28:00'),
(11, 'Modular Kitchen Installation', 'modular-kitchen-installation', 'Kitchen solutions with customized cabinets, countertop planning, hardware selection, appliance zones and practical storage.\r\n', 'Residential', 'area_based', '🍳', NULL, '₹2L – ₹7L', 200000.00, 850.00, 150000.00, 8.00, 0, 'active', 1, '2026-08-16 13:50:32', '2026-10-01 15:28:00'),
(12, 'Bathroom Makeover', 'bathroom-makeover', 'Bathroom renovation concepts covering sanitaryware placement, vanity storage, wall finishes, lighting and functional zoning.\r\n', 'Residential', 'area_based', '🛁', NULL, '₹90K – ₹3.5L', 90000.00, 450.00, 70000.00, 10.00, 0, 'active', 1, '2026-08-16 13:51:04', '2026-10-01 15:28:00'),
(13, 'Luxury Villa Interiors', 'luxury-villa-interiors', 'High-end villa interiors with coordinated room concepts, bespoke furniture, premium materials and detailed finishing.\r\n', 'Residential', 'area_based', '🏡', NULL, '₹18L – ₹45L', 1800000.00, 950.00, 1200000.00, 5.00, 0, 'active', 1, '2026-08-16 13:51:36', '2026-10-01 15:28:00'),
(14, 'Apartment Space Optimization', 'apartment-space-optimization', 'Smart apartment planning that maximizes usable space through efficient zoning, built-in storage and multifunctional furniture.\r\n', 'Residential', 'area_based', '📐', NULL, '₹4L – ₹14L', 400000.00, 550.00, 300000.00, 5.00, 0, 'active', 1, '2026-08-16 13:51:56', '2026-10-01 15:28:00'),
(15, 'Kids Room Design', 'kids-room-design', 'Playful and practical children\'s rooms designed with study areas, storage, safe furniture layouts and adaptable themes.\r\n', 'Residential', 'area_based', '🧸', NULL, '₹1L – ₹3.8L', 100000.00, 320.00, 75000.00, 5.00, 0, 'active', 1, '2026-08-16 13:52:16', '2026-10-01 15:28:00'),
(16, 'Executive Office Design', 'executive-office-design', 'Executive workplace interiors featuring private cabins, meeting areas, premium finishes, storage and professional lighting.\r\n', 'Office', 'area_based', '💼', NULL, '₹6L – ₹24L', 600000.00, 700.00, 400000.00, 5.00, 1, 'active', 1, '2026-08-16 13:52:40', '2026-10-01 15:28:00'),
(17, 'Open Workspace Planning', 'open-workspace-planning', 'Flexible open-office layouts with workstation clusters, circulation planning, collaboration zones and organized storage.\r\n', 'Office', 'area_based', '🖥️', NULL, '₹7L – ₹28L', 700000.00, 500.00, 450000.00, 5.00, 0, 'active', 1, '2026-08-16 13:53:08', '2026-10-01 15:28:00'),
(18, 'Conference Room Interiors', 'conference-room-interiors', 'Focused meeting-room design with presentation walls, conference furniture, acoustic considerations and integrated lighting.\r\n', 'Office', 'area_based', '📊', NULL, '₹2L – ₹8L', 200000.00, 600.00, 150000.00, 5.00, 0, 'active', 1, '2026-08-16 13:53:32', '2026-10-01 15:28:00'),
(19, 'Reception & Waiting Area', 'reception-&-waiting-area', 'Professional reception environments with branded feature walls, visitor seating, reception desks and welcoming lighting.\r\n', 'Office', 'area_based', '🪑', NULL, '₹1.8L – ₹6.5L', 180000.00, 550.00, 120000.00, 5.00, 0, 'active', 1, '2026-08-16 13:54:00', '2026-10-01 15:28:00'),
(20, 'Retail Store Fit-Out', 'retail-store-fit-out', 'Complete retail fit-out including display fixtures, customer circulation, checkout planning, lighting and storage zones.\r\n', 'Retail', 'area_based', '🛍️', NULL, '₹6L – ₹22L', 600000.00, 650.00, 400000.00, 5.00, 1, 'active', 1, '2026-08-16 13:54:26', '2026-10-01 15:28:00'),
(21, 'Fashion Boutique Design', 'fashion-boutique-design', 'Boutique interiors with curated garment displays, fitting rooms, mirrors, feature lighting and premium customer areas.\r\n', 'Retail', 'area_based', '👗', NULL, '₹4.5L – ₹16L', 450000.00, 750.00, 300000.00, 5.00, 0, 'active', 1, '2026-08-16 13:54:51', '2026-10-01 15:28:00'),
(22, 'Electronics Showroom Planning', 'electronics-showroom-planning', 'Showroom layouts designed for product visibility, demonstration zones, secure display units and clear customer movement.\r\n', 'Retail', 'area_based', '📱', NULL, '₹7L – ₹26L', 700000.00, 600.00, 450000.00, 5.00, 0, 'active', 1, '2026-08-16 13:55:18', '2026-10-01 15:28:00'),
(23, 'Jewellery Store Interiors', 'jewellery-store-interiors', 'Premium jewellery retail environments with elegant display counters, focused lighting, secure storage and refined finishes.\r\n', 'Retail', 'area_based', '💎', NULL, '₹10L – ₹35L', 1000000.00, 1100.00, 700000.00, 5.00, 0, 'active', 1, '2026-08-16 13:55:48', '2026-10-01 15:28:00'),
(24, 'Café Interior Design', 'cafe-interior-design', 'Café environments planned around seating comfort, service flow, counter placement, lighting and durable decorative finishes.\r\n', 'Commercial', 'area_based', '☕', NULL, '₹5L – ₹18L', 500000.00, 600.00, 350000.00, 6.00, 0, 'active', 1, '2026-08-16 13:56:14', '2026-10-01 15:28:00'),
(25, 'Restaurant Interior Planning', 'restaurant-interior-planning', 'Restaurant design balancing guest seating, service circulation, ambience, lighting and efficient operational zones.\r\n', 'Commercial', 'area_based', '🍽️', NULL, '₹8L – ₹30L', 800000.00, 750.00, 550000.00, 6.00, 1, 'active', 1, '2026-08-16 13:56:41', '2026-10-01 15:28:00'),
(26, 'Salon & Beauty Studio Design', 'salon-&-beauty-studio-design', 'Beauty studio interiors with reception, styling stations, treatment zones, mirrors, storage and customer-friendly circulation.\r\n', 'Commercial', 'area_based', '💇', NULL, '₹4L – ₹15L', 400000.00, 650.00, 280000.00, 5.00, 0, 'active', 1, '2026-08-16 13:57:01', '2026-10-01 15:28:00'),
(27, '3D Interior Visualization', '3d-interior-visualization', 'Detailed 3D visualization packages that present proposed layouts, furniture, materials, lighting and design concepts before execution.\r\n', 'Design Service', 'fixed_price', '🎨', NULL, '₹20K – ₹90K', 25000.00, 45.00, 20000.00, 0.00, 1, 'active', 1, '2026-08-16 13:57:23', '2026-10-01 15:28:01');

-- --------------------------------------------------------

--
-- Table structure for table `team_members`
--

CREATE TABLE `team_members` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `designation` varchar(100) NOT NULL,
  `bio` text DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `linkedin` varchar(255) DEFAULT NULL,
  `order_index` int(11) NOT NULL DEFAULT 0,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `team_members`
--

INSERT INTO `team_members` (`id`, `name`, `designation`, `bio`, `photo`, `email`, `linkedin`, `order_index`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Harsh Chotaliya', 'Principal Architect & Founder', 'Dedicated to structural harmony, spatial equilibrium, and contemporary Indian architectural luxury with over 15 years of industry mastery.', 'uploads/team/harsh.jpeg', 'harshchotaliya@gmail.com', 'https://linkedin.com', 1, 'active', '2026-08-14 03:00:00', '2026-08-14 03:00:00'),
(2, 'Het Rana', 'Lead Interior Designer & Co-Founder', 'Specializes in high-end bespoke residential estates, sensory lighting integration, and turnkey execution with timeless materials.', 'uploads/team/het.jpg', 'hetrana@gmail.com', 'https://linkedin.com', 2, 'active', '2026-08-14 03:00:00', '2026-08-14 03:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` int(11) NOT NULL,
  `client_name` varchar(100) NOT NULL,
  `client_photo` varchar(255) DEFAULT NULL,
  `project_title` varchar(255) DEFAULT NULL,
  `rating` int(11) NOT NULL DEFAULT 5,
  `testimonial` text NOT NULL,
  `featured` tinyint(1) NOT NULL DEFAULT 0,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `testimonials`
--

INSERT INTO `testimonials` (`id`, `client_name`, `client_photo`, `project_title`, `rating`, `testimonial`, `featured`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Rajesh & Meera Patel', NULL, 'Palatial Villa, Surat', 5, 'Creative Touch Interiors transformed our bare shell villa into an extraordinary sanctuary. Their attention to lighting layers, joinery detailing, and acoustic comfort exceeded every expectation.', 1, 'approved', '2026-08-14 03:00:00', '2026-08-14 03:00:00'),
(2, 'Ananya Singhania', NULL, 'Luxury High-Rise Penthouse, Mumbai', 5, 'From the 3D visualization phase to turnkey execution, Harsh and Het handled our penthouse with impeccable professionalism and unmatched aesthetic sensitivity.', 1, 'approved', '2026-08-14 03:00:00', '2026-08-14 03:00:00'),
(3, 'Vikramaditya Shah', NULL, 'Corporate HQ & Executive Suite, Pune', 5, 'The executive floorplan designed by the CTI team perfectly mirrors our company ethos — clean, authoritative, and tranquil. Outstanding craftsmanship throughout.', 1, 'approved', '2026-08-14 03:00:00', '2026-10-01 15:28:01');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `profile_picture` varchar(255) DEFAULT NULL,
  `terms_agreed` tinyint(1) NOT NULL DEFAULT 0,
  `terms_agreed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `phone`, `profile_picture`, `terms_agreed`, `terms_agreed_at`, `created_at`) VALUES
(1, 'het', 'het@gmail.com', '$2y$10$GEECYRjjveBcIpgnt05i7e/EEfukl6IGLFNMqnIDNws3fzYipiiuC', '00000 00000', 'profile_1_1791635987.png', 1, '2026-08-14 04:38:44', '2026-08-14 04:38:44'),
(9, 'Annie', 'annie240407@gmail.com', '$2y$10$88ZazMkp8M43aaxNq68ZXebMuL7KszWjDYmOLYLp/acXP.nwd0xEa', '9825140298', NULL, 1, '2026-08-26 07:11:21', '2026-08-26 07:11:21'),
(12, 'pavan ajuiya', 'pavanajugiya@gmail.com', '$2y$10$8Wol3g2bXCuVzSE0uZmMC.xLsHZGCBbNvqp/aC4CR68SEa9CNwnK2', '7845256512', NULL, 1, '2026-08-28 07:54:33', '2026-08-28 07:54:33'),
(13, 'Client Demo', 'client@creativetouch.com', '$2y$10$pK6gA4xYkrOQkrziCo1jG.uJkTnFJ2CDcjx4OyPR/fnH3GKECKC9K', '+91 98765 43210', NULL, 1, '2026-09-01 00:00:00', '2026-09-01 00:00:00'),
(31, 'Harsh Chotaliya', 'testuser@example.com', '$2y$10$hr9UOrN4TYuJKVrWLlbg.OnTwHMJnz.AsHSAmGv/2AEyb1X7SYNmi', '9876543210', NULL, 0, NULL, '2026-10-12 03:20:46');

-- --------------------------------------------------------

--
-- Table structure for table `website_content`
--

CREATE TABLE `website_content` (
  `id` int(11) NOT NULL,
  `section_key` varchar(100) NOT NULL,
  `content` text DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `website_content`
--

INSERT INTO `website_content` (`id`, `section_key`, `content`, `updated_at`) VALUES
(1, 'hero_title', 'Where Space Meets Sensory Harmony', '2026-10-04 13:10:12'),
(2, 'hero_subtitle', 'Turnkey architectural interior practices.', '2026-10-04 13:10:12'),
(3, 'about_story', 'Crafting architectural sanctuaries.', '2026-10-04 13:10:12'),
(4, 'contact_address', 'Surat, Gujarat, India', '2026-10-01 04:17:18'),
(5, 'contact_phone', '+91 93168 56961', '2026-10-04 13:11:42'),
(6, 'contact_email', 'harshchotaliya@gmail.com', '2026-10-01 16:03:08');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_users`
--
ALTER TABLE `admin_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_status_dates` (`status`,`start_at`,`expires_at`,`deleted_at`),
  ADD KEY `idx_priority` (`priority`),
  ADD KEY `idx_type` (`type`);

--
-- Indexes for table `announcement_views`
--
ALTER TABLE `announcement_views`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_ann_visitor` (`announcement_id`,`visitor_hash`),
  ADD KEY `idx_ann_viewed` (`announcement_id`,`viewed_at`);

--
-- Indexes for table `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `category` (`category`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `consultations`
--
ALTER TABLE `consultations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `status` (`status`),
  ADD KEY `consultation_date` (`consultation_date`);

--
-- Indexes for table `contact_inquiries`
--
ALTER TABLE `contact_inquiries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `status` (`status`),
  ADD KEY `created_at` (`created_at`);

--
-- Indexes for table `gallery_images`
--
ALTER TABLE `gallery_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `category` (`category`),
  ADD KEY `featured` (`featured`),
  ADD KEY `order_index` (`order_index`);

--
-- Indexes for table `leads`
--
ALTER TABLE `leads`
  ADD PRIMARY KEY (`id`),
  ADD KEY `status` (`status`),
  ADD KEY `created_at` (`created_at`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_token` (`token`),
  ADD KEY `idx_email` (`email`);

--
-- Indexes for table `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `category` (`category`),
  ADD KEY `status` (`status`),
  ADD KEY `featured` (`featured`);

--
-- Indexes for table `quote_requests`
--
ALTER TABLE `quote_requests`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `quote_number` (`quote_number`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `status` (`status`),
  ADD KEY `created_at` (`created_at`);

--
-- Indexes for table `quote_rooms`
--
ALTER TABLE `quote_rooms`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quote_id` (`quote_id`);

--
-- Indexes for table `quote_services`
--
ALTER TABLE `quote_services`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quote_id` (`quote_id`),
  ADD KEY `service_id` (`service_id`);

--
-- Indexes for table `quote_status_history`
--
ALTER TABLE `quote_status_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quote_id` (`quote_id`),
  ADD KEY `created_at` (`created_at`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `category` (`category`),
  ADD KEY `service_type` (`service_type`),
  ADD KEY `status` (`status`),
  ADD KEY `featured` (`featured`);

--
-- Indexes for table `team_members`
--
ALTER TABLE `team_members`
  ADD PRIMARY KEY (`id`),
  ADD KEY `status` (`status`),
  ADD KEY `order_index` (`order_index`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `status` (`status`),
  ADD KEY `featured` (`featured`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `created_at` (`created_at`);

--
-- Indexes for table `website_content`
--
ALTER TABLE `website_content`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `section_key` (`section_key`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_users`
--
ALTER TABLE `admin_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `announcement_views`
--
ALTER TABLE `announcement_views`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `consultations`
--
ALTER TABLE `consultations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `contact_inquiries`
--
ALTER TABLE `contact_inquiries`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `gallery_images`
--
ALTER TABLE `gallery_images`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `leads`
--
ALTER TABLE `leads`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `password_resets`
--
ALTER TABLE `password_resets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `projects`
--
ALTER TABLE `projects`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `quote_requests`
--
ALTER TABLE `quote_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=193;

--
-- AUTO_INCREMENT for table `quote_rooms`
--
ALTER TABLE `quote_rooms`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `quote_services`
--
ALTER TABLE `quote_services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `quote_status_history`
--
ALTER TABLE `quote_status_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `team_members`
--
ALTER TABLE `team_members`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `website_content`
--
ALTER TABLE `website_content`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `announcement_views`
--
ALTER TABLE `announcement_views`
  ADD CONSTRAINT `fk_ann_views` FOREIGN KEY (`announcement_id`) REFERENCES `announcements` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `gallery_images`
--
ALTER TABLE `gallery_images`
  ADD CONSTRAINT `fk_gallery_project` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `quote_requests`
--
ALTER TABLE `quote_requests`
  ADD CONSTRAINT `fk_quote_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `quote_rooms`
--
ALTER TABLE `quote_rooms`
  ADD CONSTRAINT `fk_qroom_quote` FOREIGN KEY (`quote_id`) REFERENCES `quote_requests` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `quote_services`
--
ALTER TABLE `quote_services`
  ADD CONSTRAINT `fk_qs_quote` FOREIGN KEY (`quote_id`) REFERENCES `quote_requests` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_qs_service` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `quote_status_history`
--
ALTER TABLE `quote_status_history`
  ADD CONSTRAINT `fk_qsh_quote` FOREIGN KEY (`quote_id`) REFERENCES `quote_requests` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
