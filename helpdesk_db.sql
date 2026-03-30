
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

-- Database: `helpdesk_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `attachment`
--

CREATE TABLE `attachment` (
  `id` int(11) NOT NULL,
  `filename` varchar(200) NOT NULL,
  `original_filename` varchar(200) NOT NULL,
  `file_size` int(11) DEFAULT NULL,
  `content_type` varchar(100) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `ticket_id` int(11) NOT NULL,
  `uploaded_by_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `description` varchar(200) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `name`, `description`, `created_at`) VALUES
(1, 'Hardware', 'Computer hardware, printers, peripherals', '2025-06-12 11:48:30'),
(2, 'Software', 'Software installation, updates, licensing', '2025-06-12 11:48:30'),
(3, 'Network', 'Internet connectivity, WiFi, network access', '2025-06-12 11:48:30'),
(4, 'Email', 'Email setup, issues, and configuration', '2025-06-12 11:48:30'),
(5, 'Security', 'Password resets, account access, security concerns', '2025-06-12 11:48:30'),
(6, 'Other', 'General ICT support requests', '2025-06-12 11:48:30');

-- --------------------------------------------------------

--
-- Table structure for table `comment`
--

CREATE TABLE `comment` (
  `id` int(11) NOT NULL,
  `content` text NOT NULL,
  `is_internal` tinyint(1) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `ticket_id` int(11) NOT NULL,
  `author_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `comment`
--

INSERT INTO `comment` (`id`, `content`, `is_internal`, `created_at`, `ticket_id`, `author_id`) VALUES
(5, 'Incase there is backup mouse contact me', 0, '2026-02-12 12:35:03', 8, 2),
(6, 'I have assigned someone to work on it', 0, '2026-02-12 12:36:34', 8, 1),
(7, 'Solved the issue', 1, '2026-02-12 12:38:04', 8, 3),
(8, 'The issue has been resolved', 0, '2026-02-12 12:39:52', 8, 2),
(9, 'Please sent someone to help me ', 0, '2026-02-27 13:56:45', 9, 2),
(10, 'Please sent someone to help me ', 0, '2026-02-27 13:57:03', 9, 2),
(11, 'Kennedy i have assigned you this ticket', 1, '2026-02-27 13:58:57', 9, 1),
(12, 'Resolved', 0, '2026-02-27 14:00:59', 9, 2);

-- --------------------------------------------------------

--
-- Table structure for table `priorities`
--

CREATE TABLE `priorities` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `priorities`
--

INSERT INTO `priorities` (`id`, `name`) VALUES
(3, 'High'),
(1, 'Low'),
(2, 'Medium');

-- --------------------------------------------------------

--
-- Table structure for table `ticket`
--

CREATE TABLE `ticket` (
  `id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text NOT NULL,
  `status` varchar(20) NOT NULL,
  `priority` varchar(20) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `closed_at` datetime DEFAULT NULL,
  `created_by_id` int(11) DEFAULT NULL,
  `assigned_to_id` int(11) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ticket`
--

INSERT INTO `ticket` (`id`, `title`, `description`, `status`, `priority`, `created_at`, `updated_at`, `closed_at`, `created_by_id`, `assigned_to_id`, `category_id`, `subject`) VALUES
(8, 'Broken mouse', 'My mouse hasnt been working lately need help', 'closed', 'medium', '2026-02-12 12:34:09', '2026-02-12 09:40:43', '2026-02-12 09:40:43', 2, 3, 3, NULL),
(9, 'Broken printer', 'My printer is faulty.location ABC317', 'closed', 'urgent', '2026-02-27 13:56:03', '2026-02-27 11:01:08', '2026-02-27 11:01:08', 2, 3, 1, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `username` varchar(64) NOT NULL,
  `email` varchar(120) NOT NULL,
  `password_hash` varchar(256) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `role` varchar(20) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `username`, `email`, `password_hash`, `full_name`, `role`, `created_at`, `is_active`) VALUES
(1, 'admin', 'admin@company.com', 'scrypt:32768:8:1$0vhh979MxzqjQQFc$1b497ae7dff7a14a005cca7f78bb4253ab81f97045375a993c52fe2efdcdc970ee9cc496f830c651e3a4d65f88e90c30da124e92453eaf962c9884c41fbc7713', 'System Administrator', 'admin', '2025-06-12 11:48:30', 1),
(2, 'Grace', 'grace@gmail.com', 'scrypt:32768:8:1$kg5IV8N3EmwKh821$f3f45532c19261a8d8b2745ed8f048123022ad79bd4d2b990b24948b6af8cc673d383994b3fba01b211e36801ad45a33708c2c8ff314b7a7468a817bacbb6b0f', 'Grace koke', 'user', '2025-06-12 12:04:44', 1),
(3, 'Kennedy', 'kennedykioko435@gmail.com', 'scrypt:32768:8:1$Mu3Wst7J2sAhkt76$f45caf2dc7e8024f8434c5d946776c20509f1fef7097836f86230c69481d9b757972633aed13f3077317f56bf96de53716e300acd46fddac9f07da4789f11939', 'Kennedy Kioko', 'intern', '2025-06-12 12:14:27', 1),
(4, 'Mwende', 'mwende@gmail.com', 'scrypt:32768:8:1$Y8cB4QG5H89dQBc3$c82e2d69b2e1c4c566e54c92826ec80ec4333e82bc0a7606b469c1e841cccfdeede42fcbe30e5ab6951f3f230013fcb2331b0dd78ba6e18d32afabd0cd6e3644', 'Mercy mwende', 'user', '2025-11-12 08:09:11', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attachment`
--
ALTER TABLE `attachment`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ticket_id` (`ticket_id`),
  ADD KEY `uploaded_by_id` (`uploaded_by_id`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `comment`
--
ALTER TABLE `comment`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ticket_id` (`ticket_id`),
  ADD KEY `author_id` (`author_id`);

--
-- Indexes for table `priorities`
--
ALTER TABLE `priorities`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `ticket`
--
ALTER TABLE `ticket`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by_id` (`created_by_id`),
  ADD KEY `assigned_to_id` (`assigned_to_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `attachment`
--
ALTER TABLE `attachment`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `comment`
--
ALTER TABLE `comment`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `priorities`
--
ALTER TABLE `priorities`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `ticket`
--
ALTER TABLE `ticket`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `attachment`
--
ALTER TABLE `attachment`
  ADD CONSTRAINT `attachment_ibfk_1` FOREIGN KEY (`ticket_id`) REFERENCES `ticket` (`id`),
  ADD CONSTRAINT `attachment_ibfk_2` FOREIGN KEY (`uploaded_by_id`) REFERENCES `user` (`id`);

--
-- Constraints for table `comment`
--
ALTER TABLE `comment`
  ADD CONSTRAINT `comment_ibfk_1` FOREIGN KEY (`ticket_id`) REFERENCES `ticket` (`id`),
  ADD CONSTRAINT `comment_ibfk_2` FOREIGN KEY (`author_id`) REFERENCES `user` (`id`);

--
-- Constraints for table `ticket`
--
ALTER TABLE `ticket`
  ADD CONSTRAINT `ticket_ibfk_1` FOREIGN KEY (`created_by_id`) REFERENCES `user` (`id`),
  ADD CONSTRAINT `ticket_ibfk_2` FOREIGN KEY (`assigned_to_id`) REFERENCES `user` (`id`),
  ADD CONSTRAINT `ticket_ibfk_3` FOREIGN KEY (`category_id`) REFERENCES `category` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
