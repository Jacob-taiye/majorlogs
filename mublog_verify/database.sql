-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Apr 10, 2026 at 11:00 PM
-- Server version: 8.0.45-cll-lve
-- PHP Version: 8.4.19

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `socialma_mub`
--

-- --------------------------------------------------------

--
-- Table structure for table `acct_market_products`
--

CREATE TABLE `acct_market_products` (
  `id` int NOT NULL,
  `external_id` int NOT NULL,
  `category_id` int DEFAULT '0',
  `category_name` varchar(120) DEFAULT '',
  `title` varchar(255) NOT NULL,
  `external_price` decimal(12,2) DEFAULT '0.00',
  `price` decimal(12,2) DEFAULT '0.00',
  `stock` int DEFAULT '0',
  `is_active` tinyint(1) DEFAULT '1',
  `last_synced_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `acct_market_products`
--

INSERT INTO `acct_market_products` (`id`, `external_id`, `category_id`, `category_name`, `title`, `external_price`, `price`, `stock`, `is_active`, `last_synced_at`, `created_at`) VALUES
(1, 833, 2, 'RANDOM COUNTRIES FACEBOOK', 'Random country FACEB00K( 0-30 friend ) YEAR 2023 . UID 6155xxx .  .PLEASE LOG IN WITH VPN IN THE USA TO REDUCE THE RATE OF ACCOUNT BLOCK', 4604.00, 8057.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(2, 834, 2, 'RANDOM COUNTRIES FACEBOOK', 'Random country FACEB00K( 0-30 friend ) . UID 1000xxx. YEAR 2023 . THE MAJORITY OF ACCOUNTS ARE LOCATION IN THE USA.PLEASE LOG IN WITH VPN IN THE USA TO REDUCE THE RATE OF ACCOUNT BLOCK', 5755.00, 10071.25, 424, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(3, 918, 2, 'RANDOM COUNTRIES FACEBOOK', 'Random country FACEB00K ( 0 -30 friend )YEAR 2009-2022. ACCOUNT HAS 1 EMAIL (NO 2FA )', 3453.00, 6042.75, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(4, 919, 2, 'RANDOM COUNTRIES FACEBOOK', 'Random country FACEB00K ( 30-1000 friend )YEAR 2009-2022. ACCOUNT HAS 1 EMAIL (NO 2FA )', 4317.00, 7554.75, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(5, 1400, 2, 'RANDOM COUNTRIES FACEBOOK', 'Random country FACEB00K ( ABOVE 1000 friend )YEAR 2009-2022.  OPENED 2FA .', 9209.00, 16115.75, 951, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(6, 1411, 2, 'RANDOM COUNTRIES FACEBOOK', 'PURE random country FACEB00K ( 30-1k friend ) YEAR 2017-2022 . OPENED 2FA . (R2)', 4892.00, 8561.00, 1431, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(7, 1412, 2, 'RANDOM COUNTRIES FACEBOOK', 'PURE random country FACEB00K ( 0-30 friend ) YEAR 2017-2022 . OPENED 2FA . (R2)', 4317.00, 7554.75, 77, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(8, 863, 3, 'DATING FACEBOOK', 'MALE USA FACEB00K DATING (sharp friends)( YEAR 2009-2024 )(have a low number of friends or have friends outside the US)(activated dating)', 23022.00, 40288.50, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(9, 864, 3, 'DATING FACEBOOK', 'FEMALE USA FACEB00K DATING (sharp friends)( YEAR 2009-2024 ) (have a low number of friends or have friends outside the US)(activated dating)', 23022.00, 40288.50, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(10, 913, 3, 'DATING FACEBOOK', 'FEMALE USA FACEB00K DATING (sharp friends)( YEAR 2009-2024 ) (HAVE A HIGH NUMBER OF FRIENDS) (30-1000 friends) (activated dating)', 28777.00, 50359.75, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(11, 914, 3, 'DATING FACEBOOK', 'MALE USA FACEB00K DATING (sharp friends)( YEAR 2009-2024 ) (HAVE A HIGH NUMBER OF FRIENDS)(30-1000 friends)(activated dating)', 28777.00, 50359.75, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(12, 1285, 3, 'DATING FACEBOOK', 'MALE USA FACEBOOK DATING ACCOUNTS HAVE LIKES AND MATCHES. ( YEAR 2009-2024 ) (have a low number of friends or have friends outside the US)(activated dating)', 28777.00, 50359.75, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(13, 1286, 3, 'DATING FACEBOOK', 'FEMALE USA FACEBOOK DATING ACCOUNTS HAVE LIKES AND MATCHES. ( YEAR 2009-2024 ) (have a low number of friends or have friends outside the US)(activated dating)', 28777.00, 50359.75, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(14, 866, 4, 'COUNTRIES FACEBOOK (BELOW 50 FRIENDS)', 'PURE INDONESIA ADS FACEB00K (0- 30 friends) NO 2FA', 5180.00, 9065.00, 619, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(15, 909, 4, 'COUNTRIES FACEBOOK (BELOW 50 FRIENDS)', 'POLAND COUNTRY FACEB00K ( 0-50 friend ) Almost all accounts are from Poland ) NO 2fa  (YEAR 2009-2021 )', 6331.00, 11079.25, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(16, 1380, 4, 'COUNTRIES FACEBOOK (BELOW 50 FRIENDS)', 'SLOVAKIA COUNTRY FACEB00K(0-30 friend)( No 2fa) The email address is used to log in at HOTMAIL (YEAR 2009-2021)', 6331.00, 11079.25, 2549, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(17, 1415, 4, 'COUNTRIES FACEBOOK (BELOW 50 FRIENDS)', 'PURE INDONESIA ADS FACEB00K (0- 30 friends) (NO 2FA ) YOU CAN LOG IN DIRECTLY WITHOUT EMAIL VERIFICATION ) ( YEAR 2009-2023)', 1439.00, 2518.25, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(18, 35, 5, 'USA FACEBOOK', 'USA FACEB00K (0-5 friends) UID 1000xxx . Many accounts can create pages.', 9209.00, 16115.75, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(19, 622, 5, 'USA FACEBOOK', 'USA FACEB00K (30+ FRIENDS)(real+fake friends mix)(sharp friends)( YEAR 2009-2021 )', 10072.00, 17626.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(20, 800, 5, 'USA FACEBOOK', 'USA faceb00k ( 200 + FRIENDS)(real+fake friendss mix) YEAR 2024-2025 (have many friends from other countries)(Accounts have US profiles but most of the locations are not in the US', 3741.00, 6546.75, 3895, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(21, 844, 5, 'USA FACEBOOK', 'USA 0-5 friend . YEAR 2009-2015 . OPENED 2FA', 8345.00, 14603.75, 2507, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(22, 916, 5, 'USA FACEBOOK', 'USA faceb00k (100+ FRIENDS)(real+fake friendss mix) (sharp friends)  YEAR 2024-2025', 4029.00, 7050.75, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(23, 1425, 5, 'USA FACEBOOK', 'USA FACEB00K (10-1000 FRIENDS)  ( YEAR 2009-2023 )(Almost all accounts have dating function but many accounts have dating function error)  (MANY ACCOUNTS HAVE MESSAGES) )', 9209.00, 16115.75, 96, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(24, 1359, 6, 'COUNTRIES FACEBOOK', 'Czech Republic FACEB00K (30-5000 friend) ( market very good) (Login with US IP to text US marketplace ) (OPENED 2FA )  (YEAR 2009-2021)', 14388.00, 25179.00, 352, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(25, 1382, 6, 'COUNTRIES FACEBOOK', 'GERMANY COUNTRY FACEB00Kk (30-5000 friend) NO 2FA . (YEAR 2009-2021 )', 11511.00, 20144.25, 131, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(26, 1414, 6, 'COUNTRIES FACEBOOK', 'PURE INDONESIA ADS FACEB00K (above 80 friends)(no2fa) ( USE A VPN IN INDONESIA. YOU CAN LOG IN DIRECTLY WITHOUT EMAIL VERIFICATION )  ( YEAR 2009-2023)', 3741.00, 6546.75, 83, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(27, 1424, 6, 'COUNTRIES FACEBOOK', 'PURE INDONESIA ADS FACEB00K ( 500+ friends)(no2fa) ( USE A VPN IN INDONESIA. YOU CAN LOG IN DIRECTLY WITHOUT EMAIL VERIFICATION ) ( YEAR 2009-2023)', 4604.00, 8057.00, 425, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(28, 1246, 7, 'TWITTER(X)', 'Twitterr new account, Registration 2025, Verified by email contains mail password(LOG IN EMAIL AT tinyhost.shop ), opened 2FA ( Followers 30+)', 1727.00, 3022.25, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(29, 1298, 7, 'TWITTER(X)', 'Twitterr new account, Registration 2025 .  0-5 Followers', 288.00, 504.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(30, 1355, 7, 'TWITTER(X)', 'Twitter OLD ACOOUNT. Registration 2013-2019 . 0-5000 Followers', 2014.00, 3524.50, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(31, 1443, 7, 'TWITTER(X)', 'X (TWITTER) CREATED AROUND 1 MONTH, MOSTLY USA, USE HOTMAIL', 288.00, 504.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(32, 147, 17, 'TEXTING APPS', 'TEXT PLUS', 1500.00, 2625.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(33, 148, 17, 'TEXTING APPS', 'TALKATONE', 1800.00, 3150.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(34, 368, 17, 'TEXTING APPS', 'TEXPLUS [YAHOO MAIL]', 2000.00, 3500.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(35, 910, 17, 'TEXTING APPS', 'GOOGLE VOICE', 6500.00, 11375.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(36, 149, 18, 'VPN (Proxy)', 'SHURFSHARK VPN', 3000.00, 5250.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(37, 150, 18, 'VPN (Proxy)', 'PIA VPN Random subscription from 2026 to 2027', 3000.00, 5250.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(38, 151, 18, 'VPN (Proxy)', 'HMA VPN', 2000.00, 3500.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(39, 152, 18, 'VPN (Proxy)', 'IPVANISH VPN Random subscription from 2026 to 2027', 3000.00, 5250.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(40, 153, 18, 'VPN (Proxy)', 'NORD VPN', 2000.00, 3500.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(41, 157, 18, 'VPN (Proxy)', 'EXPRESS VPN', 3000.00, 5250.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(42, 282, 18, 'VPN (Proxy)', 'EXPRESS VPN [LAPTOP ONLY]', 3000.00, 5250.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(43, 1383, 18, 'VPN (Proxy)', 'CYBER GHOST VPN', 2500.00, 4375.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(44, 171, 19, 'AGED INSTAGRAM', 'INSTAGRAM ACCOUNT 2015 - 2020 [0 - 50 FOLLOWERS ]', 2500.00, 4375.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(45, 227, 21, 'PORN SITES', 'PREMIUM PORN HUB', 3000.00, 5250.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(46, 248, 22, 'MOVIE STREAMING APPS', 'NETFLIX ANDROID PHONES ONLY', 2500.00, 4375.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(47, 249, 22, 'MOVIE STREAMING APPS', 'PRIME VIDEO LOGIN (1-6 MONTHS)', 3000.00, 5250.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(48, 1315, 22, 'MOVIE STREAMING APPS', '3 MONTHS APPLE MUSIC', 3500.00, 6125.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(49, 857, 23, 'Tiktok Account', 'TIKTOK UK . CREATION TIME JANUARY 2025 . SPECIALIZING IN CHANNEL CONSTRUCTION .Created over 4 months ago', 1151.00, 2014.25, 1600, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(50, 858, 23, 'Tiktok Account', 'TIKTOK USA . CREATION TIME  2025 . SPECIALIZING IN CHANNEL CONSTRUCTION .Created over 4 months ago', 1151.00, 2014.25, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(51, 859, 23, 'Tiktok Account', 'TIKTOK GERMANY . CREATION TIME JANUARY 2025 . SPECIALIZING IN CHANNEL CONSTRUCTION.Created over 4 months ago', 1151.00, 2014.25, 990, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(52, 860, 23, 'Tiktok Account', 'TIKTOK FRANCE . CREATION TIME JANUARY 2025 . SPECIALIZING IN CHANNEL CONSTRUCTION.Created over 4 months ago', 1151.00, 2014.25, 221, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(53, 1295, 23, 'Tiktok Account', 'TIKTOK JAPAN . CREATION TIME JANUARY 2025 . SPECIALIZING IN CHANNEL CONSTRUCTION.Created over 4 months ago', 863.00, 1510.25, 367, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(54, 1300, 23, 'Tiktok Account', 'TIKTOK ITALY . CREATION TIME JANUARY 2025 . SPECIALIZING IN CHANNEL CONSTRUCTION .Created over 4 months ago', 1151.00, 2014.25, 1914, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(55, 1369, 23, 'Tiktok Account', 'TIKTOK USA . CREATION TIME 2024 . SPECIALIZING IN CHANNEL CONSTRUCTION .', 2878.00, 5036.50, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(56, 1282, 26, 'INSTAGRAM ACCOUNTS', 'Instagram account with 1-10 posts, has undergone multiple unlocks (282), registered via phone, genuine products, temp-mail.io email, opend two-factor authentication.', 2014.00, 3524.50, 526, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(57, 1283, 26, 'INSTAGRAM ACCOUNTS', 'Instagram account with 19-25 posts, has undergone multiple unlocks (282), registered via phone, genuine products, temp-mail.io email, opend two-factor authentication.', 2590.00, 4532.50, 1956, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(58, 1426, 26, 'INSTAGRAM ACCOUNTS', 'Instagram account with 0 posts, registered via phone, genuine products, temp-mail.io email, opend two-factor authentication.', 1151.00, 2014.25, 2242, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(59, 497, 27, 'Facebook new account', 'Facebook New account, Random IP , Include email, Registration >3 day, Personal page has over 200 followers, opened 2FA', 3522.00, 6163.50, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(60, 498, 27, 'Facebook new account', 'Facebook New account, Random IP , Include email, Registration >3 day, Profile File USA, Include profile photo, English name, opened 2FA', 576.00, 1008.00, 2820, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(61, 499, 27, 'Facebook new account', 'Facebook New account, Random IP , Include email, Profile File Hong Kong, Include profile photo(Asian face), Traditional Chinese name, opened 2FA', 576.00, 1008.00, 2160, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(62, 500, 27, 'Facebook new account', 'Facebook New account, Random IP , Include email, Profile File Japan, Include profile photo(Asian face), Japanese name, opened 2FA', 576.00, 1008.00, 1519, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(63, 501, 27, 'Facebook new account', 'Facebook New account, Random IP , Include email, Profile File Taiwan, Include profile photo(Asian face), Traditional Chinese name, opened 2FA', 576.00, 1008.00, 1736, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(64, 906, 27, 'Facebook new account', 'Facebook New account, Random IP , verified by email (Microsoft), Registration >3 day, Profile File USA, Include profile photo, English name, opened 2FA', 961.00, 1681.75, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(65, 1327, 27, 'Facebook new account', 'C-Facebook New account, Registration＞120 day, verified by Gmail(Invalid email). Friends 5-10, 1-5 Post, English name opened 2FA', 2088.00, 3654.00, 9659, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(66, 1328, 27, 'Facebook new account', 'C-Facebook New account, Registration for Android mobile＞120day, verified by email(Hotmail.com). Friends 5-30 1-5 Post, English name opened 2FA', 4176.00, 7308.00, 9430, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(67, 1329, 27, 'Facebook new account', 'C-Facebook New account, Registration for Android mobile＞10 day, verified by email(fviainboxes.com). opened 2FA', 940.00, 1645.00, 4159, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(68, 1330, 27, 'Facebook new account', 'C-Facebook New account, Registration for Android mobile＞20 day, verified by email(fviainboxes.com). opened 2FA', 981.00, 1716.75, 12868, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(69, 1331, 27, 'Facebook new account', 'C-Facebook New account, Registration for Android mobile＞10 day, add to email(fviainboxes.com). opened 2FA', 981.00, 1716.75, 9032, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(70, 1332, 27, 'Facebook new account', 'C-Facebook New account, Registration for Android mobile＞30 day, verified by email(fviainboxes.com). opened 2FA', 1023.00, 1790.25, 3124, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(71, 1333, 27, 'Facebook new account', 'C-Facebook New account, Registration for Android mobile＞15 day, add to email(fviainboxes.com). opened 2FA', 1023.00, 1790.25, 46165, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(72, 1334, 27, 'Facebook new account', 'C-Facebook New account, Registration for Android mobile＞60 day, verified by email(fviainboxes.com). opened 2FA', 1148.00, 2009.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(73, 1335, 27, 'Facebook new account', 'C-Facebook New account, Registration for Android mobile＞30 day, add to email(fviainboxes.com). opened 2FA', 1044.00, 1827.00, 265644, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(74, 1336, 27, 'Facebook new account', 'C-Facebook New account, Registration for Android mobile＞90 day, verified by email(fviainboxes.com). opened 2FA', 1190.00, 2082.50, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(75, 1337, 27, 'Facebook new account', 'C-Facebook New account, Registration for Android mobile＞120 day, verified by email(fviainboxes.com). opened 2FA', 1253.00, 2192.75, 158560, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(76, 1338, 27, 'Facebook new account', 'C-Facebook New account, Registration for Android mobile ＞180 day, verified by email(fviainboxes.com). opened 2FA', 1671.00, 2924.25, 421825, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(77, 1392, 27, 'Facebook new account', 'Facebook account(Profile File USA), Random IP , verified by email (Microsoft), Registration &gt;3 day, 200+ followers, Include profile photo, English name, opened 2FA', 2401.00, 4201.75, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(78, 511, 28, 'Facebook old account', 'USA(Real account), registration 2007-2024, friend 0-30(A few accounts have many friends), verified by email ,Some accounts may not be USA,opened 2FA', 12167.00, 21292.25, 353, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(79, 512, 28, 'Facebook old account', 'Random country, Registration 2022-2024, Invalid email, Most contain posts, opened 2FA', 4162.00, 7283.50, 1889, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(80, 1242, 28, 'Facebook old account', 'Poland, registration 2007-2024, verified by email (Microsoft), opened 2FA', 8645.00, 15128.75, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(81, 1377, 28, 'Facebook old account', 'Czech Republic, registration 2007-2024, verified by email (Microsoft), opened 2FA', 13448.00, 23534.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(82, 1413, 28, 'Facebook old account', 'Random country, registration 2007-2024, verified by email (Microsoft), opened 2FA', 7364.00, 12887.00, 1380, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(83, 1417, 28, 'Facebook old account', 'Indonesia(Real account), registration 2007-2022(UID1000XXX), verified by email (Microsoft), opened 2FA', 10086.00, 17650.50, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(84, 1431, 28, 'Facebook old account', 'Register account, Vietnam IP, Registration 2007-2023(UID1000X), verified by email (Microsoft), Friends 0-30, opened 2FA', 7308.00, 12789.00, 3536, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(85, 1435, 28, 'Facebook old account', 'Register account, Random IP, Registration 2007-2023(UID1000X), verified by email (Microsoft), Friends 0-30, opened 2FA', 6264.00, 10962.00, 5944, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(86, 519, 29, 'Facebook old account Include friends', 'Random country(Real account), Registration 2007-2022, friend 30-100, verified by email (Microsoft or domain email) contains mail password, opened 2FA', 8325.00, 14568.75, 627, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(87, 520, 29, 'Facebook old account Include friends', 'Random country(Real account), Registration 2007-2022, friend 100+, verified by email (Microsoft or domain email) contains mail password, opened 2FA', 8965.00, 15688.75, 718, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(88, 521, 29, 'Facebook old account Include friends', 'Random country(Real account), Registration 2007-2024, friend 1000-3000, verified by email (Microsoft or domain email) contains mail password, opened 2FA', 19211.00, 33619.25, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(89, 522, 29, 'Facebook old account Include friends', 'Random country(Real account), Registration 2007-2024, friend 3000+, verified by email (Microsoft or domain email) contains mail password, opened 2FA', 25614.00, 44824.50, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(90, 526, 29, 'Facebook old account Include friends', 'USA account, created 2007-2024, friend 0-5000(Includes real USA friends and friends from other countries), Invalid email, opened 2FA', 12807.00, 22412.25, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(91, 530, 29, 'Facebook old account Include friends', 'Indonesia(Real account), registration 2008-2023, Friends 30+, verified by email , Include bait cookie(sb=xxx; datr=xxxx), NO 2FA', 3842.00, 6723.50, 897, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(92, 532, 29, 'Facebook old account Include friends', 'Random country(Real account), registration 2008-2023, Friends 0-5000, Most contain posts, No email , open 2FA', 7364.00, 12887.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(93, 533, 29, 'Facebook old account Include friends', 'Random country(Real account), registration 2008-2024, Friends 0-5000, Most contain posts, verified by email , open 2FA', 13127.00, 22972.25, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(94, 534, 29, 'Facebook old account Include friends', 'Europe(Real account), registration 2008-2023, Mainly from England, France, Germany, Italy...... Friends 0-5000, verified by email , open 2FA', 20812.00, 36421.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(95, 718, 29, 'Facebook old account Include friends', 'Philippines(Real account), registration 2008-2023, UID 1000-10009, Friends 0-5000, no email, no 2FA, No after-sales service, Effective＞99%, Only cookie login, no mobile login', 4176.00, 7308.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(96, 808, 29, 'Facebook old account Include friends', 'USA account, created 2007-2024, friend 0-5000(Includes real USA friends and friends from other countries), Including emails(Microsoft), open 2FA', 22413.00, 39222.75, 618, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(97, 809, 29, 'Facebook old account Include friends', 'Random country(Real account), registration 2008-2024, Friends 0-5000, verified by email , NO 2FA', 5763.00, 10085.25, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(98, 908, 29, 'Facebook old account Include friends', 'Indonesia(Real account), registration 2008-2023, Friends 0-5000, verified by email (Microsoft, 99% only one email), NO 2FA. Password error protection only; no other issues will be handled!!!', 8353.00, 14617.75, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(99, 917, 29, 'Facebook old account Include friends', 'Indonesia(Real account), registration 2008-2023, Friends 0-5000, Add to email (Microsoft), NO 2FA. Password error protection only; no other issues will be handled!!!', 5742.00, 10048.50, 4795, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(100, 1238, 29, 'Facebook old account Include friends', 'Register account, Random IP, Profile File USA, verified by email(Microsoft or domain email), Friends 100+(Most of the friends are just profiles of individuals from the USA), opened 2FA', 5283.00, 9245.25, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(101, 1239, 29, 'Facebook old account Include friends', 'Register account, Random IP, Profile File USA, verified by email(Microsoft or domain email), Friends 200+(Most of the friends are just profiles of individuals from the USA), opened 2FA', 6244.00, 10927.00, 1428, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(102, 1270, 29, 'Facebook old account Include friends', 'Philipins(Real account), registration 2008-2023, Friends 0-5000, Add to email (Microsoft), NO 2FA. Password error protection only; no other issues will be handled!!!', 7308.00, 12789.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(103, 1372, 29, 'Facebook old account Include friends', 'Register account, Random IP,  Registration 2024-2025, Profile File USA, verified by email(Microsoft or domain email mailvn.xyz), Friends 100+(Most of the friends are just profiles of individuals from the USA), opened 2FA', 6724.00, 11767.00, 241, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(104, 1398, 29, 'Facebook old account Include friends', 'Random country(Real account), registration 2008-2024, Friends 30+, verified by email , NO 2FA', 5763.00, 10085.25, 500, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(105, 1399, 29, 'Facebook old account Include friends', 'Germany(DE), registration 2008-2024, Friends 30+, verified by email , open 2FA', 16970.00, 29697.50, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(106, 1418, 29, 'Facebook old account Include friends', 'Indonesia(Real account), registration 2007-2022(UID1000XXX), Friends 10-100, verified by email (Microsoft), opened 2FA', 11526.00, 20170.50, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(107, 1419, 29, 'Facebook old account Include friends', 'Indonesia(Real account), registration 2007-2022(UID1000XXX), Friends 100+, verified by email (Microsoft), opened 2FA', 12487.00, 21852.25, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(108, 1428, 29, 'Facebook old account Include friends', 'Register account, Random IP, Registration 2025, verified by email, Friends 500+, 30-60 Post, Large number of posts and frequent daily interactions, opened 2FA', 14199.00, 24848.25, 2636, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(109, 1429, 29, 'Facebook old account Include friends', 'Register account, Vietnam IP, Registration 2018, verified by email (Microsoft), Friends 50+, frequent daily interactions, opened 2FA', 18376.00, 32158.00, 296, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(110, 1430, 29, 'Facebook old account Include friends', 'Register account, Vietnam IP, Registration 2007-2023(UID1000X), verified by email (Microsoft), Friends 100+, opened 2FA', 10441.00, 18271.75, 2079, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(111, 1432, 29, 'Facebook old account Include friends', 'Register account, Vietnam IP, Registration 2007-2023(UID1000X), verified by email (Microsoft), Friends 30+, opened 2FA', 8353.00, 14617.75, 2514, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(112, 1433, 29, 'Facebook old account Include friends', 'Register account, Random IP, Registration 2007-2023(UID1000X), verified by email (Microsoft), Friends 500+, opened 2FA', 15661.00, 27406.75, 477, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(113, 1434, 29, 'Facebook old account Include friends', 'Register account, Random IP, Registration 2007-2023(UID1000X), verified by email (Microsoft), Friends 30-500, opened 2FA', 9397.00, 16444.75, 509, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(114, 1441, 29, 'Facebook old account Include friends', 'Indonesia(Real account), registration 2008-2023(UID1000X), Friends 0-5000, Invalid email, NO 2FA. Include bait cookie(sb=xxx; datr=xxxx),No after-sales service', 3759.00, 6578.25, 1445, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(115, 1442, 29, 'Facebook old account Include friends', 'Thailand(Real account), registration 2008-2023(UID1000X), Friends 0-5000, Invalid email, NO 2FA. Include bait cookie(sb=xxx; datr=xxxx),No after-sales service', 4594.00, 8039.50, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(116, 1241, 31, 'Facebook BM/Ads/Page', 'Random country, registration 2008-2024, ads live(limit $50-$250),Friends 0-5000, Able to create public homepages, verified by email , no 2FA', 5763.00, 10085.25, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(117, 1436, 31, 'Facebook BM/Ads/Page', 'Register account, Random IP, Registration 2007-2023(UID1000X), verified by email (Microsoft), Public page has been created, Friends 500+, opened 2FA', 25058.00, 43851.50, 1898, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(118, 1437, 31, 'Facebook BM/Ads/Page', 'Register account, Random IP, Registration 2007-2023(UID1000X), verified by email (Microsoft), Public page has been created, Friends 100+, opened 2FA', 14617.00, 25579.75, 2679, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(119, 1438, 31, 'Facebook BM/Ads/Page', 'Register account, Random IP, Registration 2007-2023(UID1000X), verified by email (Microsoft), Public page has been created, Friends 30-100, opened 2FA', 10441.00, 18271.75, 3208, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(120, 1439, 31, 'Facebook BM/Ads/Page', 'Register account, Random IP, Registration 2022-2025, verified by email (Microsoft), Public page has been created, Friends 0-5000, opened 2FA', 8353.00, 14617.75, 4884, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(121, 1440, 31, 'Facebook BM/Ads/Page', 'Register account, Random IP, Registration 2007-2023(UID1000X), verified by email (Microsoft), Public page has been created, Friends 0-30 opened 2FA', 7308.00, 12789.00, 5086, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(122, 551, 32, 'Twitter(X)', 'Twitter account, Registration 2009-2026, Followers 10000+(True followers, no robots), Verified by email contains mail password, May contain adult content', 168094.00, 294164.50, 2, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(123, 552, 32, 'Twitter(X)', 'Twitter account, Registration 2009-2026, Followers 20000+(True followers, no robots), Verified by email contains mail password, May contain adult content', 336189.00, 588330.75, 1, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(124, 554, 32, 'Twitter(X)', 'Twitter old account, Registration 2009-2020, Followers 10-50, Verified by email contains mail password(hotmail.com/mail.tm), opened 2FA', 2561.00, 4481.75, 304, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(125, 555, 32, 'Twitter(X)', 'Twitter old account, Registration 2009-2022, Include Token, Error rate &lt; 1%, Not replace, Only token login!', 800.00, 1400.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(126, 556, 32, 'Twitter(X)', 'Twitter old account, Registration 2009-2020, Followers 50+, Verified by email contains mail password, opened 2FA', 4803.00, 8405.25, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(127, 557, 32, 'Twitter(X)', 'Twitter old account, Registration 2009-2023, Followers 500+, Verified by email contains mail password, opened 2FA', 12807.00, 22412.25, 1082, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(128, 558, 32, 'Twitter(X)', 'Twitter old account, Registration 2009-2023, Followers 1000+, Verified by email contains mail password, opened 2FA', 25614.00, 44824.50, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(129, 559, 32, 'Twitter(X)', 'Twitter old account, Registration 2009-2023, Followers 2000+, Verified by email contains mail password, opened 2FA', 48027.00, 84047.25, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(130, 560, 32, 'Twitter(X)', 'Twitter old account, Registration 2009-2023, Followers 3000+, Verified by email contains mail password, opened 2FA', 76843.00, 134475.25, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(131, 561, 32, 'Twitter(X)', 'Twitter old account, Registration 2009-2023, Followers 5000+, Verified by email contains mail password, opened 2FA', 112063.00, 196110.25, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(132, 562, 32, 'Twitter(X)', 'Twitter old account, Registration 2009-2020, Followers 100-200, Verified by email contains mail password, opened 2FA', 5763.00, 10085.25, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(133, 563, 32, 'Twitter(X)', 'Twitter old account, Registration 2009-2020, Followers 300-500, Verified by email contains mail password, opened 2FA', 9605.00, 16808.75, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(134, 865, 32, 'Twitter(X)', 'Twitter old account, Registration 2021-2024, Verified by email contains mail password(hotmail.com/mail.tm), opened 2FA, Include token', 1441.00, 2521.75, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(135, 876, 32, 'Twitter(X)', 'Twitter old account, Registration 2009-2020, Followers 200-300, Verified by email contains mail password, opened 2FA', 8004.00, 14007.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(136, 1288, 32, 'Twitter(X)', 'Twitter old account, Registration 2009-2024, Verified by email(hotmail.com/mail.tm) and phone, opened 2FA, Include token', 1921.00, 3361.75, 2928, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(137, 1390, 32, 'Twitter(X)', 'Twitter old account, Registration 2009-2023, Followers 8000+, Verified by email contains mail password, opened 2FA', 144081.00, 252141.75, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(138, 929, 34, 'TikTok', 'Clone tiktok Brazil (BR) 2 months-MAIL DIE', 209.00, 365.75, 2263, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(139, 930, 34, 'TikTok', 'Clone tiktok Brazil (BR) 3 months - MAIL LIVE Oauth2', 449.00, 785.75, 117, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(140, 931, 34, 'TikTok', 'Tiktok ANH (GB) reg 5 months- Hotmail live-OAUTH2', 449.00, 785.75, 13870, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(141, 932, 34, 'TikTok', 'Tiktok ANH (GB,UK) reg 4 months - MAIL DIE', 209.00, 365.75, 1333, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(142, 933, 34, 'TikTok', 'Tiktok Canada (CA) 5 months - MAIL DIE', 209.00, 365.75, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(143, 934, 34, 'TikTok', 'Tiktok Canada (CA) 5 months - MAIL LIVE- Oauth2', 449.00, 785.75, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(144, 935, 34, 'TikTok', 'Tiktok South Korea 3 Tmonths - MAIL LIVE  Oauth2', 449.00, 785.75, 1082, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(145, 936, 34, 'TikTok', 'Tiktok Indonesia 4 months - MAIL DIE', 209.00, 365.75, 4488, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(146, 937, 34, 'TikTok', 'Tiktok South Korea - HOTMAIL DIE -5 months', 209.00, 365.75, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(147, 938, 34, 'TikTok', 'Tiktok Indonesia 8 months - MAIL LIVE- Oauth2', 449.00, 785.75, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(148, 939, 34, 'TikTok', 'Tiktok Italy -10 months - MAIL LIVE- Oauth2', 449.00, 785.75, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(149, 940, 34, 'TikTok', 'Tiktok Mexico (MX) 5 months - MAIL LIVE- Oauth2', 449.00, 785.75, 588, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(150, 942, 34, 'TikTok', 'Tiktok (Russia) reg 4 months - MAIL DIE', 271.00, 474.25, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(151, 943, 34, 'TikTok', 'Tiktok Japan  - MAIL LIVE - OAUTH2', 449.00, 785.75, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(152, 944, 34, 'TikTok', 'Tiktok Philippines 4 months |- MAIL DIE', 209.00, 365.75, 2017, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(153, 945, 34, 'TikTok', 'Tiktok France reg 4 months - MAIL DIE', 271.00, 474.25, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(154, 946, 34, 'TikTok', 'Tiktok France reg trên 5 months -Hotmail LIVE OAUTH2', 449.00, 785.75, 9444, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(155, 947, 34, 'TikTok', 'Tiktok Singapore 4 months - MAIL DIE', 209.00, 365.75, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(156, 948, 34, 'TikTok', 'Tiktok Thailand 4 months - MAIL DIE', 209.00, 365.75, 1764, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(157, 949, 34, 'TikTok', 'Tiktok Thailand 8 months - MAIL LIVE- Oauth2', 449.00, 785.75, 839, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(158, 950, 34, 'TikTok', 'Tiktok Spain(ES) reg 4 months - MAIL DIE', 271.00, 474.25, 5755, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(159, 951, 34, 'TikTok', 'Tiktok Spain reg  10 months - Hotmail live OAUTH2', 449.00, 785.75, 1295, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(160, 952, 34, 'TikTok', 'Tiktok United Arab Emirates (UAE) 3 months - MAIL LIVE- Oauth2', 449.00, 785.75, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(161, 953, 34, 'TikTok', 'Tiktok Vietnam 3 months - HOTMAIL LIVE OAUTH2', 282.00, 493.50, 30628, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(162, 954, 34, 'TikTok', 'Tiktok Germany(DE) reg 4 months - MAIL DIE', 209.00, 365.75, 1586, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(163, 955, 34, 'TikTok', 'Tiktok Germany(DE) reg 5 months - Hotmail live OAUTH2', 449.00, 785.75, 8362, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(164, 956, 34, 'TikTok', 'Tiktok Saudi Arabia 3 months - MAIL LIVE- Oauth2', 449.00, 785.75, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(165, 596, 36, 'textPlus', 'textPlus account, Including email(yahoo.com), free unlimited texting to US and Canada. Only mobile application login is supported', 3842.00, 6723.50, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(166, 903, 36, 'textPlus', 'textPlus account, Including email(Microsoft), free unlimited texting to US and Canada(Must use USA IP,). Only mobile application login is supported,', 3842.00, 6723.50, 59, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(167, 927, 37, 'HotMail', 'Hotmail.com OAuth2 [IMAP/POP3] Live 12-36 months (Skip 7 days, Registration 1-3 months )', 69.00, 120.75, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(168, 1410, 37, 'HotMail', 'Hotmail.com OAuth2 [IMAP/POP3] Live 12-36 months (Skip 7 days)', 73.00, 127.75, 79749, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(169, 1423, 37, 'HotMail', 'HOTMAIL US TRUSTED LIVE 6-12 MONTHS (POP/IMAP )  OAUTH2', 52.00, 91.00, 52800, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(170, 819, 39, 'NEW FACEBOOK  ACCOUNT CREATED ABOUT 1 YEAR AGO', 'FACEBOOK NEW ACCOUNT CREATED ABOUT 3 MONTHS AGO ( 100+ FRIENDS ) YEAR 2025', 2590.00, 4532.50, 3315, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(171, 877, 39, 'NEW FACEBOOK  ACCOUNT CREATED ABOUT 1 YEAR AGO', 'FACEBOOK NEW ACCOUNT CREATED ABOUT 3 MONTHS AGO ( 0- 30 FRIENDS ) . INTERACTIVE ACCOUNT. YEAR 2025', 2014.00, 3524.50, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(172, 878, 39, 'NEW FACEBOOK  ACCOUNT CREATED ABOUT 1 YEAR AGO', 'FACEBOOK NEW ACCOUNT CREATED ABOUT 3 MONTHS AGO ( 30 - 5000 FRIENDS ) . INTERACTIVE ACCOUNT. YEAR 2025', 2302.00, 4028.50, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(173, 921, 39, 'NEW FACEBOOK  ACCOUNT CREATED ABOUT 1 YEAR AGO', 'FACEBOOK NEW ACCOUNT CREATED ABOUT 3 MONTHS AGO ( 0 - 30FRIENDS ) .  YEAR 2025', 1727.00, 3022.25, 40, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(174, 1284, 39, 'NEW FACEBOOK  ACCOUNT CREATED ABOUT 1 YEAR AGO', 'USA FACEBOOK (0-5 friend ) . REGISTER ABOUT 1 MONTH IN ADVANCE . Account located in the USA', 1151.00, 2014.25, 94, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(175, 1386, 39, 'NEW FACEBOOK  ACCOUNT CREATED ABOUT 1 YEAR AGO', 'FACEBOOK NEW ACCOUNT CREATED ABOUT 3 MONTHS AGO ( 10+ FRIENDS ) . OPENED 2FA . ACCOUNTS WITH MORE THAN 15 POSTS . YEAR 2025', 2590.00, 4532.50, 1969, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(176, 1273, 61, 'Instagram', 'Instagram account, Registered 2024-2025, Domain email(email may be invalid.), Open 2FA, Unknown email verification not replaced!', 3132.00, 5481.00, 4343, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(177, 1275, 61, 'Instagram', 'Instagram account, Registered 2015-2022, Domain email(email may be invalid.), 0-4 post, followers 100+, Open 2FA, Unknown email verification not replaced!', 15661.00, 27406.75, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(178, 1277, 61, 'Instagram', 'Instagram account, Registered 2015-2022, Domain email(email may be invalid.), 5-100 post, Open 2FA, Unknown email verification not replaced!', 15661.00, 27406.75, 5, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(179, 1291, 61, 'Instagram', 'Instagram account, Registered 2024-2025, Domain email(firstmail.ltd), umber confirmed, followers 500+, Open 2FA', 6724.00, 11767.00, 337, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(180, 1393, 61, 'Instagram', 'Instagram account, Registered＞30 day , Domain email(temp-mail.io), followers 50+, Open 2FA', 3138.00, 5491.50, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(181, 1394, 61, 'Instagram', 'Instagram account, Registered＞30 day , Domain email(temp-mail.io), followers 100+, Open 2FA', 3618.00, 6331.50, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(182, 1395, 61, 'Instagram', 'Instagram account, Registered＞30 day , Domain email(temp-mail.io), followers 250+, Open 2FA', 4803.00, 8405.25, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(183, 1396, 61, 'Instagram', 'Instagram account, Registered＞30 day , Domain email(temp-mail.io), followers 500+, Open 2FA', 6083.00, 10645.25, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(184, 1397, 61, 'Instagram', 'Instagram account, Registered＞30 day , Domain email(temp-mail.io), followers 1000+, Open 2FA', 14408.00, 25214.00, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(185, 1444, 61, 'Instagram', 'Instagram account, Registered2007-2020 , verified by email, Open 2FA', 4322.00, 7563.50, 12, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(186, 1445, 61, 'Instagram', 'Instagram account, Registered 2024-2025, Domain email(firstmail.ltd), confirmed by number, followers 50+, Open 2FA', 4162.00, 7283.50, 1904, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(187, 1446, 61, 'Instagram', 'Instagram account, Registered 2024-2025, Domain email(firstmail.ltd), confirmed by number, followers 100+, Open 2FA', 4643.00, 8125.25, 932, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(188, 1447, 61, 'Instagram', 'Instagram account, Registered 2024-2025, Domain email(firstmail.com,emailfake.com,temp-mail.io,gmx.com, email may be invalid.), confirmed by number, followers 100+, Open 2FA', 4643.00, 8125.25, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(189, 1448, 61, 'Instagram', 'Instagram account, Registered 2024-2025, Domain email(firstmail.ltd), confirmed by number, followers 250+, Open 2FA', 5603.00, 9805.25, 708, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(190, 1449, 61, 'Instagram', 'Instagram account, Registered 2024-2025, Domain email(firstmail.ltd), confirmed by number, followers 1000+, Open 2FA', 15689.00, 27455.75, 239, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(191, 1360, 62, 'Gmail', 'Gmail account, Registered 2010-2020,  old YouTube channel has been created, There is no after-sales service for mobile phone number verification', 6682.00, 11693.50, 684, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(192, 1361, 62, 'Gmail', 'Gmail account, Registered 2006-2015,  Almost all of them are English names, There is no after-sales service for mobile phone number verification', 4803.00, 8405.25, 0, 1, '2026-04-10 16:31:58', '2026-04-09 23:59:15'),
(193, 1362, 62, 'Gmail', 'Gmail account, Registered 2006-2018, There is no after-sales service for mobile phone number verification', 3550.00, 6212.50, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(194, 1363, 62, 'Gmail', 'Gmail account, Registered 2006-2019, There is no after-sales service for mobile phone number verification', 3967.00, 6942.25, 246, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(195, 1374, 62, 'Gmail', 'Gmail account(USA), Registered 2023-2024, open 2FA, There is no after-sales service for mobile phone number verification', 3967.00, 6942.25, 2724, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(196, 1375, 62, 'Gmail', 'Gmail account(USA), Registered 2006-2009, There is no after-sales service for mobile phone number verification', 5638.00, 9866.50, 1857, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(197, 1427, 63, 'AI Tool', 'Grok A.I Super', 7194.00, 12589.50, 815, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(198, 1371, 64, 'FACEBOOK HAS MANY POSTS', 'FACEBOOK ACCOUNT ( 100+ friends)  HAS NUMEROUS POSTS SPREAD OVER MONTHLY PERIODS FROM 2024 TO 2026 (creation year  2024)', 14388.00, 25179.00, 159, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(199, 1379, 65, 'LinkedIn', 'New LinkedIn account, invalid email address, No after-sales service, open 2FA', 2177.00, 3809.75, 16, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(200, 1391, 65, 'LinkedIn', 'LinkedIn account(2025), Includes email, open 2FA', 4483.00, 7845.25, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(201, 1376, 66, 'Google voice', 'Google voice account, Can send or receive text messages or phone calls from the United States/Canada. Open 2FA', 19211.00, 33619.25, 0, 1, '2026-04-10 21:38:59', '2026-04-09 23:59:15'),
(1985, 1453, 39, 'NEW FACEBOOK  ACCOUNT CREATED ABOUT 1 YEAR AGO', 'FACEBOOK ACCOUNT ( 500+ FRIENDS ) (HAVE 10 OR MORE POSTS)  YEAR 2025 .OPENED 2FA', 4317.00, 7554.75, 276, 1, '2026-04-10 21:38:59', '2026-04-10 16:31:58'),
(2012, 1450, 69, 'PREMIUM VPN', 'EXPRESS VPN FOR, IOS, Android & PC - 2 Device Combo Valid for 6 month', 3500.00, 6125.00, 31, 1, '2026-04-10 21:38:59', '2026-04-10 16:31:58'),
(2013, 1451, 69, 'PREMIUM VPN', 'Nord VPN FOR, IOS, Android & PC - 2 Device Combo ❤️', 4000.00, 7000.00, 10, 1, '2026-04-10 21:38:59', '2026-04-10 16:31:58'),
(2014, 1452, 69, 'PREMIUM VPN', 'HMA VPN FOR, IOS, Android & PC - 2 Device Combo', 4000.00, 7000.00, 9, 1, '2026-04-10 21:38:59', '2026-04-10 16:31:58'),
(2191, 1454, 39, 'NEW FACEBOOK  ACCOUNT CREATED ABOUT 1 YEAR AGO', 'FACEBOOK ACCOUNT  ( 30+ FRIENDS ) . YEAR 2025-2027 . OPENED 2FA UID 6157xxx .Get your email code at TEMPMAIL.PLUS', 1439.00, 2518.25, 754, 1, '2026-04-10 21:38:59', '2026-04-10 19:25:52'),
(2192, 1455, 39, 'NEW FACEBOOK  ACCOUNT CREATED ABOUT 1 YEAR AGO', 'FACEBOOK  ACCOUNT  ( 0 - 5FRIENDS ) . YEAR 2025-2026 . (OPENED 2FA)( UID 6157xxx ) (Get your email code at TEMPMAIL.PLUS)', 863.00, 1510.25, 992, 1, '2026-04-10 21:38:59', '2026-04-10 19:25:52');

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int NOT NULL,
  `username` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` enum('super_admin','admin','moderator') COLLATE utf8mb4_unicode_ci DEFAULT 'admin',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `last_login` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `username`, `password`, `email`, `role`, `created_at`, `last_login`) VALUES
(1, 'admin_muba', '$2y$10$CiYRaEMSDuTBSyGoJ3BC9O88fW9dgt4Jnck4SFf8V7o6iHEmyApiS', 'Mubarakadejumo@gmail.com', '', '2026-02-19 15:20:27', '2026-04-10 21:55:44');

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `id` int NOT NULL,
  `message` text COLLATE utf8mb4_general_ci NOT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `formats`
--

CREATE TABLE `formats` (
  `id` int NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `template` text COLLATE utf8mb4_general_ci NOT NULL,
  `price` decimal(10,2) DEFAULT '0.00',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `formats`
--

INSERT INTO `formats` (`id`, `name`, `template`, `price`, `created_at`) VALUES
(3, 'Cvg', 'Cvhj', 1.00, '2026-04-03 20:57:10');

-- --------------------------------------------------------

--
-- Table structure for table `galleries`
--

CREATE TABLE `galleries` (
  `id` int UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `images` text COLLATE utf8mb4_general_ci NOT NULL,
  `price` decimal(10,2) DEFAULT '0.00',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `link` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `social_categories`
--

CREATE TABLE `social_categories` (
  `id` int NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `price` decimal(10,2) DEFAULT '0.00',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `social_categories`
--

INSERT INTO `social_categories` (`id`, `title`, `price`, `created_at`) VALUES
(49, 'facebook', 1000.00, '2026-04-03 19:58:16'),
(50, 'Facebook', 1000.00, '2026-04-03 20:59:09'),
(51, 'Instagram', 10000.00, '2026-04-03 21:00:35'),
(52, 'Instagram', 10000.00, '2026-04-03 21:00:35'),
(53, 'Instagram', 10000.00, '2026-04-03 21:04:36'),
(54, 'Instagram', 10000.00, '2026-04-03 21:04:37'),
(60, 'USA  Facebook less than 30 friends', 5500.00, '2026-04-07 16:39:06'),
(61, 'Uk tiktok 0-10 followers', 1200.00, '2026-04-07 16:46:51'),
(62, 'INSTAGRAM WITH  POSTS', 3800.00, '2026-04-07 16:59:55'),
(64, 'HOTMAIL', 1200.00, '2026-04-07 17:10:30'),
(65, 'RANDOM OLD FACEBOOK', 6000.00, '2026-04-07 17:22:26');

-- --------------------------------------------------------

--
-- Table structure for table `social_columns`
--

CREATE TABLE `social_columns` (
  `id` int NOT NULL,
  `category_id` int DEFAULT NULL,
  `column_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `social_columns`
--

INSERT INTO `social_columns` (`id`, `category_id`, `column_name`) VALUES
(49, 49, 'grvtdg'),
(50, 50, 'USA Facebook can create more age related'),
(51, 51, 'USA Instagram 2015-2022  1000+ followers put what you want put next'),
(52, 52, 'USA Instagram 2015-2022  1000+ followers put what you want put next'),
(53, 53, 'USA Instagram 2015-2022  1000+ followers put what you want put next'),
(54, 54, 'USA Instagram 2015-2022  1000+ followers put what you want put next'),
(60, 60, 'Email'),
(61, 60, 'password'),
(62, 60, 'cookie'),
(63, 60, '2FA'),
(64, 61, 'format: username | password | email | email password | recovery email .... Warranty login first time'),
(65, 62, 'UID|Pass|2FA|Cookie|Email'),
(67, 64, 'Email|email password| Recovery email'),
(68, 65, 'UID|Pass||EMAIL|PassEmail|Recover email|Cookies');

-- --------------------------------------------------------

--
-- Table structure for table `social_logins`
--

CREATE TABLE `social_logins` (
  `id` int NOT NULL,
  `category_id` int DEFAULT NULL,
  `data_json` text COLLATE utf8mb4_general_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `social_logins`
--

INSERT INTO `social_logins` (`id`, `category_id`, `data_json`) VALUES
(207, 60, '{\"Email\":\"61575576904986\",\"password\":\"WHauuRySOp\",\"cookie\":\"vpd=v1%3B583x355x1;fbl_st=101536889%3BT%3A29381379;locale=en_US;ps_l=1;xs=20:e7jHwNbIwAUnzA:2:1745567283:-1:-1;fr=0ThZAwPTWMdhNWCwO.AWfht81TOH-ozl9UoucQ8FkoTCvnKQJI_nAeVQUqx2yB79YY7yY.BoCz4e..AAA.0.0.BpEZTM.AWdFi3Bu0CCu4kjec5XnhJ98B1g;pas=61575576904986%3AktZ60oyQkb;sb=iPSoaB-zZEIRp0QiDqLhyN0D;wl_cbv=v2%3Bclient_version%3A2980%3Btimestamp%3A1762857551;datr=Hj4LaNLzbqDsk1VjjR_achL9;c_user=61575576904986;ps_n=1;x-referer=eyJyIjoiL2NvbmZpcm1lbWFpbC5waHA%2FZW1haWxfY2hhbmdlZCZzb2Z0PWhqayIsImgiOiIvY29uZmlybWVtYWlsLnBocD9lbWFpbF9jaGFuZ2VkJnNvZnQ9aGprIiwicyI6Im0ifQ%3D%3D|sedjizzhxebv8@dwir.swarthmore.site|pass|\",\"2FA\":\"EVFA ODUO HE6C VUDB QVGJ 4TXZ QYWI DS6V\"}'),
(210, 61, '{\"format: username | password | email | email password | recovery email .... Warranty login first time\":\"user3454350603592|@L961vn93Ikxny|MariKaczenka0380@hotmail.com|Tlnew26promax@|marikaczenka0380223@mailbackup.live\"}'),
(211, 61, '{\"format: username | password | email | email password | recovery email .... Warranty login first time\":\"user51047843199817|@L89juwP5rG4zt|maikovisi2348@hotmail.com|Tlnew26promax@|maikovisi234843e@mailbackup.live\"}'),
(212, 61, '{\"format: username | password | email | email password | recovery email .... Warranty login first time\":\"user4307275530010|@L709hdfgsaoXx|marianasteph3310@hotmail.com|Tlnew26promax@|marianasteph3310lmt@mailbackup.live\"}'),
(213, 61, '{\"format: username | password | email | email password | recovery email .... Warranty login first time\":\"user4974084965997|@L22Y6i7u7pWyS|lidunkarosal4161@hotmail.com|Tlnew26promax@|lidunkarosal4161eq9@mailbackup.live\"}'),
(216, 64, '{\"Email|email password| Recovery email\":\"myiam1758@outlook.com|imZYnBvCwhux|myiam1758.tulaex@fviainboxes.com\"}'),
(217, 64, '{\"Email|email password| Recovery email\":\"shoshanah47273@outlook.com|WjEx6idDUbGA|shoshanah47273.tulalh@fviainboxes.com\"}'),
(218, 64, '{\"Email|email password| Recovery email\":\"timothydavis7779@outlook.com|nszDV0xxMmpb|timothydavis7779g99@mailtula.live\"}'),
(219, 64, '{\"Email|email password| Recovery email\":\"cherylmorris8095@outlook.com|a68klr1Xq|cherylmorris8095ha1@mailtula.live|\"}'),
(220, 64, '{\"Email|email password| Recovery email\":\"cherylmorris8095@outlook.com|a68klr1Xq|cherylmorris8095ha1@mailtula.live|\"}'),
(221, 64, '{\"Email|email password| Recovery email\":\"dillonmorris9287@outlook.com|gSqtzGBNAFMFd|dillonmorris92879xc@mailtula.live|\"}'),
(222, 64, '{\"Email|email password| Recovery email\":\"michaelterry3761@outlook.com|qBPD3JfT|michaelterry37618fj@mailtula.live|\"}'),
(223, 64, '{\"Email|email password| Recovery email\":\"russellpeterson7938@outlook.com|zEMeNoRSJS|russellpeterson79389al@mailtula.live|\"}'),
(224, 64, '{\"Email|email password| Recovery email\":\"catasillero8578@outlook.com|zYgFjY3AZJ8N|catasillero8578.tulas9@fviamail.work\"}'),
(225, 64, '{\"Email|email password| Recovery email\":\"glennah10515@outlook.com|juanitomyqia6298|glennah10515.tulaoz@fviamail.work\"}'),
(226, 64, '{\"Email|email password| Recovery email\":\"kulistanmo8080@outlook.com|QzYvSu4oTXXb|kulistanmo8080.tulanm@fviainboxes.com\"}'),
(227, 64, '{\"Email|email password| Recovery email\":\"myrickh52881@outlook.com|dejonkdppr49422|myrickh52881.tulaty@fviadropinbox.com\"}'),
(228, 64, '{\"Email|email password| Recovery email\":\"siberth69@outlook.com|1uWxcKDWltXj|siberth69.tulaau@fviadropinbox.com\"}'),
(229, 65, '{\"UID|Pass||EMAIL|PassEmail|Recover email|Cookies\":\"100071284477090|SMLmgqQAgihSNCj||embergossamertvssc78771@hotmail.com|oCrToPPDPl3826|embergossamertvssc78771cec@mailbackup.live|wd=1920x937;xs=34:GcJwVMfibiEO4g:2:1766587598:-1:-1;c_user=100071284477090;fr=1c9Ch7ms2RN5wwqsT.AWdQaebInJ5g3AUyS77ejNFMt8bfFCmjUnEMcz2H4Lm_EOqMO9w.BpS_y-..AAA.0.0.BpS_y-.AWddWcEkYuoxQ6xo0xTZn4T6wrw;datr=s7RLaYKRro600_w4Pm0Vjpvy;sb=tbRLaVG0d1wNO-VfKA2xAYEQ;m_pixel_ratio=1;ps_l=1;ps_n=1;locale=ar_AR;pas=100071284477090%3AtlYjeMSxu2;dbln=%7B%22100071284477090%22%3A%22ZUDPr6dv%22%7D\"}'),
(230, 65, '{\"UID|Pass||EMAIL|PassEmail|Recover email|Cookies\":\"100024440889546|SML0k8fjfUoNRfN||flarewaterfordymjjt94337@hotmail.com|Tulanew@2026z|flarewaterfordymjjt943377h1@mailbackup.live|wd=1920x937;xs=34:GTI6zhMY3BNCmw:2:1766678302:-1:-1;datr=GRZMaUvgooztLOvBzCrfx5cl;fr=19KvG96TIMMFXWlRo.AWcSLx01JsE8vXpKoDKawaZL_QROEf6YTua44SUVvBB47_2rgpU.BpTV8R..AAA.0.0.BpTV8R.AWdAXtTn1Ie8lj1oibHb5TV1vUw;sb=LxZMaSVDwYGGelkHhmeHDmRR;m_pixel_ratio=1;c_user=100024440889546;dbln=%7B%22100024440889546%22%3A%22alyImjN2%22%7D\"}');

-- --------------------------------------------------------

--
-- Table structure for table `tools`
--

CREATE TABLE `tools` (
  `id` int NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `link` text COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `price` decimal(10,2) DEFAULT '0.00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `topups`
--

CREATE TABLE `topups` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_method` varchar(50) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'flutterwave',
  `transaction_ref` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `topups`
--

INSERT INTO `topups` (`id`, `user_id`, `amount`, `payment_method`, `transaction_ref`, `status`, `created_at`) VALUES
(1, 1, 100.00, 'flutterwave', 'topup_1_1771515606617', 'completed', '2026-02-19 15:42:15'),
(2, 7, 5000.00, 'flutterwave', 'topup_7_1772484314187', 'completed', '2026-03-02 20:51:08'),
(3, 7, 3000.00, 'flutterwave', 'topup_7_1772502056081', 'completed', '2026-03-03 01:43:23'),
(4, 7, 4000.00, 'flutterwave', 'topup_7_1772503507691', 'completed', '2026-03-03 02:07:06'),
(5, 7, 3000.00, 'flutterwave', 'topup_7_1772544816904', 'completed', '2026-03-03 13:36:03'),
(6, 2, 500.00, 'flutterwave', 'topup_2_1772722137853', 'completed', '2026-03-05 14:50:03'),
(7, 25, 5000.00, 'flutterwave', 'topup_25_1772744312733', 'completed', '2026-03-05 21:00:44'),
(8, 35, 5000.00, 'flutterwave', 'topup_35_1772765260582', 'completed', '2026-03-06 10:48:54'),
(9, 35, 20000.00, 'flutterwave', 'topup_35_1772943120577', 'completed', '2026-03-08 12:13:29'),
(10, 28, 3500.00, 'flutterwave', 'topup_28_1773357311724', 'completed', '2026-03-12 23:16:54'),
(11, 28, 3500.00, 'flutterwave', 'topup_28_1773357815371', 'completed', '2026-03-12 23:28:43'),
(12, 28, 3500.00, 'flutterwave', 'topup_28_1773411644548', 'completed', '2026-03-13 14:22:39'),
(13, 28, 7000.00, 'flutterwave', 'topup_28_1773433330777', 'completed', '2026-03-13 20:23:24'),
(14, 53, 1500.00, 'flutterwave', 'topup_53_1773633393636', 'completed', '2026-03-16 03:58:37'),
(15, 53, 500.00, 'flutterwave', 'topup_53_1773633770279', 'completed', '2026-03-16 04:03:59'),
(16, 58, 4000.00, 'flutterwave', 'topup_58_1773651586185', 'completed', '2026-03-16 09:00:49'),
(17, 58, 1500.00, 'flutterwave', 'topup_58_1773652840023', 'completed', '2026-03-16 09:22:10'),
(18, 54, 1500.00, 'flutterwave', 'topup_54_1773657296333', 'completed', '2026-03-16 10:36:27'),
(19, 58, 1500.00, 'flutterwave', 'topup_58_1773657318246', 'completed', '2026-03-16 10:36:47'),
(20, 54, 2000.00, 'flutterwave', 'topup_54_1773657606862', 'completed', '2026-03-16 10:42:10'),
(21, 67, 1500.00, 'flutterwave', 'topup_67_1773702035837', 'completed', '2026-03-16 23:01:52'),
(22, 75, 5000.00, 'flutterwave', 'topup_75_1773890283968', 'completed', '2026-03-19 03:19:28'),
(23, 75, 1500.00, 'flutterwave', 'topup_75_1773891586530', 'completed', '2026-03-19 03:40:55'),
(24, 58, 3500.00, 'flutterwave', 'topup_58_1773995165598', 'completed', '2026-03-20 08:28:33'),
(25, 28, 3000.00, 'flutterwave', 'topup_28_1774011946742', 'completed', '2026-03-20 13:08:40'),
(26, 67, 2000.00, 'flutterwave', 'topup_67_1774025942320', 'completed', '2026-03-20 17:00:26'),
(27, 28, 500.00, 'flutterwave', 'topup_28_1774043203087', 'completed', '2026-03-20 21:48:05'),
(28, 28, 3500.00, 'flutterwave', 'topup_28_1774077096000', 'completed', '2026-03-21 07:13:29'),
(29, 58, 5000.00, 'flutterwave', 'topup_58_1774230481119', 'completed', '2026-03-23 01:49:09'),
(30, 28, 3500.00, 'flutterwave', 'topup_28_1774302289975', 'completed', '2026-03-23 21:46:11'),
(31, 54, 5000.00, 'flutterwave', 'topup_54_1774337383362', 'completed', '2026-03-24 07:30:59'),
(32, 76, 1500.00, 'flutterwave', 'topup_76_1774343840285', 'completed', '2026-03-24 09:18:38'),
(33, 76, 2000.00, 'flutterwave', 'topup_76_1774344097531', 'completed', '2026-03-24 09:22:33'),
(34, 54, 3500.00, 'flutterwave', 'topup_54_1774599049530', 'completed', '2026-03-27 08:11:59'),
(35, 28, 2500.00, 'flutterwave', 'topup_28_1774609648958', 'completed', '2026-03-27 11:09:07'),
(36, 2, 100.00, 'korapay', 'topup_2_1775246099018', 'completed', '2026-04-03 19:56:08'),
(37, 8, 100.00, 'korapay', 'topup_8_1775301872034', 'completed', '2026-04-04 11:25:21'),
(38, 390, 500.00, 'korapay', 'topup_390_1775567431694', 'completed', '2026-04-07 13:13:11'),
(39, 97, 500.00, 'korapay', 'topup_97_1775569133894', 'completed', '2026-04-07 13:41:15'),
(40, 190, 1000.00, 'korapay', 'topup_190_1775582666313', 'completed', '2026-04-07 17:25:43'),
(41, 551, 5000.00, 'korapay', 'topup_551_1775585806427', 'completed', '2026-04-07 18:17:58'),
(42, 390, 1000.00, 'korapay', 'topup_390_1775601040872', 'completed', '2026-04-07 22:34:09'),
(43, 390, 1000.00, 'korapay', 'topup_390_1775619104697', 'completed', '2026-04-08 03:33:56'),
(44, 390, 1000.00, 'korapay', 'topup_390_1775642699076', 'completed', '2026-04-08 10:05:50'),
(45, 390, 300.00, 'korapay', 'topup_390_1775673679407', 'completed', '2026-04-08 18:43:54'),
(46, 97, 1000.00, 'korapay', 'topup_97_1775684002293', 'completed', '2026-04-08 21:36:48'),
(47, 279, 3800.00, 'korapay', 'topup_279_1775737162426', 'completed', '2026-04-09 12:20:23'),
(48, 563, 10000.00, 'korapay', 'topup_563_1775774498927', 'completed', '2026-04-09 22:44:55'),
(49, 393, 4000.00, 'korapay', 'topup_393_1775784009421', 'completed', '2026-04-10 01:21:41'),
(50, 393, 5000.00, 'korapay', 'topup_393_1775784325988', 'completed', '2026-04-10 01:27:38');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `username` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `type` enum('topup','purchase','refund') COLLATE utf8mb4_general_ci NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `description` longtext COLLATE utf8mb4_general_ci,
  `status` enum('completed','pending','failed') COLLATE utf8mb4_general_ci DEFAULT 'completed',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `link` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `user_id`, `username`, `type`, `amount`, `description`, `status`, `created_at`, `link`) VALUES
(212, 2, '', 'topup', 100.00, 'Top-up via Korapay | Ref: topup_2_1775246099018', 'completed', '2026-04-03 19:56:08', NULL),
(213, 2, 'taiye jacobs', 'topup', 5000.00, 'Admin Manual Deposit', 'completed', '2026-04-03 19:59:43', NULL),
(214, 2, 'taiye jacobs', 'purchase', 1000.00, 'Purchased 1 facebook(s). Details:\n{\"grvtdg\":\"fdfd\"}', 'completed', '2026-04-03 19:59:56', NULL),
(215, 2, '', 'purchase', 500.00, 'Purchased tool: gggg', 'completed', '2026-04-03 20:02:30', 'https://github.com/search?q=+simplyjaiye+mublog_social&type=repositories'),
(216, 2, '', 'purchase', 500.00, 'Purchased format: working', 'completed', '2026-04-03 20:16:36', NULL),
(217, 2, '', 'purchase', 500.00, 'Purchased gallery: kk', 'completed', '2026-04-03 20:17:49', 'https://arena.ai/?chat-modality=code&mode=direct'),
(218, 8, '', '', 320.00, 'fb OTP number', 'completed', '2026-04-04 10:56:59', NULL),
(219, 8, '', '', 320.00, 'Auto-refund: Provider balance low.', '', '2026-04-04 10:57:01', NULL),
(220, 8, '', 'topup', 100.00, 'Top-up via Korapay | Ref: topup_8_1775301872034', 'completed', '2026-04-04 11:25:21', NULL),
(221, 5, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-04 15:22:24', NULL),
(222, 5, '', '', 350.00, 'Auto-refund: No numbers available for this service. Try another.', '', '2026-04-04 15:22:27', NULL),
(223, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 12:14:16', NULL),
(224, 171, '', 'purchase', 1530.00, 'Boost order #55487951: service #522 — 300 units', '', '2026-04-05 12:29:45', NULL),
(225, 171, '', 'purchase', 5780.00, 'Boost order #55488898: service #523 — 1000 units', '', '2026-04-05 12:55:50', NULL),
(226, 171, '', '', 6221.00, 'tg OTP number', 'completed', '2026-04-05 12:58:39', NULL),
(227, 171, '', '', 6221.00, 'User cancelled', '', '2026-04-05 12:59:04', NULL),
(228, 171, '', '', 6221.00, 'tg OTP number', 'completed', '2026-04-05 12:59:18', NULL),
(229, 171, '', '', 6221.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 12:59:24', NULL),
(230, 171, '', '', 6221.00, 'tg OTP number', 'completed', '2026-04-05 12:59:38', NULL),
(231, 171, '', '', 6221.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 12:59:41', NULL),
(232, 171, '', '', 6221.00, 'tg OTP number', 'completed', '2026-04-05 13:00:49', NULL),
(233, 171, '', '', 6221.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 13:00:56', NULL),
(234, 171, '', '', 6221.00, 'tg OTP number', 'completed', '2026-04-05 13:00:56', NULL),
(235, 171, '', '', 6221.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 13:00:58', NULL),
(236, 171, '', '', 6221.00, 'tg OTP number', 'completed', '2026-04-05 13:00:58', NULL),
(237, 171, '', '', 6221.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 13:01:01', NULL),
(238, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 13:01:01', NULL),
(239, 171, '', '', 5631.00, 'tg OTP number', 'completed', '2026-04-05 13:01:52', NULL),
(240, 171, '', '', 5631.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 13:01:59', NULL),
(241, 171, '', '', 5631.00, 'tg OTP number', 'completed', '2026-04-05 13:02:10', NULL),
(242, 171, '', '', 5631.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 13:02:14', NULL),
(243, 171, '', '', 5631.00, 'tg OTP number', 'completed', '2026-04-05 13:02:50', NULL),
(244, 171, '', '', 5631.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 13:02:57', NULL),
(245, 171, '', 'purchase', 903.00, 'Boost order #55489243: service #7733 — 2500 units', '', '2026-04-05 13:06:44', NULL),
(246, 171, '', 'purchase', 722.00, 'Boost order #55489467: service #7733 — 2000 units', '', '2026-04-05 13:13:25', NULL),
(247, 171, '', '', 280.00, 'tg OTP number', 'completed', '2026-04-05 13:21:59', NULL),
(248, 171, '', '', 280.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 13:22:09', NULL),
(249, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 13:22:14', NULL),
(250, 171, '', '', 350.00, 'User cancelled', '', '2026-04-05 13:24:52', NULL),
(251, 171, '', '', 280.00, 'tg OTP number', 'completed', '2026-04-05 13:25:04', NULL),
(252, 171, '', '', 280.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 13:25:20', NULL),
(253, 171, '', '', 10428.00, 'wa OTP number', 'completed', '2026-04-05 13:46:48', NULL),
(254, 171, '', '', 10428.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 13:46:57', NULL),
(255, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 13:47:58', NULL),
(256, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 13:48:00', NULL),
(257, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 13:49:15', NULL),
(258, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 13:49:17', NULL),
(259, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 13:49:22', NULL),
(260, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 13:49:24', NULL),
(261, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 13:49:24', NULL),
(262, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 13:49:26', NULL),
(263, 171, '', '', 10428.00, 'wa OTP number', 'completed', '2026-04-05 13:52:33', NULL),
(264, 171, '', '', 10428.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 13:52:37', NULL),
(265, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 13:53:40', NULL),
(266, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 13:53:43', NULL),
(267, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 13:54:23', NULL),
(268, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 13:54:30', NULL),
(269, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 13:54:44', NULL),
(270, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 13:54:47', NULL),
(271, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 13:54:48', NULL),
(272, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 13:54:50', NULL),
(273, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 13:55:32', NULL),
(274, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 13:55:35', NULL),
(275, 171, '', '', 10428.00, 'wa OTP number', 'completed', '2026-04-05 13:56:07', NULL),
(276, 171, '', '', 10428.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 13:56:17', NULL),
(277, 171, '', 'purchase', 1.00, 'Purchased format: Cvg', 'completed', '2026-04-05 13:57:48', NULL),
(278, 171, '', '', 10428.00, 'wa OTP number', 'completed', '2026-04-05 14:02:03', NULL),
(279, 171, '', 'purchase', 291.00, 'Boost order #55491553: service #6946 — 100 units', '', '2026-04-05 14:14:02', NULL),
(280, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 14:39:43', NULL),
(281, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 14:47:56', NULL),
(282, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 14:52:52', NULL),
(283, 171, '', '', 6221.00, 'tg OTP number', 'completed', '2026-04-05 14:55:11', NULL),
(284, 171, '', '', 6221.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 14:55:14', NULL),
(285, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 14:56:46', NULL),
(286, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:04:10', NULL),
(287, 171, '', '', 280.00, 'tg OTP number', 'completed', '2026-04-05 15:09:02', NULL),
(288, 171, '', '', 280.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:09:07', NULL),
(289, 171, '', '', 280.00, 'tg OTP number', 'completed', '2026-04-05 15:09:19', NULL),
(290, 171, '', '', 280.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:09:22', NULL),
(291, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:09:57', NULL),
(292, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:10:00', NULL),
(293, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:10:05', NULL),
(294, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:10:08', NULL),
(295, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 15:23:26', NULL),
(296, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:23:28', NULL),
(297, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 15:23:37', NULL),
(298, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:23:39', NULL),
(299, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 15:24:28', NULL),
(300, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:24:30', NULL),
(301, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 15:24:33', NULL),
(302, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:24:36', NULL),
(303, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 15:24:36', NULL),
(304, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:24:39', NULL),
(305, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 15:24:49', NULL),
(306, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:24:51', NULL),
(307, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 15:26:02', NULL),
(308, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:26:11', NULL),
(309, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 15:26:25', NULL),
(310, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:26:27', NULL),
(311, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 15:27:58', NULL),
(312, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:28:00', NULL),
(313, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 15:31:39', NULL),
(314, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:31:41', NULL),
(315, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 15:31:55', NULL),
(316, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:31:58', NULL),
(317, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:33:02', NULL),
(318, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:33:09', NULL),
(319, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:33:14', NULL),
(320, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:33:17', NULL),
(321, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:33:22', NULL),
(322, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:33:24', NULL),
(323, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:33:32', NULL),
(324, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:33:34', NULL),
(325, 171, '', '', 260.00, 'go OTP number', 'completed', '2026-04-05 15:33:53', NULL),
(326, 171, '', '', 260.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:33:56', NULL),
(327, 171, '', '', 280.00, 'tg OTP number', 'completed', '2026-04-05 15:34:05', NULL),
(328, 171, '', '', 280.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:34:08', NULL),
(329, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:34:32', NULL),
(330, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:34:34', NULL),
(331, 171, '', '', 280.00, 'tg OTP number', 'completed', '2026-04-05 15:34:38', NULL),
(332, 171, '', '', 280.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:34:41', NULL),
(333, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:34:47', NULL),
(334, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:34:49', NULL),
(335, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:34:49', NULL),
(336, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:34:52', NULL),
(337, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:43:01', NULL),
(338, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:43:08', NULL),
(339, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:43:14', NULL),
(340, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:43:17', NULL),
(341, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:43:17', NULL),
(342, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:43:19', NULL),
(343, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:43:19', NULL),
(344, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:43:22', NULL),
(345, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:43:22', NULL),
(346, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:43:24', NULL),
(347, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:43:35', NULL),
(348, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:43:38', NULL),
(349, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 15:44:06', NULL),
(350, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:44:09', NULL),
(351, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 15:44:34', NULL),
(352, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:44:38', NULL),
(353, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 15:44:38', NULL),
(354, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:44:41', NULL),
(355, 171, '', 'purchase', 291.00, 'Boost order #55494557: service #6946 — 100 units', '', '2026-04-05 15:45:54', NULL),
(356, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:48:00', NULL),
(357, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:48:04', NULL),
(358, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:48:12', NULL),
(359, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:48:15', NULL),
(360, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:48:39', NULL),
(361, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:48:42', NULL),
(362, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:50:32', NULL),
(363, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:50:34', NULL),
(364, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:50:41', NULL),
(365, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:50:45', NULL),
(366, 171, '', '', 270.00, 'ds OTP number', 'completed', '2026-04-05 15:50:48', NULL),
(367, 171, '', '', 270.00, 'User cancelled', '', '2026-04-05 15:50:59', NULL),
(368, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:51:02', NULL),
(369, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:51:06', NULL),
(370, 171, '', '', 280.00, 'tg OTP number', 'completed', '2026-04-05 15:51:11', NULL),
(371, 171, '', '', 280.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:51:14', NULL),
(372, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:51:19', NULL),
(373, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:51:22', NULL),
(374, 171, '', '', 260.00, 'go OTP number', 'completed', '2026-04-05 15:51:46', NULL),
(375, 171, '', '', 260.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:51:49', NULL),
(376, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:51:53', NULL),
(377, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:51:56', NULL),
(378, 171, '', '', 270.00, 'ds OTP number', 'completed', '2026-04-05 15:52:25', NULL),
(379, 171, '', '', 270.00, 'User cancelled', '', '2026-04-05 15:52:56', NULL),
(380, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:52:59', NULL),
(381, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:53:03', NULL),
(382, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:53:06', NULL),
(383, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:53:09', NULL),
(384, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:53:09', NULL),
(385, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:53:11', NULL),
(386, 171, '', '', 280.00, 'tg OTP number', 'completed', '2026-04-05 15:53:11', NULL),
(387, 171, '', '', 280.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:53:14', NULL),
(388, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:53:30', NULL),
(389, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:53:32', NULL),
(390, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:54:07', NULL),
(391, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:54:09', NULL),
(392, 171, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:54:09', NULL),
(393, 171, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:54:12', NULL),
(394, 425, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 15:56:17', NULL),
(395, 425, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:56:19', NULL),
(396, 425, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 15:56:22', NULL),
(397, 425, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:56:24', NULL),
(398, 425, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:57:30', NULL),
(399, 425, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:57:32', NULL),
(400, 425, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:57:35', NULL),
(401, 425, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:57:37', NULL),
(402, 425, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:57:37', NULL),
(403, 425, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:57:40', NULL),
(404, 425, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:57:42', NULL),
(405, 425, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:57:44', NULL),
(406, 425, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 15:59:01', NULL),
(407, 425, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 15:59:05', NULL),
(408, 425, '', '', 10428.00, 'wa OTP number', 'completed', '2026-04-05 16:06:11', NULL),
(409, 425, '', '', 10428.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 16:06:14', NULL),
(410, 425, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 16:08:41', NULL),
(411, 425, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 16:08:43', NULL),
(412, 425, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 16:08:43', NULL),
(413, 425, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 16:08:45', NULL),
(414, 425, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 16:11:02', NULL),
(415, 425, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 16:11:08', NULL),
(416, 425, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 16:11:22', NULL),
(417, 425, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 16:11:24', NULL),
(418, 425, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 16:11:29', NULL),
(419, 425, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 16:11:31', NULL),
(420, 425, '', '', 350.00, 'wa OTP number', 'completed', '2026-04-05 16:11:41', NULL),
(421, 425, '', '', 350.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 16:11:44', NULL),
(422, 425, '', '', 10428.00, 'wa OTP number', 'completed', '2026-04-05 16:12:03', NULL),
(423, 425, '', '', 10428.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 16:12:10', NULL),
(424, 171, '', 'purchase', 422.00, 'Boost order #55495504: service #7696 — 1200 units', '', '2026-04-05 16:14:29', NULL),
(425, 171, '', '', 10428.00, 'wa OTP number', 'completed', '2026-04-05 16:15:23', NULL),
(426, 171, '', '', 10428.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 16:15:25', NULL),
(427, 171, '', '', 10428.00, 'wa OTP number', 'completed', '2026-04-05 16:15:33', NULL),
(428, 171, '', '', 10428.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 16:15:35', NULL),
(429, 171, '', '', 10428.00, 'wa OTP number', 'completed', '2026-04-05 16:53:54', NULL),
(430, 171, '', '', 10428.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 16:54:08', NULL),
(431, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 18:12:19', NULL),
(432, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 18:12:22', NULL),
(433, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 18:12:25', NULL),
(434, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 18:12:30', NULL),
(435, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 18:12:30', NULL),
(436, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 18:12:33', NULL),
(437, 171, '', '', 1100.00, 'zy OTP number', 'completed', '2026-04-05 18:12:38', NULL),
(438, 171, '', '', 1100.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 18:12:40', NULL),
(439, 171, '', '', 987.00, 'fb OTP number', 'completed', '2026-04-05 18:12:51', NULL),
(440, 171, '', '', 987.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 18:12:55', NULL),
(441, 171, '', '', 804.00, 'abc OTP number', 'completed', '2026-04-05 18:13:13', NULL),
(442, 171, '', '', 804.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 18:13:17', NULL),
(443, 171, '', '', 6828.00, 'wa OTP number', 'completed', '2026-04-05 18:13:25', NULL),
(444, 171, '', '', 6828.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 18:13:29', NULL),
(445, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 19:04:48', NULL),
(446, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 19:04:50', NULL),
(447, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 19:05:04', NULL),
(448, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 19:05:14', NULL),
(449, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-05 20:14:20', NULL),
(450, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-05 20:14:23', NULL),
(451, 171, '', 'purchase', 361.00, 'Boost order #55505635: service #7733 — 1000 units', '', '2026-04-05 20:37:53', NULL),
(452, 171, '', 'purchase', 361.00, 'Boost order #55505660: service #7733 — 1000 units', '', '2026-04-05 20:38:26', NULL),
(453, 171, '', 'purchase', 3610.00, 'Boost order #55505700: service #7733 — 10000 units', '', '2026-04-05 20:39:16', NULL),
(454, 171, '', 'purchase', 7650.00, 'Boost order: service #522 — 1500 units', 'pending', '2026-04-05 20:41:07', NULL),
(455, 171, '', 'topup', 7650.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-05 20:41:07', NULL),
(456, 171, '', 'purchase', 5100.00, 'Boost order: service #522 — 1000 units', 'pending', '2026-04-05 20:41:18', NULL),
(457, 171, '', 'topup', 5100.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-05 20:41:19', NULL),
(458, 171, '', 'purchase', 7650.00, 'Boost order: service #522 — 1500 units', 'pending', '2026-04-05 20:42:02', NULL),
(459, 171, '', 'topup', 7650.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-05 20:42:02', NULL),
(460, 171, '', 'purchase', 7650.00, 'Boost order: service #522 — 1500 units', 'pending', '2026-04-05 20:42:07', NULL),
(461, 171, '', 'topup', 7650.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-05 20:42:07', NULL),
(462, 171, '', 'purchase', 5100.00, 'Boost order: service #522 — 1000 units', 'pending', '2026-04-05 20:43:01', NULL),
(463, 171, '', 'topup', 5100.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-05 20:43:02', NULL),
(464, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-06 04:59:11', NULL),
(465, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-06 04:59:15', NULL),
(466, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-06 04:59:19', NULL),
(467, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-06 04:59:22', NULL),
(468, 171, '', 'purchase', 10200.00, 'Boost order: service #522 — 2000 units', 'pending', '2026-04-06 05:07:01', NULL),
(469, 171, '', 'topup', 10200.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-06 05:07:01', NULL),
(470, 171, '', 'purchase', 10200.00, 'Boost order: service #522 — 2000 units', 'pending', '2026-04-06 05:07:04', NULL),
(471, 171, '', 'topup', 10200.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-06 05:07:05', NULL),
(472, 171, '', 'purchase', 10200.00, 'Boost order: service #522 — 2000 units', 'pending', '2026-04-06 05:10:34', NULL),
(473, 171, '', 'topup', 10200.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-06 05:10:34', NULL),
(474, 171, '', 'purchase', 10200.00, 'Boost order: service #522 — 2000 units', 'pending', '2026-04-06 05:20:51', NULL),
(475, 171, '', 'topup', 10200.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-06 05:20:52', NULL),
(476, 171, '', 'purchase', 1020.00, 'Boost order #55523116: service #522 — 200 units', '', '2026-04-06 05:20:58', NULL),
(477, 171, '', 'purchase', 5100.00, 'Boost order: service #522 — 1000 units', 'pending', '2026-04-06 05:23:24', NULL),
(478, 171, '', 'topup', 5100.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-06 05:23:24', NULL),
(479, 171, '', 'purchase', 2550.00, 'Boost order #55523162: service #522 — 500 units', '', '2026-04-06 05:23:34', NULL),
(480, 171, '', 'purchase', 300.00, 'Boost order #55523362: service #9001 — 100 units', '', '2026-04-06 05:32:23', NULL),
(481, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-06 08:02:14', NULL),
(482, 171, '', '', 2388.00, 'Auto-refund: Provider error: NO_BALANCE', '', '2026-04-06 08:02:16', NULL),
(483, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-06 08:02:20', NULL),
(484, 171, '', '', 2388.00, 'Auto-refund: Provider error: NO_BALANCE', '', '2026-04-06 08:02:23', NULL),
(485, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-06 08:02:23', NULL),
(486, 171, '', '', 2388.00, 'Auto-refund: Provider error: NO_BALANCE', '', '2026-04-06 08:02:25', NULL),
(487, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-06 08:02:25', NULL),
(488, 171, '', '', 2388.00, 'Auto-refund: Provider error: NO_BALANCE', '', '2026-04-06 08:02:27', NULL),
(489, 171, '', 'purchase', 1360.00, 'Boost order: service #908 — 1000 units', 'pending', '2026-04-06 08:04:40', NULL),
(490, 171, '', 'topup', 1360.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-06 08:04:40', NULL),
(491, 171, '', 'purchase', 680.00, 'Boost order: service #908 — 500 units', 'pending', '2026-04-06 08:04:49', NULL),
(492, 171, '', 'topup', 680.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-06 08:04:49', NULL),
(493, 171, '', 'purchase', 272.00, 'Boost order #55527749: service #908 — 200 units', '', '2026-04-06 08:04:56', NULL),
(494, 171, '', 'purchase', 272.00, 'Boost order: service #908 — 200 units', 'pending', '2026-04-06 08:05:20', NULL),
(495, 171, '', 'topup', 272.00, 'Auto-refund: You have active order with this link. Please wait until order being completed.', 'completed', '2026-04-06 08:05:21', NULL),
(496, 171, '', 'purchase', 272.00, 'Boost order: service #908 — 200 units', 'pending', '2026-04-06 08:06:18', NULL),
(497, 171, '', 'topup', 272.00, 'Auto-refund: You have active order with this link. Please wait until order being completed.', 'completed', '2026-04-06 08:06:18', NULL),
(498, 171, '', 'purchase', 272.00, 'Boost order #55527826: service #908 — 200 units', '', '2026-04-06 08:07:39', NULL),
(499, 171, '', 'purchase', 409.00, 'Boost order: service #908 — 300 units', 'pending', '2026-04-06 08:11:26', NULL),
(500, 171, '', 'topup', 409.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-06 08:11:27', NULL),
(501, 171, '', 'purchase', 395.00, 'Boost order: service #908 — 290 units', 'pending', '2026-04-06 08:11:44', NULL),
(502, 171, '', 'topup', 395.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-06 08:11:44', NULL),
(503, 171, '', 'purchase', 340.00, 'Boost order: service #908 — 250 units', 'pending', '2026-04-06 08:11:51', NULL),
(504, 171, '', 'topup', 340.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-06 08:11:52', NULL),
(505, 171, '', 'purchase', 272.00, 'Boost order: service #908 — 200 units', 'pending', '2026-04-06 08:11:59', NULL),
(506, 171, '', 'topup', 272.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-06 08:12:00', NULL),
(507, 425, '', 'purchase', 255.00, 'Boost order: service #917 — 300 units', 'pending', '2026-04-06 08:13:11', NULL),
(508, 425, '', 'topup', 255.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-06 08:13:11', NULL),
(509, 425, '', 'purchase', 170.00, 'Boost order: service #917 — 200 units', 'pending', '2026-04-06 08:13:18', NULL),
(510, 425, '', 'topup', 170.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-06 08:13:19', NULL),
(511, 425, '', 'purchase', 85.00, 'Boost order: service #917 — 100 units', 'pending', '2026-04-06 08:13:27', NULL),
(512, 425, '', 'topup', 85.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-06 08:13:27', NULL),
(513, 425, '', 'purchase', 1360.00, 'Boost order: service #908 — 1000 units', 'pending', '2026-04-06 10:49:53', NULL),
(514, 425, '', 'topup', 1360.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-06 10:49:53', NULL),
(515, 425, '', 'purchase', 136.00, 'Boost order: service #908 — 100 units', 'pending', '2026-04-06 10:49:59', NULL),
(516, 425, '', 'topup', 136.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-06 10:50:00', NULL),
(517, 425, '', 'purchase', 429.00, 'Boost order: service #910 — 210 units', 'pending', '2026-04-06 10:50:22', NULL),
(518, 425, '', 'topup', 429.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-06 10:50:23', NULL),
(519, 425, '', 'purchase', 1020.00, 'Boost order: service #902 — 100 units', 'pending', '2026-04-06 10:50:45', NULL),
(520, 425, '', 'topup', 1020.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-06 10:50:46', NULL),
(521, 171, '', '', 4599.00, 'wa OTP number', 'completed', '2026-04-06 11:43:11', NULL),
(522, 171, '', '', 4599.00, 'Auto-refund: Provider balance low.', '', '2026-04-06 11:43:13', NULL),
(523, 171, '', '', 10428.00, 'wa OTP number', 'completed', '2026-04-06 16:16:23', NULL),
(524, 171, '', '', 10428.00, 'Auto-refund: Provider balance low.', '', '2026-04-06 16:16:25', NULL),
(525, 171, '', 'purchase', 1020.00, 'Boost order: service #504 — 200 units', 'pending', '2026-04-06 16:16:59', NULL),
(526, 171, '', 'topup', 1020.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-06 16:16:59', NULL),
(527, 171, '', '', 10428.00, 'wa OTP number', 'completed', '2026-04-06 16:58:03', NULL),
(528, 171, '', '', 10428.00, 'Auto-refund: Provider balance low.', '', '2026-04-06 16:58:06', NULL),
(529, 171, '', '', 164.00, 'wh OTP number', 'completed', '2026-04-06 16:58:09', NULL),
(530, 171, '', '', 164.00, 'User cancelled', '', '2026-04-06 16:58:18', NULL),
(531, 171, '', '', 5631.00, 'tg OTP number', 'completed', '2026-04-06 16:58:27', NULL),
(532, 171, '', '', 5631.00, 'Auto-refund: Provider balance low.', '', '2026-04-06 16:58:31', NULL),
(533, 171, '', '', 3984.00, 'fb OTP number', 'completed', '2026-04-06 16:58:42', NULL),
(534, 171, '', '', 3984.00, 'User cancelled', '', '2026-04-06 16:58:52', NULL),
(535, 171, '', '', 10428.00, 'wa OTP number', 'completed', '2026-04-06 16:58:59', NULL),
(536, 171, '', '', 10428.00, 'Auto-refund: Provider balance low.', '', '2026-04-06 16:59:02', NULL),
(537, 171, '', 'purchase', 1088.00, 'Boost order: service #908 — 800 units', 'pending', '2026-04-06 17:00:09', NULL),
(538, 171, '', 'topup', 1088.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-06 17:00:09', NULL),
(539, 171, '', 'purchase', 123.00, 'Boost order: service #908 — 90 units', 'pending', '2026-04-06 17:00:17', NULL),
(540, 171, '', 'topup', 123.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-06 17:00:18', NULL),
(541, 171, '', 'purchase', 1360.00, 'Boost order: service #908 — 1000 units', 'pending', '2026-04-06 17:00:57', NULL),
(542, 171, '', 'topup', 1360.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-06 17:00:57', NULL),
(543, 171, '', 'purchase', 1700.00, 'Boost order: service #909 — 1000 units', 'pending', '2026-04-06 17:01:07', NULL),
(544, 171, '', 'topup', 1700.00, 'Auto-refund: Not enough funds on balance', 'completed', '2026-04-06 17:01:07', NULL),
(545, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-06 18:55:35', NULL),
(546, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-06 18:55:38', NULL),
(547, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-06 18:55:41', NULL),
(548, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-06 18:55:44', NULL),
(549, 171, '', '', 2280.00, 'wa OTP number', 'completed', '2026-04-06 18:56:06', NULL),
(550, 171, '', '', 2280.00, 'Auto-refund: Provider balance low.', '', '2026-04-06 18:56:12', NULL),
(551, 171, '', '', 2280.00, 'wa OTP number', 'completed', '2026-04-06 18:56:19', NULL),
(552, 171, '', '', 2280.00, 'Auto-refund: Provider balance low.', '', '2026-04-06 18:56:24', NULL),
(553, 171, '', '', 363.00, 'wc OTP number', 'completed', '2026-04-06 18:56:24', NULL),
(554, 171, '', '', 363.00, 'User cancelled', '', '2026-04-06 18:56:35', NULL),
(555, 171, '', '', 2189.00, 'tg OTP number', 'completed', '2026-04-06 18:56:48', NULL),
(556, 171, '', '', 2189.00, 'Auto-refund: Provider balance low.', '', '2026-04-06 18:56:51', NULL),
(557, 171, '', '', 30944.00, 'tg OTP number', 'completed', '2026-04-06 18:57:23', NULL),
(558, 171, '', '', 30944.00, 'Auto-refund: Provider balance low.', '', '2026-04-06 18:57:26', NULL),
(559, 171, '', '', 3624.00, 'wa OTP number', 'completed', '2026-04-06 18:57:40', NULL),
(560, 171, '', '', 3624.00, 'Auto-refund: Provider balance low.', '', '2026-04-06 18:57:44', NULL),
(561, 171, '', '', 4246.00, 'tg OTP number', 'completed', '2026-04-06 18:57:49', NULL),
(562, 171, '', '', 4246.00, 'Auto-refund: Provider balance low.', '', '2026-04-06 18:57:52', NULL),
(563, 171, '', '', 3125.00, 'zr OTP number', 'completed', '2026-04-06 18:58:04', NULL),
(564, 171, '', '', 3125.00, 'User cancelled', '', '2026-04-06 18:58:11', NULL),
(565, 171, '', '', 17686.00, 'wa OTP number', 'completed', '2026-04-06 18:59:56', NULL),
(566, 171, '', '', 17686.00, 'Auto-refund: Provider balance low.', '', '2026-04-06 18:59:58', NULL),
(567, 171, '', '', 7210.00, 'tg OTP number', 'completed', '2026-04-06 19:00:03', NULL),
(568, 171, '', '', 7210.00, 'Auto-refund: Provider balance low.', '', '2026-04-06 19:00:07', NULL),
(569, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-06 19:50:50', NULL),
(570, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-06 19:50:52', NULL),
(571, 171, '', '', 2388.00, 'wa OTP number', 'completed', '2026-04-06 19:51:05', NULL),
(572, 171, '', '', 2388.00, 'Auto-refund: Provider balance low.', '', '2026-04-06 19:51:18', NULL),
(573, 97, '', 'purchase', 192.00, 'Boost order #55566289: service #10699 — 1000 units', '', '2026-04-06 22:38:11', NULL),
(574, 97, '', 'purchase', 62.00, 'Boost order #55566322: service #10274 — 1500 units', '', '2026-04-06 22:38:48', NULL),
(575, 426, '', 'purchase', 229.00, 'Boost order #55574032: service #908 — 168 units', '', '2026-04-07 02:34:05', NULL),
(576, 382, '', '', 322.00, 'ads OTP number', 'completed', '2026-04-07 08:24:59', NULL),
(577, 97, '', 'purchase', 1.00, 'Purchased format: Cvg', 'completed', '2026-04-07 08:36:00', NULL),
(578, 390, '', 'purchase', 37.00, 'Boost order #55583660: service #7733 — 100 units', '', '2026-04-07 08:53:08', NULL),
(579, 390, '', 'purchase', 37.00, 'Boost order #55588830: service #7733 — 100 units', '', '2026-04-07 11:09:16', NULL),
(580, 97, '', 'purchase', 20.00, 'Boost order #55588845: service #10699 — 100 units', '', '2026-04-07 11:09:40', NULL),
(581, 97, '', 'purchase', 20.00, 'Boost order #55589633: service #10699 — 100 units', '', '2026-04-07 11:32:11', NULL),
(582, 390, '', 'purchase', 20.00, 'Boost order #55593270: service #10338 — 100 units', '', '2026-04-07 13:04:07', NULL),
(583, 390, '', 'topup', 500.00, 'Top-up via Korapay | Ref: topup_390_1775567431694', 'completed', '2026-04-07 13:13:11', NULL),
(584, 390, '', 'purchase', 200.00, 'Boost order #55593659: service #10338 — 1000 units', '', '2026-04-07 13:15:32', NULL),
(585, 390, '', 'purchase', 192.00, 'Boost order #55593876: service #10699 — 1000 units', '', '2026-04-07 13:22:44', NULL),
(586, 390, '', 'purchase', 100.00, 'Boost order #55594306: service #10338 — 500 units', '', '2026-04-07 13:36:26', NULL),
(587, 97, '', 'topup', 500.00, 'Top-up via Korapay | Ref: topup_97_1775569133894', 'completed', '2026-04-07 13:41:15', NULL),
(588, 97, '', 'purchase', 192.00, 'Boost order #55594525: service #10699 — 1000 units', '', '2026-04-07 13:42:36', NULL),
(589, 97, '', 'purchase', 62.00, 'Boost order #55594551: service #10274 — 1500 units', '', '2026-04-07 13:43:22', NULL),
(590, 4, 'Named Billions', 'purchase', 1000.00, 'Purchased 1 facebook(s). Details:\n{\"grvtdg\":\"create page\"}', 'completed', '2026-04-07 16:33:58', NULL),
(591, 190, '', 'topup', 1000.00, 'Top-up via Korapay | Ref: topup_190_1775582666313', 'completed', '2026-04-07 17:25:43', NULL),
(592, 190, 'Oraka Samuel', 'purchase', 1200.00, 'Purchased 1 Uk tiktok 0-10 followers(s). Details:\n{\"format: username | password | email | email password | recovery email .... Warranty login first time\":\"user4974084965997|@L22Y6i7u7pWyS|lidunkarosal4161@hotmail.com|Tlnew26promax@|lidunkarosal4161eq9@mailbackup.live\"}', 'completed', '2026-04-07 17:25:58', NULL),
(593, 16, 'Emmanuel Btc', 'topup', 2000.00, 'Admin Manual Deposit', 'completed', '2026-04-07 17:59:51', NULL),
(594, 16, 'Emmanuel Btc', 'topup', 10000.00, 'Admin Manual Deposit', 'completed', '2026-04-07 18:07:31', NULL),
(595, 16, '', '', 10428.00, 'wa OTP number', 'completed', '2026-04-07 18:08:59', NULL),
(596, 551, '', 'topup', 5000.00, 'Top-up via Korapay | Ref: topup_551_1775585806427', 'completed', '2026-04-07 18:17:58', NULL),
(597, 551, 'godwinr529', 'purchase', 3800.00, 'Purchased 1 INSTAGRAM WITH  POSTS(s). Details:\n{\"UID|Pass|2FA|Cookie|Email\":\"tram.hoangkhairpyt.529521|9520EeAmE|34QWB2UHJ5SHC6IGQXC6XXBDWBOPBLDM|csrftoken=T4rPzHXNSOaCsvs5PBCRHghI0JTTWwi8;mid=aYemzwAEAAEOuVLBEWHbGK7vJABm;ig_did=C990AF4B-C436-40FB-AADD-0E40A0EDEE8F;ig_nrcb=1;ds_user_id=77464788042;sessionid=77464788042%3Aepkykj93kWDJKb%3A23%3AAYgWz6TC6JBUnN12WnTDHaJ2DwIyOOPrZ6culyEGZg;|douglasyatesebxk230058@bwmyga.com\"}', 'completed', '2026-04-07 18:18:24', NULL),
(598, 551, 'godwinr529', 'purchase', 1200.00, 'Purchased 1 Uk tiktok 0-10 followers(s). Details:\n{\"format: username | password | email | email password | recovery email .... Warranty login first time\":\"user94618592042196|@L43roFh6NAb3b|SetsuGuiller0246@hotmail.com|Tlnew26promax@|setsuguiller0246f83@mailbackup.live\"}', 'completed', '2026-04-07 18:23:01', NULL),
(599, 97, '', '', 303.00, 'abb OTP number', 'completed', '2026-04-07 21:22:11', NULL),
(600, 390, '', 'topup', 1000.00, 'Top-up via Korapay | Ref: topup_390_1775601040872', 'completed', '2026-04-07 22:34:09', NULL),
(601, 390, '', 'purchase', 192.00, 'Boost order #55618381: service #10699 — 1000 units', '', '2026-04-07 22:35:15', NULL),
(602, 390, '', 'purchase', 192.00, 'Boost order #55618409: service #10699 — 1000 units', '', '2026-04-07 22:35:52', NULL),
(603, 390, '', 'purchase', 192.00, 'Boost order #55618443: service #10699 — 1000 units', '', '2026-04-07 22:36:46', NULL),
(604, 382, '', 'purchase', 74.00, 'Boost order #55623492: service #7733 — 203 units', '', '2026-04-08 00:32:33', NULL),
(605, 382, '', 'purchase', 7.00, 'Boost order #55623655: service #11195 — 300 units', '', '2026-04-08 00:38:03', NULL),
(606, 382, '', 'purchase', 2.00, 'Boost order #55623704: service #9061 — 65 units', '', '2026-04-08 00:38:49', NULL),
(607, 382, '', 'purchase', 26.00, 'Boost order #55623758: service #7733 — 70 units', '', '2026-04-08 00:40:11', NULL),
(608, 390, '', 'purchase', 384.00, 'Boost order #55627645: service #10699 — 2000 units', '', '2026-04-08 03:27:54', NULL),
(609, 390, '', 'topup', 1000.00, 'Top-up via Korapay | Ref: topup_390_1775619104697', 'completed', '2026-04-08 03:33:56', NULL),
(610, 390, '', 'purchase', 384.00, 'Boost order #55627732: service #10699 — 2000 units', '', '2026-04-08 03:35:09', NULL),
(611, 390, '', 'purchase', 384.00, 'Boost order #55627744: service #10699 — 2000 units', '', '2026-04-08 03:35:44', NULL),
(612, 390, '', 'purchase', 20.00, 'Boost order #55632103: service #10338 — 100 units', '', '2026-04-08 06:59:56', NULL),
(613, 390, '', 'purchase', 100.00, 'Boost order #55632518: service #10338 — 500 units', '', '2026-04-08 07:14:31', NULL),
(614, 390, '', 'purchase', 100.00, 'Boost order #55633929: service #10338 — 500 units', '', '2026-04-08 07:56:40', NULL),
(615, 390, '', 'purchase', 37.00, 'Boost order #55634150: service #7733 — 100 units', '', '2026-04-08 08:00:48', NULL),
(616, 390, '', 'topup', 1000.00, 'Top-up via Korapay | Ref: topup_390_1775642699076', 'completed', '2026-04-08 10:05:50', NULL),
(617, 390, '', 'purchase', 192.00, 'Boost order #55639252: service #10699 — 1000 units', '', '2026-04-08 10:07:26', NULL),
(618, 390, '', 'purchase', 192.00, 'Boost order #55639271: service #10699 — 1000 units', '', '2026-04-08 10:07:58', NULL),
(619, 390, '', 'purchase', 192.00, 'Boost order #55639293: service #10699 — 1000 units', '', '2026-04-08 10:08:37', NULL),
(620, 390, '', 'purchase', 192.00, 'Boost order #55647613: service #10699 — 1000 units', '', '2026-04-08 13:16:06', NULL),
(621, 390, '', 'purchase', 192.00, 'Boost order #55647632: service #10699 — 1000 units', '', '2026-04-08 13:16:36', NULL),
(622, 390, '', 'purchase', 74.00, 'Boost order #55647683: service #10699 — 381 units', '', '2026-04-08 13:18:10', NULL),
(623, 97, '', 'purchase', 20.00, 'Boost order #55649841: service #10699 — 100 units', '', '2026-04-08 14:13:13', NULL),
(624, 4, '', '', 10428.00, 'wa OTP number', 'completed', '2026-04-08 17:08:18', NULL),
(625, 4, '', '', 10428.00, 'Auto-refund: Provider error: ', '', '2026-04-08 17:08:38', NULL),
(626, 4, '', '', 10428.00, 'wa OTP number', 'completed', '2026-04-08 17:08:38', NULL),
(627, 97, '', 'purchase', 20.00, 'Boost order #55657878: service #10699 — 100 units', '', '2026-04-08 17:23:32', NULL),
(628, 390, '', 'topup', 300.00, 'Top-up via Korapay | Ref: topup_390_1775673679407', 'completed', '2026-04-08 18:43:54', NULL),
(629, 390, '', 'purchase', 150.00, 'Boost order #55661089: service #10338 — 750 units', '', '2026-04-08 18:45:59', NULL),
(630, 390, '', 'purchase', 80.00, 'Boost order #55661104: service #10338 — 400 units', '', '2026-04-08 18:46:41', NULL),
(631, 390, '', 'purchase', 49.00, 'Boost order #55661168: service #9793 — 1000 units', '', '2026-04-08 18:48:30', NULL),
(632, 97, '', 'purchase', 20.00, 'Boost order #55667043: service #10699 — 100 units', '', '2026-04-08 21:20:00', NULL),
(633, 97, '', 'topup', 1000.00, 'Top-up via Korapay | Ref: topup_97_1775684002293', 'completed', '2026-04-08 21:36:48', NULL),
(634, 97, '', 'purchase', 20.00, 'Boost order #55668187: service #10699 — 100 units', '', '2026-04-08 21:37:46', NULL),
(635, 97, '', 'purchase', 20.00, 'Boost order #55668272: service #10699 — 100 units', '', '2026-04-08 21:38:50', NULL),
(636, 97, '', 'purchase', 384.00, 'Boost order #55677898: service #10699 — 2000 units', '', '2026-04-09 00:58:58', NULL),
(637, 97, '', 'purchase', 40.00, 'Boost order #55678070: service #9792 — 1000 units', '', '2026-04-09 01:04:19', NULL),
(638, 279, '', 'purchase', 1.00, 'Purchased format: Cvg', 'completed', '2026-04-09 07:54:51', NULL),
(639, 560, 'Carlos', 'topup', 47000.00, 'Admin Manual Deposit', 'completed', '2026-04-09 08:53:33', NULL),
(640, 279, '', 'topup', 3800.00, 'Top-up via Korapay | Ref: topup_279_1775737162426', 'completed', '2026-04-09 12:20:23', NULL),
(641, 279, 'Mary Tuttle', 'purchase', 3800.00, 'Purchased 1 INSTAGRAM WITH  POSTS(s). Details:\n{\"UID|Pass|2FA|Cookie|Email\":\"jesse.richardsonasvm.496998|2nFjuk1Ad|BKAPYCOPDZP5H5P2WQI5UXJZXJLVVBXZ|csrftoken=kngFsX3Q4wuCbhayqA7KQDqg4fy1IgSq;mid=aYwvHQAEAAGgw7ouVtDsBP3m-aEg;ig_did=DC9B2363-3089-4348-B0DB-AB8ABBF1D002;ig_nrcb=1;ds_user_id=78029816613;sessionid=78029816613%3AOQpwoHGTZNfT8H%3A3%3AAYgc9NX2gvnjAJR-9_ysbjzsGCsTR9L3xPh5a4qqgg;|jennifermercadochcb195917@bwmyga.com\"}', 'completed', '2026-04-09 12:20:36', NULL),
(642, 563, '', 'topup', 10000.00, 'Top-up via Korapay | Ref: topup_563_1775774498927', 'completed', '2026-04-09 22:44:55', NULL),
(643, 393, '', 'topup', 4000.00, 'Top-up via Korapay | Ref: topup_393_1775784009421', 'completed', '2026-04-10 01:21:41', NULL),
(644, 393, '', 'purchase', 361.00, 'Boost order #55735369: service #7733 — 1000 units', '', '2026-04-10 01:24:31', NULL),
(645, 393, '', 'topup', 5000.00, 'Top-up via Korapay | Ref: topup_393_1775784325988', 'completed', '2026-04-10 01:27:38', NULL),
(646, 393, '', 'purchase', 5100.00, 'Boost order #55735460: service #508 — 1000 units', '', '2026-04-10 01:28:23', NULL),
(647, 393, '', '', 1814.85, 'C-Facebook New account, Registration for Android mobile＞10 day, add to email(fviainboxes.com). opened 2FA × 1', 'failed', '2026-04-10 01:30:29', NULL),
(648, 393, '', '', 1814.85, 'Auto-refund: Insufficient wallet balance. You need NGN981 but have NGN0.', '', '2026-04-10 01:30:29', NULL),
(649, 393, '', '', 1892.55, 'C-Facebook New account, Registration for Android mobile＞15 day, add to email(fviainboxes.com). opened 2FA × 1', 'failed', '2026-04-10 01:33:36', NULL),
(650, 393, '', '', 1892.55, 'Auto-refund: Insufficient wallet balance. You need NGN1023 but have NGN0.', '', '2026-04-10 01:33:37', NULL),
(651, 393, '', '', 1739.00, 'C-Facebook New account, Registration for Android mobile＞10 day, verified by email(fviainboxes.com). opened 2FA × 1', 'failed', '2026-04-10 01:35:15', NULL),
(652, 393, '', '', 1739.00, 'Auto-refund: Insufficient wallet balance. You need NGN940 but have NGN0.', '', '2026-04-10 01:35:15', NULL),
(653, 393, '', '', 386.65, 'Tiktok ANH (GB,UK) reg 4 months - MAIL DIE × 1', 'failed', '2026-04-10 01:38:02', NULL),
(654, 393, '', '', 386.65, 'Auto-refund: Insufficient wallet balance. You need NGN209 but have NGN0.', '', '2026-04-10 01:38:02', NULL),
(655, 393, '', '', 382.00, 'ig OTP number', 'completed', '2026-04-10 01:41:54', NULL),
(656, 560, '', 'purchase', 1360.00, 'Boost order #55738847: service #908 — 1000 units', '', '2026-04-10 03:22:22', NULL),
(657, 4, '', '', 2871.00, 'wa OTP number', 'completed', '2026-04-10 05:42:19', NULL),
(658, 2, '', '', 1716.75, 'C-Facebook New account, Registration for Android mobile＞10 day, add to email(fviainboxes.com). opened 2FA × 1', 'failed', '2026-04-10 08:02:05', NULL),
(659, 2, '', '', 1716.75, 'Auto-refund: An error has occurred. Please contact us', '', '2026-04-10 08:02:06', NULL),
(660, 2, '', '', 1645.00, 'C-Facebook New account, Registration for Android mobile＞10 day, verified by email(fviainboxes.com). opened 2FA × 1', 'failed', '2026-04-10 08:02:40', NULL),
(661, 2, '', '', 1645.00, 'Auto-refund: An error has occurred. Please contact us', '', '2026-04-10 08:02:43', NULL),
(662, 2, '', '', 365.75, 'Clone tiktok Brazil (BR) 2 months-MAIL DIE × 1', 'failed', '2026-04-10 08:03:36', NULL),
(663, 2, '', '', 365.75, 'Auto-refund: An error has occurred. Please contact us', '', '2026-04-10 08:03:38', NULL),
(664, 2, '', '', 365.75, 'Clone tiktok Brazil (BR) 2 months-MAIL DIE × 1', 'failed', '2026-04-10 08:03:52', NULL),
(665, 2, '', '', 365.75, 'Auto-refund: An error has occurred. Please contact us', '', '2026-04-10 08:03:53', NULL),
(666, 97, '', 'purchase', 150.00, 'Boost order #55750932: service #217 — 1000 units', '', '2026-04-10 10:29:16', NULL),
(667, 97, '', 'purchase', 40.00, 'Boost order #55750969: service #9792 — 1000 units', '', '2026-04-10 10:30:07', NULL),
(668, 390, '', 'purchase', 15.00, 'Boost order #55773406: service #217 — 100 units', '', '2026-04-10 20:04:04', NULL),
(669, 390, '', 'purchase', 4.00, 'Boost order #55773443: service #10739 — 100 units', '', '2026-04-10 20:05:05', NULL),
(670, 563, '', 'purchase', 4000.00, 'Boost order #55774223: service #7325 — 20000 units', '', '2026-04-10 20:26:58', NULL),
(671, 563, '', 'purchase', 2110.00, 'Boost order #55774292: service #9793 — 10000 units', '', '2026-04-10 20:28:19', NULL),
(672, 4, '', '', 10428.00, 'wa OTP number', 'completed', '2026-04-10 20:40:03', NULL),
(673, 4, '', '', 10428.00, 'User cancelled', '', '2026-04-10 20:40:32', NULL),
(674, 4, '', '', 1790.25, '61582242923337|8t3LKtzaR3rvdd08ds|3R7TLXNSHNWEJCV2RVEX6VSKN3MSZMIZ|8vmyri1821hanzg2bh@fviainboxes.com|c_user=61582242923337;xs=33:9qZO8uIHElS7jA:2:1772996425:-1:-1;fr=08ADNZOv1xofhQKLB.AWcFjfKC5Ze8pCz6nl_vMfKmLAUyXku5xKUNNpgZNfpHPcSBHFE.BprcdQ..AAA.0.0.BprcdQ.AWch7BeGkUM1IW_Nn0EY6R0F8YU;datr=SMetactf6ryXtXRk9h6QTZNY;|EAAAAUaZA8jlABQ5CEKiuCr7cfxCwfm6hFINE83PXgsLEKpr08RakZB9yZAy3VguZCVbZB1ZBDAiY8r25mJQCDCy43EcW2Hkl8k1WTIN0IptcCnLggNTx1XFpe2UKyLX03ZC9frBnZCMWjBmHRp9Ckv7mOR5AoS8HoRJJbciEFvZBOSL1ST6ofpWE11OEKLEcvx5tQUtaaA1IIFQZDZD|niceha1227@daerdy.com', 'completed', '2026-04-10 20:41:40', NULL),
(675, 563, '', 'purchase', 2909.00, 'Boost order: service #8794 — 1000 units', 'pending', '2026-04-10 20:55:08', NULL),
(676, 563, '', 'topup', 2909.00, 'Auto-refund: Quantity less than minimal 1', 'completed', '2026-04-10 20:55:08', NULL),
(677, 563, '', 'purchase', 323.00, 'Boost order: service #6888 — 100 units', 'pending', '2026-04-10 20:56:01', NULL),
(678, 563, '', 'topup', 323.00, 'Auto-refund: Quantity less than minimal 1', 'completed', '2026-04-10 20:56:01', NULL),
(679, 563, '', 'purchase', 291.00, 'Boost order #55775314: service #6946 — 100 units', '', '2026-04-10 20:56:24', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `last_login` timestamp NULL DEFAULT NULL,
  `balance` decimal(10,2) DEFAULT '0.00',
  `status` enum('active','suspended','pending') COLLATE utf8mb4_unicode_ci DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `created_at`, `last_login`, `balance`, `status`) VALUES
(1, 'Peter Mercy', 'exxoryn@gmail.com', '$2y$12$Ff1clHouUF7FL58y5zeANOCzC5EFs5EVC7D4OCVugRiq41L7g2edi', '2026-02-07 13:05:32', '2026-02-18 18:23:38', 2576.76, 'active'),
(2, 'taiye jacobs', 'jacobtaiye2@gmail.com', '$2y$10$ERiJyqpyWVZr/BBSNF1NAuJCEJCMWtM4/kLUBbfkEgH8tWGdoQOre', '2026-02-07 18:30:49', '2026-04-10 08:01:01', 2800.00, 'active'),
(4, 'Named Billions', 'adodoshedrack7@gmail.com', '$2y$12$zDtn2C1fnsLy2oz6yFKmTOGywItrXYG3W2hnsfCpePKZtdg.rkJcC', '2026-02-07 22:25:20', '2026-04-10 20:40:46', 76405.75, 'active'),
(6, 'Storm Rose', 'stormyrosy@gmail.com', '$2y$12$eiJd08tK0nkPExPUqqS.relESPR.ep4TkNIdXMdOrvWkBTfq7CGfW', '2026-02-08 09:49:45', NULL, 0.00, 'active'),
(8, 'Fortz Fortz', 'socialmaxcustomer@gmail.com', '$2y$10$WaZ2T1uCb/65e842H8GoquuQuA9AEinBlOgHpQ1RW1J.GNBEEfAOS', '2026-02-08 19:48:09', '2026-04-05 14:02:32', 1100.00, 'active'),
(9, 'Nonny Okey', 'f9245463@gmail.com', '$2y$12$x1kS0G5qDpyYXQLg8kX4X.sRwQQvbSklm/oYjTpPrVinZHmS4iF7.', '2026-02-10 05:30:57', '2026-02-23 12:22:00', 0.00, 'active'),
(10, 'Segun Temitope', 'omodunbitemitope22@gmail.com', '$2y$12$RITFUpNzKAkbuFM7maPzmu1KT.gFOLltqGqJjAtDdgX10K8E92TIy', '2026-02-10 16:57:56', NULL, 0.00, 'active'),
(11, 'Clinton Chikala', 'chikalaclintonboluwatife@gmail.com', '$2y$12$vCFtDItqvH6T0LEhSvTC1egFp3H0I7Aipl6NXfo3Af2hYD8kis2Nm', '2026-02-11 03:51:42', '2026-03-10 18:27:44', 0.00, 'active'),
(12, 'Tobias Arnback', 'tobias.arnback@gmail.com', '$2y$12$xnGqdPa75CM.fVjTWM7m.OtryY4FVoGV4ZWZRybxwtIcPIhsm0vrG', '2026-02-11 04:47:05', NULL, 0.00, 'active'),
(13, 'John Mayer', 'xxxyongsavage11@gmail.com', '$2y$12$RuZTa6d4uJlDPHHsV4mtJuFFk9T04EP/X5sQVzvRzMjWANutYMhCK', '2026-02-11 06:36:10', '2026-02-11 06:36:58', 0.00, 'active'),
(14, 'Major Bankz', 'uchennagreat801@gmail.com', '$2y$12$DO/oiLh2A5kda1cHk91Gmu05wnemmmF4j20uIwKztX2L2CAmmEAb6', '2026-02-11 14:08:15', '2026-03-30 00:33:53', 0.00, 'active'),
(15, 'Paul Obinyan', 'paulphilz737@gmail.com', '$2y$12$AUJgB3EtXNj4eKWpaHghdeumaPwzyM17UKxJk0aXN9ll5zfRJaoIS', '2026-02-11 14:37:30', NULL, 0.00, 'active'),
(16, 'Emmanuel Btc', 'emmanueladodo99@gmail.com', '$2y$12$k8hydwnZhq7TI0as6Bx6kOzl/SSdR1xg0c8d7mMvl2FGa5mydf.NO', '2026-02-11 18:38:43', '2026-04-10 11:58:07', 2716.19, 'active'),
(19, 'James William', 'beepatalicia@gmail.com', '$2y$12$zgM13orRZvoiGEApZYUtZevXPc07D0GF1qkGPyjA/DOJ05/VtnXwG', '2026-02-12 08:28:56', NULL, 0.00, 'active'),
(20, 'James Collins', 'selvybrian86@gmail.com', '$2y$12$xrt4q87Y2CsQDw.VJUUG9O5CRRMIcEyiQLc.SOnK4ZVsKojCJ.izm', '2026-02-12 08:31:04', '2026-02-26 13:01:40', 0.00, 'active'),
(21, 'Johnson Jnr', 'johnsongodspower01@gmail.com', '$2y$12$nAxBNfTVbj.eRFwYtot1ju9X6xHlQhREY/pxf4IQ.IZTQRj2iesYa', '2026-02-12 09:00:45', '2026-04-07 11:03:35', 0.00, 'active'),
(22, 'Benjamin Iheanyi', 'brownbenjamin241@gmail.com', '$2y$12$igqNPgG0cr8sXiwj3XbVFuOCQE2cye9nOOL08PIonktjlQA4y8nou', '2026-02-12 09:51:37', '2026-03-19 19:54:42', 0.00, 'active'),
(23, 'Kevin Yang', 'kevinyang8042@gmail.com', '$2y$12$D7/xBKzPCUnYMvnchLwtLetqyVQlzyANwaFNxIfqdCIh6sP0aP3yy', '2026-02-12 16:21:59', '2026-02-13 19:48:49', 0.00, 'active'),
(24, 'Oduola Erick', 'ayomideeric0@gmail.com', '$2y$12$DC2NcNAVKOYWOmxFIzy.qe7NgtNOl9fYyQUApoLxu8JVMEIWuABoS', '2026-02-12 23:24:39', NULL, 0.00, 'active'),
(26, 'Jay Boy', 'joachimbuzor@gmail.com', '$2y$12$rieq5G51rPJhDm88p9Jlj.fe/agkSJubVsBijg6uvZP6itQn981pS', '2026-02-13 17:17:09', '2026-02-15 16:38:42', 1454.00, 'active'),
(28, 'Gerald Littrell', 'geraldlittrell@gmail.com', '$2y$12$S3PXMUoBSNWCHCDK84/y4OKFWqWHYmUi25vaBOS8bcGAwGRK8HZPa', '2026-02-16 13:11:08', '2026-02-16 13:14:14', 0.00, 'active'),
(29, 'Blessing Samuel', 'obeseqwe28@gmail.com', '$2y$12$3HyCFYIn8SYQ7lmMqogxJOfzgctcCno5iTEcAl3d1MFRTZmxLxwku', '2026-02-16 15:34:29', '2026-03-31 19:02:56', 420.00, 'active'),
(30, 'James Caldwell', 'caldwelljames782@gmail.com', '$2y$12$TpkC5aY99lc/7TAts5SOM.RmT368cjlt9FBo6VxlekYYKKFVIQnES', '2026-02-16 16:22:36', '2026-03-20 07:02:28', 28.61, 'active'),
(31, 'Dav Dav', 'maryf4227@gmail.com', '$2y$12$BaZyqUToGmTjXziR5sY49uox9k8HeYOpwU0Q2hXOGQegJHQ4K/kIe', '2026-02-17 04:06:52', '2026-03-07 04:06:21', 0.00, 'active'),
(32, 'Johnny William', 'gabriellawilson@oemails.com', '$2y$12$KWoRDlNmbLCTMiznHfj/lOZ.ffVxA.ruBDNf8OCvRuvPNBxi7gwum', '2026-02-17 06:32:47', NULL, 0.00, 'active'),
(33, 'Taiye Jacobss', 'shade@gmail.com', '$2y$10$hFxrulzgBfylUQdkOaXxbuC5DL64EFcr6lshb7FvDG9a.oZciVn0y', '2026-02-17 09:17:38', '2026-02-17 10:08:01', 1000.00, 'active'),
(34, 'Fortz Socialmax', 'poponline14@gmail.com', '$2y$10$3KpUCtQn.Vs22W.K.sCcnOrgQopcdU0EpoCSF0aIEpBJG2S4Ix0A6', '2026-02-17 10:03:01', '2026-02-26 07:56:27', 1000.00, 'active'),
(35, 'Fortz Socialmaxx', 'adodoshedrack6@gmail.com', '$2y$10$nuiE.cMqsRoWF4AmQNLLI.1CvcTq05NUMa8yMI7twYNdRMZ8JR/YO', '2026-02-17 10:13:48', '2026-04-07 12:17:34', 1000.00, 'active'),
(36, 'Taiye Jacob', 'taiye@gmail.com', '$2y$10$tA5jubrKrMQPxBf80.BRTuEd.A9No3Z96MnFr6.HIwko3ZrGLcMr2', '2026-02-17 10:18:38', '2026-03-06 06:16:32', 1000.00, 'active'),
(37, 'Lord Marv', 'jareddachollom@gmail.com', '$2y$12$BwmS4b/vEMGKFErg6sd1UeQipnDs729OqpC/7je30GTyAZLMTfwLa', '2026-02-17 14:08:25', '2026-02-21 16:17:39', 0.00, 'active'),
(38, 'Paroo Don', 'mightygbadebo88@gmail.com', '$2y$12$anfgvvrjPW7UmyJmKTSaxuS9wEqTdDkdczoZcyah4a5.tWqdgP0cK', '2026-02-18 00:09:00', '2026-02-27 22:19:51', 0.00, 'active'),
(39, 'Tinu Abamboye', 'tinuolapeace@gmail.com', '$2y$12$/LjnNYqsf05JKSPjl7htS.gB3VQy9Zte0tq/2DzEQtFLEazd4iyvy', '2026-02-18 13:09:25', NULL, 0.00, 'active'),
(40, 'Kelvin Oghenemaro', 'alighodakelvin02@gmail.com', '$2y$12$6Lf77QKdDM3.b57PGbzQfOwnAzC9xHDX0QaGGS3Tvpq2mNfVNTjpy', '2026-02-18 19:52:20', NULL, 0.00, 'active'),
(41, 'Jayeola Taiwo', 'tayejay007@mail.com', '$2y$12$8X7oY1I25gsJP0yefsfMv.iRGyUxrzhsV6RmV5PXCH6exLQpW.iFu', '2026-02-19 06:01:29', NULL, 0.00, 'active'),
(42, 'Adeosun Azeez', 'adexadeniyi4@gmail.com', '$2y$12$fiFapy3gM1HJe4kR.QhP/u03tYMrsdv1V98Ux2Tk3aQlVOLzSYG76', '2026-02-19 15:39:06', '2026-03-16 05:31:17', 0.00, 'active'),
(43, 'Ojo Prosper', 'ojop8007@gmail.com', '$2y$12$6OTGU.XEA.JComCX1qw6iOje12Ap4EiLsJyaX.6h0tK0QnLZw3TAu', '2026-02-19 18:23:41', '2026-02-19 18:24:06', 0.00, 'active'),
(44, 'Simon Baker', 'simonbaker20255@gmail.com', '$2y$12$nrOdTd4JMXLCqhlxrRTUbO8Qypt3I5VW5EAsh0sQir421V0aWWpQO', '2026-02-19 19:00:43', NULL, 0.00, 'active'),
(45, 'Daniel Favour', 'kinsleycamila07@gmail.com', '$2y$12$aFTZmLBcUyZG6LEkF3xG/uNhYOgJzYR4z69u0WKpOEzJpgfhOPPQy', '2026-02-19 19:38:21', NULL, 0.00, 'active'),
(46, 'Sam Tosan', 'scottdavis6566@gmail.com', '$2y$12$6/HgMPP8/pua569QsL3acu0PR.3FseiCDrDyBShkOieN9Zrpx0raG', '2026-02-19 21:42:27', NULL, 0.00, 'active'),
(47, 'Elijah Tiriko', 'olutirikoadedayotemi@gmail.com', '$2y$12$6DdYsRROA/62mw3Jxc5d6O4e3npifkZZVcsezmnWFkZTBxfjnp7Wm', '2026-02-19 22:09:24', '2026-02-19 22:13:48', 0.00, 'active'),
(48, 'Rasaq Taiwo', 'rasaqtaye16@gmail.com', '$2y$12$.e4dom2n2ZdBrSOHlSaIWO/SpN90NAFl/fel5PP.xmW3dULSU1aCq', '2026-02-19 22:24:31', '2026-03-19 13:44:29', 0.00, 'active'),
(49, 'Bolanle Emmanuel Toluwalase', 'oatklamey@gmail.com', '$2y$12$dzTw3Gk9OqgHz4S3/nrl8eNytmUAsLPONJvxW4SNXiH22ZyYs/mT6', '2026-02-19 22:25:07', NULL, 0.00, 'active'),
(50, 'Agbor Goodluck', 'goodluckbofa10@gmail.com', '$2y$12$QwZdhbyTKc6MIV.1bxqgiu3F9snqFw8GwrXnhHsNFL8g0FfbjArqa', '2026-02-19 22:25:57', '2026-02-19 22:29:22', 0.00, 'active'),
(51, 'Waliyu Akinkunmi', 'akinkunmiwaliyu910@gmail.com', '$2y$12$WCJ/zZtPFOwFJG6WNbkRTuO.K6/u6zXwiTsdAfGIdv2e51uRTaKCq', '2026-02-19 22:27:03', NULL, 0.00, 'active'),
(52, 'Daniel Doe', 'bodamaya101@gmail.com', '$2y$12$A/43/YpjOM8fUIJ1DsexEureNB0JDm/yAPT274Cy.ZYUPkj2W//rW', '2026-02-19 22:27:32', NULL, 0.00, 'active'),
(53, 'Hammed Abdullah', 'hspiritual624@gmail.com', '$2y$12$TONitHZ/FneBo.2Q6mwS7.aLVymI0wEb75ol5xq7zW1nlCF.CBZFi', '2026-02-19 22:29:42', NULL, 0.00, 'active'),
(54, 'Jeff John', 'darrenwatkins637@gmail.com', '$2y$12$FMDrFGsSmffdTGW3iNxqWeuVYxyOpyDYQ3agVchirQfacfHD.1KFu', '2026-02-19 22:33:40', NULL, 0.00, 'active'),
(55, 'Cheval Blvk', 'Leisurefacts@gmail.com', '$2y$12$NrAu250Zd.qQBOMtZQyX1uJfiKuhiETss2TPigROYZb9abQr7x0Em', '2026-02-19 22:38:51', NULL, 0.00, 'active'),
(56, 'Adigun Jamiu', 'adigunjamiu013@gmail.com', '$2y$12$4.EgrBrloAEBHEABcnPzWObLDghMs5Zp/fqXAtO179llOKnOJbPIC', '2026-02-19 22:39:14', NULL, 0.00, 'active'),
(57, 'Raymond Enakele', 'raymondmalaysia39@gmail.com', '$2y$12$f4o3zpAbpWoG1dwOyX5fDe9BCLgtqWVqtPHoCc4kVQWuL7jgHrA1e', '2026-02-19 22:45:37', NULL, 0.00, 'active'),
(58, 'Frank Divine', 'friendsearchfrank@gmail.com', '$2y$12$XIlYnAXNvCjt6LyZIpkJXeVpazHdXtBLseDd3Dap/7iVm0PjApR.O', '2026-02-19 22:46:31', NULL, 1000.00, 'active'),
(59, 'Lord Zuma', 'zumalord83@gmail.com', '$2y$12$rPj/h3I4ehfG3nrYpvCaketa9htFHx82SBhFhQYnd2gDJKFLln7MO', '2026-02-19 22:48:23', NULL, 0.00, 'active'),
(60, 'Terry Muller', 'jayh53813@gmail.com', '$2y$12$EjiHV/zxSv9ZcjBBhqrxYOEbJIpTYl9.Fbxx3tNcdPkp8c/vKa4w6', '2026-02-19 22:50:25', NULL, 0.00, 'active'),
(61, 'clintoni Chingorom', 'clintonifeanyi211@gmail.com', '$2y$12$KDHlJosiy44T6t9/5f/AhuXhCegowwQz3tU/RZyXEhVDg.cOlXoi2', '2026-02-19 22:55:14', '2026-03-22 03:42:34', 4.25, 'active'),
(62, 'Waris Akanfe', 'jeliliwaris645@gmail.com', '$2y$12$xVRQ9dLwIeVrSmzP1o6ytefc69D.yfYyWWHIWcaB0WI6tn9v.Rgqq', '2026-02-19 22:55:56', '2026-02-19 22:59:37', 0.00, 'active'),
(63, 'EASY FX', 'easyboy8158@gmail.com', '$2y$12$UhRmtrqwQ3x6fYsS7Hx5eue86DlQ3C.5N.l..G6N4vZCoybrov5T.', '2026-02-19 22:57:20', NULL, 0.00, 'active'),
(65, 'Jerry Charles', 'destinybabe006@gmail.com', '$2y$12$x9NiEn.F0825.G7yqhvTNOl4wk7YIPUYb3mB0/KyHSlpbD06.b2X.', '2026-02-20 00:14:18', '2026-02-20 00:18:15', 0.00, 'active'),
(66, 'Big Harley', 'zeeking8255@gmail.com', '$2y$12$4oVT.L3gbHaw5qUX3PFDlO4.t.mzl/12.hLjcUPJrf8gAoyNufxjK', '2026-02-20 00:43:31', NULL, 0.00, 'active'),
(67, 'Og Kendrick', 'ogkendrick81@gmail.com', '$2y$12$WR8M0jyHAKqcS7o8NJnK1e/0Q099hMRlb9Z0rz1ZZxk1A61MFP1PS', '2026-02-20 02:28:27', NULL, 0.00, 'active'),
(68, 'Chizzy Mgbemere', 'chiziteremgbemere@gmail.com', '$2y$12$0AayIW9ZiwODsgBcTdtoC.rDiSkVjiKTRmubq0wpUfis77IDZIW4G', '2026-02-20 04:10:53', '2026-03-01 04:35:45', 1883.44, 'active'),
(69, 'GoodLuck Good', 'bartonsam234@gmail.com', '$2y$12$QrRqGa2DwuXjiPafm5pe2uCpeM20oV3NO8eooK.nfV7RzbMprWJcK', '2026-02-20 04:20:49', NULL, 0.00, 'active'),
(70, 'Flex Dot', 'shokunbiquazeem3@gmail.com', '$2y$12$nsyaKgl3MV8KELCpy7TnQuP/Z9CYz3XoXyMeJV1xr8JHY1ENR9s/O', '2026-02-20 04:30:48', '2026-02-20 04:33:30', 0.00, 'active'),
(71, 'Duru Chidera', 'duruchidera940@gmail.com', '$2y$12$K8kDdqDjm7cDBvTiFJN1heF6xgYaFdjJJ8u1YUuM0QiSAq9I7hIUy', '2026-02-20 04:49:43', NULL, 0.00, 'active'),
(72, 'Dave Madison', 'davemadison116@gmail.com', '$2y$12$jwx1Xqih5NqDlj61l8S0JuQFI6y.Puf.xQ/qAEqylKK..OzjEaM9S', '2026-02-20 05:09:58', NULL, 0.00, 'active'),
(73, 'Sunday George', 'george111sunday@gmail.com', '$2y$12$qK/JKSqI7QWzSj3yjZlKWeGFS5f2wfETGu1c5GZrPAT7iKvcaCziG', '2026-02-20 05:35:08', NULL, 1000.00, 'active'),
(74, 'TAIWO OMOKHAYE', 'zoeofzorfex@gmail.com', '$2y$12$Ixyc9jRLfIo2wGZQ0p6JO.rAV6dE.mim4HsfDCskhOQtmPYVNkPAO', '2026-02-20 06:38:57', NULL, 0.00, 'active'),
(75, 'Kashim Abdulrazaq', 'kashimabdulrazaq675@gmail.com', '$2y$12$NbhLhp4B8qdzZlC3F882WeWFso2PaaoqjgrI/SwLP3p.4whHIlT0W', '2026-02-20 06:42:37', '2026-03-20 18:32:07', 0.00, 'active'),
(76, 'Elon Musk', 'cotedepablo888888888888888@gmail.com', '$2y$12$K5NzpdbqEkBqZ0jdImPmLuW2EasbyyZ3qhGrvSTDqqh0INGQ3eDjO', '2026-02-20 07:04:50', NULL, 0.00, 'active'),
(77, 'Nafiu Oluwaniyi', 'oladipuponafiu2002@gmail.com', '$2y$12$r0LcM5YOEqlKAbwvvtdk3OmnwTOWkMp2l7bx4IGD.VJbDCevz9KWu', '2026-02-20 07:12:16', NULL, 0.00, 'active'),
(78, 'Dababy Mills', 'Mohammed09057218200@gmail.com', '$2y$12$Sh3pu3I.NGzgOCHRUPM3lOgJGYUA0Gknlt8cVckgV46f5lGq6ZLLS', '2026-02-20 07:28:51', NULL, 0.00, 'active'),
(79, 'Emma Cyril', 'morganmic63@gmail.com', '$2y$12$9BqWb/klLdTJe.rGqtym/.KPovL/fyIDXLR1eB06AxwF3SA05Govy', '2026-02-20 07:36:35', NULL, 0.00, 'active'),
(80, 'Victor Dee', 'gregvc24454@gmail.com', '$2y$12$vvrQqt/TG.o35oGJ2ASP3Ojlzr/tSfbAhIimIBCtdAv65Clz45.SO', '2026-02-20 07:54:09', NULL, 0.00, 'active'),
(81, 'Abdulwahab Abdulroqeeb', 'abdulroqeebabdulwahab15@gmail.com', '$2y$12$J9v3tW0iXrR6rv9Tqq.BDeukWDsZD6tPNCvL3NP0Ovk98svRM81fy', '2026-02-20 08:08:47', NULL, 0.00, 'active'),
(82, 'John Promise', 'promisesco2008@gmail.com', '$2y$12$dfRdTY4ESMMSxgVPVYliEup1CaWDO/CIUGqvM5TQHDc8Nm0mSWvgy', '2026-02-20 09:03:01', NULL, 0.00, 'active'),
(83, 'Rocky miller', 'b66788936@gmail.com', '$2y$12$Dk0cR5dCQgUQ0hhe5ngaqu4hSZAtFo8KcbASRu4sHDb.JnI68zr/m', '2026-02-20 09:11:22', NULL, 0.00, 'active'),
(84, 'Chidera Frank', 'franknationworld@gmail.com', '$2y$12$NFRofg5e3P5BcP67DZammO4FQFt9/.z8LzMOY/NejHQYk96K/tJNK', '2026-02-20 09:24:31', NULL, 0.00, 'active'),
(85, 'Wisdom Monday', 'wm9753642@gmail.com', '$2y$12$oG4a9xDMKVhwX3OAQAIHnOLbwJ2jCJw.MpLaYVrFEpj0wweWgsMGS', '2026-02-20 10:27:33', NULL, 0.00, 'active'),
(86, 'Bobola Oladimeji', 'morganwall665@gmail.com', '$2y$12$tHatVy8rUyprHeSGgGvwd.s7Q3DA3lAXnUkZljjo0jg2LdGX0vIoa', '2026-02-20 10:59:40', NULL, 0.00, 'active'),
(87, 'Sunday Francis', 'Sundayfrancis3310@gmail.com', '$2y$12$LYw24QbBILE8ZjSgd4gSMOFKGsn4T2b8dtGXTxfrORt34NmA2lMWu', '2026-02-20 11:11:44', NULL, 0.00, 'active'),
(88, 'Michael James', 'christopher.thomas0953@gmail.com', '$2y$12$FuOGj1yGUwwh6KYOZ4rS0u0x/U16q9QX2C3sCJYHtHxA8YZ3mwoXu', '2026-02-20 11:41:46', NULL, 0.00, 'active'),
(89, 'Dickson Jor', 'nurun7207@gmail.com', '$2y$12$QusXrC7ZVBLpsYmTcljtq.1SL0Ot1ueXmh9dS8POWqcmSFHXVDobq', '2026-02-20 12:04:50', NULL, 0.00, 'active'),
(91, 'Henry Ebube', 'chijiokeh492@gmail.com', '$2y$12$as7MiHhFKuD5/bD0UkhmvukXq83ZpYoH4MkQ8NudvIY.a8ISUwwoi', '2026-02-20 12:13:13', NULL, 0.00, 'active'),
(92, 'NBA NBA', 'dannysteve185@gmail.com', '$2y$12$1e17Vh5oGLtAb6QRA22HY.9pdDr9.lGNGYgggv7m/VthjFD0lr9EK', '2026-02-20 12:20:06', NULL, 0.00, 'active'),
(93, 'Dovey 🕊️ Cute', 'shulamiteifeomajohnson@gmail.com', '$2y$12$8BW.go8MaD/uoyZa17E5H.gljYLp7DcXMn.dfDKwIRPRUfLL7oTKu', '2026-02-20 12:27:35', NULL, 0.00, 'active'),
(94, 'Sunday Enenche', 'mrkeanureeves057@gmail.com', '$2y$12$xCHwf3HNdzfGkiEeLgwF9ew6swPoO8BJPaPaUS8pvFIAcQYFeU8Ha', '2026-02-20 12:34:24', NULL, 0.00, 'active'),
(95, 'Plankat Mark', 'plankatmark@gmail.com', '$2y$12$K/n98So4hRam86p9Ef9TLe8BDMspciLY40n6NTe.hMNcZ4W2Gq7mS', '2026-02-20 12:35:36', '2026-02-20 12:39:48', 0.00, 'active'),
(96, 'Victor Victor', 'wireboo9@gmail.com', '$2y$12$8BREk3VFXoTSiGFiNM04/OlxIVbZkFbzZsFfe8j.Usiih1/itlfFm', '2026-02-20 12:39:39', '2026-02-20 12:40:47', 0.00, 'active'),
(97, 'Adebayo Blessing', 'Oluwabukunmi262004@gmail.com', '$2y$12$Z4bMA85UoIKaDn7Djpwdae1LMFoLY1jpKFlqfIjlR0yLyyE0HdX.C', '2026-02-20 12:41:03', '2026-04-10 10:28:11', 353.48, 'active'),
(98, 'Pluto Yeet', 'plutoblossom018@gmail.com', '$2y$12$04mpgShQP02NEaukQmgnPO/31QH6MkFzy8mM3qhQesGTYbH47.sA2', '2026-02-20 13:01:53', NULL, 0.00, 'active'),
(99, 'Samson Progress', 'samsonprogress351@gmail.com', '$2y$12$3RxWPpmLnfZFql4ZPG3bAe4kaXaAZLxHX6qnqhq3KTYiFhh.PQX0C', '2026-02-20 13:06:54', '2026-03-30 19:02:11', 0.00, 'active'),
(100, 'Olarewaju Jamiu', 'olarewajujamiu024@gmail.com', '$2y$12$OmihzPJBUf85RmZxaKV6c.IC71/gQ1axOw6UO84FJtGJfIsiPpbrW', '2026-02-20 13:09:30', '2026-03-07 11:55:37', 0.00, 'active'),
(101, 'Fresh Boi', 'awoniyifaruq1@gmail.com', '$2y$12$RSdAXUPSIsabs6WKJTnCceVOvMqZHHBsyaAhw/Z.nZ3NJAe1Xasw6', '2026-02-20 13:27:01', '2026-02-20 22:15:36', 64.59, 'active'),
(102, 'Felix Paris', 'parisfelix77@gmail.com', '$2y$12$t3sgVgFM8XkxYkFp8I5KEuJhWm9BDHbq/sDu1fjUFk2GlKMtatUpe', '2026-02-20 13:45:50', '2026-02-20 13:48:16', 0.00, 'active'),
(103, 'Pink Bliss', 'chigoziefavour343@gmail.com', '$2y$12$F.cgk7ggu3jTvYt6WYFe/u9lg5jspCXpVJEayJeb.pnqvCPHxEP8G', '2026-02-20 13:59:05', NULL, 0.00, 'active'),
(104, 'Iwojemi Augustine', 'aiwojemi@gmail.com', '$2y$12$dJ9U.ou9dkDRTQoRnZiE0e7m0K.xHlYLD.DDdZZKmtQUYqPshABZG', '2026-02-20 14:34:53', NULL, 0.00, 'active'),
(105, 'Mandalin Melissa', 'filipejohn16@gmail.com', '$2y$12$IEitcd5fq.jF4tRXNcnD9O0t0vEFO/zgK1bxGyxckksj/ZvdZYk16', '2026-02-20 15:16:26', NULL, 0.00, 'active'),
(106, 'Ogechi Ezeyibeya', 'rechardsteve939@gmail.com', '$2y$12$UW1YQkSIZus6I7PcIxv3U.8QiZvX1NokphcLYjw/6WakLHeuEA1m2', '2026-02-20 15:54:48', '2026-02-20 16:01:24', 0.00, 'active'),
(107, 'Mustapha Lamidi', 'hernydick494@gmail.com', '$2y$12$8HAFiHzuGehmMYPJN9GeVubmUiQ4sDd.zZCzhyUw945wfdgRq1aKW', '2026-02-20 16:04:51', NULL, 0.00, 'active'),
(108, 'John Samuel', 'jimin12345muna@gmail.com', '$2y$12$wqUaZ5XXhlJRZRprPKaXA.5DwsD8SuYVbVbn4EE2LK/nPFEgw9kCa', '2026-02-20 16:09:11', NULL, 0.00, 'active'),
(109, 'Zubair Zubair', 'zubzey53@gmail.com', '$2y$12$krKlan67wCjeSRVb.LyLgu8520.0Rbm2Wrmk2aunBw1nv2XBEnvDS', '2026-02-20 16:30:48', NULL, 0.00, 'active'),
(110, 'Dave Paid', 'davidotokhina713@gmail.com', '$2y$12$MJaBe.zc8fFtMMan8YCkxuD7GxYp8TbtihU3FLzo8PSgWY/f4mf1W', '2026-02-20 18:11:00', NULL, 0.00, 'active'),
(111, 'Oloko Huzzein', '52qpv5hcmv@privaterelay.appleid.com', '$2y$12$r3z3lYmIf/B9Eeokt3EqJu9NDVghGk6bk2qjWdoaajTA4dT0ONTCi', '2026-02-20 20:26:01', NULL, 0.00, 'active'),
(112, 'Adelin Luna', 'elmerarians@gmail.com', '$2y$12$f096xfVbzxvJ31AParjSiuMbYSfl1zbjJvXY9lkxwNvfRK09NQ31W', '2026-02-20 20:30:35', '2026-02-21 04:59:24', 53.76, 'active'),
(113, 'Fav Judah', 'oluwamewofavour@gmail.com', '$2y$12$.3yvdhockly1T7go.a7Zluk.b5Khk8AjDGLSV4W1RfE7PUK3uG5f2', '2026-02-20 20:38:52', NULL, 0.00, 'active'),
(114, 'Adeniran Abiodun', 'aadeniran480@gmail.com', '$2y$12$b0KlmwLSSLBOe3xqdYubbuXPOHbjCI9TXj2WBRJ98zPquCXZ5FKpi', '2026-02-20 21:25:08', NULL, 0.00, 'active'),
(115, 'Go Do', 'zoe950493@gmail.com', '$2y$12$ofes2krjwW.LqlHpRUjM9O8PUMl1v7M2YTPNo41QP2i/ce.3NA2k6', '2026-02-20 22:03:18', '2026-02-20 22:03:30', 0.00, 'active'),
(116, 'Ibrahim Alhassan', 'ibralhassan@gmail.com', '$2y$12$Z3XwOAptQ3cpUHhofJZLfuFtCvmN9EPpVfubkrOwoUvjUC2oh8Hz6', '2026-02-20 22:03:21', NULL, 0.00, 'active'),
(117, 'Lover Boi', 'somc55074@gmail.com', '$2y$12$GGn0RR2GSDizYYQW8KKTweMittjY2MIxgpUtW3mgSyB1RJM5/wGMO', '2026-02-20 22:18:14', NULL, 0.00, 'active'),
(118, 'Yagi Level', 'salammoshood14@gmail.com', '$2y$12$iV/czrSZ.x4j8mnwM1QKsOqu4ihj9CB4.nbRx4k/qhzfld0b7nfKa', '2026-02-20 23:09:38', NULL, 0.00, 'active'),
(119, 'Batho Williams', 'Bathlomewwilliams@gmail.com', '$2y$12$pSQs8LVWM/KlqwWz8fL3muUl4lg4bwfyEZVveq0jJjrxysEz9l6je', '2026-02-20 23:12:51', NULL, 0.00, 'active'),
(120, 'Jay BANATY', 'bantyjapheth1@gmail.com', '$2y$12$oPdqXN4QerIY.JdJlE.OKuNNKyAnEXvWa4pLTCvnFiB2yNcTzNp0.', '2026-02-21 01:40:54', NULL, 0.00, 'active'),
(121, 'Christ Banny', 'aliceclark.official@gmail.com', '$2y$12$o0xfwomKejXg4PH.juIv5O9jf/r4XaxdwAarf5Uq0YNT3USNPeEQq', '2026-02-21 01:41:27', '2026-03-17 15:04:39', 0.00, 'active'),
(122, 'Hamid Nuhu', 'privatchat2194@gmail.com', '$2y$12$1ovJxQxClrmPgiJZat1.YuJPwmAca3LprMlrVhXPHhH74Rc/9Rwby', '2026-02-21 03:18:55', NULL, 0.00, 'active'),
(124, 'Idan Popu', 'healerspiritual024@gmail.com', '$2y$12$pXtStHN2gWHHXmUNplJCM.1q3/vyGnInXfj7DLJz0ZmP4aTWrd.dS', '2026-02-21 05:01:16', '2026-02-21 05:14:11', 0.00, 'active'),
(125, 'Alexa James', 'Rj3807832@gmail.com', '$2y$12$B8r/8TxmRnLuojE7lO.YSuKgqbPgtnE2PBQY421N2Da23k9LKueUW', '2026-02-21 05:52:58', NULL, 0.00, 'active'),
(126, 'Gofcc Cvg', 'Cletusgodwin2020@gmail.com', '$2y$12$YaJPnyQ7kTDcnXsI2zdIf.7..m/vZbvgwC90/m8BoLW.jOXFAQlXC', '2026-02-21 06:27:43', '2026-03-05 11:54:18', 0.20, 'active'),
(127, 'Geneva Michelle', 'rdenon58@gmail.com', '$2y$12$gbNpH1azmUWvsMVgH2Wbte34cjoXrmidJizEa1tsnAu9asXclvswi', '2026-02-21 06:33:40', NULL, 0.00, 'active'),
(128, 'Deji Deji', 'hassanayodeji44@gmail.com', '$2y$12$l.4K763lfo6TBgNPbHewS.btRq.InxYFRlBaanaaCCA10vqBAAAdy', '2026-02-21 07:12:33', NULL, 0.00, 'active'),
(129, 'Andre Bankz', 'andrebankz.szn@gmail.com', '$2y$12$aCWumW/cHjWkJakag/575OolQUn4rgOSN//xOzZU1SIWqjqdlATgK', '2026-02-21 07:20:23', NULL, 0.00, 'active'),
(130, 'Ricky Rainz', 'henryike703@gmail.com', '$2y$12$nmq8vlN8ijPnpNMBPBmvVecSwSRfdNLMifyBFuPMCy.awhnhe2iwa', '2026-02-21 08:36:50', NULL, 0.00, 'active'),
(131, 'Jay Bee', 'tajudeenjubril05@gmail.com', '$2y$12$/tP5GTAuQQ4Vj7utZ9b8LOCyKCyOJD9I4CTJU.jE0k6.lbELLHwf2', '2026-02-21 09:28:24', NULL, 0.00, 'active'),
(132, 'Abdulsamad Ismail', 'abdulsamadismail911@gmail.com', '$2y$12$4juew9GG8eFdj24Bb5.iB.kwXxaQ7Bs0R8KGahspZD/UYuLt7YTvS', '2026-02-21 09:46:54', NULL, 0.00, 'active'),
(133, 'Temilade Ganiu', 'sarahbentley221@gmail.com', '$2y$12$EteXNlxjWorVCHVR8cEeN.clkRIF7.pViHwo2ka5yv2BcK8qUZlS6', '2026-02-21 11:10:06', NULL, 0.00, 'active'),
(134, 'Wisdom Egba', 'wisdomegba469@gmail.com', '$2y$12$wLbvfRF7EjKjHv2Ha3qBNuYccwraZX4BQI6lihO7fIJp8qzZh8E26', '2026-02-21 12:31:19', NULL, 0.00, 'active'),
(135, 'Agu Victor', 'agu3464@gmail.com', '$2y$12$sCQN5TChTsAeTviwih0iFO/Jd829e8MfcFq1S4J0Psz4giOfYAWay', '2026-02-21 13:24:11', '2026-03-01 17:43:31', 0.00, 'active'),
(136, 'Big Joe', '4lowwolv007@gmail.com', '$2y$12$cIy9vP11oUCsfLxIXJ178uqMpSSNhvkg1a1OIq59GmvFs3sNA0FUu', '2026-02-21 13:33:30', '2026-03-31 15:13:40', 0.00, 'active'),
(137, 'Gentle Boy', 'mr1213566@gmail.com', '$2y$12$GdoMuBVS2imVtXnMaxwfnumNoagHs/ueFECijcAvQDYkXtE3opNOG', '2026-02-21 15:14:51', '2026-02-22 01:43:24', 0.00, 'active'),
(138, 'Jay Jay', 'silentpaid966@gmail.com', '$2y$12$rX/oKa1CYEuM3V8f4YEJYuXGl4zk4KSXZxqdgrKqz6sQQYfiLR2E.', '2026-02-21 15:55:08', NULL, 0.00, 'active'),
(139, 'Kenneth Kefas', 'kennethkefas607@gmail.com', '$2y$12$VSN0.akDgYPzKyCRsgpkjuuwL1hhXmPqsh7/Ug0i5ia//hN7A4Rse', '2026-02-21 16:58:38', NULL, 0.00, 'active'),
(140, 'Oyeyemi Dada', 'Dadaoyeyemi112@gmail.com', '$2y$12$nOE8vVVyZVG9sSSvUvGH.uJGKNzyVW08TeWDcNv7QN5GVIHmlWWHG', '2026-02-21 17:16:07', '2026-03-24 20:00:41', 0.00, 'active'),
(141, 'Ebuka Nwokwu', 'nwokwucharles55@gmail.com', '$2y$12$/UXRusNddb5QR7bB8BrLgOMRJkdfb0EsA65FC00twvhXyHmlAWAvq', '2026-02-21 21:50:21', '2026-03-19 06:16:32', 0.00, 'active'),
(142, 'Abraham Don', 'ejofotancardimous@gmail.com', '$2y$12$lqXHgg3gfem46w3HQ1WTUu7NawNdgzcddZ4om.ELpxkdI1xK.7Q8C', '2026-02-22 00:20:31', '2026-03-18 18:57:48', 0.00, 'active'),
(143, 'Prince Armani', 'princearmanirecord@gmail.com', '$2y$12$UU15Qd.MgGyjNTYht2Y7suu4n0.5fgQ/9wj5J35r3zgF1yEl6ZoIe', '2026-02-22 05:23:02', NULL, 0.00, 'active'),
(144, 'Busayo Odumosu', 'odumosubusayo920@gmail.com', '$2y$12$bBnrRhJbYrKIhCwWfkt.kOUBaedRw4JzElMN8k3IIVvnalW7yx3fa', '2026-02-22 05:46:01', NULL, 0.00, 'active'),
(145, 'Boluy Raner', 'jiwas84424@ikaus.com', '$2y$12$p8fiUsjDSHQOVIcBq99.ue3oSPN4wTGnlZyr/iQGB./jTCK0lh.HS', '2026-02-22 13:46:41', NULL, 0.00, 'active'),
(146, 'H1 Doe', 'dme745283@gmail.com', '$2y$12$wf362iHf8x.krhjCpgA/0uCEkdedt6D1HiMKpy0fnWP5SMjlwCBjO', '2026-02-23 09:53:37', '2026-03-03 08:26:58', 0.00, 'active'),
(147, 'Emmanuel Ogu', 'eogu8779@gmail.com', '$2y$12$PnvzwKkMfn8Tei2akP80SeB7g6v2kvZk2U4rlgbVmLtrNrC/gyXDa', '2026-02-23 18:20:39', '2026-02-23 18:24:17', 0.00, 'active'),
(148, 'Marcus Zougbo', 'marcuszougbo@gmail.com', '$2y$12$xevY3L31Mc4bvrSD8P3wIeyBh.ZHm01GCrsJ0xQSU0wOGb00Igl6e', '2026-02-23 20:14:54', '2026-03-17 22:20:38', 1597.55, 'active'),
(149, 'Peter Oke', 'binancesspport@gmail.com', '$2y$12$6ZWnfDe2c4M.R7I0NJrXx.JVF5oiECoWX7cg6omOP.ZxAZzzOyEYi', '2026-02-24 12:20:20', '2026-02-24 12:23:32', 0.00, 'active'),
(150, 'Chinonso Chibueze', 'chinonsochibueze87@gmail.com', '$2y$12$z44HHyr2DUOMUVujotRnq.zv3CJIIYC7mD25ztXHPdjd6s/hELNf6', '2026-02-24 14:54:25', NULL, 0.00, 'active'),
(151, 'Okunfolami Omotayo', 'tblissdc@gmail.com', '$2y$12$EG75JB.Cq5QOnu41Ad4AXuGrePX1xh7Z2kcqKu7r51mCQqAQ2cg8y', '2026-02-24 14:54:27', NULL, 0.00, 'active'),
(152, 'Big Ben', 'only1cipherking@gmail.com', '$2y$12$vTuWxHDd9aRD56BrjcWdzuIFrU5KA/DMfbEwM9XByPwZkedXN9Epm', '2026-02-24 14:55:03', NULL, 0.00, 'active'),
(153, 'Alex Amachree', 'alexfba4@gmail.com', '$2y$12$xuA1DGo56Cqsb4EQUtn3he05VMot/0hbSRfeExwlmMl2dE2blNI1O', '2026-02-24 14:55:08', '2026-04-03 02:11:22', 0.00, 'active'),
(154, 'Yahaya Yakubu', 'yahayayakubu66603181@gmail.com', '$2y$12$factOvh9hvk2UynyVhemfuiedZail2.j9Sz6jrSo8kuCa4L.DyPIi', '2026-02-24 14:55:30', NULL, 0.00, 'active'),
(155, 'Audu Jude', 'audujude51@gmail.com', '$2y$12$pDFfJ2HOkqYNi/9SSPMoGOkCsfJonBxLqutvukjJdHgyL6zd9sOZq', '2026-02-24 14:55:33', NULL, 0.00, 'active'),
(156, 'Daniel Ebikeniye', 'rehack903@gmail.com', '$2y$12$/pILgqV89LXSdc8/MlXLGuh1vO8WVVO9LLuCY32RiCaRfu69LW3P2', '2026-02-24 14:55:42', '2026-03-31 12:23:01', 0.00, 'active'),
(157, 'Destiny Jey', 'evildestinyfxx@gmail.com', '$2y$12$3P2i5RkckpQQ/NzsuCz7n.XgFlTqROv6dCCVn2FWvlzT/6PZz5z6u', '2026-02-24 14:56:10', '2026-03-07 03:46:46', 0.00, 'active'),
(158, 'Oluwa Damilola', 'oluwahdamilola9@gmail.com', '$2y$12$4OMS0mbgdu5/nTcoZ06lCu0.QnLM9mIibJHRCyAybV1zzYJMa6dOq', '2026-02-24 14:57:04', '2026-03-03 20:28:22', 0.00, 'active'),
(159, 'Justin Berry', 'berryjustin216@gmail.com', '$2y$12$Wdc2odS/ykl6xtlk0.n88uAskjFm6lj6bZCPdFmWqFXE1S23YKaha', '2026-02-24 14:57:50', '2026-03-23 11:53:07', 75.20, 'active'),
(160, 'Emmanuel Mel', 'egwufederick45@gmail.com', '$2y$12$z5Ju21h.v5k/k8gvgCIF9.NL0c.1W8.VLpzPmoHng.7Afq9O.0go2', '2026-02-24 14:57:50', NULL, 0.00, 'active'),
(161, 'El Escobar', 'abnaira1881@gmail.com', '$2y$12$V/tvw0kDsjlzA0w1zK1YmOpI797psEg7tqOzrbotJhnde13ISoFIS', '2026-02-24 14:58:01', NULL, 0.00, 'active'),
(162, 'SADIK SAMAD', 'sadiksamad65@gmail.com', '$2y$12$fzVykOt1im4o8cHzErxLIeNymubx1qpRDVKbEQjoX1ZhWTTJq94gC', '2026-02-24 14:58:26', '2026-02-24 15:00:59', 0.00, 'active'),
(163, 'Jee Graham', 'jeejackson389@gmail.com', '$2y$12$FUv98RH4d9RGfCuHyDrB2.aFn0/Z10/eXY/EtxvbISURqJKWHycIe', '2026-02-24 14:58:30', NULL, 0.00, 'active'),
(164, 'John Doe', 'ezekielolahav@gmail.com', '$2y$12$jiSzMq.dcg6s/NzsUNCaoeUmdKoZl0gunz2rBWAUudkCfSVOgN.CC', '2026-02-24 14:59:14', NULL, 0.00, 'active'),
(165, 'Christopher Chisom', 'kriszprince@gmail.com', '$2y$12$R5pS3j4OmZQSNWRaf89nAeUsMO6Puv0LW.h.ogVQrIgceiquBWTJy', '2026-02-24 15:01:02', NULL, 0.00, 'active'),
(166, 'Adigo Sunday', 'adigosunday194@gmail.com', '$2y$12$YvcS4GZnP99z36mVfwAkT.HSvctl/xmq8HrurbZqQix9GHIsAWBmO', '2026-02-24 15:03:16', NULL, 0.00, 'active'),
(167, 'Arebisola Timilehin', 'arebisolatimilehin@gmail.com', '$2y$12$zHDWL31oUBCum4nCIixqSeDW1bRRrjonsmjWJw/bdG0eGaOcVGW4C', '2026-02-24 15:03:24', NULL, 0.00, 'active'),
(168, 'Yemi Owonidahun', 'owonidahunayemivictor@gmail.com', '$2y$12$p/dOfKTu.RL64gxbxES4AO7ozEO3Smp2pt4oNLjGx0/fU2Ktz9E/O', '2026-02-24 15:07:06', NULL, 0.00, 'active'),
(169, 'Olalekan Oyeyemi', 'olaoyeyeme002@gmail.com', '$2y$12$NbnBP2x3oP6IgPaTIOHb5OKFcZaRDlllLo6ahzrIecRCyPfVnHaKS', '2026-02-24 15:08:27', NULL, 0.00, 'active'),
(170, 'Umar Sule', 'suleunar35@gmail.com', '$2y$12$9ZQ3r9lTUSP88J9zZGKZU.easbsjLryK3CYzneUFIsqNGmySqQuYa', '2026-02-24 15:09:18', '2026-02-24 15:49:22', 1212.00, 'active'),
(172, 'Lympo Cashy', 'lympocashy@gmail.com', '$2y$12$MdGap/6cdg.0cTw5F/ESsOK6y0MevGqUlf/SShTUzQMoaoH2xvBfC', '2026-02-24 15:14:57', NULL, 0.00, 'active'),
(173, 'Prince Ndukari', 'princendukari2004@gmail.com', '$2y$12$3UtDDEVT5Bis5KZ9Q3EwluIzhYoJvtRWMYfhkSol/OTRzkrC7dOEW', '2026-02-24 15:18:17', NULL, 0.00, 'active'),
(174, 'Ezeh Chinecherem victor', 'donvicdemboyz@gmail.com', '$2y$12$7ENRJVb7I3G7TfvQyrKlBexyktilgPzReTNDi0H8aA/Fox4L.ffPG', '2026-02-24 15:53:10', NULL, 0.00, 'active'),
(175, 'Dick Esegbuyota', 'nathstarboy@gmail.com', '$2y$12$o2HyD190tmkvl3W7KnI/beNSt/SR9KLSlMk6.YR2jkbmCnBoF/O/6', '2026-02-24 15:57:13', '2026-02-24 16:16:12', 0.00, 'active'),
(176, 'Kassie Khalol', 'kassiekhalol@gmail.com', '$2y$12$cGu4eaNkqKEFcGUWtpBDlO2STV/8lX6T6e7qUQ3fH4NALV.zzrWJ.', '2026-02-24 15:57:14', NULL, 0.00, 'active'),
(177, 'Igs Pallazuo', 'iampallazuo@gmail.com', '$2y$12$Ue5vZp51jVygTfgr4udc7OVGJxjBhqG2Ner/iK13I9JuNPBGtpzT6', '2026-02-24 16:00:43', NULL, 0.00, 'active'),
(178, 'Addison Cassandra', 'addycassy1@gmail.com', '$2y$12$9/TzpKc.DSx7spSgOp.UfO76DFVQRa7EXNzPy0xCMELFhU62IWvR.', '2026-02-24 16:06:23', NULL, 0.00, 'active'),
(179, 'Bello Oyedele', 'bellojamiu436@gmail.com', '$2y$12$.j8/cFA0nGSyyjWxhbmSFezSX2880UeOBVxQPy5V5X8Ay1xWg1LQO', '2026-02-24 16:09:46', '2026-02-24 16:10:09', 0.00, 'active'),
(180, 'Self Ikr', 'howdysuccess@gmail.com', '$2y$12$yc/DfOXluv05QgglmdeXruCzyr./SnTjDMdH5dm7uRzJUr/MP3XAO', '2026-02-24 16:12:51', NULL, 0.00, 'active'),
(181, 'akinwunmi Gbenga', 'akinwunmigbenga97@gmail.com', '$2y$12$0mqbnd3PNd99civQ8g/TUOFQFskHiSLBJArcDsswXq6TfnT0gqQsm', '2026-02-24 16:24:47', NULL, 0.00, 'active'),
(182, 'Chigadi Exchange', 'fromfryingpantofire@gmail.com', '$2y$12$lmDIAbyrQK3fASRKyK3nMOYLtr5aWlJP7O3DIN8dgcg.RBNM6PuAG', '2026-02-24 16:30:24', '2026-02-25 13:52:32', 83.00, 'active'),
(183, 'Ishaku James', 'ishakujames990@gmail.com', '$2y$12$5sqBa47tW0Cmhq82FrEvFeKQs0pEmKlVcF32EQAiZlxm8AI2Gl2Gm', '2026-02-24 17:19:38', NULL, 0.00, 'active'),
(184, 'John Gekj', 'damirichi1687@gmail.com', '$2y$12$tGs.TrdZaU/ZmDLEibjYa.n/c.mPTQrQnwESvqQRWAOIy8jVjIIBW', '2026-02-24 17:28:23', NULL, 0.00, 'active'),
(185, 'Frank Smart', 'franksmart305@gmail.com', '$2y$12$1V9Br/ZY4I9tcCeF5Xq9huh2QZpnTiDy9QtCmLR456NJqtZb5.exG', '2026-02-24 17:47:46', '2026-02-26 09:29:44', 0.00, 'active'),
(186, 'Caleb Kelly', 'calebexecutive842@gmail.com', '$2y$12$GmK78diP/wXdeZ4raYeF2eVgHLlttOHPWg8gBVUlcsJhkVTBuNf.u', '2026-02-24 18:18:46', '2026-03-13 15:04:38', 0.00, 'active'),
(187, 'Richard Deo', 'deorichard68@gmail.com', '$2y$12$EZ7OU4AkVAgxC0v8I9nYm.cowFUzyX71nJ2ML9FamRlnlBLRsaGGO', '2026-02-24 19:22:56', NULL, 0.00, 'active'),
(188, 'Sam Son', 'samsonabayomi580@gmail.com', '$2y$12$BvGM.Fx29nnamr6Rr1Qa5Ot5s7Lj4cxuvHNGuyK1bqbiDdqhOpYrq', '2026-02-24 21:34:24', '2026-03-19 12:54:55', 0.00, 'active'),
(189, 'Adelani Gbolahan', 'adelanigbolahan3@gmail.com', '$2y$12$VTfvohMPnRVU/YQPzbIrEuT407grjL7efrqRPaIv9I1Xq5xdvqU4i', '2026-02-24 22:19:48', NULL, 0.00, 'active'),
(190, 'Oraka Samuel', 'orakasamuel57@gmail.com', '$2y$12$8W6JP4FhpZrVGz15qKgeius9URDREwcVOWG7DoUtKqbO6mGcjAog2', '2026-02-25 04:36:01', '2026-04-10 04:19:58', 36.00, 'active'),
(191, 'Oluwa Succexful', 'frankdenisa15@gmail.com', '$2y$12$zHX6MJdHAJ18RTH23cx9T.XD/m1l.X296kKxX2J4g8oOsTIwXTuIO', '2026-02-25 05:29:07', '2026-03-17 09:04:32', 33.69, 'active'),
(192, 'Adewale Olukoya', 'adewaleolukoya62@gmail.com', '$2y$12$QXI3UBJwq3KB5WUT7L1Qk.d9RviMCIEESBzfboygPaUAh65rIvRC.', '2026-02-25 06:17:04', NULL, 0.00, 'active'),
(193, 'Nancy Benson', 'chijiokeokoye38@gmail.com', '$2y$12$5MxNerwh3hpFOp6ZvhV5ee0M1rMHmKx3fvjXpzf.T2EQQK4cZDYI.', '2026-02-25 07:44:03', NULL, 0.00, 'active'),
(194, 'Abayomi Micheal', 'ashfordhannah85@gmail.com', '$2y$12$Ms3jv5.2z8MjlAr0UFIqiOEbFcxfWIQkk7p00Oj8/1JiO0AF8c6YG', '2026-02-25 08:30:17', NULL, 0.00, 'active'),
(195, 'Boost Withwally', 'boostwithwally@gmail.com', '$2y$12$7EeEqpMERCPga1BY3JMm9e4NSs7d/PhO0rSYaNfRg7Oezaovpl/iK', '2026-02-25 10:20:32', NULL, 0.00, 'active'),
(196, 'Elvis Omorogbe', 'elvisphiroza@gmail.com', '$2y$12$ob/kLPNuSb0j.OPbsCDmn.ZLGd/UUWRAgF2z3MPgoNhiNYdQNbBuq', '2026-02-25 16:43:59', '2026-02-25 16:45:49', 0.00, 'active'),
(197, 'Ede Sopuruchi', 'blackspace709@gmail.com', '$2y$12$jQegnzcXBZHvAUpzNG5Z6upkwR7AcHSPGq1eIaKh4/02suFhXTE.e', '2026-02-25 18:05:57', '2026-03-11 01:10:43', 0.00, 'active'),
(198, 'Austin Saul', 'gstnidoko@gmail.com', '$2y$12$wA9iydNl9zthcCtT53eyKuQy6Lu8Q4P.P32M8.UGE7At1NnyzhJBO', '2026-02-25 19:06:06', '2026-02-26 18:05:35', 0.00, 'active'),
(199, 'Isaac Odemwingie', 'odemwingieisaac1122@gmail.com', '$2y$12$zqrsJgCJFMhPQYxg5/jmtOed6MrFExBx/4O/i343rGNDstCd94Jmm', '2026-02-25 19:06:29', '2026-03-04 22:27:31', 5.00, 'active'),
(200, 'Ogbonna Smart', 'cheayoungsophia@gmail.com', '$2y$12$DtUuvHJ4b3xPN8O60L9tKuM/BAYXYGm8PwLfUtedexP1KzZcLNlY2', '2026-02-25 19:07:15', '2026-02-25 19:08:04', 0.00, 'active'),
(201, 'Gee Wayne', 'bellofgodswill477@gmail.com', '$2y$12$2LIhdk6SvVEiJqlcEEgV.enTMjSthr2LYKvejIGn87QiS3igSke/a', '2026-02-25 20:10:39', NULL, 0.00, 'active'),
(202, 'Sammy 4pf', 'sammy120120f@gmail.com', '$2y$12$u7M/n4Te8rcyghv7JZwgFuCleJ8WqpARn5WzU7op8d8nHts5rgE8m', '2026-02-25 22:00:38', '2026-02-26 00:16:45', 2760.00, 'active'),
(203, 'Marie Jane', 'mariejanecollins@gmail.com', '$2y$12$Yvg7Ey7kw2UO4w1IXgai1.9w0V.PdtdzWLpeOWS6vKdvZi/aPrJz.', '2026-02-26 00:38:37', NULL, 320.00, 'active'),
(204, 'High Jokes', 'john22@gmail.com', '$2y$12$oZoovPHJFinSgEP/RVisEOsIsDEu.wWUsxcfxGT.gbmCcpU9vK1ee', '2026-02-26 03:55:37', NULL, 0.00, 'active'),
(205, 'Moses Walters', 'moseswalters00@gmail.com', '$2y$12$thCzt/.L4X7rR0gLq516tepQdYGEr22mCaG7p2Wr8HWSF.8M4HnmS', '2026-02-26 04:50:22', NULL, 0.00, 'active'),
(206, 'Oghenero  Godday College', 'oghenerocollege8@gmail.com', '$2y$12$SKOs8NVN5Ax/B.dBb1nakeFA0REavvl02/rUm1jxvpJoPhxM8Jm2m', '2026-02-26 05:13:32', '2026-02-26 05:15:07', 0.00, 'active'),
(207, 'Johnson Chujor', 'johnsongeorge748@gmail.com', '$2y$12$V/Hx8.MO7vGP12.9Q78v8u68HiA54a8qdKqbl9C6lzaqJlu2kuila', '2026-02-26 05:43:42', NULL, 0.00, 'active'),
(208, 'Imade Marvis', 'imademarvistar@gmail.com', '$2y$12$idyUmZHE8AJSsivPeDDeUercrsCb..WwWLdHj7.4AcNjqNWQOw5Lm', '2026-02-26 07:26:24', NULL, 0.00, 'active'),
(209, 'Nwekeike Chibueze', 'chibuezenwekeike4@gmail.com', '$2y$12$8CcDp9kS4dLwdirX3DFaYOevu8k2SLoEjPBlrYX47OgKYXxFaVjua', '2026-02-26 10:55:29', NULL, 0.00, 'active'),
(210, 'Adolfo Sigler', 'adolfosiglerzoq38@gmail.com', '$2y$12$ihrsr3uc2p.eC0LhJmEbW.zpAm3t5DfImuMBrUDv.3z2KXGZeshyu', '2026-02-26 14:48:23', '2026-03-24 15:19:11', 0.00, 'active'),
(211, 'Emmanuel Ayomide', 'obideleendurance200@gmail.com', '$2y$12$zro0QHWYWUFp0IB4P6Iw2.yqkCWQepvnOlBR3R6/LU/H1bjt.QgYe', '2026-02-26 16:34:32', NULL, 0.00, 'active'),
(212, 'Henry Ben', 'camilletiffany6@gmail.com', '$2y$12$nnWEM/oi1M8OxW34y3Nb/uP/3AiHV376GepaHJ2d/atfdKwHOGoES', '2026-02-26 17:35:45', '2026-03-27 02:51:27', 810.00, 'active'),
(213, 'John Joshua', 'princesmucana@gmail.com', '$2y$12$hWCP7tJr6dD.J2W7CXyfNumsZRP3HNi4T1Pm3C7tdzVGgpAZX1Brm', '2026-02-26 18:27:39', NULL, 0.00, 'active'),
(214, 'Arnold Jones', 'arnoldjones1091@gmail.com', '$2y$12$h0u6E8QRNa1YrqOJY.puOO.di1FO2FcMVKx7NIMiA72VKaAbvja92', '2026-02-26 18:57:49', NULL, 0.00, 'active'),
(215, 'Marie Hoffmann', 'mariehoffman155@gmail.com', '$2y$12$de6of4gFHFNPBz4a9lQTjOJ.OR/KfG4E21K5DA7YN9ksRsl2KXl5K', '2026-02-26 19:11:32', '2026-03-24 02:32:24', 1164.23, 'active'),
(216, 'Victory Joshua', 'victoryjoshua1985@gmail.com', '$2y$12$YEiuw4mrMX0UnwgWFx/MdevudLg79.dh1QTnBMnfsEvMQH4VWkXb2', '2026-02-26 20:12:20', NULL, 0.00, 'active'),
(217, 'Chinonso Paul', 'nonyonyeong@gmail.com', '$2y$12$vMLsbPDnfg3d81ufQmS6rO0aYydcwOU.OafHRLtpt8wW2pBaz6yLa', '2026-02-26 21:06:58', NULL, 0.00, 'active'),
(218, 'Chiboi Emma', 'emmanuelnnaekezie027@gmail.com', '$2y$12$IkiebmWbF20J3Zz69C4sAukBY0kyqedhozTG2kCu0oHKpGjOWVmqe', '2026-02-26 21:45:37', '2026-02-26 21:55:01', 0.00, 'active'),
(219, 'Peter Singnap', 'singnappeter1@gmail.com', '$2y$12$v9FQLKrIsU9Nu..G2SRmoe8xGRxae77V5VTlD.CALfskcitbHK/Vi', '2026-02-26 21:46:39', NULL, 0.00, 'active'),
(220, 'Adams Sam', 'adams141994@gmail.com', '$2y$12$cZ3aj/e5JlDSq8QzWVRikOiVTVcpTC3L/IoGr/NOv5.h8E5hvxwQ6', '2026-02-26 22:38:04', '2026-02-28 17:58:14', 0.00, 'active'),
(221, 'Johnson Abayomi', 'jonzzymuller01@gmail.com', '$2y$12$VrMDMfpm5xlOte4rd5RZ0.uI9rIg7We1MTTvIY5aEBhZmoP7qPAYG', '2026-02-26 22:50:48', '2026-03-14 00:40:35', 0.00, 'active'),
(222, 'Nevada Sea', 'wenscristy@gmail.com', '$2y$12$ncn1xcW/eeWoUkr/PzT5fO.r04WqTkzzuK984S6kaBacpfI8muV1i', '2026-02-26 23:26:08', '2026-02-26 23:32:47', 0.00, 'active'),
(223, 'Lucky Mike', 'byungh62@gmail.com', '$2y$12$MF/6y3js0trsSeLSVd2tsOjpLMQaS.J1Bz2OiSe0JE2HcOy.gL4eK', '2026-02-27 01:05:58', NULL, 0.00, 'active'),
(224, 'Joe Beo', 'hjoe58906@gmail.com', '$2y$12$EnwW6DqnDwoYeEPb5e8Yi.glv6vF43duuvGTtZlGZHXCV7yn2Xw9e', '2026-02-27 06:25:17', '2026-03-22 15:58:05', 0.00, 'active'),
(225, 'Thomas Alex', 'militaryheadquarters617@gmail.com', '$2y$12$hluw0YFnt6wuoMGvijGtZOiaDggbJScgikObM/L9SI1V9Go.B2N5G', '2026-02-27 11:02:02', '2026-03-20 16:24:45', 12.50, 'active'),
(226, 'Pass Vdm', 'lindajoyymattson@gmail.com', '$2y$12$sXgAhCDnhXnzB/LZ9aUso.rjeq3vvAortIJ8F/vvrm.osyvgs2m7O', '2026-02-27 12:35:33', NULL, 0.00, 'active'),
(227, 'Muhammad Sanusi', 'muhammadkataeregi@gmail.com', '$2y$12$FUk0QRMguPUE9vgUQP4qNeeXzzV9DaRqTYswT8o71K0Eq5GwSC9Xe', '2026-02-27 13:38:17', NULL, 0.00, 'active'),
(228, 'Suleman Abdul', 'azuu3347@gmail.com', '$2y$12$sHZRqFv1Vyvz5mze.60efu4.beTen6/ciLcS8Im.RQRy1C7Y1Utv2', '2026-02-27 17:22:31', NULL, 0.00, 'active'),
(229, 'Sherif Rasaq', 'sherifrasaq0@gmail.com', '$2y$12$lh90gEvBssWxIsc056s.9eb02NhKwOdLy0SOni54x7HKBxKWvA8Fa', '2026-02-27 17:22:32', '2026-02-28 13:58:15', 0.00, 'active'),
(230, 'Thomas Ebenezer', 'thomasebenezer039@gmail.com', '$2y$12$gKpmR3.aR1MXTWurD0biW.BRgmjcSo9x8yVjo6XUhdB8urot3Iv2m', '2026-02-27 17:22:57', NULL, 0.00, 'active'),
(231, 'Love Me', 'Ky30940@gmail.com', '$2y$12$WCHz0IuzotOGR5e4Y2ippOtHO1czygiHUjlQTkpF4dYDy6/CmazuC', '2026-02-27 17:23:45', NULL, 0.00, 'active'),
(232, 'Øg Wîrè wîrè', 'ogwirewire88@gmail.com', '$2y$12$.wZEeXYWolhOYJqLZVX3COYoRwrcTLGS57M74Fo2e5iJztT0M3aGi', '2026-02-27 17:25:10', NULL, 0.00, 'active'),
(233, 'Iwejuo Solomon', 'iwejuosolomon47@gmail.com', '$2y$12$YTOHC2i5b9IarGA8apgGmOBszwlTJ.1C/C9aqv5rVL5gK0KnFKfWy', '2026-02-27 17:25:29', NULL, 0.00, 'active'),
(234, 'Peter Oluwatobiloba', 'petermayowa524@gmail.com', '$2y$12$OJp1baJQoAxJi1PBtVRloeule.3Ej6/UByFPW3P2yZfGV8f2OZNHq', '2026-02-27 17:25:58', NULL, 0.00, 'active'),
(235, 'John Kisn', 'bmind0491@gmail.com', '$2y$12$RhvL.pJ9/49zAgkYdxapQuOGLIxKJdAxPvUvN/0vlAHuKgCjc5n4q', '2026-02-27 17:26:22', NULL, 0.00, 'active'),
(236, 'Promise Oyinbajoba', 'successfulmatthew3@gmail.com', '$2y$12$62WV7ciBrfAKiE.IC1I0jOuGhivKQvPJyWE7d7Rdyrd/MqFzBYP.S', '2026-02-27 17:26:34', NULL, 0.00, 'active'),
(237, 'Ola Oluwa', 'dijahlisa660@gmail.com', '$2y$12$IvG5ofLLu3umqIIE0g//mOOfFnDQav1JPNTyd4jxBIB3QNWPWW2iW', '2026-02-27 17:29:39', '2026-02-27 17:31:31', 0.00, 'active'),
(238, 'Precious Itodo', 'itodoprecious4@gmail.com', '$2y$12$kZiLUT9UItYePtC0KXvOI.oJaIb1i4vMqEybABwdK7yGLcvP/CD9C', '2026-02-27 17:33:26', '2026-02-27 17:44:11', 0.00, 'active'),
(239, 'Nester Odiegwu', 'Nestrospak@gmail.com', '$2y$12$h5jTFZDYz6zhUNY0WUbTTu/yuzQzqgJ6I06Pdy9lHAa9IFbJHfjXe', '2026-02-27 17:34:05', '2026-04-03 08:02:06', 0.00, 'active'),
(240, 'Zuby Ifediora', 'ifediorazuby2@gmail.com', '$2y$12$IToALBE86qgCa9iPYwa.HepD5usdbCBje8/PAbK8BFHUVq9A/hgcu', '2026-02-27 17:37:25', NULL, 0.00, 'active'),
(241, 'Destiny Coin', 'humblegold536@gmail.com', '$2y$12$zY7slmpOh.mHgrQvYvD.m.ztdDVrHQ/RKXYbvIlcpWVZXNBQHKScy', '2026-02-27 17:37:49', '2026-03-02 17:41:21', 0.00, 'active'),
(242, 'Emmanuel Shaji Emmanuel', 'emmanuelshajijnr@gmail.com', '$2y$12$xX4MzhNb47nvBl4mfNZynedZ0zNV.vZaBFxpuPey5rUqNz20hlbjK', '2026-02-27 17:41:14', '2026-03-03 05:57:57', 5.40, 'active'),
(243, 'Dickson Joseph', 'josephdickson491@gmail.com', '$2y$12$b03Kap3Xb2ToQpShr/5keej3Qjs/92DUS7KDEYrzHwdWduTpLu4Ke', '2026-02-27 17:42:26', NULL, 0.00, 'active'),
(244, 'Anty Dona', 'antydona@gmail.com', '$2y$12$XIAwOQvRaDDz7fLKMkVPI.S7MFNfFGWl3Ooi8jSQz7lhpe9aRpmym', '2026-02-27 18:06:31', NULL, 0.00, 'active'),
(246, 'Abdulwahab Senusi', 'wahabilion@gmail.com', '$2y$12$jpuOMLVhiIoo.p19/BWOXOA6emMmgyoqZNpodE1uScXwac11RzzJu', '2026-02-27 18:37:24', NULL, 0.00, 'active'),
(247, 'Godwin Daniel', 'gwindan6@gmail.com', '$2y$12$.SoKDUAvkIprNKyAMm3mmeBPWEwo/5nN.7vKj24ByxsIt9mTcbTF2', '2026-02-27 18:51:28', '2026-03-17 09:15:39', 1.28, 'active'),
(248, 'EDNUT LOGS', 'ednutspammed@gmail.com', '$2y$12$wvDxoDaZqUlRxmNJkBVDeu8txcKiym2bguJW1qAQPrParB8165rhi', '2026-02-27 19:10:04', '2026-03-28 15:17:32', 0.12, 'active'),
(249, 'Youdiowei Akpobesin', 'youdioweia@gmail.com', '$2y$12$WwS3CHrWRbVp85MuytxBQuE2n80rEIbNw0fQsNhZij9Pf4Sff2mla', '2026-02-27 19:17:20', NULL, 0.00, 'active'),
(250, 'MIDDLE MANN', 'whizzkhalifa5@gmail.com', '$2y$12$W0x6RAeBBXZ2zckjI4LbFuOfuFWoHUMFf6LmzqFu6fxEO2ajSGjre', '2026-02-27 19:22:54', NULL, 0.00, 'active'),
(251, 'Emmanuel Chibuzor', 'applegee091@gmail.com', '$2y$12$h8F6MrNTSyXQUao8vDmgbu43fjRM5hDbiAEqZlXUBN0ldXlhR6AE.', '2026-02-27 19:23:36', '2026-02-27 19:36:35', 0.00, 'active'),
(252, 'Isaac David', 'davisaac200@gmail.com', '$2y$12$4CB3QGpXQrBUldE9AfwogeVAAaZCCt5lsPEaY1ghgKqf4fXKJrxnS', '2026-02-27 19:40:26', '2026-03-27 15:34:53', 0.00, 'active'),
(253, 'Genesis Greg', 'bishopgenesis710@gmail.com', '$2y$12$jUSseY337s0h.mH5yl8gp.FIW.Mx3PdhVOf/9DgU.l0KdrXDF3qcy', '2026-02-27 20:37:32', NULL, 0.00, 'active'),
(254, 'Franklin Fetiemo', 'julietfetiemo@gmail.com', '$2y$12$EMgxffcnMKiuSWvlRcA7g.aY60ro9tFIge1zxyn851La8eYCUwIxS', '2026-02-27 20:46:55', NULL, 0.00, 'active'),
(255, 'Joseph Mathews', 'josephmatthew66687@gmail.com', '$2y$12$NEIpSSreabaZDZm5LcAGFO8Mvc.szsmXuXHx9.9PhUumEtNvfqAsS', '2026-02-27 21:13:03', '2026-03-28 10:55:18', 0.00, 'active'),
(256, 'Arebisola David', 'davesmaxwell0@gmail.com', '$2y$12$ZUnYfPadnuWjTCQTcsPdteRypb8YNvIcXXKMmQTlcSCWiroR9LY4G', '2026-02-27 23:06:36', '2026-03-01 08:23:11', 156.00, 'active'),
(257, 'Nurat Nurat', 'nurattemitope6@gmail.com', '$2y$12$DHQkOeBkmwao7EaIUVODHOLyUNI7wVvX9WXfYjaks11UgH9JTp1Be', '2026-02-27 23:17:00', NULL, 0.00, 'active'),
(258, 'Kathy West', 'kathlynwest088@gmail.com', '$2y$12$SJIJhn5dOk8mCPFOiHI/m.xwsGbSXbKFEX.6OD99H2PoKba2IJOny', '2026-02-27 23:32:16', NULL, 0.00, 'active'),
(259, 'Omoniyi Daniel', 'omoniyidaniel387@gmail.com', '$2y$12$l1ibe2o8D2KdGw7/ipN7MuP6WRFeBVRDFVcd0fMwE4y0yOBpJmBJm', '2026-02-28 01:54:16', '2026-02-28 02:22:34', 0.35, 'active'),
(260, 'Jonh Feez', 'vroommaybach@gmail.com', '$2y$12$UFr1g7knwJBo.zhMlJifgeRwLvzGMcDDQFB6oyhEKagCERJBf3YoK', '2026-02-28 03:17:45', '2026-02-28 03:18:55', 0.00, 'active'),
(261, 'Don Movement', 'sksndmn7@gmail.com', '$2y$12$b4AyQIgWN2LysMdHb9Hlf.wWUiv5O93v/jWhlA4qsu5K0RxkJXGHm', '2026-02-28 06:21:21', NULL, 0.00, 'active'),
(262, 'Kingsley Ogb', 'pokeke053@gmail.com', '$2y$12$0BrXYZhoC3cvEmxUv9gIouU1HUuzmnbmDgxaNEqhKEwBgvE6TF7DG', '2026-02-28 07:37:09', '2026-02-28 10:36:34', 151.34, 'active'),
(263, 'Emeka Agetue', 'emekacarter011@gmail.com', '$2y$12$NeF4AeNskH1QuZsWf9CugOVdN.JQXjWKEeQvut4K.Ec.GJ3ErrqBq', '2026-02-28 08:12:00', NULL, 0.00, 'active'),
(264, 'Ebubechukwu Ude-eze', 'ebubechukwuudeeze@gmail.com', '$2y$12$VnIhtM/iC2I3v1U69YJxQexw3oVa/62s2G02muvvBWTUdgGtyXQrS', '2026-02-28 10:22:25', NULL, 0.00, 'active'),
(265, 'Udeh Emmanuel', 'udeh66976@gmail.com', '$2y$12$iBZnO3InemyCg2EnEQGmmub1Dl7Tl2BnwB4pVEKAuH8MUkZB7IJ9K', '2026-02-28 10:24:27', NULL, 0.00, 'active'),
(266, 'James Cuban', 'mohammedisah296@gmail.com', '$2y$12$I/eTgaOe6zpFaQynUmNNd.5yAOmAMoy9A.16/msAzfuZHKlmqk6Ya', '2026-02-28 10:28:40', NULL, 0.00, 'active'),
(267, 'Lateef Abiodun', 'aoyebode7@gmail.com', '$2y$12$jjvENnACAdatnuFqgyO0heSmhn1nJ8keCJIBcxBFb1MPE6AKfaZTO', '2026-02-28 10:35:21', '2026-02-28 10:44:52', 0.00, 'active'),
(268, 'Burger Xucessful', 'bxucessful@gmail.com', '$2y$12$LL3MSKh2k0pvcmZ.ZuXbyOR4Rgcky1D3ibxTOLmkF4cOVGyGXH0AC', '2026-02-28 10:41:10', NULL, 0.00, 'active'),
(269, 'John Mike', 'youngjaylive4@gmail.com', '$2y$12$mCDCiY4SLnnOkp92/ELOluAOPWN7.ZhwQlgfuE784oxkVM0CxUCZG', '2026-02-28 11:45:54', '2026-04-05 15:12:50', 26.58, 'active'),
(270, 'Marvis Fred', 'dayelord6@gmail.com', '$2y$12$sTS4QweHbztP1viqSOai9OzsMdGMwiKeF7iZTk0mO/CqIsj2I7Ncq', '2026-02-28 15:53:32', '2026-02-28 16:06:31', 0.00, 'active'),
(271, 'Ocy Dun', 'ocydunstudio@gmail.com', '$2y$12$D9dBZONnCqp0ZApI8hv5IOb/J1QQgmo5kL6n5mn.pw1l9XA6U9oci', '2026-02-28 20:58:07', NULL, 0.00, 'active'),
(273, 'Wisdom chukwu', 'wisdomchu622@gmail.com', '$2y$12$yYTK4XNdkYmhnXQH84uiZuo18wU3KCMazLgI87fc1QqldV2h15Yi2', '2026-03-01 01:19:26', NULL, 0.00, 'active'),
(274, 'Moshood Rafiu', 'Moshoodrafiu@gmail.com', '$2y$12$zKaj.Gbg3jhXZuIwDhlvpuHvNLYOOzGEKicw2uR8vAm2pCIoSRM1G', '2026-03-01 11:54:45', '2026-03-02 12:02:24', 38.00, 'active'),
(275, 'UjbSuu Hdc', 'taylordhmelissa1982@gmail.com', '$2y$12$OmWXVksbuoNuJF7dm1Eye.uWqkFshihzhB4RXWIuyqFWHRAOGw3HG', '2026-03-01 12:50:39', '2026-03-01 19:18:26', 0.00, 'active'),
(276, 'Daniel Kelechi', 'danielkelechi462@gmail.com', '$2y$12$cNBaSB.oelIwui6Dwa567e88ZQB3uN.wpsyzuZ1wGmFxrdoRFqQzm', '2026-03-01 13:13:33', '2026-03-05 16:48:03', 0.00, 'active'),
(277, 'David Revelations', 'yazmineuso@gmail.com', '$2y$12$xhez0C7uSpbI0Jy3PLaZ6.ZVp8iKYnIJa.I7eryRttSfxVTCHSFHa', '2026-03-01 14:40:31', NULL, 0.00, 'active'),
(278, 'SADIQ SAIDU', 'sadiqsaidu204@gmail.com', '$2y$12$yhg4UuV3ohmfuUp9sSbZa.8GPpLyP5KrLRGoY7u3PaChRCMKspDK.', '2026-03-01 15:44:13', NULL, 0.00, 'active'),
(279, 'Mary Tuttle', 'marrytuttle06@gmail.com', '$2y$12$81E.RiJpebZ121P8T/GerO0r4thFkvV61U6cKMvENaI8zhcwwyfEe', '2026-03-01 16:47:52', '2026-04-09 12:18:09', 11.50, 'active'),
(280, 'Zdanek Lischka', 'zdaneklischka389@gmail.com', '$2y$12$mig9D9KmesrQS3uEJo9xnuia8om20w4xV8psLMyoN0iPp/lis3AEy', '2026-03-01 18:00:37', NULL, 0.00, 'active'),
(281, 'Babs Pedro', 'janewilliams652009@gmail.c9m', '$2y$12$6RJgKF4P79ewevyJJBuM/uY67r/tyXcJF3yJC73.LO2dw435BI83e', '2026-03-01 19:02:05', NULL, 0.00, 'active'),
(282, 'Godfree Samuel Samuel', 'godfreesamuelsamuel222@gmail.com', '$2y$12$NhQE/SP/ruh3Ebg4Jt8QpOrfltD3Fy/JxqWTqsegLdwZ7j/tfzbWC', '2026-03-01 21:41:06', NULL, 0.00, 'active'),
(283, 'Ayomide Olamide', 'ashley96331@gmail.com', '$2y$12$hR83E53Q38c7Be8jVmL4DO2ndVo1n1S2lwDV4AiL73E4ZNz0HC8Rq', '2026-03-01 22:27:26', NULL, 0.00, 'active'),
(284, 'Muhammad Sani', 'muhadsani09030@gmail.com', '$2y$12$aAjc.v6vTM1PmhfUagNiwOme.N.bN.c5Lxp/bnVOZhv3.TU.r3XWO', '2026-03-02 05:00:52', NULL, 0.00, 'active'),
(285, 'Lopez Ika', 'wickedteslim@gmail.com', '$2y$12$yz/0rskD/v/OJNNVkyYl2OQHUGrOGD5e.Jn7U/J3o8TKDwguViVb6', '2026-03-02 07:32:59', NULL, 0.00, 'active'),
(286, 'Emmanuel Ugwuomego', 'devoncornell10@gmail.com', '$2y$12$8qtoHQQISE.sLNcw8gbJJ.GTTu3jcPJ0oO2FsJGHXUSgpzAiSKCg6', '2026-03-02 08:20:42', NULL, 0.00, 'active'),
(287, 'Etin Osa', 'eghomwanetinosa269@gmail.com', '$2y$12$n8n1JdEgqntX/HqlyVSjROpGLxldJBQC1WoIxAt4A.EHw7B.P3jFy', '2026-03-02 08:44:46', NULL, 0.00, 'active'),
(288, 'Michael Bolton', 'michaelbolton6413@gmail.com', '$2y$12$3TFLdFm1v4xljy8/4gXKmOk6hoJ/xQfjFl7FM.vOkFF/MEEfjgwiu', '2026-03-02 09:05:15', NULL, 0.00, 'active'),
(289, 'Israel Gaius', 'peterbarde67@icloud.com', '$2y$12$lVtKpvud4qvkMB2rgAO/kObl6YovHPGuYT1eoEOOPdMjgSzJR827O', '2026-03-02 09:13:12', NULL, 0.00, 'active'),
(290, 'Joshua Ekoh', 'ekohjoshua79@gmail.com', '$2y$12$VYXj0OO1uJZ.Bgl0.v23buYhTeE6rDLa.7zp9BCHd8f/9zK4T1PzO', '2026-03-02 09:26:01', NULL, 0.00, 'active'),
(291, 'William Garrett', 'brukewilliam48@gmail.com', '$2y$12$O20VlouQhmycCihiY2Cx/uWTLlKR5DkCHh5NbOnYYraL.4yKbhHKW', '2026-03-02 09:28:15', NULL, 0.00, 'active'),
(292, 'John Bo', 'militaryserg0000101@gmail.com', '$2y$12$lrPrO2bgfyu1gi5wNMlpWu2IKuQStBX9bk0rAqYZe4nzVXwIzlAkC', '2026-03-02 11:23:26', '2026-03-25 12:22:39', 0.00, 'active'),
(293, 'Use Rr', 'forexcashapp2309@gmail.com', '$2y$12$xz3RsOQ1dG7HOrz.5CtKCuAZASpxUUG8VnOyF3UGhrMWqP5X5d7dC', '2026-03-02 19:46:34', '2026-03-03 08:46:13', 0.00, 'active'),
(294, 'Eric Ayomide', 'Oduolaayomide940@gmail.com', '$2y$12$afEkwcfVN6SqQiq4l5aRAeU5d.sbFFc/jzuO0yPgFZ247t81XvuR6', '2026-03-02 23:47:25', NULL, 0.00, 'active'),
(296, 'Good Sent', 'scalletluna9@gmail.com', '$2y$12$MORmrJZNKEqdAngebmwQzOBBK8zdfDTcbClIqUOkn2DYmwa1IFCsy', '2026-03-03 06:40:15', '2026-03-05 00:36:13', 3382.27, 'active'),
(298, 'Micheal Chi', 'mikettyleion@gmail.com', '$2y$12$p/8oWbWoNFvr3MpfTHAg4.a/3sqZV8oa46DXm1MaV6Vc9JY6xpuWG', '2026-03-03 19:58:57', '2026-04-02 16:48:20', 880.00, 'active'),
(299, 'Oliver Zipse', 'oliverziipse@gmail.com', '$2y$12$2PXlS3z1/1CCGhMDrXlLEub1icyJNvaDuD.dW5hAIIaPk5iDcRSEq', '2026-03-03 21:40:29', NULL, 0.00, 'active'),
(300, 'Israel Israel', 'William902p@gmail.com', '$2y$12$MvOCx8R7odb6PJxjESRWc.5n38/5IlUveKl3wUyCrNRkLBP3H6Avq', '2026-03-03 22:20:45', NULL, 0.00, 'active'),
(301, 'Oyaade Olaoluwa', 'oyaadeolaoluwa0@gmail.com', '$2y$12$qI3bviaFG7/4PEAmYf8y3u1gUqD5eLidmsGtqMp7iX7t2GWCmuNbW', '2026-03-03 23:49:15', NULL, 0.00, 'active'),
(302, 'Travis Scott', 'udeh3882@gmail.com', '$2y$12$Q5GI8GjWLkRcdBlXp1IHDuC3KOFBUBnoNl010mMRTyQWuAUdv.Z.i', '2026-03-04 07:14:50', '2026-03-29 19:00:59', 0.61, 'active'),
(303, 'Adegboye Sodiq', 'sodiqadegboye64@gmail.com', '$2y$12$ayC2/7vuo2jchJe6mkpYL.ZqDuZuwvfeILowUKssIhvolcF38P6Wi', '2026-03-04 13:53:25', NULL, 0.00, 'active'),
(304, 'Tochukwu David', 'tochukwudavid468@gmail.com', '$2y$12$4k3YIQ2B/1Hjds3oYdeO2e2dEvve4LWB1R0QNB4jpMYJ55ID6Gf9e', '2026-03-04 15:33:11', '2026-03-07 18:53:01', 12.80, 'active'),
(305, 'Leo Leo', 'Jenifersandra171@gmail.com', '$2y$12$F8Z8uzF0KKdnpOjk8GErB.LJGk75XRmfPEq2wAtKQ5wov5ZaZdbMe', '2026-03-04 15:55:17', NULL, 0.00, 'active'),
(306, 'Bella Moo', '11marymoo33@gmail.com', '$2y$12$nVj1fAXjOUDtQscOoOEqk.Un5d45IV1GF2/HYerFiNZ4qXbkf648W', '2026-03-04 16:11:00', NULL, 0.00, 'active'),
(307, 'Lekan Lehkib', 'hannahabitt@gmail.com', '$2y$12$sgVSY.bT6WP391nIAVgceeHHjVgFvbKVmFCk1h06kjjaDGeusa6gW', '2026-03-04 17:54:46', '2026-03-05 23:33:44', 0.00, 'active'),
(313, 'Daniel Kelechii', 'danielkelechi246@gmail.com', '$2y$12$yr6D2VX64Aw0rHZXOyHfIuOWMCHP6545.lN8l9IylYqSB7LRbVZoq', '2026-03-05 06:30:36', '2026-03-05 16:50:32', 725.86, 'active'),
(314, 'SULE ELIJAH', 'Sulebashirelijah@gmail.com', '$2y$12$g5poD2FCaVsxXHSc7cDlQef6Yjw2FTyWa2nxEi/ZFf4duyg4rOghq', '2026-03-05 16:38:32', NULL, 0.00, 'active'),
(315, 'Chinwuba Udoye', 'shanitonny@gmail.com', '$2y$12$R4J6PO1ASOAW4jxBvYEQiOVV/KzW5C0afbXSb8RxP8ZK1XA.B1432', '2026-03-06 06:44:12', '2026-03-07 14:32:58', 0.00, 'active'),
(316, 'Abraham Xuss', 'leeobang47@gmail.com', '$2y$12$RsTlZim3bwEnxUgAFBu8SOOWkDh/ZlNT928NZgKkWiSxbUUdsb7hy', '2026-03-07 08:05:17', NULL, 0.00, 'active'),
(317, 'Abraham Hoou', 'leeobang74@gmail.com', '$2y$12$e..ElpOHUOWb0Jm/O4Yque31AH1uwLOnhxxTiGqqNHXSUg1dxBLqG', '2026-03-07 08:08:00', NULL, 0.00, 'active'),
(318, 'Musefiu Fawas', 'musefawas0@gmail.com', '$2y$12$aiina0dlF6nYDuIfhJie2OcJMelgmgf6f.3OA5okjFKMLDKxMICXi', '2026-03-07 08:08:47', '2026-03-07 08:09:29', 0.00, 'active'),
(319, 'Abiodun Temitope', 'richielove121@gmail.com', '$2y$12$Qgp6QwYnF2ZV6c4VVKXVXObg8OvKbYmeOiaINjhLwFlZPAJt.go7u', '2026-03-07 15:40:36', '2026-03-13 22:12:35', 0.00, 'active'),
(320, 'Amelia Mai', 'marybella142752@gmail.com', '$2y$12$06tEI.dbz5yj5DSFl5wE6OeMvvjepMJs/HolWfTek8p9n56ToKP1O', '2026-03-07 18:04:53', NULL, 0.00, 'active'),
(321, 'Nurudeen Muhammad Awal', 'muhammadawalnurudeen@gmail.com', '$2y$12$4nH6IOi.KuuTfBHnpOrJj.BJmvYj7EcvX9g3lINIwmhuMevvjkz3K', '2026-03-07 19:02:37', NULL, 0.00, 'active'),
(322, 'KALU Paul', 'sabuncuarif539@gmail.com', '$2y$12$y2IHsd.1Tw3zqU3U0jvr..Kh.TK4Ym1MkFZUbmHxCMxK25KVj5Quu', '2026-03-07 20:15:00', NULL, 0.00, 'active');
INSERT INTO `users` (`id`, `username`, `email`, `password`, `created_at`, `last_login`, `balance`, `status`) VALUES
(323, 'Runo Jacob', 'runojacob93@gmail.com', '$2y$12$sqRjVVdtvAdJgXJIfCtuzuF4/CTETMa1yXES81huut1c7IhnKVwYu', '2026-03-07 20:16:31', NULL, 0.00, 'active'),
(324, 'Endy Oboba', 'obobaedy@gmail.com', '$2y$12$ZkF/ZK5MAsUxg2Riy.Q82.S/vCPupw7QhM0xMM/PABw3TklhIg3Dy', '2026-03-07 22:24:40', NULL, 0.00, 'active'),
(325, 'Obi Collins', 'obicollinsvictor@gmail.com', '$2y$12$cxmEjhbaJApc77zUQwasWO.Km0OHJxX48j78vZtZc/oLN5b.WOSZe', '2026-03-08 08:09:28', '2026-03-09 15:36:55', 0.00, 'active'),
(326, 'Eliza Patrick', 'raykingsley51@gmail.com', '$2y$12$Ohxa2oWkfLde7BQFBiEvPOs54HaiqIrTheQeBWgryV1xiiDS62Itq', '2026-03-08 10:10:33', NULL, 0.00, 'active'),
(327, 'Butler Kurt', 'butlerkurt4000@gmail.com', '$2y$12$LKwVC4t8AFc0aE41NnGWk.bnC1wuch/5gAot/1NpSjPBZSbQn1C6a', '2026-03-08 11:34:35', NULL, 0.00, 'active'),
(328, 'Tonka Belly', 'chimaramicheal60@gmail.com', '$2y$12$jOw.omhW65Prj7g7Nt6LJuclDbvkZfvt0mrQxDFfoFeaJirmlGMgi', '2026-03-08 16:08:44', NULL, 0.00, 'active'),
(329, 'Muhammad Abdullahi', 'muhammedabdull2001@gmail.com', '$2y$12$ZgXeQzB.dGFPVg05Hzr1wuwiPwDz8fKXlZRkHSBdD/YKa26DEytZS', '2026-03-08 17:03:28', '2026-03-08 17:04:52', 0.00, 'active'),
(330, 'Muhammed Abdullahi', 'muhammabdullahi14@gmail.com', '$2y$12$IVVj4tzBT98K4B6pgeFLzu0E3.xfWeRvvJVTiPfe4SR4owB1AQEGq', '2026-03-08 17:05:39', NULL, 0.00, 'active'),
(331, 'Divine Joseph', 'divinefundz409@gmail.com', '$2y$12$7ryRSotkimYyNqcEUypVNuyL9T8U9KZi/axRHgZeurC/OEhzQrO16', '2026-03-08 18:07:38', NULL, 0.00, 'active'),
(332, 'Poland Jong', 'polandman999@gmail.con', '$2y$12$4LPhIHfMRN5M5C8OPjMQg.UxznHz78TkrACj./jfMpoOYAyAWcR7i', '2026-03-08 18:39:23', NULL, 0.00, 'active'),
(333, 'Poland John', 'sophiagracekan@gmail.com', '$2y$12$kr4GCXr4hc6fsBjgcoWS8uUL78dWHAqZ5wfLSYfl1wVhBQnzRL.CO', '2026-03-08 18:49:09', '2026-03-08 18:51:23', 0.00, 'active'),
(334, 'Harrison Odogwu', 'odogwuharry14@gmail.com', '$2y$12$KEXCT1QTmlsTBsmbSBKNme/o3XNghT4.6GkUffv/BkAUb32xsNEe2', '2026-03-08 19:09:39', NULL, 0.00, 'active'),
(336, 'Atanda Damilare', 'mary557183@gmail.com', '$2y$12$35rnLw7F6VRTHUsH5ou6selXQz8MVhtgAyM49Txf36XZSnj2nXefa', '2026-03-09 02:31:05', '2026-03-09 14:13:53', 0.00, 'active'),
(337, 'Emmanel Obinna', 'emmmanuelobinna620@gmail.com', '$2y$12$E6YEYyNsYDZBzEkoUvAAj.BLLiAfrcRhPV/PbR/7D1bhh3fAYdJCu', '2026-03-09 03:06:18', '2026-03-09 03:19:52', 0.00, 'active'),
(338, 'SHUAIBU KABIRU SHUAIBU', 'aboyaboy166@gmail.com', '$2y$12$E3NRJpmeqHVMUy7XT2QAWeOT6ay.vuxrk8Id3b9q7AVfik35y02gO', '2026-03-09 03:11:21', '2026-03-09 03:11:54', 0.00, 'active'),
(339, 'David Ola', 'yhungremmon230@gmail.com', '$2y$12$9dNiol2/WwB7kHCC.04mH.JX2CoW/36RsSLAvde1edJ3sUfSuUA8C', '2026-03-09 05:55:38', '2026-03-09 06:06:15', 31.67, 'active'),
(340, 'Dammy Kacy', 'kacy09389@gmail.com', '$2y$12$LP29ny26D62zyfiYrFq.UOVtaeR7yLaEZ8EKayXtFsF0REPTLfdNO', '2026-03-09 08:47:20', NULL, 0.00, 'active'),
(341, 'Joshua Gabriel', 'michaelgabby60@gmail.com', '$2y$12$FaK3tZyIs8J0OOyAMfzQae.gJMX2TicCCXKp4OFmE34GHK9F/WW/.', '2026-03-09 17:53:47', NULL, 0.00, 'active'),
(342, 'Sunny Ube', 'ubesunday57@gmail.com', '$2y$12$meAur8sEmg43hNQDkxRRNeVhjKcBOeWpLvPaP4BdE3kxVd.dLoPyK', '2026-03-09 19:45:58', '2026-03-09 19:46:31', 0.00, 'active'),
(343, 'Michael Maraizu', 'nkwochamaraizu@gmail.com', '$2y$12$s7whdatFlHmrUivSS9qLTulblY2Zt2TccANqKMVQZ7eP60vMCx5K6', '2026-03-10 18:44:19', '2026-03-10 22:11:43', 4128.00, 'active'),
(345, 'Dan Iel', 'kabirudaniel155@gmail.com', '$2y$12$/eBdP43a3ZzqUcTIVAOmyuZaGmLi9kgKSh7SCGhQTcx8xLC0wUV26', '2026-03-10 20:54:37', NULL, 344.74, 'active'),
(346, 'Mike Hall', 'krod094486@gmail.com', '$2y$12$IX26fp840VtHDr1QHFfyn.WBCblmsFY5X6gXPMcpnY5ekYfCrI0Qu', '2026-03-10 22:26:24', NULL, 0.00, 'active'),
(347, 'Katherine Culleton', 'onlinetechsher@outlook.com', '$2y$12$NHKhij3spxNXNnNSFeI/Ze4TkXkaaF2Kg87CHBTO7A7MYYD4hYDQe', '2026-03-11 06:32:34', '2026-03-23 15:32:11', 0.00, 'active'),
(349, 'Ayo Ola', 'showemimoayodeji@gmail.com', '$2y$12$WM1ikjTAwbpv5Usa/NHwt.IratZfF.tSaZH4E6sHUBoomirSAHlde', '2026-03-11 09:21:27', NULL, 0.00, 'active'),
(350, 'Texas Austino', 'texasaustino54@gmail.com', '$2y$12$bA7Kqb5rtOqn8t3dDQdMLeXgYpoUMqV1dHvUrW0McMduy3ecCJscC', '2026-03-11 09:21:49', NULL, 0.00, 'active'),
(351, 'Sara Hhh', 'saramwinter14@gmail.com', '$2y$12$ebiuO.MB0PzpfykSREwBGebbtw5J.BG4N10Yrk7Ztmoo3vIFtQSFi', '2026-03-11 12:45:52', '2026-03-24 12:03:34', 0.14, 'active'),
(352, 'Goodluck Chiemeka', 'cyprezechezona@gmail.com', '$2y$12$07dSoRuwUJ1FGKxa3vS70up.JQZ1Zu6q68XdedIlt4N1QzPtk65fm', '2026-03-12 19:05:54', NULL, 0.00, 'active'),
(353, 'Paw Paw', 'rudolfscott97@gmail.com', '$2y$12$VJx2ZmA2DWy7QBAWESfjyeYoycJUgurK6EljaxLgNnLV7wJkKfbQu', '2026-03-12 19:53:57', '2026-03-14 12:20:42', 0.00, 'active'),
(354, 'Join Js', 'teammanagement114@gmail.com', '$2y$12$LFPkAsZmzSwPaZrZtJwsjOPZjt..CUbeMOujaVqT3epj/AP3LBGfi', '2026-03-12 20:28:04', NULL, 0.00, 'active'),
(355, 'Lex Am', 'amamilex55@gmail.com', '$2y$12$333cy/9oRqYxmZAqxonEE.qDgSZtPWitGhp3Zh8XQ6NA66DZ..VRO', '2026-03-12 22:52:34', '2026-03-12 22:55:25', 0.00, 'active'),
(356, 'Desty Kida', 'goodluckdestykida@gmail.com', '$2y$12$qhBLM4ZB8insl8Js/6KjBunrF63WQ78cD9YKPF3glxGF4Ggvdp/FC', '2026-03-13 00:23:33', '2026-03-14 14:14:52', 0.00, 'active'),
(358, 'Ajao Olamiposi', 'ajaoolamiposi270@gmail.com', '$2y$12$jS47eqBy3uLwNHuvrAtyZ.ecUx5v0ATWm2qVxC7LNw/rM3uZyxPCi', '2026-03-13 11:56:56', '2026-03-13 11:59:39', 0.00, 'active'),
(359, 'Musa Fadu', 'feduprog5@gmail.com', '$2y$12$nCyrJTDaW1bqATIw8aUxVu6VMv4j9WTPqqJTsgoBHBa5ofOnoTDbK', '2026-03-13 13:54:21', NULL, 0.00, 'active'),
(360, 'Samuel Segun', 'basheetwariz@gmail.com', '$2y$12$lE6pMm3PRwXb14CpYuxxieUC11.uPLRPa1/jYaOO9alf4DX2VRm.2', '2026-03-13 15:53:01', '2026-03-13 15:58:53', 0.00, 'active'),
(361, 'Fed Tech', 'techfed132@gmail.com', '$2y$12$Xdf/HJMWWEbgU13NIiD/beCndqKsPVpctHzYjrnmOeVH1srADBFLO', '2026-03-13 16:12:04', NULL, 0.00, 'active'),
(362, 'BAKI ADEIZA ABDULKAREEM', 'abdulkareemabdulbaki8@gmail.com', '$2y$12$PbdCzPiJe9Nt7NiTgrzSauBgn3XIha79JDrMmCiBOD6MA74Rehwz6', '2026-03-13 16:17:58', NULL, 0.00, 'active'),
(363, 'Confidence Kkoi', '456austinscottmiller@gmail.com', '$2y$12$llNFsb9gQGm7IN4eFXydd.ywS.VE3AG9.Ag3i4a.VR4FEpVuyCh6u', '2026-03-13 17:26:39', NULL, 0.00, 'active'),
(364, 'Busari Opeyemi', 'busariopeyemi705@gmail.com', '$2y$12$KhqRQW.DeOzZHV3WlKF8DenFA1yTtGkg1ofRoNwtgZHN16mS5uLQO', '2026-03-14 05:07:02', NULL, 0.00, 'active'),
(365, 'Isabella James', 'isabellajames11223345@gmail.com', '$2y$12$uIheAjyGn6nV/X39.zatieaETsj6jL3k4kli.aXFnuUXIvkx.x8UW', '2026-03-14 08:39:04', '2026-03-15 09:30:06', 192.40, 'active'),
(367, 'Festus Grace', 'festusgrace90@gmail.com', '$2y$12$czmgNY571xtVbtHqwIlz/uNJm8aYyhIdFhn8hsmhdKn7cy4BpyR4S', '2026-03-15 08:47:48', NULL, 0.00, 'active'),
(368, 'Heather Neil', 'heatherneil1129@gmail.com', '$2y$12$RXFrlk8q1t9e7Q0TZpSFU./E2X38i7YgCQS6B8jtQaXb8QzDYoVo6', '2026-03-15 10:32:54', NULL, 0.00, 'active'),
(369, 'Basid Rahaman', 'hsexy035@gmail.com', '$2y$12$WRm/SMc01PzKs5Yu7IvbDuQuGE5O43bUdhTq2JA9Y9Qp6tWCWUlnS', '2026-03-16 06:29:26', '2026-03-16 06:30:28', 0.00, 'active'),
(370, 'Dior Pain', 'jackwhighamoffice1@gmail.com', '$2y$12$BXKVe/nxlKakrY9zD7QCTeqY41wPDR7ke7JKVxq4Z4YBPWGJncUq2', '2026-03-16 08:29:05', NULL, 0.00, 'active'),
(371, 'Timothy Oluwafemi', 'timothyoluwafemi72@gmail.com', '$2y$12$shDVjvhF5SkiiTJPgQsdc.yRGrC78Ym4B8G8GXosjz0j6SXFg4r4a', '2026-03-16 10:46:54', NULL, 0.00, 'active'),
(372, 'Fraud Boy', 'wenhuang276@gmail.com', '$2y$12$C0m/2nHdXpGnTh1H.qGfWuSz6Up7sZJUQvEa3DRknlEr8skPSdVkW', '2026-03-16 12:14:39', '2026-03-17 01:30:13', 625.69, 'active'),
(373, 'The Dark Sultan', 'garbosajafaru@gmail.com', '$2y$12$Gws.qHOKrQ8dsgP.BbwJl.m9LKlKm88S1P9VZWP2cWnTo85lpV9qu', '2026-03-16 15:44:36', NULL, 0.00, 'active'),
(374, 'Cidingo Ramirez', 'managementlimited247@gmail.com', '$2y$12$dLnXMmmCjj6chfbbTv6aMulIXJ7eK5m5s8JTpmzrFGCjAmEOBWrqa', '2026-03-16 23:57:08', NULL, 0.00, 'active'),
(375, 'Jon Jon', 'uwadiadaniel1@gmail.com', '$2y$12$/YULTp/0ztNscA30uVVPRuWpsbs9sF51NIMuod5HMXncidtTFBJ3W', '2026-03-17 03:04:05', '2026-03-17 05:45:02', 0.00, 'active'),
(376, 'Wilson Ighomwonyi', 'ighomwonyiwilson32@gmail.com', '$2y$12$TIehYGBYi7ptJ.ECMSuvkuDoxZwrIWAw9IA1i2DYeGQY7Y1Qf5WKu', '2026-03-17 05:49:32', '2026-03-18 12:58:54', 0.00, 'active'),
(377, 'Derick Emm', 'derickemmy519@gmail.com', '$2y$12$NL.jIPwkof36saGzxRTrxeL0HPddicE0M/J3u8fwdhHSiJKrfqOkO', '2026-03-17 10:16:42', '2026-04-01 21:48:54', 116.00, 'active'),
(378, 'Michael Itene', 'itenemichael@gmail.com', '$2y$12$T/wEA4v64Jf06EtTj1KMDe0w.dR9pCJaKuixH.TTdzsQeMv5SD8bW', '2026-03-17 20:05:29', NULL, 0.00, 'active'),
(379, 'Mayowa Seun', 'omomayowaimole@gmail.com', '$2y$12$djp6XD0CvhPMswlQSbWU9OokrPaHDxiDVXhDRRTsbPV68vWwxQCO6', '2026-03-18 05:29:24', '2026-04-03 03:50:02', 509.92, 'active'),
(380, 'Meshack Morgan', 'meshacknanyoung0@gmail.com', '$2y$12$4JZVs1gTiweWzA5tp8nKh..vcCbNEf4Vs3Wy4aTJbqNZg/LJo4MnW', '2026-03-18 13:21:46', '2026-03-27 12:06:53', 163.45, 'active'),
(381, 'Festus Buntan', 'successfulfestus8@gmail.com', '$2y$12$fgPuYKiSLIbWNMAoC6IvJOtTkHf09dLxyFOFcdEu2RtZGooUjRcBS', '2026-03-18 15:28:58', '2026-03-18 15:30:35', 0.00, 'active'),
(382, 'Chinagolu Pascal', 'chinagolupascal@icloud.com', '$2y$12$iBz5BIqfrZgRv8P.LN6f.eA9YV9e1zPPGnYfRkclfeK.b9RJKFS66', '2026-03-18 16:32:36', '2026-04-08 09:06:18', 33.56, 'active'),
(383, 'Babatunde Abdulrahmon', 'babatundeabdulrahmon02@gmail.com', '$2y$12$G1lpoIR5vtZmMtoQkuhPkOJhxZNOTTi0YgChSGbRZsUl0Yyyh1aZO', '2026-03-18 21:09:09', NULL, 0.00, 'active'),
(384, 'Egwu Kanu', 'ftearsof@gmail.com', '$2y$12$RmD6uKWGhf32xtL5Ff52DOpk0stZymJ9TS9RKMYO.BJ3ldXKNiHfm', '2026-03-18 22:40:56', '2026-03-18 23:48:56', 12.00, 'active'),
(385, 'Bronski Beat', 'd68606149@gmail.com', '$2y$12$JT2vGw.X3mYtJ.dFfWOpheU5y2SzhlGZCxqOmCwrgPJekWXmCIvZe', '2026-03-19 07:42:59', '2026-03-31 07:02:40', 0.00, 'active'),
(386, 'Santiago Alfonso', 'santiago00006726@gmail.com', '$2y$12$eiiTQHgyuBDpNeuqyOmTMO3xN5gC1W.z3BtT22ddumcfvhQZNEviO', '2026-03-19 15:02:46', '2026-03-19 19:49:54', 3163.08, 'active'),
(388, 'Odemwingie Gideon', 'odemwingiegideon669@gmail.com', '$2y$12$FEN33wpcTuWqt6l0Q1HtZevVezn.y2vQwUk8bbEnwiZudx.PoLbem', '2026-03-19 19:30:55', '2026-03-19 19:40:55', 1996.67, 'active'),
(389, 'Samuel Okonta', 'aurasalad@gmail10p.com', '$2y$12$rkDHXe5GfKvaIPmx0MnbcO5DjWLu3LIBzdtlRnqAzzK6Lj5OwxHEm', '2026-03-20 00:51:05', '2026-04-05 17:54:56', 0.00, 'active'),
(390, 'Adeniji Gbolahan', 'gbolahanadeniji2@gmail.com', '$2y$12$uawBUM.jU7Q9FpSQAWlZ7.cXIp0SIJ0LRwh/8fX2bshdVffZsFOji', '2026-03-20 05:28:15', '2026-04-10 20:01:21', 2.16, 'active'),
(391, 'Tino Exchange', 'tinoexchange06@gmail.com', '$2y$12$aKfBm29uFZgs.cOV5d.FAO2m1VA81IFT3uruJ7djWQ.7OXgvK0bIy', '2026-03-20 07:59:51', NULL, 0.00, 'active'),
(392, 'Larry Paycash', 'Melissadunning765@gmail.com', '$2y$12$08y69ddjBUMR5bjhU4iESubIUi9yKJHmYvXyVkIFkqyf4j5.DsPva', '2026-03-20 16:53:44', '2026-03-20 17:07:50', 44.19, 'active'),
(393, 'Peres Jon', 'joyvick26@gmail.com', '$2y$12$V1ZQgPSIXMsbiUlPoU4bDOSn8dh.WpQahBinbVHIs956VVerMDJtK', '2026-03-20 23:29:47', '2026-04-10 01:42:20', 3157.00, 'active'),
(394, 'Bishop Muna', 'ezechukwumunachi5@gmail.com', '$2y$12$zMpyh/vayjpZF1YniXbxruARqxifPMDrCO4MUfetE15oiefHQpZTa', '2026-03-21 06:04:01', NULL, 0.00, 'active'),
(395, 'Asuka Idan', 'longevictor4@gmail.com', '$2y$12$ybY6XLvjvHM1ZI7ZfLDWFuE9LpIvxE01tmmz2nbPmoYWOzdPT423C', '2026-03-22 00:26:21', NULL, 0.00, 'active'),
(396, 'Emily Mary', 'Emary4995@gmail.com', '$2y$12$Kcv/M/GxXKa.zHTTW9UVw.3lcQYtW2D2NG6/YB5cYtJLlJTCgRfqS', '2026-03-22 22:11:43', NULL, 0.00, 'active'),
(397, 'Voke Roland', 'valroland360@gmail.com', '$2y$12$B1e/z/KYNCaqmfLQdDqV9.hMTouj7EaxZUgJq6W990ed5iaGjwPci', '2026-03-22 22:29:43', NULL, 0.00, 'active'),
(399, 'Jude Jude', 'uertarjude@gmail.com', '$2y$12$7TeINMf5jgP9C4hwN4S6wuo7EFl0p3.JHxHtsaCXOb9dqqCMLi/hu', '2026-03-23 09:20:12', '2026-03-31 15:57:54', 0.00, 'active'),
(401, 'Hip Hop', 'hiphoplilbreezy@gmail.com', '$2y$12$hWzzUFF5IOY2Ud.g.B034OWv3aIgspFtcrl93fZ.FCU.X04fYXFfG', '2026-03-23 15:30:13', '2026-04-07 07:45:06', 0.00, 'active'),
(402, 'doner anthony', 'doneranthony16@gmail.com', '$2y$12$g8TTJyjOFZRT9dJcPPlrX.XIiivaHIMISVmwCxLEUs8ECCMhhAmXa', '2026-03-24 10:05:14', NULL, 0.00, 'active'),
(403, 'James Dee', 'valorghani@gmail.com', '$2y$12$HLJMgyFyNkWIHzIyADDQc.sQXhtYrN0KTgpYgGgZN2ogNXH/roH1K', '2026-03-24 20:07:58', '2026-03-27 12:49:17', 0.00, 'active'),
(404, 'Oluwa Succexfull', 'chidipounds3@gmail.com', '$2y$12$E/S93t.22zjH513ktgYT6eyQnoOxDGkzqe3cZWI/fUQvPVU1brdIq', '2026-03-25 13:24:15', '2026-04-03 05:50:39', 113.70, 'active'),
(406, 'Micah Ephraim', 'lanarose50607@gmail.com', '$2y$12$VMaEWp8Z9HIDQCYDz1wrHes1dgEIya9GztXbbLDWtUxeFcHciyA7W', '2026-03-25 23:32:00', NULL, 0.00, 'active'),
(407, 'Leo Smith', 'leosmith1315@gmail.com', '$2y$12$VLdvE3f2zMUJ9UDGxfmFGOr.mnUQUb/9fGiKYy3UwJPbNPAZtt6l.', '2026-03-26 10:09:35', NULL, 0.00, 'active'),
(408, 'James Don', 'thursdayblake44@gmail.com', '$2y$12$xUR3DJyuP..7xKsSzOxySuoyuEvTY2fCHjjYIsp1cPDSPuNr7YGSq', '2026-03-26 10:52:13', '2026-03-26 19:49:01', 0.00, 'active'),
(409, 'Divine Chijioke', 'gentledivine310@gmail.com', '$2y$12$uFOwW015UySw6EZMya7dyeiE1viOoC9NmgXAEbcDOQXXiyNfgVcGu', '2026-03-26 14:56:59', '2026-03-26 14:57:19', 0.00, 'active'),
(410, 'Hedlund Richard', 'hedlundrichard62@gmail.com', '$2y$12$2CkdC9v/k4iYA4ZXtektB.zTYYz3Rd6FTrFTkY94TaMimmRKqJ.uu', '2026-03-26 16:26:51', NULL, 0.00, 'active'),
(411, 'Amanda Paisley', 'amandapaisley406@gmail.com', '$2y$12$5muMLykmiq21PL1RvoytO.qUvGgNAllB2eo39wHgTk.my5DDGwbV6', '2026-03-26 19:31:15', '2026-03-26 19:34:50', 1000.00, 'active'),
(412, 'Mrs Alice', 'alicesandra484@gmail.com', '$2y$12$w5k6UiQoHGztxBAkreEcdO497G64Md8YcATJ5PjOfBlg8yjfsB4KK', '2026-03-26 21:39:35', NULL, 0.00, 'active'),
(413, 'Miracle bin', 'miraclebin151@gmail.com', '$2y$12$tCFoLwKJsY48YrSCur6H2eILsh9M2TsYgHakJGpseNvpDSX0NgNGq', '2026-03-26 22:03:15', '2026-03-27 20:28:28', 53.60, 'active'),
(414, 'Josh Opeyemi', 'kolawoleopey224@gmail.com', '$2y$12$MmESZkPf37tpueWz9CUcqOkXTREajYTM./1211jgc4snectWtATg6', '2026-03-26 22:20:55', '2026-04-07 19:41:41', 0.27, 'active'),
(415, 'John Kevin', 'j7738291@gmail.com', '$2y$12$E2hPFojOYe8M9yoVaaKiZO48HHCkZkYGcQpzjHwB0SFqWjLrvUKuS', '2026-03-26 22:32:48', '2026-03-27 19:04:58', 3.20, 'active'),
(416, 'Miracle Black', 'brothersahees@gmail.com', '$2y$12$l.dtrshgY/8yJdiBrtVsJeZNaqyr8qdYmNyzwH2F8fIbJZ6qP8iUu', '2026-03-27 03:56:33', '2026-03-28 23:27:34', 985.58, 'active'),
(417, 'Owen Richie', 'owenrichie9876@gmail.com', '$2y$12$.YGBMBWxfkiaxJBgM56uZO8aLQlpjk3NZWgAKDYQuD0N00cwRSxhy', '2026-03-27 09:55:45', NULL, 0.00, 'active'),
(418, 'Rose Ime', 'roseime60@gmail.com', '$2y$12$NUE3PT7n9i7.rGEV4i4sTOpoBewoXyWK3tRpk7ZaTuLCKh1jVzbv2', '2026-03-27 10:56:02', '2026-03-27 20:21:23', 2000.00, 'active'),
(419, 'Michael Uche', 'nkwochamaraizu980@gmail.com', '$2y$12$a3p65xFPh3bY48XD6uQKquFiqChvaSAMVJ36vkc3uZHHmfU9NVTFK', '2026-03-27 15:36:11', '2026-03-27 15:57:12', 3900.00, 'active'),
(420, 'Luiz Jael', 'jaelluiz27@gmail.com', '$2y$12$UlTYjx18vkBnGuBFYOPE3eVWpvoFyRh9ZqNG0tOy7gstsM.1APNh.', '2026-03-27 16:00:06', NULL, 4000.00, 'active'),
(421, 'Ejiro Wealth', 'unohoisaac619@gmail.com', '$2y$12$jMoENoJh434FtXNm.q72lu49mJW9/9kH6aXrNQdg2HQ0sI0gNcpVq', '2026-03-27 20:32:01', '2026-03-28 23:31:02', 21.30, 'active'),
(422, 'Bright Godson', 'digitalcraft.itc.ltd@gmail.com', '$2y$12$MDyiyoalQAax8sm33FpXwO9qmsAdkFDv7hR.G4XbbPtexyORVNEpm', '2026-03-28 05:44:08', '2026-03-29 07:09:35', 400.00, 'active'),
(423, 'Kim Bright', 'brightodiase54@gmail.com', '$2y$12$2LhDOOYV0Az/MS1z2/SN.uNYX0WeIUZTnOOeDDNdF3Hqqhz9Osveu', '2026-03-28 14:31:06', '2026-03-28 15:12:14', 0.00, 'active'),
(424, 'Mamba Lee', 'isaacmambalee@gmail.com', '$2y$12$h.KRxXJO2UjBEOoR.wwOG.iXnP/MmBMGPTTyISomlCJhDMdZ8x6cS', '2026-03-29 09:27:19', '2026-03-29 09:34:54', 861.71, 'active'),
(426, 'Jenny Jenny', 'georgestrait24455@gmail.com', '$2y$12$dW1vchg58ZGTw3e3lFi0Iu8FZcqerzEm3Ril.zNh0nMoqaN491PFu', '2026-03-29 15:40:05', '2026-04-08 20:25:42', 7.00, 'active'),
(427, 'Victor ndukauba', 'victorndukauba831@gmail.com', '$2y$12$15PsxLiLgdDf6JnUi1F2Fed5TzzEbjbpkwA7I9ft22yjXzuedA8te', '2026-03-30 17:14:35', NULL, 0.00, 'active'),
(428, 'Daniel Kabiru', 'daniel15kabiru@gmail.com', '$2y$12$kGvA8ndH2Z.HH43LjlINDuG35N7FYbrVt.kEh6O9T6xzdYKOzAtwO', '2026-03-30 21:28:23', NULL, 0.00, 'active'),
(429, 'Alawode Olumide', 'tammylee8360@gmail.com', '$2y$12$QZ1LGe6KJLW9IUH/5RPhbOVPq3FN24O2SMwgNMNJSXAS2vceqAX/S', '2026-03-31 07:35:49', NULL, 0.00, 'active'),
(430, 'Shawn Gray', 'shawngray966@gmail.com', '$2y$12$E7N2IMuGFIBhDwz0hMfv9.49H626Ls6xTxUCuKH6LuvOgitiVRmii', '2026-03-31 09:34:38', NULL, 0.00, 'active'),
(431, 'Success chidozie', 'Successchido189@gmail.com', '$2y$12$KaQibvncl4FnuZuSatSwKevWc2gxImzkQaWXZYyW3Etb6VkG080wa', '2026-03-31 18:42:35', '2026-04-08 09:39:05', 0.00, 'active'),
(433, 'Jerry Don', 'queenelizabeth4120@gmail.com', '$2y$12$XGB2.TJPsQk.XGV.O4sO5uBV.Rrjp5jxIcrr6gzelJkM81Ow70lOm', '2026-04-01 09:53:18', NULL, 0.00, 'active'),
(434, 'Teee Bonker', 'ray674977@gmail.com', '$2y$12$uiYeJJcS9uKo6pwAtPQMqevFT0EbWErW6MmfTXL.heXk5y5mrz2au', '2026-04-02 00:44:06', NULL, 0.00, 'active'),
(435, 'Dc Blaise', 'divineblaise234@gmail.com', '$2y$12$9VNN11YOqGgIlKa7fq74B.6d2hBJyLDmUm6IPQgzvres8xc5TIXcm', '2026-04-02 03:08:02', '2026-04-02 03:57:00', 150.00, 'active'),
(436, 'Jack Fincham', 'Jackfincham134@gmail.com', '$2y$12$4gBjVpxIFERp3FAA1AEL/.Yuo7qPAmOIYSnUDlthDJTzGhpOibysC', '2026-04-02 16:41:27', NULL, 0.00, 'active'),
(437, 'ola wale', 'owale460@gmail.com', '$2y$12$OlmnLQxUbIPTI7YWWN.JUeFEeMNVeFqrIQ3dzjMd.iHdBI5ztBLIG', '2026-04-02 17:39:59', NULL, 0.00, 'active'),
(438, 'Becky Freeda', 'Freedagrifffth@gmail.com', '$2y$12$zG9WiGqZ5htdhz6Ak7uzJOhKwoO/ToHs7UmSzE25hPSqz/.zrtACa', '2026-04-02 17:46:59', NULL, 0.00, 'active'),
(439, 'Dan Dan', 'odiradaniel913@gmail.com', '$2y$12$n4Io7ou20HhnRcBFrwrjZeu1UmnV7y5bxB8YlJ1wEidwRtUOlmo1i', '2026-04-02 21:47:38', NULL, 0.00, 'active'),
(440, 'Njoku Favour', 'njokufavour0911@gmail.com', '$2y$12$O1aiwCSJsK7kQmEHYfroquY6mpVVFhN9eJ.tQ5X8QZwlN9tCavQZO', '2026-04-03 06:40:53', '2026-04-03 06:41:25', 0.00, 'active'),
(540, 'Muba123', 'mybarajs@gmail.con', '$2y$10$0f1GxM5WelNSe3Hm8kSFiOBZ4KVVhLs7OLBL6p2vYcXLeNuwtf34O', '2026-04-03 15:02:36', '2026-04-09 23:39:49', 0.00, 'active'),
(541, 'Taiyecreed', 'exxorytest@gmail.com', '$2y$10$Td7jXk0V1kjP7nuw/6FbzOhZpVGx1u/1FUsq/yqAz6.bLNuasg/hy', '2026-04-03 15:35:44', NULL, 0.00, 'active'),
(542, 'richboss02', 'eyawhacharichard@icloud.com', '$2y$10$EyslU4g7Gd6d37NY5pdig.H33/cyEeWtQV0xukRoLKihwzAk1Th46', '2026-04-03 22:23:24', NULL, 0.00, 'active'),
(543, 'Erick', 'ayomideeric171@gmail.com', '$2y$10$5aVF3cXx4plrfWcSdqQjG.pKEE/JapAd0AE/43itcHPXsSnodBSpm', '2026-04-03 23:10:30', '2026-04-10 21:21:17', 0.00, 'active'),
(544, 'Smallbus', 'jessica234789@gmail.com', '$2y$10$rzpjaTEOu8HxV0imTwO.quUIEUxj/GOLilGGVaN6Z/epueFQnLd9C', '2026-04-06 01:27:01', NULL, 0.00, 'active'),
(545, 'uchep578', 'wjgddhhh@gmail.com', '$2y$10$HFHrqR7is3EJK9ScfBAeo.vmz.0BxyvDYotXNl/zDWk1Px3HqTHTG', '2026-04-06 15:29:12', NULL, 0.00, 'active'),
(546, 'Olalee', 'dextanb@gmail.com', '$2y$10$DZM41FvA8xyYMOVDvr1LDeb7z0nu5Y2AQYQB0y/QJdQ82UyiOBjNm', '2026-04-06 23:49:16', '2026-04-06 23:53:53', 0.00, 'active'),
(547, 'selimofficial', 'ogbachimatthew@gmail.com', '$2y$10$6Ej6b530u0yiYGMpqa4sy.ki3JoGbCgvPPErTJuuIQ0MM9AvCCT7i', '2026-04-07 06:46:04', '2026-04-07 06:52:59', 0.00, 'active'),
(548, 'Xclusiveplugs', 'samuelnnadi210@gmail.com', '$2y$10$XT42U3xyyPgAmwsCLTy.EejlyhIzFFkcs9tsAEdSSV3jPcDjiKpB6', '2026-04-07 11:34:39', NULL, 0.00, 'active'),
(549, 'bigavageyrn_', 'savagebg231@gmail.com', '$2y$10$Bkz0ljIXyvr40AgA1xtJnepT73EOvjddhzU0i94RpS6NiluY8jF4S', '2026-04-07 11:38:16', '2026-04-08 11:37:29', 0.00, 'active'),
(550, 'stormzy_lead331', 'stormzytoonz23@gmail.com', '$2y$10$ZKducdWN7OUDct93UftFHOXllQrH.980/jgWX8lIc4svn6PERtqZS', '2026-04-07 13:46:35', NULL, 0.00, 'active'),
(551, 'godwinr529', 'godwinr529@gmail.com', '$2y$10$8ymfeDIa9EKZLRtLNJgdUeCmSwZjSnFOalzFNrNyvwG5eymydWbOO', '2026-04-07 18:15:32', '2026-04-07 20:09:51', 0.00, 'active'),
(552, 'Adebayo', 'adebayoademola384@gmail.com', '$2y$10$IEJHkDN5FVLHiBsKnaerxOpLXL7rL2uFEU9wk4BP1F.kRTj/3JNX.', '2026-04-07 21:40:49', '2026-04-08 06:46:29', 0.00, 'active'),
(553, 'Silver123', 'seniorboy322@gmail.com', '$2y$10$aZ1sbXoI4Ud3YJ/9ZlF.HeYNLg19rOuw3ZEOC.vf7ANVRw/YOEVkO', '2026-04-08 09:12:45', NULL, 0.00, 'active'),
(554, 'Haryor', 'a82498951@gmail.com', '$2y$10$JlNXUe9it24bNOzAZLGstevuPeqM4L4tSsO1Yqxhj/LJjp8Hin11a', '2026-04-08 09:50:06', '2026-04-08 16:41:22', 0.00, 'active'),
(555, 'koker', 'mpeabody98@gmail.com', '$2y$10$D.hDH1e.1C32H7SlWs2uCOguhdomTgHi8vBx/q0zWjHEUQ6ocfuJy', '2026-04-08 10:41:32', '2026-04-08 10:44:24', 0.00, 'active'),
(556, 'sundaychidozie', 'sundaychidozie123@gmail.com', '$2y$10$QLYSE/vdQAJxamoXtD/mNeHeYMcsXa6nxNybyb.YE5Y0pD9ZqTqNi', '2026-04-08 10:54:29', '2026-04-08 10:56:49', 0.00, 'active'),
(557, 'Pppp', 'talk2shedrack031@gmail.com', '$2y$10$XH3VqRV4rZfqLd91zPeCVuo3W3TQXyTFJhirib6.dWnbhDMjytBaK', '2026-04-08 12:26:16', '2026-04-09 18:35:08', 0.00, 'active'),
(558, 'webdaemon1', 'webdaemon1@gmail.com', '$2y$10$ZKMiU5KAYe/XYKz6BggC.uflwM.bN8585iup8ZtSWJZR7QnWfwxge', '2026-04-08 16:18:31', NULL, 0.00, 'active'),
(559, 'gracey', 'graceykitan@gmail.com', '$2y$10$5DdKw0VUAiiXMZNThx/oEOVGa1jRTQCqwjitT9mMii.dLWMDg4Sxy', '2026-04-08 23:56:32', NULL, 0.00, 'active'),
(560, 'Carlos', 'whitepollyanna19@gmail.com', '$2y$10$CeJg8h0WTTcCF4Z3Ldc7cOTFMmf1bhjApKa112psAM3LhrWOn.u/u', '2026-04-09 08:05:28', '2026-04-10 03:21:05', 45640.00, 'active'),
(561, 'Omodunmiju', 'omodunmijuadeleke6@gmail.com', '$2y$10$alWtfVjoUp.M.xYPsbvQWeWDE29ygizHcCUjSEbl8gZpHu/3VCQxa', '2026-04-09 12:19:10', '2026-04-10 18:25:39', 0.00, 'active'),
(562, 'Dasammy', 'gawzasamson123@gmail.com', '$2y$10$z5OIPeZiLhtU4CaaYQChNuQvBi0EVc8NqG8ijCZBbtJUG7guruTTq', '2026-04-09 21:36:22', NULL, 0.00, 'active'),
(563, 'Idogbodavid', 'viddoeuro@gmail.com', '$2y$10$wSXhUH81/fuPQcgJsCmKo.VK3/LoUdddeXW/v07w8u.AZkwX9dyYi', '2026-04-09 22:39:28', '2026-04-10 20:51:30', 3599.00, 'active'),
(564, 'Ricchssavages', 'officialhauser101@gmail.com', '$2y$10$hfCh.ocsKHXc7ZXOPGUnH.otRv7KkUpQ60BP6zshAF/WZHKec5.nO', '2026-04-09 22:51:49', NULL, 0.00, 'active'),
(565, 'timi_san_01', 'destinyoritsejolomisan@gmail.com', '$2y$10$55aEmwzSO/nxVEwp8S8wKeWus0v9ezW1N7HzNqmdnRak6ozdrtljy', '2026-04-10 15:31:50', '2026-04-10 15:42:09', 0.00, 'active'),
(566, 'bigchase', 'ayobamiawoniyi9@gmail.com', '$2y$10$u2Au9GXjrz8OZLeUhhufaeyOY1xCuqdJPW42X8cehE.3QZWG4UcwC', '2026-04-10 15:34:41', NULL, 0.00, 'active'),
(567, 'Danielli', 'daniellisantiago910@gmail.com', '$2y$10$YBG.TUXKFLJmQ6rMYHZomeumkBvL.3m01ZzbV71DJqLQQ3n7jdVEC', '2026-04-10 15:49:04', '2026-04-10 16:04:30', 0.00, 'active'),
(568, 'Godstime4512', 'osagberegodstime@gmail.com', '$2y$10$BQOEwly2rdyyBFiNxjP1Y.Yi4N97SFBMBQ0L4HQii8ObyUJ0yK9i2', '2026-04-10 18:30:38', NULL, 0.00, 'active'),
(569, 'brendarobert840', 'brendarobert840@gmail.com', '$2y$10$XY6ZZESpZMM/3oxLtM7ufejI0CAxtptwiX8DAcitKCJNupaKnSNjm', '2026-04-10 20:20:42', NULL, 0.00, 'active'),
(570, 'Father', 'fatherotf3@gmail.com', '$2y$10$N92.HeMi.OdwXlhjwun17.hFehxlin7ljds77/E78lwjGYd8g3UBi', '2026-04-10 21:13:55', NULL, 0.00, 'active'),
(571, 'Michael6', 'michaeldonaldasoanya@gmail.com', '$2y$10$6nouR.GWqGg77KIMZzTr/.pZHtkeSS83QhVH4UHjmwt3rGHn9IJVu', '2026-04-10 21:34:19', NULL, 0.00, 'active');

-- --------------------------------------------------------

--
-- Table structure for table `user_formats`
--

CREATE TABLE `user_formats` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `format_id` int NOT NULL,
  `purchased_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_formats`
--

INSERT INTO `user_formats` (`id`, `user_id`, `format_id`, `purchased_at`) VALUES
(1, 2, 2, '2026-04-03 20:16:36'),
(2, 171, 3, '2026-04-05 13:57:48'),
(3, 97, 3, '2026-04-07 08:36:00'),
(4, 279, 3, '2026-04-09 07:54:51');

-- --------------------------------------------------------

--
-- Table structure for table `user_gallaries`
--

CREATE TABLE `user_gallaries` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `gallery_id` int NOT NULL,
  `purchased_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `user_galleries`
--

CREATE TABLE `user_galleries` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `gallery_id` int NOT NULL,
  `purchased_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `user_galleries`
--

INSERT INTO `user_galleries` (`id`, `user_id`, `gallery_id`, `purchased_at`) VALUES
(27, 2, 50, '2026-04-03 21:17:49');

-- --------------------------------------------------------

--
-- Table structure for table `user_tools`
--

CREATE TABLE `user_tools` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `tool_id` int NOT NULL,
  `purchased_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `virtual_numbers`
--

CREATE TABLE `virtual_numbers` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `transaction_id` int DEFAULT '0',
  `external_id` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '',
  `country` varchar(10) COLLATE utf8mb4_general_ci DEFAULT '',
  `service` varchar(30) COLLATE utf8mb4_general_ci DEFAULT '',
  `phone_number` varchar(30) COLLATE utf8mb4_general_ci DEFAULT '',
  `sms_code` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '',
  `status` enum('waiting','received','cancelled','expired') COLLATE utf8mb4_general_ci DEFAULT 'waiting',
  `expires_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `virtual_numbers`
--

INSERT INTO `virtual_numbers` (`id`, `user_id`, `transaction_id`, `external_id`, `country`, `service`, `phone_number`, `sms_code`, `status`, `expires_at`, `created_at`) VALUES
(1, 1, 204, '24499', '187', 'ab', '12175843496', '', 'cancelled', '2026-04-02 13:51:07', '2026-04-02 08:41:07'),
(2, 171, 223, '25379', '187', 'wa', '14425338053', '843489', 'received', '2026-04-05 12:24:19', '2026-04-05 13:14:19'),
(3, 171, 226, '25390', '187', 'tg', '17169486718', '', 'cancelled', '2026-04-05 13:08:42', '2026-04-05 13:58:42'),
(4, 171, 238, '25391', '187', 'wa', '12246488463', '', 'waiting', '2026-04-05 13:11:13', '2026-04-05 14:01:13'),
(5, 171, 249, '25395', '187', 'wa', '13233762318', '', 'cancelled', '2026-04-05 13:32:22', '2026-04-05 14:22:22'),
(6, 171, 278, '25407', '187', 'wa', '16452484762', '', 'waiting', '2026-04-05 14:12:14', '2026-04-05 15:02:14'),
(7, 171, 280, '25416', '187', 'wa', '17262600770', '854784', 'received', '2026-04-05 14:49:45', '2026-04-05 15:39:45'),
(8, 171, 281, '25417', '187', 'wa', '18108529893', '', 'waiting', '2026-04-05 14:57:58', '2026-04-05 15:47:58'),
(9, 171, 282, '25418', '187', 'wa', '18159159176', '287633', 'received', '2026-04-05 15:02:54', '2026-04-05 15:52:54'),
(10, 171, 285, '25421', '187', 'wa', '17065408441', '214572', 'received', '2026-04-05 15:06:48', '2026-04-05 15:56:48'),
(11, 171, 286, '25423', '187', 'wa', '15012868343', '831281', 'received', '2026-04-05 15:14:12', '2026-04-05 16:04:12'),
(12, 171, 366, '25438', '187', 'ds', '12029836780', '', 'cancelled', '2026-04-05 16:00:50', '2026-04-05 16:50:50'),
(13, 171, 378, '25439', '187', 'ds', '14013438708', '', 'cancelled', '2026-04-05 16:02:27', '2026-04-05 16:52:27'),
(14, 171, 529, '25738', '187', 'wh', '12703689525', '', 'cancelled', '2026-04-06 17:08:11', '2026-04-06 17:58:11'),
(15, 171, 533, '25739', '187', 'fb', '14232232953', '', 'cancelled', '2026-04-06 17:08:44', '2026-04-06 17:58:44'),
(16, 171, 553, '25766', '16', 'wc', '447915343523', '', 'cancelled', '2026-04-06 19:06:26', '2026-04-06 19:56:26'),
(17, 171, 563, '25767', '128', 'zr', '995557199914', '', 'cancelled', '2026-04-06 19:08:06', '2026-04-06 19:58:06'),
(18, 382, 576, '25860', '175', 'ads', '61468206695', '', 'waiting', '2026-04-07 08:35:01', '2026-04-07 09:25:01'),
(19, 16, 595, '26027', '187', 'wa', '18645531320', '', 'waiting', '2026-04-07 18:19:02', '2026-04-07 19:09:02'),
(20, 97, 599, '26087', '187', 'abb', '12175843578', '', 'waiting', '2026-04-07 21:32:13', '2026-04-07 22:22:13'),
(21, 4, 626, '26259', '187', 'wa', '12132209111', '', 'waiting', '2026-04-08 17:18:56', '2026-04-08 18:08:56'),
(22, 393, 655, '26711', '187', 'ig', '16815838744', '', 'waiting', '2026-04-10 01:51:56', '2026-04-10 02:41:56'),
(23, 4, 657, '26721', '187', 'wa', '12513768087', '100826', 'received', '2026-04-10 05:52:21', '2026-04-10 06:42:21'),
(24, 4, 672, '26899', '187', 'wa', '17174141426', '', 'cancelled', '2026-04-10 20:50:06', '2026-04-10 21:40:06');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `acct_market_products`
--
ALTER TABLE `acct_market_products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `external_id` (`external_id`),
  ADD KEY `idx_category` (`category_id`),
  ADD KEY `idx_active` (`is_active`);

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `formats`
--
ALTER TABLE `formats`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `galleries`
--
ALTER TABLE `galleries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `social_categories`
--
ALTER TABLE `social_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `social_columns`
--
ALTER TABLE `social_columns`
  ADD PRIMARY KEY (`id`),
  ADD KEY `social_columns_ibfk_1` (`category_id`);

--
-- Indexes for table `social_logins`
--
ALTER TABLE `social_logins`
  ADD PRIMARY KEY (`id`),
  ADD KEY `social_logins_ibfk_1` (`category_id`);

--
-- Indexes for table `tools`
--
ALTER TABLE `tools`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `topups`
--
ALTER TABLE `topups`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `transaction_ref` (`transaction_ref`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_formats`
--
ALTER TABLE `user_formats`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_format_unique` (`user_id`,`format_id`);

--
-- Indexes for table `user_gallaries`
--
ALTER TABLE `user_gallaries`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_purchase` (`user_id`,`gallery_id`);

--
-- Indexes for table `user_galleries`
--
ALTER TABLE `user_galleries`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_purchase` (`user_id`,`gallery_id`);

--
-- Indexes for table `user_tools`
--
ALTER TABLE `user_tools`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_tool_unique` (`user_id`,`tool_id`),
  ADD KEY `user_tools_ibfk_2` (`tool_id`);

--
-- Indexes for table `virtual_numbers`
--
ALTER TABLE `virtual_numbers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_external_id` (`external_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `acct_market_products`
--
ALTER TABLE `acct_market_products`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2427;

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `formats`
--
ALTER TABLE `formats`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `galleries`
--
ALTER TABLE `galleries`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `social_categories`
--
ALTER TABLE `social_categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT for table `social_columns`
--
ALTER TABLE `social_columns`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- AUTO_INCREMENT for table `social_logins`
--
ALTER TABLE `social_logins`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=231;

--
-- AUTO_INCREMENT for table `tools`
--
ALTER TABLE `tools`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `topups`
--
ALTER TABLE `topups`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=680;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=572;

--
-- AUTO_INCREMENT for table `user_formats`
--
ALTER TABLE `user_formats`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `user_gallaries`
--
ALTER TABLE `user_gallaries`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_galleries`
--
ALTER TABLE `user_galleries`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `user_tools`
--
ALTER TABLE `user_tools`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `virtual_numbers`
--
ALTER TABLE `virtual_numbers`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `social_columns`
--
ALTER TABLE `social_columns`
  ADD CONSTRAINT `social_columns_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `social_categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `social_logins`
--
ALTER TABLE `social_logins`
  ADD CONSTRAINT `social_logins_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `social_categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_tools`
--
ALTER TABLE `user_tools`
  ADD CONSTRAINT `user_tools_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_tools_ibfk_2` FOREIGN KEY (`tool_id`) REFERENCES `tools` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
