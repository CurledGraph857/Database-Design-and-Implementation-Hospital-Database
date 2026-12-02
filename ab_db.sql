-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 02, 2026 at 04:41 AM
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
-- Database: `ab db`
--

-- --------------------------------------------------------

--
-- Table structure for table `alerts`
--

CREATE TABLE `alerts` (
  `Alert_ID` char(36) NOT NULL,
  `Communication_ID` char(36) NOT NULL,
  `Alert_message` varchar(500) NOT NULL,
  `Alert_Severe` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attending_staff`
--

CREATE TABLE `attending_staff` (
  `Attending_Staff_ID` char(36) NOT NULL,
  `Patient_ID` char(36) DEFAULT NULL,
  `Staff_ID` char(36) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attending_staff_date_time`
--

CREATE TABLE `attending_staff_date_time` (
  `Attending_Staff_ID` char(36) NOT NULL,
  `Attending_DateTime` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `communication`
--

CREATE TABLE `communication` (
  `Communication_ID` char(36) NOT NULL,
  `User_ID` char(36) NOT NULL,
  `Template` varchar(100) DEFAULT NULL,
  `Timestamp` datetime NOT NULL,
  `Delivery_status` tinyint(4) NOT NULL,
  `Message_ID` char(36) NOT NULL,
  `Message_contents` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `diagnoses_details`
--

CREATE TABLE `diagnoses_details` (
  `Diagnoses_ID` char(36) NOT NULL,
  `Patient_ID` char(36) DEFAULT NULL,
  `Condition_description` varchar(255) NOT NULL,
  `Staff_ID` char(36) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `emergency_contact_number`
--

CREATE TABLE `emergency_contact_number` (
  `Emergency_Contact_ID` char(36) NOT NULL,
  `Patient_ID` char(36) NOT NULL,
  `Phone_Number_ID` char(36) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `follow_up_test_chain`
--

CREATE TABLE `follow_up_test_chain` (
  `Test_chain_ID` char(36) NOT NULL,
  `Laboratory_test_info_ID` char(36) NOT NULL,
  `Laboratory_order_ID` char(36) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `laboratory_order`
--

CREATE TABLE `laboratory_order` (
  `Laboratory_order_ID` char(36) NOT NULL,
  `Order_ID` char(36) NOT NULL,
  `Department_ID` char(36) NOT NULL,
  `Test_chain_ID` char(36) NOT NULL,
  `Laboratory_test_info_ID` char(36) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `laboratory_test_info`
--

CREATE TABLE `laboratory_test_info` (
  `Laboratory_test_info_ID` char(36) NOT NULL,
  `Result` varchar(255) DEFAULT NULL,
  `Panels` varchar(255) DEFAULT NULL,
  `Collection` varchar(255) NOT NULL,
  `Test_catalogue` varchar(100) NOT NULL,
  `Units` varchar(50) DEFAULT NULL,
  `Reference_range` int(11) DEFAULT NULL,
  `Abnormal_flag` varchar(50) DEFAULT NULL,
  `Verification` varchar(50) DEFAULT NULL,
  `Staff_id` char(36) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `message`
--

CREATE TABLE `message` (
  `Message_ID` char(36) NOT NULL,
  `Message_contents` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `middlename`
--

CREATE TABLE `middlename` (
  `MiddleName_ID` char(36) NOT NULL,
  `User_ID` char(36) NOT NULL,
  `MiddleName` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `next_of_kin_info`
--

CREATE TABLE `next_of_kin_info` (
  `Next_Of_Kin_ID` char(36) NOT NULL,
  `Phone_Number_ID` char(36) NOT NULL,
  `Last_Name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `Notifications_ID` char(36) NOT NULL,
  `User_id` char(36) NOT NULL,
  `Communication_channel` varchar(50) NOT NULL,
  `Notification_message` varchar(1000) NOT NULL,
  `Template` varchar(100) DEFAULT NULL,
  `Timestamp` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `patient_case_info`
--

CREATE TABLE `patient_case_info` (
  `Case_ID` char(36) NOT NULL,
  `Condition_severe` tinyint(1) NOT NULL DEFAULT 0,
  `Attending_staff_list_ID` char(36) NOT NULL,
  `Case_open_date` datetime NOT NULL DEFAULT current_timestamp(),
  `Case_close_date` datetime DEFAULT NULL,
  `Symptom_ID` char(36) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `deleted_at` datetime DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `patient_medical_record`
--

CREATE TABLE `patient_medical_record` (
  `Patient_ID` char(36) NOT NULL,
  `MRN` varchar(50) DEFAULT NULL,
  `User_ID` char(36) NOT NULL,
  `Prescription_ID` char(36) DEFAULT NULL,
  `Case_ID` char(36) DEFAULT NULL,
  `User_contact_info_ID` char(36) DEFAULT NULL,
  `Patient_case_history_ID` char(36) DEFAULT NULL,
  `Diagnoses_ID` char(36) DEFAULT NULL,
  `Next_Of_Kin_ID` char(36) DEFAULT NULL,
  `Address` varchar(255) DEFAULT NULL,
  `Height` decimal(10,3) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `deleted_at` datetime DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `phone_number`
--

CREATE TABLE `phone_number` (
  `Phone_number_ID` char(36) NOT NULL,
  `User_ID` char(36) NOT NULL,
  `Phone_number` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `record_update_history`
--

CREATE TABLE `record_update_history` (
  `Record_Update_ID` char(36) NOT NULL,
  `Patient_ID` char(36) NOT NULL,
  `Record_Update_Action` varchar(255) NOT NULL,
  `Update_DateTime` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `staff_case_history`
--

CREATE TABLE `staff_case_history` (
  `Staff_ID` char(36) NOT NULL,
  `Case_Id` char(36) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `staff_master_record`
--

CREATE TABLE `staff_master_record` (
  `Staff_ID` char(36) NOT NULL,
  `User_ID` char(36) NOT NULL,
  `Department_ID` char(36) NOT NULL,
  `Schedule_ID` char(36) NOT NULL,
  `Staff_role` varchar(100) NOT NULL,
  `Office_number` int(11) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `staff_sensitive_info`
--

CREATE TABLE `staff_sensitive_info` (
  `Staff_ID` char(36) NOT NULL,
  `Address` varchar(255) NOT NULL,
  `Password_Hash` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `symptom_list`
--

CREATE TABLE `symptom_list` (
  `Symptom_ID` char(36) NOT NULL,
  `Symptom_Description` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_contact_info`
--

CREATE TABLE `user_contact_info` (
  `User_contact_info_ID` char(36) NOT NULL,
  `User_ID` char(36) NOT NULL,
  `Phone_number_ID` char(36) NOT NULL,
  `Email` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_details`
--

CREATE TABLE `user_details` (
  `User_ID` char(36) NOT NULL,
  `FirstName` varchar(100) NOT NULL,
  `MiddleName_ID` char(36) DEFAULT NULL,
  `Surname` varchar(100) NOT NULL,
  `Sex_ID` char(36) NOT NULL,
  `DOB` date NOT NULL,
  `Phone_Number_ID` char(36) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_sex`
--

CREATE TABLE `user_sex` (
  `Sex_ID` char(36) NOT NULL,
  `Sex_Type` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `weight_history`
--

CREATE TABLE `weight_history` (
  `Weight_History_ID` char(36) NOT NULL,
  `Patient_ID` char(36) NOT NULL,
  `Weight` int(11) NOT NULL,
  `Date` datetime NOT NULL DEFAULT current_timestamp()
) ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `alerts`
--
ALTER TABLE `alerts`
  ADD PRIMARY KEY (`Alert_ID`),
  ADD KEY `fk_alerts_comm` (`Communication_ID`);

--
-- Indexes for table `attending_staff`
--
ALTER TABLE `attending_staff`
  ADD PRIMARY KEY (`Attending_Staff_ID`),
  ADD KEY `fk_as_patient` (`Patient_ID`),
  ADD KEY `fk_as_staff` (`Staff_ID`);

--
-- Indexes for table `attending_staff_date_time`
--
ALTER TABLE `attending_staff_date_time`
  ADD PRIMARY KEY (`Attending_Staff_ID`,`Attending_DateTime`),
  ADD KEY `idx_attending_datetime` (`Attending_DateTime`);

--
-- Indexes for table `communication`
--
ALTER TABLE `communication`
  ADD PRIMARY KEY (`Communication_ID`),
  ADD KEY `idx_comm_timestamp` (`Timestamp`),
  ADD KEY `fk_comm_user` (`User_ID`),
  ADD KEY `fk_comm_message` (`Message_ID`);

--
-- Indexes for table `diagnoses_details`
--
ALTER TABLE `diagnoses_details`
  ADD PRIMARY KEY (`Diagnoses_ID`),
  ADD KEY `fk_dd_patient` (`Patient_ID`),
  ADD KEY `fk_dd_staff` (`Staff_ID`);

--
-- Indexes for table `emergency_contact_number`
--
ALTER TABLE `emergency_contact_number`
  ADD PRIMARY KEY (`Emergency_Contact_ID`,`Patient_ID`,`Phone_Number_ID`),
  ADD KEY `fk_ecn_patient` (`Patient_ID`),
  ADD KEY `fk_ecn_phone` (`Phone_Number_ID`);

--
-- Indexes for table `follow_up_test_chain`
--
ALTER TABLE `follow_up_test_chain`
  ADD PRIMARY KEY (`Test_chain_ID`,`Laboratory_test_info_ID`,`Laboratory_order_ID`),
  ADD KEY `fk_futc_testinfo` (`Laboratory_test_info_ID`),
  ADD KEY `fk_futc_laborder` (`Laboratory_order_ID`);

--
-- Indexes for table `laboratory_order`
--
ALTER TABLE `laboratory_order`
  ADD PRIMARY KEY (`Laboratory_order_ID`),
  ADD KEY `idx_laborder_order_id` (`Order_ID`),
  ADD KEY `fk_laborder_chain` (`Test_chain_ID`),
  ADD KEY `fk_laborder_testinfo` (`Laboratory_test_info_ID`);

--
-- Indexes for table `laboratory_test_info`
--
ALTER TABLE `laboratory_test_info`
  ADD PRIMARY KEY (`Laboratory_test_info_ID`),
  ADD KEY `idx_labtest_catalogue` (`Test_catalogue`),
  ADD KEY `fk_labtest_staff` (`Staff_id`);

--
-- Indexes for table `message`
--
ALTER TABLE `message`
  ADD PRIMARY KEY (`Message_ID`);

--
-- Indexes for table `middlename`
--
ALTER TABLE `middlename`
  ADD PRIMARY KEY (`MiddleName_ID`),
  ADD KEY `fk_middlename_user` (`User_ID`);

--
-- Indexes for table `next_of_kin_info`
--
ALTER TABLE `next_of_kin_info`
  ADD PRIMARY KEY (`Next_Of_Kin_ID`),
  ADD KEY `fk_nok_phone` (`Phone_Number_ID`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`Notifications_ID`),
  ADD KEY `idx_notif_timestamp` (`Timestamp`),
  ADD KEY `fk_notif_user` (`User_id`);

--
-- Indexes for table `patient_case_info`
--
ALTER TABLE `patient_case_info`
  ADD PRIMARY KEY (`Case_ID`),
  ADD KEY `idx_case_open_date` (`Case_open_date`),
  ADD KEY `idx_case_active` (`is_active`),
  ADD KEY `fk_case_attending_staff` (`Attending_staff_list_ID`),
  ADD KEY `fk_case_symptom` (`Symptom_ID`);

--
-- Indexes for table `patient_medical_record`
--
ALTER TABLE `patient_medical_record`
  ADD PRIMARY KEY (`Patient_ID`),
  ADD UNIQUE KEY `uq_patient_mrn` (`MRN`),
  ADD KEY `fk_pmr_user` (`User_ID`),
  ADD KEY `fk_pmr_case` (`Case_ID`),
  ADD KEY `fk_pmr_contact` (`User_contact_info_ID`),
  ADD KEY `fk_pmr_diagnoses` (`Diagnoses_ID`),
  ADD KEY `fk_pmr_nok` (`Next_Of_Kin_ID`);

--
-- Indexes for table `phone_number`
--
ALTER TABLE `phone_number`
  ADD PRIMARY KEY (`Phone_number_ID`),
  ADD KEY `fk_phonenumber_user` (`User_ID`);

--
-- Indexes for table `record_update_history`
--
ALTER TABLE `record_update_history`
  ADD PRIMARY KEY (`Record_Update_ID`),
  ADD KEY `fk_ruh_patient` (`Patient_ID`);

--
-- Indexes for table `staff_case_history`
--
ALTER TABLE `staff_case_history`
  ADD PRIMARY KEY (`Staff_ID`,`Case_Id`),
  ADD KEY `fk_sch_case` (`Case_Id`);

--
-- Indexes for table `staff_master_record`
--
ALTER TABLE `staff_master_record`
  ADD PRIMARY KEY (`Staff_ID`),
  ADD KEY `fk_staff_user` (`User_ID`);

--
-- Indexes for table `staff_sensitive_info`
--
ALTER TABLE `staff_sensitive_info`
  ADD PRIMARY KEY (`Staff_ID`);

--
-- Indexes for table `symptom_list`
--
ALTER TABLE `symptom_list`
  ADD PRIMARY KEY (`Symptom_ID`);

--
-- Indexes for table `user_contact_info`
--
ALTER TABLE `user_contact_info`
  ADD PRIMARY KEY (`User_contact_info_ID`),
  ADD KEY `idx_contact_email` (`Email`),
  ADD KEY `fk_usercontact_user` (`User_ID`),
  ADD KEY `fk_usercontact_phone` (`Phone_number_ID`);

--
-- Indexes for table `user_details`
--
ALTER TABLE `user_details`
  ADD PRIMARY KEY (`User_ID`),
  ADD KEY `idx_user_surname_dob` (`Surname`,`DOB`),
  ADD KEY `fk_user_details_middlename` (`MiddleName_ID`),
  ADD KEY `fk_user_details_sex` (`Sex_ID`),
  ADD KEY `fk_user_details_phone` (`Phone_Number_ID`);

--
-- Indexes for table `user_sex`
--
ALTER TABLE `user_sex`
  ADD PRIMARY KEY (`Sex_ID`);

--
-- Indexes for table `weight_history`
--
ALTER TABLE `weight_history`
  ADD PRIMARY KEY (`Weight_History_ID`),
  ADD KEY `fk_wh_patient` (`Patient_ID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `alerts`
--
ALTER TABLE `alerts`
  ADD CONSTRAINT `fk_alerts_comm` FOREIGN KEY (`Communication_ID`) REFERENCES `communication` (`Communication_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `attending_staff`
--
ALTER TABLE `attending_staff`
  ADD CONSTRAINT `fk_as_patient` FOREIGN KEY (`Patient_ID`) REFERENCES `patient_medical_record` (`Patient_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_as_staff` FOREIGN KEY (`Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `attending_staff_date_time`
--
ALTER TABLE `attending_staff_date_time`
  ADD CONSTRAINT `fk_asdt_attending_staff` FOREIGN KEY (`Attending_Staff_ID`) REFERENCES `attending_staff` (`Attending_Staff_ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `communication`
--
ALTER TABLE `communication`
  ADD CONSTRAINT `fk_comm_message` FOREIGN KEY (`Message_ID`) REFERENCES `message` (`Message_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_comm_user` FOREIGN KEY (`User_ID`) REFERENCES `user_details` (`User_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `diagnoses_details`
--
ALTER TABLE `diagnoses_details`
  ADD CONSTRAINT `fk_dd_patient` FOREIGN KEY (`Patient_ID`) REFERENCES `patient_medical_record` (`Patient_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_dd_staff` FOREIGN KEY (`Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `emergency_contact_number`
--
ALTER TABLE `emergency_contact_number`
  ADD CONSTRAINT `fk_ecn_patient` FOREIGN KEY (`Patient_ID`) REFERENCES `patient_medical_record` (`Patient_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_ecn_phone` FOREIGN KEY (`Phone_Number_ID`) REFERENCES `phone_number` (`Phone_number_ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `follow_up_test_chain`
--
ALTER TABLE `follow_up_test_chain`
  ADD CONSTRAINT `fk_futc_laborder` FOREIGN KEY (`Laboratory_order_ID`) REFERENCES `laboratory_order` (`Laboratory_order_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_futc_testinfo` FOREIGN KEY (`Laboratory_test_info_ID`) REFERENCES `laboratory_test_info` (`Laboratory_test_info_ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `laboratory_order`
--
ALTER TABLE `laboratory_order`
  ADD CONSTRAINT `fk_laborder_chain` FOREIGN KEY (`Test_chain_ID`) REFERENCES `follow_up_test_chain` (`Test_chain_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_laborder_testinfo` FOREIGN KEY (`Laboratory_test_info_ID`) REFERENCES `laboratory_test_info` (`Laboratory_test_info_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `laboratory_test_info`
--
ALTER TABLE `laboratory_test_info`
  ADD CONSTRAINT `fk_labtest_staff` FOREIGN KEY (`Staff_id`) REFERENCES `staff_master_record` (`Staff_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `middlename`
--
ALTER TABLE `middlename`
  ADD CONSTRAINT `fk_middlename_user` FOREIGN KEY (`User_ID`) REFERENCES `user_details` (`User_ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `next_of_kin_info`
--
ALTER TABLE `next_of_kin_info`
  ADD CONSTRAINT `fk_nok_phone` FOREIGN KEY (`Phone_Number_ID`) REFERENCES `phone_number` (`Phone_number_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `fk_notif_user` FOREIGN KEY (`User_id`) REFERENCES `user_details` (`User_ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `patient_case_info`
--
ALTER TABLE `patient_case_info`
  ADD CONSTRAINT `fk_case_attending_staff` FOREIGN KEY (`Attending_staff_list_ID`) REFERENCES `attending_staff` (`Attending_Staff_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_case_symptom` FOREIGN KEY (`Symptom_ID`) REFERENCES `symptom_list` (`Symptom_ID`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `patient_medical_record`
--
ALTER TABLE `patient_medical_record`
  ADD CONSTRAINT `fk_pmr_case` FOREIGN KEY (`Case_ID`) REFERENCES `patient_case_info` (`Case_ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pmr_contact` FOREIGN KEY (`User_contact_info_ID`) REFERENCES `user_contact_info` (`User_contact_info_ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pmr_diagnoses` FOREIGN KEY (`Diagnoses_ID`) REFERENCES `diagnoses_details` (`Diagnoses_ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pmr_nok` FOREIGN KEY (`Next_Of_Kin_ID`) REFERENCES `next_of_kin_info` (`Next_Of_Kin_ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pmr_user` FOREIGN KEY (`User_ID`) REFERENCES `user_details` (`User_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `phone_number`
--
ALTER TABLE `phone_number`
  ADD CONSTRAINT `fk_phonenumber_user` FOREIGN KEY (`User_ID`) REFERENCES `user_details` (`User_ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `record_update_history`
--
ALTER TABLE `record_update_history`
  ADD CONSTRAINT `fk_ruh_patient` FOREIGN KEY (`Patient_ID`) REFERENCES `patient_medical_record` (`Patient_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `staff_case_history`
--
ALTER TABLE `staff_case_history`
  ADD CONSTRAINT `fk_sch_case` FOREIGN KEY (`Case_Id`) REFERENCES `patient_case_info` (`Case_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_sch_staff` FOREIGN KEY (`Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `staff_master_record`
--
ALTER TABLE `staff_master_record`
  ADD CONSTRAINT `fk_staff_user` FOREIGN KEY (`User_ID`) REFERENCES `user_details` (`User_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `staff_sensitive_info`
--
ALTER TABLE `staff_sensitive_info`
  ADD CONSTRAINT `fk_ssi_staff` FOREIGN KEY (`Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `user_contact_info`
--
ALTER TABLE `user_contact_info`
  ADD CONSTRAINT `fk_usercontact_phone` FOREIGN KEY (`Phone_number_ID`) REFERENCES `phone_number` (`Phone_number_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_usercontact_user` FOREIGN KEY (`User_ID`) REFERENCES `user_details` (`User_ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `user_details`
--
ALTER TABLE `user_details`
  ADD CONSTRAINT `fk_user_details_middlename` FOREIGN KEY (`MiddleName_ID`) REFERENCES `middlename` (`MiddleName_ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_user_details_phone` FOREIGN KEY (`Phone_Number_ID`) REFERENCES `phone_number` (`Phone_number_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_user_details_sex` FOREIGN KEY (`Sex_ID`) REFERENCES `user_sex` (`Sex_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `weight_history`
--
ALTER TABLE `weight_history`
  ADD CONSTRAINT `fk_wh_patient` FOREIGN KEY (`Patient_ID`) REFERENCES `patient_medical_record` (`Patient_ID`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
