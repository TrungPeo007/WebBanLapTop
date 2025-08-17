-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 09, 2024 at 03:05 AM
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
-- Database: `webbanlaptop`
--

-- --------------------------------------------------------

--
-- Table structure for table `attribute`
--

CREATE TABLE `attribute` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `display_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `attribute`
--

INSERT INTO `attribute` (`id`, `name`, `display_name`) VALUES
(20, 'rom', 'Dung lượng'),
(21, 'ram', 'Ram'),
(23, 'color', 'Màu sắc');

-- --------------------------------------------------------

--
-- Table structure for table `attribute_value`
--

CREATE TABLE `attribute_value` (
  `id` int(11) NOT NULL,
  `attribute_id` int(11) NOT NULL,
  `value_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `attribute_value`
--

INSERT INTO `attribute_value` (`id`, `attribute_id`, `value_name`) VALUES
(16, 20, '64GB'),
(17, 20, ' 256GB'),
(18, 20, ' 512GB'),
(19, 21, '4GB'),
(20, 21, ' 8GB'),
(21, 21, ' 16GB'),
(22, 23, 'Màu trắng ngà'),
(23, 23, ' Màu xanh lá'),
(24, 23, ' Màu hồng'),
(25, 23, ' Màu tím'),
(26, 23, 'Titan xanh'),
(27, 23, ' Titan đen'),
(28, 23, ' Titan tự nhiên'),
(29, 23, ' Titan trắng'),
(30, 20, '1TB'),
(31, 20, ' 2TB'),
(32, 21, '32GB'),
(33, 21, ' 64GB'),
(34, 21, ' 128GB'),
(35, 21, ' 2GB'),
(36, 21, ' 1GB'),
(37, 21, ' 512MB'),
(38, 21, '16GB'),
(39, 23, 'Màu xám'),
(40, 23, ' Màu bạc'),
(41, 23, ' Màu xanh dương'),
(42, 23, 'Màu vàng nhạt'),
(43, 23, 'Màu đen'),
(44, 23, 'Màu trắng');

-- --------------------------------------------------------

--
-- Table structure for table `banner`
--

CREATE TABLE `banner` (
  `id` int(11) NOT NULL,
  `title` varchar(50) NOT NULL,
  `description` varchar(255) NOT NULL,
  `cate_id` int(11) NOT NULL,
  `create_at` datetime NOT NULL,
  `update_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `banner`
--

INSERT INTO `banner` (`id`, `title`, `description`, `cate_id`, `create_at`, `update_at`) VALUES
(1, 'Thị trường Điện Thoại lớn nhất', 'Khám phá, sưu tập và bán Điện thoại đặc biệt', 29, '2023-11-22 14:07:45', '2023-11-22 14:07:45');

-- --------------------------------------------------------

--
-- Table structure for table `brand`
--

CREATE TABLE `brand` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `brand`
--

INSERT INTO `brand` (`id`, `name`) VALUES
(1, 'Apple'),
(2, 'Asus'),
(3, 'Acer'),
(4, 'Samsung'),
(20, 'Binance'),
(21, 'Lenovo'),
(22, 'HP'),
(23, 'MSI'),
(25, 'Dell'),
(26, 'LG'),
(29, 'Samsung'),
(30, 'Xiaomi'),
(31, 'Oppo'),
(40, 'Casio');

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `totalPrice` int(11) NOT NULL,
  `create_at` datetime NOT NULL DEFAULT current_timestamp(),
  `update_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`id`, `user_id`, `totalPrice`, `create_at`, `update_at`) VALUES
(25, 9, 22990000, '2023-12-09 10:41:29', '2023-12-09 10:41:29');

-- --------------------------------------------------------

--
-- Table structure for table `cart_item`
--

CREATE TABLE `cart_item` (
  `id` int(11) NOT NULL,
  `product_variant_id` int(11) NOT NULL,
  `quantity` smallint(6) NOT NULL,
  `cart_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `cart_item`
--

INSERT INTO `cart_item` (`id`, `product_variant_id`, `quantity`, `cart_id`) VALUES
(58, 14, 1, 25);

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `image` text NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `image`, `name`) VALUES
(9, 'elec-11.png', 'Phụ kiện'),
(10, 'elec-6.png', 'Laptops'),
(30, 'elec-5.png', 'PC'),
(35, 'Dell_Logo.svg.png', 'Lap Top Dell'),
(36, 'macbook-air-m1-2020-gray-600x600.jpg', 'Lap Top Macbook'),
(37, 'download.png', 'LapTop MSI'),
(38, 'logo-asus-inkythuatso-2-01-26-09-21-11.jpg', 'LapTop ASUS'),
(39, 'download (1).png', 'LapTop Lenovo');

-- --------------------------------------------------------

--
-- Table structure for table `coupon`
--

CREATE TABLE `coupon` (
  `id` int(11) NOT NULL,
  `code` varchar(50) NOT NULL,
  `thumb` varchar(500) NOT NULL,
  `title` varchar(50) NOT NULL,
  `value` varchar(50) NOT NULL,
  `min_amount` int(11) NOT NULL,
  `expired` datetime NOT NULL,
  `quantity` smallint(6) NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `coupon`
--

INSERT INTO `coupon` (`id`, `code`, `thumb`, `title`, `value`, `min_amount`, `expired`, `quantity`, `status`) VALUES
(1, 'WINTER23', 'https://kachabazar-store-nine.vercel.app/_next/image?url=https%3A%2F%2Fi.ibb.co%2FwBBYm7j%2Fins4.jpg&w=128&q=75', 'Winter Gift Voucher Áp dụng mọi ngành hàng siêu hấ', '10%', 500000, '2023-11-30 20:00:26', 10, 0),
(4, 'TNNC001', 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700142289/uploads_WEB2041_Ecommerce/phpBC56_ezkikk.jpg', 'Mã giảm giá giảm giá cựa sâu lên tới 10% cho mọi n', '10%', 900000, '2023-11-17 20:43:00', 12, 0),
(5, 'CK8830', 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702025851/uploads_WEB2041_Ecommerce/php2B5B_x86ku1.jpg', 'Mã giảm giá hấp dẫn: Tiết kiệm ngay 20% cho mọi mu', '20%', 20000000, '2023-12-16 15:57:00', 20, 1),
(6, 'C93345K', 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702025939/uploads_WEB2041_Ecommerce/php8231_ofwhzi.png', 'Mã giảm giá mùa đông áp dụng cho mọi ngành hàng', '500000', 10000000, '2023-12-23 15:58:00', 20, 1);

-- --------------------------------------------------------

--
-- Table structure for table `images_product`
--

CREATE TABLE `images_product` (
  `id` int(11) NOT NULL,
  `image` text NOT NULL,
  `prod_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `images_product`
--

INSERT INTO `images_product` (`id`, `image`, `prod_id`) VALUES
(1, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700490495/uploads_WEB2041_Ecommerce/phpF4D6_plpzym.jpg', 83),
(2, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700490497/uploads_WEB2041_Ecommerce/phpF4D7_tgqwe2.jpg', 83),
(3, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700490503/uploads_WEB2041_Ecommerce/phpF4D8_vebojj.jpg', 83),
(4, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700490508/uploads_WEB2041_Ecommerce/phpF4D9_ar8wyl.jpg', 83),
(5, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700490515/uploads_WEB2041_Ecommerce/phpF4DA_l0ktkq.jpg', 83),
(6, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700490529/uploads_WEB2041_Ecommerce/phpF4EC_rfezxn.jpg', 83),
(7, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700490532/uploads_WEB2041_Ecommerce/phpF4ED_tpjuca.jpg', 83),
(8, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700490534/uploads_WEB2041_Ecommerce/phpF4EE_lyikid.jpg', 83),
(9, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700490537/uploads_WEB2041_Ecommerce/phpF4EF_caiokp.jpg', 83),
(10, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700491212/uploads_WEB2041_Ecommerce/phpEE79_og9dve.jpg', 84),
(11, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700491226/uploads_WEB2041_Ecommerce/phpEE7A_cvhawg.jpg', 84),
(12, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700491229/uploads_WEB2041_Ecommerce/phpEE8B_lhjlzj.jpg', 84),
(13, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700491243/uploads_WEB2041_Ecommerce/phpEE8C_sbgwig.jpg', 84),
(14, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700491248/uploads_WEB2041_Ecommerce/phpEE8D_oq3r2l.jpg', 84),
(15, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700491254/uploads_WEB2041_Ecommerce/phpEE8E_yh09de.jpg', 84),
(16, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700491901/uploads_WEB2041_Ecommerce/php8E25_c6uip9.jpg', 85),
(17, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700491904/uploads_WEB2041_Ecommerce/php8E26_jy34nv.jpg', 85),
(18, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700491907/uploads_WEB2041_Ecommerce/php8E27_fcmsyd.jpg', 85),
(19, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700491910/uploads_WEB2041_Ecommerce/php8E38_fq20ty.jpg', 85),
(20, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700491922/uploads_WEB2041_Ecommerce/php8E39_llutqj.jpg', 85),
(21, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700491926/uploads_WEB2041_Ecommerce/php8E3A_hxhd8p.jpg', 85),
(22, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700491942/uploads_WEB2041_Ecommerce/php8E3B_tlnrgv.jpg', 85),
(23, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700491956/uploads_WEB2041_Ecommerce/php8E3C_wlmwff.jpg', 85),
(24, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700491967/uploads_WEB2041_Ecommerce/php8E3D_lrjw1n.jpg', 85),
(25, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700491992/uploads_WEB2041_Ecommerce/php8E4D_tqkkcw.jpg', 85),
(26, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700492846/uploads_WEB2041_Ecommerce/php206B_urgton.jpg', 86),
(27, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700492860/uploads_WEB2041_Ecommerce/php207B_uslk3j.jpg', 86),
(28, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700492863/uploads_WEB2041_Ecommerce/php207C_khwpxh.jpg', 86),
(29, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700492866/uploads_WEB2041_Ecommerce/php207D_cumji0.jpg', 86),
(30, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700492868/uploads_WEB2041_Ecommerce/php207E_dcumii.jpg', 86),
(31, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700492883/uploads_WEB2041_Ecommerce/php207F_witrwv.jpg', 86),
(32, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700492885/uploads_WEB2041_Ecommerce/php2080_txxjjm.jpg', 86),
(33, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700492888/uploads_WEB2041_Ecommerce/php2081_lju9rn.jpg', 86),
(34, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700493425/uploads_WEB2041_Ecommerce/phpCBF8_mfft79.jpg', 87),
(35, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700493435/uploads_WEB2041_Ecommerce/phpCC09_e0ipkp.jpg', 87),
(36, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700493454/uploads_WEB2041_Ecommerce/phpCC0A_azev2i.jpg', 87),
(37, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700493470/uploads_WEB2041_Ecommerce/phpCC0B_r8i0kc.jpg', 87),
(38, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700493476/uploads_WEB2041_Ecommerce/phpCC0C_un6eu0.jpg', 87),
(39, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700493485/uploads_WEB2041_Ecommerce/phpCC0D_kugfiv.jpg', 87),
(40, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700493492/uploads_WEB2041_Ecommerce/phpCC0E_pjxwfe.jpg', 87),
(41, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700493510/uploads_WEB2041_Ecommerce/phpCC1E_fsuqat.jpg', 87),
(42, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700493521/uploads_WEB2041_Ecommerce/phpCC1F_wgjiho.jpg', 87),
(43, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700493924/uploads_WEB2041_Ecommerce/php2878_xwevhf.jpg', 88),
(44, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700493947/uploads_WEB2041_Ecommerce/phpEA81_ilekld.jpg', 88),
(45, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700493969/uploads_WEB2041_Ecommerce/phpEA92_rq7bys.jpg', 88),
(46, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700493983/uploads_WEB2041_Ecommerce/phpEA93_pwawp6.jpg', 88),
(47, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700493987/uploads_WEB2041_Ecommerce/phpEAA3_xq6znd.jpg', 88),
(48, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700493996/uploads_WEB2041_Ecommerce/phpEAA4_uyfta0.jpg', 88),
(49, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700494003/uploads_WEB2041_Ecommerce/phpEAA5_z0yffc.jpg', 88),
(50, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700494007/uploads_WEB2041_Ecommerce/phpEAA6_neb3fk.jpg', 88),
(51, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700494017/uploads_WEB2041_Ecommerce/phpEAA7_dqplma.jpg', 88),
(52, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700494376/uploads_WEB2041_Ecommerce/php3B3D_eo2c6x.jpg', 89),
(53, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700494392/uploads_WEB2041_Ecommerce/php3B3E_zdeerj.jpg', 89),
(54, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700494396/uploads_WEB2041_Ecommerce/php3B4F_fdxbia.jpg', 89),
(55, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700494458/uploads_WEB2041_Ecommerce/phpC2DA_trn4dl.jpg', 89),
(56, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700494482/uploads_WEB2041_Ecommerce/phpC2DB_kv6vbk.jpg', 89),
(57, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700494497/uploads_WEB2041_Ecommerce/phpC2EC_fzwzun.jpg', 89),
(58, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700494505/uploads_WEB2041_Ecommerce/phpC2FC_lsm7uc.jpg', 89),
(59, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700494515/uploads_WEB2041_Ecommerce/phpC2FD_bunqw7.jpg', 89),
(60, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700494529/uploads_WEB2041_Ecommerce/phpC2FE_yf2die.jpg', 89),
(61, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700494537/uploads_WEB2041_Ecommerce/phpC2FF_wfz3pp.jpg', 89),
(62, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700495424/uploads_WEB2041_Ecommerce/php54DD_rx0aie.jpg', 90),
(63, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700495431/uploads_WEB2041_Ecommerce/php54DE_zhfpva.jpg', 90),
(64, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700495435/uploads_WEB2041_Ecommerce/php54DF_wwx28n.jpg', 90),
(65, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700495450/uploads_WEB2041_Ecommerce/php54E0_brqsnk.jpg', 90),
(66, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700495454/uploads_WEB2041_Ecommerce/php54F1_phmuuw.jpg', 90),
(67, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700495502/uploads_WEB2041_Ecommerce/phpAEB5_r4xk77.jpg', 90),
(68, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700495506/uploads_WEB2041_Ecommerce/phpAEB6_enqswt.jpg', 90),
(69, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700495516/uploads_WEB2041_Ecommerce/phpAEB7_pyezub.jpg', 90),
(70, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700495521/uploads_WEB2041_Ecommerce/phpAEC8_bkxa58.jpg', 90),
(71, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700495535/uploads_WEB2041_Ecommerce/phpAEC9_ya2cxf.jpg', 90),
(72, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700495541/uploads_WEB2041_Ecommerce/phpAECA_snmo7f.jpg', 90),
(73, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700559868/uploads_WEB2041_Ecommerce/php3052_wub5dn.jpg', 91),
(74, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700559871/uploads_WEB2041_Ecommerce/php3053_ldvtyc.jpg', 91),
(75, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700559875/uploads_WEB2041_Ecommerce/php3054_nj1t0q.jpg', 91),
(76, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700559879/uploads_WEB2041_Ecommerce/php3065_d6d0rm.jpg', 91),
(77, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700559882/uploads_WEB2041_Ecommerce/php3066_sqg2db.jpg', 91),
(78, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700559885/uploads_WEB2041_Ecommerce/php3067_ri7bfz.jpg', 91),
(79, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700559889/uploads_WEB2041_Ecommerce/php3068_sd7x03.jpg', 91),
(80, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700559893/uploads_WEB2041_Ecommerce/php3069_tjdxig.jpg', 91),
(81, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701428695/uploads_WEB2041_Ecommerce/phpDC2D_bwytwc.jpg', 92),
(82, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701428701/uploads_WEB2041_Ecommerce/phpDC2E_ig8ea9.jpg', 92),
(83, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701428715/uploads_WEB2041_Ecommerce/phpDC2F_pgbjsm.jpg', 92),
(84, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701428718/uploads_WEB2041_Ecommerce/phpDC40_gralg0.jpg', 92),
(85, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701428721/uploads_WEB2041_Ecommerce/phpDC41_uuhvt8.jpg', 92),
(86, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701428723/uploads_WEB2041_Ecommerce/phpDC42_esyjdq.jpg', 92),
(87, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701429056/uploads_WEB2041_Ecommerce/php650B_tx7me0.jpg', 94),
(88, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701429058/uploads_WEB2041_Ecommerce/php650C_xozgnj.jpg', 94),
(89, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701429060/uploads_WEB2041_Ecommerce/php650D_bah2ts.jpg', 94),
(90, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701429062/uploads_WEB2041_Ecommerce/php650E_vrqtkl.jpg', 94),
(91, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701429065/uploads_WEB2041_Ecommerce/php650F_khvve9.jpg', 94),
(92, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701429067/uploads_WEB2041_Ecommerce/php6510_ih3xk3.jpg', 94),
(93, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701429070/uploads_WEB2041_Ecommerce/php6511_vm8j4i.jpg', 94),
(94, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701429502/uploads_WEB2041_Ecommerce/php3BC5_kmdwdn.jpg', 96),
(95, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701429506/uploads_WEB2041_Ecommerce/php3BD6_zqjwdq.jpg', 96),
(96, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701429509/uploads_WEB2041_Ecommerce/php3BD7_kfv9f6.jpg', 96),
(97, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701429512/uploads_WEB2041_Ecommerce/php3BD8_lulkii.jpg', 96),
(98, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701429515/uploads_WEB2041_Ecommerce/php3BD9_d4fzr2.jpg', 96),
(99, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701429732/uploads_WEB2041_Ecommerce/phpBBCA_nvqtgg.jpg', 97),
(100, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701429734/uploads_WEB2041_Ecommerce/phpBBCB_kvqzln.jpg', 97),
(101, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701429736/uploads_WEB2041_Ecommerce/phpBBDC_krgeqe.jpg', 97),
(102, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701429738/uploads_WEB2041_Ecommerce/phpBBDD_eozygo.jpg', 97),
(103, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701429741/uploads_WEB2041_Ecommerce/phpBBDE_qysjh4.jpg', 97),
(104, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701429743/uploads_WEB2041_Ecommerce/phpBBDF_yckum6.jpg', 97),
(105, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701435404/uploads_WEB2041_Ecommerce/php410C_wpginy.jpg', 98),
(106, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701435407/uploads_WEB2041_Ecommerce/php410D_uihxdc.jpg', 98),
(107, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701435422/uploads_WEB2041_Ecommerce/php410E_llbmtl.jpg', 98),
(108, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701435433/uploads_WEB2041_Ecommerce/php411F_qmixjh.jpg', 98),
(109, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701435440/uploads_WEB2041_Ecommerce/php4130_kuo7t9.jpg', 98),
(110, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701435444/uploads_WEB2041_Ecommerce/php4131_shbd91.jpg', 98),
(111, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701435450/uploads_WEB2041_Ecommerce/php4132_mx3gyc.jpg', 98),
(112, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702021954/uploads_WEB2041_Ecommerce/phpA3AE_bnx6mx.jpg', 99),
(113, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702021956/uploads_WEB2041_Ecommerce/phpA3AF_yin64p.jpg', 99),
(114, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702021957/uploads_WEB2041_Ecommerce/phpA3B0_xf3dy8.jpg', 99),
(115, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702021959/uploads_WEB2041_Ecommerce/phpA3B1_bgelyq.jpg', 99),
(116, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702022519/uploads_WEB2041_Ecommerce/php4962_gk5ccq.jpg', 100),
(117, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702022521/uploads_WEB2041_Ecommerce/php4972_t2siim.jpg', 100),
(118, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702022523/uploads_WEB2041_Ecommerce/php4973_jhwqx9.jpg', 100),
(119, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702022526/uploads_WEB2041_Ecommerce/php4974_ddutmy.jpg', 100),
(120, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702022528/uploads_WEB2041_Ecommerce/php4985_yqzkph.jpg', 100),
(121, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702022530/uploads_WEB2041_Ecommerce/php4986_jm5jnj.jpg', 100),
(122, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702022533/uploads_WEB2041_Ecommerce/php4997_cvwkdp.jpg', 100),
(123, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702023090/uploads_WEB2041_Ecommerce/php1C6_vsqhx1.jpg', 101),
(124, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702023093/uploads_WEB2041_Ecommerce/php1C7_vejg4w.jpg', 101),
(125, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702023095/uploads_WEB2041_Ecommerce/php1C8_nrgsbi.jpg', 101),
(126, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702023097/uploads_WEB2041_Ecommerce/php1C9_t68he7.jpg', 101),
(127, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702023100/uploads_WEB2041_Ecommerce/php1CA_dmvsp4.jpg', 101),
(128, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702023104/uploads_WEB2041_Ecommerce/php1CB_gvacls.jpg', 101),
(129, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702023108/uploads_WEB2041_Ecommerce/php1EB_dc8mrf.jpg', 101),
(130, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702023378/uploads_WEB2041_Ecommerce/php677A_dvhxui.jpg', 102),
(131, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702023380/uploads_WEB2041_Ecommerce/php677B_cndatl.jpg', 102),
(132, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702023382/uploads_WEB2041_Ecommerce/php677C_ut4ymw.jpg', 102),
(133, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702023384/uploads_WEB2041_Ecommerce/php679C_v2ousq.jpg', 102),
(134, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702023532/uploads_WEB2041_Ecommerce/phpC13E_ldwp60.jpg', 103),
(135, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702023533/uploads_WEB2041_Ecommerce/phpC13F_bgfrcp.jpg', 103),
(136, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702023535/uploads_WEB2041_Ecommerce/phpC140_zz4l1t.jpg', 103),
(137, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702023741/uploads_WEB2041_Ecommerce/phpF16B_wdlhk6.jpg', 104),
(138, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702023742/uploads_WEB2041_Ecommerce/phpF16C_dsdmjg.jpg', 104),
(139, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702023744/uploads_WEB2041_Ecommerce/phpF16D_watzy6.jpg', 104),
(140, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702023746/uploads_WEB2041_Ecommerce/phpF16E_or4knf.jpg', 104),
(141, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702024033/uploads_WEB2041_Ecommerce/php6843_nay2to.jpg', 105),
(142, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702024036/uploads_WEB2041_Ecommerce/php6844_xu7n7f.jpg', 105),
(143, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702024039/uploads_WEB2041_Ecommerce/php6845_n8wmlu.jpg', 105),
(144, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702024041/uploads_WEB2041_Ecommerce/php6846_s69lo6.jpg', 105),
(145, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702024043/uploads_WEB2041_Ecommerce/php6847_qhmj5n.jpg', 105),
(146, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702024046/uploads_WEB2041_Ecommerce/php6857_nqoxa8.jpg', 105),
(147, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702024047/uploads_WEB2041_Ecommerce/php6858_ug8nbn.jpg', 105),
(148, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702024345/uploads_WEB2041_Ecommerce/php2752_ss73nm.jpg', 106),
(149, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702024348/uploads_WEB2041_Ecommerce/php2753_lj4wd1.jpg', 106),
(150, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702024351/uploads_WEB2041_Ecommerce/php2754_ancl1r.jpg', 106),
(151, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702024354/uploads_WEB2041_Ecommerce/php2764_s5agwh.jpg', 106),
(152, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702024356/uploads_WEB2041_Ecommerce/php2765_dtv80r.jpg', 106),
(153, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702024359/uploads_WEB2041_Ecommerce/php2776_nwvaur.jpg', 106),
(154, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702024362/uploads_WEB2041_Ecommerce/php2777_qkp8s4.jpg', 106),
(155, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702024758/uploads_WEB2041_Ecommerce/php7638_kujgsx.jpg', 107),
(156, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702024760/uploads_WEB2041_Ecommerce/php7639_yn8jwr.jpg', 107),
(157, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702024762/uploads_WEB2041_Ecommerce/php763A_qwg4qu.jpg', 107),
(158, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702024765/uploads_WEB2041_Ecommerce/php763B_lhwvps.jpg', 107),
(159, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702024767/uploads_WEB2041_Ecommerce/php764C_fnqugx.jpg', 107),
(160, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702024771/uploads_WEB2041_Ecommerce/php764D_ifd9b0.jpg', 107),
(161, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702024773/uploads_WEB2041_Ecommerce/php765D_p4blew.jpg', 107),
(162, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702024776/uploads_WEB2041_Ecommerce/php765E_sax6gp.jpg', 107),
(163, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702024995/uploads_WEB2041_Ecommerce/php1457_hlzhz8.jpg', 108),
(164, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702024998/uploads_WEB2041_Ecommerce/php1458_wytkon.jpg', 108),
(165, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702025002/uploads_WEB2041_Ecommerce/php1459_vyunkx.jpg', 108),
(166, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702025005/uploads_WEB2041_Ecommerce/php145A_zpm6an.jpg', 108),
(167, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702025007/uploads_WEB2041_Ecommerce/php146B_r8bo7y.jpg', 108),
(168, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702025011/uploads_WEB2041_Ecommerce/php146C_szucgr.jpg', 108),
(169, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702025013/uploads_WEB2041_Ecommerce/php146D_mbroin.jpg', 108),
(170, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702025351/uploads_WEB2041_Ecommerce/php6F39_uslrrz.png', 109),
(171, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702025357/uploads_WEB2041_Ecommerce/php6F3A_nxaf98.png', 109),
(172, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702025364/uploads_WEB2041_Ecommerce/php6F4A_nmetoa.png', 109),
(173, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702025368/uploads_WEB2041_Ecommerce/php6F5B_kdeeej.png', 109),
(174, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702025373/uploads_WEB2041_Ecommerce/php6F5C_lcazdc.png', 109),
(175, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702025375/uploads_WEB2041_Ecommerce/php6F6C_pt4qk6.png', 109),
(176, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702025377/uploads_WEB2041_Ecommerce/php6F6D_objqna.png', 109),
(177, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702025381/uploads_WEB2041_Ecommerce/php6F6E_wtd1kv.png', 109),
(178, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702028241/uploads_WEB2041_Ecommerce/php9C6A_urmxhu.webp', 110),
(179, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702028242/uploads_WEB2041_Ecommerce/php9C6B_fcho6u.webp', 110),
(180, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702028243/uploads_WEB2041_Ecommerce/php9C7C_hvck5u.webp', 110),
(181, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702028245/uploads_WEB2041_Ecommerce/php9C7D_y9csvw.webp', 110),
(182, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702028246/uploads_WEB2041_Ecommerce/php9C7E_ncijut.webp', 110),
(183, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702028248/uploads_WEB2041_Ecommerce/php9C7F_aqwtw6.webp', 110),
(184, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702028249/uploads_WEB2041_Ecommerce/php9C80_nedeaj.webp', 110),
(185, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1703253458/uploads_WEB2041_Ecommerce/phpE205_o10nmi.jpg', 111),
(186, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1703253460/uploads_WEB2041_Ecommerce/phpE206_rra6hl.jpg', 111),
(187, 'https://res.cloudinary.com/duvubfraa/image/upload/v1713859117/uploads_WEB2041_Ecommerce/phpFF64_o1sb1v.jpg', 112),
(188, 'https://res.cloudinary.com/duvubfraa/image/upload/v1713859120/uploads_WEB2041_Ecommerce/phpFF65_hmskze.jpg', 112),
(189, 'https://res.cloudinary.com/duvubfraa/image/upload/v1713859125/uploads_WEB2041_Ecommerce/phpFF66_ocinwx.jpg', 112),
(190, 'https://res.cloudinary.com/duvubfraa/image/upload/v1713859129/uploads_WEB2041_Ecommerce/phpFF76_dwz66h.jpg', 112),
(191, 'https://res.cloudinary.com/duvubfraa/image/upload/v1713859390/uploads_WEB2041_Ecommerce/php2F6E_fltrqr.jpg', 113),
(192, 'https://res.cloudinary.com/duvubfraa/image/upload/v1713859393/uploads_WEB2041_Ecommerce/php2F6F_nrun3p.jpg', 113),
(193, 'https://res.cloudinary.com/duvubfraa/image/upload/v1713859396/uploads_WEB2041_Ecommerce/php2F70_licewl.jpg', 113),
(194, 'https://res.cloudinary.com/duvubfraa/image/upload/v1713859400/uploads_WEB2041_Ecommerce/php2F71_awovlf.jpg', 113),
(195, 'https://res.cloudinary.com/duvubfraa/image/upload/v1713859671/uploads_WEB2041_Ecommerce/php7AB1_lx0hdb.jpg', 114),
(196, 'https://res.cloudinary.com/duvubfraa/image/upload/v1713859674/uploads_WEB2041_Ecommerce/php7AB2_qhkvmw.jpg', 114),
(197, 'https://res.cloudinary.com/duvubfraa/image/upload/v1713859680/uploads_WEB2041_Ecommerce/php7AC3_jyzddj.jpg', 114),
(198, 'https://res.cloudinary.com/duvubfraa/image/upload/v1713859900/uploads_WEB2041_Ecommerce/phpFB41_iq5o2s.jpg', 115),
(199, 'https://res.cloudinary.com/duvubfraa/image/upload/v1713859902/uploads_WEB2041_Ecommerce/phpFB42_wc4hdo.jpg', 115),
(200, 'https://res.cloudinary.com/duvubfraa/image/upload/v1713859904/uploads_WEB2041_Ecommerce/phpFB43_ytnjnu.jpg', 115),
(201, 'https://res.cloudinary.com/duvubfraa/image/upload/v1713859909/uploads_WEB2041_Ecommerce/phpFB54_smjtrn.jpg', 115);

-- --------------------------------------------------------

--
-- Table structure for table `news`
--

CREATE TABLE `news` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `thumb` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `view` smallint(6) NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 0,
  `create_at` datetime NOT NULL DEFAULT current_timestamp(),
  `update_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `news`
--

INSERT INTO `news` (`id`, `user_id`, `title`, `content`, `thumb`, `slug`, `view`, `status`, `create_at`, `update_at`) VALUES
(1, 4, 'Poco C65 - điện thoại bộ nhớ 256 GB giá 3 triệu đồng', '<p>C65 có cấu hình tốt, màn hình lớn 6,74 inch so với tầm giá nhưng chất lượng camera và loa ngoài chưa tốt.</p><p><picture><source srcset=\"https://i1-sohoa.vnecdn.net/2023/11/14/DSCF4520-1699960658.jpg?w=1200&amp;h=0&amp;q=100&amp;dpr=1&amp;fit=crop&amp;s=Az8CLAOOjo-A9LsnPKEw3g 1x, https://i1-sohoa.vnecdn.net/2023/11/14/DSCF4520-1699960658.jpg?w=1200&amp;h=0&amp;q=100&amp;dpr=2&amp;fit=crop&amp;s=NwCcNk2AiOMNDovTGZZcQw 2x\"><img src=\"https://i1-sohoa.vnecdn.net/2023/11/14/DSCF4520-1699960658.jpg?w=1200&amp;h=0&amp;q=100&amp;dpr=1&amp;fit=crop&amp;s=Az8CLAOOjo-A9LsnPKEw3g\" alt=\"\"></picture></p><p>Poco C65 là điện thoại giá rẻ mới nhất từ thương hiệu con của Xiaomi với điểm mạnh truyền thống là cấu hình so với các đối thủ cùng phân khúc. Đây là model rẻ nhất trang bị bộ nhớ 256 GB, RAM 8 GB với giá 3 triệu đồng, gấp đôi các đối thủ. Ngoài ra, máy còn một lựa chọn khác là bộ nhớ 128 GB, RAM 6 GB giá 2,75 triệu đồng.</p><p>Sản phẩm có giá tốt một phần nhờ chiến lược chỉ bán trực tuyến thay vì đưa cả vào hệ thống bán lẻ lớn như các hãng điện thoại thường làm. Đây có thể coi là bản nâng cấp nhẹ của Redmi 12C và có thông số phần cứng, kiểu dáng gần giống Redmi 13C cũng chuẩn bị bán ra tại Việt Nam.</p><p>Sau hơn một năm trầm lắng, phân khúc điện thoại tầm giá 3 triệu đồng sôi động trở lại khi có sự góp mặt của nhiều model trong nửa cuối 2023. Ngoài Samsung Galaxy A14, đa số các model còn lại đều từ các thương hiệu Trung Quốc như Infinix Hot 30, Tecno Spark 10 Pro, Realme C51 hay Oppo A18.</p><p><picture><source srcset=\"https://i1-sohoa.vnecdn.net/2023/11/14/DSCF4581-1699960662.jpg?w=1200&amp;h=0&amp;q=100&amp;dpr=1&amp;fit=crop&amp;s=zsfGOzF4bI7tVuRsQD-7mA 1x, https://i1-sohoa.vnecdn.net/2023/11/14/DSCF4581-1699960662.jpg?w=1200&amp;h=0&amp;q=100&amp;dpr=2&amp;fit=crop&amp;s=CKizsuJzENrv0h73bDspmg 2x\"><img src=\"https://i1-sohoa.vnecdn.net/2023/11/14/DSCF4581-1699960662.jpg?w=1200&amp;h=0&amp;q=100&amp;dpr=1&amp;fit=crop&amp;s=zsfGOzF4bI7tVuRsQD-7mA\" alt=\"\"></picture></p><p>Máy có màn hình lớn 6,74 inch, tấm nền IPS và ưu điểm tần số quét 90 Hz tốt so với mức giá. Tuy nhiên, độ phân giải màn hình chỉ là HD+ (720 x 1.600 pixel) nên độ sắc nét chưa cao, có thể quan sát kỹ răng cưa viền chi tiết bằng mắt thường. Bù lại, màu sắc được cân chỉnh tốt, khá rực rỡ và cho phép chọn các tông màu ấm, lạnh. Độ sáng màn hình chỉ đạt 450 nit (độ sáng điểm 600 nit) nên khá khó sử dụng ngoài trời khi có nắng chiếu trực tiếp, hiển thị bóng.</p><p>C65 cũng chuyển sang thiết kế cạnh vuông vức, đi kèm viền màn hình nhô lên khỏi cạnh máy khiến trải nghiệm cầm không thực sự thoải mái, hơi cấn tay. Do khung bằng nhựa, máy có trọng lượng nhẹ, chỉ 192 gram nên có thể sử dụng lâu ít gây mỏi.</p><p><picture><source srcset=\"https://i1-sohoa.vnecdn.net/2023/11/14/DSCF4545-1699960660.jpg?w=1200&amp;h=0&amp;q=100&amp;dpr=1&amp;fit=crop&amp;s=9X7VsPlnCTZQ5yfDA0C2iQ 1x, https://i1-sohoa.vnecdn.net/2023/11/14/DSCF4545-1699960660.jpg?w=1200&amp;h=0&amp;q=100&amp;dpr=2&amp;fit=crop&amp;s=L1-cfuv129qYTOEOcyHizA 2x\"><img src=\"https://i1-sohoa.vnecdn.net/2023/11/14/DSCF4545-1699960660.jpg?w=1200&amp;h=0&amp;q=100&amp;dpr=1&amp;fit=crop&amp;s=9X7VsPlnCTZQ5yfDA0C2iQ\" alt=\"\"></picture></p><p>Mặt sau được hoàn thiện tốt với bề mặt nhám nhẹ chống bám vân tay gần giống chất lượng gương mờ dù thực tế chỉ bằng nhựa thông thường. Máy có điểm nhấn logo Poco và cụm camera có ống kính lớn giống dòng Redmi 13C.</p><p>Chip xử lý Mediatek MT6769Z Helio G85 cho điểm hiệu năng khá tốt so với tầm giá, khoảng 280.000 điểm với AnTuTu Benchmark. Điểm nhấn của máy nằm ở bộ nhớ với chuẩn tốc độ đọc, ghi eMMC 5.1.</p><p><picture><source srcset=\"https://i1-sohoa.vnecdn.net/2023/11/14/DSCF4538-1699960659.jpg?w=1200&amp;h=0&amp;q=100&amp;dpr=1&amp;fit=crop&amp;s=BNGGtor4r9pL3vYk317VVw 1x, https://i1-sohoa.vnecdn.net/2023/11/14/DSCF4538-1699960659.jpg?w=1200&amp;h=0&amp;q=100&amp;dpr=2&amp;fit=crop&amp;s=pmpCnc2vDghZjGFBGHRNMQ 2x\"><img src=\"https://i1-sohoa.vnecdn.net/2023/11/14/DSCF4538-1699960659.jpg?w=1200&amp;h=0&amp;q=100&amp;dpr=1&amp;fit=crop&amp;s=BNGGtor4r9pL3vYk317VVw\" alt=\"\"></picture></p><p>C65 có độ mỏng ấn tượng 8,1 mm so với mức 8,7-9,4 mm của các đối thủ cùng phân khúc dù sở hữu viên pin 5.000 mAh. Máy cũng có cảm biến vân tay một chạm đặt trên nút nguồn ở cạnh phải. Điện thoại mới của Poco chạy hệ điều hành Android 13 với bộ giao diện MIUI 14 rút gọn. Máy có ba màu để lựa chọn là xanh, đen và tím.</p><p><picture><source srcset=\"https://i1-sohoa.vnecdn.net/2023/11/14/DSCF4537-1699960659.jpg?w=1200&amp;h=0&amp;q=100&amp;dpr=1&amp;fit=crop&amp;s=f7F6gd0RX4ma6MdDFlcYhQ 1x, https://i1-sohoa.vnecdn.net/2023/11/14/DSCF4537-1699960659.jpg?w=1200&amp;h=0&amp;q=100&amp;dpr=2&amp;fit=crop&amp;s=rxGuA0ySu6gghrdiyWmNnA 2x\"><img src=\"https://i1-sohoa.vnecdn.net/2023/11/14/DSCF4537-1699960659.jpg?w=1200&amp;h=0&amp;q=100&amp;dpr=1&amp;fit=crop&amp;s=f7F6gd0RX4ma6MdDFlcYhQ\" alt=\"\"></picture></p><p>C65 vẫn giữ đầy đủ cổng kết nối, bao gồm cả giắc cắm tai nghe 3,5 mm trên đỉnh máy. Cổng USB-C phía dưới chỉ là chuẩn 2.0 và hỗ trợ sạc nhanh tối đa có dây là 18 W (chuẩn PD). Nhược điểm của máy nằm ở hệ thống loa ngoài với một loa bên dưới thay vì stereo. Ngoài ra, âm thanh cho cảm giác hơi rè khi đặt mức chỉnh khoảng trên 60%</p><p><picture><source srcset=\"https://i1-sohoa.vnecdn.net/2023/11/14/DSCF4568-1699960661.jpg?w=1200&amp;h=0&amp;q=100&amp;dpr=1&amp;fit=crop&amp;s=_LywNGOWvi0QRC5JSRtbRg 1x, https://i1-sohoa.vnecdn.net/2023/11/14/DSCF4568-1699960661.jpg?w=1200&amp;h=0&amp;q=100&amp;dpr=2&amp;fit=crop&amp;s=p9RjsUxB1V5s4DyazTd59A 2x\"><img src=\"https://i1-sohoa.vnecdn.net/2023/11/14/DSCF4568-1699960661.jpg?w=1200&amp;h=0&amp;q=100&amp;dpr=1&amp;fit=crop&amp;s=_LywNGOWvi0QRC5JSRtbRg\" alt=\"\"></picture></p><p>Cụm camera phía sau lớn hơn cả các mẫu điện thoại cao cấp gồm một camera chính độ phân giải 50 megapixel, f/1.8, lấy nét PDAF nhưng góc hơi hẹp là 28 mm (tiêu chuẩn thường là 24 mm), một ống kính macro đo độ sâu trường ảnh 2 megapixel và đèn flash LED. Máy có thể quay video độ phân giải Full HD tốc độ 30 hình/giây.</p><p><picture><source srcset=\"https://i1-sohoa.vnecdn.net/2023/11/14/DSCF4593-1699960662.jpg?w=1200&amp;h=0&amp;q=100&amp;dpr=1&amp;fit=crop&amp;s=_smNc-wbUeomg5ss8Ib-VA 1x, https://i1-sohoa.vnecdn.net/2023/11/14/DSCF4593-1699960662.jpg?w=1200&amp;h=0&amp;q=100&amp;dpr=2&amp;fit=crop&amp;s=0yUJqY2v_q-lYyfgL3Xjvw 2x\"><img src=\"https://i1-sohoa.vnecdn.net/2023/11/14/DSCF4593-1699960662.jpg?w=1200&amp;h=0&amp;q=100&amp;dpr=1&amp;fit=crop&amp;s=_smNc-wbUeomg5ss8Ib-VA\" alt=\"\"></picture></p><p>Độ phân giải cao nhưng chất lượng chụp ảnh chưa tương xứng khi không khác biệt so với các đối thủ với thông số kém hơn. Ảnh chụp ổn ở điều kiện ngoài trời, đủ sáng nhưng độ chi tiết giảm nhiều với môi trường ánh sáng yếu. So với model giá rẻ \"hot\" nhất trước đây của Xiaomi là Redmi 12C, Poco C65 nhỉnh hơn ở khả năng cân bằng trắng, xử lý HDR nhưng chất lượng tổng thể không nâng cấp đáng kể.</p><p><picture><source srcset=\"https://i1-sohoa.vnecdn.net/2023/11/14/DSCF4576-1699960661.jpg?w=1200&amp;h=0&amp;q=100&amp;dpr=1&amp;fit=crop&amp;s=E6sWoDe5KPmUjbFHi-kl1Q 1x, https://i1-sohoa.vnecdn.net/2023/11/14/DSCF4576-1699960661.jpg?w=1200&amp;h=0&amp;q=100&amp;dpr=2&amp;fit=crop&amp;s=HtWMJk8AOOYmDv9kcsvo0g 2x\"><img src=\"https://i1-sohoa.vnecdn.net/2023/11/14/DSCF4576-1699960661.jpg?w=1200&amp;h=0&amp;q=100&amp;dpr=1&amp;fit=crop&amp;s=E6sWoDe5KPmUjbFHi-kl1Q\" alt=\"\"></picture></p><p>&nbsp;</p><p>Phụ kiện có bộ sạc, cáp USB-C nhưng không có tai nghe và ốp silicon trong suốt. C65 hỗ trợ sạc nhanh tối đa 18 W nhưng củ sạc đi kèm có công suất chỉ 10 W.</p>', 'https://i1-sohoa.vnecdn.net/2023/11/14/DSCF4520-1699960658.jpg?w=1200&h=0&q=100&dpr=1&fit=crop&s=Az8CLAOOjo-A9LsnPKEw3g', 'poco-c65---dien-thoai-bo-nho-256-gb-gia-3-trieu-dong-6572de0bf08f1', 38, 1, '2023-11-15 20:53:51', '2023-11-15 20:53:51'),
(2, 9, 'Google xác nhận trả tiền tỷ cho Apple để mặc định công cụ tìm kiếm', '<p>Sundar Pichai, CEO Google, thừa nhận hãng chia sẻ cho Apple 36% doanh thu có được từ việc đặt công cụ tìm kiếm mặc định trên trình duyệt Safari.</p><p>Ngày 14/11, trong buổi làm chứng liên quan đến <a href=\"https://vnexpress.net/nha-san-xuat-game-fortnite-kien-apple-google-4146591.html\">vụ kiện</a> giữa Google và Epic Games về vấn đề độc quyền trên Google Play, nhà sản xuất game đứng sau trò chơi <i>Fortnite</i>, một nhân chứng đề cập con số 36% doanh thu từ tìm kiếm thông qua Safari mà Apple được hưởng.</p><p>Luật sư của Epic Games hỏi Pichai điều này có chính xác không. CEO Google đáp: \"Đúng vậy!\".</p><p><picture><source srcset=\"https://i1-sohoa.vnecdn.net/2023/11/15/WIIEYS6NCVKV7B55UWTH4ZVUTY-2708-1700019077.png?w=680&amp;h=0&amp;q=100&amp;dpr=1&amp;fit=crop&amp;s=Mqf_2wSVeutdhFBRweTIyA 1x, https://i1-sohoa.vnecdn.net/2023/11/15/WIIEYS6NCVKV7B55UWTH4ZVUTY-2708-1700019077.png?w=1020&amp;h=0&amp;q=100&amp;dpr=1&amp;fit=crop&amp;s=FT829C6TEaTCcf4P9MQfbg 1.5x, https://i1-sohoa.vnecdn.net/2023/11/15/WIIEYS6NCVKV7B55UWTH4ZVUTY-2708-1700019077.png?w=680&amp;h=0&amp;q=100&amp;dpr=2&amp;fit=crop&amp;s=AfArnaNhcdEf08katKZJ3g 2x\"><img src=\"https://i1-sohoa.vnecdn.net/2023/11/15/WIIEYS6NCVKV7B55UWTH4ZVUTY-2708-1700019077.png?w=680&amp;h=0&amp;q=100&amp;dpr=1&amp;fit=crop&amp;s=Mqf_2wSVeutdhFBRweTIyA\" alt=\"CEO Alphabet Sundar Pichai. Ảnh: Reuters\"></picture></p><p>CEO Alphabet Sundar Pichai. Ảnh: <i>Reuters</i></p><p>Luật sư tiếp tục hỏi Pichai tại sao hãng trả cho Samsung, đối tác phần cứng lớn nhất về Android, số tiền chưa bằng một nửa so với cho Apple. CEO Google nói ông không nắm rõ một cách chắc chắn, nhưng điều này \"có thể\" xảy ra.</p><p>\"Nó giống như việc vận chuyển táo với cam vậy\", Pichai nói. \"Với các giao dịch, đôi khi bạn phải trả tiền khác nhau cho các hãng vận chuyển\".</p><p>Đại diện pháp luật của Epic Games sau đó hỏi Pichai về số tiền chính xác mà họ trả cho Apple. Pichai nói \"hơn 10 tỷ USD\". Luật sư cho rằng ông trả lời không chính xác, con số thực tế phải là 18 tỷ USD.</p><p>Google, Samsung và Apple không đưa ra bình luận.</p><p>Alphabet hiện đối mặt với nhiều cuộc chiến pháp lý liên quan đến hành vi độc quyền công cụ tìm kiếm và kho ứng dụng. Hai vụ kiện với Bộ Tư pháp Mỹ (DOJ) và Epic Games đang diễn ra đồng thời. Hồi tháng 9, trong phiên tòa liên quan đến vụ kiện do Bộ Tư pháp Mỹ là nguyên đơn, các công tố viên cho biết Google nắm 90% thị phần tìm kiếm trực tuyến. Ưu thế đó có được một phần nhờ <a href=\"https://vnexpress.net/chu-de/google-1539\">Google</a> bắt tay với Apple trong thương vụ đã kéo dài 18 năm.</p><p>Một số nguồn tin cho biết Google chi 9,5 tỷ USD vào năm 2018, 11 tỷ USD năm 2020 và 15 tỷ USD năm 2021 để là công cụ tìm kiếm mặc định trên sản phẩm của Apple. Còn theo <a href=\"https://vnexpress.net/apple-co-the-mat-hang-ty-usd-neu-google-thua-kien-4663756.html\">thống kê mới nhất</a> được DOJ đưa ra hồi tháng 10, con số này là 18-20 tỷ USD.</p><p>Theo <i>Washington Post</i>, nếu Google bị chứng minh vi phạm pháp luật trong vụ kiện với DOJ, tòa án có quyền ra lệnh thay đổi điều khoản hoặc hủy bỏ hợp đồng của công ty với Apple. Hiện Liên minh châu Âu cũng đề nghị các thiết bị phải cài đặt \"giao diện lựa chọn\" ngay từ đầu để người dùng truy cập những công cụ tìm kiếm ngoài Google.</p>', 'https://i1-sohoa.vnecdn.net/2023/11/15/WIIEYS6NCVKV7B55UWTH4ZVUTY-2708-1700019077.png?w=680&h=0&q=100&dpr=1&fit=crop&s=Mqf_2wSVeutdhFBRweTIyA', 'google-xac-nhan-tra-tien-ty-cho-apple-de-mac-dinh-cong-cu-tim-kiem-655df3d2882b0', 13, 1, '2023-11-15 20:53:51', '2023-11-15 20:53:51'),
(5, 4, 'Cuộc đua độ sáng màn hình không hồi kết: OnePlus ra mắt smartphone có màn hình sáng 4500 nits cao nhất thế giới', '<p>OnePlus mới đây đã giới thiệu mẫu flagship mới nhất có tên OnePlus 12. Máy có ưu điểm về hiệu năng mạnh mẽ, màn hình độ sáng cao và sạc nhanh 100W, mức giá khởi điểm chỉ từ khoảng hơn 14 triệu đồng.</p><p>&nbsp;</p><p><a href=\"https://genk.mediacdn.vn/139269124445442048/2023/12/7/006ruxyjgy1hkj529x04mj31kw11xauw-1701934879448-170193487962356397422.jpg\"><img src=\"https://genk.mediacdn.vn/thumb_w/640/139269124445442048/2023/12/7/006ruxyjgy1hkj529x04mj31kw11xauw-1701934879448-170193487962356397422.jpg\" alt=\"Cuộc đua độ sáng màn hình không hồi kết: OnePlus ra mắt smartphone có màn hình sáng 4500 nits cao nhất thế giới- Ảnh 1.\"></a></p><p>&nbsp;</p><p>Ngôn ngữ thiết kế của OnePlus 12 khá quen thuộc. Máy có mặt lưng hoàn thiện từ kính, cong 2 cạnh viền, khung viền hoàn thiện từ kim loại. Ở mặt trước, OnePlus 12 trang bị màn hình 6,82 inch LTPO AMOLED với độ phân giải QHD+, tần số quét 1-120Hz. Màn hình này do BOE sản xuất, được quảng cáo là có thể đạt độ sáng lên tới 4500 nits, cao nhất trên thế giới. Trước đó, Redmi K70 series phá vỡ kỷ lục của Xiaomi 14 với màn hình 4000 nits, tuy nhiên danh hiệu smartphone có màn hình sáng nhất giờ đây đã thuộc về OnePlus 12.<br>&nbsp;</p><p>&nbsp;</p><p><a href=\"https://genk.mediacdn.vn/139269124445442048/2023/12/7/006ruxyjgy1hkj529l1z7j31kw11xtii-1701934886444-17019348865981913026044.jpg\"><img src=\"https://genk.mediacdn.vn/thumb_w/640/139269124445442048/2023/12/7/006ruxyjgy1hkj529l1z7j31kw11xtii-1701934886444-17019348865981913026044.jpg\" alt=\"Cuộc đua độ sáng màn hình không hồi kết: OnePlus ra mắt smartphone có màn hình sáng 4500 nits cao nhất thế giới- Ảnh 2.\"></a></p><p>&nbsp;</p><p>Ở mặt lưng, OnePlus 12 trang bị hệt hống 3 camera chính gồm góc rộng 50MP, góc siêu rộng 48MP và tele 3X 64MP. Cụm camera này được tinh chỉnh bởi Hasselblad tương tự như các smartphone OPPO cao cấp.<br>&nbsp;</p><p>&nbsp;</p><p><a href=\"https://genk.mediacdn.vn/139269124445442048/2023/12/7/006ruxyjgy1hkj529z5edj31kw11xhdt-1701934872998-1701934873618866890869.jpg\"><img src=\"https://genk.mediacdn.vn/thumb_w/640/139269124445442048/2023/12/7/006ruxyjgy1hkj529z5edj31kw11xhdt-1701934872998-1701934873618866890869.jpg\" alt=\"Cuộc đua độ sáng màn hình không hồi kết: OnePlus ra mắt smartphone có màn hình sáng 4500 nits cao nhất thế giới- Ảnh 3.\"></a></p><p>&nbsp;</p><p>Về hiệu năng, OnePlus 12 trang bị chip Snapdragon 8 Gen 3, máy có RAM lên tới 24GB, bộ nhớ lưu trữ lên tới 1TB. Viên pin của máy có dung lượng 5400mAh, hỗ trợ sạc nhanh 100W có dây và 50W không dây. Máy chạy trên nền tảng ColorOS 14.0 dựa trên Android 14.<br>&nbsp;</p><p>&nbsp;</p><p><a href=\"https://genk.mediacdn.vn/139269124445442048/2023/12/7/006ruxyjgy1hkj529kd2tj31kw11xai2-1701934902816-17019349029551998457206.jpg\"><img src=\"https://genk.mediacdn.vn/thumb_w/640/139269124445442048/2023/12/7/006ruxyjgy1hkj529kd2tj31kw11xai2-1701934902816-17019349029551998457206.jpg\" alt=\"Cuộc đua độ sáng màn hình không hồi kết: OnePlus ra mắt smartphone có màn hình sáng 4500 nits cao nhất thế giới- Ảnh 4.\"></a></p><p>&nbsp;</p><p>Về giá bán, OnePlus 12 lên kệ tại thị trường Trung Quốc với giá khởi điểm từ 4299 tệ, tương đương khoảng 14,6 triệu đồng. Phiên bản cao cấp nhất 24GB/1TB có giá 5799 tệ, tương đương 19,8 triệu đồng.</p>', 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702026567/uploads_WEB2041_Ecommerce/php16F5_fdtjcv.webp', 'cuoc-dua-do-sang-man-hinh-khong-hoi-ket-oneplus-ra-mat-smartphone-co-man-hinh-sang-4500-nits-cao-nhat-the-gioi-6572dd4875adf', 7, 1, '2023-12-08 16:09:30', '2023-12-08 16:09:30'),
(6, 4, 'Thay đổi trong thiết kế của Galaxy S24 Ultra', '<p>Smartphone cao cấp nhất dòng Galaxy S24 được cho là sẽ mỏng hơn, khay cắm bút S Pen, loa ngoài và nút bấm được thiết kế lại.</p><p>Trang công nghệ <i>PhoneArena </i>đăng một số hình ảnh nguyên mẫu của <a href=\"https://vnexpress.net/chu-de/samsung-galaxy-s24-ultra-6858\">Galaxy S24 Ultra</a> và so sánh với S23 Ultra hiện tại. Hai model có thiết kế giống nhau, nhưng Samsung đã tinh chỉnh nhiều chi tiết để tạo ra sự khác biệt, cải thiện trải nghiệm của người dùng.</p><p>Điểm cải tiến đầu tiên là bút S Pen trên S24 Ultra có phần đuôi phẳng, khi gắn vào sẽ ngang bằng với đế máy thay vì lồi lên như ở S23 Ultra. Nhờ đó khi sử dụng, phần tay để đỡ máy sẽ không bị còn bị cấn.</p><p><picture><source srcset=\"https://i1-sohoa.vnecdn.net/2023/12/07/S24-Ultra-vs-S23-Ultra-leak-jp-1133-9558-1701962234.jpg?w=680&amp;h=0&amp;q=100&amp;dpr=1&amp;fit=crop&amp;s=BPinmllLeswNh04OgUIIRg 1x, https://i1-sohoa.vnecdn.net/2023/12/07/S24-Ultra-vs-S23-Ultra-leak-jp-1133-9558-1701962234.jpg?w=1020&amp;h=0&amp;q=100&amp;dpr=1&amp;fit=crop&amp;s=1aY20Y2Ku8LHgUQmVWkXVw 1.5x, https://i1-sohoa.vnecdn.net/2023/12/07/S24-Ultra-vs-S23-Ultra-leak-jp-1133-9558-1701962234.jpg?w=680&amp;h=0&amp;q=100&amp;dpr=2&amp;fit=crop&amp;s=MGQc7EXVcFd3pExgAHYvIQ 2x\"><img src=\"https://i1-sohoa.vnecdn.net/2023/12/07/S24-Ultra-vs-S23-Ultra-leak-jp-1133-9558-1701962234.jpg?w=680&amp;h=0&amp;q=100&amp;dpr=1&amp;fit=crop&amp;s=BPinmllLeswNh04OgUIIRg\" alt=\"Samsung Galaxy S23 Ultra (màu đen) và Galaxy S24 Ultra. Ảnh: PhoneArena\"></picture></p><p>Galaxy S23 Ultra (màu đen) và nguyên mẫy được cho là Galaxy S24 Ultra. Ảnh: <i>PhoneArena</i></p><p>Loa ngoài cũng được điều chỉnh, không còn thiết kế khoét nhiều lỗ mà chuyển thành đường cắt nhỏ gọn và đẹp mắt. Cổng USB-C và khay cắm sim vẫn giữ nguyên như trước.</p><p>Khung viền của S24 Ultra dày và ít bo cong hơn, nhưng độ dày tổng thể lại giảm từ 8,9 xuống 8,6 mm do thiết bị mới sử dụng màn hình phẳng. Hai nút bấm cứng là nút nguồn và âm lượng cũng có kích thước lớn hơn thế hệ trước. Trong khi đó, pin vẫn duy trì dung lượng 5.000 mAh.</p><p>Khi nhìn qua ảnh khó xác định vật liệu khung sườn, nhưng theo \"chuyên gia tin đồn\" Ice Universe, Galaxy S24 Ultra chắc chắn được trang bị khung bằng hợp kim titanium với độ bền cao hơn và tạo cảm giác cầm mượt hơn.</p><p><picture><source srcset=\"https://i1-sohoa.vnecdn.net/2023/12/07/S24-Ultra-vs-S23-Ultra-leak-2-1948-4760-1701962234.jpg?w=680&amp;h=0&amp;q=100&amp;dpr=1&amp;fit=crop&amp;s=kaLASnY9dQ6_w4WLP7rDfg 1x, https://i1-sohoa.vnecdn.net/2023/12/07/S24-Ultra-vs-S23-Ultra-leak-2-1948-4760-1701962234.jpg?w=1020&amp;h=0&amp;q=100&amp;dpr=1&amp;fit=crop&amp;s=zd6kHvKfBRkHzmO4p4U3Lg 1.5x, https://i1-sohoa.vnecdn.net/2023/12/07/S24-Ultra-vs-S23-Ultra-leak-2-1948-4760-1701962234.jpg?w=680&amp;h=0&amp;q=100&amp;dpr=2&amp;fit=crop&amp;s=SI5-LMtX57xI8--UnIQ2_A 2x\"><img src=\"https://i1-sohoa.vnecdn.net/2023/12/07/S24-Ultra-vs-S23-Ultra-leak-2-1948-4760-1701962234.jpg?w=680&amp;h=0&amp;q=100&amp;dpr=1&amp;fit=crop&amp;s=kaLASnY9dQ6_w4WLP7rDfg\" alt=\"Samsung Galaxy S23 Ultra (màu đen) và Galaxy S24 Ultra. Ảnh: PhoneArena\"></picture></p><p>Galaxy S23 Ultra (đen) và Galaxy S24 Ultra. Ảnh: <i>PhoneArena</i></p><p>Về cấu hình, Galaxy S24 Ultra sẽ sử dụng chip xử lý mới nhất của Qualcomm là Snapdragon 8 Gen 3, còn điểm nâng cấp nổi bật trên hệ thống camera sau là ống kính tiềm vọng 50 megapixel với khả năng zoom quang 5x, thay cho ống tiềm vọng 10 megapixel hỗ trợ zoom quang 10x trên S23 Ultra.</p><p>Samsung dự kiến công dòng <a href=\"https://vnexpress.net/chu-de/samsung-galaxy-s24-6857\">Galaxy S24</a> với ba phiên bản S24, S24+ và S24 Ultra vào ngày 17/1 tại Mỹ.</p>', 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702026628/uploads_WEB2041_Ecommerce/php703_ezyvzj.jpg', 'thay-doi-trong-thiet-ke-cua-galaxy-s24-ultra-6572dd85e5979', 9, 1, '2023-12-08 16:10:31', '2023-12-08 16:10:31');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `order_code` varchar(50) NOT NULL,
  `user_id` int(11) NOT NULL,
  `fullname` varchar(50) NOT NULL,
  `phone` varchar(12) NOT NULL,
  `address` varchar(255) NOT NULL,
  `note` varchar(255) NOT NULL,
  `order_date` datetime NOT NULL DEFAULT current_timestamp(),
  `order_status_id` int(11) NOT NULL DEFAULT 1,
  `total_money` int(11) NOT NULL,
  `coupon_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `order_code`, `user_id`, `fullname`, `phone`, `address`, `note`, `order_date`, `order_status_id`, `total_money`, `coupon_id`) VALUES
(21, 'AJbF81715216038', 35, 'Nguyễn Thành Trung', '0989275330', 'Phú Thanh , Tân Phú , Đồng Nai', 'Đóng gói kỹ', '2024-05-09 07:53:58', 4, 25980000, 0);

-- --------------------------------------------------------

--
-- Table structure for table `order_item`
--

CREATE TABLE `order_item` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_variant_id` int(11) NOT NULL,
  `price` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `total_money` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `order_item`
--

INSERT INTO `order_item` (`id`, `order_id`, `product_variant_id`, `price`, `quantity`, `total_money`) VALUES
(45, 21, 72, 7990000, 1, 7990000),
(46, 21, 67, 17990000, 1, 17990000);

-- --------------------------------------------------------

--
-- Table structure for table `order_status`
--

CREATE TABLE `order_status` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `description` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `order_status`
--

INSERT INTO `order_status` (`id`, `name`, `description`) VALUES
(1, 'Chờ xác nhận', 'Chờ xác nhận từ người bán'),
(2, 'Đang chuẩn bị', 'Chuẩn bị giao hàng'),
(3, 'Đang giao hàng', 'Đang giao hàng'),
(4, 'Đã giao hàng', 'Giao hàng hoàn tất'),
(5, 'Đã huỷ', 'Huỷ giao hàng');

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

CREATE TABLE `payment` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `payment_method_id` int(11) NOT NULL,
  `payment_transaction_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `payment`
--

INSERT INTO `payment` (`id`, `order_id`, `payment_method_id`, `payment_transaction_id`) VALUES
(1, 1, 1, 0),
(2, 2, 2, 1),
(3, 3, 1, 0),
(4, 4, 2, 2),
(5, 5, 1, 0),
(6, 6, 1, 0),
(7, 7, 2, 3),
(8, 8, 3, 4),
(9, 9, 3, 5),
(10, 10, 1, 0),
(11, 11, 2, 6),
(12, 12, 1, 0),
(13, 13, 1, 0),
(14, 14, 3, 7),
(15, 15, 1, 0),
(16, 16, 2, 8),
(17, 17, 1, 0),
(18, 18, 2, 9),
(19, 19, 1, 0),
(20, 20, 2, 10),
(21, 21, 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `payment_method`
--

CREATE TABLE `payment_method` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `display_name` varchar(50) NOT NULL,
  `description` varchar(255) NOT NULL,
  `thumb` varchar(255) NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `payment_method`
--

INSERT INTO `payment_method` (`id`, `name`, `display_name`, `description`, `thumb`, `status`) VALUES
(1, 'cash_on_delivery', 'Thanh toán khi nhận hàng', 'Thanh toán bằng tiền mặt khi giao hàng.', 'https://phuhungthinh.com/wp-content/uploads/2022/08/thanh-toan.png', 1),
(2, 'vnpay', 'VNPAY', 'Thanh toán qua VNPAY, bạn có thể thanh toán bằng thẻ tín dụng nếu bạn không có tài khoản VNPAY.', 'https://vnpay.vn/s1/statics.vnpay.vn/2023/6/0oxhzjmxbksr1686814746087.png', 1),
(3, 'momo', 'MOMO', 'Thanh toán qua MOMO, bạn có thể thanh toán bằng thẻ tín dụng nếu bạn không có tài khoản MOMO.', 'https://developers.momo.vn/v3/assets/images/icon-52bd5808cecdb1970e1aeec3c31a3ee1.png', 1),
(4, 'onepay', 'ONEPAY', 'Thanh toán qua ONEPAY, bạn có thể thanh toán bằng thẻ tín dụng nếu bạn không có tài khoản ONEPAY.', 'https://play-lh.googleusercontent.com/mvedVCbQg6ADKUYYraVLOlmOfOy2Rz66kEPvbmxt5xZ2TTa90Go9jBD2dJrwWmEo5g8', 0),
(6, 'thu nghiem', 'Thử nghiệm', 'ưdwdwdwdw', 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700730034/uploads_WEB2041_Ecommerce/php2420_ww14or.png', 0);

-- --------------------------------------------------------

--
-- Table structure for table `payment_transactions`
--

CREATE TABLE `payment_transactions` (
  `id` int(11) NOT NULL,
  `bankCode` varchar(50) NOT NULL,
  `bankTranNo` varchar(50) NOT NULL,
  `cardType` varchar(50) NOT NULL,
  `payDate` bigint(20) NOT NULL,
  `transactionNo` varchar(50) NOT NULL,
  `secureHash` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `payment_transactions`
--

INSERT INTO `payment_transactions` (`id`, `bankCode`, `bankTranNo`, `cardType`, `payDate`, `transactionNo`, `secureHash`) VALUES
(1, 'NCB', 'VNP14190170', 'ATM', 2147483647, '14190170', '46354236749fe0d42ce472b676e9e7fef15c4066baf4cce52a678afae085bb1f4f1875273bdf637195df90700b8e1950254dd8ff1b3a831c023192e449d28d46'),
(2, 'NCB', 'VNP14195094', 'ATM', 2147483647, '14195094', '2589e637f110a2b0b34797ac488a8e21ada7c658e3cb65ede570121367a849c26885246f3e2365fcf0b58c5dc93242fe7d4d03b361dbaacaafe7e5ec01a6bc9b'),
(3, 'NCB', 'VNP14200362', 'ATM', 2147483647, '14200362', 'fc0bae76b46bed13909d170f23f384e87686656a435b6f42686ff91b0ebb3f33fe92e5f54420f3df236dd12fc92070b4637933f0c05dfcee407edb72710c0ece'),
(4, 'SML', '3135486376', 'napas', 2147483647, '3135486376', 'd31b283780b9a651118939cfc1f7f4f1972609388fe084686ea077c5a1a00ef6'),
(5, 'SML', '3135486464', 'napas', 1700968410, '3135486464', '3634134f31e7d9f8fc69cdd3c28aabdd7413b6db2c61afb3c1a928a492985322'),
(6, 'NCB', 'VNP14214760', 'ATM', 20231201202350, '14214760', '4036f8ba7a0653bad86325fa58140be84e7069b119cd7728fb7553281017552155222d45a775894bce8368a2731d32c7a02bc343347ea85fa302b0345653bf32'),
(7, 'SML', '3105810206', 'napas', 1701745266, '3105810206', 'c5dfd56ee6194ed72dd4b955559ad1fc8b8a70862055294aed34fac9c15563b2'),
(8, 'NCB', 'VNP14229434', 'ATM', 20231208215739, '14229434', '9dfb04c4b18e779a21c79dc2100ab5166045499dcf53fb73b67d90d0201b82be0ec61108469ab87d9484d8dee819e6114e593afe0f3f45840b75cc8bbc1a6c27'),
(9, 'NCB', 'VNP14230340', 'ATM', 20231209102740, '14230340', '6e5ea93201b2804a5d2ecf0518a5e29aed7813d63c457b09225231f57f61d50c2f3c14aae99eeab2fc76e36f15a4b73c3a4a9e6a9a6e748e237cc95b3ff5cbfa'),
(10, 'NCB', 'VNP14257261', 'ATM', 20231222205146, '14257261', 'ab85cc90de41da6538c60631961b96872234c5c22d24c867f6f592a9da0d89dfd339e7e2458904988f0738b9f905004ad37a5d0fa440442db781c1eb82db9981');

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `id` int(11) NOT NULL,
  `title` varchar(500) NOT NULL,
  `brand_id` int(11) NOT NULL,
  `price` int(11) NOT NULL,
  `discount` smallint(6) NOT NULL DEFAULT 0,
  `isVariant` tinyint(4) NOT NULL DEFAULT 0,
  `sold` int(11) NOT NULL DEFAULT 0,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `thumb` text NOT NULL,
  `totalRatings` float NOT NULL DEFAULT 0,
  `totalUserRatings` mediumint(9) NOT NULL DEFAULT 0,
  `short_description` text NOT NULL,
  `description` text NOT NULL,
  `cate_id` int(11) NOT NULL,
  `slug` text NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 0,
  `view` mediumint(9) NOT NULL,
  `create_at` datetime NOT NULL DEFAULT current_timestamp(),
  `update_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`id`, `title`, `brand_id`, `price`, `discount`, `isVariant`, `sold`, `quantity`, `thumb`, `totalRatings`, `totalUserRatings`, `short_description`, `description`, `cate_id`, `slug`, `status`, `view`, `create_at`, `update_at`) VALUES
(91, 'Laptop HP 15s fq5229TU i3 1215U/8GB/512GB/Win11 (8U237PA) ', 22, 13690000, 0, 1, 2, 34, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700559865/uploads_WEB2041_Ecommerce/php3051_xxm7eq.png', 0, 0, '<p>Laptop HP cơ bản được hoàn thiện với gam màu bạc trung tính, vỏ nhựa cứng cáp cùng kiểu dáng hiện đại để bạn có thể mang theo làm việc ở bất cứ đâu. Với khối lượng 1.69 kg, laptop dễ dàng nằm gọn trong balo cho bạn mang theo đến trường học, cơ quan hay quán coffee.</p>', '<h3>Với một mức giá thành lý tưởng, bạn đã có thể sở hữu cho mình một mẫu <a href=\"https://www.thegioididong.com/laptop?g=hoc-tap-van-phong\">laptop học tập - văn phòng</a> có hiệu năng ổn định, ngoại hình thanh lịch cùng các tính năng hiện đại. <a href=\"https://www.thegioididong.com/laptop/hp-15s-fq5229tu-i3-8u237pa\">Laptop&nbsp;HP 15s fq5229TU i3 1215U&nbsp;(8U237PA)</a> chắc chắn sẽ đáp ứng đầy đủ nhu cầu làm việc, học tập và giải trí thường ngày của sinh viên cũng như người đi làm.</h3><p>• <a href=\"https://www.thegioididong.com/laptop-hp-compaq\">Laptop HP</a> sử dụng bộ vi xử lý&nbsp;<strong>Intel Core i3 1215U</strong> kết hợp cùng hiệu suất xử lý nâng cao của card tích hợp <strong>Intel UHD Graphics </strong>cho phép người dùng khả năng xử lý công việc trơn tru trên Word, Excel, PowerPoint,... cũng như giải trí, xem phim lướt web và chơi các tựa game nhẹ.</p><p>• Với bộ nhớ <strong>RAM 8 GB </strong>có hỗ trợ nâng cấp tối đa <strong>16 GB</strong>, bạn có thể mở cùng lúc nhiều tab công việc, chuyển qua lại giữa nhiều tác vụ hay vừa làm việc vừa nghe nhạc mà không bị hiện tượng đơ máy gây khó chịu. Hơn nữa, ổ cứng <strong>SSD 512 GB</strong> <strong>NVMe PCIe</strong> giúp tăng tốc độ khởi động hệ thống lên đáng kể, cũng như đem lại không gian lưu trữ thoải mái cho nhiều tệp tin.</p><p>• Màn hình <a href=\"https://www.thegioididong.com/laptop\">laptop </a>kích thước <strong>15.6 inch</strong> có độ phân giải&nbsp;<strong>Full HD (1920 x 1080) </strong>cho bạn tha hồ trải nghiệm nội dung với khung hình lớn, hình ảnh rõ nét và chi tiết cho làm việc và xem phim thú vị. Ngoài ra, công nghệ chống chói<strong> Anti Glare</strong> làm hạn chế đáng kể tình trạng bóng gương trên màn hình khi người dùng làm việc ngoài trời hay dưới ánh sáng mạnh.</p><p>• Hệ thống <strong>loa kép</strong> cho chất âm to rõ, sống động, phục vụ trọn vẹn cho trải nghiệm xem phim, nghe nhạc và làm việc.</p><p>• <a href=\"https://www.thegioididong.com/laptop-hp-compaq-co-ban\">Laptop HP cơ bản</a> được hoàn thiện với gam <strong>màu bạc </strong>trung tính, <strong>vỏ nhựa </strong>cứng cáp cùng kiểu dáng hiện đại để bạn có thể mang theo làm việc ở bất cứ đâu. Với khối lượng&nbsp;<strong>1.69 kg</strong>, laptop dễ dàng nằm gọn trong balo cho bạn mang theo đến trường học, cơ quan hay quán coffee.</p><p>• Đầy đủ các cổng kết nối thông dụng dọc hai bên máy như: USB Type-C (chỉ hỗ trợ truyền dữ liệu), Jack tai nghe 3.5 mm, USB Type-A, HDMI và khe SD để thực hiện kết nối nhanh chóng khi cần thiết.</p>', 10, 'laptop-hp-15s-fq5229tu-i3-1215u8gb512gbwin11-8u237pa-655df3daf079c', 1, 18, '2023-11-21 16:44:18', '2023-11-21 16:44:18'),
(97, 'HP ProOne 440 G9 AIO i5 12500T/8GB/512GB/23.8\"F/Touch/Bàn phím/Chuột/Win11 (6M3X9PA)', 22, 22990000, 0, 1, 0, 23, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1701429729/uploads_WEB2041_Ecommerce/phpBBC9_mdzupp.jpg', 0, 0, '<p>Công nghệ <strong>Wi-Fi 6</strong> mang lại tốc độ truyền tải nhanh hơn, độ ổn định tốt hơn và độ bảo mật cao hơn so với các chuẩn Wi-Fi trước đó, trong khi <strong>Bluetooth 5.3</strong> cho phép kết nối không dây với các thiết bị ngoại vi như tai nghe, loa, chuột, bàn phím,... một cách dễ dàng, nhanh chóng.</p>', '<h3>Với thiết kế đẹp mắt và tính năng tiện ích, <a href=\"https://www.thegioididong.com/may-tinh-de-ban/hp-proone-440-g9-aio-i5-6m3x9pa\">máy tính để bàn HP ProOne 440 G9 AIO i5 12500T (6M3X9PA)</a> sẽ giúp người dùng thực hiện công việc một cách dễ dàng và hiệu quả, một sự lựa chọn hoàn hảo cho các bạn học sinh, sinh viên và nhân viên văn phòng.</h3><p>• <a href=\"https://www.thegioididong.com/may-tinh-de-ban-hp\">Máy tính để bàn HP</a> được trang bị bộ vi xử lý <strong>Intel Core i5 12500T</strong> thế hệ 12 với tốc độ xung nhịp tối đa lên đến <strong>4.40 GHz</strong> nhờ <strong>Turbo Boost</strong>, giúp máy tính có khả năng thực hiện mượt mà các tác vụ văn phòng và học tập trên các phần mềm như Word, Excel, PowerPoint. Bên cạnh đó máy cũng có thể vận hành các hoạt động giải trí như xem phim, lướt web với tốc độ nhanh và ổn định.</p><p>• Card tích hợp <strong>Intel UHD Graphics 770</strong>&nbsp;cho phép máy tính có khả năng xử lý tốt các tác vụ đồ họa cơ bản trên những phần mềm như Photoshop, AI, Canva,... Ngoài ra, card đồ họa này cũng cho phép người dùng chơi một số tựa game phổ biến ở mức cấu hình trung bình một cách mượt mà.</p><p>• Bộ nhớ <strong>RAM 8 GB</strong> chuẩn <strong>DDR4</strong> với khả năng nâng cấp lên đến <strong>64 GB</strong>, cho phép người dùng làm việc và giải trí trên máy tính một cách hiệu quả và không bị gián đoạn. Bên cạnh đó, ổ cứng <strong>SSD 512 GB</strong> giúp thời gian ghi đọc dữ liệu trở nên nhanh chóng và tăng tốc độ khởi động hệ thống.</p><p>• Nhờ màn hình rộng <strong>23.8 inch</strong> độ phân giải <strong>Full HD</strong>, người dùng có thể tận hưởng trải nghiệm giải trí tuyệt vời với các tác vụ như phim, video, chơi game. Đồng thời, công nghệ <strong>Anti Glare</strong> giúp giảm thiểu tình trạng chói sáng, đảm bảo sức khỏe cho đôi mắt của người dùng.</p><p>• <a href=\"https://www.thegioididong.com/may-tinh-de-ban-aio\">Máy tính để bàn All in one</a> của HP còn được trang bị <strong>camera 5 MP</strong>, cho phép người dùng dễ dàng tham gia các cuộc họp trực tuyến, gọi điện thoại video hay các hoạt động làm việc, học tập từ xa một cách thuận tiện và nhanh chóng.</p><p>• Công nghệ <strong>Wi-Fi 6</strong> mang lại tốc độ truyền tải nhanh hơn, độ ổn định tốt hơn và độ bảo mật cao hơn so với các chuẩn Wi-Fi trước đó, trong khi <strong>Bluetooth 5.3</strong> cho phép kết nối không dây với các thiết bị ngoại vi như tai nghe, loa, chuột, bàn phím,... một cách dễ dàng, nhanh chóng.</p><p>• <a href=\"https://www.thegioididong.com/may-tinh-de-ban\">Máy tính để bàn</a> có thiết kế đẹp mắt với các đường nét hiện đại, tông <strong>màu đen</strong> thanh lịch, phù hợp với nhiều không gian khác nhau,&nbsp;giúp bạn tập trung vào công việc và học tập một cách hiệu quả.</p><p>• Thiết bị được trang bị đầy đủ các cổng giao tiếp như: LAN, HDMI, SuperSpeed USB Type-A, SuperSpeed USB Type-C,... để bạn dễ dàng kết nối với nhiều thiết bị ngoại vi khác nhau, tối ưu hóa trải nghiệm sử dụng.</p>', 30, 'hp-proone-440-g9-aio-i5-12500t8gb512gb238ftouchban-phimchuotwin11-6m3x9pa-6569c1ddca747', 1, 12, '2023-12-01 18:22:08', '2023-12-01 18:22:08'),
(107, 'Laptop Lenovo IdeaPad Slim 5 Light 14ABR8 R5 7530U/16GB/512GB/Win11 (82XS002KVN)', 21, 17990000, 0, 1, 1, 228, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702024756/uploads_WEB2041_Ecommerce/php7637_ynotpu.jpg', 0, 0, '<p>Tổng thể, Lenovo IdeaPad Slim 5 Light 14ABR8 R5 7530U (82XS002KVN) là một chiếc laptop tầm trung với nhiều trang bị tốt như màn hình Full HD, bộ vi xử lý mạnh mẽ, RAM và ổ cứng nhanh. Máy phù hợp cho đối tượng người dùng văn phòng, học sinh và sinh viên, cần một chiếc laptop để xử lý công việc, xem phim, lướt web và chơi game nhẹ.</p>', '<h3><a href=\"https://www.thegioididong.com/laptop/lenovo-ideapad-slim-5-light-14abr8-r5-82xs002kvn\">Laptop&nbsp;Lenovo IdeaPad Slim 5 Light 14ABR8 R5 (82XS002KVN)</a> -&nbsp;mẫu <a href=\"https://www.thegioididong.com/laptop?g=hoc-tap-van-phong\">laptop học tập - văn phòng</a> mới nhất của Lenovo với thiết kế mỏng nhẹ và tính năng hữu ích, đáp ứng tốt nhu cầu sử dụng thông thường như làm việc văn phòng, học tập, giải trí, xem phim, lướt web, chơi game nhẹ và xử lý đồ họa cơ bản.</h3><h3>Cân hoàn hảo mọi tác vụ học tập, văn phòng</h3><p><a href=\"https://www.thegioididong.com/laptop-lenovo-ideapad\">Laptop Lenovo IdeaPad</a> được trang bị bộ vi xử lý <strong>AMD Ryzen 5 7530U</strong> với cấu trúc <strong>6&nbsp;nhân</strong> và <strong>12 luồng</strong>, hoạt động ở tốc độ xung nhịp cơ bản <strong>2.00 GHz</strong> và tốc độ xung nhịp tối đa lên đến <strong>4.5 GHz</strong>. Với <strong>7248 điểm đa nhân</strong> và <strong>1403 điểm đơn nhân</strong> mình đo được bằng công cụ Cinebench R23,&nbsp;CPU đủ mạnh để xử lý các tác vụ hàng ngày như lướt web, soạn thảo văn bản và giải trí cơ bản, thậm chí bạn còn có thể chơi một số tựa game nhẹ hoặc thực hiện những công việc như chỉnh sửa video hoặc thiết kế đồ họa ở mức độ trung bình.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/305673/lenovo-ideapad-slim-5-light-14abr8-r5-82xs002kvn-250423-032554.jpg\" alt=\"Laptop Lenovo IdeaPad Slim 5 Light 14ABR8 R5 7530U (82XS002KVN) - Lướt web\"></figure><p>Card đồ họa tích hợp <strong>AMD Radeon Graphics</strong>&nbsp;vẫn có thể đáp ứng nhu cầu sử dụng đồ họa cơ bản, chẳng hạn như xem video, xem phim hoặc chỉnh sửa hình ảnh đơn giản trên các ứng dụng như Photoshop, Canva,...</p><p>Với <strong>RAM 16 GB DDR4</strong>, IdeaPad Slim 5 Light đảm bảo khả năng vận hành mượt mà đa ứng dụng và tác vụ cùng lúc, bạn có thể mở hàng loạt tab Chrome, chạy thêm Spotify để nghe nhạc, mở Photoshop để chỉnh sửa hình ảnh mà không lo bị giật lag. Tuy nhiên, thiết bị không hỗ trợ nâng cấp bởi RAM được tích hợp sẵn vào bo mạch chủ và không thể tháo rời được. Đây cũng là điều dễ hiểu bởi&nbsp;máy có thiết kế mỏng nhẹ, hơn nữa mức RAM 16 GB cũng hoàn toàn có thể đáp ứng cho nhu cầu sử dụng của đối tượng người dùng là học sinh, sinh viên và nhân viên văn phòng kể cả về lâu về dài.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/305673/lenovo-ideapad-slim-5-light-14abr8-r5-82xs002kvn-250423-032556.jpg\" alt=\"Laptop Lenovo IdeaPad Slim 5 Light 14ABR8 R5 7530U (82XS002KVN) - Làm việc văn phòng\"></figure><p>Lenovo IdeaPad Slim 5 Light được trang bị ổ cứng <strong>SSD&nbsp;NVMe PCIe Gen 4.0</strong> với&nbsp;tốc độ đọc, ghi dữ liệu nhanh hơn đáng kể so với thế hệ tiền nhiệm, từ đó&nbsp;giúp cho việc khởi động hệ thống và các ứng dụng diễn ra nhanh hơn, đồng thời cải thiện hiệu suất khi sử dụng máy. Dung lượng <strong>512 GB</strong> đáp ứng tốt nhu cầu lưu trữ với các tác vụ học tập, văn phòng vốn chỉ lưu những file tài liệu đơn giản, không tốn quá nhiều không gian. Tuy nhiên nếu bạn thường làm việc với các file đồ họa hay chỉnh sửa video thì vẫn nên cân nhắc sắm thêm một thiết bị lưu trữ bên ngoài.</p><p>Theo thông tin chính thức mà mình tìm hiểu được từ Lenovo, IdeaPad Slim 5 Light được trang bị hệ thống tản nhiệt nâng cao với <strong>2 quạt làm mát</strong> và <strong>2 ống dẫn nhiệt</strong> bố trí ở phía trên và dưới bo mạch chủ để giúp máy tản nhiệt tốt hơn. Trong quá trình trải nghiệm, cá nhân mình đánh giá&nbsp;hệ thống tản nhiệt của thiết bị hoạt động tốt khi sử dụng thông thường, máy không bị quá nóng và quạt cũng không gây ra tiếng ồn. Tất nhiên đối với một chiếc máy mỏng nhẹ, khi chạy các tác vụ đòi hỏi nhiều tài nguyên như làm việc với đồ họa hay chơi game thì máy tỏa nhiệt khá cao và quạt cũng kêu ồn hơn.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/305673/lenovo-ideapad-slim-5-light-14abr8-r5-82xs002kvn-250423-032541.jpg\" alt=\"Laptop Lenovo IdeaPad Slim 5 Light 14ABR8 R5 7530U (82XS002KVN) - Tản nhiệt\"></figure><h3>Không gian hiển thị sắc nét giúp nâng cao trải nghiệm giải trí</h3><p>Lenovo IdeaPad Slim 5 Light được trang bị màn hình <strong>14 inch</strong>, độ phân giải <strong>Full HD (1920 x 1080)</strong> với tấm nền <strong>IPS</strong> giúp đem lại góc nhìn rộng và màu sắc trung thực. Ngoài ra, màn hình còn hỗ trợ công nghệ chống chói&nbsp;<strong>Anti Glare</strong> và có độ sáng cao lên đến <strong>300 nits</strong>,&nbsp;giảm thiểu ánh sáng phản chiếu từ môi trường xung quanh khi mình sử dụng máy ở những nơi có cường độ ánh sáng cao như quán cà phê hay văn phòng gần cửa sổ.</p><p>Với thông số màu đạt chuẩn <strong>100% sRGB</strong>, màn hình của IdeaPad Slim 5 Light có khả năng hiển thị màu sắc chính xác hơn, đặc biệt là các gam màu đậm như đỏ, xanh lá cây và xanh dương, thích hợp cho các tác vụ liên quan đến đồ họa, thiết kế và xử lý hình ảnh bán chuyên nghiệp trên các phần mềm nhà Adobe.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/305673/lenovo-ideapad-slim-5-light-14abr8-r5-82xs002kvn-250423-032557.jpg\" alt=\"Laptop Lenovo IdeaPad Slim 5 Light 14ABR8 R5 7530U (82XS002KVN) - Làm đồ họa\"></figure><p><a href=\"https://www.thegioididong.com/laptop-lenovo\">Laptop Lenovo</a> được trang bị&nbsp;công nghệ <strong>Dolby Audio</strong>&nbsp;giúp cải thiện chất lượng âm thanh và tăng cường trải nghiệm nghe nhạc cũng như xem phim. Ứng dụng Dolby Audio cài sẵn trên máy cung cấp các tính năng tùy chỉnh âm thanh để bạn điều chỉnh âm lượng và âm trầm sao cho phù hợp với sở thích, nhu cầu sử dụng của riêng mình.</p><p>IdeaPad Slim 5 Light sở hữu pin Lithium-ion có dung lượng <strong>47 Wh</strong>, tương đương với thời lượng sử dụng trung bình khoảng <strong>7 - 9 giờ</strong> khi mình chạy các tác vụ thông thường như lướt web, xem phim và làm việc văn phòng. Thời lượng pin phụ thuộc vào nhiều yếu tố như độ sáng màn hình, tần suất sử dụng các thiết bị ngoại vi và ứng dụng đang chạy trên máy, do đó có thể khác nhau đối với mỗi người dùng.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/305673/lenovo-ideapad-slim-5-light-14abr8-r5-82xs002kvn-250423-032548.jpg\" alt=\"Laptop Lenovo IdeaPad Slim 5 Light 14ABR8 R5 7530U (82XS002KVN) - Thường gian sử dụng\"></figure><h3>Ngoại hình sang trọng, bền bỉ</h3><p>Khung vỏ máy được làm bằng <strong>hợp kim nhôm</strong> cao cấp, tạo nên vẻ ngoài sang trọng và đẳng cấp. Bề mặt nhôm phủ một lớp sơn mờ mang đến cảm giác chắc chắn khi chạm và sờ vào, đồng thời cũng tăng độ bền bỉ trong quá trình sử dụng. <strong>Nắp lưng của máy bằng nhựa</strong> được thiết kế dạng nhám giúp tránh trầy xước và tăng độ bám khi cầm nắm.&nbsp;</p><p>Đúng như tên gọi, Lenovo IdeaPad Slim 5 Light có khối lượng nhẹ chỉ <strong>1.17 kg</strong>, đây cũng là một trong những mẫu laptop nhẹ nhất trong phân khúc. Thiết kế tổng thể của máy cũng khá mỏng với độ dày chỉ khoảng <strong>17.1 mm</strong>, tạo cảm giác gọn gàng và tiện lợi để mang theo bên mình.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/305673/lenovo-ideapad-slim-5-light-14abr8-r5-82xs002kvn-250423-032543.jpg\" alt=\"Laptop Lenovo IdeaPad Slim 5 Light 14ABR8 R5 7530U (82XS002KVN) - Thiết kế\"></figure><p>Bên cạnh đó, thiết bị cũng đã được chứng nhận đạt <strong>chuẩn độ bền quân đội MIL STD 810H</strong>. Đây là một tiêu chuẩn quân sự chung được áp dụng cho nhiều thiết bị để đảm bảo tính bền bỉ khi sử dụng trong các điều kiện khắc nghiệt, có khả năng chống lại va đập, rung động, nhiệt độ, độ ẩm và bụi bẩn. Đối với các bạn sinh viên hay nhân viên văn phòng thường xuyên mang theo laptop khi di chuyển sẽ an tâm hơn rất nhiều khi vô tình xảy ra các va chạm không mong muốn.</p><p>Bàn phím của IdeaPad Slim 5 Light được thiết kế với các phím có hành trình tốt, cảm giác bấm êm ái và độ nảy phím cao, cho phép mình gõ văn bản liên tục mà không bị mỏi tay. Bàn phím cũng được trang bị <strong>đèn nền</strong> giúp mình dễ dàng sử dụng trong điều kiện ánh sáng yếu. Còn TouchPad được thiết kế với kích thước vừa phải, hỗ trợ tính năng đa điểm để thực hiện các thao tác như phóng to, thu nhỏ, kéo thả,.... Cảm giác khi sử dụng TouchPad khá nhạy và chính xác, cho mình trải nghiệm&nbsp;sử dụng tốt.&nbsp;</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/305673/lenovo-ideapad-slim-5-light-14abr8-r5-82xs002kvn-250423-032552.jpg\" alt=\"Laptop Lenovo IdeaPad Slim 5 Light 14ABR8 R5 7530U (82XS002KVN) - Bàn phím và TouchPad\"></figure><p>Lenovo IdeaPad Slim 5 Light cũng đảm bảo tối đa độ bảo mật khi được trang bị <strong>cảm biến vân tay</strong> giúp mình đăng nhập dễ dàng và an toàn mà không cần phải nhập mật khẩu thủ công. Bên cạnh đó, thiết bị cũng có <strong>công tắc khóa camera</strong> vật lý, được sử dụng để chặn camera khi không sử dụng, đảm bảo sự riêng tư tuyệt đối. Bạn có thể truy cập vào ứng dụng&nbsp;<strong>Lenovo Vantage</strong> để quản lý và bảo mật dữ liệu cá nhân với các công cụ như tắt camera, khóa ứng dụng bằng mật khẩu, bảo vệ tập tin riêng tư.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/305673/lenovo-ideapad-slim-5-light-14abr8-r5-82xs002kvn-250423-032559.jpg\" alt=\"Laptop Lenovo IdeaPad Slim 5 Light 14ABR8 R5 7530U (82XS002KVN) - Công tắc khóa camera\"></figure><p>Với các cổng giao tiếp như HDMI, USB Type-C (hỗ trợ truyền dữ liệu, Power Delivery 3.0 và DisplayPort 1.2), Jack tai nghe 3.5 mm và USB 3.2, IdeaPad Slim 5 Light có khả năng kết nối với nhiều thiết bị khác nhau như màn hình, TV, thiết bị lưu trữ ngoài, tai nghe, loa,... Đồng thời cũng hỗ trợ các tính năng như sạc nhanh, truyền dữ liệu nhanh giữa các thiết bị.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/305673/lenovo-ideapad-slim-5-light-14abr8-r5-82xs002kvn-250423-032546.jpg\" alt=\"Laptop Lenovo IdeaPad Slim 5 Light 14ABR8 R5 7530U (82XS002KVN) - Cổng kết nối\"></figure><p>Tổng thể, Lenovo IdeaPad Slim 5 Light 14ABR8 R5 7530U (82XS002KVN) là một chiếc laptop tầm trung với nhiều trang bị tốt như màn hình Full HD, bộ vi xử lý mạnh mẽ, RAM và ổ cứng nhanh. Máy phù hợp cho đối tượng người dùng văn phòng, học sinh và sinh viên, cần một chiếc laptop để xử lý công việc, xem phim, lướt web và chơi game nhẹ.&nbsp;</p>', 10, 'laptop-lenovo-ideapad-slim-5-light-14abr8-r5-7530u16gb512gbwin11-82xs002kvn-6572d635ea079', 1, 1, '2023-12-08 15:39:19', '2023-12-08 15:40:44'),
(108, 'Laptop Asus Vivobook X415EA i3 1115G4/8GB/256GB/Win11 (EK2034W)', 2, 10990000, 0, 1, 2, 367, 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1702024993/uploads_WEB2041_Ecommerce/php1456_ktajdh.jpg', 5, 1, '<p>Với thiết kế mỏng nhẹ, khối lượng chỉ 1.55 kg, bạn có thể dễ dàng mang theo Asus Vivobook X415EA khi di chuyển. Vỏ máy được làm bằng nhựa cao cấp, bề mặt phủ màu bạc sang trọng, tạo nên một thiết kế đơn giản nhưng hiện đại.</p>', '<h3>Nếu bạn đang tìm kiếm một chiếc <a href=\"https://www.thegioididong.com/laptop?g=hoc-tap-van-phong\">laptop học tập - văn phòng</a> sở hữu cấu hình tốt và có thiết kế đơn giản nhưng sang trọng, <a href=\"https://www.thegioididong.com/laptop/asus-vivobook-x415ea-i3-ek2034w\">laptop Asus Vivobook X415EA i3 (EK2034W)</a> chính là sự lựa chọn hoàn hảo dành cho bạn.</h3><p>•&nbsp;<a href=\"https://www.thegioididong.com/laptop-asus-vivobook\">Laptop Asus Vivobook</a> với bộ vi xử lý <strong>Intel Core i3 1115G4</strong> thế hệ thứ 11 và tốc độ xung nhịp lên đến&nbsp;<strong>4.1 GHz</strong>&nbsp;đảm bảo sức mạnh và hiệu suất cao,&nbsp;đủ tốt để xử lý các tác vụ học tập, làm việc văn phòng trên Word, Excel, PowerPoint,...&nbsp;</p><p>•&nbsp;<a href=\"https://www.thegioididong.com/laptop-asus\">Laptop Asus</a> cũng được trang bị card đồ họa <strong>Intel UHD Graphics</strong> có khả năng xử lý đồ họa và chơi game đơn giản, giúp đáp ứng nhu cầu giải trí và làm việc đồ họa 2D cơ bản của người dùng.</p><p>•&nbsp;Bộ nhớ <strong>RAM 8 GB DDR4</strong> cho phép bạn làm việc đa nhiệm mượt mà, mở cùng lúc nhiều ứng dụng văn phòng mà không lo giật lag, cùng với ổ cứng&nbsp;<strong>SSD 256 GB</strong> giúp nâng cao tốc độ khởi động và load các ứng dụng nhanh chóng.</p><p>•&nbsp;Màn hình kích thước <strong>14 inch</strong> với độ phân giải <strong>Full HD (1920 x 1080)</strong> cung cấp hình ảnh sắc nét, đáp ứng nhu cầu xem video, làm việc thường ngày. Công nghệ chống chói <strong>Anti Glare</strong> giảm thiểu ánh sáng phản chiếu và lóa mắt khi sử dụng trong môi trường ánh sáng mạnh.</p><p>• Công nghệ <strong>SonicMaster audio</strong> được tối ưu hóa để tăng cường độ rõ nét, độ sâu và âm lượng của âm thanh, từ đó mang đến trải nghiệm giải trí thêm phần tuyệt vời hơn.</p><p>•&nbsp;Với thiết kế mỏng nhẹ, khối lượng chỉ <strong>1.55 kg</strong>, bạn có thể dễ dàng mang theo Asus Vivobook X415EA khi di chuyển. Vỏ máy được làm bằng <strong>nhựa</strong> cao cấp, bề mặt phủ <strong>màu bạc</strong> sang trọng, tạo nên một thiết kế đơn giản nhưng hiện đại.</p><p>•&nbsp;<a href=\"https://www.thegioididong.com/laptop\">Laptop</a> cũng được trang bị đầy đủ các cổng giao tiếp như: USB Type-A, USB Type-C, HDMI và Jack tai nghe 3.5 mm, giúp bạn kết nối với các thiết bị khác một cách dễ dàng.</p>', 10, 'laptop-asus-vivobook-x415ea-i3-1115g48gb256gbwin11-ek2034w-6572d722f3b03', 1, 4, '2023-12-08 15:43:16', '2024-05-09 07:52:06'),
(112, 'Laptop Apple MacBook Air 13 inch M1 2020 8-core CPU/8GB/256GB/7-core GPU', 1, 21000000, 0, 1, 0, 20, 'https://res.cloudinary.com/duvubfraa/image/upload/v1713859115/uploads_WEB2041_Ecommerce/phpFF63_iy3kfc.jpg', 0, 0, '<h3>Laptop Apple MacBook Air M1 2020 thuộc dòng <a href=\"https://www.thegioididong.com/laptop?g=cao-cap-sang-trong\">laptop cao cấp sang trọng</a> có cấu hình mạnh mẽ, chinh phục được các tính năng văn phòng lẫn đồ hoạ mà bạn mong muốn, thời lượng pin dài, thiết kế mỏng nhẹ sẽ đáp ứng tốt các nhu cầu làm việc của bạn.</h3>', '<h3>Chip Apple M1 tốc độ xử lý nhanh gấp 3.5 lần thế hệ trước</h3><p>Chiếc <a href=\"https://www.topzone.vn/mac\">MacBook</a>&nbsp;này được trang bị con chip <a href=\"https://www.thegioididong.com/tin-tuc/apple-m1-la-gi-1305904\">Apple M1 </a>được sản xuất độc quyền bởi Nhà Táo&nbsp;trên tiến trình <strong>5 nm</strong>, <strong>8 lõi</strong> bao gồm <strong>4 lõi</strong> tiết kiệm điện và <strong>4 lõi</strong> hiệu suất cao, mang đến một hiệu năng kinh ngạc, xử lý mọi tác vụ văn phòng một cách mượt mà như Word, Excel, Powerpoint,... thực hiện tốt các nhiệm vụ chỉnh sửa hình ảnh, kết xuất 2D trên các phần mềm Photoshop, AI,... máy còn hỗ trợ tiết kiệm được điện năng cao.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/231244/apple-macbook-air-2020-mgn63saa-280323-125154.jpg\" alt=\"Apple MacBook Air M1 2020 - Làm việc đa nhiệm\"></figure><p>Đi cùng CPU là card đồ họa tích hợp <strong>7 nhân GPU</strong>&nbsp;có hiệu năng vượt trội sau nhiều bài thử nghiệm hiệu năng đồ họa của benchmark, bạn có thể sử dụng nhiều phần mềm đồ họa chuyên nghiệp, thoả sức sáng tạo nội dung, render video ổn định với chất lượng hình ảnh cao.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/231244/apple-macbook-air-2020-mgn63saa-280323-125156.jpg\" alt=\"Apple MacBook Air M1 2020 - Render video\"></figure><p><a href=\"https://www.thegioididong.com/laptop-apple-macbook-air\">MacBook Air</a> được trang bị <strong>RAM 8 GB</strong> cho khả năng đa nhiệm cao, bạn có thể mở cùng lúc nhiều cửa sổ hoặc ứng dụng để phục vụ cho công việc, giải trí của mình ví dụ như vừa mở Chrome tra cứu thông tin vừa mở Word để làm việc cực kỳ tiện lợi mà không cần lo lắng là máy sẽ bị đơ.</p><p><a href=\"https://www.thegioididong.com/laptop-apple-macbook\">MacBook </a>sở hữu ổ cứng <strong>SSD 256 GB</strong> cho tốc độ xử lý nhanh chóng, thao tác cuộn trong Safari cực mượt, đánh thức máy đang trong chế độ ngủ chỉ mất vài giây và đem đến không gian lưu trữ rộng rãi bạn cứ thoải mái lưu lại những bộ phim hay mà không lo nó sẽ chiếm chỗ của các tệp tài liệu công việc.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/231244/apple-macbook-air-2020-mgn63saa-280323-125153.jpg\" alt=\"Apple MacBook Air M1 2020 - RAM \"></figure><p>Bên cạnh sử dụng con chip mới Apple còn ra mắt phiên bản hệ điều hành <strong>macOS Big Sur</strong> với giao diện hoàn hảo hơn, các chuyển động cuộn, phóng to và chuyển tiếp màn hình mượt mà. Ngoài đổi mới giao diện <strong>macOS Big Sur</strong> còn mang đến khả năng phản hồi nhanh chóng và kho ứng dụng khổng lồ.</p><p>Xem thêm:&nbsp;<a href=\"https://www.thegioididong.com/game-app/danh-sach-ung-dung-chay-duoc-tren-macbook-chip-apple-m1-1310311\">Danh sách ứng dụng chạy được trên Macbook chip Apple M1</a>.</p><h3>Thiết kế sang trọng, tinh tế</h3><p><a href=\"https://www.topzone.vn/mac/apple-macbook-air-2020-mgn63saa\">MacBook Air&nbsp;M1 256GB 2020</a>&nbsp;không những thừa hưởng thiết kế mỏng nhẹ, hiện đại của các thế hệ trước mà còn học hỏi thêm phong cách hiện đại của các dòng Macbook Pro. Khối lượng máy chỉ vỏn vẹn <strong>1.29 kg</strong> và mỏng của thân máy là <strong>16.1 mm</strong> có tính cơ động cao, dễ đem theo xử lý công việc.</p><p>Vỏ máy được thiết kế nguyên khối từ nguyên liệu nhôm tái chế 100% vừa góp phần bảo vệ môi trường vừa cho độ bền cao, chịu va đập tốt bảo vệ các linh kiện bên trong an toàn nếu có xảy ra va chạm mạnh.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/231244/apple-macbook-air-2020-mgn63saa-280323-125152.jpg\" alt=\"Apple MacBook Air M1 2020 - Thiết kế\"></figure><p><strong>Magic Keyboard</strong> có hành trình phím <strong>1 mm</strong> mang lại trải nghiệm gõ nhạy, thoải mái và yên tĩnh, bàn phím còn được trang bị thêm <a href=\"https://www.thegioididong.com/laptop-den-ban-phim\">đèn nền</a> vừa tạo cảm giác sang trọng vừa hỗ trợ bạn gõ phím chính xác hơn trong môi trường thiếu sáng.</p><p><a href=\"https://www.thegioididong.com/laptop\">Laptop</a> được trang bị 2 cổng kết nối <strong>Thunderbolt 3 </strong>với tốc độ truyền tải lên đến <strong>40 Gb/s</strong> cho tốc độ truyền tải nhanh gấp 2 lần so với thế hệ Thunderbolt 2 trước đây. Bên cạnh Thunderbolt 3 máy còn được trang bị thêm kết nối không dây là <strong>Wi-Fi 6 </strong>cho tốc độ truyền tải dữ liệu nhanh chóng lên đến <strong>10.000 Mbps</strong> cao hơn Wi-Fi 5 chỉ có <strong>7.000 Mbps</strong> và <strong>Bluetooth v5.0 </strong>có tốc độ tối đa là <strong>50 Mbps</strong> cho bạn trải nghiệm mượt mà hơn.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/231244/apple-macbook-air-2020-mgn63saa-280323-125159.jpg\" alt=\"Apple MacBook Air M1 2020 - Kết nối\"></figure><p>Apple trang bị cho chiếc <a href=\"https://www.thegioididong.com/laptop-apple-m1\">Macbook M1</a>&nbsp;này <strong>bảo mật vân tay&nbsp;</strong>giúp bạn mở khóa nhanh chóng chỉ với một cái chạm nhẹ. Bên cạnh đó, vân tay của bạn sẽ được tích hợp vào việc xác nhận thông tin khi mua sắm online hay truy cập vào các tài liệu có bảo mật mà không cần phải nhập mật khẩu cực kỳ tiện lợi.</p><h3>Màu sắc chân thực, hình ảnh sắc nét&nbsp;</h3><p><a href=\"https://www.thegioididong.com/laptop-retina\">Laptop màn hình Retina</a><strong> 13.3 inch&nbsp;</strong>cao cấp cho hình ảnh sắc nét màu sắc tự nhiên. Kết hợp cùng công nghệ&nbsp;<a href=\"https://www.thegioididong.com/hoi-dap/tim-hieu-cong-nghe-man-hinh-true-tone-992705\">True Tone</a><strong>&nbsp;</strong>giúp điều chỉnh cân bằng sắc trắng cũng như độ sáng để màu sắc hình ảnh hiển thị chính xác nhất.</p><p>Ngoài ra, góc nhìn của máy cũng được mở rộng hơn nhờ có công nghệ <strong>IPS</strong> đem lại trải nghiệm nhìn đã mắt, dù bạn nhìn màn hình bằng góc nghiêng.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/231244/apple-macbook-air-2020-mgn63saa-280323-125150.jpg\" alt=\"Apple MacBook Air M1 2020 - Màn hình\"></figure><p><a href=\"https://www.topzone.vn/macbook-air\">MacBook Air M1</a> được trang bị camera <strong>FaceTime HD</strong> giúp bạn gọi video cho người thân, bạn bè với chất lượng hiển thị cao. Tích hợp dãy <strong>3 micro</strong> giúp truyền tải giọng nói của bạn chính xác hơn.&nbsp;</p><p><a href=\"https://www.thegioididong.com/laptop/apple-macbook-air-2020-mgn63saa\">Laptop Apple MacBook Air M1 2020</a>&nbsp;với hiệu năng mạnh mẽ đáp ứng tốt mọi công việc, thiết kế cực mỏng sẽ là sự lựa chọn tuyệt vời dành cho bạn.</p>', 36, 'laptop-apple-macbook-air-13-inch-m1-2020-8-core-cpu8gb256gb7-core-gpu-66276a26e2c7c', 1, 0, '2024-04-23 14:58:36', '2024-04-23 14:58:36'),
(113, 'Laptop Apple MacBook Air 13 inch M2 16GB/512GB/10GPU', 1, 39100000, 0, 1, 0, 20, 'https://res.cloudinary.com/duvubfraa/image/upload/v1713859388/uploads_WEB2041_Ecommerce/php2F6D_tctusi.jpg', 0, 0, '<h3><a href=\"https://www.thegioididong.com/laptop/apple-macbook-air-m2-2022-16gb\">MacBook Air M2 2022</a> một lần nữa đã khẳng định vị thế hàng đầu của Apple trong phân khúc <a href=\"https://www.thegioididong.com/laptop?g=cao-cap-sang-trong\">laptop cao cấp - sang trọng</a> vào giữa năm 2022 khi sở hữu phong cách thiết kế thời thượng, đẳng cấp cùng sức mạnh bộc phá đến từ bộ vi xử lý Apple M2 mạnh mẽ.</h3>', '<h3>Khám phá nguồn sức mạnh từ dòng chip thế hệ mới</h3><p><a href=\"https://www.thegioididong.com/tin-tuc/chip-apple-m2-chinh-thuc-ra-mat-voi-suc-manh-khung-1437839\">Chip Apple M2</a> vẫn được sản xuất ở tiến trình <strong>5 nm</strong> với <strong>4 nhân hiệu năng cao</strong> và <strong>4 nhân tiết kiệm kiệm</strong> như dòng M1 nhưng tốc độ băng thông đã được cải tiến vượt trội lên đến <strong>100GB/s</strong>, cùng với đó là sự trợ giúp của <strong>20 nghìn tỷ bóng bán dẫn</strong> giúp hiệu suất hoạt động được nâng cao hơn <strong>18%</strong> so với phiên bản tiền nhiệm, đảm bảo vận hành trơn tru mọi tác vụ học tập, làm việc từ cơ bản đến nâng cao.&nbsp;</p><p>Không chỉ giải quyết hoàn hảo những tác vụ thông thường, <a href=\"https://www.thegioididong.com/laptop-apple-macbook-apple-m2\">MacBook M2</a> còn chinh phục người dùng sáng tạo khi trang bị <strong>10 nhân GPU</strong> với khả năng xử lý lên đến <strong>15.8 nghìn tỷ</strong> tác vụ chỉ trong <strong>1 giây</strong>, cho phép bạn thao tác mượt mà các ứng dụng đồ họa như Adobe Illustrator, Premiere, AutoCAD,... cũng như chỉnh sửa hình ảnh, phát video <strong>4K, 8K ProRes 12</strong> ấn tượng.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/289441/vi-vn-apple-macbook-air-m2-2022-16gb-ab-3.jpg\" alt=\"MacBook Air M2 2022 10-core GPU - Cấu hình\"></figure><p>Khả năng đa nhiệm được nâng tầm đáng kể nhờ bộ nhớ <strong>RAM 16 GB</strong>, người dùng hoàn toàn có thể xử lý nhiều layer đồ họa khác nhau song song với việc nghe nhạc trên Spotify nhưng vẫn không xảy ra hiện tượng giật lag. Ổ cứng <strong>SSD 512 GB</strong> cho không gian lưu trữ ổn định đồng thời gia tăng tốc độ đọc ghi nhanh chóng hơn.</p><p>Hệ điều hành <strong>macOS </strong>cùng vi xử lý <strong>Apple Silicon</strong> không chỉ mang đến một kho ứng dụng làm việc, giải trí đồ sộ mà còn nâng cao hệ thống bảo mật của máy, cho phép người dùng kiểm soát chặt chẽ hơn về quyền riêng tư cũng như các thông tin hay dữ liệu cá nhân.</p><h3>Ngoại hình thời thượng, biểu tượng cho sự hoàn mỹ</h3><p>Chiếc <a href=\"https://www.thegioididong.com/laptop-apple-macbook-air\">MacBook Air</a> năm nay đã khoác lên mình một diện mạo hoàn toàn mới với xu hướng thiết kế có phần tương tự như MacBook Pro, lớp <strong>vỏ kim loại</strong> sang trọng, cứng cáp với khối lượng chỉ vỏn vẹn <strong>1.24 kg</strong> luôn là trợ thủ đắc lực cho mọi cuộc hành trình của người dùng dù là trong không gian văn phòng hay những chuyến công tác xa.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/289441/vi-vn-apple-macbook-air-m2-2022-16gb-ab-2.jpg\" alt=\"MacBook Air M2 2022 10-core GPU - Thiết kế\"></figure><p>Bàn phím <strong>Magic Key</strong> với dãy phím F chức năng giúp cho thao tác soạn thảo hay nhập liệu được dễ dàng và tiện lợi hơn. MacBook luôn là sự lựa chọn hàng đầu cho những người làm việc văn phòng hay yêu thích sự yên tĩnh với trải nghiệm gõ phím cực êm tay và hạn chế tối đa việc ảnh hưởng tiếng ồn đến những người xung quanh. <a href=\"https://www.thegioididong.com/laptop-den-ban-phim\">Laptop có đèn bàn phím</a> hỗ trợ người dùng làm việc tốt hơn trong môi trường thiếu sáng.</p><p>Tính năng <strong>bảo mật vân tay</strong> được tích hợp với phím nguồn của <a href=\"https://www.thegioididong.com/laptop\">laptop</a> vừa giúp bạn mở máy nhanh chóng chỉ bằng một chạm vừa củng cố thêm hệ thống bảo mật cũng như quyền riêng tư, hạn chế tối đa việc bị mất thông tin cá nhân của người dùng.&nbsp;</p><p>2 cổng Thunderbolt 3, Jack tai nghe 3.5 mm cùng MagSafe 3 đã mang đến cho máy vẻ đẹp tối giản nhưng vẫn đảm bảo truyền tải mọi dữ liệu hay hình ảnh, video,... đến các thiết bị ngoại vi khác một cách nhanh chóng và dễ dàng. <strong>1080p FaceTime HD camera</strong> cùng <strong>3 microphones</strong> hỗ trợ tối đa cho quá trình học tập và làm việc của bạn với chất lượng hình ảnh kết xuất sắc nét cùng giọng nói được thu âm rõ ràng.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/289441/vi-vn-apple-macbook-air-m2-2022-16gb-ab-8.jpg\" alt=\"MacBook Air M2 2022 10-core GPU - Cổng kết nối \"></figure><h3>Màn hình Retina sắc nét cho mọi trải nghiệm hoàn hảo</h3><p>Kích thước màn hình <strong>13.6 inch</strong> có độ phân giải <strong>Liquid Retina (2560 x 1664)</strong> cùng <strong>1 tỷ màu</strong> mang đến cho chiếc <a href=\"https://www.thegioididong.com/laptop-apple-macbook\">MacBook</a> những khung ảnh siêu sắc nét với những gam màu chuẩn xác, cực kỳ thích hợp cho người dùng khi thực hiện các tác vụ chỉnh sửa hình ảnh, video,... hay đắm chìm vào những thước phim hành động sống động.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/289441/vi-vn-apple-macbook-air-m2-2022-16gb-ab-4.jpg\" alt=\"MacBook Air M2 2022 10-core GPU - Màn hình\"></figure><p>Độ sáng <strong>500 nits</strong> giúp bạn hoàn toàn tự tin khi sử dụng máy ở những điều kiện môi trường nắng gắt nhưng vẫn nhìn rõ được nội dung hiển thị trên màn hình. Dải màu rộng <strong>P3</strong> cùng công nghệ <strong>True Tone</strong> cho các khung ảnh được tái tạo chuyên nghiệp và chân thực nhất so với điều kiện ánh sáng xung quanh.&nbsp;</p><p>Hệ thống âm thanh vòm đa chiều <strong>Dolby Atmos</strong>, <strong>Spatial Audio</strong> kết hợp cùng <strong>4 loa</strong> mang đến trọn vẹn những trải nghiệm giải trí chân thực với chất âm sống động, âm bass to rõ, độ khuếch đại âm thanh lớn giúp bạn hòa mình vào những bản tình ca du dương hay các tập phim hành động kịch tính.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/289441/vi-vn-apple-macbook-air-m2-2022-16gb-ab-6.jpg\" alt=\"MacBook Air M2 2022 10-core GPU - Âm thanh\"></figure><p>MacBook Air M2 2022 sẽ là một đối thủ đáng gờm trong cùng phân khúc khi sở hữu một vẻ ngoài kiêu kỳ, hoàn mỹ, màn hình Retina sắc nét cùng hiệu năng ấn tượng đến từ chip Apple M2 tân tiến, hứa hẹn không làm các tín đồ nhà Táo thất vọng.</p>', 36, 'laptop-apple-macbook-air-13-inch-m2-16gb512gb10gpu-66276b3954247', 1, 0, '2024-04-23 15:03:09', '2024-04-23 15:03:09'),
(114, 'Laptop Apple MacBook Pro 14 inch M3 8GB/512GB', 1, 39900000, 0, 1, 0, 20, 'https://res.cloudinary.com/duvubfraa/image/upload/v1713859669/uploads_WEB2041_Ecommerce/php7AB0_eeohkp.jpg', 0, 0, '<h3><a href=\"https://www.thegioididong.com/laptop/macbook-pro-14-inch-m3-2023\">MacBook Pro M3 8 GB</a>&nbsp;là một bước tiến đáng kể trong dòng sản phẩm laptop của Apple, nổi bật với sự tập trung tối ưu hóa hiệu suất và đồ họa đỉnh cao. Với con chip M3 mạnh mẽ, sản phẩm này đặt ra một tiêu chuẩn mới cho hiệu năng và thiết kế thanh lịch. Điều này hứa hẹn mang đến trải nghiệm làm việc mượt mà và hiệu quả, đồng hành đỉnh cao cho tất cả tác vụ từ văn phòng, giải trí cho đến đồ họa chuyên nghiệp.</h3>', '<h3>Sức mạnh đỉnh cao thể hiện qua con chip M3 cải tiến</h3><p>Mang trong mình chip&nbsp;<a href=\"https://www.thegioididong.com/laptop-apple-macbook-apple-m3\"><strong>Apple</strong>&nbsp;<strong>M3</strong></a><strong> </strong>tân tiến, chiếc MacBook Pro 14 inch M3 2023 không chỉ đại diện cho một sự tiến bộ đáng kể trong vi xử lý máy tính, mà còn thể hiện sự đột phá cùng công nghệ <strong>3 nanometer</strong>. <strong>CPU</strong> <strong>8 lõi</strong> gồm<strong> 4 lõi hiệu năng cao</strong> và <strong>4 lõi tiết kiệm điện</strong>, cho khả năng xử lý đa luồng nhanh hơn đáng kể, đem đến một sự kết hợp hoàn hảo giữa hiệu suất và tối ưu năng lượng, hỗ trợ người dùng thực hiện các tác vụ đa nhiệm và thao tác đòi hỏi hiệu năng phải được tối đa hóa.</p><p>CPU M3 được cải thiện đáng kể vượt trội hơn CPU M2 đến <strong>20%</strong>, thậm chí còn nhanh hơn CPU M1 đến <strong>35%</strong>, đây thật sự là một sự vượt bậc đáng chú ý. Điều này giúp người dùng làm việc với các ứng dụng đòi hỏi tính toán cao cấp, đồ họa một cách mượt mà và hiệu quả.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/318228/apple-macbook-pro-14-inch-m3-2023-8-core-hinh-1-2.jpg\" alt=\"Apple MacBook Pro 14 inch M3 2023 8-core - Hiệu năng \"></figure><p><a href=\"https://www.thegioididong.com/laptop-apple-macbook-pro\">MacBook Pro</a> thực sự thống trị trong lĩnh vực đồ họa và kỹ thuật, với khả năng thực hiện trơn tru các tác vụ chỉnh ảnh, thiết kế hay render video trên các ứng dụng đồ họa hàng đầu như Photoshop, Illustrator, Premiere,... Với <strong>10 nhân GPU</strong> mạnh mẽ, nó mang đến tốc độ xử lý hiệu suất nhanh hơn so với các con chip trước, vượt trội hơn M2 lên đến <strong>20%</strong> và M1 lên đến <strong>65%</strong>&nbsp;đây thực sự là một sự đột phá đáng kinh ngạc.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/318228/apple-macbook-pro-14-inch-m3-2023-8-core-hinh-2-1.jpg\" alt=\"Apple MacBook Pro 14 inch M3 2023 8-core - Hiệu năng \"></figure><p>Hơn nữa, <a href=\"https://www.thegioididong.com/laptop-apple-macbook-pro-m3\">MacBook Pro M3</a> được trang bị kiến trúc <strong>Dynamic Caching</strong>, công nghệ<strong> Mesh shading</strong> và <strong>Ray tracing&nbsp;</strong>là những tính năng giúp tối ưu hóa hiệu suất đồ họa, cho máy tính hoạt động mượt mà và nhanh chóng hơn bao giờ hết, cung cấp độ chi tiết và hiệu ứng 3D tinh tế và tốc độ dò tia để tạo ra hình ảnh sống động.</p><p>Với bộ nhớ <strong>RAM</strong>&nbsp;<strong>8 GB</strong>, chiếc <a href=\"https://www.thegioididong.com/laptop-apple-macbook\">MacBook</a>&nbsp;có khả năng tiến hành đa nhiệm, cho phép người dùng mở cùng lúc nhiều cửa sổ làm việc, thực hiện các layer đồ họa hoặc làm việc trên các file Excel lớn mà không gặp phải tình trạng giật lag. Hơn nữa, thiết bị còn sở hữu tốc độ đọc và ghi nhanh chóng, thời gian khởi động máy được rút ngắn đáng kể nhờ ổ cứng <strong>SSD 512 GB</strong>.</p><p>Sự tối ưu hóa của bộ vi xử lý M3 đảm bảo rằng hiệu năng của MacBook Pro không bị ảnh hưởng bất kể bạn sử dụng pin hay cắm sạc. Thời lượng pin cũng rất ấn tượng, khả năng phát video trong <strong>22 giờ</strong> liên tục, thiết bị không chỉ đảm bảo rằng bạn có thể làm việc hoặc sáng tạo trong thời gian dài, đáp ứng trọn vẹn nhu cầu pin cho bạn sử dụng cả ngày.</p><h3>Màn hình Retina trải nghiệm chuẩn sắc nét</h3><p>MacBook Pro M3 thật sự ấn tượng với màn hình<strong> Liquid Retina XDR</strong> kích thước <strong>14.2 inch</strong>, độ phân giải gốc <strong>3024 x 1964&nbsp;</strong>cung cấp nội dung hiển thị mang chất lượng sắc nét, cảm giác nhìn qua màn ảnh rất chân thực và sống động. Apple đã tích hợp công nghệ <strong>mini-LED</strong> và độ sáng duy trì lên đến<strong> 1.000 nits</strong>, tỷ lệ tương phản <strong>1.000.000:1&nbsp;</strong>và dải màu<strong> P3 Wide</strong>, tạo ra màu sắc tươi sáng và trung thực.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/318228/apple-macbook-pro-14-inch-m3-2023-8-core-hinh-3-1.jpg\" alt=\"Apple MacBook Pro 14 inch M3 2023 8-core - Màn hình \"></figure><p>Theo Apple, người dùng có thể trải nghiệm xem nội dung <strong>HDR</strong> với hình ảnh sắc nét, vùng sáng rực rỡ, màu đen sâu và màu sắc sống động hơn. Khi hiển thị nội dung <strong>SDR</strong>, màn hình chỉ đạt độ sáng tối đa <strong>600</strong> <strong>nits</strong>, trong khi nội dung<strong> HDR </strong>đạt đến con số <strong>1.600 nits</strong>, mang lại trải nghiệm hình ảnh độc đáo. <strong>True Tone</strong>, tính năng được thiết kế để cân bằng trắng màn hình để phù hợp với ánh sáng xung quanh phòng, là một trong những công nghệ đặc trưng của Apple.</p><p>Màn hình của chiếc <a href=\"https://www.thegioididong.com/laptop-apple-macbook-pro-14-inch\">MacBook Pro 14 inch</a> không chỉ có tần số quét lên đến <strong>120 Hz </strong>mà còn được hỗ trợ bởi công nghệ <strong>ProMotion</strong> tự động điều chỉnh để phù hợp với chuyển động của nội dung, từ việc giải trí với các tựa game, làm đồ họa, đến chỉnh sửa video. Điều này cho phép bạn tùy chỉnh tốc độ làm mới khung hình để tương xứng với từng đoạn phim, tạo ra trải nghiệm tối ưu.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/318228/apple-macbook-pro-14-inch-m3-2023-8-core-hinh-4.jpg\" alt=\"Apple MacBook Pro 14 inch M3 2023 8-core - Màn hình \"></figure><p>Chiếc MacBook Pro M3 14 inch được trang bị một hệ thống âm thanh<strong> 6 loa</strong>, tạo ra một trải nghiệm âm thanh vòm ấn tượng. Sự kết hợp giữa công nghệ <strong>Spatial Audio</strong> và <strong>Dolby Atmos</strong> giúp bạn ngập tràn trong thế giới từ mọi góc độ, đắm chìm vào không gian sống động, thưởng thức những bài nhạc yêu thích và những thước phim hành động kịch tính.</p><p>Thêm vào đó, chiếc máy tính này được trang bị <strong>3 microphones</strong> để cải thiện chất lượng âm khi bạn thực hiện cuộc gọi điện thoại hoặc tham gia vào các cuộc họp trực tuyến. Điều này đảm bảo rằng bạn sẽ có trải nghiệm thoại tốt nhất và âm thanh rõ ràng khi giao tiếp từ xa.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/318228/apple-macbook-pro-14-inch-m3-2023-8-core-hinh-5-1.jpg\" alt=\"Apple MacBook Pro 14 inch M3 2023 8-core - Âm thanh \"></figure><h3>Đường nét thiết kế lôi cuốn, đẳng cấp thời thượng ở mọi điểm chạm</h3><p>Laptop Apple vẫn giữ phong thái sang trọng với lớp vỏ kim loại nguyên khối cứng cáp, các cạnh góc bo tròn tinh tế và chiếc logo táo khuyết huyền thoại nằm giữa máy, tạo nên một nét đẹp đặc trưng, đẳng cấp và thu hút mọi ánh nhìn mỗi khi nó xuất hiện. Khả năng thiết kế này không chỉ mang lại ánh nhìn thẩm mỹ cho người dùng mà còn giúp máy tính trở nên nhẹ nhàng lý tưởng, tạo điều kiện thuận lợi cho di chuyển và sử dụng máy mọi nơi.</p><p>Chiếc <a href=\"https://www.thegioididong.com/laptop\">laptop</a> có kích thước gọn nhẹ dài <strong>312.6 mm</strong>, rộng <strong>221.2 mm</strong>, dày <strong>15.5 mm</strong> và khối lượng&nbsp;<strong>1.55 kg</strong> nhỏ gọn tạo điều kiện thuận lợi cho di chuyển và sử dụng trên đường. Sản phẩm cũng được thiết kế để giảm thiểu tác động đối với môi trường, với <strong>100% vật liệu nhôm tái chế </strong>từ vỏ ngoài nam châm đến bo mạch chủ bên trong máy. Điều này thể hiện cam kết của Apple đối với bảo vệ môi trường và sự bền vững trong thiết kế sản phẩm.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/318228/apple-macbook-pro-14-inch-m3-2023-8-core-hinh-6-1.jpg\" alt=\"Apple MacBook Pro 14 inch M3 2023 8-core - Thiết kế \"></figure><p><a href=\"https://www.thegioididong.com/ban-phim\">Bàn phím</a> của MacBook Pro M3 14 inch đi kèm với hàng phím chức năng có chiều cao đầy đủ và tích hợp <strong>Touch ID </strong>bạn có thể mở khóa laptop vô cùng nhanh chóng chỉ với một lần chạm được tích hợp trên nút nguồn. Không những rút ngắn thời gian thao tác đăng nhập mà còn đảm bảo độ an toàn hơn cho dữ liệu bên trong so với loại mật khẩu truyền thống. Laptop còn được trang bị bàn phím với <strong>đèn nền</strong> trắng hỗ trợ bạn làm việc trong môi trường thiếu sáng tốt hơn.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/318228/apple-macbook-pro-14-inch-m3-2023-8-core-hinh-7-1.jpg\" alt=\"Apple MacBook Pro 14 inch M3 2023 8-core - Touch ID \"></figure><p>Được trang bị các tính năng kết nối bao gồm cổng HDMI kết nối máy tính với màn hình, Jack tai nghe 3.5 mm cho phép bạn kết nối <a href=\"https://www.thegioididong.com/tai-nghe\">tai nghe</a> hoặc loa ngoài mà không cần sử dụng Bluetooth, MagSafe 3<strong> </strong>cổng sạc từ xa độc đáo giúp sạc máy tính một cách nhanh chóng và an toàn, Thunderbolt / USB 4 truyền dữ liệu nhanh chóng cung cấp tốc độ lên đến<strong> </strong>40Gb/s, USB 4.</p><p>Bên cạnh đó, việc kết hợp giữa Bluetooth 5.3 và Wi-Fi 6E&nbsp;đảm bảo đường truyền mạng luôn ổn định và nhanh chóng, giúp bạn trải nghiệm kết nối internet và các thiết bị không dây một cách tốt nhất.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/318228/apple-macbook-pro-14-inch-m3-2023-8-core-hinh-8-1.jpg\" alt=\"Apple MacBook Pro 14 inch M3 2023 8-core - Cổng kết nối \"></figure><p>Không những thế, việc sản phẩm này có cho mình thêm nhiều dòng chip M3 khác như <a href=\"https://www.thegioididong.com/laptop/apple-macbook-pro-14-inch-m3-pro-2023\">MacBook Pro M3&nbsp;Pro</a>, <a href=\"https://www.thegioididong.com/laptop/apple-macbook-pro-16-inch-m3-max-2023-14-core\">MacBook Pro M3 Max</a> bạn hoàn toàn yên tâm để lựa chọn phù hợp với nhu cầu của mình.</p><h3>So sánh MacBook Pro M3 14 inch (8GB/512GB) với MacBook Pro M3 Max 14 inch (36GB/1TB), MacBook Pro M3 Pro 14 inch (18GB/512GB)</h3><figure class=\"table\"><table><tbody><tr><td><strong>Tiêu chí&nbsp;</strong></td><td><strong>MacBook Pro M3 14 inch (8GB/1TB)</strong></td><td><strong>MacBook Pro M3 Pro 14 inch (18GB/1TB)</strong></td><td><strong>MacBook Pro M3 Max 14 inch (36GB/1TB)</strong></td></tr><tr><td><strong>CPU</strong></td><td>&nbsp;• Apple M3<br>&nbsp;• 8 nhân</td><td>&nbsp;• Apple M3 Pro<br>&nbsp;• 12 nhân</td><td>&nbsp;•&nbsp; Apple M3 Max<br>&nbsp;• 14 nhân</td></tr><tr><td><strong>RAM và Ổ cứng</strong></td><td>&nbsp;• 8 GB&nbsp;<br>&nbsp;• 512 GB SSD</td><td>&nbsp;• 18 GB<br>&nbsp;• 512 GB SSD</td><td>&nbsp;• 36 GB<br>&nbsp;• 1 TB SSD</td></tr><tr><td><strong>Card đồ họa</strong></td><td>&nbsp;• 10 nhân GPU</td><td>&nbsp;• 18 nhân GPU</td><td>&nbsp;• 30 nhân GPU</td></tr><tr><td><strong>Khối lượng</strong></td><td>&nbsp;• 1.55 kg</td><td>&nbsp;• 1.61 kg</td><td>&nbsp;• 1.61 kg</td></tr><tr><td><strong>Pin</strong></td><td>&nbsp;• Lên đến 22 giờ</td><td>&nbsp;• Lên đến 18 giờ&nbsp;</td><td>&nbsp;• Lên đến 18 giờ</td></tr><tr><td><strong>Công suất bộ sạc</strong></td><td>&nbsp;• 70 W&nbsp;</td><td>&nbsp;• 70 W</td><td>&nbsp;• 96 W</td></tr></tbody></table></figure><h3>So sánh MacBook Pro M3 và MacBook Pro M2</h3><figure class=\"table\"><table><tbody><tr><td><strong>Tiêu chí&nbsp;</strong></td><td><strong>MacBook Pro M3&nbsp;</strong></td><td><strong>MacBook Pro M2</strong></td></tr><tr><td><strong>Chip xử lý</strong></td><td>&nbsp;• M3<br>&nbsp;• M3 Pro<br>&nbsp;• M3 Max&nbsp;<br>&nbsp;(Lên đến 16 nhân)&nbsp;</td><td>&nbsp;• M2 Pro<br>&nbsp;• M2 Max&nbsp;<br>&nbsp;(Lên đến 12 nhân)</td></tr><tr><td><strong>Dung lượng</strong></td><td>&nbsp;• Lên đến 8 TB</td><td>&nbsp;• Lên đến 8 TB</td></tr><tr><td><strong>Bộ nhớ thống nhất</strong></td><td>&nbsp;• Lên đến 128 GB</td><td>&nbsp;• Lên đến 96 GB</td></tr><tr><td><strong>Băng thông bộ nhớ</strong></td><td>&nbsp;• Lên đến 400 GB/s băng thông bộ nhớ</td><td>&nbsp;• 400 GB/s băng thông bộ nhớ</td></tr><tr><td><strong>Đồ hoạ</strong></td><td>&nbsp;• Lên đến 40 nhân với dò tia tăng tốc phần cứng</td><td>&nbsp;• Lên đến 38 nhân</td></tr><tr><td><strong>Media engine&nbsp;</strong></td><td>&nbsp;• H.264, ProRes và ProRes RAW được tăng tốc phần cứng<br>&nbsp;• Bộ giải mã video<br>&nbsp;• Bộ mã hoá video&nbsp;<br>&nbsp;• Bộ mã hoá và giải mã ProRes<br>&nbsp;• Bộ giải mã AV1&nbsp;</td><td>&nbsp;• H.264, ProRes và ProRes RAW được tăng tốc phần cứng<br>&nbsp;• Bộ giải mã video<br>&nbsp;• Bộ mã hoá video<br>&nbsp;• Bộ mã hoá và giải mã ProRes</td></tr><tr><td><strong>Neural engine&nbsp;</strong></td><td>&nbsp;• 16 nhân</td><td>&nbsp;• 16 nhân</td></tr></tbody></table></figure><h3>Bảng giá MacBook Pro M3</h3><figure class=\"table\"><table><tbody><tr><td><strong>Các phiên bản MacBook Pro 14 inch M3 2023</strong></td><td><strong>Giá bán Quốc Tế</strong></td><td><strong>Giá bán tại Thế Giới Di Động</strong></td></tr><tr><td>MacBook Pro 14 inch M3 2023 (Chip Apple M3/8GB/512GB)</td><td>1.599 USD&nbsp;</td><td>39.990.000₫</td></tr><tr><td>MacBook Pro 14 inch M3 2023 (Chip Apple M3/8GB/1TB)</td><td>1.799 USD</td><td>44.990.000₫</td></tr></tbody></table></figure><p>MacBook Pro 14 inch M3 2023 thực sự đáng chú ý với sự kết hợp hoàn hảo giữa hiệu suất mạnh mẽ từ bộ vi xử lý M3 và màn hình Liquid Retina XDR tuyệt đẹp. Nếu bạn là một chuyên gia trong lĩnh vực đồ họa, thiết kế hoặc cần một máy tính có hiệu suất cao để thực hiện các tác vụ đa nhiệm nặng, thì <a href=\"https://www.thegioididong.com/laptop?g=do-hoa-ky-thuat\">laptop đồ họa - kỹ thuật</a> này có thể là sự lựa chọn hoàn hảo cho bạn. Đây là một sản phẩm không chỉ đẹp mắt mà còn đáng giá cho công việc và sáng tạo, vượt trội về hiệu năng và cả thiết kế đẳng cấp thời thượng.</p>', 36, 'laptop-apple-macbook-pro-14-inch-m3-8gb512gb-66276c52b68b3', 1, 0, '2024-04-23 15:07:50', '2024-04-23 15:07:50');
INSERT INTO `product` (`id`, `title`, `brand_id`, `price`, `discount`, `isVariant`, `sold`, `quantity`, `thumb`, `totalRatings`, `totalUserRatings`, `short_description`, `description`, `cate_id`, `slug`, `status`, `view`, `create_at`, `update_at`) VALUES
(115, 'Laptop Apple MacBook Air 15 inch M2 8GB/512GB', 1, 38900000, 0, 1, 0, 20, 'https://res.cloudinary.com/duvubfraa/image/upload/v1713859897/uploads_WEB2041_Ecommerce/phpFB40_y6kful.jpg', 0, 0, '<h3>Sự gọn nhẹ trong thiết kế cùng tính linh hoạt trong hiệu năng luôn là những tiêu chí ấn định với dòng Macbook Air của nhà Apple.&nbsp;<a href=\"https://www.thegioididong.com/laptop/apple-macbook-air-15-inch-m2-2023\">MacBook Air 15 inch M2 2023 512 GB</a>&nbsp;đã quay trở lại với phiên bản hoàn toàn mới vào năm nay, mang đến không gian trải nghiệm rộng lớn cho người dùng.</h3>', '<h3>Hiệu năng mạnh mẽ từ dòng chip Apple M2 thế hệ mới</h3><p>Hiệu năng mạnh mẽ đến từ dòng chip&nbsp;<strong>M2</strong>&nbsp;phiên bản mới của nhà Apple giống với các mẫu <a href=\"https://www.thegioididong.com/laptop-apple-macbook-air\">Macbook Air</a> 2022, được thiết kế bằng công nghệ <strong>5 nm</strong>,&nbsp;sở hữu <strong>20 tỷ bóng bán dẫn</strong>, xử lý công việc nhanh hơn <strong>18% so với M1</strong> cho tốc độ băng thông lên đến&nbsp;<strong>100 GB/s</strong>.&nbsp;MacBook Air 15 inch M2 2023 cho khả năng xử lý cực mượt mà mọi tác vụ học tập, làm việc hay giải trí.</p><p>Hiệu năng của chiếc <strong>MacBook Air 15 inch M2 2023 </strong>này còn linh hoạt và hiệu quả trong xử lý các tác vụ xử lý đồ họa hay thiết kế với <strong>card tích hợp</strong> và<strong> 10 nhân GPU.</strong> Với hiệu suất hoạt động cao hơn 35% khi so với chip M1 các công việc thực hiện hay xử lý liên quan đến đồ họa như chỉnh ảnh, thiết kế, render video,... đều không thành vấn đề.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/309017/apple-macbook-air-15-inch-m2-2023-060623-082740.jpg\" alt=\"MacBook Air 15 inch M2 2023 - Hiệu năng\"></figure><p>Khả năng đa nhiệm trơn tru đến từ bộ nhớ <strong>RAM 8 GB</strong> giúp người dùng có thể thoải mái thao tác với các ứng dụng đồ họa, phần mềm nặng mà không bắt gặp hiện tượng giật lag, gián đoạn. Ổ cứng <strong>SSD 512 GB</strong> mang đến không gian lưu trữ rộng lớn và ổn định cho các tệp tin, ứng dụng.</p><p>Làm việc dễ dàng và hiệu quả hơn với giao diện được thiết kế tối giản, đẹp mắt trên hệ điều hành <strong>macOS</strong> cùng thanh công cụ được nằm gọn gàng ở giữa màn hình giúp bạn tìm kiếm được chính xác nội dung mong muốn đồng thời luôn cập nhật kho ứng dụng khổng lồ để đáp ứng mọi nhu cầu của bạn.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/309017/apple-macbook-air-15-inch-m2-2023-acv-eight.jpg\" alt=\"MacBook Air 15 inch M2 2023 512 GB - MacOS\"></figure><h3>Không gian sống 15 inch, bắt trọn từng khoảnh khắc</h3><p>Nếu bạn đã yêu thích dòng Macbook Air mà vẫn chưa ưng ý về chiếc màn hình không quá to của nó thì đừng lo lắng, với phiên bản mới nhất này -&nbsp;<strong>MacBook Air 15 inch M2 2023</strong> đã được trang bị màn hình với kích thước <strong>15.3 inch </strong>cùng tấm nền<strong> IPS </strong>có độ phân giải&nbsp;<strong>Liquid Retina (2880 x 1864) </strong>mang đến không gian hình ảnh bao trọn cùng góc nhìn rộng lớn, người dùng tha hồ tận hưởng chất lượng nội dung sắc nét và đắm chìm.</p><p>Dải màu rộng <strong>P3</strong> cùng độ hiển thị <strong>1 tỷ màu </strong>cho phép tái tạo các khung hình chuẩn xác, độ chân thực cao và hỗ trợ rất tốt khi thực hiện các tác vụ đồ họa. Công nghệ<strong>&nbsp;True Tone</strong> hiện đại, cho phép máy tự động điều chỉnh ánh sáng sao cho phù hợp với môi trường tự nhiên mà vẫn đảm bảo cho các nội dung trên màn hình được hiển thị rõ nét, chi tiết nhất.&nbsp;&nbsp;</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/309017/apple-macbook-air-15-inch-m2-2023-060623-082732.jpg\" alt=\"MacBook Air 15 inch M2 2023 - Màn hình\"></figure><p>Hệ thống gồm<strong> 6 loa</strong> được tích hợp với các công nghệ <strong>Spatial Audio</strong> và <strong>Dolby Atmos </strong>mang đến cho chiếc <a href=\"https://www.thegioididong.com/laptop-apple-macbook\">MacBook</a> này khả năng khuếch tán âm tuyệt vời, âm thanh được tái tạo đa chiều mang đến sức sống động cho phép người dùng chìm đắm sâu vào những bản nhạc hay bộ phim.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/309017/apple-macbook-air-15-inch-m2-2023-acv-twelve.jpg\" alt=\"MacBook Air 15 inch M2 2023 512 GB - Âm thanh \"></figure><h3>Thiết kế sang trọng, cấu trúc mỏng nhẹ</h3><p>Với bản nâng cấp năm 2023,&nbsp;MacBook Air vẫn mang những nét thiết kế tai thỏ đặc trưng giống với bản 13 inch 2022, nhưng với sở hữu kích thước lớn hơn cùng <strong>vỏ kim loại nhôm tái chế 100%</strong>, tạo nên cảm giác sang trọng, bắt mắt hơn khi nhìn vào. Nét đặc trưng của dòng Air xứng đáng là một chiếc <a href=\"https://www.thegioididong.com/laptop?g=cao-cap-sang-trong\">laptop cao cấp- sang trọng</a>&nbsp;với độ dày chỉ <strong>11.5 mm </strong>và khối lượng <strong>1.51 kg</strong>, linh hoạt theo bạn đến bất cứ đâu.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/309017/apple-macbook-air-15-inch-m2-2023-acv-ten.jpg\" alt=\"MacBook Air 15 inch M2 2023 512 GB - Thiết kế\"></figure><p>Phần bàn phím của dòng <a href=\"https://www.thegioididong.com/laptop\">laptop</a> Apple chip M2 với sự tiện ích của hàng chức năng F, khoảng cách giữa các phím được gia tăng tạo nên tính đồng nhất và phím có độ nảy tốt cùng tính tĩnh lặng khi gõ giúp các trải nghiệm sử dụng của người dùng tăng lên rất nhiều.&nbsp;Máy còn được trang bị <strong>đèn nền đơn sắc</strong> giúp bạn làm việc dễ dàng hơn dù ở trong môi trường thiếu sáng.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/309017/apple-macbook-air-15-inch-m2-2023-acv-elevent.jpg\" alt=\"MacBook Air 15 inch M2 2023 512 GB - Bàn phím\"></figure><p>Các cổng kết nối bao gồm Jack 3.5 mm, Thunderbolt / USB 4 và sạc nam châm MagSafe 3 cho quá trình truyền tải dữ liệu nhanh hơn với tốc độ lên đến <strong>40 Gbps</strong>, đồng thời hỗ trợ sạc pin nhanh cho máy.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/309017/apple-macbook-air-15-inch-m2-2023-acv-seven-1.jpg\" alt=\"MacBook Air 15 inch M2 2023 512 GB - Cổng kết nối\"></figure><p>Đăng nhập tiện lợi, nhanh chóng với <strong>cảm biến vân tay</strong> được tích hợp, thông tin và hình ảnh của người dùng cũng được đảm bảo an toàn và bảo mật.</p><figure class=\"image\"><img src=\"https://cdn.tgdd.vn/Products/Images/44/309017/apple-macbook-air-15-inch-m2-2023-acv-nine.jpg\" alt=\"MacBook Air 15 inch M2 2023 512 GB - Cảm biến vân tay\"></figure><p>Apple đã thông tin rằng dung lượng pin của chiếc <a href=\"https://www.thegioididong.com/laptop-apple-macbook-apple-m2\">Macbook M2</a> này cao đáng kể, hỗ trợ sử dụng \"cả ngày\" với 18 tiếng đồng hồ và nó sẽ thay đổi tuỳ theo nhu cầu sử dụng của bạn.</p><p>Đối với những người yêu thích sự gọn nhẹ của dòng Macbook Air thì nay đã có phiên bản 2023, laptop Apple MacBook Air 15 inch M2 2023 8-core CPU/8GB/512GB/10-core GPU cho không gian trải nghiệm nội dung thêm trọn vẹn, hiệu năng mạnh mẽ được giữ vững.&nbsp;</p>', 36, 'laptop-apple-macbook-air-15-inch-m2-8gb512gb-66276d3844893', 1, 0, '2024-04-23 15:11:38', '2024-04-23 15:11:38');

-- --------------------------------------------------------

--
-- Table structure for table `product_variants`
--

CREATE TABLE `product_variants` (
  `id` int(11) NOT NULL,
  `prod_id` int(11) NOT NULL,
  `price` int(11) NOT NULL,
  `quantity` smallint(6) NOT NULL,
  `discount` tinyint(4) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `product_variants`
--

INSERT INTO `product_variants` (`id`, `prod_id`, `price`, `quantity`, `discount`) VALUES
(1, 83, 44900000, 108, 0),
(2, 83, 44590000, 17, 8),
(3, 83, 34690000, 23, 0),
(5, 83, 33590000, 224, 0),
(7, 84, 5100000, 77, 0),
(8, 85, 5990000, 234, 10),
(9, 85, 7990000, 110, 0),
(10, 85, 6590000, 67, 0),
(11, 85, 5690000, 233, 15),
(12, 86, 35690000, 22, 0),
(13, 86, 34890000, 20, 0),
(14, 87, 22990000, 234, 0),
(15, 87, 21990000, 12, 4),
(16, 87, 21990000, 12, 0),
(17, 87, 21790000, 34, 0),
(18, 89, 25990000, 33, 0),
(19, 89, 25990000, 99, 0),
(20, 89, 25290000, 34, 3),
(21, 89, 24990000, 9, 4),
(22, 88, 10990000, 24, 8),
(23, 88, 10990000, 23, 0),
(24, 88, 11590000, 23, 0),
(25, 90, 3590000, 93, 3),
(26, 90, 3690000, 77, 0),
(27, 90, 3190000, 34, 0),
(28, 90, 3990000, 53, 0),
(29, 84, 5181000, 33, 0),
(30, 91, 10890000, 34, 0),
(31, 91, 10890000, 23, 8),
(32, 91, 9990000, 88, 0),
(33, 92, 2190000, 230, 22),
(34, 94, 4890000, 343, 14),
(38, 96, 12890000, 234, 7),
(39, 96, 13490000, 45, 3),
(40, 96, 16890000, 24, 0),
(41, 97, 21490000, 34, 0),
(42, 97, 23490000, 231, 0),
(43, 97, 25190000, 45, 5),
(44, 98, 500000, 33, 0),
(45, 98, 450000, 34, 10),
(46, 94, 5100000, 234, 0),
(47, 92, 2340000, 367, 0),
(48, 99, 450000, 98, 0),
(49, 99, 469000, 456, 6),
(50, 100, 890000, 52, 10),
(51, 100, 790000, 63, 11),
(52, 101, 5290000, 355, 16),
(53, 101, 6290000, 345, 0),
(54, 102, 8090000, 345, 1),
(55, 102, 9190000, 147, 0),
(56, 103, 2390000, 345, 0),
(57, 103, 2390000, 342, 11),
(58, 104, 2720000, 345, 0),
(59, 104, 2890000, 334, 26),
(60, 105, 10990000, 234, 0),
(61, 105, 11990000, 212, 0),
(62, 105, 11390000, 456, 12),
(63, 105, 10990000, 221, 0),
(64, 106, 16990000, 335, 6),
(65, 106, 17990000, 332, 0),
(66, 107, 16990000, 443, 6),
(67, 107, 17990000, 331, 0),
(68, 107, 15990000, 321, 0),
(69, 107, 14990000, 44, 0),
(70, 108, 10990000, 334, 0),
(71, 108, 9990000, 231, 9),
(72, 108, 7990000, 443, 0),
(73, 109, 4490000, 223, 0),
(74, 109, 4290000, 213, 0),
(75, 110, 16990000, 334, 0),
(76, 110, 15990000, 0, 0),
(77, 111, 40000000, 23, 0),
(78, 111, 30000000, 34, 25),
(79, 112, 21000000, 20, 0),
(80, 112, 21000000, 20, 0),
(81, 113, 391000000, 20, 0),
(82, 114, 39900000, 20, 0),
(83, 115, 33990000, 20, 13),
(84, 115, 33990000, 20, 13);

-- --------------------------------------------------------

--
-- Table structure for table `ratings`
--

CREATE TABLE `ratings` (
  `id` int(11) NOT NULL,
  `prod_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `star` int(11) NOT NULL,
  `comment` varchar(255) NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `create_at` datetime NOT NULL DEFAULT current_timestamp(),
  `update_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `ratings`
--

INSERT INTO `ratings` (`id`, `prod_id`, `user_id`, `star`, `comment`, `status`, `create_at`, `update_at`) VALUES
(2, 83, 4, 4, 'San pham that su chat luong', 1, '2023-11-23 14:58:53', '2023-12-06 20:30:05'),
(3, 83, 25, 4, 'Người dùng không để lại cảm nghĩ.', 1, '2023-11-23 15:03:49', '2023-11-23 15:27:00'),
(4, 92, 4, 5, 'Sản phẩm đỉnh thựt sự không thể tin nổi <3333', 1, '2023-12-01 20:36:40', '2023-12-01 20:37:08'),
(5, 85, 25, 5, 'Sản phẩm xịn', 1, '2023-12-05 10:07:41', '2023-12-05 10:07:41'),
(6, 86, 26, 4, 'Sản phẩm tốt nhỉ', 1, '2023-12-05 10:08:01', '2023-12-05 10:08:01'),
(7, 84, 28, 5, 'Sản phẩm đẹp hết nước chấm', 1, '2023-12-05 10:08:16', '2023-12-05 10:08:16'),
(8, 89, 27, 1, 'Sản phẩm cũ quá tệ', 1, '2023-12-05 10:08:29', '2023-12-05 10:08:29'),
(9, 90, 29, 5, 'Sản phẩm nhiều lượt mua', 1, '2023-12-05 10:08:56', '2023-12-05 10:08:58'),
(10, 110, 30, 1, 'Sản phẩm tồi quá', 1, '2023-12-08 22:01:34', '2023-12-08 22:01:55'),
(11, 83, 9, 5, 'Sản phẩm rất tốt', 1, '2023-12-09 09:33:59', '2023-12-09 09:33:59'),
(12, 108, 34, 5, 'San  pham rat sin', 1, '2023-12-22 20:53:04', '2023-12-22 20:53:04'),
(13, 108, 35, 5, 'OK', 1, '2024-05-09 07:52:06', '2024-05-09 07:52:06');

-- --------------------------------------------------------

--
-- Table structure for table `role`
--

CREATE TABLE `role` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `description` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `role`
--

INSERT INTO `role` (`id`, `name`, `description`) VALUES
(1, 'admin', 'Người quản trị'),
(2, 'seller', 'Người bán hàng'),
(3, 'customer', 'Khách hàng');

-- --------------------------------------------------------

--
-- Table structure for table `store_custom`
--

CREATE TABLE `store_custom` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `phone` varchar(12) NOT NULL,
  `email` varchar(50) NOT NULL,
  `address` varchar(255) NOT NULL,
  `logo` varchar(255) NOT NULL,
  `open_time` varchar(255) NOT NULL,
  `create_at` datetime NOT NULL DEFAULT current_timestamp(),
  `update_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `store_custom`
--

INSERT INTO `store_custom` (`id`, `name`, `phone`, `email`, `address`, `logo`, `open_time`, `create_at`, `update_at`) VALUES
(1, 'Cua hang ban dien thoai ', '0343754517', 'admin@gmail.com', '55A Điện Biên Phủ Phường 25 Q Bình Thạnh TP Hồ Chí Minh', 'https://res.cloudinary.com/dfgkkkcoc/image/upload/v1700660959/uploads_WEB2041_Ecommerce/php1D48_ub0liy.png', 'Thứ hai đến thứ 7: 9am - 10pm | Chủ nhật: 10am - 6pm ', '2023-11-22 20:10:13', '2023-11-22 20:10:13');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `fullname` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` text NOT NULL,
  `avatar` varchar(255) NOT NULL DEFAULT 'https://t4.ftcdn.net/jpg/05/49/98/39/360_F_549983970_bRCkYfk0P6PP5fKbMhZMIb07mCJ6esXL.jpg',
  `address` text NOT NULL,
  `phone` varchar(20) NOT NULL,
  `isBlock` tinyint(4) NOT NULL DEFAULT 0,
  `role_id` tinyint(4) NOT NULL DEFAULT 3,
  `accessToken` text NOT NULL,
  `refreshToken` varchar(500) NOT NULL,
  `create_At` datetime NOT NULL DEFAULT current_timestamp(),
  `update_At` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `fullname`, `email`, `password`, `avatar`, `address`, `phone`, `isBlock`, `role_id`, `accessToken`, `refreshToken`, `create_At`, `update_At`) VALUES
(4, 'Trung (Admin)', 'admin@gmail.com', '$2y$10$kz/Xzp/xNuEXzX.4BkCjzOGtUEMsvmd8hwWqyJ119ZdI9tjbtqnP6', 'https://t4.ftcdn.net/jpg/05/49/98/39/360_F_549983970_bRCkYfk0P6PP5fKbMhZMIb07mCJ6esXL.jpg', 'TP Hồ Chí Minh', '0343754519', 0, 1, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjo0LCJyb2xlX2lkIjoxLCJmdWxsbmFtZSI6IlRydW5nIChBZG1pbikiLCJhdmF0YXIiOiJodHRwczpcL1wvdDQuZnRjZG4ubmV0XC9qcGdcLzA1XC80OVwvOThcLzM5XC8zNjBfRl81NDk5ODM5NzBfYlJDa1lmazBQNlBQNWZLYk1oWk1JYjA3bUNKNmVzWEwuanBnIiwiaXNCbG9jayI6MCwiZXhwIjoxNzE1MjIzNTAxfQ.VEQeKc_0jRPJHlOXd8dApg2Y2V2pAPEhviyH1mSg0jA', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJyZWZyZXNoVG9rZW4iOjQsImV4cCI6MTcxNTgyMTEwMX0.FF872s6khFHGbMDtmeYD-DR-xwhHXbgBvHmudc_DNqI', '2023-10-02 08:15:37', '2024-05-09 07:58:21'),
(35, 'Nguyễn Thành Trung', 'kq909981@gmail.com', '$2y$10$hqe/qwnbIc4Fs7ifhN3DFu/AhxT3G3vsGX7SJRs13yCdggm97ZwXy', 'https://res.cloudinary.com/duvubfraa/image/upload/v1715216112/uploads_WEB2041_Ecommerce/php63CF_dncwoj.jpg', '', '0989275330', 0, 3, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjozNSwicm9sZV9pZCI6MywiZnVsbG5hbWUiOiJOZ3V5XHUxZWM1biBUaFx1MDBlMG5oIFRydW5nIiwiYXZhdGFyIjoiaHR0cHM6XC9cL3Jlcy5jbG91ZGluYXJ5LmNvbVwvZHV2dWJmcmFhXC9pbWFnZVwvdXBsb2FkXC92MTcxNTIxNjExMlwvdXBsb2Fkc19XRUIyMDQxX0Vjb21tZXJjZVwvcGhwNjNDRl9kbmN3b2ouanBnIiwiaXNCbG9jayI6MCwiZXhwIjoxNzE1MjIzNDgwfQ.Kl5ZVVNZgz2-Lm-avoTHKZ-z9HUkelVxtUmyCPQq36Q', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJyZWZyZXNoVG9rZW4iOjM1LCJleHAiOjE3MTU4MjEwODB9._JhQtLdorAPyzQy-3zFwypmxEpPv8OSbO5GsU4rjiuo', '2024-05-09 07:50:47', '2024-05-09 07:58:00');

-- --------------------------------------------------------

--
-- Table structure for table `variants_value`
--

CREATE TABLE `variants_value` (
  `id` int(11) NOT NULL,
  `product_variant_id` int(11) NOT NULL,
  `attribute_id` int(11) NOT NULL,
  `attribute_value_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `variants_value`
--

INSERT INTO `variants_value` (`id`, `product_variant_id`, `attribute_id`, `attribute_value_id`) VALUES
(22, 1, 20, 30),
(23, 1, 23, 28),
(24, 2, 20, 18),
(25, 2, 23, 28),
(26, 3, 20, 17),
(27, 3, 23, 28),
(30, 5, 20, 18),
(31, 5, 23, 27),
(34, 7, 21, 35),
(35, 7, 23, 25),
(36, 8, 20, 18),
(37, 8, 23, 40),
(38, 9, 20, 17),
(39, 9, 23, 40),
(40, 10, 20, 18),
(41, 10, 23, 39),
(42, 11, 20, 18),
(43, 11, 23, 41),
(44, 12, 20, 18),
(45, 12, 23, 24),
(46, 13, 20, 17),
(47, 13, 23, 40),
(48, 14, 20, 17),
(49, 14, 23, 24),
(50, 15, 20, 18),
(51, 15, 23, 24),
(52, 16, 20, 18),
(53, 16, 23, 39),
(54, 17, 20, 17),
(55, 17, 23, 39),
(56, 18, 20, 17),
(57, 18, 23, 39),
(58, 19, 20, 17),
(59, 19, 23, 40),
(60, 20, 20, 18),
(61, 20, 23, 42),
(62, 21, 20, 18),
(63, 21, 23, 41),
(64, 22, 20, 18),
(65, 22, 23, 22),
(66, 23, 20, 17),
(67, 23, 23, 22),
(68, 24, 20, 18),
(69, 24, 23, 39),
(70, 25, 20, 18),
(71, 25, 23, 39),
(72, 26, 20, 17),
(73, 26, 23, 39),
(74, 27, 20, 17),
(75, 27, 23, 40),
(76, 28, 20, 17),
(77, 28, 23, 42),
(78, 29, 21, 35),
(79, 29, 23, 24),
(80, 30, 20, 18),
(81, 30, 21, 21),
(82, 30, 23, 40),
(83, 31, 20, 18),
(84, 31, 21, 20),
(85, 31, 23, 40),
(86, 32, 20, 17),
(87, 32, 21, 21),
(88, 32, 23, 39),
(89, 33, 23, 43),
(90, 34, 23, 43),
(91, 38, 20, 30),
(92, 38, 21, 21),
(93, 38, 23, 43),
(94, 39, 20, 18),
(95, 39, 21, 20),
(96, 39, 23, 43),
(97, 40, 20, 30),
(98, 40, 21, 32),
(99, 40, 23, 43),
(100, 41, 20, 18),
(101, 41, 21, 20),
(102, 41, 23, 43),
(103, 42, 20, 30),
(104, 42, 21, 20),
(105, 42, 23, 43),
(106, 43, 20, 30),
(107, 43, 21, 32),
(108, 43, 23, 43),
(109, 44, 23, 43),
(110, 44, 32, 45),
(111, 45, 23, 44),
(112, 45, 32, 45),
(113, 46, 23, 44),
(114, 47, 23, 44),
(115, 48, 23, 44),
(116, 49, 23, 43),
(117, 50, 23, 43),
(118, 51, 23, 40),
(119, 52, 23, 44),
(120, 53, 23, 43),
(121, 54, 23, 44),
(122, 55, 23, 43),
(123, 56, 23, 43),
(124, 57, 23, 44),
(125, 58, 23, 43),
(126, 59, 23, 44),
(127, 60, 20, 17),
(128, 60, 23, 40),
(129, 61, 20, 18),
(130, 61, 23, 40),
(131, 62, 20, 18),
(132, 62, 23, 24),
(133, 63, 20, 17),
(134, 63, 23, 24),
(135, 64, 23, 43),
(136, 65, 23, 44),
(137, 66, 20, 18),
(138, 66, 21, 21),
(139, 66, 23, 44),
(140, 67, 20, 18),
(141, 67, 21, 21),
(142, 67, 23, 43),
(143, 68, 20, 17),
(144, 68, 21, 21),
(145, 68, 23, 43),
(146, 69, 20, 17),
(147, 69, 21, 20),
(148, 69, 23, 43),
(149, 70, 20, 18),
(150, 70, 21, 21),
(151, 70, 23, 40),
(152, 71, 20, 18),
(153, 71, 21, 20),
(154, 71, 23, 40),
(155, 72, 20, 17),
(156, 72, 21, 20),
(157, 72, 23, 40),
(158, 73, 23, 43),
(159, 74, 23, 39),
(160, 75, 23, 43),
(161, 76, 23, 44),
(162, 77, 20, 17),
(163, 77, 21, 20),
(164, 77, 23, 28),
(165, 78, 20, 17),
(166, 78, 21, 21),
(167, 78, 23, 29),
(168, 79, 20, 18),
(169, 79, 21, 21),
(170, 79, 23, 39),
(171, 80, 20, 18),
(172, 80, 21, 21),
(173, 80, 23, 43),
(174, 81, 20, 18),
(175, 81, 21, 21),
(176, 81, 23, 43),
(177, 82, 20, 18),
(178, 82, 21, 20),
(179, 82, 23, 39),
(180, 83, 20, 18),
(181, 83, 21, 20),
(182, 83, 23, 39),
(183, 84, 20, 18),
(184, 84, 21, 20),
(185, 84, 23, 43);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attribute`
--
ALTER TABLE `attribute`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `attribute_value`
--
ALTER TABLE `attribute_value`
  ADD PRIMARY KEY (`id`),
  ADD KEY `attribute_id` (`attribute_id`);

--
-- Indexes for table `banner`
--
ALTER TABLE `banner`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `brand`
--
ALTER TABLE `brand`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `cart_item`
--
ALTER TABLE `cart_item`
  ADD PRIMARY KEY (`id`),
  ADD KEY `prod_id` (`product_variant_id`),
  ADD KEY `prod_id_2` (`product_variant_id`),
  ADD KEY `cart_id` (`cart_id`),
  ADD KEY `product_variant_id` (`product_variant_id`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `coupon`
--
ALTER TABLE `coupon`
  ADD PRIMARY KEY (`id`),
  ADD KEY `code` (`code`);

--
-- Indexes for table `images_product`
--
ALTER TABLE `images_product`
  ADD PRIMARY KEY (`id`),
  ADD KEY `prod_id` (`prod_id`);

--
-- Indexes for table `news`
--
ALTER TABLE `news`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_item`
--
ALTER TABLE `order_item`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_variant_id` (`product_variant_id`),
  ADD KEY `product_id` (`product_variant_id`),
  ADD KEY `product_variant_id_2` (`product_variant_id`);

--
-- Indexes for table `order_status`
--
ALTER TABLE `order_status`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payment_method_id` (`payment_method_id`,`payment_transaction_id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `payment_method`
--
ALTER TABLE `payment_method`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payment_transactions`
--
ALTER TABLE `payment_transactions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`id`),
  ADD KEY `brand_id` (`brand_id`);

--
-- Indexes for table `product_variants`
--
ALTER TABLE `product_variants`
  ADD PRIMARY KEY (`id`),
  ADD KEY `prod_id` (`prod_id`);

--
-- Indexes for table `ratings`
--
ALTER TABLE `ratings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `prod_id` (`prod_id`,`user_id`),
  ADD KEY `prod_id_2` (`prod_id`,`user_id`);

--
-- Indexes for table `role`
--
ALTER TABLE `role`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `store_custom`
--
ALTER TABLE `store_custom`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`,`phone`),
  ADD KEY `email_2` (`email`,`phone`),
  ADD KEY `email_3` (`email`,`phone`);

--
-- Indexes for table `variants_value`
--
ALTER TABLE `variants_value`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_variant_id` (`product_variant_id`,`attribute_id`,`attribute_value_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `attribute`
--
ALTER TABLE `attribute`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `attribute_value`
--
ALTER TABLE `attribute_value`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT for table `banner`
--
ALTER TABLE `banner`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `brand`
--
ALTER TABLE `brand`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `cart_item`
--
ALTER TABLE `cart_item`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=71;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `coupon`
--
ALTER TABLE `coupon`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `images_product`
--
ALTER TABLE `images_product`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=202;

--
-- AUTO_INCREMENT for table `news`
--
ALTER TABLE `news`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `order_item`
--
ALTER TABLE `order_item`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT for table `order_status`
--
ALTER TABLE `order_status`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `payment`
--
ALTER TABLE `payment`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `payment_method`
--
ALTER TABLE `payment_method`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `payment_transactions`
--
ALTER TABLE `payment_transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=116;

--
-- AUTO_INCREMENT for table `product_variants`
--
ALTER TABLE `product_variants`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=85;

--
-- AUTO_INCREMENT for table `ratings`
--
ALTER TABLE `ratings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `role`
--
ALTER TABLE `role`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `store_custom`
--
ALTER TABLE `store_custom`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `variants_value`
--
ALTER TABLE `variants_value`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=186;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
