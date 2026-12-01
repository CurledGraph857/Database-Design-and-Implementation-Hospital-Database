-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 01, 2026 at 05:31 PM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `hospital-database-dd&!`
--

-- --------------------------------------------------------

--
-- Table structure for table `amount_due`
--

CREATE TABLE `amount_due` (
  `Amount_Due_ID` uuid NOT NULL DEFAULT uuid(),
  `Invoice_ID` uuid NOT NULL,
  `Amount_Due` decimal(12,2) NOT NULL,
  `Amount_Due_DateTime` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attribute_update`
--

CREATE TABLE `attribute_update` (
  `Attribute_Update_ID` uuid NOT NULL DEFAULT uuid(),
  `Audit_Update_ID` uuid NOT NULL,
  `Attribute_Name` varchar(50) NOT NULL,
  `Old_Attribute_Value` varchar(2000) DEFAULT NULL,
  `New_Attribute_Value` varchar(2000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `audit_db_update`
--

CREATE TABLE `audit_db_update` (
  `Audit_Update_ID` uuid NOT NULL DEFAULT uuid(),
  `Audit_ID` uuid NOT NULL,
  `Table_Name` varchar(50) NOT NULL,
  `Record_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `audit_log`
--

CREATE TABLE `audit_log` (
  `Audit_ID` uuid NOT NULL DEFAULT uuid(),
  `User_ID` uuid DEFAULT NULL,
  `Action_Type_ID` uuid NOT NULL,
  `Audit_DateTime` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `audit_type`
--

CREATE TABLE `audit_type` (
  `Action_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `Action_Type` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `billing_details`
--

CREATE TABLE `billing_details` (
  `Billing_ID` uuid NOT NULL DEFAULT uuid(),
  `User_ID` uuid NOT NULL,
  `Billing_Address` varchar(250) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `card_details`
--

CREATE TABLE `card_details` (
  `Card_ID` uuid NOT NULL DEFAULT uuid(),
  `Billing_ID` uuid NOT NULL,
  `Payment_Token` varchar(250) NOT NULL,
  `Last_4_Digits` char(4) NOT NULL,
  `Sort_Code` char(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `consent`
--

CREATE TABLE `consent` (
  `Consent_ID` uuid NOT NULL DEFAULT uuid(),
  `Patient_ID` uuid NOT NULL,
  `Consent_Type_ID` uuid NOT NULL,
  `Consent_DateTime` datetime NOT NULL DEFAULT current_timestamp(),
  `Consent_Withdrawal_DateTime` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `consent_type`
--

CREATE TABLE `consent_type` (
  `Consent_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `Consent_Name` varchar(25) NOT NULL,
  `Consent_Description` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `documents`
--

CREATE TABLE `documents` (
  `Document_ID` uuid NOT NULL DEFAULT uuid(),
  `File_Storage_ID` uuid NOT NULL,
  `Document_Name` varchar(250) NOT NULL,
  `Document_Description` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `file_storage`
--

CREATE TABLE `file_storage` (
  `File_Storage_ID` uuid NOT NULL DEFAULT uuid(),
  `User_ID` uuid DEFAULT NULL,
  `File_Type` varchar(10) NOT NULL,
  `File_Size` bigint(10) UNSIGNED NOT NULL,
  `Storage_Key` varchar(1000) NOT NULL,
  `Created_At_DateTime` datetime NOT NULL DEFAULT current_timestamp(),
  `Update_DateTime` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `insurance`
--

CREATE TABLE `insurance` (
  `Insurance_ID` uuid NOT NULL DEFAULT uuid(),
  `Billing_ID` uuid NOT NULL,
  `Insurance_Company_ID` uuid NOT NULL,
  `Insurance_Coverage_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `insurance_claim`
--

CREATE TABLE `insurance_claim` (
  `Invoice_Item_ID` uuid NOT NULL,
  `Insurance_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `insurance_company`
--

CREATE TABLE `insurance_company` (
  `Insurance_Company_ID` uuid NOT NULL DEFAULT uuid(),
  `Insurance_Company_Name` varchar(150) NOT NULL,
  `Insurance_Company_PhoneNo` char(16) NOT NULL,
  `Insurance_Company_Address` varchar(250) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `insurance_coverage`
--

CREATE TABLE `insurance_coverage` (
  `Insurance_Coverage_ID` uuid NOT NULL DEFAULT uuid(),
  `Coverage_Name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `inventory`
--

CREATE TABLE `inventory` (
  `Inventory_ID` uuid NOT NULL DEFAULT uuid(),
  `Facility_ID` uuid NOT NULL,
  `Product_ID` uuid NOT NULL,
  `Item_Quantity` int(10) UNSIGNED NOT NULL,
  `Exporation_Date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoice`
--

CREATE TABLE `invoice` (
  `Invoice_ID` uuid NOT NULL DEFAULT uuid(),
  `Staff_ID` uuid NOT NULL,
  `Billing_ID` uuid NOT NULL,
  `Facility_ID` uuid NOT NULL,
  `Invoice_Status_ID` uuid NOT NULL,
  `Invoice_Description` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoice_attachment`
--

CREATE TABLE `invoice_attachment` (
  `Document_ID` uuid NOT NULL,
  `Invoice_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoice_item`
--

CREATE TABLE `invoice_item` (
  `Invoice_Item_ID` uuid NOT NULL DEFAULT uuid(),
  `Invoice_ID` uuid NOT NULL,
  `Invoice_Item_Total` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoice_status`
--

CREATE TABLE `invoice_status` (
  `Invoice_Status_ID` uuid NOT NULL DEFAULT uuid(),
  `Invoice_Status` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_invoice`
--

CREATE TABLE `order_invoice` (
  `Invoice_Item_ID` uuid NOT NULL,
  `Order_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `privacy_preference`
--

CREATE TABLE `privacy_preference` (
  `Privacy_ID` uuid NOT NULL DEFAULT uuid(),
  `User_ID` uuid NOT NULL,
  `Privacy_Preference_Type_ID` uuid NOT NULL,
  `Updated_At_DateTime` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `privacy_preference_type`
--

CREATE TABLE `privacy_preference_type` (
  `Privacy_Preference_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `Privacy_Preference_Type` varchar(25) NOT NULL,
  `Preference Description` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `procurement`
--

CREATE TABLE `procurement` (
  `Invoice_Item_ID` uuid NOT NULL,
  `Supplier_Product_ID` uuid NOT NULL,
  `Procurement_Status_ID` uuid NOT NULL,
  `Purchase_Quantity` int(10) UNSIGNED NOT NULL,
  `Expected_Delivery_DateTime` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `procurement_status_type`
--

CREATE TABLE `procurement_status_type` (
  `Procurement_Status_ID` uuid NOT NULL DEFAULT uuid(),
  `Procurement_Status_Type` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `Product_ID` uuid NOT NULL DEFAULT uuid(),
  `Storage_Type_ID` uuid NOT NULL,
  `Product_Name` varchar(150) NOT NULL,
  `Product_Details` varchar(1000) NOT NULL,
  `Storage_Conditions` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `storage_type`
--

CREATE TABLE `storage_type` (
  `Storage_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `Storage_Type` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `supplier`
--

CREATE TABLE `supplier` (
  `Supplier_ID` uuid NOT NULL DEFAULT uuid(),
  `Card_ID` uuid DEFAULT NULL,
  `Supplier_Name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `supplier_product`
--

CREATE TABLE `supplier_product` (
  `Supplier_Product_ID` uuid NOT NULL DEFAULT uuid(),
  `Supplier_ID` uuid NOT NULL,
  `Product_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `amount_due`
--
ALTER TABLE `amount_due`
  ADD PRIMARY KEY (`Amount_Due_ID`),
  ADD KEY `Invoice_ID` (`Invoice_ID`);

--
-- Indexes for table `attribute_update`
--
ALTER TABLE `attribute_update`
  ADD PRIMARY KEY (`Attribute_Update_ID`),
  ADD KEY `Audit_Update_ID` (`Audit_Update_ID`);

--
-- Indexes for table `audit_db_update`
--
ALTER TABLE `audit_db_update`
  ADD PRIMARY KEY (`Audit_Update_ID`),
  ADD KEY `Audit_ID` (`Audit_ID`);

--
-- Indexes for table `audit_log`
--
ALTER TABLE `audit_log`
  ADD PRIMARY KEY (`Audit_ID`),
  ADD KEY `User_ID` (`User_ID`),
  ADD KEY `Action_Type_ID` (`Action_Type_ID`);

--
-- Indexes for table `audit_type`
--
ALTER TABLE `audit_type`
  ADD PRIMARY KEY (`Action_Type_ID`);

--
-- Indexes for table `billing_details`
--
ALTER TABLE `billing_details`
  ADD PRIMARY KEY (`Billing_ID`),
  ADD KEY `User_ID` (`User_ID`);

--
-- Indexes for table `card_details`
--
ALTER TABLE `card_details`
  ADD PRIMARY KEY (`Card_ID`),
  ADD KEY `Billing_ID` (`Billing_ID`);

--
-- Indexes for table `consent`
--
ALTER TABLE `consent`
  ADD PRIMARY KEY (`Consent_ID`),
  ADD KEY `Patient_ID` (`Patient_ID`),
  ADD KEY `Consent_Type_ID` (`Consent_Type_ID`);

--
-- Indexes for table `consent_type`
--
ALTER TABLE `consent_type`
  ADD PRIMARY KEY (`Consent_Type_ID`);

--
-- Indexes for table `documents`
--
ALTER TABLE `documents`
  ADD PRIMARY KEY (`Document_ID`),
  ADD KEY `File_Storage_ID` (`File_Storage_ID`);

--
-- Indexes for table `file_storage`
--
ALTER TABLE `file_storage`
  ADD PRIMARY KEY (`File_Storage_ID`),
  ADD KEY `User_ID` (`User_ID`);

--
-- Indexes for table `insurance`
--
ALTER TABLE `insurance`
  ADD PRIMARY KEY (`Insurance_ID`),
  ADD KEY `Billing_ID` (`Billing_ID`),
  ADD KEY `Insurance_Company_ID` (`Insurance_Company_ID`),
  ADD KEY `Insurance_Coverage_ID` (`Insurance_Coverage_ID`);

--
-- Indexes for table `insurance_claim`
--
ALTER TABLE `insurance_claim`
  ADD KEY `Invoice_Item_ID` (`Invoice_Item_ID`,`Insurance_ID`),
  ADD KEY `Connect Insurance_Claim to Insurance` (`Insurance_ID`);

--
-- Indexes for table `insurance_company`
--
ALTER TABLE `insurance_company`
  ADD PRIMARY KEY (`Insurance_Company_ID`);

--
-- Indexes for table `insurance_coverage`
--
ALTER TABLE `insurance_coverage`
  ADD PRIMARY KEY (`Insurance_Coverage_ID`);

--
-- Indexes for table `inventory`
--
ALTER TABLE `inventory`
  ADD PRIMARY KEY (`Inventory_ID`),
  ADD KEY `Facility_ID` (`Facility_ID`),
  ADD KEY `Product_ID` (`Product_ID`);

--
-- Indexes for table `invoice`
--
ALTER TABLE `invoice`
  ADD PRIMARY KEY (`Invoice_ID`),
  ADD KEY `Staff_ID` (`Staff_ID`),
  ADD KEY `Billing_ID` (`Billing_ID`),
  ADD KEY `Facility_ID` (`Facility_ID`),
  ADD KEY `Invoice_Status_ID` (`Invoice_Status_ID`);

--
-- Indexes for table `invoice_attachment`
--
ALTER TABLE `invoice_attachment`
  ADD KEY `Document_ID` (`Document_ID`,`Invoice_ID`),
  ADD KEY `Connect Invoice_Attachment to Invoice` (`Invoice_ID`);

--
-- Indexes for table `invoice_item`
--
ALTER TABLE `invoice_item`
  ADD PRIMARY KEY (`Invoice_Item_ID`),
  ADD KEY `Invoice_ID` (`Invoice_ID`);

--
-- Indexes for table `invoice_status`
--
ALTER TABLE `invoice_status`
  ADD PRIMARY KEY (`Invoice_Status_ID`);

--
-- Indexes for table `order_invoice`
--
ALTER TABLE `order_invoice`
  ADD KEY `Invoice_Item_ID` (`Invoice_Item_ID`,`Order_ID`);

--
-- Indexes for table `privacy_preference`
--
ALTER TABLE `privacy_preference`
  ADD PRIMARY KEY (`Privacy_ID`),
  ADD KEY `User_ID` (`User_ID`),
  ADD KEY `Privacy_Preference_Type_ID` (`Privacy_Preference_Type_ID`);

--
-- Indexes for table `privacy_preference_type`
--
ALTER TABLE `privacy_preference_type`
  ADD PRIMARY KEY (`Privacy_Preference_Type_ID`);

--
-- Indexes for table `procurement`
--
ALTER TABLE `procurement`
  ADD PRIMARY KEY (`Invoice_Item_ID`),
  ADD KEY `Supplier_Product_ID` (`Supplier_Product_ID`),
  ADD KEY `Procurement_Status_ID` (`Procurement_Status_ID`);

--
-- Indexes for table `procurement_status_type`
--
ALTER TABLE `procurement_status_type`
  ADD PRIMARY KEY (`Procurement_Status_ID`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`Product_ID`),
  ADD KEY `Storage_ID` (`Storage_Type_ID`);

--
-- Indexes for table `storage_type`
--
ALTER TABLE `storage_type`
  ADD PRIMARY KEY (`Storage_Type_ID`);

--
-- Indexes for table `supplier`
--
ALTER TABLE `supplier`
  ADD PRIMARY KEY (`Supplier_ID`),
  ADD KEY `Card_ID` (`Card_ID`);

--
-- Indexes for table `supplier_product`
--
ALTER TABLE `supplier_product`
  ADD PRIMARY KEY (`Supplier_Product_ID`),
  ADD KEY `Supplier_ID` (`Supplier_ID`),
  ADD KEY `Product_ID` (`Product_ID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `amount_due`
--
ALTER TABLE `amount_due`
  ADD CONSTRAINT `Connect Amount_Due to Invoice` FOREIGN KEY (`Invoice_ID`) REFERENCES `invoice` (`Invoice_ID`) ON DELETE CASCADE;

--
-- Constraints for table `attribute_update`
--
ALTER TABLE `attribute_update`
  ADD CONSTRAINT `Connect Attribute_Update to Audit_DB_Update` FOREIGN KEY (`Audit_Update_ID`) REFERENCES `audit_db_update` (`Audit_Update_ID`) ON DELETE CASCADE;

--
-- Constraints for table `audit_db_update`
--
ALTER TABLE `audit_db_update`
  ADD CONSTRAINT `Connect Audit_DB_Update to Audit_Log` FOREIGN KEY (`Audit_ID`) REFERENCES `audit_log` (`Audit_ID`) ON DELETE CASCADE;

--
-- Constraints for table `audit_log`
--
ALTER TABLE `audit_log`
  ADD CONSTRAINT `Connect Audit_Log to Audit_Type` FOREIGN KEY (`Action_Type_ID`) REFERENCES `audit_type` (`Action_Type_ID`);

--
-- Constraints for table `card_details`
--
ALTER TABLE `card_details`
  ADD CONSTRAINT `Connect Card_Details to Billing_Details` FOREIGN KEY (`Billing_ID`) REFERENCES `billing_details` (`Billing_ID`) ON DELETE CASCADE;

--
-- Constraints for table `consent`
--
ALTER TABLE `consent`
  ADD CONSTRAINT `Connect Consent to Consent_Type` FOREIGN KEY (`Consent_Type_ID`) REFERENCES `consent_type` (`Consent_Type_ID`);

--
-- Constraints for table `documents`
--
ALTER TABLE `documents`
  ADD CONSTRAINT `Connect Documents to File_Storage` FOREIGN KEY (`File_Storage_ID`) REFERENCES `file_storage` (`File_Storage_ID`) ON DELETE CASCADE;

--
-- Constraints for table `insurance`
--
ALTER TABLE `insurance`
  ADD CONSTRAINT `Connect Insurance to Billing_Details` FOREIGN KEY (`Billing_ID`) REFERENCES `billing_details` (`Billing_ID`) ON DELETE CASCADE,
  ADD CONSTRAINT `Connect Insurance to Insurance_Company` FOREIGN KEY (`Insurance_Company_ID`) REFERENCES `insurance_company` (`Insurance_Company_ID`),
  ADD CONSTRAINT `Connect Insurance to Insurance_Coverage` FOREIGN KEY (`Insurance_Coverage_ID`) REFERENCES `insurance_coverage` (`Insurance_Coverage_ID`) ON DELETE CASCADE;

--
-- Constraints for table `insurance_claim`
--
ALTER TABLE `insurance_claim`
  ADD CONSTRAINT `Connect Insurance_Claim to Insurance` FOREIGN KEY (`Insurance_ID`) REFERENCES `insurance` (`Insurance_ID`) ON DELETE CASCADE,
  ADD CONSTRAINT `Connect Insurance_Claim to Invoice_Item` FOREIGN KEY (`Invoice_Item_ID`) REFERENCES `invoice_item` (`Invoice_Item_ID`) ON DELETE CASCADE;

--
-- Constraints for table `inventory`
--
ALTER TABLE `inventory`
  ADD CONSTRAINT `Connect Inventory to Product` FOREIGN KEY (`Product_ID`) REFERENCES `product` (`Product_ID`);

--
-- Constraints for table `invoice`
--
ALTER TABLE `invoice`
  ADD CONSTRAINT `Connect Invoice to Billing_Details ` FOREIGN KEY (`Billing_ID`) REFERENCES `billing_details` (`Billing_ID`),
  ADD CONSTRAINT `Connect Invoice to Invoice_Status` FOREIGN KEY (`Invoice_Status_ID`) REFERENCES `invoice_status` (`Invoice_Status_ID`);

--
-- Constraints for table `invoice_attachment`
--
ALTER TABLE `invoice_attachment`
  ADD CONSTRAINT `Connect Invoice_Attachment to Documents` FOREIGN KEY (`Document_ID`) REFERENCES `documents` (`Document_ID`) ON DELETE CASCADE,
  ADD CONSTRAINT `Connect Invoice_Attachment to Invoice` FOREIGN KEY (`Invoice_ID`) REFERENCES `invoice` (`Invoice_ID`) ON DELETE CASCADE;

--
-- Constraints for table `invoice_item`
--
ALTER TABLE `invoice_item`
  ADD CONSTRAINT `Connect Invoice_Item to Invoice` FOREIGN KEY (`Invoice_ID`) REFERENCES `invoice` (`Invoice_ID`) ON DELETE CASCADE;

--
-- Constraints for table `order_invoice`
--
ALTER TABLE `order_invoice`
  ADD CONSTRAINT `Connect Order_Invoice to Invoice_Item` FOREIGN KEY (`Invoice_Item_ID`) REFERENCES `invoice_item` (`Invoice_Item_ID`) ON DELETE CASCADE;

--
-- Constraints for table `privacy_preference`
--
ALTER TABLE `privacy_preference`
  ADD CONSTRAINT `Connect Privacy_Preference to Privacy_Preference_Type` FOREIGN KEY (`Privacy_Preference_Type_ID`) REFERENCES `privacy_preference_type` (`Privacy_Preference_Type_ID`) ON DELETE CASCADE;

--
-- Constraints for table `procurement`
--
ALTER TABLE `procurement`
  ADD CONSTRAINT `Connect Procurement to Invoice_Item` FOREIGN KEY (`Invoice_Item_ID`) REFERENCES `invoice_item` (`Invoice_Item_ID`),
  ADD CONSTRAINT `Connect Procurement to Procurement_Status_Type` FOREIGN KEY (`Procurement_Status_ID`) REFERENCES `procurement_status_type` (`Procurement_Status_ID`),
  ADD CONSTRAINT `Connect Procurement to Supplier_Product` FOREIGN KEY (`Supplier_Product_ID`) REFERENCES `supplier_product` (`Supplier_Product_ID`);

--
-- Constraints for table `product`
--
ALTER TABLE `product`
  ADD CONSTRAINT `Connect Product to Storage_Type` FOREIGN KEY (`Storage_Type_ID`) REFERENCES `storage_type` (`Storage_Type_ID`);

--
-- Constraints for table `supplier`
--
ALTER TABLE `supplier`
  ADD CONSTRAINT `Connect Supplier to Card_Details` FOREIGN KEY (`Card_ID`) REFERENCES `card_details` (`Card_ID`) ON DELETE SET NULL;

--
-- Constraints for table `supplier_product`
--
ALTER TABLE `supplier_product`
  ADD CONSTRAINT `Connect Supplier_Product to Product` FOREIGN KEY (`Product_ID`) REFERENCES `product` (`Product_ID`) ON DELETE CASCADE,
  ADD CONSTRAINT `Connect Supplier_Product to Supplier` FOREIGN KEY (`Supplier_ID`) REFERENCES `supplier` (`Supplier_ID`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
