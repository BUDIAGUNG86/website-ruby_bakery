-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 04, 2026 at 05:32 AM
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
-- Database: `db_ruby_bakery`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`) VALUES
(1, 'Roti Manis'),
(2, 'Roti Kering'),
(3, 'Roti Basah');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock` int(11) DEFAULT 0,
  `image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `name`, `price`, `stock`, `image`) VALUES
(1, NULL, 'Roti Sobek Coklat', 15000.00, 17, '1776696360_roti 1.JPG'),
(2, NULL, 'Roti Sobek Keju', 15000.00, 28, '1776698306_roti 2.JPG'),
(3, 1, 'Roti Sisir mentega', 16000.00, 29, '1776699974_roti 3.jpg'),
(4, 1, 'Roti Bolu Mentega', 50000.00, 19, '1777056414_Roti Bolu Mentega.JPG'),
(5, 1, 'Pillow Golden Cake', 60000.00, 20, '1777058449_pillow golden cake.JPG'),
(6, 1, 'Bolu Gulung Strawberry', 40000.00, 20, '1777119385_Bolu Gulung Strawberry.jpg'),
(7, 1, 'Bolu Gulung Coklat', 40000.00, 20, '1777119496_Bolu Gulung Coklat.jpg'),
(8, 2, 'Kue Kacang 250gr', 35000.00, 25, '1777119653_kue kacang.jpg'),
(9, 2, 'Kue Nastar 250gr', 35000.00, 25, '1777119773_kue nastar.JPG'),
(10, 2, 'Kue Putri Salju 250gr', 35000.00, 25, '1777119867_kue putri salju.jpg'),
(11, 2, 'Kue Semprit 250gr ', 35000.00, 24, '1777119942_Kue Semprit.jpg'),
(12, 3, 'Kue Lumpur', 2500.00, 30, '1777120019_kue lumpur.jpg'),
(13, 3, 'Pastel mie wortel', 2500.00, 19, '1777120112_pastel mie wortel.jpg'),
(14, 3, 'Pastel Ayam Suwir', 4000.00, 30, '1777120295_Pastel Ayam Suwir.JPG');

-- --------------------------------------------------------

--
-- Table structure for table `sales`
--

CREATE TABLE `sales` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `status` enum('pending','success','failed') DEFAULT 'pending',
  `alamat` text DEFAULT NULL,
  `whatsapp` varchar(20) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sales`
--

INSERT INTO `sales` (`id`, `user_id`, `total_price`, `status`, `alamat`, `whatsapp`, `created_at`) VALUES
(1, 1, 49000.00, 'success', 'Kapas Baru 2 no 132', '081554327888', '2026-04-25 00:26:48'),
(2, 1, 33000.00, 'success', 'Kapas Baru 2 no 132', '081554327888', '2026-04-25 00:29:35'),
(3, 1, 68000.00, 'success', 'Jl. Kedung Magu 3 no 22', '081615331888', '2026-04-25 02:21:44'),
(4, 1, 55500.00, 'success', 'Jl. Rangkah VI no 35 Surabaya', '085776255137', '2026-05-04 09:21:06');

-- --------------------------------------------------------

--
-- Table structure for table `sale_details`
--

CREATE TABLE `sale_details` (
  `id` int(11) NOT NULL,
  `sale_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `qty` int(11) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sale_details`
--

INSERT INTO `sale_details` (`id`, `sale_id`, `product_id`, `qty`, `subtotal`) VALUES
(1, 1, 3, 1, 16000.00),
(2, 1, 2, 1, 15000.00),
(3, 2, 1, 1, 15000.00),
(4, 3, 4, 1, 50000.00),
(5, 4, 13, 1, 2500.00),
(6, 4, 11, 1, 35000.00);

-- --------------------------------------------------------

--
-- Table structure for table `store_settings`
--

CREATE TABLE `store_settings` (
  `id` int(11) NOT NULL,
  `bank_name` varchar(50) DEFAULT NULL,
  `account_number` varchar(50) DEFAULT NULL,
  `account_holder` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `store_settings`
--

INSERT INTO `store_settings` (`id`, `bank_name`, `account_number`, `account_holder`) VALUES
(1, 'Mandiri', '140001060522', 'Budi Sulistya Agung');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','customer') DEFAULT 'customer',
  `nama_lengkap` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`, `nama_lengkap`) VALUES
(1, 'admin', '$2y$10$8v8mD.N4Wp5G0B8X6h3.6u8/GzQW3M7Zk/O9E5D9L1vR4Y8z5z6Gq', 'admin', 'Budi Sulistya Agung'),
(2, 'admin@ruby_bakery.com', '$2y$10$E/YWhr1Vy7ESXDVTvqS8DOWiod5ySrWd1I.Gv1hMpGcUrllvP0wz6', 'admin', 'Budi Sulistya Agung');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `sales`
--
ALTER TABLE `sales`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_sales_user` (`user_id`);

--
-- Indexes for table `sale_details`
--
ALTER TABLE `sale_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_detail_sale` (`sale_id`),
  ADD KEY `fk_detail_product` (`product_id`);

--
-- Indexes for table `store_settings`
--
ALTER TABLE `store_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `sales`
--
ALTER TABLE `sales`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `sale_details`
--
ALTER TABLE `sale_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `store_settings`
--
ALTER TABLE `store_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);

--
-- Constraints for table `sales`
--
ALTER TABLE `sales`
  ADD CONSTRAINT `fk_sales_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sale_details`
--
ALTER TABLE `sale_details`
  ADD CONSTRAINT `fk_detail_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_detail_sale` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
