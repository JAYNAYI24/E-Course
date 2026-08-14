-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: Apr 05, 2025 at 01:34 PM
-- Server version: 10.4.24-MariaDB
-- PHP Version: 8.1.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `coursedb`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbladmin`
--

CREATE TABLE `tbladmin` (
  `id` int(80) NOT NULL,
  `name` varchar(100) NOT NULL,
  `profession` varchar(200) NOT NULL,
  `email` varchar(300) NOT NULL,
  `pass` varchar(200) NOT NULL,
  `image` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbladmin`
--

INSERT INTO `tbladmin` (`id`, `name`, `profession`, `email`, `pass`, `image`) VALUES
(1, 'admin A', 'admin', 'admin@gmail.com', '81dc9bdb52d04dc20036dbd8313ed055', 'pic-8.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `tblbookmark`
--

CREATE TABLE `tblbookmark` (
  `userid` int(200) NOT NULL,
  `pid` int(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblbookmark`
--

INSERT INTO `tblbookmark` (`userid`, `pid`) VALUES
(2, 14),
(2, 17),
(1, 14);

-- --------------------------------------------------------

--
-- Table structure for table `tblcomment`
--

CREATE TABLE `tblcomment` (
  `commentid` int(200) NOT NULL,
  `contentid` int(100) NOT NULL,
  `userid` int(200) NOT NULL,
  `tutorid` int(100) NOT NULL,
  `comment` varchar(200) NOT NULL,
  `date` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblcomment`
--

INSERT INTO `tblcomment` (`commentid`, `contentid`, `userid`, `tutorid`, `comment`, `date`) VALUES
(4, 16, 2, 2, 'very nice', '09-03-2025'),
(10, 14, 2, 1, 'very nice', '09-03-2025'),
(14, 19, 2, 1, 'good html playlist', '09-03-2025'),
(22, 19, 1, 1, 'good learn', '23-03-2025');

-- --------------------------------------------------------

--
-- Table structure for table `tblcontact`
--

CREATE TABLE `tblcontact` (
  `id` int(200) NOT NULL,
  `name` varchar(200) NOT NULL,
  `email` varchar(200) NOT NULL,
  `number` varchar(200) NOT NULL,
  `msg` varchar(200) NOT NULL,
  `userid` int(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblcontact`
--

INSERT INTO `tblcontact` (`id`, `name`, `email`, `number`, `msg`, `userid`) VALUES
(2, 'jay nayi', 'jay@gmail.com', '2232554321', 'very nice tutor jainam sanghvi and nice videos', 2),
(3, 'jay nayi', 'jay@gmail.com', '5566765443', 'best tutor jainam sanghvi and learn meny', 2),
(4, 'jay nayi', 'jay@gmail.com', '1234567891', 'good playlist', 2);

-- --------------------------------------------------------

--
-- Table structure for table `tblcontent`
--

CREATE TABLE `tblcontent` (
  `cid` int(255) NOT NULL,
  `tutorid` int(255) NOT NULL,
  `pid` int(255) NOT NULL,
  `vtitle` varchar(200) NOT NULL,
  `vdesce` varchar(200) NOT NULL,
  `video` varchar(300) NOT NULL,
  `vthumb` varchar(200) NOT NULL,
  `status` varchar(200) NOT NULL,
  `vapprovestatus` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblcontent`
--

INSERT INTO `tblcontent` (`cid`, `tutorid`, `pid`, `vtitle`, `vdesce`, `video`, `vthumb`, `status`, `vapprovestatus`) VALUES
(14, 1, 12, 'complete css tutorial (part 01)', 'Lorem ipsum dolor sit amet consectetur, adipisicing elit. Ducimus aut porro magni placeat est ex voluptas culpa, veritatis provident tenetur eum officia beatae corporis commodi ab obcaecati! Maxime, l', 'vid-2.mp4', 'post-2-1.png', 'active', 'approve'),
(15, 1, 12, 'complete css tutorial (part 02)', 'Lorem ipsum dolor sit amet consectetur, adipisicing elit. Ducimus aut porro magni placeat est ex voluptas culpa, veritatis provident tenetur eum officia beatae corporis commodi ab obcaecati! Maxime, l', 'vid-2.mp4', 'post-2-2.png', 'active', 'approve'),
(16, 2, 13, 'complete js tutorial (part 01)', 'Lorem ipsum dolor sit amet consectetur, adipisicing elit. Ducimus aut porro magni placeat est ex voluptas culpa, veritatis provident tenetur eum officia beatae corporis commodi ab obcaecati! Maxime, l', 'vid-3.mp4', 'post-3-1.png', 'active', 'approve'),
(17, 2, 13, 'complete js tutorial (part 03)', 'Lorem ipsum dolor sit amet consectetur, adipisicing elit. Ducimus aut porro magni placeat est ex voluptas culpa, veritatis provident tenetur eum officia beatae corporis commodi ab obcaecati! Maxime, l', 'vid-3.mp4', 'post-3-3.png', 'active', 'approve'),
(19, 1, 14, 'complete html tutorial (part 01)', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Qui facere rerum labore voluptas reprehenderit beatae magni unde. Tempore tenetur, excepturi, obcaecati atque ratione aliquam perferendis, ipsa', 'vid-1.mp4', 'post-1-1.png', 'active', 'approve'),
(20, 1, 14, 'complete html tutorial (part 02)', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Qui facere rerum labore voluptas reprehenderit beatae magni unde. Tempore tenetur, excepturi, obcaecati atque ratione aliquam perferendis, ipsa', 'vid-1.mp4', 'post-1-2.png', 'active', 'approve'),
(23, 3, 17, 'complete php tutorial (part 01)', 'part 01', 'vid-7.mp4', 'thumb-7.png', 'active', 'approve'),
(24, 3, 17, 'complete php tutorial (part 02)', 'part 02', 'vid-7.mp4', 'thumb-7.png', 'active', 'approve');

-- --------------------------------------------------------

--
-- Table structure for table `tbllike`
--

CREATE TABLE `tbllike` (
  `userid` int(200) NOT NULL,
  `tutorid` int(200) NOT NULL,
  `cid` int(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbllike`
--

INSERT INTO `tbllike` (`userid`, `tutorid`, `cid`) VALUES
(2, 2, 16),
(2, 1, 14),
(2, 3, 23),
(1, 2, 16);

-- --------------------------------------------------------

--
-- Table structure for table `tblplaylist`
--

CREATE TABLE `tblplaylist` (
  `id` int(200) NOT NULL,
  `email` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `desce` varchar(255) NOT NULL,
  `thumb` varchar(255) NOT NULL,
  `tutorid` int(200) NOT NULL,
  `approvestatus` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblplaylist`
--

INSERT INTO `tblplaylist` (`id`, `email`, `status`, `title`, `desce`, `thumb`, `tutorid`, `approvestatus`) VALUES
(12, 'jainam@gmail.com', 'active', 'complete css tutorial', 'Lorem ipsum dolor sit amet consectetur, adipisicing elit. Ducimus aut porro magni placeat est ex voluptas culpa, veritatis provident tenetur eum officia beatae corporis commodi ab obcaecati! Maxime, labore sit!', 'thumb-2.png', 1, 'approve'),
(13, 'neel@gmail.com', 'active', 'complete js tutorial', 'Lorem ipsum dolor sit amet consectetur, adipisicing elit. Ducimus aut porro magni placeat est ex voluptas culpa, veritatis provident tenetur eum officia beatae corporis commodi ab obcaecati! Maxime, labore sit!', 'thumb-3.png', 2, 'approve'),
(14, 'jainam@gmail.com', 'active', 'complete HTML tutorial', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Voluptatibus voluptatem labore, et excepturi quisquam voluptatum autem dicta exercitationem obcaecati nihil reiciendis blanditiis deleniti animi accusantium a? Libero ea ratione consequuntur?', 'thumb-1.png', 1, 'approve'),
(17, 'mohit@gmail.com', 'active', 'complete php tutorial ', 'cover all topics', 'thumb-7.png', 3, 'approve');

-- --------------------------------------------------------

--
-- Table structure for table `tbltutor`
--

CREATE TABLE `tbltutor` (
  `id` int(100) NOT NULL,
  `name` varchar(255) NOT NULL,
  `profession` varchar(255) NOT NULL,
  `email` varchar(200) NOT NULL,
  `pass` varchar(200) NOT NULL,
  `image` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbltutor`
--

INSERT INTO `tbltutor` (`id`, `name`, `profession`, `email`, `pass`, `image`) VALUES
(1, 'jainam sanghvi', 'developer', 'jainam@gmail.com', '81dc9bdb52d04dc20036dbd8313ed055', 'pic-1.jpg'),
(2, 'neel patel', 'engineer', 'neel@gmail.com', '81dc9bdb52d04dc20036dbd8313ed055', 'pic-3.jpg'),
(3, 'mohit patil', 'journalist', 'mohit@gmail.com', '81dc9bdb52d04dc20036dbd8313ed055', 'pic-8.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `tbluser`
--

CREATE TABLE `tbluser` (
  `userid` int(200) NOT NULL,
  `name` varchar(200) NOT NULL,
  `email` varchar(200) NOT NULL,
  `pass` varchar(200) NOT NULL,
  `image` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tbluser`
--

INSERT INTO `tbluser` (`userid`, `name`, `email`, `pass`, `image`) VALUES
(1, 'jainam sanghvi', 'jainam@gmail.com', '81dc9bdb52d04dc20036dbd8313ed055', 'pic-1.jpg'),
(2, 'nayi jay', 'jay@gmail.com', '81dc9bdb52d04dc20036dbd8313ed055', 'pic-6.jpg'),
(6, 'jainam', 'jainamsanghavi103@gmail.com', '827ccb0eea8a706c4c34a16891f84e7b', 'pic-6.jpg');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbladmin`
--
ALTER TABLE `tbladmin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblbookmark`
--
ALTER TABLE `tblbookmark`
  ADD KEY `userid` (`userid`),
  ADD KEY `pid` (`pid`);

--
-- Indexes for table `tblcomment`
--
ALTER TABLE `tblcomment`
  ADD PRIMARY KEY (`commentid`),
  ADD KEY `contentid` (`contentid`),
  ADD KEY `tutorid` (`tutorid`),
  ADD KEY `userid` (`userid`);

--
-- Indexes for table `tblcontact`
--
ALTER TABLE `tblcontact`
  ADD PRIMARY KEY (`id`),
  ADD KEY `userid` (`userid`);

--
-- Indexes for table `tblcontent`
--
ALTER TABLE `tblcontent`
  ADD PRIMARY KEY (`cid`),
  ADD KEY `pid` (`pid`),
  ADD KEY `tutorid` (`tutorid`);

--
-- Indexes for table `tbllike`
--
ALTER TABLE `tbllike`
  ADD KEY `userid` (`userid`),
  ADD KEY `tutorid` (`tutorid`),
  ADD KEY `cid` (`cid`);

--
-- Indexes for table `tblplaylist`
--
ALTER TABLE `tblplaylist`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tutorid` (`tutorid`);

--
-- Indexes for table `tbltutor`
--
ALTER TABLE `tbltutor`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbluser`
--
ALTER TABLE `tbluser`
  ADD PRIMARY KEY (`userid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbladmin`
--
ALTER TABLE `tbladmin`
  MODIFY `id` int(80) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblcomment`
--
ALTER TABLE `tblcomment`
  MODIFY `commentid` int(200) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `tblcontact`
--
ALTER TABLE `tblcontact`
  MODIFY `id` int(200) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tblcontent`
--
ALTER TABLE `tblcontent`
  MODIFY `cid` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `tblplaylist`
--
ALTER TABLE `tblplaylist`
  MODIFY `id` int(200) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `tbltutor`
--
ALTER TABLE `tbltutor`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbluser`
--
ALTER TABLE `tbluser`
  MODIFY `userid` int(200) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tblbookmark`
--
ALTER TABLE `tblbookmark`
  ADD CONSTRAINT `tblbookmark_ibfk_1` FOREIGN KEY (`userid`) REFERENCES `tbluser` (`userid`),
  ADD CONSTRAINT `tblbookmark_ibfk_2` FOREIGN KEY (`pid`) REFERENCES `tblplaylist` (`id`);

--
-- Constraints for table `tblcomment`
--
ALTER TABLE `tblcomment`
  ADD CONSTRAINT `tblcomment_ibfk_1` FOREIGN KEY (`contentid`) REFERENCES `tblcontent` (`cid`),
  ADD CONSTRAINT `tblcomment_ibfk_2` FOREIGN KEY (`tutorid`) REFERENCES `tbltutor` (`id`),
  ADD CONSTRAINT `tblcomment_ibfk_3` FOREIGN KEY (`userid`) REFERENCES `tbluser` (`userid`);

--
-- Constraints for table `tblcontact`
--
ALTER TABLE `tblcontact`
  ADD CONSTRAINT `tblcontact_ibfk_1` FOREIGN KEY (`userid`) REFERENCES `tbluser` (`userid`);

--
-- Constraints for table `tblcontent`
--
ALTER TABLE `tblcontent`
  ADD CONSTRAINT `tblcontent_ibfk_1` FOREIGN KEY (`pid`) REFERENCES `tblplaylist` (`id`),
  ADD CONSTRAINT `tblcontent_ibfk_2` FOREIGN KEY (`tutorid`) REFERENCES `tbltutor` (`id`);

--
-- Constraints for table `tbllike`
--
ALTER TABLE `tbllike`
  ADD CONSTRAINT `tbllike_ibfk_1` FOREIGN KEY (`userid`) REFERENCES `tbluser` (`userid`),
  ADD CONSTRAINT `tbllike_ibfk_2` FOREIGN KEY (`tutorid`) REFERENCES `tbltutor` (`id`),
  ADD CONSTRAINT `tbllike_ibfk_3` FOREIGN KEY (`cid`) REFERENCES `tblcontent` (`cid`);

--
-- Constraints for table `tblplaylist`
--
ALTER TABLE `tblplaylist`
  ADD CONSTRAINT `tblplaylist_ibfk_1` FOREIGN KEY (`tutorid`) REFERENCES `tbltutor` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
