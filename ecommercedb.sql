-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 02, 2026 at 11:42 PM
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
-- Database: `ecommercedb`
--

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `Category_ID` int(11) NOT NULL,
  `Category_Name` varchar(100) NOT NULL,
  `Description` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`Category_ID`, `Category_Name`, `Description`) VALUES
(1, 'Electronics', 'Electronic devices and accessories'),
(2, 'Clothing', 'Clothes and fashion items'),
(3, 'Books', 'Books and educational materials');

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `Customer_ID` int(11) NOT NULL,
  `Full_Name` varchar(100) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Phone_Number` varchar(15) NOT NULL,
  `Address` varchar(200) NOT NULL,
  `Registration_Date` date NOT NULL,
  `Membership_Level` enum('Bronze','Silver','Gold','Platinum') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`Customer_ID`, `Full_Name`, `Email`, `Phone_Number`, `Address`, `Registration_Date`, `Membership_Level`) VALUES
(1, 'Ayesha Rahman', 'ayesha@gmail.com', '01711111111', 'Dhaka, Bangladesh', '2025-01-15', 'Gold'),
(2, 'Tanvir Hasan', 'tanvir@gmail.com', '01822222222', 'Chittagong, Bangladesh', '2025-02-20', 'Silver'),
(3, 'Nusrat Jahan', 'nusrat@gmail.com', '01933333333', 'Sylhet, Bangladesh', '2025-03-10', 'Bronze');

-- --------------------------------------------------------

--
-- Table structure for table `inventory`
--

CREATE TABLE `inventory` (
  `Warehouse_ID` int(11) NOT NULL,
  `Product_ID` int(11) NOT NULL,
  `Quantity_In_Stock` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inventory`
--

INSERT INTO `inventory` (`Warehouse_ID`, `Product_ID`, `Quantity_In_Stock`) VALUES
(1, 1, 60),
(1, 2, 50),
(1, 3, 25),
(2, 1, 40),
(2, 2, 30),
(2, 3, 15);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `Order_ID` int(11) NOT NULL,
  `Customer_ID` int(11) NOT NULL,
  `Order_Date` date NOT NULL,
  `Order_Status` enum('Pending','Processing','Shipped','Delivered','Cancelled') NOT NULL,
  `Shipping_Address` varchar(255) NOT NULL,
  `Total_Amount` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`Order_ID`, `Customer_ID`, `Order_Date`, `Order_Status`, `Shipping_Address`, `Total_Amount`) VALUES
(1, 1, '2025-04-10', 'Delivered', 'Dhaka, Bangladesh', 1400.00),
(2, 2, '2025-04-12', 'Processing', 'Chittagong, Bangladesh', 1100.00),
(3, 3, '2025-04-15', 'Pending', 'Sylhet, Bangladesh', 1200.00);

-- --------------------------------------------------------

--
-- Table structure for table `order_detail`
--

CREATE TABLE `order_detail` (
  `Order_ID` int(11) NOT NULL,
  `Product_ID` int(11) NOT NULL,
  `Quantity` int(11) NOT NULL,
  `Unit_Price` decimal(10,2) NOT NULL,
  `Subtotal` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_detail`
--

INSERT INTO `order_detail` (`Order_ID`, `Product_ID`, `Quantity`, `Unit_Price`, `Subtotal`) VALUES
(1, 1, 1, 850.00, 850.00),
(1, 2, 1, 550.00, 550.00),
(2, 2, 2, 550.00, 1100.00),
(3, 3, 1, 1200.00, 1200.00);

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

CREATE TABLE `payment` (
  `Payment_ID` int(11) NOT NULL,
  `Order_ID` int(11) NOT NULL,
  `Payment_Date` date NOT NULL,
  `Amount` decimal(10,2) NOT NULL,
  `Payment_Method` varchar(20) NOT NULL,
  `Payment_Status` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payment`
--

INSERT INTO `payment` (`Payment_ID`, `Order_ID`, `Payment_Date`, `Amount`, `Payment_Method`, `Payment_Status`) VALUES
(1, 1, '2025-04-10', 1400.00, 'Card', 'Completed'),
(2, 2, '2025-04-12', 1100.00, 'Cash', 'Pending'),
(3, 3, '2025-04-15', 1200.00, 'Mobile Banking', 'Pending');

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `Product_ID` int(11) NOT NULL,
  `Product_Name` varchar(50) NOT NULL,
  `Brand` varchar(20) NOT NULL,
  `Price` decimal(10,2) NOT NULL,
  `Stock_Quantity` int(11) NOT NULL,
  `Description` varchar(200) NOT NULL,
  `Availability_Status` enum('Available','Out of Stock','Discontinued') NOT NULL,
  `Category_ID` int(11) NOT NULL,
  `Supplier_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`Product_ID`, `Product_Name`, `Brand`, `Price`, `Stock_Quantity`, `Description`, `Availability_Status`, `Category_ID`, `Supplier_ID`) VALUES
(1, 'Wireless Mouse', 'Logitech', 850.00, 100, 'Wireless optical mouse', 'Available', 1, 1),
(2, 'Cotton T-Shirt', 'Easy', 550.00, 80, 'Casual cotton t-shirt', 'Available', 2, 2),
(3, 'Database Systems Book', 'Pearson', 1200.00, 40, 'Introduction to database systems', 'Available', 3, 3);

-- --------------------------------------------------------

--
-- Table structure for table `supplier`
--

CREATE TABLE `supplier` (
  `Supplier_ID` int(11) NOT NULL,
  `Company_Name` varchar(50) NOT NULL,
  `Contact_Person` varchar(30) NOT NULL,
  `Phone_Number` varchar(15) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Address` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `supplier`
--

INSERT INTO `supplier` (`Supplier_ID`, `Company_Name`, `Contact_Person`, `Phone_Number`, `Email`, `Address`) VALUES
(1, 'TechWorld Ltd', 'Rahim Ahmed', '01712345678', 'techworld@gmail.com', 'Dhaka, Bangladesh'),
(2, 'Fashion House', 'Nadia Khan', '01812345678', 'fashionhouse@gmail.com', 'Chittagong, Bangladesh'),
(3, 'Book Paradise', 'Sara Islam', '01912345678', 'bookparadise@gmail.com', 'Sylhet, Bangladesh');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `User_ID` int(11) NOT NULL,
  `Username` varchar(50) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Password_Hash` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`User_ID`, `Username`, `Email`, `Password_Hash`) VALUES
(1, 'testuser', 'testuser@example.com', 'scrypt:32768:8:1$ihGanKZXzopQ7HIT$3400e15fbd10bcba7b5206968b34bd4aa2a4cc97ceb2d55c5b04310a884e34da232ae15374b34a474ba38cdb82d2339680c3c60b5ca079d9b988f4c457201b42'),
(5, 'testuser2', 'testuser2@example.com', 'scrypt:32768:8:1$HYz7DyGZkO68jgjN$fa5ded39642d9dd55d12aa56466a9c77401ff236d4c4333ea17e786308fe1337d35efe93691459705fdbfc21aa538761bdef0e5787ed00dc5d880a6424e7ebbd');

-- --------------------------------------------------------

--
-- Table structure for table `warehouse`
--

CREATE TABLE `warehouse` (
  `Warehouse_ID` int(11) NOT NULL,
  `Warehouse_Name` varchar(100) NOT NULL,
  `Location` varchar(150) NOT NULL,
  `Storage_Capacity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `warehouse`
--

INSERT INTO `warehouse` (`Warehouse_ID`, `Warehouse_Name`, `Location`, `Storage_Capacity`) VALUES
(1, 'Central Warehouse', 'Dhaka, Bangladesh', 5000),
(2, 'North Warehouse', 'Sylhet, Bangladesh', 3000);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`Category_ID`),
  ADD UNIQUE KEY `Category_Name` (`Category_Name`);

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`Customer_ID`),
  ADD UNIQUE KEY `Email` (`Email`);

--
-- Indexes for table `inventory`
--
ALTER TABLE `inventory`
  ADD PRIMARY KEY (`Warehouse_ID`,`Product_ID`),
  ADD KEY `Product_ID` (`Product_ID`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`Order_ID`),
  ADD KEY `Customer_ID` (`Customer_ID`);

--
-- Indexes for table `order_detail`
--
ALTER TABLE `order_detail`
  ADD PRIMARY KEY (`Order_ID`,`Product_ID`),
  ADD KEY `Product_ID` (`Product_ID`);

--
-- Indexes for table `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`Payment_ID`),
  ADD UNIQUE KEY `Order_ID` (`Order_ID`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`Product_ID`),
  ADD KEY `Category_ID` (`Category_ID`),
  ADD KEY `Supplier_ID` (`Supplier_ID`);

--
-- Indexes for table `supplier`
--
ALTER TABLE `supplier`
  ADD PRIMARY KEY (`Supplier_ID`),
  ADD UNIQUE KEY `Email` (`Email`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`User_ID`),
  ADD UNIQUE KEY `Username` (`Username`),
  ADD UNIQUE KEY `Email` (`Email`);

--
-- Indexes for table `warehouse`
--
ALTER TABLE `warehouse`
  ADD PRIMARY KEY (`Warehouse_ID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `User_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `inventory`
--
ALTER TABLE `inventory`
  ADD CONSTRAINT `inventory_ibfk_1` FOREIGN KEY (`Warehouse_ID`) REFERENCES `warehouse` (`Warehouse_ID`),
  ADD CONSTRAINT `inventory_ibfk_2` FOREIGN KEY (`Product_ID`) REFERENCES `product` (`Product_ID`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`Customer_ID`) REFERENCES `customer` (`Customer_ID`);

--
-- Constraints for table `order_detail`
--
ALTER TABLE `order_detail`
  ADD CONSTRAINT `order_detail_ibfk_1` FOREIGN KEY (`Order_ID`) REFERENCES `orders` (`Order_ID`),
  ADD CONSTRAINT `order_detail_ibfk_2` FOREIGN KEY (`Product_ID`) REFERENCES `product` (`Product_ID`);

--
-- Constraints for table `payment`
--
ALTER TABLE `payment`
  ADD CONSTRAINT `payment_ibfk_1` FOREIGN KEY (`Order_ID`) REFERENCES `orders` (`Order_ID`);

--
-- Constraints for table `product`
--
ALTER TABLE `product`
  ADD CONSTRAINT `product_ibfk_1` FOREIGN KEY (`Category_ID`) REFERENCES `category` (`Category_ID`),
  ADD CONSTRAINT `product_ibfk_2` FOREIGN KEY (`Supplier_ID`) REFERENCES `supplier` (`Supplier_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
