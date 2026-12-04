-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 04, 2026 at 05:28 PM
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
-- Database: `hospitaldb`
--

-- --------------------------------------------------------

--
-- Table structure for table `diagnosis`
--

CREATE TABLE `diagnosis` (
  `Diagnosis_ID` char(36) NOT NULL,
  `Patient_ID` char(36) NOT NULL,
  `Staff_ID` char(36) NOT NULL,
  `Diagnosis_Code_ID` char(36) NOT NULL,
  `Diagnosis_Procedures_ID` char(36) DEFAULT NULL,
  `Severity_Type_ID` char(36) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `diagnosis_procedures`
--

CREATE TABLE `diagnosis_procedures` (
  `Diagnosis_Procedures_ID` char(36) NOT NULL,
  `Diagnosis_ID` char(36) NOT NULL,
  `Staff_ID` char(36) NOT NULL,
  `Procedure_Name` varchar(100) NOT NULL,
  `Procedure_Due` datetime DEFAULT NULL,
  `Completed_Date` datetime DEFAULT NULL,
  `Status` varchar(20) NOT NULL DEFAULT 'Pending',
  `Description` varchar(1000) DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `medication_order`
--

CREATE TABLE `medication_order` (
  `Medication_ID` char(36) NOT NULL,
  `Product_ID` char(36) NOT NULL,
  `Order_ID` char(36) NOT NULL,
  `Staff_ID` char(36) NOT NULL,
  `Document_ID` char(36) DEFAULT NULL,
  `Medication` varchar(30) NOT NULL,
  `Prescription_Date` datetime NOT NULL,
  `Pharmacy_ID` char(36) NOT NULL,
  `Expiration_Date` datetime DEFAULT NULL,
  `Status` varchar(20) NOT NULL DEFAULT 'Pending',
  `Dosage_Instructions` varchar(500) NOT NULL,
  `Quantity_Dispensed` int(11) NOT NULL DEFAULT 0,
  `Days_Supply` int(11) NOT NULL,
  `Refills_Remaining` int(11) NOT NULL DEFAULT 0
) ;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `Order_ID` char(36) NOT NULL,
  `Priority` char(36) NOT NULL,
  `Consent_ID` char(36) NOT NULL,
  `Encounter_ID` char(36) NOT NULL,
  `Staff_ID` char(36) NOT NULL,
  `Order_Datetime` datetime NOT NULL,
  `Instructions` varchar(200) DEFAULT NULL,
  `Created_At` datetime NOT NULL DEFAULT current_timestamp(),
  `Updated_At` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pharmacy`
--

CREATE TABLE `pharmacy` (
  `Pharmacy_ID` char(36) NOT NULL,
  `Document_ID` char(36) DEFAULT NULL,
  `Prescription_ID` char(36) DEFAULT NULL,
  `Address` varchar(60) NOT NULL,
  `Company_Email` varchar(255) DEFAULT NULL,
  `Company_Phone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prescription`
--

CREATE TABLE `prescription` (
  `Prescription_ID` char(36) NOT NULL,
  `Consuming_Time_ID` char(36) NOT NULL,
  `Medication_Name` varchar(255) NOT NULL,
  `Dosage` varchar(100) NOT NULL,
  `Daily_Consumption` int(11) NOT NULL DEFAULT 1
) ;

-- --------------------------------------------------------

--
-- Table structure for table `prescription_consumption_time`
--

CREATE TABLE `prescription_consumption_time` (
  `Consuming_Time_ID` char(36) NOT NULL,
  `Consumation_Time_Name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `priority`
--

CREATE TABLE `priority` (
  `Priority_Status_ID` char(36) NOT NULL,
  `Priority_Type` varchar(20) NOT NULL,
  `Description` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `severity_type`
--

CREATE TABLE `severity_type` (
  `Severity_Type_ID` char(36) NOT NULL,
  `Severity_Type` varchar(20) NOT NULL,
  `Description` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `diagnosis`
--
ALTER TABLE `diagnosis`
  ADD PRIMARY KEY (`Diagnosis_ID`),
  ADD KEY `Severity_Type_ID` (`Severity_Type_ID`),
  ADD KEY `fk_diagnosis_procedure` (`Diagnosis_Procedures_ID`);

--
-- Indexes for table `diagnosis_procedures`
--
ALTER TABLE `diagnosis_procedures`
  ADD PRIMARY KEY (`Diagnosis_Procedures_ID`),
  ADD KEY `Diagnosis_ID` (`Diagnosis_ID`);

--
-- Indexes for table `medication_order`
--
ALTER TABLE `medication_order`
  ADD PRIMARY KEY (`Medication_ID`),
  ADD KEY `Order_ID` (`Order_ID`),
  ADD KEY `Pharmacy_ID` (`Pharmacy_ID`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`Order_ID`),
  ADD KEY `Priority` (`Priority`);

--
-- Indexes for table `pharmacy`
--
ALTER TABLE `pharmacy`
  ADD PRIMARY KEY (`Pharmacy_ID`),
  ADD KEY `Prescription_ID` (`Prescription_ID`);

--
-- Indexes for table `prescription`
--
ALTER TABLE `prescription`
  ADD PRIMARY KEY (`Prescription_ID`),
  ADD KEY `Consuming_Time_ID` (`Consuming_Time_ID`);

--
-- Indexes for table `prescription_consumption_time`
--
ALTER TABLE `prescription_consumption_time`
  ADD PRIMARY KEY (`Consuming_Time_ID`),
  ADD UNIQUE KEY `Consumation_Time_Name` (`Consumation_Time_Name`);

--
-- Indexes for table `priority`
--
ALTER TABLE `priority`
  ADD PRIMARY KEY (`Priority_Status_ID`),
  ADD UNIQUE KEY `Priority_Type` (`Priority_Type`);

--
-- Indexes for table `severity_type`
--
ALTER TABLE `severity_type`
  ADD PRIMARY KEY (`Severity_Type_ID`),
  ADD UNIQUE KEY `Severity_Type` (`Severity_Type`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `diagnosis`
--
ALTER TABLE `diagnosis`
  ADD CONSTRAINT `diagnosis_ibfk_1` FOREIGN KEY (`Severity_Type_ID`) REFERENCES `severity_type` (`Severity_Type_ID`),
  ADD CONSTRAINT `fk_diagnosis_procedure` FOREIGN KEY (`Diagnosis_Procedures_ID`) REFERENCES `diagnosis_procedures` (`Diagnosis_Procedures_ID`);

--
-- Constraints for table `diagnosis_procedures`
--
ALTER TABLE `diagnosis_procedures`
  ADD CONSTRAINT `diagnosis_procedures_ibfk_1` FOREIGN KEY (`Diagnosis_ID`) REFERENCES `diagnosis` (`Diagnosis_ID`);

--
-- Constraints for table `medication_order`
--
ALTER TABLE `medication_order`
  ADD CONSTRAINT `medication_order_ibfk_1` FOREIGN KEY (`Order_ID`) REFERENCES `orders` (`Order_ID`),
  ADD CONSTRAINT `medication_order_ibfk_2` FOREIGN KEY (`Pharmacy_ID`) REFERENCES `pharmacy` (`Pharmacy_ID`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`Priority`) REFERENCES `priority` (`Priority_Status_ID`);

--
-- Constraints for table `pharmacy`
--
ALTER TABLE `pharmacy`
  ADD CONSTRAINT `pharmacy_ibfk_1` FOREIGN KEY (`Prescription_ID`) REFERENCES `prescription` (`Prescription_ID`);

--
-- Constraints for table `prescription`
--
ALTER TABLE `prescription`
  ADD CONSTRAINT `prescription_ibfk_1` FOREIGN KEY (`Consuming_Time_ID`) REFERENCES `prescription_consumption_time` (`Consuming_Time_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
