-- Consolidated hospital database: four-export merge.
-- Import into a new empty MariaDB 10.11+ database.

-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 06, 2026 at 04:23 PM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.3.36

SET FOREIGN_KEY_CHECKS=0;
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `database with data`
--

-- --------------------------------------------------------

--
-- Table structure for table `admission`
--

CREATE TABLE `admission` (
  `Admission_ID` uuid NOT NULL DEFAULT uuid(),
  `Bed_ID` uuid NOT NULL,
  `Order_ID` uuid DEFAULT NULL,
  `Admission_Type_ID` uuid NOT NULL,
  `Admission_DateTime` datetime NOT NULL DEFAULT current_timestamp(),
  `Discharge_DateTime` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admission`
--

INSERT INTO `admission` (`Admission_ID`, `Bed_ID`, `Order_ID`, `Admission_Type_ID`, `Admission_DateTime`, `Discharge_DateTime`) VALUES
('38632887-2be8-5ccd-b352-0a320dbdd31e', 'f008965f-6811-5482-bb4b-b1d9f1a8f612', NULL, '09b85c0a-ee5a-11f1-967a-5811223facac', '2026-10-22 16:08:54', NULL),
('068b4569-d222-56a3-9192-0d406e004cd3', '615f5fd4-d62e-51ae-82de-43bf363e8d3f', NULL, '09b85c0a-ee5a-11f1-967a-5811223facac', '2026-10-29 16:08:54', NULL),
('2c99009f-a50f-5a91-bda3-27727213b0a9', 'de588907-54af-5f50-87d2-88559124faea', NULL, '09b85c0a-ee5a-11f1-967a-5811223facac', '2026-11-26 16:08:54', NULL),
('edd397bd-4e7e-59dc-beef-3c5fd4787adb', 'e0929563-3c6e-5439-96f5-07ab3fddb95d', NULL, '09b85c0a-ee5a-11f1-967a-5811223facac', '2026-11-12 16:08:54', NULL),
('f840b36d-d4f1-5dfe-931d-54a409b95940', '79bba8e5-047c-519d-b6e1-1f5a394ac0e3', NULL, '09b85c0a-ee5a-11f1-967a-5811223facac', '2026-11-05 16:08:54', NULL),
('77777777-7777-4777-8777-777777777001', '11111111-1111-4111-8111-111111111913', NULL, '09b85c0a-ee5a-11f1-967a-5811223facac', '2026-12-03 16:08:54', NULL),
('80c6bf50-d0f9-5d96-9a88-7e302ab6da2d', '1878688c-db50-5f0a-8564-e47cedc9a263', NULL, '09b85c0a-ee5a-11f1-967a-5811223facac', '2026-11-19 16:08:54', NULL),
('f3c466ae-4743-568a-855b-cdebcb75a8fe', 'e2f856c2-10b2-5ed6-b261-70fb75b5c038', NULL, '09b85c0a-ee5a-11f1-967a-5811223facac', '2026-10-08 16:08:54', NULL),
('c2efbdb3-375c-57f8-a8d6-ec3eb3c448cd', 'ba1eb04b-9d3e-5470-8398-9e12c1aa4d83', NULL, '09b85c0a-ee5a-11f1-967a-5811223facac', '2026-10-15 16:08:54', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `admission_type`
--

CREATE TABLE `admission_type` (
  `Admission_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `Admission_Type` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admission_type`
--

INSERT INTO `admission_type` (`Admission_Type_ID`, `Admission_Type`) VALUES
('09b86a05-ee5a-11f1-967a-5811223facac', 'Day Case'),
('09b86578-ee5a-11f1-967a-5811223facac', 'Elective'),
('09b85c0a-ee5a-11f1-967a-5811223facac', 'Emergency'),
('09b866e4-ee5a-11f1-967a-5811223facac', 'Maternity'),
('09b8697f-ee5a-11f1-967a-5811223facac', 'Transfer');

-- --------------------------------------------------------

--
-- Table structure for table `alerts`
--

CREATE TABLE `alerts` (
  `Alert_ID` uuid NOT NULL,
  `Communication_ID` uuid NOT NULL,
  `Alert_message` varchar(500) NOT NULL,
  `Alert_Severe` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `alerts`
--

INSERT INTO `alerts` (`Alert_ID`, `Communication_ID`, `Alert_message`, `Alert_Severe`) VALUES
('77c04123-bfac-5285-9cef-180030c70d8c', '7756e277-48da-5895-aed9-e6f3687b92ff', 'Urgent surgical theatre escalation: Acute appendicitis admission', 1),
('084311a3-46b2-5c99-8b04-1fb71efc24a9', '98d65bc9-1e17-5de8-a23e-613879030a1a', 'Urgent surgical theatre escalation: Acute appendicitis admission', 1),
('8805bc0a-7d2d-5a8c-bf30-31e3a23fd7d9', 'da953fc2-9091-57e9-8b70-7e6d53f94085', 'Urgent surgical theatre escalation: Acute appendicitis admission', 1),
('12b82eea-ec5b-5424-a56c-3b989ec1b2bb', 'f59ece82-8627-58b4-8c5b-aa4e0a9e35b4', 'Urgent surgical theatre escalation: Acute appendicitis admission', 1),
('435ba812-1e24-536d-af08-6f46893e778c', 'a815714a-9489-5865-bcc0-9bb384aa7fa1', 'Urgent surgical theatre escalation: Acute appendicitis admission', 1),
('db20c744-143d-573e-96e3-8834286885b7', 'd757f63e-335b-5f97-95a5-17623ac76c2d', 'Urgent surgical theatre escalation: Acute appendicitis admission', 1),
('3646f0bf-efb4-5184-8c56-993363f10d96', 'b3dca450-bd91-5e21-93e2-e631eb82c8ff', 'Urgent surgical theatre escalation: Acute appendicitis admission', 1),
('a1a1a1a1-a1a1-4a1a-8a1a-a1a1a1a1a081', 'a1a1a1a1-a1a1-4a1a-8a1a-a1a1a1a1a061', 'Urgent surgical theatre escalation: Acute appendicitis admission', 1),
('eebc0071-8ad4-5d3a-a503-bf8ea3f68955', 'e23fa288-0714-5156-8648-af6ec4418148', 'Urgent surgical theatre escalation: Acute appendicitis admission', 1);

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

--
-- Dumping data for table `amount_due`
--

INSERT INTO `amount_due` (`Amount_Due_ID`, `Invoice_ID`, `Amount_Due`, `Amount_Due_DateTime`) VALUES
('5ae2d0d2-94c4-5ebc-8956-3fc8358fd8c9', '27e112f9-a729-5944-a6a1-d00566ea0afc', 170.00, '2026-10-09 16:08:56'),
('994e718f-e70f-5a5c-81ed-41cd8d1a35a8', 'fac9aad1-4490-5555-a267-ffe1b8ef1b30', 300.00, '2026-10-23 16:08:56'),
('f8c6550d-aa2a-5ceb-ad66-56a1de5d4e95', '483d2f88-660e-5c46-9d23-d5db6447b0a9', 140.00, '2026-10-30 16:08:56'),
('b5600a38-a2da-50af-b623-6cf44ad2d6f0', 'bcbf1d11-1da1-5443-9aa9-d9dd11c8bcd4', 240.00, '2026-11-13 16:08:56'),
('5891c41f-90ce-5b21-aec7-6d2c06a53357', 'aac08c85-6ddf-5c4a-ab94-241c7c9c6668', 0.00, '2026-11-27 16:08:56'),
('e6c6b0c8-9b41-5293-bb47-a713a569ce7c', '94ffc323-b7ba-5045-a901-1dde0d5da1e4', 0.00, '2026-10-16 16:08:56'),
('5303e940-2d55-5c8c-b85b-bd4c74583314', '6ac4cfb4-cb32-5deb-b730-4652d817e7ad', 110.00, '2026-11-20 16:08:56'),
('53b04bc5-e49a-5e85-b134-cace727c3870', 'e54e52e7-8881-5a0c-8cf7-1303c7a1c36c', 0.00, '2026-11-06 16:08:56'),
('efefefef-efef-4efe-8efe-efefefefef31', 'efefefef-efef-4efe-8efe-efefefefef21', 240.00, '2026-12-04 16:08:56');

-- --------------------------------------------------------

--
-- Table structure for table `anaesthesia_type`
--

CREATE TABLE `anaesthesia_type` (
  `Anaesthesia_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `Anaesthesia_Type` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `anaesthesia_type`
--

INSERT INTO `anaesthesia_type` (`Anaesthesia_Type_ID`, `Anaesthesia_Type`) VALUES
('44444444-4444-4444-8444-444444444501', 'General Anaesthesia'),
('44444444-4444-4444-8444-444444444502', 'Local Anaesthesia');

-- --------------------------------------------------------

--
-- Table structure for table `appointment`
--

CREATE TABLE `appointment` (
  `Appointment_ID` uuid NOT NULL DEFAULT uuid(),
  `Patient_ID` uuid NOT NULL,
  `Staff_ID` uuid NOT NULL,
  `Clinic_ID` uuid NOT NULL,
  `Referral_ID` uuid DEFAULT NULL,
  `Scheduled_Start_DateTime` datetime NOT NULL,
  `Scheduled_End_DateTime` datetime NOT NULL,
  `Appointment_Type_ID` uuid NOT NULL,
  `Appointment_Reason` text DEFAULT NULL,
  `Appointment_Status_ID` uuid NOT NULL,
  `Appointment_Priority_ID` uuid NOT NULL,
  `Created_DateTime` datetime NOT NULL DEFAULT current_timestamp(),
  `Updated_DateTime` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointment`
--

INSERT INTO `appointment` (`Appointment_ID`, `Patient_ID`, `Staff_ID`, `Clinic_ID`, `Referral_ID`, `Scheduled_Start_DateTime`, `Scheduled_End_DateTime`, `Appointment_Type_ID`, `Appointment_Reason`, `Appointment_Status_ID`, `Appointment_Priority_ID`, `Created_DateTime`, `Updated_DateTime`) VALUES
('4bc8f1ed-681d-55ec-8f0f-0628ede9b146', 'daae12cf-2a33-5259-9970-12c46e1773a1', '3ff9a113-ca51-516f-9b43-6223e3201005', '22222222-2222-4222-8222-222222222101', NULL, '2026-12-04 15:00:00', '2026-12-04 15:30:00', '22222222-2222-4222-8222-222222222202', 'Post-angiogram ECG follow-up', '22222222-2222-4222-8222-222222222301', '22222222-2222-4222-8222-222222222401', '2026-12-01 09:00:00', '2026-12-01 09:00:00'),
('86c242c4-bff8-5dc5-a53e-1876a9229b91', 'bff1f94b-3d9f-5bae-a802-cba74a710594', '54a1ebfc-149a-57fe-b365-162094f2bf7b', '22222222-2222-4222-8222-222222222101', NULL, '2026-11-20 09:30:00', '2026-11-20 10:00:00', '22222222-2222-4222-8222-222222222201', 'Exertional chest pain referred by GP', '22222222-2222-4222-8222-222222222303', '22222222-2222-4222-8222-222222222402', '2026-11-20 16:08:53', '2026-11-20 16:08:53'),
('0e8a2031-02ef-5cb6-98f8-1887eff3d0fc', 'e6b9b3e4-421e-5d08-8dc9-79d9ee718c72', '3f90805f-0c6b-5461-a5eb-a8719fc4df7f', '22222222-2222-4222-8222-222222222101', NULL, '2026-10-12 14:00:00', '2026-10-12 14:30:00', '22222222-2222-4222-8222-222222222201', 'Pre-operative cardiac clearance', '22222222-2222-4222-8222-222222222304', '22222222-2222-4222-8222-222222222401', '2026-10-09 16:08:53', '2026-10-09 16:08:54'),
('22222222-2222-4222-8222-222222222601', '99999999-9999-4999-8999-999999999401', '88888888-8888-4888-8888-888888888001', '22222222-2222-4222-8222-222222222101', NULL, '2026-12-04 09:30:00', '2026-12-04 10:00:00', '22222222-2222-4222-8222-222222222201', 'Exertional chest pain referred by GP', '22222222-2222-4222-8222-222222222303', '22222222-2222-4222-8222-222222222402', '2026-12-04 16:08:53', '2026-12-04 16:08:53'),
('22222222-2222-4222-8222-222222222602', '99999999-9999-4999-8999-999999999401', '88888888-8888-4888-8888-888888888001', '22222222-2222-4222-8222-222222222101', NULL, '2026-12-04 11:00:00', '2026-12-04 11:30:00', '22222222-2222-4222-8222-222222222202', 'Post-angiogram ECG follow-up', '22222222-2222-4222-8222-222222222301', '22222222-2222-4222-8222-222222222401', '2026-12-04 16:08:53', '2026-12-04 16:08:53'),
('22222222-2222-4222-8222-222222222603', '99999999-9999-4999-8999-999999999402', '88888888-8888-4888-8888-888888888001', '22222222-2222-4222-8222-222222222101', NULL, '2026-12-07 14:00:00', '2026-12-07 14:30:00', '22222222-2222-4222-8222-222222222201', 'Pre-operative cardiac clearance', '22222222-2222-4222-8222-222222222304', '22222222-2222-4222-8222-222222222401', '2026-12-04 16:08:53', '2026-12-04 16:08:54'),
('9a15a17d-7af6-5358-976d-23f6290936d7', 'af49eb84-9b42-5bc6-9f87-620df8ced562', '1f5f4520-2859-5adc-b901-95d11afd062f', '22222222-2222-4222-8222-222222222101', NULL, '2026-11-13 11:00:00', '2026-11-13 11:30:00', '22222222-2222-4222-8222-222222222202', 'Post-angiogram ECG follow-up', '22222222-2222-4222-8222-222222222301', '22222222-2222-4222-8222-222222222401', '2026-11-13 16:08:53', '2026-11-13 16:08:53'),
('bb2dd16b-fcf6-5ca2-b6a1-3b0bee76f259', '1c1c7255-8bdb-5586-a35a-ace50ff952e2', '51c8a694-844a-5139-ab7a-759de0d60f83', '22222222-2222-4222-8222-222222222101', NULL, '2026-12-04 13:00:00', '2026-12-04 13:30:00', '22222222-2222-4222-8222-222222222202', 'Post-angiogram ECG follow-up', '22222222-2222-4222-8222-222222222301', '22222222-2222-4222-8222-222222222401', '2026-12-01 09:00:00', '2026-12-01 09:00:00'),
('7c71d381-48c4-51cb-b9b0-41eac836228e', 'f1277ac9-fabf-5dd1-b912-f736e28de2d9', '0de551c5-542b-5e52-8406-4aa74ae5ef76', '22222222-2222-4222-8222-222222222101', NULL, '2026-11-27 11:00:00', '2026-11-27 11:30:00', '22222222-2222-4222-8222-222222222202', 'Post-angiogram ECG follow-up', '22222222-2222-4222-8222-222222222301', '22222222-2222-4222-8222-222222222401', '2026-11-27 16:08:53', '2026-11-27 16:08:53'),
('da701c0d-8d4e-5a41-9510-45b970ede909', '8ac939fc-7096-52c5-8deb-e339cb55e764', '51c8a694-844a-5139-ab7a-759de0d60f83', '22222222-2222-4222-8222-222222222101', NULL, '2026-11-02 14:00:00', '2026-11-02 14:30:00', '22222222-2222-4222-8222-222222222201', 'Pre-operative cardiac clearance', '22222222-2222-4222-8222-222222222304', '22222222-2222-4222-8222-222222222401', '2026-10-30 16:08:53', '2026-10-30 16:08:54'),
('0d8ee0c5-08d3-5bd5-b3ec-4a4a4b6df16c', 'bff1f94b-3d9f-5bae-a802-cba74a710594', '54a1ebfc-149a-57fe-b365-162094f2bf7b', '22222222-2222-4222-8222-222222222101', NULL, '2026-12-04 10:00:00', '2026-12-04 10:30:00', '22222222-2222-4222-8222-222222222202', 'Post-angiogram ECG follow-up', '22222222-2222-4222-8222-222222222301', '22222222-2222-4222-8222-222222222401', '2026-12-01 09:00:00', '2026-12-01 09:00:00'),
('743021be-92bd-569a-80ab-4dbd6649037a', 'de37636d-7a37-5a7a-83af-5ecfd97d164d', '7055f698-1bd4-5a6f-a1f2-ca4a370749f7', '22222222-2222-4222-8222-222222222101', NULL, '2026-10-23 11:00:00', '2026-10-23 11:30:00', '22222222-2222-4222-8222-222222222202', 'Post-angiogram ECG follow-up', '22222222-2222-4222-8222-222222222301', '22222222-2222-4222-8222-222222222401', '2026-10-23 16:08:53', '2026-10-23 16:08:53'),
('3f5b76b3-f5be-58c9-8c54-5e9a2fc09115', 'de37636d-7a37-5a7a-83af-5ecfd97d164d', '7055f698-1bd4-5a6f-a1f2-ca4a370749f7', '22222222-2222-4222-8222-222222222101', NULL, '2026-10-23 09:30:00', '2026-10-23 10:00:00', '22222222-2222-4222-8222-222222222201', 'Exertional chest pain referred by GP', '22222222-2222-4222-8222-222222222303', '22222222-2222-4222-8222-222222222402', '2026-10-23 16:08:53', '2026-10-23 16:08:53'),
('3be4a464-0de6-591a-b3d9-77e53bf5d018', 'f1277ac9-fabf-5dd1-b912-f736e28de2d9', '0de551c5-542b-5e52-8406-4aa74ae5ef76', '22222222-2222-4222-8222-222222222101', NULL, '2026-11-27 09:30:00', '2026-11-27 10:00:00', '22222222-2222-4222-8222-222222222201', 'Exertional chest pain referred by GP', '22222222-2222-4222-8222-222222222303', '22222222-2222-4222-8222-222222222402', '2026-11-27 16:08:53', '2026-11-27 16:08:53'),
('06d0b6e5-7bfa-5e0f-8369-7db81dc1b777', 'af49eb84-9b42-5bc6-9f87-620df8ced562', '1f5f4520-2859-5adc-b901-95d11afd062f', '22222222-2222-4222-8222-222222222101', NULL, '2026-12-04 11:00:00', '2026-12-04 11:30:00', '22222222-2222-4222-8222-222222222202', 'Post-angiogram ECG follow-up', '22222222-2222-4222-8222-222222222301', '22222222-2222-4222-8222-222222222401', '2026-12-01 09:00:00', '2026-12-01 09:00:00'),
('02f0007a-f1f2-5f1d-b1c9-85dfa1b629ae', 'f1277ac9-fabf-5dd1-b912-f736e28de2d9', '0de551c5-542b-5e52-8406-4aa74ae5ef76', '22222222-2222-4222-8222-222222222101', NULL, '2026-12-04 09:00:00', '2026-12-04 09:30:00', '22222222-2222-4222-8222-222222222202', 'Post-angiogram ECG follow-up', '22222222-2222-4222-8222-222222222301', '22222222-2222-4222-8222-222222222401', '2026-12-01 09:00:00', '2026-12-01 09:00:00'),
('88429d7d-222a-52e3-b0b9-8bfb980fab05', '62ba5fa4-ff5a-5ec2-ad49-5222403c815b', '2dfc4226-afb1-507c-8912-52999078bd43', '22222222-2222-4222-8222-222222222101', NULL, '2026-11-09 14:00:00', '2026-11-09 14:30:00', '22222222-2222-4222-8222-222222222201', 'Pre-operative cardiac clearance', '22222222-2222-4222-8222-222222222304', '22222222-2222-4222-8222-222222222401', '2026-11-06 16:08:53', '2026-11-06 16:08:54'),
('eb9a2738-f7ff-56e3-b377-9052b3ac7f88', '977e7af8-8696-5a49-adc7-a50733f48e91', '1f5f4520-2859-5adc-b901-95d11afd062f', '22222222-2222-4222-8222-222222222101', NULL, '2026-11-16 14:00:00', '2026-11-16 14:30:00', '22222222-2222-4222-8222-222222222201', 'Pre-operative cardiac clearance', '22222222-2222-4222-8222-222222222304', '22222222-2222-4222-8222-222222222401', '2026-11-13 16:08:53', '2026-11-13 16:08:54'),
('2afc9c4c-45e5-564a-9c70-9f4e992df331', 'fcedc819-97f9-5aa5-843a-adfe3be4cd55', '7055f698-1bd4-5a6f-a1f2-ca4a370749f7', '22222222-2222-4222-8222-222222222101', NULL, '2026-10-26 14:00:00', '2026-10-26 14:30:00', '22222222-2222-4222-8222-222222222201', 'Pre-operative cardiac clearance', '22222222-2222-4222-8222-222222222304', '22222222-2222-4222-8222-222222222401', '2026-10-23 16:08:53', '2026-10-23 16:08:54'),
('d8546b32-2c79-5009-8bd5-ae8742fc0f01', '568c9f9a-4f52-584f-be0f-760e370e2209', '3f90805f-0c6b-5461-a5eb-a8719fc4df7f', '22222222-2222-4222-8222-222222222101', NULL, '2026-10-09 11:00:00', '2026-10-09 11:30:00', '22222222-2222-4222-8222-222222222202', 'Post-angiogram ECG follow-up', '22222222-2222-4222-8222-222222222301', '22222222-2222-4222-8222-222222222401', '2026-10-09 16:08:53', '2026-10-09 16:08:53'),
('03261383-31df-5aba-bec4-aeeb4956aae9', 'daae12cf-2a33-5259-9970-12c46e1773a1', '3ff9a113-ca51-516f-9b43-6223e3201005', '22222222-2222-4222-8222-222222222101', NULL, '2026-10-16 11:00:00', '2026-10-16 11:30:00', '22222222-2222-4222-8222-222222222202', 'Post-angiogram ECG follow-up', '22222222-2222-4222-8222-222222222301', '22222222-2222-4222-8222-222222222401', '2026-10-16 16:08:53', '2026-10-16 16:08:53'),
('b2e0c5e6-17cd-56b1-a3e4-afb7bbaf53bb', 'c6d9b49e-ca63-58f4-a8a4-2df886a873a7', '54a1ebfc-149a-57fe-b365-162094f2bf7b', '22222222-2222-4222-8222-222222222101', NULL, '2026-11-23 14:00:00', '2026-11-23 14:30:00', '22222222-2222-4222-8222-222222222201', 'Pre-operative cardiac clearance', '22222222-2222-4222-8222-222222222304', '22222222-2222-4222-8222-222222222401', '2026-11-20 16:08:53', '2026-11-20 16:08:54'),
('26bd840d-090d-5fec-8058-b3406ccb0dfa', '8e0c099f-fa3f-59d1-b61b-5c5c9bc85c81', '2dfc4226-afb1-507c-8912-52999078bd43', '22222222-2222-4222-8222-222222222101', NULL, '2026-12-04 12:00:00', '2026-12-04 12:30:00', '22222222-2222-4222-8222-222222222202', 'Post-angiogram ECG follow-up', '22222222-2222-4222-8222-222222222301', '22222222-2222-4222-8222-222222222401', '2026-12-01 09:00:00', '2026-12-01 09:00:00'),
('a27bda6a-1a4b-5872-a4ea-b4d53900c438', 'daae12cf-2a33-5259-9970-12c46e1773a1', '3ff9a113-ca51-516f-9b43-6223e3201005', '22222222-2222-4222-8222-222222222101', NULL, '2026-10-16 09:30:00', '2026-10-16 10:00:00', '22222222-2222-4222-8222-222222222201', 'Exertional chest pain referred by GP', '22222222-2222-4222-8222-222222222303', '22222222-2222-4222-8222-222222222402', '2026-10-16 16:08:53', '2026-10-16 16:08:53'),
('68010708-ed9a-5d97-b6af-b58dbddc34ae', '0b3fae67-b299-571c-ad79-4250bc07deeb', '3ff9a113-ca51-516f-9b43-6223e3201005', '22222222-2222-4222-8222-222222222101', NULL, '2026-10-19 14:00:00', '2026-10-19 14:30:00', '22222222-2222-4222-8222-222222222201', 'Pre-operative cardiac clearance', '22222222-2222-4222-8222-222222222304', '22222222-2222-4222-8222-222222222401', '2026-10-16 16:08:53', '2026-10-16 16:08:54'),
('f2b62f69-b3ac-59ff-9b44-b8901c1b8b01', '8e0c099f-fa3f-59d1-b61b-5c5c9bc85c81', '2dfc4226-afb1-507c-8912-52999078bd43', '22222222-2222-4222-8222-222222222101', NULL, '2026-11-06 11:00:00', '2026-11-06 11:30:00', '22222222-2222-4222-8222-222222222202', 'Post-angiogram ECG follow-up', '22222222-2222-4222-8222-222222222301', '22222222-2222-4222-8222-222222222401', '2026-11-06 16:08:53', '2026-11-06 16:08:53'),
('5912a6a0-3b43-5ba3-ada7-bc237471599f', 'bff1f94b-3d9f-5bae-a802-cba74a710594', '54a1ebfc-149a-57fe-b365-162094f2bf7b', '22222222-2222-4222-8222-222222222101', NULL, '2026-11-20 11:00:00', '2026-11-20 11:30:00', '22222222-2222-4222-8222-222222222202', 'Post-angiogram ECG follow-up', '22222222-2222-4222-8222-222222222301', '22222222-2222-4222-8222-222222222401', '2026-11-20 16:08:53', '2026-11-20 16:08:53'),
('ff764a3d-a51a-5175-b5d4-c22cef33cb97', '568c9f9a-4f52-584f-be0f-760e370e2209', '3f90805f-0c6b-5461-a5eb-a8719fc4df7f', '22222222-2222-4222-8222-222222222101', NULL, '2026-12-04 16:00:00', '2026-12-04 16:30:00', '22222222-2222-4222-8222-222222222202', 'Post-angiogram ECG follow-up', '22222222-2222-4222-8222-222222222301', '22222222-2222-4222-8222-222222222401', '2026-12-01 09:00:00', '2026-12-01 09:00:00'),
('920425df-b959-5355-a543-e29348d7ce4d', '568c9f9a-4f52-584f-be0f-760e370e2209', '3f90805f-0c6b-5461-a5eb-a8719fc4df7f', '22222222-2222-4222-8222-222222222101', NULL, '2026-10-09 09:30:00', '2026-10-09 10:00:00', '22222222-2222-4222-8222-222222222201', 'Exertional chest pain referred by GP', '22222222-2222-4222-8222-222222222303', '22222222-2222-4222-8222-222222222402', '2026-10-09 16:08:53', '2026-10-09 16:08:53'),
('a56e638d-eaa4-5b47-8da7-e36de1b63937', '8e0c099f-fa3f-59d1-b61b-5c5c9bc85c81', '2dfc4226-afb1-507c-8912-52999078bd43', '22222222-2222-4222-8222-222222222101', NULL, '2026-11-06 09:30:00', '2026-11-06 10:00:00', '22222222-2222-4222-8222-222222222201', 'Exertional chest pain referred by GP', '22222222-2222-4222-8222-222222222303', '22222222-2222-4222-8222-222222222402', '2026-11-06 16:08:53', '2026-11-06 16:08:53'),
('79fcfbf7-b9a3-5823-aab8-ed5801b1d57f', 'bd3efb86-84e1-5871-a991-6b19e51aeefb', '0de551c5-542b-5e52-8406-4aa74ae5ef76', '22222222-2222-4222-8222-222222222101', NULL, '2026-11-30 14:00:00', '2026-11-30 14:30:00', '22222222-2222-4222-8222-222222222201', 'Pre-operative cardiac clearance', '22222222-2222-4222-8222-222222222304', '22222222-2222-4222-8222-222222222401', '2026-11-27 16:08:53', '2026-11-27 16:08:54'),
('ce9bb87b-e557-563a-bdc5-f645db0bca6c', '1c1c7255-8bdb-5586-a35a-ace50ff952e2', '51c8a694-844a-5139-ab7a-759de0d60f83', '22222222-2222-4222-8222-222222222101', NULL, '2026-10-30 09:30:00', '2026-10-30 10:00:00', '22222222-2222-4222-8222-222222222201', 'Exertional chest pain referred by GP', '22222222-2222-4222-8222-222222222303', '22222222-2222-4222-8222-222222222402', '2026-10-30 16:08:53', '2026-10-30 16:08:53'),
('8013be81-d416-5c7a-a1a5-f7418f941f42', '1c1c7255-8bdb-5586-a35a-ace50ff952e2', '51c8a694-844a-5139-ab7a-759de0d60f83', '22222222-2222-4222-8222-222222222101', NULL, '2026-10-30 11:00:00', '2026-10-30 11:30:00', '22222222-2222-4222-8222-222222222202', 'Post-angiogram ECG follow-up', '22222222-2222-4222-8222-222222222301', '22222222-2222-4222-8222-222222222401', '2026-10-30 16:08:53', '2026-10-30 16:08:53'),
('7994d9ff-09ba-5057-9dc4-fa61a0ef5f1f', 'de37636d-7a37-5a7a-83af-5ecfd97d164d', '7055f698-1bd4-5a6f-a1f2-ca4a370749f7', '22222222-2222-4222-8222-222222222101', NULL, '2026-12-04 14:00:00', '2026-12-04 14:30:00', '22222222-2222-4222-8222-222222222202', 'Post-angiogram ECG follow-up', '22222222-2222-4222-8222-222222222301', '22222222-2222-4222-8222-222222222401', '2026-12-01 09:00:00', '2026-12-01 09:00:00'),
('f22ea036-d08e-5b7f-a750-fda3de6a3093', 'af49eb84-9b42-5bc6-9f87-620df8ced562', '1f5f4520-2859-5adc-b901-95d11afd062f', '22222222-2222-4222-8222-222222222101', NULL, '2026-11-13 09:30:00', '2026-11-13 10:00:00', '22222222-2222-4222-8222-222222222201', 'Exertional chest pain referred by GP', '22222222-2222-4222-8222-222222222303', '22222222-2222-4222-8222-222222222402', '2026-11-13 16:08:53', '2026-11-13 16:08:53');

-- --------------------------------------------------------

--
-- Table structure for table `appointment_priority`
--

CREATE TABLE `appointment_priority` (
  `Appointment_Priority_ID` uuid NOT NULL DEFAULT uuid(),
  `Appointment_Priority` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointment_priority`
--

INSERT INTO `appointment_priority` (`Appointment_Priority_ID`, `Appointment_Priority`) VALUES
('22222222-2222-4222-8222-222222222401', 'Routine'),
('22222222-2222-4222-8222-222222222402', 'Urgent');

-- --------------------------------------------------------

--
-- Table structure for table `appointment_status`
--

CREATE TABLE `appointment_status` (
  `Appointment_Status_ID` uuid NOT NULL DEFAULT uuid(),
  `Appointment_Status` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointment_status`
--

INSERT INTO `appointment_status` (`Appointment_Status_ID`, `Appointment_Status`) VALUES
('22222222-2222-4222-8222-222222222301', 'Booked'),
('22222222-2222-4222-8222-222222222304', 'Cancelled'),
('22222222-2222-4222-8222-222222222302', 'Checked-In'),
('22222222-2222-4222-8222-222222222303', 'Completed'),
('538d9895-43ee-5e48-beb2-3fe7d1dc8a3c', 'No-Show');

-- --------------------------------------------------------

--
-- Table structure for table `appointment_type`
--

CREATE TABLE `appointment_type` (
  `Appointment_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `Appointment_Type` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointment_type`
--

INSERT INTO `appointment_type` (`Appointment_Type_ID`, `Appointment_Type`) VALUES
('22222222-2222-4222-8222-222222222202', 'Follow-Up Review'),
('22222222-2222-4222-8222-222222222201', 'New Consultation');

-- --------------------------------------------------------

--
-- Table structure for table `arrival_mode`
--

CREATE TABLE `arrival_mode` (
  `Arrival_Mode_ID` uuid NOT NULL DEFAULT uuid(),
  `Arrival_Mode_Name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `arrival_mode`
--

INSERT INTO `arrival_mode` (`Arrival_Mode_ID`, `Arrival_Mode_Name`) VALUES
('09a77218-ee5a-11f1-967a-5811223facac', 'Ambulance'),
('b1b1b1b1-b1b1-4b1b-8b1b-b1b1b1b1b021', 'Emergency Ambulance'),
('09a7aaf7-ee5a-11f1-967a-5811223facac', 'Helicopter'),
('09a7adfd-ee5a-11f1-967a-5811223facac', 'Hospital Transfer'),
('09a7a627-ee5a-11f1-967a-5811223facac', 'Police Escort'),
('09a77dc9-ee5a-11f1-967a-5811223facac', 'Walk-in');

-- --------------------------------------------------------

--
-- Table structure for table `attending_staff`
--

CREATE TABLE `attending_staff` (
  `Attending_Staff_ID` uuid NOT NULL,
  `Patient_ID` uuid DEFAULT NULL,
  `Staff_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `attending_staff`
--

INSERT INTO `attending_staff` (`Attending_Staff_ID`, `Patient_ID`, `Staff_ID`) VALUES
('ead3e849-802f-5bf0-ad62-03249a512797', NULL, '3ff9a113-ca51-516f-9b43-6223e3201005'),
('2cf07551-491f-5dc8-a41e-48e309ab782e', NULL, '51c8a694-844a-5139-ab7a-759de0d60f83'),
('fea0b9fd-71c3-5f37-98d5-5ec22c219cdd', NULL, '2dfc4226-afb1-507c-8912-52999078bd43'),
('04cdbf83-f9ac-5fdb-80a5-6e6668fbdae6', NULL, '3f90805f-0c6b-5461-a5eb-a8719fc4df7f'),
('716bc70e-23fc-5eeb-9081-8e1ffa9d873c', NULL, '0de551c5-542b-5e52-8406-4aa74ae5ef76'),
('a1a1a1a1-a1a1-4a1a-8a1a-a1a1a1a1a031', NULL, '88888888-8888-4888-8888-888888888001'),
('9f4ef941-42c5-5eaa-901e-bca7293a5efd', NULL, '7055f698-1bd4-5a6f-a1f2-ca4a370749f7'),
('ccc18353-11d7-5d08-a12b-eff501985cff', NULL, '1f5f4520-2859-5adc-b901-95d11afd062f'),
('b2c6c406-b0fe-5a9a-8a3a-fd893c2fa348', NULL, '54a1ebfc-149a-57fe-b365-162094f2bf7b');

-- --------------------------------------------------------

--
-- Table structure for table `attending_staff_datetime`
--

CREATE TABLE `attending_staff_datetime` (
  `Attending_Staff_ID` uuid NOT NULL,
  `Attending_DateTime` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `attending_staff_datetime`
--

INSERT INTO `attending_staff_datetime` (`Attending_Staff_ID`, `Attending_DateTime`) VALUES
('ead3e849-802f-5bf0-ad62-03249a512797', '2026-10-16 09:32:00'),
('2cf07551-491f-5dc8-a41e-48e309ab782e', '2026-10-30 09:32:00'),
('fea0b9fd-71c3-5f37-98d5-5ec22c219cdd', '2026-11-06 09:32:00'),
('04cdbf83-f9ac-5fdb-80a5-6e6668fbdae6', '2026-10-09 09:32:00'),
('716bc70e-23fc-5eeb-9081-8e1ffa9d873c', '2026-11-27 09:32:00'),
('a1a1a1a1-a1a1-4a1a-8a1a-a1a1a1a1a031', '2026-12-04 09:32:00'),
('9f4ef941-42c5-5eaa-901e-bca7293a5efd', '2026-10-23 09:32:00'),
('ccc18353-11d7-5d08-a12b-eff501985cff', '2026-11-13 09:32:00'),
('b2c6c406-b0fe-5a9a-8a3a-fd893c2fa348', '2026-11-20 09:32:00');

-- --------------------------------------------------------

--
-- Table structure for table `attribute_update`
--

CREATE TABLE `attribute_update` (
  `Attribute_Update_ID` uuid NOT NULL DEFAULT uuid(),
  `Audit_Update_ID` uuid NOT NULL,
  `Attribute_Name` varchar(50) NOT NULL,
  `Old_Attribute_Value` text DEFAULT NULL,
  `New_Attribute_Value` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attribute_update`
--

INSERT INTO `attribute_update` (`Attribute_Update_ID`, `Audit_Update_ID`, `Attribute_Name`, `Old_Attribute_Value`, `New_Attribute_Value`) VALUES
('0328d584-2ae3-59db-8bad-02a2f05b3986', 'af20f677-459c-5f5d-bc2d-f352306abefe', 'Diagnosis_Notes', 'Initial chest pain assessment', 'Working diagnosis of stable angina pending angiogram'),
('4f6a6533-262e-54fd-9b8f-106e3ed64e14', '4905e488-9f01-5c6c-b4c4-8816e7945e70', 'Diagnosis_Notes', 'Initial chest pain assessment', 'Working diagnosis of stable angina pending angiogram'),
('9fdb6169-bed5-51da-945d-212b81d16025', '64e0ca2c-4601-54d1-ac73-d40b8ceb8b79', 'Diagnosis_Notes', 'Initial chest pain assessment', 'Working diagnosis of stable angina pending angiogram'),
('8146b344-8db4-5b77-b0dd-76f2109aae4b', 'eaec99d3-8949-5b1c-a4ac-98768823d8d2', 'Diagnosis_Notes', 'Initial chest pain assessment', 'Working diagnosis of stable angina pending angiogram'),
('055e0de8-0d7c-54a1-b9f2-9f2cdd852353', '3c8036d3-551b-5592-a69f-7105da62a990', 'Diagnosis_Notes', 'Initial chest pain assessment', 'Working diagnosis of stable angina pending angiogram'),
('4466d747-9bbb-547a-9586-adaac607b435', '7aff582f-dde9-5230-83b3-3a6dc5f6464e', 'Diagnosis_Notes', 'Initial chest pain assessment', 'Working diagnosis of stable angina pending angiogram'),
('187e09bc-237f-57bf-8a57-be90882c04ac', '46ac6277-1218-5512-84c1-0407f52c63d9', 'Diagnosis_Notes', 'Initial chest pain assessment', 'Working diagnosis of stable angina pending angiogram'),
('f1f1f1f1-f1f1-4f1f-8f1f-f1f1f1f1f131', 'f1f1f1f1-f1f1-4f1f-8f1f-f1f1f1f1f121', 'Diagnosis_Notes', 'Initial chest pain assessment', 'Working diagnosis of stable angina pending angiogram'),
('3f44b15f-ac98-552f-87e7-fb6e0bf52d74', '0092d935-f62e-5896-bc0a-69fa43ff35f4', 'Diagnosis_Notes', 'Initial chest pain assessment', 'Working diagnosis of stable angina pending angiogram');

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

--
-- Dumping data for table `audit_db_update`
--

INSERT INTO `audit_db_update` (`Audit_Update_ID`, `Audit_ID`, `Table_Name`, `Record_ID`) VALUES
('f6c21bfe-1056-5cf0-90a7-03debf691fed', 'b431d353-f058-560d-88ec-c7599c788ac4', 'encounter_diagnosis', 'c2144095-22d7-52d6-bec2-14016188b4b5'),
('46ac6277-1218-5512-84c1-0407f52c63d9', 'e7f95ac8-fae7-55da-8fa5-7eee9d2b2f04', 'encounter_diagnosis', 'b21ac77d-2280-594b-96d0-6fee65e19fa8'),
('182fc606-90f2-5514-8fbb-1fb84e6c525a', '458693f5-6047-5031-a3f6-d75a27967408', 'encounter_diagnosis', 'b21ac77d-2280-594b-96d0-6fee65e19fa8'),
('33765310-db1d-50fc-b65e-2e0b536bacb2', '4bcc61ed-0fa4-5ff5-9b29-de397a28db57', 'encounter_diagnosis', '96b8ca03-2860-5daa-9370-10238a028554'),
('7aff582f-dde9-5230-83b3-3a6dc5f6464e', '18dc5cc9-0ba2-5ac7-a02e-20bd792e6ef6', 'encounter_diagnosis', 'ca830654-158f-53ac-a3e5-53c2e53adfdc'),
('3a6cfb9e-9495-5374-b788-4e4680bf1a63', '92445be0-50fc-5ca8-b0ab-04eebf5af514', 'encounter_diagnosis', '7e770937-a8e1-5d71-9542-7824a863c07e'),
('f2b67e4d-82e7-53d9-902f-6558ce22ed82', '19f73a3b-c7df-5d42-af01-154db351cba9', 'encounter_diagnosis', 'c0403d30-70c9-597f-a541-fa991487d7a9'),
('0092d935-f62e-5896-bc0a-69fa43ff35f4', 'f860e9f6-abf4-5551-bcdb-b414cea519f0', 'encounter_diagnosis', '8a28dd06-d34c-5d1c-8f83-2579dc973866'),
('88dc0840-2697-52ad-a14b-6c2186b26896', '26080596-cfc7-5688-afed-b9a4dd94ec68', 'encounter_diagnosis', 'ca830654-158f-53ac-a3e5-53c2e53adfdc'),
('3c8036d3-551b-5592-a69f-7105da62a990', 'f218ce77-8c96-5405-9a88-6f6946101690', 'encounter_diagnosis', 'c0403d30-70c9-597f-a541-fa991487d7a9'),
('4905e488-9f01-5c6c-b4c4-8816e7945e70', 'd51f3caa-516d-5579-9dff-5d085e6e9861', 'encounter_diagnosis', '7e770937-a8e1-5d71-9542-7824a863c07e'),
('b2cf410b-2460-500c-9935-8cc60a79f70d', '19c829a9-1e40-50f6-be61-2be306265a9b', 'encounter_diagnosis', '8a28dd06-d34c-5d1c-8f83-2579dc973866'),
('eaec99d3-8949-5b1c-a4ac-98768823d8d2', 'fd4749b9-42c1-5527-aeba-df6065d525fc', 'encounter_diagnosis', '4c23c29a-129b-5212-92fc-8984ca7dc57c'),
('4b35fb68-ee02-50c1-89bc-b761c997ff55', 'b39394ec-88f9-50a6-bb10-af628b1d1aa5', 'encounter_diagnosis', '4c23c29a-129b-5212-92fc-8984ca7dc57c'),
('64e0ca2c-4601-54d1-ac73-d40b8ceb8b79', '3238f663-d633-5cf9-acf6-04494f14c77c', 'encounter_diagnosis', 'c2144095-22d7-52d6-bec2-14016188b4b5'),
('f1f1f1f1-f1f1-4f1f-8f1f-f1f1f1f1f121', 'f1f1f1f1-f1f1-4f1f-8f1f-f1f1f1f1f111', 'encounter_diagnosis', '33333333-3333-4333-8333-333333333701'),
('af20f677-459c-5f5d-bc2d-f352306abefe', '47af21cb-13fd-58e1-96e7-f9a5939c3234', 'encounter_diagnosis', '96b8ca03-2860-5daa-9370-10238a028554');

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

--
-- Dumping data for table `audit_log`
--

INSERT INTO `audit_log` (`Audit_ID`, `User_ID`, `Action_Type_ID`, `Audit_DateTime`) VALUES
('3238f663-d633-5cf9-acf6-04494f14c77c', 'db80ad20-5bc6-529b-a1c1-0f3824037001', 'f1f1f1f1-f1f1-4f1f-8f1f-f1f1f1f1f101', '2026-11-20 16:08:56'),
('92445be0-50fc-5ca8-b0ab-04eebf5af514', '29c3cde8-a83a-53fa-99d8-70ec7e816bca', 'a8b4b0af-1c4c-5c33-87c5-4ce576c90eee', '2026-11-13 15:53:56'),
('19f73a3b-c7df-5d42-af01-154db351cba9', '42fa15d9-be58-53e0-b333-cde89d7b576c', 'a8b4b0af-1c4c-5c33-87c5-4ce576c90eee', '2026-11-27 15:53:56'),
('18dc5cc9-0ba2-5ac7-a02e-20bd792e6ef6', 'e5df0a03-441e-5730-b295-67e75549d1bb', 'f1f1f1f1-f1f1-4f1f-8f1f-f1f1f1f1f101', '2026-10-30 16:08:56'),
('19c829a9-1e40-50f6-be61-2be306265a9b', '417a945c-fa61-5c0a-b785-6a461aeb2036', 'a8b4b0af-1c4c-5c33-87c5-4ce576c90eee', '2026-10-16 15:53:56'),
('d51f3caa-516d-5579-9dff-5d085e6e9861', '29c3cde8-a83a-53fa-99d8-70ec7e816bca', 'f1f1f1f1-f1f1-4f1f-8f1f-f1f1f1f1f101', '2026-11-13 16:08:56'),
('f218ce77-8c96-5405-9a88-6f6946101690', '42fa15d9-be58-53e0-b333-cde89d7b576c', 'f1f1f1f1-f1f1-4f1f-8f1f-f1f1f1f1f101', '2026-11-27 16:08:56'),
('e7f95ac8-fae7-55da-8fa5-7eee9d2b2f04', '61acc928-f85f-52ff-8678-36098a5a0444', 'f1f1f1f1-f1f1-4f1f-8f1f-f1f1f1f1f101', '2026-10-09 16:08:56'),
('b39394ec-88f9-50a6-bb10-af628b1d1aa5', 'b83a9bd3-6653-5b68-a26a-628fa8790211', 'a8b4b0af-1c4c-5c33-87c5-4ce576c90eee', '2026-11-06 15:53:56'),
('f860e9f6-abf4-5551-bcdb-b414cea519f0', '417a945c-fa61-5c0a-b785-6a461aeb2036', 'f1f1f1f1-f1f1-4f1f-8f1f-f1f1f1f1f101', '2026-10-16 16:08:56'),
('26080596-cfc7-5688-afed-b9a4dd94ec68', 'e5df0a03-441e-5730-b295-67e75549d1bb', 'a8b4b0af-1c4c-5c33-87c5-4ce576c90eee', '2026-10-30 15:53:56'),
('b431d353-f058-560d-88ec-c7599c788ac4', 'db80ad20-5bc6-529b-a1c1-0f3824037001', 'a8b4b0af-1c4c-5c33-87c5-4ce576c90eee', '2026-11-20 15:53:56'),
('458693f5-6047-5031-a3f6-d75a27967408', '61acc928-f85f-52ff-8678-36098a5a0444', 'a8b4b0af-1c4c-5c33-87c5-4ce576c90eee', '2026-10-09 15:53:56'),
('4bcc61ed-0fa4-5ff5-9b29-de397a28db57', 'de9752d8-4039-5e06-a9d7-82c8ffbeab54', 'a8b4b0af-1c4c-5c33-87c5-4ce576c90eee', '2026-10-23 15:53:56'),
('fd4749b9-42c1-5527-aeba-df6065d525fc', 'b83a9bd3-6653-5b68-a26a-628fa8790211', 'f1f1f1f1-f1f1-4f1f-8f1f-f1f1f1f1f101', '2026-11-06 16:08:56'),
('f1f1f1f1-f1f1-4f1f-8f1f-f1f1f1f1f111', '99999999-9999-4999-8999-999999999203', 'f1f1f1f1-f1f1-4f1f-8f1f-f1f1f1f1f101', '2026-12-04 16:08:56'),
('47af21cb-13fd-58e1-96e7-f9a5939c3234', 'de9752d8-4039-5e06-a9d7-82c8ffbeab54', 'f1f1f1f1-f1f1-4f1f-8f1f-f1f1f1f1f101', '2026-10-23 16:08:56');

-- --------------------------------------------------------

--
-- Table structure for table `audit_type`
--

CREATE TABLE `audit_type` (
  `Action_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `Action_Type` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `audit_type`
--

INSERT INTO `audit_type` (`Action_Type_ID`, `Action_Type`) VALUES
('83c88437-272f-5c80-84a7-1caa925c0a71', 'LOGOUT'),
('a8b4b0af-1c4c-5c33-87c5-4ce576c90eee', 'CREATE'),
('9cdc44b3-7cf4-5f66-8eec-660cdc8f3274', 'READ'),
('266f360d-fe05-501f-8273-795bea4601dc', 'LOGIN'),
('68fed939-daa0-503a-9e42-9658278f4a1b', 'DELETE'),
('f1f1f1f1-f1f1-4f1f-8f1f-f1f1f1f1f101', 'UPDATE');

-- --------------------------------------------------------

--
-- Table structure for table `availability_type`
--

CREATE TABLE `availability_type` (
  `Availability_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `Availability_Type` varchar(50) NOT NULL,
  `Type_Description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `availability_type`
--

INSERT INTO `availability_type` (`Availability_Type_ID`, `Availability_Type`, `Type_Description`) VALUES
('22222222-2222-4222-8222-222222222501', 'Outpatient Clinic', 'Scheduled outpatient clinic session');

-- --------------------------------------------------------

--
-- Table structure for table `bed`
--

CREATE TABLE `bed` (
  `Bed_ID` uuid NOT NULL DEFAULT uuid(),
  `Bed_Number` varchar(20) NOT NULL,
  `Room_ID` uuid NOT NULL,
  `Bed_Availability_Status_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bed`
--

INSERT INTO `bed` (`Bed_ID`, `Bed_Number`, `Room_ID`, `Bed_Availability_Status_ID`) VALUES
('e0929563-3c6e-5439-96f5-07ab3fddb95d', 'Bed A-D3', '11111111-1111-4111-8111-111111111802', '11111111-1111-4111-8111-111111111901'),
('0853084f-db94-5244-bb9f-09b8d7cc92e5', 'Bed B-D8', '11111111-1111-4111-8111-111111111801', '11111111-1111-4111-8111-111111111902'),
('11111111-1111-4111-8111-111111111911', 'Bed A', '11111111-1111-4111-8111-111111111801', '11111111-1111-4111-8111-111111111903'),
('11111111-1111-4111-8111-111111111912', 'Bed B', '11111111-1111-4111-8111-111111111801', '11111111-1111-4111-8111-111111111902'),
('11111111-1111-4111-8111-111111111913', 'Bed A', '11111111-1111-4111-8111-111111111802', '11111111-1111-4111-8111-111111111901'),
('ea3432d0-51c0-5c32-aa98-1a5eb80a2098', 'Bed A-D2', '11111111-1111-4111-8111-111111111801', '11111111-1111-4111-8111-111111111903'),
('79bba8e5-047c-519d-b6e1-1f5a394ac0e3', 'Bed A-D4', '11111111-1111-4111-8111-111111111802', '11111111-1111-4111-8111-111111111901'),
('03797cb2-6795-527f-b2ef-2ce4456a844a', 'Bed B-D5', '11111111-1111-4111-8111-111111111801', '11111111-1111-4111-8111-111111111902'),
('062e4792-6638-588d-8e1e-2dc81ea7ffc3', 'Bed A-D7', '11111111-1111-4111-8111-111111111801', '11111111-1111-4111-8111-111111111903'),
('615f5fd4-d62e-51ae-82de-43bf363e8d3f', 'Bed A-D5', '11111111-1111-4111-8111-111111111802', '11111111-1111-4111-8111-111111111901'),
('87a0be5f-bc47-521f-af8c-4c4e4e9fe8a3', 'Bed B-D4', '11111111-1111-4111-8111-111111111801', '11111111-1111-4111-8111-111111111902'),
('a9007d2b-2b5b-590f-bbd6-5579d66741b6', 'Bed A-D3', '11111111-1111-4111-8111-111111111801', '11111111-1111-4111-8111-111111111903'),
('06cbe55f-87eb-53b8-a08d-56964968a46e', 'Bed A-D6', '11111111-1111-4111-8111-111111111801', '11111111-1111-4111-8111-111111111903'),
('2167fa88-57b2-54c6-a678-5d0eb76b5754', 'Bed A-D5', '11111111-1111-4111-8111-111111111801', '11111111-1111-4111-8111-111111111903'),
('8843afee-c034-5254-b434-65048f80e11b', 'Bed B-D2', '11111111-1111-4111-8111-111111111801', '11111111-1111-4111-8111-111111111902'),
('5f4748c3-c8da-551b-89ab-69efb7399344', 'Bed A-D4', '11111111-1111-4111-8111-111111111801', '11111111-1111-4111-8111-111111111903'),
('e2f856c2-10b2-5ed6-b261-70fb75b5c038', 'Bed A-D8', '11111111-1111-4111-8111-111111111802', '11111111-1111-4111-8111-111111111901'),
('6efee606-bc0d-52d3-a557-873eda00e9df', 'Bed B-D1', '11111111-1111-4111-8111-111111111801', '11111111-1111-4111-8111-111111111902'),
('de588907-54af-5f50-87d2-88559124faea', 'Bed A-D1', '11111111-1111-4111-8111-111111111802', '11111111-1111-4111-8111-111111111901'),
('180b3c28-87cf-59ed-b027-9a1a6c27f44f', 'Bed A-D8', '11111111-1111-4111-8111-111111111801', '11111111-1111-4111-8111-111111111903'),
('ba1eb04b-9d3e-5470-8398-9e12c1aa4d83', 'Bed A-D7', '11111111-1111-4111-8111-111111111802', '11111111-1111-4111-8111-111111111901'),
('f008965f-6811-5482-bb4b-b1d9f1a8f612', 'Bed A-D6', '11111111-1111-4111-8111-111111111802', '11111111-1111-4111-8111-111111111901'),
('ee944e1e-5f3b-5d0d-96de-b8dc233d492d', 'Bed A-D1', '11111111-1111-4111-8111-111111111801', '11111111-1111-4111-8111-111111111903'),
('59c7d4d4-8c43-5af5-a9ec-cc8652cc90c0', 'Bed B-D7', '11111111-1111-4111-8111-111111111801', '11111111-1111-4111-8111-111111111902'),
('1ffab756-3b2a-516c-a5ef-d40a3d163fbe', 'Bed B-D6', '11111111-1111-4111-8111-111111111801', '11111111-1111-4111-8111-111111111902'),
('1878688c-db50-5f0a-8564-e47cedc9a263', 'Bed A-D2', '11111111-1111-4111-8111-111111111802', '11111111-1111-4111-8111-111111111901'),
('96572722-21b1-59ad-ba44-fd907859c887', 'Bed B-D3', '11111111-1111-4111-8111-111111111801', '11111111-1111-4111-8111-111111111902');

-- --------------------------------------------------------

--
-- Table structure for table `bed_assignment`
--

CREATE TABLE `bed_assignment` (
  `Bed_Assignment_ID` uuid NOT NULL DEFAULT uuid(),
  `Admission_ID` uuid NOT NULL,
  `Bed_ID` uuid NOT NULL,
  `Assignment_Reason` text NOT NULL,
  `Assigned_DateTime` datetime NOT NULL DEFAULT current_timestamp(),
  `Released_DateTime` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bed_assignment`
--

INSERT INTO `bed_assignment` (`Bed_Assignment_ID`, `Admission_ID`, `Bed_ID`, `Assignment_Reason`, `Assigned_DateTime`, `Released_DateTime`) VALUES
('37c1b09c-5c58-5c91-b2fb-4dad66ea3898', '80c6bf50-d0f9-5d96-9a88-7e302ab6da2d', '1878688c-db50-5f0a-8564-e47cedc9a263', 'Post-operative surgical recovery bed allocation', '2026-11-20 05:44:51', NULL),
('dfa67919-fdfe-50cb-b4dd-52b6994ae9aa', 'c2efbdb3-375c-57f8-a8d6-ec3eb3c448cd', 'ba1eb04b-9d3e-5470-8398-9e12c1aa4d83', 'Post-operative surgical recovery bed allocation', '2026-10-16 05:44:51', NULL),
('c0ea4db5-1f73-54ca-9da9-69e5175942b3', '068b4569-d222-56a3-9192-0d406e004cd3', '615f5fd4-d62e-51ae-82de-43bf363e8d3f', 'Post-operative surgical recovery bed allocation', '2026-10-30 05:44:51', NULL),
('90c7d103-a508-5cde-bada-725056fcaaa7', 'f3c466ae-4743-568a-855b-cdebcb75a8fe', 'e2f856c2-10b2-5ed6-b261-70fb75b5c038', 'Post-operative surgical recovery bed allocation', '2026-10-09 05:44:51', NULL),
('e612ee43-86cb-508b-b444-73ce24162658', '2c99009f-a50f-5a91-bda3-27727213b0a9', 'de588907-54af-5f50-87d2-88559124faea', 'Post-operative surgical recovery bed allocation', '2026-11-27 05:44:51', NULL),
('c8549333-a14f-543a-b6cc-99f54793825c', '38632887-2be8-5ccd-b352-0a320dbdd31e', 'f008965f-6811-5482-bb4b-b1d9f1a8f612', 'Post-operative surgical recovery bed allocation', '2026-10-23 05:44:51', NULL),
('d5bb133f-8826-5b01-80b5-ae0feb699562', 'edd397bd-4e7e-59dc-beef-3c5fd4787adb', 'e0929563-3c6e-5439-96f5-07ab3fddb95d', 'Post-operative surgical recovery bed allocation', '2026-11-13 05:44:51', NULL),
('b1b1b1b1-b1b1-4b1b-8b1b-b1b1b1b1b001', '77777777-7777-4777-8777-777777777001', '11111111-1111-4111-8111-111111111913', 'Post-operative surgical recovery bed allocation', '2026-12-04 05:44:51', NULL),
('b069ebb6-15ad-52a0-bf41-d60536a3ac53', 'f840b36d-d4f1-5dfe-931d-54a409b95940', '79bba8e5-047c-519d-b6e1-1f5a394ac0e3', 'Post-operative surgical recovery bed allocation', '2026-11-06 05:44:51', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bed_availability_status`
--

CREATE TABLE `bed_availability_status` (
  `Bed_Availability_Status_ID` uuid NOT NULL DEFAULT uuid(),
  `Availability_Status` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bed_availability_status`
--

INSERT INTO `bed_availability_status` (`Bed_Availability_Status_ID`, `Availability_Status`) VALUES
('11111111-1111-4111-8111-111111111902', 'Available'),
('11111111-1111-4111-8111-111111111903', 'Cleaning'),
('11111111-1111-4111-8111-111111111901', 'Occupied');

-- --------------------------------------------------------

--
-- Table structure for table `billing_details`
--

CREATE TABLE `billing_details` (
  `Billing_ID` uuid NOT NULL DEFAULT uuid(),
  `User_ID` uuid NOT NULL,
  `Billing_Address` varchar(250) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `billing_details`
--

INSERT INTO `billing_details` (`Billing_ID`, `User_ID`, `Billing_Address`) VALUES
('a5ed1c24-d2cf-51d8-ac92-045012f8ed55', '986f239a-13e7-590f-a5e7-c5ac90641fbe', '30 Example Lane, Test Town'),
('04b868a4-cf4e-5b98-85af-26ac88a5e1aa', 'ccb07c12-481c-56de-aaa8-2aff3baa6196', '50 Example Lane, Test Town'),
('98d0069a-6748-5a51-bc80-33087212a9c2', '696ac09d-0a9f-563e-aac4-cd75139d2c3f', '40 Example Lane, Test Town'),
('a89e3c33-14a2-5684-a935-5bed61d159b4', '5a0a86d6-a709-54b6-8e7a-ea294bf1c251', '70 Example Lane, Test Town'),
('2e4209d3-e557-5d78-90b7-a63b7131c561', '8da41cb5-5205-5eb2-a2d2-41cbce592428', '10 Example Lane, Test Town'),
('95852f47-e8b7-5d5d-8716-a786cadf6058', 'f32900d7-c4ee-5f06-bab9-b5f74ef61a9a', '20 Example Lane, Test Town'),
('8e77d7d8-4956-558b-9b62-adb2f225cb49', '0f6a3cbe-4097-5462-aa3a-9efd65e114f5', '60 Example Lane, Test Town'),
('721dceb3-3594-5b1b-aceb-db43e736c2f4', 'f249dad0-91b8-5719-bae0-65bb88ccbca0', '80 Example Lane, Test Town'),
('efefefef-efef-4efe-8efe-efefefefef01', '99999999-9999-4999-8999-999999999201', '24 Mill Road, Cambridge CB1 2AD');

-- --------------------------------------------------------

--
-- Table structure for table `building`
--

CREATE TABLE `building` (
  `Building_ID` uuid NOT NULL DEFAULT uuid(),
  `Building_Name` varchar(100) NOT NULL,
  `Facility_ID` uuid NOT NULL,
  `Building_Location` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `building`
--

INSERT INTO `building` (`Building_ID`, `Building_Name`, `Facility_ID`, `Building_Location`) VALUES
('11111111-1111-4111-8111-111111111201', 'Main Outpatient & Clinical Block', '11111111-1111-4111-8111-111111111101', 'North Campus, Hills Road'),
('11111111-1111-4111-8111-111111111202', 'Surgical & Theatre Pavilion', '11111111-1111-4111-8111-111111111101', 'East Wing, Hills Road');

-- --------------------------------------------------------

--
-- Table structure for table `cancellation`
--

CREATE TABLE `cancellation` (
  `Cancellation_ID` uuid NOT NULL DEFAULT uuid(),
  `Appointment_ID` uuid NOT NULL,
  `Staff_ID` uuid NOT NULL,
  `Cancellation_Reason_ID` uuid NOT NULL,
  `Cancelled_DateTime` datetime NOT NULL DEFAULT current_timestamp(),
  `Cancellation_Notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cancellation`
--

INSERT INTO `cancellation` (`Cancellation_ID`, `Appointment_ID`, `Staff_ID`, `Cancellation_Reason_ID`, `Cancelled_DateTime`, `Cancellation_Notes`) VALUES
('2fbe2cb2-cb70-5642-b9bc-168a04a3a3ca', 'b2e0c5e6-17cd-56b1-a3e4-afb7bbaf53bb', '54a1ebfc-149a-57fe-b365-162094f2bf7b', '22222222-2222-4222-8222-222222222801', '2026-11-20 16:08:54', 'Patient requested next-week slot'),
('4cc85023-dea9-5772-9dc2-1df30eb21f47', '88429d7d-222a-52e3-b0b9-8bfb980fab05', '2dfc4226-afb1-507c-8912-52999078bd43', '22222222-2222-4222-8222-222222222801', '2026-11-06 16:08:54', 'Patient requested next-week slot'),
('2fc12a87-caff-56ea-80df-1f122f35db0b', '79fcfbf7-b9a3-5823-aab8-ed5801b1d57f', '0de551c5-542b-5e52-8406-4aa74ae5ef76', '22222222-2222-4222-8222-222222222801', '2026-11-27 16:08:54', 'Patient requested next-week slot'),
('031f5bb0-5e20-584b-a096-2008987077b9', '0e8a2031-02ef-5cb6-98f8-1887eff3d0fc', '3f90805f-0c6b-5461-a5eb-a8719fc4df7f', '22222222-2222-4222-8222-222222222801', '2026-10-09 16:08:54', 'Patient requested next-week slot'),
('22222222-2222-4222-8222-222222222811', '22222222-2222-4222-8222-222222222603', '88888888-8888-4888-8888-888888888001', '22222222-2222-4222-8222-222222222801', '2026-12-04 16:08:54', 'Patient requested next-week slot'),
('4a09a908-2894-5161-8a58-8f54143e9b62', 'eb9a2738-f7ff-56e3-b377-9052b3ac7f88', '1f5f4520-2859-5adc-b901-95d11afd062f', '22222222-2222-4222-8222-222222222801', '2026-11-13 16:08:54', 'Patient requested next-week slot'),
('c9c0c747-fb61-5398-9d45-9826f50759c9', 'da701c0d-8d4e-5a41-9510-45b970ede909', '51c8a694-844a-5139-ab7a-759de0d60f83', '22222222-2222-4222-8222-222222222801', '2026-10-30 16:08:54', 'Patient requested next-week slot'),
('2a3f812d-d3f0-5fdf-ae2d-d418da10d502', '68010708-ed9a-5d97-b6af-b58dbddc34ae', '3ff9a113-ca51-516f-9b43-6223e3201005', '22222222-2222-4222-8222-222222222801', '2026-10-16 16:08:54', 'Patient requested next-week slot'),
('bf4139b0-1d77-5fac-9915-f0084fd3f608', '2afc9c4c-45e5-564a-9c70-9f4e992df331', '7055f698-1bd4-5a6f-a1f2-ca4a370749f7', '22222222-2222-4222-8222-222222222801', '2026-10-23 16:08:54', 'Patient requested next-week slot');

--
-- Triggers `cancellation`
--
DELIMITER $$
CREATE TRIGGER `cancel_appointment` AFTER INSERT ON `cancellation` FOR EACH ROW BEGIN
    UPDATE appointment
    SET appointment_status_id = (SELECT appointment_status_id FROM appointment_status WHERE appointment_status = 'Cancelled' LIMIT 1)
    WHERE appointment_id = NEW.appointment_id;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `cancellation_reason`
--

CREATE TABLE `cancellation_reason` (
  `Cancellation_Reason_ID` uuid NOT NULL DEFAULT uuid(),
  `Cancellation_Reason` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cancellation_reason`
--

INSERT INTO `cancellation_reason` (`Cancellation_Reason_ID`, `Cancellation_Reason`) VALUES
('22222222-2222-4222-8222-222222222802', 'Emergency Theatre Overrun'),
('22222222-2222-4222-8222-222222222801', 'Patient Requested Reschedule');

-- --------------------------------------------------------

--
-- Table structure for table `card_details`
--

CREATE TABLE `card_details` (
  `Card_ID` uuid NOT NULL DEFAULT uuid(),
  `Billing_ID` uuid NOT NULL,
  `Payment_Token` text NOT NULL,
  `Last_4_Digits` char(4) NOT NULL,
  `Sort_Code` char(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `card_details`
--

INSERT INTO `card_details` (`Card_ID`, `Billing_ID`, `Payment_Token`, `Last_4_Digits`, `Sort_Code`) VALUES
('ba5f4151-bdfd-5866-90b5-08dad23e9012', 'a5ed1c24-d2cf-51d8-ac92-045012f8ed55', 'tok_demo_003', '1003', '000000'),
('16c9f19a-fc23-51fa-81d6-16d9e2760614', '95852f47-e8b7-5d5d-8716-a786cadf6058', 'tok_demo_002', '1002', '000000'),
('76126656-af20-506f-82fe-2d9a058c6c51', '8e77d7d8-4956-558b-9b62-adb2f225cb49', 'tok_demo_006', '1006', '000000'),
('4bac1d85-9c99-5760-b610-b807ed362fda', 'a89e3c33-14a2-5684-a935-5bed61d159b4', 'tok_demo_007', '1007', '000000'),
('72245a7c-7757-50f3-8c6d-c4f9a871fcb5', '721dceb3-3594-5b1b-aceb-db43e736c2f4', 'tok_demo_008', '1008', '000000'),
('8fac0a63-d616-5c22-a20a-dbd64f5b0d6c', '98d0069a-6748-5a51-bc80-33087212a9c2', 'tok_demo_004', '1004', '000000'),
('c69d3b40-a5f6-5d9e-8274-dfbd5d65e72a', '04b868a4-cf4e-5b98-85af-26ac88a5e1aa', 'tok_demo_005', '1005', '000000'),
('e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e041', 'efefefef-efef-4efe-8efe-efefefefef01', 'tok_uk_cambridge_9842', '4821', '201719'),
('9c9ca44f-794f-5da0-838e-f8300d0ca263', '2e4209d3-e557-5d78-90b7-a63b7131c561', 'tok_demo_001', '1001', '000000');

-- --------------------------------------------------------

--
-- Table structure for table `check_in`
--

CREATE TABLE `check_in` (
  `Check_In_ID` uuid NOT NULL DEFAULT uuid(),
  `Appointment_ID` uuid NOT NULL,
  `Staff_ID` uuid DEFAULT NULL,
  `Check_In_Type_ID` uuid NOT NULL,
  `Checked_In_DateTime` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `check_in`
--

INSERT INTO `check_in` (`Check_In_ID`, `Appointment_ID`, `Staff_ID`, `Check_In_Type_ID`, `Checked_In_DateTime`) VALUES
('b2908b14-abcf-5e0c-b5db-02c779878fb8', '920425df-b959-5355-a543-e29348d7ce4d', NULL, '22222222-2222-4222-8222-222222222702', '2026-10-09 09:18:00'),
('22222222-2222-4222-8222-222222222711', '22222222-2222-4222-8222-222222222601', NULL, '22222222-2222-4222-8222-222222222702', '2026-12-04 09:18:00'),
('1b1a2b5e-2cfc-53f0-a2c6-7693062a8a11', 'a56e638d-eaa4-5b47-8da7-e36de1b63937', NULL, '22222222-2222-4222-8222-222222222702', '2026-11-06 09:18:00'),
('06e23e63-b1ed-5d5a-9b2e-8903463c7931', '3be4a464-0de6-591a-b3d9-77e53bf5d018', NULL, '22222222-2222-4222-8222-222222222702', '2026-11-27 09:18:00'),
('97efbd64-82a5-59e5-9953-9a7936b20569', '86c242c4-bff8-5dc5-a53e-1876a9229b91', NULL, '22222222-2222-4222-8222-222222222702', '2026-11-20 09:18:00'),
('776f795c-8367-5aef-84a4-ade84039a4fa', 'a27bda6a-1a4b-5872-a4ea-b4d53900c438', NULL, '22222222-2222-4222-8222-222222222702', '2026-10-16 09:18:00'),
('c2c3682f-ca62-5f87-bda8-d44c8bc6e3f4', '3f5b76b3-f5be-58c9-8c54-5e9a2fc09115', NULL, '22222222-2222-4222-8222-222222222702', '2026-10-23 09:18:00'),
('8adbd36e-c81c-5979-9853-e6513415fb30', 'f22ea036-d08e-5b7f-a750-fda3de6a3093', NULL, '22222222-2222-4222-8222-222222222702', '2026-11-13 09:18:00'),
('d0e5c900-ca58-55e2-bbb4-f7243c7aa00b', 'ce9bb87b-e557-563a-bdc5-f645db0bca6c', NULL, '22222222-2222-4222-8222-222222222702', '2026-10-30 09:18:00');

-- --------------------------------------------------------

--
-- Table structure for table `check_in_type`
--

CREATE TABLE `check_in_type` (
  `Check_In_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `Check_In_Type` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `check_in_type`
--

INSERT INTO `check_in_type` (`Check_In_Type_ID`, `Check_In_Type`) VALUES
('22222222-2222-4222-8222-222222222701', 'Reception Desk'),
('22222222-2222-4222-8222-222222222702', 'Self-Service Kiosk');

-- --------------------------------------------------------

--
-- Table structure for table `clinic`
--

CREATE TABLE `clinic` (
  `Clinic_ID` uuid NOT NULL DEFAULT uuid(),
  `Department_ID` uuid NOT NULL,
  `Clinic_Name` varchar(100) NOT NULL,
  `Clinic_Type_ID` uuid NOT NULL,
  `Floor_ID` uuid NOT NULL,
  `Wing_Section` varchar(100) NOT NULL,
  `Clinic_Phone_Number` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `clinic`
--

INSERT INTO `clinic` (`Clinic_ID`, `Department_ID`, `Clinic_Name`, `Clinic_Type_ID`, `Floor_ID`, `Wing_Section`, `Clinic_Phone_Number`) VALUES
('22222222-2222-4222-8222-222222222101', '11111111-1111-4111-8111-111111111401', 'Rapid Access Chest Pain Clinic', '22222222-2222-4222-8222-222222222001', '11111111-1111-4111-8111-111111111302', 'North Wing Suite B', '+44 1223 245310');

-- --------------------------------------------------------

--
-- Table structure for table `clinical_assessment`
--

CREATE TABLE `clinical_assessment` (
  `Clinical_Assessment_ID` uuid NOT NULL DEFAULT uuid(),
  `Encounter_ID` uuid NOT NULL,
  `Clinical_Notes_ID` uuid NOT NULL,
  `Staff_ID` uuid NOT NULL,
  `Assessed_DateTime` datetime NOT NULL DEFAULT current_timestamp(),
  `Updated_DateTime` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `clinical_assessment`
--

INSERT INTO `clinical_assessment` (`Clinical_Assessment_ID`, `Encounter_ID`, `Clinical_Notes_ID`, `Staff_ID`, `Assessed_DateTime`, `Updated_DateTime`) VALUES
('608aff92-388c-5012-99e4-01cbf9412700', 'e0ab727f-bd39-543c-9cc8-7c96de4554d4', 'd5507fc2-067d-5225-bec5-18c0916b17b4', '0de551c5-542b-5e52-8406-4aa74ae5ef76', '2026-11-27 16:08:54', '2026-11-27 16:08:54'),
('3df03d45-ff27-5bab-a371-0d3cd7165275', '2d70ceaf-44d3-5ae5-bcd2-8efb74ff45c5', '61cba9b6-3797-5319-8ff8-d7dcbc4b6c06', '1f5f4520-2859-5adc-b901-95d11afd062f', '2026-11-13 16:08:54', '2026-11-13 16:08:54'),
('33333333-3333-4333-8333-333333333501', '33333333-3333-4333-8333-333333333201', '09bcdd8a-ee5a-11f1-967a-5811223facac', '88888888-8888-4888-8888-888888888001', '2026-12-04 16:08:54', '2026-12-04 16:08:54'),
('05304887-4229-5f7a-97e4-6dca273a5b06', '9b6578ed-2395-57bd-8ef5-91467f47136f', 'cb1fca5a-2795-57e1-bb3f-2c99f732b170', '51c8a694-844a-5139-ab7a-759de0d60f83', '2026-10-30 16:08:54', '2026-10-30 16:08:54'),
('774d9a7d-a097-509b-bd0e-76b0dbe8756c', '2c21aa5c-e25d-5fff-9c3b-4dd191dd042a', 'f8f56c33-7112-5f74-9db0-a9430b9b6ec3', '3f90805f-0c6b-5461-a5eb-a8719fc4df7f', '2026-10-09 16:08:54', '2026-10-09 16:08:54'),
('2a13540b-28ae-5a30-b8b2-7e48742aac35', 'e396c22e-d5d6-5284-b121-7b2966ec7df0', 'c9d20b3e-b5fd-563f-bc55-fa1ac2862862', '54a1ebfc-149a-57fe-b365-162094f2bf7b', '2026-11-20 16:08:54', '2026-11-20 16:08:54'),
('e8c1073f-4600-5361-b607-8f5486448b3a', '4367c022-1a8f-5e82-8ec2-55133a152427', 'c75d1abd-95d6-5619-b9ec-22b0d0e64426', '3ff9a113-ca51-516f-9b43-6223e3201005', '2026-10-16 16:08:54', '2026-10-16 16:08:54'),
('cf847cba-982f-5767-ada4-a0d3eda08258', 'e3881d46-2aee-5395-98f2-095ffe800e1a', 'e4065aff-01a9-5a46-8301-f084c92857b1', '2dfc4226-afb1-507c-8912-52999078bd43', '2026-11-06 16:08:54', '2026-11-06 16:08:54'),
('65ef8ac1-a0ae-5df4-85d5-dd62373fbbf4', 'a47681ff-9790-56eb-8727-d51c79927895', 'f2f3af07-de5e-55d6-bd33-d193b189121e', '7055f698-1bd4-5a6f-a1f2-ca4a370749f7', '2026-10-23 16:08:54', '2026-10-23 16:08:54');

-- --------------------------------------------------------

--
-- Table structure for table `clinical_notes`
--

CREATE TABLE `clinical_notes` (
  `Clinical_Notes_ID` uuid NOT NULL DEFAULT uuid(),
  `Clinical_Notes` varchar(2000) NOT NULL,
  `Created_DateTime` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `clinical_notes`
--

INSERT INTO `clinical_notes` (`Clinical_Notes_ID`, `Clinical_Notes`, `Created_DateTime`) VALUES
('b156169f-855e-5e2d-a27e-05bbc5298ffe', 'Patient condition stable following treatment.', '2026-10-21 14:09:50'),
('fe78319b-ad89-5dad-90f5-16e79410a8ae', 'Patient responding well to treatment.', '2026-10-14 14:09:50'),
('d5507fc2-067d-5225-bec5-18c0916b17b4', 'Patient requires further clinical assessment.', '2026-11-25 14:09:50'),
('c75d1abd-95d6-5619-b9ec-22b0d0e64426', 'Patient requires further clinical assessment.', '2026-10-14 14:09:50'),
('cb1fca5a-2795-57e1-bb3f-2c99f732b170', 'Patient requires further clinical assessment.', '2026-10-28 14:09:50'),
('100f1e3c-c9d9-5703-a54c-2ca2ef18abbe', 'Patient responding well to treatment.', '2026-11-04 14:09:50'),
('86075007-a304-530c-a56c-36ccfeb69320', 'Patient responding well to treatment.', '2026-10-21 14:09:50'),
('78d4e1bc-d054-541d-8166-38063c608af0', 'Patient responding well to treatment.', '2026-11-18 14:09:50'),
('b39233bc-e0cf-5471-aade-43cd7afe6b36', 'Patient condition stable following treatment.', '2026-11-18 14:09:50'),
('eee8fcbe-b5ae-5e89-984e-4422ecb705eb', 'Patient condition stable following treatment.', '2026-10-07 14:09:50'),
('44bc11b4-4b54-5407-8453-4ba9b1d07e1a', 'Patient responding well to treatment.', '2026-10-28 14:09:50'),
('827bbba4-8c4d-57de-ae6f-4fcdfd085f9e', 'Patient responding well to treatment.', '2026-11-11 14:09:50'),
('4275d117-f090-5f6b-abd5-5594a123a71b', 'Patient condition stable following treatment.', '2026-10-14 14:09:50'),
('09bcafab-ee5a-11f1-967a-5811223facac', 'Patient responding well to treatment.', '2026-12-02 14:09:50'),
('09bcdd8a-ee5a-11f1-967a-5811223facac', 'Patient requires further clinical assessment.', '2026-12-02 14:09:50'),
('09bcdece-ee5a-11f1-967a-5811223facac', 'Patient condition stable following treatment.', '2026-12-02 14:09:50'),
('0b0c70f9-f21d-5b7b-b52a-793a2034cc14', 'Patient condition stable following treatment.', '2026-11-25 14:09:50'),
('34d14cf8-b6a3-51b4-887d-7d8a4eee0e84', 'Patient responding well to treatment.', '2026-10-07 14:09:50'),
('d51d2c49-67bc-5d2e-b79d-97a40127ea66', 'Patient condition stable following treatment.', '2026-10-28 14:09:50'),
('f8f56c33-7112-5f74-9db0-a9430b9b6ec3', 'Patient requires further clinical assessment.', '2026-10-07 14:09:50'),
('005c6ac7-a17f-541d-b79e-c22f5fed88ca', 'Patient responding well to treatment.', '2026-11-25 14:09:50'),
('f2f3af07-de5e-55d6-bd33-d193b189121e', 'Patient requires further clinical assessment.', '2026-10-21 14:09:50'),
('61cba9b6-3797-5319-8ff8-d7dcbc4b6c06', 'Patient requires further clinical assessment.', '2026-11-11 14:09:50'),
('b07fc4fe-70d2-5fd9-bea7-dc7bba91f55b', 'Patient condition stable following treatment.', '2026-11-04 14:09:50'),
('e4065aff-01a9-5a46-8301-f084c92857b1', 'Patient requires further clinical assessment.', '2026-11-04 14:09:50'),
('c6db5da4-b6c9-51f3-a8bf-f682b80adc2f', 'Patient condition stable following treatment.', '2026-11-11 14:09:50'),
('c9d20b3e-b5fd-563f-bc55-fa1ac2862862', 'Patient requires further clinical assessment.', '2026-11-18 14:09:50');

-- --------------------------------------------------------

--
-- Table structure for table `clinic_type`
--

CREATE TABLE `clinic_type` (
  `Clinic_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `Clinic_Type` varchar(100) NOT NULL,
  `Clinic_Type_Description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `clinic_type`
--

INSERT INTO `clinic_type` (`Clinic_Type_ID`, `Clinic_Type`, `Clinic_Type_Description`) VALUES
('22222222-2222-4222-8222-222222222001', 'Outpatient Cardiology', 'Specialist outpatient consultations and ECG clinics');

-- --------------------------------------------------------

--
-- Table structure for table `coding_system`
--

CREATE TABLE `coding_system` (
  `Coding_System_ID` uuid NOT NULL DEFAULT uuid(),
  `Coding_System_Name` varchar(50) NOT NULL,
  `Version` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `coding_system`
--

INSERT INTO `coding_system` (`Coding_System_ID`, `Coding_System_Name`, `Version`) VALUES
('44444444-4444-4444-8444-444444444102', 'ICD', '10'),
('44444444-4444-4444-8444-444444444101', 'OPCS', '4.10');

-- --------------------------------------------------------

--
-- Table structure for table `communication`
--

CREATE TABLE `communication` (
  `Communication_ID` uuid NOT NULL,
  `User_ID` uuid NOT NULL,
  `Template` varchar(100) DEFAULT NULL,
  `Timestamp` datetime NOT NULL,
  `Delivery_status` tinyint(4) NOT NULL,
  `Message_ID` uuid NOT NULL,
  `Message_contents` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `communication`
--

INSERT INTO `communication` (`Communication_ID`, `User_ID`, `Template`, `Timestamp`, `Delivery_status`, `Message_ID`, `Message_contents`) VALUES
('d757f63e-335b-5f97-95a5-17623ac76c2d', '986f239a-13e7-590f-a5e7-c5ac90641fbe', 'Appointment Reminder', '2026-11-13 17:44:51', 1, 'a414b3ce-e8f3-5f52-9d5f-b84815526704', 'Reminder: Your Cardiology follow-up appointment at Addenbrooke\'s is scheduled today at 11:00.'),
('98d65bc9-1e17-5de8-a23e-613879030a1a', '8da41cb5-5205-5eb2-a2d2-41cbce592428', 'Appointment Reminder', '2026-11-27 17:44:51', 1, '576c0548-8060-50ac-809d-c157438e2edc', 'Reminder: Your Cardiology follow-up appointment at Addenbrooke\'s is scheduled today at 11:00.'),
('da953fc2-9091-57e9-8b70-7e6d53f94085', 'f32900d7-c4ee-5f06-bab9-b5f74ef61a9a', 'Appointment Reminder', '2026-11-20 17:44:51', 1, '8c361233-17a2-5d67-9764-e15904cf9dda', 'Reminder: Your Cardiology follow-up appointment at Addenbrooke\'s is scheduled today at 11:00.'),
('a815714a-9489-5865-bcc0-9bb384aa7fa1', '5a0a86d6-a709-54b6-8e7a-ea294bf1c251', 'Appointment Reminder', '2026-10-16 17:44:51', 1, '6f144ba4-b8f6-5241-aa60-fabfd7ed6290', 'Reminder: Your Cardiology follow-up appointment at Addenbrooke\'s is scheduled today at 11:00.'),
('a1a1a1a1-a1a1-4a1a-8a1a-a1a1a1a1a061', '99999999-9999-4999-8999-999999999201', 'Appointment Reminder', '2026-12-04 17:44:51', 1, 'a1a1a1a1-a1a1-4a1a-8a1a-a1a1a1a1a051', 'Reminder: Your Cardiology follow-up appointment at Addenbrooke\'s is scheduled today at 11:00.'),
('f59ece82-8627-58b4-8c5b-aa4e0a9e35b4', 'ccb07c12-481c-56de-aaa8-2aff3baa6196', 'Appointment Reminder', '2026-10-30 17:44:51', 1, 'a5142b9d-e1df-51a1-bd73-c0fb65a66cf9', 'Reminder: Your Cardiology follow-up appointment at Addenbrooke\'s is scheduled today at 11:00.'),
('e23fa288-0714-5156-8648-af6ec4418148', '696ac09d-0a9f-563e-aac4-cd75139d2c3f', 'Appointment Reminder', '2026-11-06 17:44:51', 1, '97560f9f-9be3-5385-8b76-5555f539818a', 'Reminder: Your Cardiology follow-up appointment at Addenbrooke\'s is scheduled today at 11:00.'),
('b3dca450-bd91-5e21-93e2-e631eb82c8ff', '0f6a3cbe-4097-5462-aa3a-9efd65e114f5', 'Appointment Reminder', '2026-10-23 17:44:51', 1, '955cbd6b-a6d0-5159-8003-d8b3f7db2f18', 'Reminder: Your Cardiology follow-up appointment at Addenbrooke\'s is scheduled today at 11:00.'),
('7756e277-48da-5895-aed9-e6f3687b92ff', 'f249dad0-91b8-5719-bae0-65bb88ccbca0', 'Appointment Reminder', '2026-10-09 17:44:51', 1, '903b6cdd-9cf1-5b6f-810c-9fcd4dbe1863', 'Reminder: Your Cardiology follow-up appointment at Addenbrooke\'s is scheduled today at 11:00.');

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

--
-- Dumping data for table `consent`
--

INSERT INTO `consent` (`Consent_ID`, `Patient_ID`, `Consent_Type_ID`, `Consent_DateTime`, `Consent_Withdrawal_DateTime`) VALUES
('81cd87d6-175c-5bcf-97a5-04100f9f5ee9', 'e6b9b3e4-421e-5d08-8dc9-79d9ee718c72', 'c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c001', '2026-10-08 16:56:16', NULL),
('95e159bf-8c8a-53b4-b213-0496d42ba237', 'bd3efb86-84e1-5871-a991-6b19e51aeefb', 'c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c001', '2026-11-26 16:56:16', NULL),
('c172aefd-713e-554f-9b2a-110bf22e3da5', '0b3fae67-b299-571c-ad79-4250bc07deeb', 'c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c001', '2026-10-15 16:56:16', NULL),
('7403a7cb-81bd-56b6-87e2-37468df2b806', '1c1c7255-8bdb-5586-a35a-ace50ff952e2', 'c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c001', '2026-10-30 09:20:00', NULL),
('be9c7849-d44b-5651-b6ef-57d63f5a8658', 'daae12cf-2a33-5259-9970-12c46e1773a1', 'c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c001', '2026-10-16 09:20:00', NULL),
('3216b524-f6db-5934-89a5-5dee0945f3b7', 'fcedc819-97f9-5aa5-843a-adfe3be4cd55', 'c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c001', '2026-10-22 16:56:16', NULL),
('29ce46cb-b3ab-57bc-9b94-6b4827dc47e1', 'c6d9b49e-ca63-58f4-a8a4-2df886a873a7', 'c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c001', '2026-11-19 16:56:16', NULL),
('fc42b412-2f08-554f-a684-7aebc60f1ac8', '8ac939fc-7096-52c5-8deb-e339cb55e764', 'c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c001', '2026-10-29 16:56:16', NULL),
('c792af18-a1a0-5e05-b9b2-8245994ce2ac', 'f1277ac9-fabf-5dd1-b912-f736e28de2d9', 'c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c001', '2026-11-27 09:20:00', NULL),
('ce9fc13c-8edd-598f-a9b4-9e83d36408b6', '62ba5fa4-ff5a-5ec2-ad49-5222403c815b', 'c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c001', '2026-11-05 16:56:16', NULL),
('c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c101', '99999999-9999-4999-8999-999999999401', 'c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c001', '2026-12-04 09:20:00', NULL),
('c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c102', '99999999-9999-4999-8999-999999999402', 'c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c001', '2026-12-03 16:56:16', NULL),
('e9ea08e2-0ded-5c9f-8fe1-c2c9aeb8671f', 'af49eb84-9b42-5bc6-9f87-620df8ced562', 'c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c001', '2026-11-13 09:20:00', NULL),
('394b163b-ca57-56c1-a586-d8edfa10ca6a', 'bff1f94b-3d9f-5bae-a802-cba74a710594', 'c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c001', '2026-11-20 09:20:00', NULL),
('fe96f609-d83e-5ece-8855-df550280c8e8', '977e7af8-8696-5a49-adc7-a50733f48e91', 'c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c001', '2026-11-12 16:56:16', NULL),
('db103e61-dd1c-51b3-96d0-e361b37084d2', '8e0c099f-fa3f-59d1-b61b-5c5c9bc85c81', 'c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c001', '2026-11-06 09:20:00', NULL),
('5ca36949-c0cd-58eb-a190-eec0259df190', 'de37636d-7a37-5a7a-83af-5ecfd97d164d', 'c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c001', '2026-10-23 09:20:00', NULL),
('01b18a02-149f-58f8-acb7-fefdce855ea6', '568c9f9a-4f52-584f-be0f-760e370e2209', 'c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c001', '2026-10-09 09:20:00', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `consent_type`
--

CREATE TABLE `consent_type` (
  `Consent_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `Consent_Name` varchar(25) NOT NULL,
  `Consent_Description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `consent_type`
--

INSERT INTO `consent_type` (`Consent_Type_ID`, `Consent_Name`, `Consent_Description`) VALUES
('88ea5be8-8687-591c-b994-82f099119fd7', 'Research Consent', 'Permission to participate in research'),
('c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c001', 'Treatment Consent', 'Patient consent for clinical investigations, procedures and medication'),
('e5c22185-5374-5f2e-a204-d8d47c7c9339', 'Data Sharing Consent', 'Permission to share records with authorised services');

-- --------------------------------------------------------

--
-- Table structure for table `department`
--

CREATE TABLE `department` (
  `Department_ID` uuid NOT NULL DEFAULT uuid(),
  `Facility_ID` uuid NOT NULL,
  `Department_Name` varchar(100) NOT NULL,
  `Speciality_ID` uuid NOT NULL,
  `Department_Location` varchar(150) DEFAULT NULL,
  `Department_Phone_Number` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `department`
--

INSERT INTO `department` (`Department_ID`, `Facility_ID`, `Department_Name`, `Speciality_ID`, `Department_Location`, `Department_Phone_Number`) VALUES
('11111111-1111-4111-8111-111111111401', '11111111-1111-4111-8111-111111111101', 'Cardiology Department', '11111111-1111-4111-8111-111111111001', 'Level 2, Main Block', '+44 1223 245201'),
('11111111-1111-4111-8111-111111111402', '11111111-1111-4111-8111-111111111101', 'General Surgery & Theatres', '11111111-1111-4111-8111-111111111002', 'Level 1, Surgical Pavilion', '+44 1223 245202'),
('11111111-1111-4111-8111-111111111403', '11111111-1111-4111-8111-111111111101', 'Emergency Department (ED)', '11111111-1111-4111-8111-111111111003', 'Ground Floor, Main Block', '+44 1223 245999');

-- --------------------------------------------------------

--
-- Table structure for table `department_building`
--

CREATE TABLE `department_building` (
  `Department_ID` uuid NOT NULL,
  `Building_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `department_building`
--

INSERT INTO `department_building` (`Department_ID`, `Building_ID`) VALUES
('11111111-1111-4111-8111-111111111401', '11111111-1111-4111-8111-111111111201'),
('11111111-1111-4111-8111-111111111402', '11111111-1111-4111-8111-111111111202'),
('11111111-1111-4111-8111-111111111403', '11111111-1111-4111-8111-111111111201');

--
-- Triggers `department_building`
--
DELIMITER $$
CREATE TRIGGER `depart_building_same_facility` BEFORE INSERT ON `department_building` FOR EACH ROW BEGIN
    IF (SELECT facility_id FROM department WHERE department_id = NEW.department_id)
       <> (SELECT facility_id FROM building WHERE building_id = NEW.building_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Department and building must be in the same facility';
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `diagnoses_details`
--

CREATE TABLE `diagnoses_details` (
  `Diagnoses_ID` uuid NOT NULL,
  `Patient_ID` uuid DEFAULT NULL,
  `Condition_description` varchar(255) NOT NULL,
  `Staff_ID` uuid NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `diagnoses_details`
--

INSERT INTO `diagnoses_details` (`Diagnoses_ID`, `Patient_ID`, `Condition_description`, `Staff_ID`, `is_active`, `deleted_at`) VALUES
('9e821bb3-733c-52e4-ac82-0fce3b9a1493', '977e7af8-8696-5a49-adc7-a50733f48e91', 'K35.8 - Acute appendicitis, unspecified', '36329177-aca3-5ce2-abc2-fb07810275fc', 1, NULL),
('782c4421-af19-575f-82fa-258239dca5ff', 'e6b9b3e4-421e-5d08-8dc9-79d9ee718c72', 'K35.8 - Acute appendicitis, unspecified', 'c056220a-f95e-5e8a-b211-245933f08607', 1, NULL),
('b483bce0-4541-5973-b58c-273ea4d6be53', 'bff1f94b-3d9f-5bae-a802-cba74a710594', 'I20.9 - Angina pectoris, unspecified (exertional chest pain)', '54a1ebfc-149a-57fe-b365-162094f2bf7b', 1, NULL),
('d6359704-5b45-5793-80df-29b10468aaf1', 'af49eb84-9b42-5bc6-9f87-620df8ced562', 'I20.9 - Angina pectoris, unspecified (exertional chest pain)', '1f5f4520-2859-5adc-b901-95d11afd062f', 1, NULL),
('2b79db35-17ae-5ddb-b2c2-5f4ab3c3cbf0', 'c6d9b49e-ca63-58f4-a8a4-2df886a873a7', 'K35.8 - Acute appendicitis, unspecified', '2934bbbe-2ec4-55f3-b4b5-fe9d8c451b4f', 1, NULL),
('46632afc-386f-5436-abe6-66237d72c5ae', 'de37636d-7a37-5a7a-83af-5ecfd97d164d', 'I20.9 - Angina pectoris, unspecified (exertional chest pain)', '7055f698-1bd4-5a6f-a1f2-ca4a370749f7', 1, NULL),
('66666666-6666-4666-8666-666666666001', '99999999-9999-4999-8999-999999999401', 'I20.9 - Angina pectoris, unspecified (exertional chest pain)', '88888888-8888-4888-8888-888888888001', 1, NULL),
('66666666-6666-4666-8666-666666666002', '99999999-9999-4999-8999-999999999402', 'K35.8 - Acute appendicitis, unspecified', '88888888-8888-4888-8888-888888888002', 1, NULL),
('6b099da9-4ddf-5b32-b27f-777b7a0c132c', 'f1277ac9-fabf-5dd1-b912-f736e28de2d9', 'I20.9 - Angina pectoris, unspecified (exertional chest pain)', '0de551c5-542b-5e52-8406-4aa74ae5ef76', 1, NULL),
('9a8ffd77-ca9c-5dbe-a053-801584ac5e3a', 'fcedc819-97f9-5aa5-843a-adfe3be4cd55', 'K35.8 - Acute appendicitis, unspecified', '9f4276f3-a220-582b-89ce-bd5ea1ef8045', 1, NULL),
('639c2b2e-ae2c-550c-9029-9216fd7b5a84', '0b3fae67-b299-571c-ad79-4250bc07deeb', 'K35.8 - Acute appendicitis, unspecified', 'ddc42dfb-ea7a-570d-b3da-779d415623dd', 1, NULL),
('c4eee40c-a57b-5d66-81f2-95a818378db9', '1c1c7255-8bdb-5586-a35a-ace50ff952e2', 'I20.9 - Angina pectoris, unspecified (exertional chest pain)', '51c8a694-844a-5139-ab7a-759de0d60f83', 1, NULL),
('feca989e-4a03-5f06-ab9e-a0b18b832f8a', 'daae12cf-2a33-5259-9970-12c46e1773a1', 'I20.9 - Angina pectoris, unspecified (exertional chest pain)', '3ff9a113-ca51-516f-9b43-6223e3201005', 1, NULL),
('6a5148f2-be7a-5589-bbc9-b21e725f093c', '62ba5fa4-ff5a-5ec2-ad49-5222403c815b', 'K35.8 - Acute appendicitis, unspecified', 'f40e0fe0-ce28-5137-9d96-af6d3a054365', 1, NULL),
('9f67f7f0-9d88-5cb6-9c36-b4ecfd05c78b', '568c9f9a-4f52-584f-be0f-760e370e2209', 'I20.9 - Angina pectoris, unspecified (exertional chest pain)', '3f90805f-0c6b-5461-a5eb-a8719fc4df7f', 1, NULL),
('feaf2e00-4643-56b2-aab3-bb2f10b71524', '8e0c099f-fa3f-59d1-b61b-5c5c9bc85c81', 'I20.9 - Angina pectoris, unspecified (exertional chest pain)', '2dfc4226-afb1-507c-8912-52999078bd43', 1, NULL),
('1af7c810-5036-5816-a50d-c923568149de', 'bd3efb86-84e1-5871-a991-6b19e51aeefb', 'K35.8 - Acute appendicitis, unspecified', 'afe48677-19a1-5551-b463-7c288a7e8213', 1, NULL),
('ecac9037-7f21-5448-a4de-f3bdc11830fe', '8ac939fc-7096-52c5-8deb-e339cb55e764', 'K35.8 - Acute appendicitis, unspecified', 'e18e02fe-b7cd-57c2-b073-b9883e8b2344', 1, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `diagnosis`
--

CREATE TABLE `diagnosis` (
  `Diagnosis_ID` uuid NOT NULL,
  `Patient_ID` uuid NOT NULL,
  `Staff_ID` uuid NOT NULL,
  `Diagnosis_Code_ID` uuid NOT NULL,
  `Diagnosis_Procedures_ID` uuid DEFAULT NULL,
  `Severity_Type_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `diagnosis`
--

INSERT INTO `diagnosis` (`Diagnosis_ID`, `Patient_ID`, `Staff_ID`, `Diagnosis_Code_ID`, `Diagnosis_Procedures_ID`, `Severity_Type_ID`) VALUES
('faee6b25-de1a-55db-b58e-0cebfe03fb49', 'bff1f94b-3d9f-5bae-a802-cba74a710594', '54a1ebfc-149a-57fe-b365-162094f2bf7b', '44444444-4444-4444-8444-444444444111', 'c4b1cc15-434a-555d-9eeb-91b9bf7fdca8', '75757575-7575-4757-8757-757575757001'),
('ada393ff-5df1-5cc3-96ef-166190b9005e', 'af49eb84-9b42-5bc6-9f87-620df8ced562', '1f5f4520-2859-5adc-b901-95d11afd062f', '44444444-4444-4444-8444-444444444111', '5efb8b16-9c8d-58e8-8578-8e14250ab39b', '75757575-7575-4757-8757-757575757001'),
('7f8d3174-2e97-5360-a2e8-2c8846237f76', '8ac939fc-7096-52c5-8deb-e339cb55e764', 'e18e02fe-b7cd-57c2-b073-b9883e8b2344', '44444444-4444-4444-8444-444444444112', 'a7bc86d0-d370-5abe-af21-68571a549028', '75757575-7575-4757-8757-757575757002'),
('9e4dd198-a580-5806-bc3e-2d8d47298847', 'daae12cf-2a33-5259-9970-12c46e1773a1', '3ff9a113-ca51-516f-9b43-6223e3201005', '44444444-4444-4444-8444-444444444111', 'cf182c18-e7ca-5802-927f-d96b086ffc65', '75757575-7575-4757-8757-757575757001'),
('d7986d42-59e3-5421-a372-2da54f9a21ff', '99999999-9999-4999-8999-999999999401', '88888888-8888-4888-8888-888888888001', '44444444-4444-4444-8444-444444444111', 'c4a0d722-5273-528e-a678-0de197e31afe', '75757575-7575-4757-8757-757575757001'),
('9075d327-833c-5077-acc7-32eb5472b309', '8e0c099f-fa3f-59d1-b61b-5c5c9bc85c81', '2dfc4226-afb1-507c-8912-52999078bd43', '44444444-4444-4444-8444-444444444111', '7c4c0a4c-2db5-50d3-8052-ba993ff74d6f', '75757575-7575-4757-8757-757575757001'),
('6a64289d-9cbd-530a-8715-44fc5680cd89', '99999999-9999-4999-8999-999999999402', '88888888-8888-4888-8888-888888888002', '44444444-4444-4444-8444-444444444112', '8900eb55-2cf7-554f-8305-1fcbe75bf505', '75757575-7575-4757-8757-757575757002'),
('725e2286-a30e-5616-8898-4f2d0acf1495', 'bd3efb86-84e1-5871-a991-6b19e51aeefb', 'afe48677-19a1-5551-b463-7c288a7e8213', '44444444-4444-4444-8444-444444444112', 'e80b065c-d416-55fa-8fd1-bdc45fafbedf', '75757575-7575-4757-8757-757575757002'),
('ceee1597-7af9-5f08-a099-58918d90e68a', '568c9f9a-4f52-584f-be0f-760e370e2209', '3f90805f-0c6b-5461-a5eb-a8719fc4df7f', '44444444-4444-4444-8444-444444444111', '4ec37595-c0c6-5b06-8a3e-aea11c1bfc31', '75757575-7575-4757-8757-757575757001'),
('9e04ba44-5ac3-58e8-a8f5-61aac20df2dd', 'e6b9b3e4-421e-5d08-8dc9-79d9ee718c72', 'c056220a-f95e-5e8a-b211-245933f08607', '44444444-4444-4444-8444-444444444112', '602d960d-7c71-5efb-ad24-656574d2a66d', '75757575-7575-4757-8757-757575757002'),
('25030f29-b4bb-53dc-8a5a-76b3fec828e1', '62ba5fa4-ff5a-5ec2-ad49-5222403c815b', 'f40e0fe0-ce28-5137-9d96-af6d3a054365', '44444444-4444-4444-8444-444444444112', '91f32231-305b-5205-abd3-30ef5aad79e5', '75757575-7575-4757-8757-757575757002'),
('5bd02ee7-a00c-50c9-994d-76fe5b336bc7', 'de37636d-7a37-5a7a-83af-5ecfd97d164d', '7055f698-1bd4-5a6f-a1f2-ca4a370749f7', '44444444-4444-4444-8444-444444444111', '5665b227-6f49-5d58-ae58-f0c7fdd50ba1', '75757575-7575-4757-8757-757575757001'),
('f108ec09-2601-5782-a4e9-91e752162f69', 'f1277ac9-fabf-5dd1-b912-f736e28de2d9', '0de551c5-542b-5e52-8406-4aa74ae5ef76', '44444444-4444-4444-8444-444444444111', '6a328632-9e7d-5321-a40c-9d074acef436', '75757575-7575-4757-8757-757575757001'),
('7e51ead6-50d3-5c91-8270-af86968c7d8d', 'fcedc819-97f9-5aa5-843a-adfe3be4cd55', '9f4276f3-a220-582b-89ce-bd5ea1ef8045', '44444444-4444-4444-8444-444444444112', 'b1c1c120-b8cd-5d0b-9ac7-8507fa74e292', '75757575-7575-4757-8757-757575757002'),
('cf81f810-397d-5fc3-acde-b7f284ccd1db', 'c6d9b49e-ca63-58f4-a8a4-2df886a873a7', '2934bbbe-2ec4-55f3-b4b5-fe9d8c451b4f', '44444444-4444-4444-8444-444444444112', 'ea38256f-3c91-5e44-9310-6038ce5465a2', '75757575-7575-4757-8757-757575757002'),
('4cd502f0-04d6-5178-8465-c29b248baf47', '977e7af8-8696-5a49-adc7-a50733f48e91', '36329177-aca3-5ce2-abc2-fb07810275fc', '44444444-4444-4444-8444-444444444112', '3d878a75-f044-5b35-adc3-4d976ee10f39', '75757575-7575-4757-8757-757575757002'),
('a0bf181f-3e06-5064-983a-fe6bfa8c0003', '1c1c7255-8bdb-5586-a35a-ace50ff952e2', '51c8a694-844a-5139-ab7a-759de0d60f83', '44444444-4444-4444-8444-444444444111', '2601f1cd-5009-538e-9924-7293d4b69300', '75757575-7575-4757-8757-757575757001'),
('c2628ec9-ebef-5fef-b218-ff1e9235d4d1', '0b3fae67-b299-571c-ad79-4250bc07deeb', 'ddc42dfb-ea7a-570d-b3da-779d415623dd', '44444444-4444-4444-8444-444444444112', '6eecbe7a-755b-5875-9474-739845d69c20', '75757575-7575-4757-8757-757575757002');

-- --------------------------------------------------------

--
-- Table structure for table `diagnosis_code`
--

CREATE TABLE `diagnosis_code` (
  `Diagnosis_Code_ID` uuid NOT NULL DEFAULT uuid(),
  `Diagnosis_Code` varchar(20) NOT NULL,
  `Coding_System_ID` uuid NOT NULL,
  `Diagnosis_Name` varchar(150) NOT NULL,
  `Diagnosis_Description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `diagnosis_code`
--

INSERT INTO `diagnosis_code` (`Diagnosis_Code_ID`, `Diagnosis_Code`, `Coding_System_ID`, `Diagnosis_Name`, `Diagnosis_Description`) VALUES
('44444444-4444-4444-8444-444444444111', 'I20.9', '44444444-4444-4444-8444-444444444102', 'Angina pectoris, unspecified', 'Paroxysmal chest pain caused by transient myocardial ischaemia'),
('44444444-4444-4444-8444-444444444112', 'K35.8', '44444444-4444-4444-8444-444444444102', 'Acute appendicitis, unspecified', 'Acute inflammation of the appendix requiring surgical intervention');

-- --------------------------------------------------------

--
-- Table structure for table `diagnosis_procedures`
--

CREATE TABLE `diagnosis_procedures` (
  `Diagnosis_Procedures_ID` uuid NOT NULL,
  `Diagnosis_ID` uuid NOT NULL,
  `Staff_ID` uuid NOT NULL,
  `Procedure_Name` varchar(100) NOT NULL,
  `Procedure_Due` datetime DEFAULT NULL,
  `Completed_Date` datetime DEFAULT NULL,
  `Status` varchar(20) NOT NULL DEFAULT 'Pending',
  `Description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `diagnosis_procedures`
--

INSERT INTO `diagnosis_procedures` (`Diagnosis_Procedures_ID`, `Diagnosis_ID`, `Staff_ID`, `Procedure_Name`, `Procedure_Due`, `Completed_Date`, `Status`, `Description`) VALUES
('c4a0d722-5273-528e-a678-0de197e31afe', 'd7986d42-59e3-5421-a372-2da54f9a21ff', '88888888-8888-4888-8888-888888888001', 'Cardiology assessment', '2026-12-05 10:00:00', NULL, 'Pending', 'Synthetic clinical follow-up'),
('8900eb55-2cf7-554f-8305-1fcbe75bf505', '6a64289d-9cbd-530a-8715-44fc5680cd89', '88888888-8888-4888-8888-888888888002', 'Surgical assessment', '2026-12-05 10:00:00', NULL, 'Pending', 'Synthetic clinical follow-up'),
('91f32231-305b-5205-abd3-30ef5aad79e5', '25030f29-b4bb-53dc-8a5a-76b3fec828e1', 'f40e0fe0-ce28-5137-9d96-af6d3a054365', 'Surgical assessment', '2026-11-07 10:00:00', NULL, 'Pending', 'Synthetic clinical follow-up'),
('3d878a75-f044-5b35-adc3-4d976ee10f39', '4cd502f0-04d6-5178-8465-c29b248baf47', '36329177-aca3-5ce2-abc2-fb07810275fc', 'Surgical assessment', '2026-11-14 10:00:00', NULL, 'Pending', 'Synthetic clinical follow-up'),
('ea38256f-3c91-5e44-9310-6038ce5465a2', 'cf81f810-397d-5fc3-acde-b7f284ccd1db', '2934bbbe-2ec4-55f3-b4b5-fe9d8c451b4f', 'Surgical assessment', '2026-11-21 10:00:00', NULL, 'Pending', 'Synthetic clinical follow-up'),
('602d960d-7c71-5efb-ad24-656574d2a66d', '9e04ba44-5ac3-58e8-a8f5-61aac20df2dd', 'c056220a-f95e-5e8a-b211-245933f08607', 'Surgical assessment', '2026-10-10 10:00:00', NULL, 'Pending', 'Synthetic clinical follow-up'),
('a7bc86d0-d370-5abe-af21-68571a549028', '7f8d3174-2e97-5360-a2e8-2c8846237f76', 'e18e02fe-b7cd-57c2-b073-b9883e8b2344', 'Surgical assessment', '2026-10-31 10:00:00', NULL, 'Pending', 'Synthetic clinical follow-up'),
('2601f1cd-5009-538e-9924-7293d4b69300', 'a0bf181f-3e06-5064-983a-fe6bfa8c0003', '51c8a694-844a-5139-ab7a-759de0d60f83', 'Cardiology assessment', '2026-10-31 10:00:00', NULL, 'Pending', 'Synthetic clinical follow-up'),
('6eecbe7a-755b-5875-9474-739845d69c20', 'c2628ec9-ebef-5fef-b218-ff1e9235d4d1', 'ddc42dfb-ea7a-570d-b3da-779d415623dd', 'Surgical assessment', '2026-10-17 10:00:00', NULL, 'Pending', 'Synthetic clinical follow-up'),
('b1c1c120-b8cd-5d0b-9ac7-8507fa74e292', '7e51ead6-50d3-5c91-8270-af86968c7d8d', '9f4276f3-a220-582b-89ce-bd5ea1ef8045', 'Surgical assessment', '2026-10-24 10:00:00', NULL, 'Pending', 'Synthetic clinical follow-up'),
('5efb8b16-9c8d-58e8-8578-8e14250ab39b', 'ada393ff-5df1-5cc3-96ef-166190b9005e', '1f5f4520-2859-5adc-b901-95d11afd062f', 'Cardiology assessment', '2026-11-14 10:00:00', NULL, 'Pending', 'Synthetic clinical follow-up'),
('c4b1cc15-434a-555d-9eeb-91b9bf7fdca8', 'faee6b25-de1a-55db-b58e-0cebfe03fb49', '54a1ebfc-149a-57fe-b365-162094f2bf7b', 'Cardiology assessment', '2026-11-21 10:00:00', NULL, 'Pending', 'Synthetic clinical follow-up'),
('6a328632-9e7d-5321-a40c-9d074acef436', 'f108ec09-2601-5782-a4e9-91e752162f69', '0de551c5-542b-5e52-8406-4aa74ae5ef76', 'Cardiology assessment', '2026-11-28 10:00:00', NULL, 'Pending', 'Synthetic clinical follow-up'),
('4ec37595-c0c6-5b06-8a3e-aea11c1bfc31', 'ceee1597-7af9-5f08-a099-58918d90e68a', '3f90805f-0c6b-5461-a5eb-a8719fc4df7f', 'Cardiology assessment', '2026-10-10 10:00:00', NULL, 'Pending', 'Synthetic clinical follow-up'),
('7c4c0a4c-2db5-50d3-8052-ba993ff74d6f', '9075d327-833c-5077-acc7-32eb5472b309', '2dfc4226-afb1-507c-8912-52999078bd43', 'Cardiology assessment', '2026-11-07 10:00:00', NULL, 'Pending', 'Synthetic clinical follow-up'),
('e80b065c-d416-55fa-8fd1-bdc45fafbedf', '725e2286-a30e-5616-8898-4f2d0acf1495', 'afe48677-19a1-5551-b463-7c288a7e8213', 'Surgical assessment', '2026-11-28 10:00:00', NULL, 'Pending', 'Synthetic clinical follow-up'),
('cf182c18-e7ca-5802-927f-d96b086ffc65', '9e4dd198-a580-5806-bc3e-2d8d47298847', '3ff9a113-ca51-516f-9b43-6223e3201005', 'Cardiology assessment', '2026-10-17 10:00:00', NULL, 'Pending', 'Synthetic clinical follow-up'),
('5665b227-6f49-5d58-ae58-f0c7fdd50ba1', '5bd02ee7-a00c-50c9-994d-76fe5b336bc7', '7055f698-1bd4-5a6f-a1f2-ca4a370749f7', 'Cardiology assessment', '2026-10-24 10:00:00', NULL, 'Pending', 'Synthetic clinical follow-up');

-- --------------------------------------------------------

--
-- Table structure for table `discharge`
--

CREATE TABLE `discharge` (
  `Discharge_ID` uuid NOT NULL DEFAULT uuid(),
  `Admission_ID` uuid NOT NULL,
  `Staff_ID` uuid NOT NULL,
  `Patient_Condition` varchar(255) NOT NULL,
  `Discharge_Status` varchar(50) NOT NULL,
  `Discharge_DateTime` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `discharge`
--

INSERT INTO `discharge` (`Discharge_ID`, `Admission_ID`, `Staff_ID`, `Patient_Condition`, `Discharge_Status`, `Discharge_DateTime`) VALUES
('ed4880b9-75f8-5839-846f-027e5735821f', 'edd397bd-4e7e-59dc-beef-3c5fd4787adb', '36329177-aca3-5ce2-abc2-fb07810275fc', 'Afebrile, pain controlled, tolerating oral fluids', 'Planned Discharge', '2026-11-14 17:44:51'),
('5b99ac70-9d2f-54ed-b990-168a63153199', 'c2efbdb3-375c-57f8-a8d6-ec3eb3c448cd', 'ddc42dfb-ea7a-570d-b3da-779d415623dd', 'Afebrile, pain controlled, tolerating oral fluids', 'Planned Discharge', '2026-10-17 17:44:51'),
('e5cd93cc-f552-5594-9e9d-2d5f46911405', '2c99009f-a50f-5a91-bda3-27727213b0a9', 'afe48677-19a1-5551-b463-7c288a7e8213', 'Afebrile, pain controlled, tolerating oral fluids', 'Planned Discharge', '2026-11-28 17:44:51'),
('57330707-75e8-5856-a2cc-378655074e8e', '80c6bf50-d0f9-5d96-9a88-7e302ab6da2d', '2934bbbe-2ec4-55f3-b4b5-fe9d8c451b4f', 'Afebrile, pain controlled, tolerating oral fluids', 'Planned Discharge', '2026-11-21 17:44:51'),
('b1b1b1b1-b1b1-4b1b-8b1b-b1b1b1b1b011', '77777777-7777-4777-8777-777777777001', '88888888-8888-4888-8888-888888888002', 'Afebrile, pain controlled, tolerating oral fluids', 'Planned Discharge', '2026-12-05 17:44:51'),
('3d0a1787-5653-5ea3-b729-c7aea8868acf', '068b4569-d222-56a3-9192-0d406e004cd3', 'e18e02fe-b7cd-57c2-b073-b9883e8b2344', 'Afebrile, pain controlled, tolerating oral fluids', 'Planned Discharge', '2026-10-31 17:44:51'),
('aaf7ea58-4844-511a-8be4-d2892580d05f', 'f840b36d-d4f1-5dfe-931d-54a409b95940', 'f40e0fe0-ce28-5137-9d96-af6d3a054365', 'Afebrile, pain controlled, tolerating oral fluids', 'Planned Discharge', '2026-11-07 17:44:51'),
('82a8cfd3-87bb-5b0b-8bbd-e849b4430273', '38632887-2be8-5ccd-b352-0a320dbdd31e', '9f4276f3-a220-582b-89ce-bd5ea1ef8045', 'Afebrile, pain controlled, tolerating oral fluids', 'Planned Discharge', '2026-10-24 17:44:51'),
('0e445a48-adfc-55f1-88ac-f9948673430a', 'f3c466ae-4743-568a-855b-cdebcb75a8fe', 'c056220a-f95e-5e8a-b211-245933f08607', 'Afebrile, pain controlled, tolerating oral fluids', 'Planned Discharge', '2026-10-10 17:44:51');

-- --------------------------------------------------------

--
-- Table structure for table `documents`
--

CREATE TABLE `documents` (
  `Document_ID` uuid NOT NULL DEFAULT uuid(),
  `File_Storage_ID` uuid NOT NULL,
  `Document_Name` varchar(250) NOT NULL,
  `Document_Description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `documents`
--

INSERT INTO `documents` (`Document_ID`, `File_Storage_ID`, `Document_Name`, `Document_Description`) VALUES
('f554927f-52a1-593c-ad54-1763b0849e2c', '37d62a18-488b-5db7-9a03-c6c8106cd9ef', 'Cardiology Consultation Invoice PDF', 'Itemised outpatient consultation and ECG invoice'),
('faadf894-5426-5ded-b2cf-18fe6c54da68', 'bee29526-c9b6-566d-948b-44df4e21c9aa', 'Cardiology Consultation Invoice PDF', 'Itemised outpatient consultation and ECG invoice'),
('7f66f46c-67a7-53d5-af24-4c2da3cb913b', 'aba4887f-4c01-5ad5-b80a-ebba65be712e', 'Cardiology Consultation Invoice PDF', 'Itemised outpatient consultation and ECG invoice'),
('a8487bf3-73af-5977-8455-7479f672ce08', '2caeab95-34dc-5aa6-a78b-6bb3aae9d99c', 'Cardiology Consultation Invoice PDF', 'Itemised outpatient consultation and ECG invoice'),
('95b3ae31-9f16-5f5e-bda7-8012494a0667', '342d2152-87ae-5f20-8575-fe0b703d7d0b', 'Cardiology Consultation Invoice PDF', 'Itemised outpatient consultation and ECG invoice'),
('460bfe9d-22f5-5016-98a4-879156ccc42b', '6bd2ef4d-04c2-50b5-8561-763563cad352', 'Cardiology Consultation Invoice PDF', 'Itemised outpatient consultation and ECG invoice'),
('d967fdd3-260c-54da-afbe-e196878abc1f', '78682945-006b-5e6a-bc4d-2b87112654ae', 'Cardiology Consultation Invoice PDF', 'Itemised outpatient consultation and ECG invoice'),
('e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e031', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e021', 'Cardiology Consultation Invoice PDF', 'Itemised outpatient consultation and ECG invoice'),
('f4c68456-a697-58ac-922b-fc86300c3e6d', '982c7255-9d16-5024-979a-c36ccc85e345', 'Cardiology Consultation Invoice PDF', 'Itemised outpatient consultation and ECG invoice');

-- --------------------------------------------------------

--
-- Table structure for table `emergency_contact_number`
--

CREATE TABLE `emergency_contact_number` (
  `Emergency_Contact_ID` uuid NOT NULL,
  `Patient_ID` uuid NOT NULL,
  `Phone_Number_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `emergency_contact_number`
--

INSERT INTO `emergency_contact_number` (`Emergency_Contact_ID`, `Patient_ID`, `Phone_Number_ID`) VALUES
('be841312-5abe-5eaf-88e3-122b59766f81', 'de37636d-7a37-5a7a-83af-5ecfd97d164d', '91ecf57f-9fbd-5529-aff0-65d640575096'),
('24f4ceab-7e2b-5adb-af53-31290bd4b0a8', '1c1c7255-8bdb-5586-a35a-ace50ff952e2', '5adb82a3-e818-5a49-9ad4-780271728b9f'),
('372a98ce-da5c-5e30-957b-43806eeff42b', '8e0c099f-fa3f-59d1-b61b-5c5c9bc85c81', 'bb2b9e8b-a44c-518c-bca4-3d877241f08a'),
('44265c96-32fe-57de-9539-5b5838b124a7', '568c9f9a-4f52-584f-be0f-760e370e2209', '6f8e3d8f-006b-5698-9809-1e80e74f8af7'),
('8e98e503-964b-546f-bae4-706206096a5a', 'daae12cf-2a33-5259-9970-12c46e1773a1', '1e1fa8c5-fac9-5370-be62-4b4094ed8ac7'),
('a3bf207c-f5b8-551f-9d01-79f3e92a1422', 'f1277ac9-fabf-5dd1-b912-f736e28de2d9', '45ba3545-051c-56ca-a5ab-c44100bdc537'),
('a1a1a1a1-a1a1-4a1a-8a1a-a1a1a1a1a021', '99999999-9999-4999-8999-999999999401', '99999999-9999-4999-8999-999999999102'),
('4107e53b-9aad-5472-9dcd-e7fc7cef89f6', 'af49eb84-9b42-5bc6-9f87-620df8ced562', '3aff3288-6423-5495-ab52-22fe4bf1ad1f'),
('a701170f-1584-5d2b-bc64-e9539ed2ad5b', 'bff1f94b-3d9f-5bae-a802-cba74a710594', 'c58fcae1-19eb-5824-af92-38ef1674194f');

-- --------------------------------------------------------

--
-- Table structure for table `emergency_staff`
--

CREATE TABLE `emergency_staff` (
  `Emergency_Staff_ID` uuid NOT NULL DEFAULT uuid(),
  `Emergency_Visit_ID` uuid NOT NULL,
  `First_Responder_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `emergency_staff`
--

INSERT INTO `emergency_staff` (`Emergency_Staff_ID`, `Emergency_Visit_ID`, `First_Responder_ID`) VALUES
('a8ef2fb9-1ca8-5ce3-868d-07642bfebe25', '54b6b9f1-2355-5bf3-bc83-c92acf416615', '52a32225-01fc-5d92-9b8b-2bb52fa916c7'),
('c52cf458-b9e4-54a7-9cb0-1158b8f34e7f', '75b3beac-4846-57e1-aed0-086ee099a4d8', '730e07b9-f6d8-5375-9a60-806b4b6d09d1'),
('b35f4fd2-9e5d-508b-b08f-5402b6b056f9', 'f5e08f55-628a-5b0c-9995-38ff218903c0', '5dfeb499-89e3-5541-bd8d-69c4cce152fb'),
('9768d5d7-5f91-5d2e-82d9-5af80c6a59cb', 'f8154309-5890-53ce-95c1-2c6ba1a3287d', 'bb2c78fb-ff3c-5daf-ae7b-129bc29eb3a3'),
('41f649f4-19a1-5951-8fa9-5b6a17ab4b26', '1db99987-d536-5cb2-8fe1-7eee0b2830b6', '7f3ee7a4-c415-5682-8986-8b2f94ac50e0'),
('f915e4bd-1fb0-5515-a94c-619237fcf4f9', 'e692e25f-6569-5081-8326-2f7517e4ef61', '237dd36e-d03b-5fc0-b557-d157114f8927'),
('c64df928-a533-531d-81ab-79a967d6d07c', 'b1b1b1b1-b1b1-4b1b-8b1b-b1b1b1b1b061', 'b8f9ecc5-c9a4-52f8-a692-512f66c51686'),
('5c831a01-ad7d-5ad8-8bcb-96521ff68cc8', '04eceb4a-4a72-5bc8-9c8f-a9a99f8fa3ea', '5ec358a4-12bb-55ca-8a3f-b675f8f7bcb7'),
('2c3fdfda-2512-5819-bc07-f19993412288', 'd4bb5c04-2e70-5561-a3c0-aaab7feebb42', 'ca8520a7-2bbc-5504-b2d6-192e2ec56019');

-- --------------------------------------------------------

--
-- Table structure for table `emergency_triage`
--

CREATE TABLE `emergency_triage` (
  `Triage_ID` uuid NOT NULL DEFAULT uuid(),
  `Emergency_Staff_ID` uuid NOT NULL,
  `Triage_Level_ID` uuid NOT NULL,
  `Triage_note` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `emergency_triage`
--

INSERT INTO `emergency_triage` (`Triage_ID`, `Emergency_Staff_ID`, `Triage_Level_ID`, `Triage_note`) VALUES
('476473b6-96cc-5c22-9969-048c3ee21b9f', '5c831a01-ad7d-5ad8-8bcb-96521ff68cc8', '09ae656a-ee5a-11f1-967a-5811223facac', 'Abdominal pain with fever; urgent clinical assessment.'),
('13931972-58e4-5777-8c2d-0b3d36827a8d', '9768d5d7-5f91-5d2e-82d9-5af80c6a59cb', '09ae656a-ee5a-11f1-967a-5811223facac', 'Abdominal pain with fever; urgent clinical assessment.'),
('6207706b-2371-55cf-9438-178e4ed2bc34', 'a8ef2fb9-1ca8-5ce3-868d-07642bfebe25', '09ae656a-ee5a-11f1-967a-5811223facac', 'Abdominal pain with fever; urgent clinical assessment.'),
('6a3dc97f-e0a3-5a2d-b0b4-2eda780e7eb0', 'c64df928-a533-531d-81ab-79a967d6d07c', '09ae656a-ee5a-11f1-967a-5811223facac', 'Abdominal pain with fever; urgent clinical assessment.'),
('e7b316e7-1969-5a56-ad31-3cedd9ed451d', '2c3fdfda-2512-5819-bc07-f19993412288', '09ae656a-ee5a-11f1-967a-5811223facac', 'Abdominal pain with fever; urgent clinical assessment.'),
('08d3555e-d9bf-5e32-aa49-cd8ca7081f3a', 'c52cf458-b9e4-54a7-9cb0-1158b8f34e7f', '09ae656a-ee5a-11f1-967a-5811223facac', 'Abdominal pain with fever; urgent clinical assessment.'),
('7a0b5bd8-dc43-5d4a-a53f-e7f4f6030181', '41f649f4-19a1-5951-8fa9-5b6a17ab4b26', '09ae656a-ee5a-11f1-967a-5811223facac', 'Abdominal pain with fever; urgent clinical assessment.'),
('1b34f171-4253-5bc1-be30-f4c086c6be16', 'f915e4bd-1fb0-5515-a94c-619237fcf4f9', '09ae656a-ee5a-11f1-967a-5811223facac', 'Abdominal pain with fever; urgent clinical assessment.'),
('73ad2667-f0f9-5f8c-972d-f9741b9e11ca', 'b35f4fd2-9e5d-508b-b08f-5402b6b056f9', '09ae656a-ee5a-11f1-967a-5811223facac', 'Abdominal pain with fever; urgent clinical assessment.');

-- --------------------------------------------------------

--
-- Table structure for table `emergency_visit`
--

CREATE TABLE `emergency_visit` (
  `Emergency_Visit_ID` uuid NOT NULL DEFAULT uuid(),
  `Arrival_Mode_ID` uuid NOT NULL,
  `Room_ID` uuid DEFAULT NULL,
  `Encounter_ID` uuid NOT NULL,
  `Incident_location` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `emergency_visit`
--

INSERT INTO `emergency_visit` (`Emergency_Visit_ID`, `Arrival_Mode_ID`, `Room_ID`, `Encounter_ID`, `Incident_location`) VALUES
('75b3beac-4846-57e1-aed0-086ee099a4d8', 'b1b1b1b1-b1b1-4b1b-8b1b-b1b1b1b1b021', '11111111-1111-4111-8111-111111111804', '99703a0a-6ce4-5de8-abd9-1bfc9c08cd15', '2 Example Street, Test Town'),
('f8154309-5890-53ce-95c1-2c6ba1a3287d', 'b1b1b1b1-b1b1-4b1b-8b1b-b1b1b1b1b021', '11111111-1111-4111-8111-111111111804', 'c079d6e6-8ecb-5f3d-ba75-144b7d7bb0dd', '6 Example Street, Test Town'),
('e692e25f-6569-5081-8326-2f7517e4ef61', 'b1b1b1b1-b1b1-4b1b-8b1b-b1b1b1b1b021', '11111111-1111-4111-8111-111111111804', '58b77cf6-1eff-5660-96cc-c9ae41209eb2', '3 Example Street, Test Town'),
('f5e08f55-628a-5b0c-9995-38ff218903c0', 'b1b1b1b1-b1b1-4b1b-8b1b-b1b1b1b1b021', '11111111-1111-4111-8111-111111111804', 'cae83519-96ad-54cf-9085-385625c28766', '8 Example Street, Test Town'),
('1db99987-d536-5cb2-8fe1-7eee0b2830b6', 'b1b1b1b1-b1b1-4b1b-8b1b-b1b1b1b1b021', '11111111-1111-4111-8111-111111111804', 'd8881a97-73e5-5fc9-9caf-12b7f11d4ed8', '4 Example Street, Test Town'),
('04eceb4a-4a72-5bc8-9c8f-a9a99f8fa3ea', 'b1b1b1b1-b1b1-4b1b-8b1b-b1b1b1b1b021', '11111111-1111-4111-8111-111111111804', '7f26970d-3c5d-54e5-81fa-5f153017fac7', '7 Example Street, Test Town'),
('d4bb5c04-2e70-5561-a3c0-aaab7feebb42', 'b1b1b1b1-b1b1-4b1b-8b1b-b1b1b1b1b021', '11111111-1111-4111-8111-111111111804', '759b4e08-9cf1-5bfd-af46-6f91be85b8df', '5 Example Street, Test Town'),
('b1b1b1b1-b1b1-4b1b-8b1b-b1b1b1b1b061', 'b1b1b1b1-b1b1-4b1b-8b1b-b1b1b1b1b021', '11111111-1111-4111-8111-111111111804', '33333333-3333-4333-8333-333333333202', '18 Trumpington Street, Cambridge'),
('54b6b9f1-2355-5bf3-bc83-c92acf416615', 'b1b1b1b1-b1b1-4b1b-8b1b-b1b1b1b1b021', '11111111-1111-4111-8111-111111111804', '9334c318-00d3-5549-a612-6035ed6b1b6b', '1 Example Street, Test Town');

-- --------------------------------------------------------

--
-- Table structure for table `encounter`
--

CREATE TABLE `encounter` (
  `Encounter_ID` uuid NOT NULL DEFAULT uuid(),
  `Patient_ID` uuid NOT NULL,
  `Appointment_ID` uuid DEFAULT NULL,
  `Clinic_ID` uuid DEFAULT NULL,
  `Department_ID` uuid DEFAULT NULL,
  `Admission_ID` uuid DEFAULT NULL,
  `Encounter_Status_ID` uuid NOT NULL,
  `Encounter_Type_ID` uuid NOT NULL,
  `Visit_Reason` text NOT NULL,
  `Start_DateTime` datetime NOT NULL DEFAULT current_timestamp(),
  `End_DateTime` datetime DEFAULT NULL,
  `Created_DateTime` datetime NOT NULL DEFAULT current_timestamp(),
  `Updated_DateTime` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `encounter`
--

INSERT INTO `encounter` (`Encounter_ID`, `Patient_ID`, `Appointment_ID`, `Clinic_ID`, `Department_ID`, `Admission_ID`, `Encounter_Status_ID`, `Encounter_Type_ID`, `Visit_Reason`, `Start_DateTime`, `End_DateTime`, `Created_DateTime`, `Updated_DateTime`) VALUES
('e3881d46-2aee-5395-98f2-095ffe800e1a', '8e0c099f-fa3f-59d1-b61b-5c5c9bc85c81', 'a56e638d-eaa4-5b47-8da7-e36de1b63937', '22222222-2222-4222-8222-222222222101', NULL, NULL, '33333333-3333-4333-8333-333333333102', '33333333-3333-4333-8333-333333333001', 'Evaluation of intermittent exertional chest pain', '2026-11-06 09:32:00', '2026-11-06 09:58:00', '2026-11-06 16:08:54', '2026-11-06 16:08:54'),
('d8881a97-73e5-5fc9-9caf-12b7f11d4ed8', '62ba5fa4-ff5a-5ec2-ad49-5222403c815b', NULL, NULL, '11111111-1111-4111-8111-111111111403', 'f840b36d-d4f1-5dfe-931d-54a409b95940', '33333333-3333-4333-8333-333333333101', '33333333-3333-4333-8333-333333333002', 'Acute right iliac fossa abdominal pain', '2026-11-05 16:08:54', NULL, '2026-11-06 16:08:54', '2026-11-06 16:08:54'),
('c079d6e6-8ecb-5f3d-ba75-144b7d7bb0dd', 'fcedc819-97f9-5aa5-843a-adfe3be4cd55', NULL, NULL, '11111111-1111-4111-8111-111111111403', '38632887-2be8-5ccd-b352-0a320dbdd31e', '33333333-3333-4333-8333-333333333101', '33333333-3333-4333-8333-333333333002', 'Acute right iliac fossa abdominal pain', '2026-10-22 16:08:54', NULL, '2026-10-23 16:08:54', '2026-10-23 16:08:54'),
('99703a0a-6ce4-5de8-abd9-1bfc9c08cd15', 'c6d9b49e-ca63-58f4-a8a4-2df886a873a7', NULL, NULL, '11111111-1111-4111-8111-111111111403', '80c6bf50-d0f9-5d96-9a88-7e302ab6da2d', '33333333-3333-4333-8333-333333333101', '33333333-3333-4333-8333-333333333002', 'Acute right iliac fossa abdominal pain', '2026-11-19 16:08:54', NULL, '2026-11-20 16:08:54', '2026-11-20 16:08:54'),
('33333333-3333-4333-8333-333333333201', '99999999-9999-4999-8999-999999999401', '22222222-2222-4222-8222-222222222601', '22222222-2222-4222-8222-222222222101', NULL, NULL, '33333333-3333-4333-8333-333333333102', '33333333-3333-4333-8333-333333333001', 'Evaluation of intermittent exertional chest pain', '2026-12-04 09:32:00', '2026-12-04 09:58:00', '2026-12-04 16:08:54', '2026-12-04 16:08:54'),
('33333333-3333-4333-8333-333333333202', '99999999-9999-4999-8999-999999999402', NULL, NULL, '11111111-1111-4111-8111-111111111403', '77777777-7777-4777-8777-777777777001', '33333333-3333-4333-8333-333333333101', '33333333-3333-4333-8333-333333333002', 'Acute right iliac fossa abdominal pain', '2026-12-03 16:08:54', NULL, '2026-12-04 16:08:54', '2026-12-04 16:08:54'),
('cae83519-96ad-54cf-9085-385625c28766', 'e6b9b3e4-421e-5d08-8dc9-79d9ee718c72', NULL, NULL, '11111111-1111-4111-8111-111111111403', 'f3c466ae-4743-568a-855b-cdebcb75a8fe', '33333333-3333-4333-8333-333333333101', '33333333-3333-4333-8333-333333333002', 'Acute right iliac fossa abdominal pain', '2026-10-08 16:08:54', NULL, '2026-10-09 16:08:54', '2026-10-09 16:08:54'),
('2c21aa5c-e25d-5fff-9c3b-4dd191dd042a', '568c9f9a-4f52-584f-be0f-760e370e2209', '920425df-b959-5355-a543-e29348d7ce4d', '22222222-2222-4222-8222-222222222101', NULL, NULL, '33333333-3333-4333-8333-333333333102', '33333333-3333-4333-8333-333333333001', 'Evaluation of intermittent exertional chest pain', '2026-10-09 09:32:00', '2026-10-09 09:58:00', '2026-10-09 16:08:54', '2026-10-09 16:08:54'),
('4367c022-1a8f-5e82-8ec2-55133a152427', 'daae12cf-2a33-5259-9970-12c46e1773a1', 'a27bda6a-1a4b-5872-a4ea-b4d53900c438', '22222222-2222-4222-8222-222222222101', NULL, NULL, '33333333-3333-4333-8333-333333333102', '33333333-3333-4333-8333-333333333001', 'Evaluation of intermittent exertional chest pain', '2026-10-16 09:32:00', '2026-10-16 09:58:00', '2026-10-16 16:08:54', '2026-10-16 16:08:54'),
('7f26970d-3c5d-54e5-81fa-5f153017fac7', '0b3fae67-b299-571c-ad79-4250bc07deeb', NULL, NULL, '11111111-1111-4111-8111-111111111403', 'c2efbdb3-375c-57f8-a8d6-ec3eb3c448cd', '33333333-3333-4333-8333-333333333101', '33333333-3333-4333-8333-333333333002', 'Acute right iliac fossa abdominal pain', '2026-10-15 16:08:54', NULL, '2026-10-16 16:08:54', '2026-10-16 16:08:54'),
('9334c318-00d3-5549-a612-6035ed6b1b6b', 'bd3efb86-84e1-5871-a991-6b19e51aeefb', NULL, NULL, '11111111-1111-4111-8111-111111111403', '2c99009f-a50f-5a91-bda3-27727213b0a9', '33333333-3333-4333-8333-333333333101', '33333333-3333-4333-8333-333333333002', 'Acute right iliac fossa abdominal pain', '2026-11-26 16:08:54', NULL, '2026-11-27 16:08:54', '2026-11-27 16:08:54'),
('759b4e08-9cf1-5bfd-af46-6f91be85b8df', '8ac939fc-7096-52c5-8deb-e339cb55e764', NULL, NULL, '11111111-1111-4111-8111-111111111403', '068b4569-d222-56a3-9192-0d406e004cd3', '33333333-3333-4333-8333-333333333101', '33333333-3333-4333-8333-333333333002', 'Acute right iliac fossa abdominal pain', '2026-10-29 16:08:54', NULL, '2026-10-30 16:08:54', '2026-10-30 16:08:54'),
('e396c22e-d5d6-5284-b121-7b2966ec7df0', 'bff1f94b-3d9f-5bae-a802-cba74a710594', '86c242c4-bff8-5dc5-a53e-1876a9229b91', '22222222-2222-4222-8222-222222222101', NULL, NULL, '33333333-3333-4333-8333-333333333102', '33333333-3333-4333-8333-333333333001', 'Evaluation of intermittent exertional chest pain', '2026-11-20 09:32:00', '2026-11-20 09:58:00', '2026-11-20 16:08:54', '2026-11-20 16:08:54'),
('e0ab727f-bd39-543c-9cc8-7c96de4554d4', 'f1277ac9-fabf-5dd1-b912-f736e28de2d9', '3be4a464-0de6-591a-b3d9-77e53bf5d018', '22222222-2222-4222-8222-222222222101', NULL, NULL, '33333333-3333-4333-8333-333333333102', '33333333-3333-4333-8333-333333333001', 'Evaluation of intermittent exertional chest pain', '2026-11-27 09:32:00', '2026-11-27 09:58:00', '2026-11-27 16:08:54', '2026-11-27 16:08:54'),
('2d70ceaf-44d3-5ae5-bcd2-8efb74ff45c5', 'af49eb84-9b42-5bc6-9f87-620df8ced562', 'f22ea036-d08e-5b7f-a750-fda3de6a3093', '22222222-2222-4222-8222-222222222101', NULL, NULL, '33333333-3333-4333-8333-333333333102', '33333333-3333-4333-8333-333333333001', 'Evaluation of intermittent exertional chest pain', '2026-11-13 09:32:00', '2026-11-13 09:58:00', '2026-11-13 16:08:54', '2026-11-13 16:08:54'),
('9b6578ed-2395-57bd-8ef5-91467f47136f', '1c1c7255-8bdb-5586-a35a-ace50ff952e2', 'ce9bb87b-e557-563a-bdc5-f645db0bca6c', '22222222-2222-4222-8222-222222222101', NULL, NULL, '33333333-3333-4333-8333-333333333102', '33333333-3333-4333-8333-333333333001', 'Evaluation of intermittent exertional chest pain', '2026-10-30 09:32:00', '2026-10-30 09:58:00', '2026-10-30 16:08:54', '2026-10-30 16:08:54'),
('58b77cf6-1eff-5660-96cc-c9ae41209eb2', '977e7af8-8696-5a49-adc7-a50733f48e91', NULL, NULL, '11111111-1111-4111-8111-111111111403', 'edd397bd-4e7e-59dc-beef-3c5fd4787adb', '33333333-3333-4333-8333-333333333101', '33333333-3333-4333-8333-333333333002', 'Acute right iliac fossa abdominal pain', '2026-11-12 16:08:54', NULL, '2026-11-13 16:08:54', '2026-11-13 16:08:54'),
('a47681ff-9790-56eb-8727-d51c79927895', 'de37636d-7a37-5a7a-83af-5ecfd97d164d', '3f5b76b3-f5be-58c9-8c54-5e9a2fc09115', '22222222-2222-4222-8222-222222222101', NULL, NULL, '33333333-3333-4333-8333-333333333102', '33333333-3333-4333-8333-333333333001', 'Evaluation of intermittent exertional chest pain', '2026-10-23 09:32:00', '2026-10-23 09:58:00', '2026-10-23 16:08:54', '2026-10-23 16:08:54');

-- --------------------------------------------------------

--
-- Table structure for table `encounter_diagnosis`
--

CREATE TABLE `encounter_diagnosis` (
  `Encounter_Diagnosis_ID` uuid NOT NULL DEFAULT uuid(),
  `Encounter_ID` uuid NOT NULL,
  `Diagnosis_ID` uuid NOT NULL,
  `Diagnosis_Notes` text DEFAULT NULL,
  `Diagnosis_DateTime` datetime NOT NULL DEFAULT current_timestamp(),
  `Updated_DateTime` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `encounter_diagnosis`
--

INSERT INTO `encounter_diagnosis` (`Encounter_Diagnosis_ID`, `Encounter_ID`, `Diagnosis_ID`, `Diagnosis_Notes`, `Diagnosis_DateTime`, `Updated_DateTime`) VALUES
('2873fd91-f77f-58f0-b520-0ae3351d2c42', '9334c318-00d3-5549-a612-6035ed6b1b6b', '725e2286-a30e-5616-8898-4f2d0acf1495', 'Confirmed acute appendicitis; scheduled for emergency appendicectomy', '2026-11-27 16:08:55', '2026-11-27 16:08:55'),
('192755b4-4cf1-5074-aa46-0e6cddbbde92', 'c079d6e6-8ecb-5f3d-ba75-144b7d7bb0dd', '7e51ead6-50d3-5c91-8270-af86968c7d8d', 'Confirmed acute appendicitis; scheduled for emergency appendicectomy', '2026-10-23 16:08:55', '2026-10-23 16:08:55'),
('96b8ca03-2860-5daa-9370-10238a028554', 'a47681ff-9790-56eb-8727-d51c79927895', '5bd02ee7-a00c-50c9-994d-76fe5b336bc7', 'Working diagnosis of stable angina pending angiogram', '2026-10-23 16:08:55', '2026-10-23 16:08:55'),
('c2144095-22d7-52d6-bec2-14016188b4b5', 'e396c22e-d5d6-5284-b121-7b2966ec7df0', 'faee6b25-de1a-55db-b58e-0cebfe03fb49', 'Working diagnosis of stable angina pending angiogram', '2026-11-20 16:08:55', '2026-11-20 16:08:55'),
('937918b9-b4df-5298-8fa8-158e81548f16', 'd8881a97-73e5-5fc9-9caf-12b7f11d4ed8', '25030f29-b4bb-53dc-8a5a-76b3fec828e1', 'Confirmed acute appendicitis; scheduled for emergency appendicectomy', '2026-11-06 16:08:55', '2026-11-06 16:08:55'),
('8a28dd06-d34c-5d1c-8f83-2579dc973866', '4367c022-1a8f-5e82-8ec2-55133a152427', '9e4dd198-a580-5806-bc3e-2d8d47298847', 'Working diagnosis of stable angina pending angiogram', '2026-10-16 16:08:55', '2026-10-16 16:08:55'),
('c0c46086-780f-52db-ab8f-26cc8e84019c', '7f26970d-3c5d-54e5-81fa-5f153017fac7', 'c2628ec9-ebef-5fef-b218-ff1e9235d4d1', 'Confirmed acute appendicitis; scheduled for emergency appendicectomy', '2026-10-16 16:08:55', '2026-10-16 16:08:55'),
('33333333-3333-4333-8333-333333333701', '33333333-3333-4333-8333-333333333201', 'd7986d42-59e3-5421-a372-2da54f9a21ff', 'Working diagnosis of stable angina pending angiogram', '2026-12-04 16:08:55', '2026-12-04 16:08:55'),
('33333333-3333-4333-8333-333333333702', '33333333-3333-4333-8333-333333333202', '6a64289d-9cbd-530a-8715-44fc5680cd89', 'Confirmed acute appendicitis; scheduled for emergency appendicectomy', '2026-12-04 16:08:55', '2026-12-04 16:08:55'),
('eef93c8b-92d9-52d8-8146-513605f797b5', '99703a0a-6ce4-5de8-abd9-1bfc9c08cd15', 'cf81f810-397d-5fc3-acde-b7f284ccd1db', 'Confirmed acute appendicitis; scheduled for emergency appendicectomy', '2026-11-20 16:08:55', '2026-11-20 16:08:55'),
('994fc6a3-520d-5ab4-8e06-5189fbb5de5b', 'cae83519-96ad-54cf-9085-385625c28766', '9e04ba44-5ac3-58e8-a8f5-61aac20df2dd', 'Confirmed acute appendicitis; scheduled for emergency appendicectomy', '2026-10-09 16:08:55', '2026-10-09 16:08:55'),
('ca830654-158f-53ac-a3e5-53c2e53adfdc', '9b6578ed-2395-57bd-8ef5-91467f47136f', 'a0bf181f-3e06-5064-983a-fe6bfa8c0003', 'Working diagnosis of stable angina pending angiogram', '2026-10-30 16:08:55', '2026-10-30 16:08:55'),
('b21ac77d-2280-594b-96d0-6fee65e19fa8', '2c21aa5c-e25d-5fff-9c3b-4dd191dd042a', 'ceee1597-7af9-5f08-a099-58918d90e68a', 'Working diagnosis of stable angina pending angiogram', '2026-10-09 16:08:55', '2026-10-09 16:08:55'),
('7e770937-a8e1-5d71-9542-7824a863c07e', '2d70ceaf-44d3-5ae5-bcd2-8efb74ff45c5', 'ada393ff-5df1-5cc3-96ef-166190b9005e', 'Working diagnosis of stable angina pending angiogram', '2026-11-13 16:08:55', '2026-11-13 16:08:55'),
('4c23c29a-129b-5212-92fc-8984ca7dc57c', 'e3881d46-2aee-5395-98f2-095ffe800e1a', '9075d327-833c-5077-acc7-32eb5472b309', 'Working diagnosis of stable angina pending angiogram', '2026-11-06 16:08:55', '2026-11-06 16:08:55'),
('edb7d0d0-16be-5e63-b3ac-acf5c0ea5907', '759b4e08-9cf1-5bfd-af46-6f91be85b8df', '7f8d3174-2e97-5360-a2e8-2c8846237f76', 'Confirmed acute appendicitis; scheduled for emergency appendicectomy', '2026-10-30 16:08:55', '2026-10-30 16:08:55'),
('b3b9bc54-98e9-535b-813e-ec76bf925349', '58b77cf6-1eff-5660-96cc-c9ae41209eb2', '4cd502f0-04d6-5178-8465-c29b248baf47', 'Confirmed acute appendicitis; scheduled for emergency appendicectomy', '2026-11-13 16:08:55', '2026-11-13 16:08:55'),
('c0403d30-70c9-597f-a541-fa991487d7a9', 'e0ab727f-bd39-543c-9cc8-7c96de4554d4', 'f108ec09-2601-5782-a4e9-91e752162f69', 'Working diagnosis of stable angina pending angiogram', '2026-11-27 16:08:55', '2026-11-27 16:08:55');

-- --------------------------------------------------------

--
-- Table structure for table `encounter_notes`
--

CREATE TABLE `encounter_notes` (
  `Encounter_Notes_ID` uuid NOT NULL DEFAULT uuid(),
  `Encounter_ID` uuid NOT NULL,
  `Note_Type_ID` uuid NOT NULL,
  `Notes` text NOT NULL,
  `Staff_ID` uuid NOT NULL,
  `Created_DateTime` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `encounter_notes`
--

INSERT INTO `encounter_notes` (`Encounter_Notes_ID`, `Encounter_ID`, `Note_Type_ID`, `Notes`, `Staff_ID`, `Created_DateTime`) VALUES
('605391a0-cbcb-5d8b-b71e-044c6c1087d0', 'e3881d46-2aee-5395-98f2-095ffe800e1a', '33333333-3333-4333-8333-333333333601', 'Avoid heavy exertion until stress ECG and coronary angiogram review.', '2dfc4226-afb1-507c-8912-52999078bd43', '2026-11-06 16:08:54'),
('33333333-3333-4333-8333-333333333611', '33333333-3333-4333-8333-333333333201', '33333333-3333-4333-8333-333333333601', 'Avoid heavy exertion until stress ECG and coronary angiogram review.', '88888888-8888-4888-8888-888888888001', '2026-12-04 16:08:54'),
('cc6cb3af-7051-5b1c-b292-4649f9791b12', '2c21aa5c-e25d-5fff-9c3b-4dd191dd042a', '33333333-3333-4333-8333-333333333601', 'Avoid heavy exertion until stress ECG and coronary angiogram review.', '3f90805f-0c6b-5461-a5eb-a8719fc4df7f', '2026-10-09 16:08:54'),
('85b40a71-7175-53a2-b3dc-638ceea7fa3f', 'a47681ff-9790-56eb-8727-d51c79927895', '33333333-3333-4333-8333-333333333601', 'Avoid heavy exertion until stress ECG and coronary angiogram review.', '7055f698-1bd4-5a6f-a1f2-ca4a370749f7', '2026-10-23 16:08:54'),
('57d15c03-ac87-53fd-a7ad-63a7ed547e51', '2d70ceaf-44d3-5ae5-bcd2-8efb74ff45c5', '33333333-3333-4333-8333-333333333601', 'Avoid heavy exertion until stress ECG and coronary angiogram review.', '1f5f4520-2859-5adc-b901-95d11afd062f', '2026-11-13 16:08:54'),
('13320cc8-da9b-5300-897a-69180cc3c952', '4367c022-1a8f-5e82-8ec2-55133a152427', '33333333-3333-4333-8333-333333333601', 'Avoid heavy exertion until stress ECG and coronary angiogram review.', '3ff9a113-ca51-516f-9b43-6223e3201005', '2026-10-16 16:08:54'),
('46b77063-5873-5f9f-8184-c285f0767db1', 'e396c22e-d5d6-5284-b121-7b2966ec7df0', '33333333-3333-4333-8333-333333333601', 'Avoid heavy exertion until stress ECG and coronary angiogram review.', '54a1ebfc-149a-57fe-b365-162094f2bf7b', '2026-11-20 16:08:54'),
('2f2f6a1f-64be-56ed-a84e-c9a2211077ac', 'e0ab727f-bd39-543c-9cc8-7c96de4554d4', '33333333-3333-4333-8333-333333333601', 'Avoid heavy exertion until stress ECG and coronary angiogram review.', '0de551c5-542b-5e52-8406-4aa74ae5ef76', '2026-11-27 16:08:54'),
('db72c703-9544-5c8f-bb96-e457fe43f675', '9b6578ed-2395-57bd-8ef5-91467f47136f', '33333333-3333-4333-8333-333333333601', 'Avoid heavy exertion until stress ECG and coronary angiogram review.', '51c8a694-844a-5139-ab7a-759de0d60f83', '2026-10-30 16:08:54');

-- --------------------------------------------------------

--
-- Table structure for table `encounter_staff`
--

CREATE TABLE `encounter_staff` (
  `Encounter_Staff_ID` uuid NOT NULL DEFAULT uuid(),
  `Encounter_ID` uuid NOT NULL,
  `Staff_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `encounter_staff`
--

INSERT INTO `encounter_staff` (`Encounter_Staff_ID`, `Encounter_ID`, `Staff_ID`) VALUES
('3c624614-be65-5305-98b8-97623dc52128', 'e3881d46-2aee-5395-98f2-095ffe800e1a', '2dfc4226-afb1-507c-8912-52999078bd43'),
('520c642e-6ab5-5838-b9c6-5542cd42574b', 'd8881a97-73e5-5fc9-9caf-12b7f11d4ed8', 'f40e0fe0-ce28-5137-9d96-af6d3a054365'),
('85c9f595-2621-5880-9121-f27114cf571d', 'c079d6e6-8ecb-5f3d-ba75-144b7d7bb0dd', '9f4276f3-a220-582b-89ce-bd5ea1ef8045'),
('65356018-68ca-52e8-881e-ad070a57d7bc', '99703a0a-6ce4-5de8-abd9-1bfc9c08cd15', '2934bbbe-2ec4-55f3-b4b5-fe9d8c451b4f'),
('33333333-3333-4333-8333-333333333301', '33333333-3333-4333-8333-333333333201', '88888888-8888-4888-8888-888888888001'),
('33333333-3333-4333-8333-333333333302', '33333333-3333-4333-8333-333333333202', '88888888-8888-4888-8888-888888888002'),
('235fae84-15d8-538e-b0fe-4d258bca73c3', 'cae83519-96ad-54cf-9085-385625c28766', 'c056220a-f95e-5e8a-b211-245933f08607'),
('d47c3639-ac34-53cc-bdcd-06a385e99db7', '2c21aa5c-e25d-5fff-9c3b-4dd191dd042a', '3f90805f-0c6b-5461-a5eb-a8719fc4df7f'),
('851a192b-eddf-548b-a655-dde1c566bb29', '4367c022-1a8f-5e82-8ec2-55133a152427', '3ff9a113-ca51-516f-9b43-6223e3201005'),
('8dabf62e-7507-56a6-8900-8674c95d92dc', '7f26970d-3c5d-54e5-81fa-5f153017fac7', 'ddc42dfb-ea7a-570d-b3da-779d415623dd'),
('d07a9dfe-be9b-5cd0-86a5-8fe5c5cf78ea', '9334c318-00d3-5549-a612-6035ed6b1b6b', 'afe48677-19a1-5551-b463-7c288a7e8213'),
('7b0dbbfb-b8e7-5807-93e1-49efc08a4496', '759b4e08-9cf1-5bfd-af46-6f91be85b8df', 'e18e02fe-b7cd-57c2-b073-b9883e8b2344'),
('a2bd8af5-866f-56ed-a5dc-36b445a0709f', 'e396c22e-d5d6-5284-b121-7b2966ec7df0', '54a1ebfc-149a-57fe-b365-162094f2bf7b'),
('85d4ffb8-4d7d-567f-8e93-4cb24b3830d0', 'e0ab727f-bd39-543c-9cc8-7c96de4554d4', '0de551c5-542b-5e52-8406-4aa74ae5ef76'),
('41398e14-c171-5f97-a003-1f23084ddf8b', '2d70ceaf-44d3-5ae5-bcd2-8efb74ff45c5', '1f5f4520-2859-5adc-b901-95d11afd062f'),
('bb58b37e-2b67-5730-a76b-5fb6dd090d6e', '9b6578ed-2395-57bd-8ef5-91467f47136f', '51c8a694-844a-5139-ab7a-759de0d60f83'),
('4e8290ad-2cfd-54fe-9204-077648b34384', '58b77cf6-1eff-5660-96cc-c9ae41209eb2', '36329177-aca3-5ce2-abc2-fb07810275fc'),
('60662770-95cc-5c21-b141-3a6abb66a34d', 'a47681ff-9790-56eb-8727-d51c79927895', '7055f698-1bd4-5a6f-a1f2-ca4a370749f7');

-- --------------------------------------------------------

--
-- Table structure for table `encounter_status`
--

CREATE TABLE `encounter_status` (
  `Encounter_Status_ID` uuid NOT NULL DEFAULT uuid(),
  `Encounter_Status` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `encounter_status`
--

INSERT INTO `encounter_status` (`Encounter_Status_ID`, `Encounter_Status`) VALUES
('800bdeaf-e413-529d-8e3a-47207f1e39cc', 'Cancelled'),
('33333333-3333-4333-8333-333333333102', 'Completed'),
('33333333-3333-4333-8333-333333333101', 'In-Progress');

-- --------------------------------------------------------

--
-- Table structure for table `encounter_type`
--

CREATE TABLE `encounter_type` (
  `Encounter_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `Encounter_Type` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `encounter_type`
--

INSERT INTO `encounter_type` (`Encounter_Type_ID`, `Encounter_Type`) VALUES
('33333333-3333-4333-8333-333333333002', 'Emergency Attendance'),
('33333333-3333-4333-8333-333333333001', 'Outpatient Clinic');

-- --------------------------------------------------------

--
-- Table structure for table `encounter_vitals`
--

CREATE TABLE `encounter_vitals` (
  `Encounter_Vitals_ID` uuid NOT NULL DEFAULT uuid(),
  `Encounter_ID` uuid NOT NULL,
  `Heart_Rate` int(11) DEFAULT NULL,
  `Systolic_BP` int(11) DEFAULT NULL,
  `Diastolic_BP` int(11) DEFAULT NULL,
  `Temperature` decimal(4,1) DEFAULT NULL,
  `Weight` decimal(5,2) DEFAULT NULL,
  `Height` decimal(5,2) DEFAULT NULL,
  `Oxygen_Saturation` int(11) DEFAULT NULL,
  `Breathing_Rate` int(11) DEFAULT NULL,
  `Staff_ID` uuid NOT NULL,
  `Recorded_At_DateTime` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `encounter_vitals`
--

INSERT INTO `encounter_vitals` (`Encounter_Vitals_ID`, `Encounter_ID`, `Heart_Rate`, `Systolic_BP`, `Diastolic_BP`, `Temperature`, `Weight`, `Height`, `Oxygen_Saturation`, `Breathing_Rate`, `Staff_ID`, `Recorded_At_DateTime`) VALUES
('0512d5f2-8cf8-5881-be28-087f46f8718a', '58b77cf6-1eff-5660-96cc-c9ae41209eb2', 92, 118, 76, 38.3, 75.00, 171.00, 97, 20, '36329177-aca3-5ce2-abc2-fb07810275fc', '2026-11-13 16:08:54'),
('2cb079a0-ef9f-5afb-8bf2-289795a42aa7', '7f26970d-3c5d-54e5-81fa-5f153017fac7', 104, 118, 76, 38.3, 83.00, 183.00, 97, 20, 'ddc42dfb-ea7a-570d-b3da-779d415623dd', '2026-10-16 16:08:54'),
('33333333-3333-4333-8333-333333333401', '33333333-3333-4333-8333-333333333201', 78, 134, 84, 36.8, 72.40, 168.50, 98, 16, '88888888-8888-4888-8888-888888888001', '2026-12-04 16:08:54'),
('33333333-3333-4333-8333-333333333402', '33333333-3333-4333-8333-333333333202', 104, 118, 76, 38.3, 81.00, 179.00, 97, 20, '88888888-8888-4888-8888-888888888002', '2026-12-04 16:08:54'),
('1569d9b7-59a4-53a7-b146-38b971ee913a', '9334c318-00d3-5549-a612-6035ed6b1b6b', 86, 118, 76, 38.3, 71.00, 165.00, 97, 20, 'afe48677-19a1-5551-b463-7c288a7e8213', '2026-11-27 16:08:54'),
('a2994405-7659-5c5e-944e-4d26121b31a6', '2c21aa5c-e25d-5fff-9c3b-4dd191dd042a', 92, 134, 84, 36.8, 76.00, 179.00, 98, 16, '3f90805f-0c6b-5461-a5eb-a8719fc4df7f', '2026-10-09 16:08:54'),
('e285558a-33a2-530f-b7f6-571dd795f083', 'e3881d46-2aee-5395-98f2-095ffe800e1a', 80, 134, 84, 36.8, 68.00, 167.00, 98, 16, '2dfc4226-afb1-507c-8912-52999078bd43', '2026-11-06 16:08:54'),
('bde826b4-8b5d-5ca2-8a04-882ae43cabc4', 'cae83519-96ad-54cf-9085-385625c28766', 107, 118, 76, 38.3, 85.00, 186.00, 97, 20, 'c056220a-f95e-5e8a-b211-245933f08607', '2026-10-09 16:08:54'),
('50c46492-fef4-5ead-9b08-99f5748feffb', 'd8881a97-73e5-5fc9-9caf-12b7f11d4ed8', 95, 118, 76, 38.3, 77.00, 174.00, 97, 20, 'f40e0fe0-ce28-5137-9d96-af6d3a054365', '2026-11-06 16:08:54'),
('cbab6af9-2e99-5275-92d2-a0874ac48027', 'e396c22e-d5d6-5284-b121-7b2966ec7df0', 74, 134, 84, 36.8, 64.00, 161.00, 98, 16, '54a1ebfc-149a-57fe-b365-162094f2bf7b', '2026-11-20 16:08:54'),
('8d2d5cef-4850-5d1e-aba1-b2b830b06c06', '759b4e08-9cf1-5bfd-af46-6f91be85b8df', 98, 118, 76, 38.3, 79.00, 177.00, 97, 20, 'e18e02fe-b7cd-57c2-b073-b9883e8b2344', '2026-10-30 16:08:54'),
('b69c1ab5-b04e-57cf-b8d0-be1ff3521172', 'c079d6e6-8ecb-5f3d-ba75-144b7d7bb0dd', 101, 118, 76, 38.3, 81.00, 180.00, 97, 20, '9f4276f3-a220-582b-89ce-bd5ea1ef8045', '2026-10-23 16:08:54'),
('8a659f33-48bd-5a98-ad8a-c9ee28cb549f', 'e0ab727f-bd39-543c-9cc8-7c96de4554d4', 71, 134, 84, 36.8, 62.00, 158.00, 98, 16, '0de551c5-542b-5e52-8406-4aa74ae5ef76', '2026-11-27 16:08:54'),
('8636ceb0-9032-506c-8f61-e2e26667b4f1', '9b6578ed-2395-57bd-8ef5-91467f47136f', 83, 134, 84, 36.8, 70.00, 170.00, 98, 16, '51c8a694-844a-5139-ab7a-759de0d60f83', '2026-10-30 16:08:54'),
('28ff6183-15cd-598e-b646-efddb2cefefa', '2d70ceaf-44d3-5ae5-bcd2-8efb74ff45c5', 77, 134, 84, 36.8, 66.00, 164.00, 98, 16, '1f5f4520-2859-5adc-b901-95d11afd062f', '2026-11-13 16:08:54'),
('495d470f-0c5a-5319-aaa0-f37425d775f6', 'a47681ff-9790-56eb-8727-d51c79927895', 86, 134, 84, 36.8, 72.00, 173.00, 98, 16, '7055f698-1bd4-5a6f-a1f2-ca4a370749f7', '2026-10-23 16:08:54'),
('998e5e43-5e11-5d24-868b-f62413ecb4d6', '4367c022-1a8f-5e82-8ec2-55133a152427', 89, 134, 84, 36.8, 74.00, 176.00, 98, 16, '3ff9a113-ca51-516f-9b43-6223e3201005', '2026-10-16 16:08:54'),
('cf001ab4-9495-567d-a3c2-fb7be310c499', '99703a0a-6ce4-5de8-abd9-1bfc9c08cd15', 89, 118, 76, 38.3, 73.00, 168.00, 97, 20, '2934bbbe-2ec4-55f3-b4b5-fe9d8c451b4f', '2026-11-20 16:08:54');

-- --------------------------------------------------------

--
-- Table structure for table `facility`
--

CREATE TABLE `facility` (
  `Facility_ID` uuid NOT NULL DEFAULT uuid(),
  `Facility_Name` varchar(150) NOT NULL,
  `Speciality_ID` uuid NOT NULL,
  `Street_Address` varchar(255) NOT NULL,
  `Town_City` varchar(100) NOT NULL,
  `Postcode` varchar(10) NOT NULL,
  `Facility_Phone_Number` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `facility`
--

INSERT INTO `facility` (`Facility_ID`, `Facility_Name`, `Speciality_ID`, `Street_Address`, `Town_City`, `Postcode`, `Facility_Phone_Number`) VALUES
('11111111-1111-4111-8111-111111111101', 'Addenbrooke\'s General Hospital', '11111111-1111-4111-8111-111111111001', 'Hills Road', 'Cambridge', 'CB2 0QQ', '+44 1223 245151'),
('11111111-1111-4111-8111-111111111102', 'Royal Papworth Heart Centre', '11111111-1111-4111-8111-111111111001', 'Papworth Road', 'Cambridge', 'CB2 0AY', '+44 1223 638000');

-- --------------------------------------------------------

--
-- Table structure for table `file_storage`
--

CREATE TABLE `file_storage` (
  `File_Storage_ID` uuid NOT NULL DEFAULT uuid(),
  `User_ID` uuid DEFAULT NULL,
  `File_Type_ID` uuid NOT NULL,
  `File_Size` bigint(10) UNSIGNED NOT NULL,
  `Storage_Key` text NOT NULL,
  `Created_At_DateTime` datetime NOT NULL DEFAULT current_timestamp(),
  `Update_DateTime` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `file_storage`
--

INSERT INTO `file_storage` (`File_Storage_ID`, `User_ID`, `File_Type_ID`, `File_Size`, `Storage_Key`, `Created_At_DateTime`, `Update_DateTime`) VALUES
('78682945-006b-5e6a-bc4d-2b87112654ae', 'db80ad20-5bc6-529b-a1c1-0f3824037001', '00000000-0000-0000-0000-000000000000', 2048, 'demo/invoices/cohort_02.pdf', '2026-11-20 16:40:03', '2026-11-20 17:40:03'),
('bee29526-c9b6-566d-948b-44df4e21c9aa', '29c3cde8-a83a-53fa-99d8-70ec7e816bca', '00000000-0000-0000-0000-000000000000', 2048, 'demo/invoices/cohort_03.pdf', '2026-11-13 16:40:03', '2026-11-13 17:40:03'),
('2caeab95-34dc-5aa6-a78b-6bb3aae9d99c', '61acc928-f85f-52ff-8678-36098a5a0444', '00000000-0000-0000-0000-000000000000', 2048, 'demo/invoices/cohort_08.pdf', '2026-10-09 16:40:03', '2026-10-09 17:40:03'),
('6bd2ef4d-04c2-50b5-8561-763563cad352', 'de9752d8-4039-5e06-a9d7-82c8ffbeab54', '00000000-0000-0000-0000-000000000000', 2048, 'demo/invoices/cohort_06.pdf', '2026-10-23 16:40:03', '2026-10-23 17:40:03'),
('982c7255-9d16-5024-979a-c36ccc85e345', 'e5df0a03-441e-5730-b295-67e75549d1bb', '00000000-0000-0000-0000-000000000000', 2048, 'demo/invoices/cohort_05.pdf', '2026-10-30 16:40:03', '2026-10-30 17:40:03'),
('37d62a18-488b-5db7-9a03-c6c8106cd9ef', '42fa15d9-be58-53e0-b333-cde89d7b576c', '00000000-0000-0000-0000-000000000000', 2048, 'demo/invoices/cohort_01.pdf', '2026-11-27 16:40:03', '2026-11-27 17:40:03'),
('e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e021', '99999999-9999-4999-8999-999999999203', '00000000-0000-0000-0000-000000000000', 2048, 'invoices/2026/cardiology_consult_240.pdf', '2026-12-04 16:40:03', '2026-12-04 17:40:03'),
('aba4887f-4c01-5ad5-b80a-ebba65be712e', 'b83a9bd3-6653-5b68-a26a-628fa8790211', '00000000-0000-0000-0000-000000000000', 2048, 'demo/invoices/cohort_04.pdf', '2026-11-06 16:40:03', '2026-11-06 17:40:03'),
('342d2152-87ae-5f20-8575-fe0b703d7d0b', '417a945c-fa61-5c0a-b785-6a461aeb2036', '00000000-0000-0000-0000-000000000000', 2048, 'demo/invoices/cohort_07.pdf', '2026-10-16 16:40:03', '2026-10-16 17:40:03');

-- --------------------------------------------------------

--
-- Table structure for table `file_type`
--

CREATE TABLE `file_type` (
  `File_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `File_Type` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `file_type`
--

INSERT INTO `file_type` (`File_Type_ID`, `File_Type`) VALUES
('00000000-0000-0000-0000-000000000000', '.txt');

-- --------------------------------------------------------

--
-- Table structure for table `first_responders`
--

CREATE TABLE `first_responders` (
  `First_Responder_ID` uuid NOT NULL DEFAULT uuid(),
  `Staff_ID` uuid NOT NULL,
  `Responder_type_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `first_responders`
--

INSERT INTO `first_responders` (`First_Responder_ID`, `Staff_ID`, `Responder_type_ID`) VALUES
('bb2c78fb-ff3c-5daf-ae7b-129bc29eb3a3', '9f4276f3-a220-582b-89ce-bd5ea1ef8045', '09b47933-ee5a-11f1-967a-5811223facac'),
('ca8520a7-2bbc-5504-b2d6-192e2ec56019', 'e18e02fe-b7cd-57c2-b073-b9883e8b2344', '09b47933-ee5a-11f1-967a-5811223facac'),
('52a32225-01fc-5d92-9b8b-2bb52fa916c7', 'afe48677-19a1-5551-b463-7c288a7e8213', '09b47933-ee5a-11f1-967a-5811223facac'),
('b8f9ecc5-c9a4-52f8-a692-512f66c51686', '88888888-8888-4888-8888-888888888002', '09b47933-ee5a-11f1-967a-5811223facac'),
('5dfeb499-89e3-5541-bd8d-69c4cce152fb', 'c056220a-f95e-5e8a-b211-245933f08607', '09b47933-ee5a-11f1-967a-5811223facac'),
('730e07b9-f6d8-5375-9a60-806b4b6d09d1', '2934bbbe-2ec4-55f3-b4b5-fe9d8c451b4f', '09b47933-ee5a-11f1-967a-5811223facac'),
('7f3ee7a4-c415-5682-8986-8b2f94ac50e0', 'f40e0fe0-ce28-5137-9d96-af6d3a054365', '09b47933-ee5a-11f1-967a-5811223facac'),
('5ec358a4-12bb-55ca-8a3f-b675f8f7bcb7', 'ddc42dfb-ea7a-570d-b3da-779d415623dd', '09b47933-ee5a-11f1-967a-5811223facac'),
('237dd36e-d03b-5fc0-b557-d157114f8927', '36329177-aca3-5ce2-abc2-fb07810275fc', '09b47933-ee5a-11f1-967a-5811223facac');

-- --------------------------------------------------------

--
-- Table structure for table `first_responders_type`
--

CREATE TABLE `first_responders_type` (
  `Responder_type_ID` uuid NOT NULL DEFAULT uuid(),
  `Responder_type_name` varchar(100) NOT NULL,
  `Responder_description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `first_responders_type`
--

INSERT INTO `first_responders_type` (`Responder_type_ID`, `Responder_type_name`, `Responder_description`) VALUES
('09b468d3-ee5a-11f1-967a-5811223facac', 'EMR', 'Emergency Medical Responder'),
('09b47311-ee5a-11f1-967a-5811223facac', 'EMT', 'Emergency Medical Technician'),
('09b47670-ee5a-11f1-967a-5811223facac', 'AEMT', 'Advanced Emergency Medical Technician'),
('09b47933-ee5a-11f1-967a-5811223facac', 'Paramedic', 'Provides advanced emergency medical care'),
('09b479b3-ee5a-11f1-967a-5811223facac', 'HEMS', 'Helicopter Emergency Medical Service'),
('09b47a0a-ee5a-11f1-967a-5811223facac', 'Hazmat Team', 'Responds to hazardous material incidents'),
('09b47a59-ee5a-11f1-967a-5811223facac', 'Specialist Rescue Team', 'Performs specialist rescue operations');

-- --------------------------------------------------------

--
-- Table structure for table `floor`
--

CREATE TABLE `floor` (
  `Floor_ID` uuid NOT NULL DEFAULT uuid(),
  `Floor_Number` int(11) NOT NULL,
  `Building_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `floor`
--

INSERT INTO `floor` (`Floor_ID`, `Floor_Number`, `Building_ID`) VALUES
('11111111-1111-4111-8111-111111111301', 0, '11111111-1111-4111-8111-111111111201'),
('11111111-1111-4111-8111-111111111302', 2, '11111111-1111-4111-8111-111111111201'),
('11111111-1111-4111-8111-111111111303', 1, '11111111-1111-4111-8111-111111111202');

-- --------------------------------------------------------

--
-- Table structure for table `follow_up_test_chain`
--

CREATE TABLE `follow_up_test_chain` (
  `Test_chain_ID` uuid NOT NULL,
  `Laboratory_test_info_ID` uuid NOT NULL,
  `Laboratory_order_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `follow_up_test_chain`
--

INSERT INTO `follow_up_test_chain` (`Test_chain_ID`, `Laboratory_test_info_ID`, `Laboratory_order_ID`) VALUES
('31c13bd8-00af-5031-a725-089021ad2df7', 'fbdcf82a-2d5e-51fc-8488-ccde7c58c4d9', '2d70ff16-3d9b-5bee-aba1-d1fae86b4f20'),
('31c13bd8-00af-5031-a725-089021ad2df7', '1ef42dd0-b25b-5b16-92af-e3d475e698c6', 'dec52854-8d0c-5975-a57a-9864c009c94a'),
('6ddae58e-8a46-5eee-8857-0fd78d8aa0f5', '3ac703bf-2c62-529d-b6c9-02ce3c26f1c8', '96dd2ed5-6dd5-548c-8c32-9dd6e0c55e9b'),
('6ddae58e-8a46-5eee-8857-0fd78d8aa0f5', 'f65db636-c142-59f7-ba4d-d3877791debb', 'ea0c6042-6bef-58ed-a059-90b28a1955bb'),
('d806cd11-96b3-5b81-8cdb-824bebb79614', '7a8c1931-94fb-5edd-8f50-44334a9c8c28', '0e75a594-a80a-53ca-b6e6-dd6f7c93eb5b'),
('d806cd11-96b3-5b81-8cdb-824bebb79614', '7c29204c-1b47-50ae-9274-e6266924b12b', '5211e669-2de1-509e-acb6-33cfdd0eee16'),
('ccf868ce-b0b6-59e3-9186-b71e38b08cd1', 'd81890fe-0b7c-5241-820c-66e4999116fc', '6d0ca89d-fb71-5790-84e1-1d43c62716c1'),
('ccf868ce-b0b6-59e3-9186-b71e38b08cd1', '58411ef8-8d0f-5d76-aac0-f8a4825e6d59', '32b9a2bb-7a9b-597f-a270-f4c43863c559'),
('fb5bbee2-6515-55a3-bc80-ba694c194689', '20484373-283e-5c0e-8a3e-97031319ae4a', '7d975fa2-45a8-5e6e-973b-b62bea33154c'),
('fb5bbee2-6515-55a3-bc80-ba694c194689', '081a73ce-673d-5d8e-898c-e4d3f0e524d6', 'c477e593-db4e-5252-9896-78a6de6eeabe'),
('cdcdcdcd-cdcd-4cdc-8cdc-cdcdcdcdcd11', 'cdcdcdcd-cdcd-4cdc-8cdc-cdcdcdcdcd01', 'cdcdcdcd-cdcd-4cdc-8cdc-cdcdcdcdcd21'),
('6e677bbc-15a1-5d0a-9200-ce6a189370ef', 'd522aa22-8470-5bc4-bed6-91d8aa9c2826', 'cc864822-081e-58ac-85c7-6356ea252101'),
('6e677bbc-15a1-5d0a-9200-ce6a189370ef', 'c8fa38cb-c415-5a84-9123-eaa983fad61b', '3ea18f3d-8d51-57b6-94ca-0de1ee655f67'),
('6d8aa195-33ba-5a02-a9fa-e70b990c49d5', 'ec214598-c903-5754-abb1-3e422e3401c9', '2cd9fd3e-62f3-5675-a5db-5b41fa2f4b96'),
('6d8aa195-33ba-5a02-a9fa-e70b990c49d5', 'a48e01b1-cbc3-5d83-bfdf-433c9c59349b', '0cc981ee-0671-5c7a-bfb7-e61fca50df67'),
('0799ca23-0267-5087-9233-e9ef406ac949', 'e885b8a9-9278-549c-82ba-6f9e2c6ac279', '5e1c8ca7-8956-5428-8d9b-7e7d6ceaa758'),
('0799ca23-0267-5087-9233-e9ef406ac949', '592840cb-c70d-59f7-9e95-7909f90e59ee', '50fc74a3-9fee-53a4-992c-a7100bef8356');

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

--
-- Dumping data for table `insurance`
--

INSERT INTO `insurance` (`Insurance_ID`, `Billing_ID`, `Insurance_Company_ID`, `Insurance_Coverage_ID`) VALUES
('cca3d121-8c8f-5570-893d-049700a67347', '8e77d7d8-4956-558b-9b62-adb2f225cb49', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e061', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e071'),
('79d8bd2b-fa9f-57d9-9c40-29fe2ad456fb', '2e4209d3-e557-5d78-90b7-a63b7131c561', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e061', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e071'),
('38b42222-afa0-51e5-88a4-41943e2f7bb3', 'a89e3c33-14a2-5684-a935-5bed61d159b4', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e061', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e071'),
('f120a9d7-6f5d-51a9-878e-444b59637c2c', '04b868a4-cf4e-5b98-85af-26ac88a5e1aa', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e061', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e071'),
('f8eb1f8a-ba5a-58c8-b17a-483bc23f05e9', '98d0069a-6748-5a51-bc80-33087212a9c2', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e061', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e071'),
('7cfdf910-69d2-5d50-ba4b-5551483564bd', 'a5ed1c24-d2cf-51d8-ac92-045012f8ed55', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e061', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e071'),
('e8b1fe9c-3ad4-58e0-9337-8c5efd5764eb', '95852f47-e8b7-5d5d-8716-a786cadf6058', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e061', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e071'),
('9cf8ecd0-8d15-5184-8a78-c30b71708ad4', '721dceb3-3594-5b1b-aceb-db43e736c2f4', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e061', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e071'),
('e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e081', 'efefefef-efef-4efe-8efe-efefefefef01', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e061', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e071');

-- --------------------------------------------------------

--
-- Table structure for table `insurance_claim`
--

CREATE TABLE `insurance_claim` (
  `Invoice_Item_ID` uuid NOT NULL,
  `Insurance_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `insurance_claim`
--

INSERT INTO `insurance_claim` (`Invoice_Item_ID`, `Insurance_ID`) VALUES
('42fefcb7-9574-5b38-9d60-1089ea40ae50', 'f120a9d7-6f5d-51a9-878e-444b59637c2c'),
('f8d42b9d-7f1a-52e4-8183-358f839e4eae', '7cfdf910-69d2-5d50-ba4b-5551483564bd'),
('ff6e6ece-f77a-5408-8c36-5c3286935be7', '9cf8ecd0-8d15-5184-8a78-c30b71708ad4'),
('2a3ae2be-aed2-58b3-b7db-720afc42d9cc', 'e8b1fe9c-3ad4-58e0-9337-8c5efd5764eb'),
('ad0c1b40-c9c2-51e8-ab7d-7b50af7fce4c', 'cca3d121-8c8f-5570-893d-049700a67347'),
('6f8622d4-5cf2-51d8-935e-7e4b5f8cd8f5', '38b42222-afa0-51e5-88a4-41943e2f7bb3'),
('553eeb91-041c-512f-a8cf-81946971c495', 'f8eb1f8a-ba5a-58c8-b17a-483bc23f05e9'),
('b2f97b83-7c28-5821-bcab-d4d466c765e2', '79d8bd2b-fa9f-57d9-9c40-29fe2ad456fb'),
('e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e051', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e081');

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

--
-- Dumping data for table `insurance_company`
--

INSERT INTO `insurance_company` (`Insurance_Company_ID`, `Insurance_Company_Name`, `Insurance_Company_PhoneNo`, `Insurance_Company_Address`) VALUES
('e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e061', 'Bupa UK Healthcare', '+44 345 609 0111', '1 Angel Court, London EC2R 7HJ');

-- --------------------------------------------------------

--
-- Table structure for table `insurance_coverage`
--

CREATE TABLE `insurance_coverage` (
  `Insurance_Coverage_ID` uuid NOT NULL DEFAULT uuid(),
  `Coverage_Name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `insurance_coverage`
--

INSERT INTO `insurance_coverage` (`Insurance_Coverage_ID`, `Coverage_Name`) VALUES
('fb13eaa2-1852-5029-af48-0a6e8400cfe6', 'Emergency Only'),
('e763c1db-699e-5e18-aec8-6a15ff52f38b', 'Outpatient Only'),
('46fb4a82-e096-5c2a-a28f-ccb89a5a11e7', 'Inpatient Only'),
('e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e071', 'Comprehensive Outpatient & Surgical Cover');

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

--
-- Dumping data for table `inventory`
--

INSERT INTO `inventory` (`Inventory_ID`, `Facility_ID`, `Product_ID`, `Item_Quantity`, `Exporation_Date`) VALUES
('5ef8bd71-7da4-5ee1-9132-0812af6be64b', '11111111-1111-4111-8111-111111111101', 'abababab-abab-4bab-8bab-ababababab21', 76, '2028-06-30'),
('08214b69-ec4f-53dd-89c1-1429a742555f', '11111111-1111-4111-8111-111111111101', 'c07be0e6-43de-572a-9a27-d232e8fad20f', 35, '2028-12-31'),
('6d78cb63-2f2a-56ac-8ea1-2accde8994c5', '11111111-1111-4111-8111-111111111101', '95678731-875a-5918-a593-182ae0c2a8a9', 107, '2028-12-31'),
('d41ba547-436b-5d77-8982-2da1aa507bc6', '11111111-1111-4111-8111-111111111102', '8553c700-caf5-55e6-9773-d12288194c93', 89, '2028-12-31'),
('26a634b3-3d4e-505d-b383-3b3d8c86ac98', '11111111-1111-4111-8111-111111111101', 'abababab-abab-4bab-8bab-ababababab21', 34, '2028-06-30'),
('8143602a-866b-5826-8654-40b6e63e8cce', '11111111-1111-4111-8111-111111111102', '548cc4ea-664d-5b34-bd86-92998385554c', 53, '2028-12-31'),
('e72a42e3-afbe-5e90-8b0e-5a9ded9b1144', '11111111-1111-4111-8111-111111111101', 'abababab-abab-4bab-8bab-ababababab21', 48, '2028-06-30'),
('96181167-0459-55f5-b1bb-7f457fcc1b87', '11111111-1111-4111-8111-111111111101', 'abababab-abab-4bab-8bab-ababababab21', 69, '2028-06-30'),
('abccc662-11b9-5ed3-b208-847c74264f23', '11111111-1111-4111-8111-111111111102', 'ad2d3614-1972-52b5-a02f-a229913fee81', 125, '2028-12-31'),
('ae84df9f-845a-5c88-8d32-94e890ac2c4c', '11111111-1111-4111-8111-111111111101', 'abababab-abab-4bab-8bab-ababababab21', 27, '2028-06-30'),
('28e191fe-0b86-5810-95b4-9709024e6761', '11111111-1111-4111-8111-111111111101', 'abababab-abab-4bab-8bab-ababababab21', 55, '2028-06-30'),
('abababab-abab-4bab-8bab-ababababab01', '11111111-1111-4111-8111-111111111101', 'abababab-abab-4bab-8bab-ababababab21', 45, '2028-06-30'),
('e7f35105-674f-53ba-aa68-ba5e17a687eb', '11111111-1111-4111-8111-111111111101', '34a4c340-832e-575d-9999-eeaafae9e0d7', 71, '2028-12-31'),
('760f9c91-1228-5d1f-bd61-cbc5ac215e23', '11111111-1111-4111-8111-111111111101', 'abababab-abab-4bab-8bab-ababababab21', 62, '2028-06-30'),
('37ab1e86-465e-528c-8baa-e32548b80a9c', '11111111-1111-4111-8111-111111111101', 'abababab-abab-4bab-8bab-ababababab21', 41, '2028-06-30');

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

--
-- Dumping data for table `invoice`
--

INSERT INTO `invoice` (`Invoice_ID`, `Staff_ID`, `Billing_ID`, `Facility_ID`, `Invoice_Status_ID`, `Invoice_Description`) VALUES
('e54e52e7-8881-5a0c-8cf7-1303c7a1c36c', '2dfc4226-afb1-507c-8912-52999078bd43', '98d0069a-6748-5a51-bc80-33087212a9c2', '11111111-1111-4111-8111-111111111101', 'a93c8521-14fe-564c-b654-646170b3f242', 'Cardiology Consultation & ECG'),
('94ffc323-b7ba-5045-a901-1dde0d5da1e4', '3ff9a113-ca51-516f-9b43-6223e3201005', 'a89e3c33-14a2-5684-a935-5bed61d159b4', '11111111-1111-4111-8111-111111111101', 'a93c8521-14fe-564c-b654-646170b3f242', 'Cardiology Consultation & ECG'),
('aac08c85-6ddf-5c4a-ab94-241c7c9c6668', '0de551c5-542b-5e52-8406-4aa74ae5ef76', '2e4209d3-e557-5d78-90b7-a63b7131c561', '11111111-1111-4111-8111-111111111101', 'a93c8521-14fe-564c-b654-646170b3f242', 'Cardiology Consultation & ECG'),
('6ac4cfb4-cb32-5deb-b730-4652d817e7ad', '54a1ebfc-149a-57fe-b365-162094f2bf7b', '95852f47-e8b7-5d5d-8716-a786cadf6058', '11111111-1111-4111-8111-111111111101', '181a59f8-44c5-56ea-8f7d-d9a2a4bf2a6e', 'Cardiology Consultation & ECG'),
('27e112f9-a729-5944-a6a1-d00566ea0afc', '3f90805f-0c6b-5461-a5eb-a8719fc4df7f', '721dceb3-3594-5b1b-aceb-db43e736c2f4', '11111111-1111-4111-8111-111111111101', '181a59f8-44c5-56ea-8f7d-d9a2a4bf2a6e', 'Cardiology Consultation & ECG'),
('483d2f88-660e-5c46-9d23-d5db6447b0a9', '51c8a694-844a-5139-ab7a-759de0d60f83', '04b868a4-cf4e-5b98-85af-26ac88a5e1aa', '11111111-1111-4111-8111-111111111101', '181a59f8-44c5-56ea-8f7d-d9a2a4bf2a6e', 'Cardiology Consultation & ECG'),
('bcbf1d11-1da1-5443-9aa9-d9dd11c8bcd4', '1f5f4520-2859-5adc-b901-95d11afd062f', 'a5ed1c24-d2cf-51d8-ac92-045012f8ed55', '11111111-1111-4111-8111-111111111101', 'efefefef-efef-4efe-8efe-efefefefef11', 'Cardiology Consultation & ECG'),
('efefefef-efef-4efe-8efe-efefefefef21', '88888888-8888-4888-8888-888888888001', 'efefefef-efef-4efe-8efe-efefefefef01', '11111111-1111-4111-8111-111111111101', 'efefefef-efef-4efe-8efe-efefefefef11', 'Cardiology Consultation & ECG'),
('fac9aad1-4490-5555-a267-ffe1b8ef1b30', '7055f698-1bd4-5a6f-a1f2-ca4a370749f7', '8e77d7d8-4956-558b-9b62-adb2f225cb49', '11111111-1111-4111-8111-111111111101', 'efefefef-efef-4efe-8efe-efefefefef11', 'Cardiology Consultation & ECG');

-- --------------------------------------------------------

--
-- Table structure for table `invoice_attachment`
--

CREATE TABLE `invoice_attachment` (
  `Document_ID` uuid NOT NULL,
  `Invoice_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `invoice_attachment`
--

INSERT INTO `invoice_attachment` (`Document_ID`, `Invoice_ID`) VALUES
('f554927f-52a1-593c-ad54-1763b0849e2c', 'aac08c85-6ddf-5c4a-ab94-241c7c9c6668'),
('faadf894-5426-5ded-b2cf-18fe6c54da68', 'bcbf1d11-1da1-5443-9aa9-d9dd11c8bcd4'),
('7f66f46c-67a7-53d5-af24-4c2da3cb913b', 'e54e52e7-8881-5a0c-8cf7-1303c7a1c36c'),
('a8487bf3-73af-5977-8455-7479f672ce08', '27e112f9-a729-5944-a6a1-d00566ea0afc'),
('95b3ae31-9f16-5f5e-bda7-8012494a0667', '94ffc323-b7ba-5045-a901-1dde0d5da1e4'),
('460bfe9d-22f5-5016-98a4-879156ccc42b', 'fac9aad1-4490-5555-a267-ffe1b8ef1b30'),
('d967fdd3-260c-54da-afbe-e196878abc1f', '6ac4cfb4-cb32-5deb-b730-4652d817e7ad'),
('e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e031', 'efefefef-efef-4efe-8efe-efefefefef21'),
('f4c68456-a697-58ac-922b-fc86300c3e6d', '483d2f88-660e-5c46-9d23-d5db6447b0a9');

-- --------------------------------------------------------

--
-- Table structure for table `invoice_item`
--

CREATE TABLE `invoice_item` (
  `Invoice_Item_ID` uuid NOT NULL DEFAULT uuid(),
  `Invoice_ID` uuid NOT NULL,
  `Item_Name` varchar(50) NOT NULL DEFAULT 'Hospital Bill',
  `Invoice_Item_Total` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `invoice_item`
--

INSERT INTO `invoice_item` (`Invoice_Item_ID`, `Invoice_ID`, `Item_Name`, `Invoice_Item_Total`) VALUES
('42fefcb7-9574-5b38-9d60-1089ea40ae50', '483d2f88-660e-5c46-9d23-d5db6447b0a9', 'Hospital_Bill', 280.00),
('f8d42b9d-7f1a-52e4-8183-358f839e4eae', 'bcbf1d11-1da1-5443-9aa9-d9dd11c8bcd4', 'Hospital_Bill', 240.00),
('ff6e6ece-f77a-5408-8c36-5c3286935be7', '27e112f9-a729-5944-a6a1-d00566ea0afc', 'Hospital_Bill', 340.00),
('2a3ae2be-aed2-58b3-b7db-720afc42d9cc', '6ac4cfb4-cb32-5deb-b730-4652d817e7ad', 'Hospital_Bill', 220.00),
('ad0c1b40-c9c2-51e8-ab7d-7b50af7fce4c', 'fac9aad1-4490-5555-a267-ffe1b8ef1b30', 'Hospital_Bill', 300.00),
('6f8622d4-5cf2-51d8-935e-7e4b5f8cd8f5', '94ffc323-b7ba-5045-a901-1dde0d5da1e4', 'Hospital_Bill', 320.00),
('553eeb91-041c-512f-a8cf-81946971c495', 'e54e52e7-8881-5a0c-8cf7-1303c7a1c36c', 'Hospital_Bill', 260.00),
('b2f97b83-7c28-5821-bcab-d4d466c765e2', 'aac08c85-6ddf-5c4a-ab94-241c7c9c6668', 'Hospital_Bill', 200.00),
('e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e051', 'efefefef-efef-4efe-8efe-efefefefef21', 'Hospital_Bill', 240.00);

-- --------------------------------------------------------

--
-- Table structure for table `invoice_status`
--

CREATE TABLE `invoice_status` (
  `Invoice_Status_ID` uuid NOT NULL DEFAULT uuid(),
  `Invoice_Status` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `invoice_status`
--

INSERT INTO `invoice_status` (`Invoice_Status_ID`, `Invoice_Status`) VALUES
('09bb5280-ec44-502c-a22c-3f0a7ed65cbd', 'Cancelled'),
('a93c8521-14fe-564c-b654-646170b3f242', 'Paid'),
('181a59f8-44c5-56ea-8f7d-d9a2a4bf2a6e', 'Partially Paid'),
('efefefef-efef-4efe-8efe-efefefefef11', 'Unpaid');

-- --------------------------------------------------------

--
-- Table structure for table `laboratory_order`
--

CREATE TABLE `laboratory_order` (
  `Laboratory_order_ID` uuid NOT NULL,
  `Order_ID` uuid NOT NULL,
  `Department_ID` uuid NOT NULL,
  `Test_chain_ID` uuid NOT NULL,
  `Laboratory_test_info_ID` uuid NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `laboratory_order`
--

INSERT INTO `laboratory_order` (`Laboratory_order_ID`, `Order_ID`, `Department_ID`, `Test_chain_ID`, `Laboratory_test_info_ID`, `is_active`, `deleted_at`) VALUES
('3ea18f3d-8d51-57b6-94ca-0de1ee655f67', '52def935-153b-59dc-88db-a0a5146c2f77', '11111111-1111-4111-8111-111111111401', '6e677bbc-15a1-5d0a-9200-ce6a189370ef', 'c8fa38cb-c415-5a84-9123-eaa983fad61b', 1, NULL),
('6d0ca89d-fb71-5790-84e1-1d43c62716c1', '4a5d9061-02a7-5cd0-81e7-62195684397a', '11111111-1111-4111-8111-111111111401', 'ccf868ce-b0b6-59e3-9186-b71e38b08cd1', 'd81890fe-0b7c-5241-820c-66e4999116fc', 1, NULL),
('5211e669-2de1-509e-acb6-33cfdd0eee16', '0cdbe8a4-3bf9-5f7f-a429-08300708c4af', '11111111-1111-4111-8111-111111111401', 'd806cd11-96b3-5b81-8cdb-824bebb79614', '7c29204c-1b47-50ae-9274-e6266924b12b', 1, NULL),
('2cd9fd3e-62f3-5675-a5db-5b41fa2f4b96', 'c087936e-2497-582a-aead-6939e7e2996f', '11111111-1111-4111-8111-111111111401', '6d8aa195-33ba-5a02-a9fa-e70b990c49d5', 'ec214598-c903-5754-abb1-3e422e3401c9', 1, NULL),
('cc864822-081e-58ac-85c7-6356ea252101', '52def935-153b-59dc-88db-a0a5146c2f77', '11111111-1111-4111-8111-111111111401', '6e677bbc-15a1-5d0a-9200-ce6a189370ef', 'd522aa22-8470-5bc4-bed6-91d8aa9c2826', 1, NULL),
('c477e593-db4e-5252-9896-78a6de6eeabe', '2a13ec85-67a6-5528-a83a-803cf6282900', '11111111-1111-4111-8111-111111111401', 'fb5bbee2-6515-55a3-bc80-ba694c194689', '081a73ce-673d-5d8e-898c-e4d3f0e524d6', 1, NULL),
('5e1c8ca7-8956-5428-8d9b-7e7d6ceaa758', '67a953a0-991b-5326-a553-cab8bf2d892f', '11111111-1111-4111-8111-111111111401', '0799ca23-0267-5087-9233-e9ef406ac949', 'e885b8a9-9278-549c-82ba-6f9e2c6ac279', 1, NULL),
('ea0c6042-6bef-58ed-a059-90b28a1955bb', 'efd147ad-d8c2-56fc-ac7b-70ab634e2bae', '11111111-1111-4111-8111-111111111401', '6ddae58e-8a46-5eee-8857-0fd78d8aa0f5', 'f65db636-c142-59f7-ba4d-d3877791debb', 1, NULL),
('dec52854-8d0c-5975-a57a-9864c009c94a', '00fb5ab4-c221-5dfc-9d3c-a75470b04e7f', '11111111-1111-4111-8111-111111111401', '31c13bd8-00af-5031-a725-089021ad2df7', '1ef42dd0-b25b-5b16-92af-e3d475e698c6', 1, NULL),
('96dd2ed5-6dd5-548c-8c32-9dd6e0c55e9b', 'efd147ad-d8c2-56fc-ac7b-70ab634e2bae', '11111111-1111-4111-8111-111111111401', '6ddae58e-8a46-5eee-8857-0fd78d8aa0f5', '3ac703bf-2c62-529d-b6c9-02ce3c26f1c8', 1, NULL),
('50fc74a3-9fee-53a4-992c-a7100bef8356', '67a953a0-991b-5326-a553-cab8bf2d892f', '11111111-1111-4111-8111-111111111401', '0799ca23-0267-5087-9233-e9ef406ac949', '592840cb-c70d-59f7-9e95-7909f90e59ee', 1, NULL),
('7d975fa2-45a8-5e6e-973b-b62bea33154c', '2a13ec85-67a6-5528-a83a-803cf6282900', '11111111-1111-4111-8111-111111111401', 'fb5bbee2-6515-55a3-bc80-ba694c194689', '20484373-283e-5c0e-8a3e-97031319ae4a', 1, NULL),
('cdcdcdcd-cdcd-4cdc-8cdc-cdcdcdcdcd21', '55555555-5555-4555-8555-555555555001', '11111111-1111-4111-8111-111111111401', 'cdcdcdcd-cdcd-4cdc-8cdc-cdcdcdcdcd11', 'cdcdcdcd-cdcd-4cdc-8cdc-cdcdcdcdcd01', 1, NULL),
('2d70ff16-3d9b-5bee-aba1-d1fae86b4f20', '00fb5ab4-c221-5dfc-9d3c-a75470b04e7f', '11111111-1111-4111-8111-111111111401', '31c13bd8-00af-5031-a725-089021ad2df7', 'fbdcf82a-2d5e-51fc-8488-ccde7c58c4d9', 1, NULL),
('0e75a594-a80a-53ca-b6e6-dd6f7c93eb5b', '0cdbe8a4-3bf9-5f7f-a429-08300708c4af', '11111111-1111-4111-8111-111111111401', 'd806cd11-96b3-5b81-8cdb-824bebb79614', '7a8c1931-94fb-5edd-8f50-44334a9c8c28', 1, NULL),
('0cc981ee-0671-5c7a-bfb7-e61fca50df67', 'c087936e-2497-582a-aead-6939e7e2996f', '11111111-1111-4111-8111-111111111401', '6d8aa195-33ba-5a02-a9fa-e70b990c49d5', 'a48e01b1-cbc3-5d83-bfdf-433c9c59349b', 1, NULL),
('32b9a2bb-7a9b-597f-a270-f4c43863c559', '4a5d9061-02a7-5cd0-81e7-62195684397a', '11111111-1111-4111-8111-111111111401', 'ccf868ce-b0b6-59e3-9186-b71e38b08cd1', '58411ef8-8d0f-5d76-aac0-f8a4825e6d59', 1, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `laboratory_test_info`
--

CREATE TABLE `laboratory_test_info` (
  `Laboratory_test_info_ID` uuid NOT NULL,
  `Result` varchar(255) DEFAULT NULL,
  `Panels` varchar(255) DEFAULT NULL,
  `Collection` varchar(255) NOT NULL,
  `Test_catalogue` varchar(100) NOT NULL,
  `Units` varchar(50) DEFAULT NULL,
  `Reference_range` int(11) DEFAULT NULL,
  `Abnormal_flag` varchar(50) DEFAULT NULL,
  `Verification` varchar(50) DEFAULT NULL,
  `Staff_id` uuid NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `laboratory_test_info`
--

INSERT INTO `laboratory_test_info` (`Laboratory_test_info_ID`, `Result`, `Panels`, `Collection`, `Test_catalogue`, `Units`, `Reference_range`, `Abnormal_flag`, `Verification`, `Staff_id`, `is_active`, `deleted_at`) VALUES
('3ac703bf-2c62-529d-b6c9-02ce3c26f1c8', '8', 'Cardiac Biomarkers', 'Venous blood sample', 'TROP-HS', 'ng/L', 14, 'Normal', 'Verified', '54a1ebfc-149a-57fe-b365-162094f2bf7b', 1, NULL),
('ec214598-c903-5754-abb1-3e422e3401c9', '136', 'Electrolytes', 'Venous blood sample', 'SODIUM', 'mmol/L', 140, 'Normal', 'Verified', '0de551c5-542b-5e52-8406-4aa74ae5ef76', 1, NULL),
('a48e01b1-cbc3-5d83-bfdf-433c9c59349b', '7', 'Cardiac Biomarkers', 'Venous blood sample', 'TROP-HS', 'ng/L', 14, 'Normal', 'Verified', '0de551c5-542b-5e52-8406-4aa74ae5ef76', 1, NULL),
('7a8c1931-94fb-5edd-8f50-44334a9c8c28', '139', 'Electrolytes', 'Venous blood sample', 'SODIUM', 'mmol/L', 140, 'Normal', 'Verified', '2dfc4226-afb1-507c-8912-52999078bd43', 1, NULL),
('d81890fe-0b7c-5241-820c-66e4999116fc', '12', 'Cardiac Biomarkers', 'Venous blood sample', 'TROP-HS', 'ng/L', 14, 'Normal', 'Verified', '7055f698-1bd4-5a6f-a1f2-ca4a370749f7', 1, NULL),
('e885b8a9-9278-549c-82ba-6f9e2c6ac279', '14', 'Cardiac Biomarkers', 'Venous blood sample', 'TROP-HS', 'ng/L', 14, 'Normal', 'Verified', '3f90805f-0c6b-5461-a5eb-a8719fc4df7f', 1, NULL),
('592840cb-c70d-59f7-9e95-7909f90e59ee', '143', 'Electrolytes', 'Venous blood sample', 'SODIUM', 'mmol/L', 140, 'Normal', 'Verified', '3f90805f-0c6b-5461-a5eb-a8719fc4df7f', 1, NULL),
('d522aa22-8470-5bc4-bed6-91d8aa9c2826', '138', 'Electrolytes', 'Venous blood sample', 'SODIUM', 'mmol/L', 140, 'Normal', 'Verified', '1f5f4520-2859-5adc-b901-95d11afd062f', 1, NULL),
('20484373-283e-5c0e-8a3e-97031319ae4a', '11', 'Cardiac Biomarkers', 'Venous blood sample', 'TROP-HS', 'ng/L', 14, 'Normal', 'Verified', '51c8a694-844a-5139-ab7a-759de0d60f83', 1, NULL),
('fbdcf82a-2d5e-51fc-8488-ccde7c58c4d9', '13', 'Cardiac Biomarkers', 'Venous blood sample', 'TROP-HS', 'ng/L', 14, 'Normal', 'Verified', '3ff9a113-ca51-516f-9b43-6223e3201005', 1, NULL),
('cdcdcdcd-cdcd-4cdc-8cdc-cdcdcdcdcd01', '14', 'Cardiac Biomarkers', 'Venous blood sample', 'TROP-HS', 'ng/L', 14, 'Normal', 'Verified', '88888888-8888-4888-8888-888888888001', 1, NULL),
('f65db636-c142-59f7-ba4d-d3877791debb', '137', 'Electrolytes', 'Venous blood sample', 'SODIUM', 'mmol/L', 140, 'Normal', 'Verified', '54a1ebfc-149a-57fe-b365-162094f2bf7b', 1, NULL),
('1ef42dd0-b25b-5b16-92af-e3d475e698c6', '142', 'Electrolytes', 'Venous blood sample', 'SODIUM', 'mmol/L', 140, 'Normal', 'Verified', '3ff9a113-ca51-516f-9b43-6223e3201005', 1, NULL),
('081a73ce-673d-5d8e-898c-e4d3f0e524d6', '140', 'Electrolytes', 'Venous blood sample', 'SODIUM', 'mmol/L', 140, 'Normal', 'Verified', '51c8a694-844a-5139-ab7a-759de0d60f83', 1, NULL),
('7c29204c-1b47-50ae-9274-e6266924b12b', '10', 'Cardiac Biomarkers', 'Venous blood sample', 'TROP-HS', 'ng/L', 14, 'Normal', 'Verified', '2dfc4226-afb1-507c-8912-52999078bd43', 1, NULL),
('c8fa38cb-c415-5a84-9123-eaa983fad61b', '9', 'Cardiac Biomarkers', 'Venous blood sample', 'TROP-HS', 'ng/L', 14, 'Normal', 'Verified', '1f5f4520-2859-5adc-b901-95d11afd062f', 1, NULL),
('58411ef8-8d0f-5d76-aac0-f8a4825e6d59', '141', 'Electrolytes', 'Venous blood sample', 'SODIUM', 'mmol/L', 140, 'Normal', 'Verified', '7055f698-1bd4-5a6f-a1f2-ca4a370749f7', 1, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `medication_order`
--

CREATE TABLE `medication_order` (
  `Medication_ID` uuid NOT NULL,
  `Product_ID` uuid NOT NULL,
  `Order_ID` uuid NOT NULL,
  `Staff_ID` uuid NOT NULL,
  `Document_ID` uuid DEFAULT NULL,
  `Medication` varchar(30) NOT NULL,
  `Prescription_Date` datetime NOT NULL,
  `Pharmacy_ID` uuid NOT NULL,
  `Expiration_Date` datetime DEFAULT NULL,
  `Status` varchar(20) NOT NULL DEFAULT 'Pending',
  `Dosage_Instructions` text NOT NULL,
  `Quantity_Dispensed` int(11) NOT NULL DEFAULT 0,
  `Days_Supply` int(11) NOT NULL,
  `Refills_Remaining` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `medication_order`
--

INSERT INTO `medication_order` (`Medication_ID`, `Product_ID`, `Order_ID`, `Staff_ID`, `Document_ID`, `Medication`, `Prescription_Date`, `Pharmacy_ID`, `Expiration_Date`, `Status`, `Dosage_Instructions`, `Quantity_Dispensed`, `Days_Supply`, `Refills_Remaining`) VALUES
('e924c1c6-ac2e-57e7-834b-10b10d598453', 'abababab-abab-4bab-8bab-ababababab22', '8030ac73-47d3-58da-bc2d-09577ff0eb33', '54a1ebfc-149a-57fe-b365-162094f2bf7b', NULL, 'Aspirin 75mg', '2026-11-20 09:55:00', '20a9bda4-71c2-5e2f-a7ea-15798a713e84', '2027-06-04 00:00:00', 'Dispensed', 'Dissolve one 75mg tablet in water each morning after food', 28, 28, 2),
('f805af84-a00c-5676-98ad-32ab097460e9', 'abababab-abab-4bab-8bab-ababababab22', 'ffbc73ab-66b6-5db8-8ffb-323f356697a5', '2dfc4226-afb1-507c-8912-52999078bd43', NULL, 'Aspirin 75mg', '2026-11-06 09:55:00', '82bf624f-9300-53cd-9244-598e1ae25ea5', '2027-06-04 00:00:00', 'Dispensed', 'Dissolve one 75mg tablet in water each morning after food', 28, 28, 2),
('770faab5-e13f-5842-ab61-5a0165bd5ea5', 'abababab-abab-4bab-8bab-ababababab22', 'a41dca2e-cdb8-5696-a303-e7c32431fbba', '1f5f4520-2859-5adc-b901-95d11afd062f', NULL, 'Aspirin 75mg', '2026-11-13 09:55:00', '5f920e26-c29f-59ef-a69e-dbd08a90032d', '2027-06-04 00:00:00', 'Dispensed', 'Dissolve one 75mg tablet in water each morning after food', 28, 28, 2),
('310299f6-2cfd-5cee-8c9e-662350ae4df3', 'abababab-abab-4bab-8bab-ababababab22', '3e26194c-5d22-5695-9325-6a798f83119f', '3f90805f-0c6b-5461-a5eb-a8719fc4df7f', NULL, 'Aspirin 75mg', '2026-10-09 09:55:00', '6a3002fd-736e-5a06-804c-6429f68dcb22', '2027-06-04 00:00:00', 'Dispensed', 'Dissolve one 75mg tablet in water each morning after food', 28, 28, 2),
('74747474-7474-4747-8747-747474747001', 'abababab-abab-4bab-8bab-ababababab22', '55555555-5555-4555-8555-555555555003', '88888888-8888-4888-8888-888888888001', NULL, 'Aspirin 75mg', '2026-12-04 09:55:00', '73737373-7373-4737-8737-737373737001', '2027-06-04 00:00:00', 'Dispensed', 'Dissolve one 75mg tablet in water each morning after food', 28, 28, 2),
('0a7fd559-f3c2-5fcd-ac8f-b2e6b6cb32ed', 'abababab-abab-4bab-8bab-ababababab22', 'f2b0bb2c-2688-5c4d-bc87-17fcebd680c7', '7055f698-1bd4-5a6f-a1f2-ca4a370749f7', NULL, 'Aspirin 75mg', '2026-10-23 09:55:00', 'af54b313-ffa4-5a1f-b793-da23b2c15b87', '2027-06-04 00:00:00', 'Dispensed', 'Dissolve one 75mg tablet in water each morning after food', 28, 28, 2),
('1dcea67d-a41f-5c0b-a504-c123e02426ab', 'abababab-abab-4bab-8bab-ababababab22', '00996f79-2a2d-5625-94f7-94146d5bf4bc', '0de551c5-542b-5e52-8406-4aa74ae5ef76', NULL, 'Aspirin 75mg', '2026-11-27 09:55:00', '8f41248e-1bac-5769-a2bb-7222e99a398f', '2027-06-04 00:00:00', 'Dispensed', 'Dissolve one 75mg tablet in water each morning after food', 28, 28, 2),
('6111c582-16ed-596a-88c8-d437cff4f2bb', 'abababab-abab-4bab-8bab-ababababab22', '7dc4d80b-4686-50f1-983c-da900c0cb0c2', '3ff9a113-ca51-516f-9b43-6223e3201005', NULL, 'Aspirin 75mg', '2026-10-16 09:55:00', '509387e0-c9b1-5dcb-afe4-d60170fdf6da', '2027-06-04 00:00:00', 'Dispensed', 'Dissolve one 75mg tablet in water each morning after food', 28, 28, 2),
('f794d784-ca4f-5133-a863-f2684d0d251c', 'abababab-abab-4bab-8bab-ababababab22', '7d01c59b-4fd1-530c-82c4-679fdaa6edcc', '51c8a694-844a-5139-ab7a-759de0d60f83', NULL, 'Aspirin 75mg', '2026-10-30 09:55:00', 'bbd6f5bd-a4a2-55e4-815f-e669e2625e70', '2027-06-04 00:00:00', 'Dispensed', 'Dissolve one 75mg tablet in water each morning after food', 28, 28, 2);

-- --------------------------------------------------------

--
-- Table structure for table `message`
--

CREATE TABLE `message` (
  `Message_ID` uuid NOT NULL,
  `Message_contents` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `message`
--

INSERT INTO `message` (`Message_ID`, `Message_contents`) VALUES
('97560f9f-9be3-5385-8b76-5555f539818a', 'Reminder: Your Cardiology follow-up appointment at Addenbrooke\'s is scheduled today at 11:00.'),
('903b6cdd-9cf1-5b6f-810c-9fcd4dbe1863', 'Reminder: Your Cardiology follow-up appointment at Addenbrooke\'s is scheduled today at 11:00.'),
('a1a1a1a1-a1a1-4a1a-8a1a-a1a1a1a1a051', 'Reminder: Your Cardiology follow-up appointment at Addenbrooke\'s is scheduled today at 11:00.'),
('a414b3ce-e8f3-5f52-9d5f-b84815526704', 'Reminder: Your Cardiology follow-up appointment at Addenbrooke\'s is scheduled today at 11:00.'),
('a5142b9d-e1df-51a1-bd73-c0fb65a66cf9', 'Reminder: Your Cardiology follow-up appointment at Addenbrooke\'s is scheduled today at 11:00.'),
('576c0548-8060-50ac-809d-c157438e2edc', 'Reminder: Your Cardiology follow-up appointment at Addenbrooke\'s is scheduled today at 11:00.'),
('955cbd6b-a6d0-5159-8003-d8b3f7db2f18', 'Reminder: Your Cardiology follow-up appointment at Addenbrooke\'s is scheduled today at 11:00.'),
('8c361233-17a2-5d67-9764-e15904cf9dda', 'Reminder: Your Cardiology follow-up appointment at Addenbrooke\'s is scheduled today at 11:00.'),
('6f144ba4-b8f6-5241-aa60-fabfd7ed6290', 'Reminder: Your Cardiology follow-up appointment at Addenbrooke\'s is scheduled today at 11:00.');

-- --------------------------------------------------------

--
-- Table structure for table `middlename`
--

CREATE TABLE `middlename` (
  `MiddleName_ID` uuid NOT NULL,
  `User_ID` uuid NOT NULL,
  `MiddleName` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `middlename`
--

INSERT INTO `middlename` (`MiddleName_ID`, `User_ID`, `MiddleName`) VALUES
('2b08800b-d4d3-520e-9df3-0953c5d3026c', 'ccb07c12-481c-56de-aaa8-2aff3baa6196', 'Grace'),
('63070b1a-5079-57ce-98ab-12085784f872', '8da41cb5-5205-5eb2-a2d2-41cbce592428', 'Grace'),
('2553a97b-4df3-5933-b48d-6dad5bf14c59', 'f249dad0-91b8-5719-bae0-65bb88ccbca0', 'Grace'),
('20b3099c-ad3f-548d-9d20-7069ab484b9e', 'f32900d7-c4ee-5f06-bab9-b5f74ef61a9a', 'Grace'),
('964ba211-4ed0-5f73-a513-86c5e48df3d3', '0f6a3cbe-4097-5462-aa3a-9efd65e114f5', 'Grace'),
('1368d08c-9900-59e8-9ea0-a17fc4221710', '5a0a86d6-a709-54b6-8e7a-ea294bf1c251', 'Grace'),
('a1a1a1a1-a1a1-4a1a-8a1a-a1a1a1a1a001', '99999999-9999-4999-8999-999999999201', 'Grace'),
('9ac7847f-dc53-501c-87aa-a6182f4394c7', '986f239a-13e7-590f-a5e7-c5ac90641fbe', 'Grace'),
('2232b423-7baa-58c0-adce-b409e6e52b88', '696ac09d-0a9f-563e-aac4-cd75139d2c3f', 'Grace');

-- --------------------------------------------------------

--
-- Table structure for table `next_of_kin_info`
--

CREATE TABLE `next_of_kin_info` (
  `Next_Of_Kin_ID` uuid NOT NULL,
  `Phone_Number_ID` uuid NOT NULL,
  `Last_Name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `next_of_kin_info`
--

INSERT INTO `next_of_kin_info` (`Next_Of_Kin_ID`, `Phone_Number_ID`, `Last_Name`) VALUES
('a36476fb-767e-5ac7-a075-3aec6d18ec44', '91ecf57f-9fbd-5529-aff0-65d640575096', 'Hunt'),
('5dc2ebee-d813-5abb-90cc-4130ae4b8cb2', '45ba3545-051c-56ca-a5ab-c44100bdc537', 'Morgan'),
('f7586352-b8ba-5d7b-89de-48b5359de247', '6f8e3d8f-006b-5698-9809-1e80e74f8af7', 'Mills'),
('47ccb173-d1ad-59a6-81de-81c034ea3781', '1e1fa8c5-fac9-5370-be62-4b4094ed8ac7', 'Fox'),
('a7c0b66e-4f96-53bb-b64a-91404e31c353', 'c58fcae1-19eb-5824-af92-38ef1674194f', 'Clarke'),
('8390ddb7-833a-53cf-a5a0-959cd61bdb95', '3aff3288-6423-5495-ab52-22fe4bf1ad1f', 'Ellis'),
('a1a1a1a1-a1a1-4a1a-8a1a-a1a1a1a1a011', '99999999-9999-4999-8999-999999999102', 'Whitaker'),
('606670b4-4ec5-5519-9774-af58bf9c1864', '5adb82a3-e818-5a49-9ad4-780271728b9f', 'Stone'),
('fe44e611-1f06-549a-bd02-b79e080a7302', 'bb2b9e8b-a44c-518c-bca4-3d877241f08a', 'Ward');

-- --------------------------------------------------------

--
-- Table structure for table `note_type`
--

CREATE TABLE `note_type` (
  `Note_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `Note_Type` varchar(100) NOT NULL,
  `Note_Type_Description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `note_type`
--

INSERT INTO `note_type` (`Note_Type_ID`, `Note_Type`, `Note_Type_Description`) VALUES
('33333333-3333-4333-8333-333333333601', 'Discharge Instructions', 'Patient-facing post-visit care and follow-up plan');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `Notifications_ID` uuid NOT NULL,
  `User_id` uuid NOT NULL,
  `Communication_channel` varchar(50) NOT NULL,
  `Notification_message` varchar(1000) NOT NULL,
  `Template` varchar(100) DEFAULT NULL,
  `Timestamp` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`Notifications_ID`, `User_id`, `Communication_channel`, `Notification_message`, `Template`, `Timestamp`) VALUES
('443e5999-b457-51f5-83f7-0ebc104c1fbd', 'ccb07c12-481c-56de-aaa8-2aff3baa6196', 'SMS', 'Your troponin blood test results are verified and available.', 'Lab Results Alert', '2026-10-30 10:20:00'),
('0aa6c14d-330e-573d-8b1a-546a3f6637c0', 'f249dad0-91b8-5719-bae0-65bb88ccbca0', 'SMS', 'Your troponin blood test results are verified and available.', 'Lab Results Alert', '2026-10-09 10:20:00'),
('7d4dec65-9067-5eab-82b3-69268f2b9505', '5a0a86d6-a709-54b6-8e7a-ea294bf1c251', 'SMS', 'Your troponin blood test results are verified and available.', 'Lab Results Alert', '2026-10-16 10:20:00'),
('7eafbc40-762d-5ce0-840d-96e2156944f0', '8da41cb5-5205-5eb2-a2d2-41cbce592428', 'SMS', 'Your troponin blood test results are verified and available.', 'Lab Results Alert', '2026-11-27 10:20:00'),
('39c85858-3f0b-5b29-9098-9add65a58e41', '696ac09d-0a9f-563e-aac4-cd75139d2c3f', 'SMS', 'Your troponin blood test results are verified and available.', 'Lab Results Alert', '2026-11-06 10:20:00'),
('a1a1a1a1-a1a1-4a1a-8a1a-a1a1a1a1a071', '99999999-9999-4999-8999-999999999201', 'SMS', 'Your troponin blood test results are verified and available.', 'Lab Results Alert', '2026-12-04 10:20:00'),
('dc01873c-e7f3-5655-9416-b9d67d46fe6d', '986f239a-13e7-590f-a5e7-c5ac90641fbe', 'SMS', 'Your troponin blood test results are verified and available.', 'Lab Results Alert', '2026-11-13 10:20:00'),
('c75e99f4-fe1d-5190-b00b-f516fa24e33a', 'f32900d7-c4ee-5f06-bab9-b5f74ef61a9a', 'SMS', 'Your troponin blood test results are verified and available.', 'Lab Results Alert', '2026-11-20 10:20:00'),
('358b0adc-92dc-5d02-b52d-fef13094cf04', '0f6a3cbe-4097-5462-aa3a-9efd65e114f5', 'SMS', 'Your troponin blood test results are verified and available.', 'Lab Results Alert', '2026-10-23 10:20:00');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `Order_ID` uuid NOT NULL,
  `Priority` uuid NOT NULL,
  `Consent_ID` uuid NOT NULL,
  `Encounter_ID` uuid NOT NULL,
  `Staff_ID` uuid NOT NULL,
  `Order_Datetime` datetime NOT NULL,
  `Instructions` text DEFAULT NULL,
  `Created_At` datetime NOT NULL DEFAULT current_timestamp(),
  `Updated_At` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`Order_ID`, `Priority`, `Consent_ID`, `Encounter_ID`, `Staff_ID`, `Order_Datetime`, `Instructions`, `Created_At`, `Updated_At`) VALUES
('0cdbe8a4-3bf9-5f7f-a429-08300708c4af', '70707070-7070-4707-8707-707070707001', 'ce9fc13c-8edd-598f-a9b4-9e83d36408b6', 'd8881a97-73e5-5fc9-9caf-12b7f11d4ed8', 'f40e0fe0-ce28-5137-9d96-af6d3a054365', '2026-11-05 16:59:31', 'Prep patient for emergency laparoscopic appendicectomy in OT-01', '2026-11-06 16:59:31', NULL),
('8030ac73-47d3-58da-bc2d-09577ff0eb33', '70707070-7070-4707-8707-707070707002', '394b163b-ca57-56c1-a586-d8edfa10ca6a', 'e396c22e-d5d6-5284-b121-7b2966ec7df0', '54a1ebfc-149a-57fe-b365-162094f2bf7b', '2026-11-20 09:55:00', 'Dispense anti-anginal GTN spray and aspirin from outpatient pharmacy', '2026-11-20 16:59:31', NULL),
('f2b0bb2c-2688-5c4d-bc87-17fcebd680c7', '70707070-7070-4707-8707-707070707002', '5ca36949-c0cd-58eb-a190-eec0259df190', 'a47681ff-9790-56eb-8727-d51c79927895', '7055f698-1bd4-5a6f-a1f2-ca4a370749f7', '2026-10-23 09:55:00', 'Dispense anti-anginal GTN spray and aspirin from outpatient pharmacy', '2026-10-23 16:59:31', NULL),
('6a8b20e2-50cb-5912-b046-258c1d4c590a', '70707070-7070-4707-8707-707070707002', 'db103e61-dd1c-51b3-96d0-e361b37084d2', 'e3881d46-2aee-5395-98f2-095ffe800e1a', '2dfc4226-afb1-507c-8912-52999078bd43', '2026-11-06 09:50:00', 'Schedule elective coronary angioplasty and troponin follow-up', '2026-11-06 16:59:31', NULL),
('704f5a2a-45f2-592e-bda4-2e7283e19d1f', '70707070-7070-4707-8707-707070707002', '01b18a02-149f-58f8-acb7-fefdce855ea6', '2c21aa5c-e25d-5fff-9c3b-4dd191dd042a', '3f90805f-0c6b-5461-a5eb-a8719fc4df7f', '2026-10-09 09:50:00', 'Schedule elective coronary angioplasty and troponin follow-up', '2026-10-09 16:59:31', NULL),
('ffbc73ab-66b6-5db8-8ffb-323f356697a5', '70707070-7070-4707-8707-707070707002', 'db103e61-dd1c-51b3-96d0-e361b37084d2', 'e3881d46-2aee-5395-98f2-095ffe800e1a', '2dfc4226-afb1-507c-8912-52999078bd43', '2026-11-06 09:55:00', 'Dispense anti-anginal GTN spray and aspirin from outpatient pharmacy', '2026-11-06 16:59:31', NULL),
('19ba3bce-5246-5a1a-af21-425f42c73720', '70707070-7070-4707-8707-707070707002', 'e9ea08e2-0ded-5c9f-8fe1-c2c9aeb8671f', '2d70ceaf-44d3-5ae5-bcd2-8efb74ff45c5', '1f5f4520-2859-5adc-b901-95d11afd062f', '2026-11-13 09:50:00', 'Schedule elective coronary angioplasty and troponin follow-up', '2026-11-13 16:59:31', NULL),
('e25afe43-0831-5d44-a38f-43823ba6b92f', '70707070-7070-4707-8707-707070707002', '394b163b-ca57-56c1-a586-d8edfa10ca6a', 'e396c22e-d5d6-5284-b121-7b2966ec7df0', '54a1ebfc-149a-57fe-b365-162094f2bf7b', '2026-11-20 09:50:00', 'Schedule elective coronary angioplasty and troponin follow-up', '2026-11-20 16:59:31', NULL),
('55555555-5555-4555-8555-555555555001', '70707070-7070-4707-8707-707070707001', 'c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c102', '33333333-3333-4333-8333-333333333202', '88888888-8888-4888-8888-888888888002', '2026-12-03 16:59:31', 'Prep patient for emergency laparoscopic appendicectomy in OT-01', '2026-12-04 16:59:31', NULL),
('55555555-5555-4555-8555-555555555002', '70707070-7070-4707-8707-707070707002', 'c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c101', '33333333-3333-4333-8333-333333333201', '88888888-8888-4888-8888-888888888001', '2026-12-04 09:50:00', 'Schedule elective coronary angioplasty and troponin follow-up', '2026-12-04 16:59:31', NULL),
('55555555-5555-4555-8555-555555555003', '70707070-7070-4707-8707-707070707002', 'c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c101', '33333333-3333-4333-8333-333333333201', '88888888-8888-4888-8888-888888888001', '2026-12-04 09:55:00', 'Dispense anti-anginal GTN spray and aspirin from outpatient pharmacy', '2026-12-04 16:59:31', NULL),
('4a5d9061-02a7-5cd0-81e7-62195684397a', '70707070-7070-4707-8707-707070707001', '3216b524-f6db-5934-89a5-5dee0945f3b7', 'c079d6e6-8ecb-5f3d-ba75-144b7d7bb0dd', '9f4276f3-a220-582b-89ce-bd5ea1ef8045', '2026-10-22 16:59:31', 'Prep patient for emergency laparoscopic appendicectomy in OT-01', '2026-10-23 16:59:31', NULL),
('7d01c59b-4fd1-530c-82c4-679fdaa6edcc', '70707070-7070-4707-8707-707070707002', '7403a7cb-81bd-56b6-87e2-37468df2b806', '9b6578ed-2395-57bd-8ef5-91467f47136f', '51c8a694-844a-5139-ab7a-759de0d60f83', '2026-10-30 09:55:00', 'Dispense anti-anginal GTN spray and aspirin from outpatient pharmacy', '2026-10-30 16:59:31', NULL),
('c087936e-2497-582a-aead-6939e7e2996f', '70707070-7070-4707-8707-707070707001', '95e159bf-8c8a-53b4-b213-0496d42ba237', '9334c318-00d3-5549-a612-6035ed6b1b6b', 'afe48677-19a1-5551-b463-7c288a7e8213', '2026-11-26 16:59:31', 'Prep patient for emergency laparoscopic appendicectomy in OT-01', '2026-11-27 16:59:31', NULL),
('3e26194c-5d22-5695-9325-6a798f83119f', '70707070-7070-4707-8707-707070707002', '01b18a02-149f-58f8-acb7-fefdce855ea6', '2c21aa5c-e25d-5fff-9c3b-4dd191dd042a', '3f90805f-0c6b-5461-a5eb-a8719fc4df7f', '2026-10-09 09:55:00', 'Dispense anti-anginal GTN spray and aspirin from outpatient pharmacy', '2026-10-09 16:59:31', NULL),
('efd147ad-d8c2-56fc-ac7b-70ab634e2bae', '70707070-7070-4707-8707-707070707001', '29ce46cb-b3ab-57bc-9b94-6b4827dc47e1', '99703a0a-6ce4-5de8-abd9-1bfc9c08cd15', '2934bbbe-2ec4-55f3-b4b5-fe9d8c451b4f', '2026-11-19 16:59:31', 'Prep patient for emergency laparoscopic appendicectomy in OT-01', '2026-11-20 16:59:31', NULL),
('f22c1963-76fb-5282-a42d-716dbe747706', '70707070-7070-4707-8707-707070707002', 'be9c7849-d44b-5651-b6ef-57d63f5a8658', '4367c022-1a8f-5e82-8ec2-55133a152427', '3ff9a113-ca51-516f-9b43-6223e3201005', '2026-10-16 09:50:00', 'Schedule elective coronary angioplasty and troponin follow-up', '2026-10-16 16:59:31', NULL),
('2a13ec85-67a6-5528-a83a-803cf6282900', '70707070-7070-4707-8707-707070707001', 'fc42b412-2f08-554f-a684-7aebc60f1ac8', '759b4e08-9cf1-5bfd-af46-6f91be85b8df', 'e18e02fe-b7cd-57c2-b073-b9883e8b2344', '2026-10-29 16:59:31', 'Prep patient for emergency laparoscopic appendicectomy in OT-01', '2026-10-30 16:59:31', NULL),
('00996f79-2a2d-5625-94f7-94146d5bf4bc', '70707070-7070-4707-8707-707070707002', 'c792af18-a1a0-5e05-b9b2-8245994ce2ac', 'e0ab727f-bd39-543c-9cc8-7c96de4554d4', '0de551c5-542b-5e52-8406-4aa74ae5ef76', '2026-11-27 09:55:00', 'Dispense anti-anginal GTN spray and aspirin from outpatient pharmacy', '2026-11-27 16:59:31', NULL),
('52def935-153b-59dc-88db-a0a5146c2f77', '70707070-7070-4707-8707-707070707001', 'fe96f609-d83e-5ece-8855-df550280c8e8', '58b77cf6-1eff-5660-96cc-c9ae41209eb2', '36329177-aca3-5ce2-abc2-fb07810275fc', '2026-11-12 16:59:31', 'Prep patient for emergency laparoscopic appendicectomy in OT-01', '2026-11-13 16:59:31', NULL),
('00fb5ab4-c221-5dfc-9d3c-a75470b04e7f', '70707070-7070-4707-8707-707070707001', 'c172aefd-713e-554f-9b2a-110bf22e3da5', '7f26970d-3c5d-54e5-81fa-5f153017fac7', 'ddc42dfb-ea7a-570d-b3da-779d415623dd', '2026-10-15 16:59:31', 'Prep patient for emergency laparoscopic appendicectomy in OT-01', '2026-10-16 16:59:31', NULL),
('8f3c4d1d-4892-5c45-b3a5-c40e8fdbfc07', '70707070-7070-4707-8707-707070707002', '5ca36949-c0cd-58eb-a190-eec0259df190', 'a47681ff-9790-56eb-8727-d51c79927895', '7055f698-1bd4-5a6f-a1f2-ca4a370749f7', '2026-10-23 09:50:00', 'Schedule elective coronary angioplasty and troponin follow-up', '2026-10-23 16:59:31', NULL),
('67a953a0-991b-5326-a553-cab8bf2d892f', '70707070-7070-4707-8707-707070707001', '81cd87d6-175c-5bcf-97a5-04100f9f5ee9', 'cae83519-96ad-54cf-9085-385625c28766', 'c056220a-f95e-5e8a-b211-245933f08607', '2026-10-08 16:59:31', 'Prep patient for emergency laparoscopic appendicectomy in OT-01', '2026-10-09 16:59:31', NULL),
('7bd7ce83-4d61-5a22-a1d4-d21739b6e63e', '70707070-7070-4707-8707-707070707002', '7403a7cb-81bd-56b6-87e2-37468df2b806', '9b6578ed-2395-57bd-8ef5-91467f47136f', '51c8a694-844a-5139-ab7a-759de0d60f83', '2026-10-30 09:50:00', 'Schedule elective coronary angioplasty and troponin follow-up', '2026-10-30 16:59:31', NULL),
('7dc4d80b-4686-50f1-983c-da900c0cb0c2', '70707070-7070-4707-8707-707070707002', 'be9c7849-d44b-5651-b6ef-57d63f5a8658', '4367c022-1a8f-5e82-8ec2-55133a152427', '3ff9a113-ca51-516f-9b43-6223e3201005', '2026-10-16 09:55:00', 'Dispense anti-anginal GTN spray and aspirin from outpatient pharmacy', '2026-10-16 16:59:31', NULL),
('a41dca2e-cdb8-5696-a303-e7c32431fbba', '70707070-7070-4707-8707-707070707002', 'e9ea08e2-0ded-5c9f-8fe1-c2c9aeb8671f', '2d70ceaf-44d3-5ae5-bcd2-8efb74ff45c5', '1f5f4520-2859-5adc-b901-95d11afd062f', '2026-11-13 09:55:00', 'Dispense anti-anginal GTN spray and aspirin from outpatient pharmacy', '2026-11-13 16:59:31', NULL),
('291178fe-4854-5ec9-9988-f3bdd467c08c', '70707070-7070-4707-8707-707070707002', 'c792af18-a1a0-5e05-b9b2-8245994ce2ac', 'e0ab727f-bd39-543c-9cc8-7c96de4554d4', '0de551c5-542b-5e52-8406-4aa74ae5ef76', '2026-11-27 09:50:00', 'Schedule elective coronary angioplasty and troponin follow-up', '2026-11-27 16:59:31', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `order_invoice`
--

CREATE TABLE `order_invoice` (
  `Invoice_Item_ID` uuid NOT NULL,
  `Order_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_invoice`
--

INSERT INTO `order_invoice` (`Invoice_Item_ID`, `Order_ID`) VALUES
('42fefcb7-9574-5b38-9d60-1089ea40ae50', '7bd7ce83-4d61-5a22-a1d4-d21739b6e63e'),
('f8d42b9d-7f1a-52e4-8183-358f839e4eae', '19ba3bce-5246-5a1a-af21-425f42c73720'),
('ff6e6ece-f77a-5408-8c36-5c3286935be7', '704f5a2a-45f2-592e-bda4-2e7283e19d1f'),
('2a3ae2be-aed2-58b3-b7db-720afc42d9cc', 'e25afe43-0831-5d44-a38f-43823ba6b92f'),
('ad0c1b40-c9c2-51e8-ab7d-7b50af7fce4c', '8f3c4d1d-4892-5c45-b3a5-c40e8fdbfc07'),
('6f8622d4-5cf2-51d8-935e-7e4b5f8cd8f5', 'f22c1963-76fb-5282-a42d-716dbe747706'),
('553eeb91-041c-512f-a8cf-81946971c495', '6a8b20e2-50cb-5912-b046-258c1d4c590a'),
('b2f97b83-7c28-5821-bcab-d4d466c765e2', '291178fe-4854-5ec9-9988-f3bdd467c08c'),
('e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e051', '55555555-5555-4555-8555-555555555002');

-- --------------------------------------------------------

--
-- Table structure for table `patient_allergies`
--

CREATE TABLE `patient_allergies` (
  `Allergy_ID` uuid NOT NULL DEFAULT uuid(),
  `Patient_ID` uuid NOT NULL,
  `Allergy_Note` text DEFAULT NULL,
  `Allergen_Name` varchar(150) NOT NULL,
  `Allergy_Type` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `patient_allergies`
--

INSERT INTO `patient_allergies` (`Allergy_ID`, `Patient_ID`, `Allergy_Note`, `Allergen_Name`, `Allergy_Type`) VALUES
('8edb4fdf-0e92-5c6c-b210-0264e13f7303', 'e6b9b3e4-421e-5d08-8dc9-79d9ee718c72', 'Contact dermatitis on prolonged exposure; use nitrile surgical gloves', 'Natural Rubber Latex', 'Environmental / Material'),
('4dae6a4c-72f6-5e25-974d-0360aec93c0e', '977e7af8-8696-5a49-adc7-a50733f48e91', 'Contact dermatitis on prolonged exposure; use nitrile surgical gloves', 'Natural Rubber Latex', 'Environmental / Material'),
('c034f5fd-cee8-5d4a-9668-0f7c34eee109', '0b3fae67-b299-571c-ad79-4250bc07deeb', 'Contact dermatitis on prolonged exposure; use nitrile surgical gloves', 'Natural Rubber Latex', 'Environmental / Material'),
('8a634dbc-76b0-5707-bb67-10d71fa26e8f', 'c6d9b49e-ca63-58f4-a8a4-2df886a873a7', 'Contact dermatitis on prolonged exposure; use nitrile surgical gloves', 'Natural Rubber Latex', 'Environmental / Material'),
('4091c9d9-a00a-5041-989f-1463ba4c0950', 'f1277ac9-fabf-5dd1-b912-f736e28de2d9', 'Develops widespread urticarial rash within 30 minutes of administration', 'Penicillin V', 'Medication'),
('3a43c178-e77e-588c-826a-4240bb652695', '62ba5fa4-ff5a-5ec2-ad49-5222403c815b', 'Contact dermatitis on prolonged exposure; use nitrile surgical gloves', 'Natural Rubber Latex', 'Environmental / Material'),
('1306b578-b746-5982-98fe-7a0f42f8cda0', '568c9f9a-4f52-584f-be0f-760e370e2209', 'Develops widespread urticarial rash within 30 minutes of administration', 'Penicillin V', 'Medication'),
('303da72c-3aef-540d-b7f8-7e681f670e1e', 'de37636d-7a37-5a7a-83af-5ecfd97d164d', 'Develops widespread urticarial rash within 30 minutes of administration', 'Penicillin V', 'Medication'),
('cfc62fa6-3dcc-5009-a0e2-81623a8d0bed', 'af49eb84-9b42-5bc6-9f87-620df8ced562', 'Develops widespread urticarial rash within 30 minutes of administration', 'Penicillin V', 'Medication'),
('9c88b5c2-33a6-5d22-bb29-a2d80b3ad3f4', 'daae12cf-2a33-5259-9970-12c46e1773a1', 'Develops widespread urticarial rash within 30 minutes of administration', 'Penicillin V', 'Medication'),
('6e6e9227-3408-587f-838e-a445d375f828', '1c1c7255-8bdb-5586-a35a-ace50ff952e2', 'Develops widespread urticarial rash within 30 minutes of administration', 'Penicillin V', 'Medication'),
('ba1e56a2-b2d0-5be9-a49b-acec0c2f98e0', '8e0c099f-fa3f-59d1-b61b-5c5c9bc85c81', 'Develops widespread urticarial rash within 30 minutes of administration', 'Penicillin V', 'Medication'),
('b1b1b1b1-b1b1-4b1b-8b1b-b1b1b1b1b101', '99999999-9999-4999-8999-999999999401', 'Develops widespread urticarial rash within 30 minutes of administration', 'Penicillin V', 'Medication'),
('b1b1b1b1-b1b1-4b1b-8b1b-b1b1b1b1b102', '99999999-9999-4999-8999-999999999401', 'Contact dermatitis on prolonged exposure; use nitrile surgical gloves', 'Natural Rubber Latex', 'Environmental / Material'),
('aa51d3b1-4a41-5342-8021-be919c07930b', 'bff1f94b-3d9f-5bae-a802-cba74a710594', 'Develops widespread urticarial rash within 30 minutes of administration', 'Penicillin V', 'Medication'),
('c6d80481-503e-5b0d-b6d7-c2cb89b615b9', 'bd3efb86-84e1-5871-a991-6b19e51aeefb', 'Contact dermatitis on prolonged exposure; use nitrile surgical gloves', 'Natural Rubber Latex', 'Environmental / Material'),
('7f04e82e-f78d-5488-bb1c-ec381ef7378c', '8ac939fc-7096-52c5-8deb-e339cb55e764', 'Contact dermatitis on prolonged exposure; use nitrile surgical gloves', 'Natural Rubber Latex', 'Environmental / Material'),
('c0f84431-4bba-5f4a-8356-fbf679f63a24', 'fcedc819-97f9-5aa5-843a-adfe3be4cd55', 'Contact dermatitis on prolonged exposure; use nitrile surgical gloves', 'Natural Rubber Latex', 'Environmental / Material');

-- --------------------------------------------------------

--
-- Table structure for table `patient_case_info`
--

CREATE TABLE `patient_case_info` (
  `Case_ID` uuid NOT NULL,
  `Condition_severe` tinyint(1) NOT NULL DEFAULT 0,
  `Attending_staff_list_ID` uuid NOT NULL,
  `Case_open_date` datetime NOT NULL DEFAULT current_timestamp(),
  `Case_close_date` datetime DEFAULT NULL,
  `Symptom_ID` uuid DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patient_case_info`
--

INSERT INTO `patient_case_info` (`Case_ID`, `Condition_severe`, `Attending_staff_list_ID`, `Case_open_date`, `Case_close_date`, `Symptom_ID`, `is_active`, `deleted_at`) VALUES
('e9a2d7aa-3304-5359-9443-113055ceca2f', 1, 'fea0b9fd-71c3-5f37-98d5-5ec22c219cdd', '2026-11-05 00:00:00', NULL, 'a1a1a1a1-a1a1-4a1a-8a1a-a1a1a1a1a099', 1, NULL),
('20bf0ca2-d2f9-5992-bd59-139378a2582f', 1, 'b2c6c406-b0fe-5a9a-8a3a-fd893c2fa348', '2026-11-19 00:00:00', NULL, 'a1a1a1a1-a1a1-4a1a-8a1a-a1a1a1a1a099', 1, NULL),
('8192ada5-ce98-509e-aa5b-38e402a9fb9e', 1, '04cdbf83-f9ac-5fdb-80a5-6e6668fbdae6', '2026-10-08 00:00:00', NULL, 'a1a1a1a1-a1a1-4a1a-8a1a-a1a1a1a1a099', 1, NULL),
('07dbc9be-3e64-57de-9cf8-4221abb80ed7', 1, '9f4ef941-42c5-5eaa-901e-bca7293a5efd', '2026-10-22 00:00:00', NULL, 'a1a1a1a1-a1a1-4a1a-8a1a-a1a1a1a1a099', 1, NULL),
('98b08267-6792-5d7b-a550-83b4372b3194', 1, 'ead3e849-802f-5bf0-ad62-03249a512797', '2026-10-15 00:00:00', NULL, 'a1a1a1a1-a1a1-4a1a-8a1a-a1a1a1a1a099', 1, NULL),
('3b4ee058-589b-5c66-bc63-8f8f16f589a7', 1, '2cf07551-491f-5dc8-a41e-48e309ab782e', '2026-10-29 00:00:00', NULL, 'a1a1a1a1-a1a1-4a1a-8a1a-a1a1a1a1a099', 1, NULL),
('a1a1a1a1-a1a1-4a1a-8a1a-a1a1a1a1a041', 1, 'a1a1a1a1-a1a1-4a1a-8a1a-a1a1a1a1a031', '2026-12-03 00:00:00', NULL, 'a1a1a1a1-a1a1-4a1a-8a1a-a1a1a1a1a099', 1, NULL),
('da331ae6-b79a-5b78-8c20-bec160b2f343', 1, '716bc70e-23fc-5eeb-9081-8e1ffa9d873c', '2026-11-26 00:00:00', NULL, 'a1a1a1a1-a1a1-4a1a-8a1a-a1a1a1a1a099', 1, NULL),
('8022d8dc-95dc-5068-8d66-e80cb970d2a0', 1, 'ccc18353-11d7-5d08-a12b-eff501985cff', '2026-11-12 00:00:00', NULL, 'a1a1a1a1-a1a1-4a1a-8a1a-a1a1a1a1a099', 1, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `patient_handover`
--

CREATE TABLE `patient_handover` (
  `Patient_Handover_ID` uuid NOT NULL DEFAULT uuid(),
  `Emergency_Visit_ID` uuid NOT NULL,
  `Handover_From_Staff_ID` uuid NOT NULL,
  `Handover_To_Staff_ID` uuid NOT NULL,
  `Handover_Datetime` datetime NOT NULL DEFAULT current_timestamp(),
  `Handover_Reason` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `patient_handover`
--

INSERT INTO `patient_handover` (`Patient_Handover_ID`, `Emergency_Visit_ID`, `Handover_From_Staff_ID`, `Handover_To_Staff_ID`, `Handover_Datetime`, `Handover_Reason`) VALUES
('85b067de-03d4-5c9d-ae40-322007588d43', 'f8154309-5890-53ce-95c1-2c6ba1a3287d', '7055f698-1bd4-5a6f-a1f2-ca4a370749f7', '9f4276f3-a220-582b-89ce-bd5ea1ef8045', '2026-10-22 18:47:12', 'Surgical handover for emergency laparoscopic appendicectomy'),
('7bb53c30-8fdd-5d9c-98b4-33f8ec43d3bc', '54b6b9f1-2355-5bf3-bc83-c92acf416615', '0de551c5-542b-5e52-8406-4aa74ae5ef76', 'afe48677-19a1-5551-b463-7c288a7e8213', '2026-11-26 18:47:12', 'Surgical handover for emergency laparoscopic appendicectomy'),
('faadface-8717-5276-99c9-755e6847cb0d', '04eceb4a-4a72-5bc8-9c8f-a9a99f8fa3ea', '3ff9a113-ca51-516f-9b43-6223e3201005', 'ddc42dfb-ea7a-570d-b3da-779d415623dd', '2026-10-15 18:47:12', 'Surgical handover for emergency laparoscopic appendicectomy'),
('b1b1b1b1-b1b1-4b1b-8b1b-b1b1b1b1b091', 'b1b1b1b1-b1b1-4b1b-8b1b-b1b1b1b1b061', '88888888-8888-4888-8888-888888888001', '88888888-8888-4888-8888-888888888002', '2026-12-03 18:47:12', 'Surgical handover for emergency laparoscopic appendicectomy'),
('9a81a4a7-6f19-577a-bfb2-b851a250092b', '1db99987-d536-5cb2-8fe1-7eee0b2830b6', '2dfc4226-afb1-507c-8912-52999078bd43', 'f40e0fe0-ce28-5137-9d96-af6d3a054365', '2026-11-05 18:47:12', 'Surgical handover for emergency laparoscopic appendicectomy'),
('8a02108d-499a-598a-b7b0-bb72f5e4eb49', 'd4bb5c04-2e70-5561-a3c0-aaab7feebb42', '51c8a694-844a-5139-ab7a-759de0d60f83', 'e18e02fe-b7cd-57c2-b073-b9883e8b2344', '2026-10-29 18:47:12', 'Surgical handover for emergency laparoscopic appendicectomy'),
('da49e627-4885-55b9-8f0c-cddd8dfc096d', 'f5e08f55-628a-5b0c-9995-38ff218903c0', '3f90805f-0c6b-5461-a5eb-a8719fc4df7f', 'c056220a-f95e-5e8a-b211-245933f08607', '2026-10-08 18:47:12', 'Surgical handover for emergency laparoscopic appendicectomy'),
('21d6c5a3-0f7f-5faf-a17e-d7504776e552', '75b3beac-4846-57e1-aed0-086ee099a4d8', '54a1ebfc-149a-57fe-b365-162094f2bf7b', '2934bbbe-2ec4-55f3-b4b5-fe9d8c451b4f', '2026-11-19 18:47:12', 'Surgical handover for emergency laparoscopic appendicectomy'),
('404240ae-a059-5dbf-bc18-f496eb11ecbd', 'e692e25f-6569-5081-8326-2f7517e4ef61', '1f5f4520-2859-5adc-b901-95d11afd062f', '36329177-aca3-5ce2-abc2-fb07810275fc', '2026-11-12 18:47:12', 'Surgical handover for emergency laparoscopic appendicectomy');

-- --------------------------------------------------------

--
-- Table structure for table `patient_medical_record`
--

CREATE TABLE `patient_medical_record` (
  `Patient_ID` uuid NOT NULL,
  `MRN` varchar(50) DEFAULT NULL,
  `User_ID` uuid NOT NULL,
  `Prescription_ID` uuid DEFAULT NULL,
  `Case_ID` uuid DEFAULT NULL,
  `User_contact_info_ID` uuid DEFAULT NULL,
  `Patient_case_history_ID` uuid DEFAULT NULL,
  `Diagnoses_ID` uuid DEFAULT NULL,
  `Next_Of_Kin_ID` uuid DEFAULT NULL,
  `Address` varchar(255) DEFAULT NULL,
  `Height` decimal(10,3) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patient_medical_record`
--

INSERT INTO `patient_medical_record` (`Patient_ID`, `MRN`, `User_ID`, `Prescription_ID`, `Case_ID`, `User_contact_info_ID`, `Patient_case_history_ID`, `Diagnoses_ID`, `Next_Of_Kin_ID`, `Address`, `Height`, `is_active`, `deleted_at`) VALUES
('daae12cf-2a33-5259-9970-12c46e1773a1', 'DEMO-07-001', '5a0a86d6-a709-54b6-8e7a-ea294bf1c251', NULL, NULL, '6e6e10b6-3605-5415-9831-41c86d0d0ee5', NULL, NULL, NULL, '70 Example Lane, Test Town', 176.000, 1, NULL),
('c6d9b49e-ca63-58f4-a8a4-2df886a873a7', 'DEMO-02-002', 'b0ddeeef-f050-5ad1-b5f1-0420ec048f24', NULL, NULL, '6bd7079c-9833-565f-a1f8-c3abb36b5366', NULL, NULL, NULL, '21 Example Lane, Test Town', 168.000, 1, NULL),
('0b3fae67-b299-571c-ad79-4250bc07deeb', 'DEMO-07-002', 'e2f07d67-dca9-5145-879d-9fcf915c9887', NULL, NULL, '0ed1fa8b-87c7-5c88-ac2d-068df6976857', NULL, NULL, NULL, '71 Example Lane, Test Town', 183.000, 1, NULL),
('62ba5fa4-ff5a-5ec2-ad49-5222403c815b', 'DEMO-04-002', '1df00d2a-7eed-536b-b027-2f1976780e0f', NULL, NULL, '3b5b1b71-dada-5fcf-8e32-f348abb191ad', NULL, NULL, NULL, '41 Example Lane, Test Town', 174.000, 1, NULL),
('8e0c099f-fa3f-59d1-b61b-5c5c9bc85c81', 'DEMO-04-001', '696ac09d-0a9f-563e-aac4-cd75139d2c3f', NULL, NULL, '1c859ae6-785a-5097-9bbb-19c1825aba2c', NULL, NULL, NULL, '40 Example Lane, Test Town', 167.000, 1, NULL),
('de37636d-7a37-5a7a-83af-5ecfd97d164d', 'DEMO-06-001', '0f6a3cbe-4097-5462-aa3a-9efd65e114f5', NULL, NULL, 'b2e3ee2a-0ea4-5661-aac4-1e9f2bf1c1c3', NULL, NULL, NULL, '60 Example Lane, Test Town', 173.000, 1, NULL),
('af49eb84-9b42-5bc6-9f87-620df8ced562', 'DEMO-03-001', '986f239a-13e7-590f-a5e7-c5ac90641fbe', NULL, NULL, '498fa3e8-3668-577d-8ad9-c1b47365bfc4', NULL, NULL, NULL, '30 Example Lane, Test Town', 164.000, 1, NULL),
('bd3efb86-84e1-5871-a991-6b19e51aeefb', 'DEMO-01-002', 'b3f032c3-ec56-5bc1-8cff-5198bf474c2d', NULL, NULL, 'b5d627d8-7a20-530f-8587-fb63ec202871', NULL, NULL, NULL, '11 Example Lane, Test Town', 165.000, 1, NULL),
('568c9f9a-4f52-584f-be0f-760e370e2209', 'DEMO-08-001', 'f249dad0-91b8-5719-bae0-65bb88ccbca0', NULL, NULL, '4c7a5e15-7c2a-5827-9812-0977ee32a3fa', NULL, NULL, NULL, '80 Example Lane, Test Town', 179.000, 1, NULL),
('e6b9b3e4-421e-5d08-8dc9-79d9ee718c72', 'DEMO-08-002', 'bf0a19f1-41a6-5f16-b793-4745016aff27', NULL, NULL, 'eb4355aa-b141-5084-93dd-dc4c1767d3ff', NULL, NULL, NULL, '81 Example Lane, Test Town', 186.000, 1, NULL),
('99999999-9999-4999-8999-999999999401', 'NHS-CAM-100421', '99999999-9999-4999-8999-999999999201', NULL, NULL, '99999999-9999-4999-8999-999999999301', NULL, NULL, NULL, '24 Mill Road, Cambridge CB1 2AD', 168.500, 1, NULL),
('99999999-9999-4999-8999-999999999402', 'NHS-CAM-100422', '99999999-9999-4999-8999-999999999202', NULL, NULL, '99999999-9999-4999-8999-999999999302', NULL, NULL, NULL, '18 Trumpington Street, Cambridge CB2 1QA', 179.000, 1, NULL),
('977e7af8-8696-5a49-adc7-a50733f48e91', 'DEMO-03-002', 'afea6c58-5a06-5060-bc89-b61d391fad90', NULL, NULL, 'a5979769-66d9-52f0-8ab8-d8eba266a865', NULL, NULL, NULL, '31 Example Lane, Test Town', 171.000, 1, NULL),
('1c1c7255-8bdb-5586-a35a-ace50ff952e2', 'DEMO-05-001', 'ccb07c12-481c-56de-aaa8-2aff3baa6196', NULL, NULL, '3d39a583-6987-5fcc-9d7c-1796b223e7f1', NULL, NULL, NULL, '50 Example Lane, Test Town', 170.000, 1, NULL),
('fcedc819-97f9-5aa5-843a-adfe3be4cd55', 'DEMO-06-002', '691d6b6e-54a4-56c7-93fc-997d8ee18065', NULL, NULL, 'f0adc1f9-acd8-5c49-969e-49a4fa5373ae', NULL, NULL, NULL, '61 Example Lane, Test Town', 180.000, 1, NULL),
('bff1f94b-3d9f-5bae-a802-cba74a710594', 'DEMO-02-001', 'f32900d7-c4ee-5f06-bab9-b5f74ef61a9a', NULL, NULL, '32229bda-0da1-5f0a-afe7-3ee78bd972b8', NULL, NULL, NULL, '20 Example Lane, Test Town', 161.000, 1, NULL),
('8ac939fc-7096-52c5-8deb-e339cb55e764', 'DEMO-05-002', 'd2adc9c8-3a73-533e-99fc-5cd7aefed850', NULL, NULL, 'ea9e2477-653e-5791-b852-1cdd1501948e', NULL, NULL, NULL, '51 Example Lane, Test Town', 177.000, 1, NULL),
('f1277ac9-fabf-5dd1-b912-f736e28de2d9', 'DEMO-01-001', '8da41cb5-5205-5eb2-a2d2-41cbce592428', NULL, NULL, '5e127de2-bcb2-5741-9b25-d233ac8c386f', NULL, NULL, NULL, '10 Example Lane, Test Town', 158.000, 1, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `patient_transfer`
--

CREATE TABLE `patient_transfer` (
  `Patient_Transfer_ID` uuid NOT NULL DEFAULT uuid(),
  `Admission_ID` uuid NOT NULL,
  `From_Bed_ID` uuid NOT NULL,
  `To_Bed_ID` uuid NOT NULL,
  `Transfer_Reason` varchar(255) NOT NULL,
  `Transfer_DateTime` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patient_transfer`
--

INSERT INTO `patient_transfer` (`Patient_Transfer_ID`, `Admission_ID`, `From_Bed_ID`, `To_Bed_ID`, `Transfer_Reason`, `Transfer_DateTime`) VALUES
('bb5125c0-d7e2-5afb-ba6f-2a661e1a54a1', '38632887-2be8-5ccd-b352-0a320dbdd31e', '06cbe55f-87eb-53b8-a08d-56964968a46e', 'f008965f-6811-5482-bb4b-b1d9f1a8f612', 'Transferred from Cardiac Care to Surgical Recovery post-op', '2026-10-23 16:08:54'),
('c7059564-db20-541e-a0ce-354f34989532', '068b4569-d222-56a3-9192-0d406e004cd3', '2167fa88-57b2-54c6-a678-5d0eb76b5754', '615f5fd4-d62e-51ae-82de-43bf363e8d3f', 'Transferred from Cardiac Care to Surgical Recovery post-op', '2026-10-30 16:08:54'),
('e3e67f45-e62e-5fe7-b781-3b215cf1f226', 'c2efbdb3-375c-57f8-a8d6-ec3eb3c448cd', '062e4792-6638-588d-8e1e-2dc81ea7ffc3', 'ba1eb04b-9d3e-5470-8398-9e12c1aa4d83', 'Transferred from Cardiac Care to Surgical Recovery post-op', '2026-10-16 16:08:54'),
('954d688a-a576-5163-96da-5b18f9e3595f', 'f840b36d-d4f1-5dfe-931d-54a409b95940', '5f4748c3-c8da-551b-89ab-69efb7399344', '79bba8e5-047c-519d-b6e1-1f5a394ac0e3', 'Transferred from Cardiac Care to Surgical Recovery post-op', '2026-11-06 16:08:54'),
('77777777-7777-4777-8777-777777777101', '77777777-7777-4777-8777-777777777001', '11111111-1111-4111-8111-111111111911', '11111111-1111-4111-8111-111111111913', 'Transferred from Cardiac Care to Surgical Recovery post-op', '2026-12-04 16:08:54'),
('2ed32aaa-cd2f-5f41-b81d-865318aa6e8b', '80c6bf50-d0f9-5d96-9a88-7e302ab6da2d', 'ea3432d0-51c0-5c32-aa98-1a5eb80a2098', '1878688c-db50-5f0a-8564-e47cedc9a263', 'Transferred from Cardiac Care to Surgical Recovery post-op', '2026-11-20 16:08:54'),
('df338900-c159-586d-a544-9feb918383b0', '2c99009f-a50f-5a91-bda3-27727213b0a9', 'ee944e1e-5f3b-5d0d-96de-b8dc233d492d', 'de588907-54af-5f50-87d2-88559124faea', 'Transferred from Cardiac Care to Surgical Recovery post-op', '2026-11-27 16:08:54'),
('6aad61c7-5639-5997-ad29-d8c187180b1f', 'edd397bd-4e7e-59dc-beef-3c5fd4787adb', 'a9007d2b-2b5b-590f-bbd6-5579d66741b6', 'e0929563-3c6e-5439-96f5-07ab3fddb95d', 'Transferred from Cardiac Care to Surgical Recovery post-op', '2026-11-13 16:08:54'),
('52f568da-fd58-51dd-9bfc-fc8435baa3d8', 'f3c466ae-4743-568a-855b-cdebcb75a8fe', '180b3c28-87cf-59ed-b027-9a1a6c27f44f', 'e2f856c2-10b2-5ed6-b261-70fb75b5c038', 'Transferred from Cardiac Care to Surgical Recovery post-op', '2026-10-09 16:08:54');

-- --------------------------------------------------------

--
-- Table structure for table `pharmacy`
--

CREATE TABLE `pharmacy` (
  `Pharmacy_ID` uuid NOT NULL,
  `Document_ID` uuid DEFAULT NULL,
  `Prescription_ID` uuid DEFAULT NULL,
  `Address` varchar(60) NOT NULL,
  `Company_Email` varchar(255) DEFAULT NULL,
  `Company_Phone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pharmacy`
--

INSERT INTO `pharmacy` (`Pharmacy_ID`, `Document_ID`, `Prescription_ID`, `Address`, `Company_Email`, `Company_Phone`) VALUES
('20a9bda4-71c2-5e2f-a7ea-15798a713e84', NULL, '2fb43ffa-dcb5-536b-8190-0f552119e00c', '2 Example Pharmacy Road', 'pharmacy2@example.invalid', '07700900202'),
('82bf624f-9300-53cd-9244-598e1ae25ea5', NULL, 'af294f49-ac52-5f10-a94f-7e015db5f3c0', '4 Example Pharmacy Road', 'pharmacy4@example.invalid', '07700900204'),
('6a3002fd-736e-5a06-804c-6429f68dcb22', NULL, '837d61d1-bee3-5682-a584-06f11159c17d', '8 Example Pharmacy Road', 'pharmacy8@example.invalid', '07700900208'),
('8f41248e-1bac-5769-a2bb-7222e99a398f', NULL, 'bc4c6651-1e7d-53d8-abe8-fa9e58b36c04', '1 Example Pharmacy Road', 'pharmacy1@example.invalid', '07700900201'),
('73737373-7373-4737-8737-737373737001', NULL, '72727272-7272-4727-8727-727272727001', 'Outpatient Concourse, Addenbrooke\'s, Cambridge', 'pharmacy.addenbrookes@example.nhs.uk', '+44 1223 245400'),
('509387e0-c9b1-5dcb-afe4-d60170fdf6da', NULL, 'a56f426f-2693-530f-b13b-43e16153036a', '7 Example Pharmacy Road', 'pharmacy7@example.invalid', '07700900207'),
('af54b313-ffa4-5a1f-b793-da23b2c15b87', NULL, 'fce21008-9426-5198-b28c-4dc56ee180f8', '6 Example Pharmacy Road', 'pharmacy6@example.invalid', '07700900206'),
('5f920e26-c29f-59ef-a69e-dbd08a90032d', NULL, 'ef0783cb-55e5-5c6a-ab0c-fd460dd573d6', '3 Example Pharmacy Road', 'pharmacy3@example.invalid', '07700900203'),
('bbd6f5bd-a4a2-55e4-815f-e669e2625e70', NULL, '176e6d20-9a09-50db-8849-0e9664af657d', '5 Example Pharmacy Road', 'pharmacy5@example.invalid', '07700900205');

-- --------------------------------------------------------

--
-- Table structure for table `phone_number`
--

CREATE TABLE `phone_number` (
  `Phone_number_ID` uuid NOT NULL,
  `User_ID` uuid NOT NULL,
  `Phone_number` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `phone_number`
--

INSERT INTO `phone_number` (`Phone_number_ID`, `User_ID`, `Phone_number`) VALUES
('ec24b7c8-85a4-556a-9afd-038e3f085f6c', '29c3cde8-a83a-53fa-99d8-70ec7e816bca', '07700900114'),
('d3658938-f53b-51d4-b322-0a6a28b791dd', '42fa15d9-be58-53e0-b333-cde89d7b576c', '07700900106'),
('7795b137-c11c-50da-abfd-0bbf081011ea', '0f6a3cbe-4097-5462-aa3a-9efd65e114f5', '07700900124'),
('326919f7-1180-5ae4-9f6d-0fba854b6c59', '8da41cb5-5205-5eb2-a2d2-41cbce592428', '07700900104'),
('fabaa4cc-b461-5c38-9e4c-13e2326bc2fd', 'de9752d8-4039-5e06-a9d7-82c8ffbeab54', '07700900126'),
('adf40795-3cff-5635-8cdc-16ae55a8d8fb', '986f239a-13e7-590f-a5e7-c5ac90641fbe', '07700900112'),
('4c3d676b-e45d-5577-a7a9-1db3f502ac7d', '348bbdcf-778a-5225-83a1-5d510a70fb9f', '07700900115'),
('6f8e3d8f-006b-5698-9809-1e80e74f8af7', 'bf0a19f1-41a6-5f16-b793-4745016aff27', '07700900133'),
('3aff3288-6423-5495-ab52-22fe4bf1ad1f', 'afea6c58-5a06-5060-bc89-b61d391fad90', '07700900113'),
('c58fcae1-19eb-5824-af92-38ef1674194f', 'b0ddeeef-f050-5ad1-b5f1-0420ec048f24', '07700900109'),
('bb2b9e8b-a44c-518c-bca4-3d877241f08a', '1df00d2a-7eed-536b-b027-2f1976780e0f', '07700900117'),
('cb6c9647-1389-535e-8cb5-427f8f462b08', 'd4eb3a0e-a391-5960-84f7-b42ce49f47db', '07700900119'),
('1e1fa8c5-fac9-5370-be62-4b4094ed8ac7', 'e2f07d67-dca9-5145-879d-9fcf915c9887', '07700900129'),
('c44ddc48-ac81-5cdd-9b2d-4d31eee09732', 'f249dad0-91b8-5719-bae0-65bb88ccbca0', '07700900132'),
('d5798044-f0eb-5087-b641-510ecd6a0942', '1b784de8-dc0a-597c-a2ad-275242aa460b', '07700900131'),
('4abf520d-1bde-5ae9-bc47-5e0c8f9be61e', 'e5df0a03-441e-5730-b295-67e75549d1bb', '07700900122'),
('91ecf57f-9fbd-5529-aff0-65d640575096', '691d6b6e-54a4-56c7-93fc-997d8ee18065', '07700900125'),
('5b48654e-291f-56ca-8409-731615d23f6b', '746f9c18-f4e3-54ff-88bd-9a633e4d64e8', '07700900135'),
('5adb82a3-e818-5a49-9ad4-780271728b9f', 'd2adc9c8-3a73-533e-99fc-5cd7aefed850', '07700900121'),
('a9fe0e82-d5a5-5f6b-afd8-832246448da6', '77b1ae88-2f9c-5700-a102-6a06e35b043f', '07700900107'),
('7e034f6f-8066-57ae-b745-9790ede3c315', '0d096dd8-e791-510a-bbda-5296c6ff319b', '07700900111'),
('99999999-9999-4999-8999-999999999101', '99999999-9999-4999-8999-999999999201', '+44 7700 900111'),
('99999999-9999-4999-8999-999999999102', '99999999-9999-4999-8999-999999999202', '+44 7700 900222'),
('99999999-9999-4999-8999-999999999103', '99999999-9999-4999-8999-999999999203', '+44 7700 900333'),
('99999999-9999-4999-8999-999999999104', '99999999-9999-4999-8999-999999999204', '+44 7700 900444'),
('587ae3b3-88ab-55df-a6b6-9b55211f0c75', '5a0a86d6-a709-54b6-8e7a-ea294bf1c251', '07700900128'),
('297d78bf-fcdb-5588-ba7a-b8af4d718850', 'ccb07c12-481c-56de-aaa8-2aff3baa6196', '07700900120'),
('a4eba81a-db57-589d-9e8a-ba078a469167', '758eba6d-2d2f-53d1-83ac-a9c606d17e2e', '07700900123'),
('45ba3545-051c-56ca-a5ab-c44100bdc537', 'b3f032c3-ec56-5bc1-8cff-5198bf474c2d', '07700900105'),
('eed2f876-bda2-5250-8fc3-c92da3d25c82', 'b83a9bd3-6653-5b68-a26a-628fa8790211', '07700900118'),
('730b9fc3-77a8-5678-90c9-d2ccec4e4b68', 'db80ad20-5bc6-529b-a1c1-0f3824037001', '07700900110'),
('c0bf1766-85ee-5273-bbd3-da8d2cd5559e', '61acc928-f85f-52ff-8678-36098a5a0444', '07700900134'),
('314d6ae4-f3d0-559c-a514-e5ec47558d78', '696ac09d-0a9f-563e-aac4-cd75139d2c3f', '07700900116'),
('2a26069e-a72b-5073-a7f2-ea22110a56ce', '417a945c-fa61-5c0a-b785-6a461aeb2036', '07700900130'),
('48a72153-2d06-5eb6-a9fc-ee3a08d1ab45', '0ca2f6af-0694-52eb-baad-d6fea3de4389', '07700900127'),
('02e0b826-1009-5022-a538-fd331278cc67', 'f32900d7-c4ee-5f06-bab9-b5f74ef61a9a', '07700900108');

-- --------------------------------------------------------

--
-- Table structure for table `prescription`
--

CREATE TABLE `prescription` (
  `Prescription_ID` uuid NOT NULL,
  `Consuming_Time_ID` uuid NOT NULL,
  `Medication_Name` varchar(255) NOT NULL,
  `Dosage` varchar(100) NOT NULL,
  `Daily_Consumption` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `prescription`
--

INSERT INTO `prescription` (`Prescription_ID`, `Consuming_Time_ID`, `Medication_Name`, `Dosage`, `Daily_Consumption`) VALUES
('837d61d1-bee3-5682-a584-06f11159c17d', '71717171-7171-4717-8717-717171717001', 'Aspirin Dispersible', '75mg', 1),
('176e6d20-9a09-50db-8849-0e9664af657d', '71717171-7171-4717-8717-717171717001', 'Aspirin Dispersible', '75mg', 1),
('2fb43ffa-dcb5-536b-8190-0f552119e00c', '71717171-7171-4717-8717-717171717001', 'Aspirin Dispersible', '75mg', 1),
('022a402e-6cc1-5a09-95f0-3a64d9db28c5', '71717171-7171-4717-8717-717171717002', 'Glyceryl Trinitrate (GTN) Spray', '400mcg', 2),
('a56f426f-2693-530f-b13b-43e16153036a', '71717171-7171-4717-8717-717171717001', 'Aspirin Dispersible', '75mg', 1),
('fce21008-9426-5198-b28c-4dc56ee180f8', '71717171-7171-4717-8717-717171717001', 'Aspirin Dispersible', '75mg', 1),
('2ccdb91c-4e43-561e-a346-514b9d52c4cb', '71717171-7171-4717-8717-717171717002', 'Glyceryl Trinitrate (GTN) Spray', '400mcg', 2),
('47ffaca6-0747-537a-a2e8-57d71d6c28cc', '71717171-7171-4717-8717-717171717002', 'Glyceryl Trinitrate (GTN) Spray', '400mcg', 2),
('72727272-7272-4727-8727-727272727001', '71717171-7171-4717-8717-717171717001', 'Aspirin Dispersible', '75mg', 1),
('72727272-7272-4727-8727-727272727002', '71717171-7171-4717-8717-717171717002', 'Glyceryl Trinitrate (GTN) Spray', '400mcg', 2),
('af294f49-ac52-5f10-a94f-7e015db5f3c0', '71717171-7171-4717-8717-717171717001', 'Aspirin Dispersible', '75mg', 1),
('b49e01c3-daf0-593e-80cd-cb6abe67a165', '71717171-7171-4717-8717-717171717002', 'Glyceryl Trinitrate (GTN) Spray', '400mcg', 2),
('b4c1ddcf-8f7a-5b5f-be8e-d014651a1579', '71717171-7171-4717-8717-717171717002', 'Glyceryl Trinitrate (GTN) Spray', '400mcg', 2),
('d94b4c45-746a-5b08-8e9f-d2ab30a6d350', '71717171-7171-4717-8717-717171717002', 'Glyceryl Trinitrate (GTN) Spray', '400mcg', 2),
('f15fca13-8706-5461-9bd9-efd1e99af02b', '71717171-7171-4717-8717-717171717002', 'Glyceryl Trinitrate (GTN) Spray', '400mcg', 2),
('4071e990-bc62-5b7f-9e6f-f97c301577f4', '71717171-7171-4717-8717-717171717002', 'Glyceryl Trinitrate (GTN) Spray', '400mcg', 2),
('bc4c6651-1e7d-53d8-abe8-fa9e58b36c04', '71717171-7171-4717-8717-717171717001', 'Aspirin Dispersible', '75mg', 1),
('ef0783cb-55e5-5c6a-ab0c-fd460dd573d6', '71717171-7171-4717-8717-717171717001', 'Aspirin Dispersible', '75mg', 1);

-- --------------------------------------------------------

--
-- Table structure for table `prescription_consumption_time`
--

CREATE TABLE `prescription_consumption_time` (
  `Consuming_Time_ID` uuid NOT NULL,
  `Consumation_Time_Name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `prescription_consumption_time`
--

INSERT INTO `prescription_consumption_time` (`Consuming_Time_ID`, `Consumation_Time_Name`) VALUES
('71717171-7171-4717-8717-717171717002', 'As Needed (PRN)'),
('71717171-7171-4717-8717-717171717001', 'Morning');

-- --------------------------------------------------------

--
-- Table structure for table `priority`
--

CREATE TABLE `priority` (
  `Priority_Status_ID` uuid NOT NULL,
  `Priority_Type` varchar(20) NOT NULL,
  `Description` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `priority`
--

INSERT INTO `priority` (`Priority_Status_ID`, `Priority_Type`, `Description`) VALUES
('70707070-7070-4707-8707-707070707001', 'High', 'Urgent surgical or acute clinical requirement'),
('70707070-7070-4707-8707-707070707002', 'Routine', 'Standard outpatient investigation or planned procedure');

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

--
-- Dumping data for table `privacy_preference`
--

INSERT INTO `privacy_preference` (`Privacy_ID`, `User_ID`, `Privacy_Preference_Type_ID`, `Updated_At_DateTime`) VALUES
('39151246-a2aa-5932-89ce-1d43786d8771', 'f249dad0-91b8-5719-bae0-65bb88ccbca0', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e001', '2026-10-09 17:40:03'),
('5b7a9c10-4af7-5c0c-a8ca-20bd0a911f75', 'b0ddeeef-f050-5ad1-b5f1-0420ec048f24', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e002', '2026-11-20 17:40:03'),
('d03dcb6f-cbce-54e5-a6b8-27715b0a435e', '0f6a3cbe-4097-5462-aa3a-9efd65e114f5', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e001', '2026-10-23 17:40:03'),
('afe51b4d-e30e-56bf-9f1e-3d4dda0b5e44', '1df00d2a-7eed-536b-b027-2f1976780e0f', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e002', '2026-11-06 17:40:03'),
('1bd7e0c4-e2e7-528a-9ff5-74e1dae5aaae', 'd2adc9c8-3a73-533e-99fc-5cd7aefed850', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e002', '2026-10-30 17:40:03'),
('105a7583-2dc2-58ad-9f1e-78991d22ecdc', '691d6b6e-54a4-56c7-93fc-997d8ee18065', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e002', '2026-10-23 17:40:03'),
('c80c2395-a995-59ac-9ae3-7ce0ecb829df', 'bf0a19f1-41a6-5f16-b793-4745016aff27', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e002', '2026-10-09 17:40:03'),
('7a38d229-5871-5ada-b31c-856427ac0e9c', '5a0a86d6-a709-54b6-8e7a-ea294bf1c251', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e001', '2026-10-16 17:40:03'),
('8ea19293-f793-5b16-b377-858cb60cac4d', 'f32900d7-c4ee-5f06-bab9-b5f74ef61a9a', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e001', '2026-11-20 17:40:03'),
('0c362700-43a1-5b45-b631-a6e9cef94b1d', '8da41cb5-5205-5eb2-a2d2-41cbce592428', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e001', '2026-11-27 17:40:03'),
('3cba749b-a733-5204-90be-b967943a3416', 'e2f07d67-dca9-5145-879d-9fcf915c9887', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e002', '2026-10-16 17:40:03'),
('c3dea829-2983-5c86-b275-c520a86db86b', 'afea6c58-5a06-5060-bc89-b61d391fad90', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e002', '2026-11-13 17:40:03'),
('3e5a0a80-e529-5ba2-9dc8-ce8afaf6a2e1', 'ccb07c12-481c-56de-aaa8-2aff3baa6196', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e001', '2026-10-30 17:40:03'),
('cdbab44d-adec-57a3-8ec5-dc7c207476d1', '696ac09d-0a9f-563e-aac4-cd75139d2c3f', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e001', '2026-11-06 17:40:03'),
('e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e011', '99999999-9999-4999-8999-999999999201', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e001', '2026-12-04 17:40:03'),
('e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e012', '99999999-9999-4999-8999-999999999202', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e002', '2026-12-04 17:40:03'),
('f3742de8-ab30-5c16-9f42-fbb52ed91536', '986f239a-13e7-590f-a5e7-c5ac90641fbe', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e001', '2026-11-13 17:40:03'),
('f197497f-315b-5225-9ad4-fd19a96602ec', 'b3f032c3-ec56-5bc1-8cff-5198bf474c2d', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e002', '2026-11-27 17:40:03');

-- --------------------------------------------------------

--
-- Table structure for table `privacy_preference_type`
--

CREATE TABLE `privacy_preference_type` (
  `Privacy_Preference_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `Privacy_Preference_Type` varchar(25) NOT NULL,
  `Privacy_Preference_Description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `privacy_preference_type`
--

INSERT INTO `privacy_preference_type` (`Privacy_Preference_Type_ID`, `Privacy_Preference_Type`, `Privacy_Preference_Description`) VALUES
('8b5a8875-c894-55ed-b833-34f5a4692393', 'Email only', 'Use email for routine communications'),
('3e86a2bb-2f99-5de6-8c16-4515189e8f17', 'SMS only', 'Use SMS for routine communications'),
('e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e001', 'SMS & Email', 'Receive appointment reminders via SMS and email'),
('e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e002', 'Post Only', 'Receive clinical correspondence by postal mail only'),
('204afd0b-079c-557e-90ff-f27dd57f0392', 'No marketing', 'Do not send promotional messages');

-- --------------------------------------------------------

--
-- Table structure for table `procedure_cancellation`
--

CREATE TABLE `procedure_cancellation` (
  `Procedure_Cancellation_ID` uuid NOT NULL DEFAULT uuid(),
  `Order_ID` uuid NOT NULL,
  `Cancellation_Reason_ID` uuid NOT NULL,
  `Staff_ID` uuid NOT NULL,
  `Cancelled_DateTime` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `procedure_cancellation`
--

INSERT INTO `procedure_cancellation` (`Procedure_Cancellation_ID`, `Order_ID`, `Cancellation_Reason_ID`, `Staff_ID`, `Cancelled_DateTime`) VALUES
('3c970dd9-463a-5a91-b311-0e030faf4bae', '6a8b20e2-50cb-5912-b046-258c1d4c590a', '22222222-2222-4222-8222-222222222802', '2dfc4226-afb1-507c-8912-52999078bd43', '2026-11-06 16:08:55'),
('3b8354f3-aadf-5b16-a33d-2470b537f828', 'f22c1963-76fb-5282-a42d-716dbe747706', '22222222-2222-4222-8222-222222222802', '3ff9a113-ca51-516f-9b43-6223e3201005', '2026-10-16 16:08:55'),
('4d332132-20a5-59ff-b380-2b9f4b9aaf77', 'e25afe43-0831-5d44-a38f-43823ba6b92f', '22222222-2222-4222-8222-222222222802', '54a1ebfc-149a-57fe-b365-162094f2bf7b', '2026-11-20 16:08:55'),
('4ce20fdd-4472-5311-b26b-353cc231ecf7', '8f3c4d1d-4892-5c45-b3a5-c40e8fdbfc07', '22222222-2222-4222-8222-222222222802', '7055f698-1bd4-5a6f-a1f2-ca4a370749f7', '2026-10-23 16:08:55'),
('44444444-4444-4444-8444-444444444901', '55555555-5555-4555-8555-555555555002', '22222222-2222-4222-8222-222222222802', '88888888-8888-4888-8888-888888888001', '2026-12-04 16:08:55'),
('fae3a519-51cb-5d59-99c1-53de517d9b16', '19ba3bce-5246-5a1a-af21-425f42c73720', '22222222-2222-4222-8222-222222222802', '1f5f4520-2859-5adc-b901-95d11afd062f', '2026-11-13 16:08:55'),
('f9276b0d-2c41-51db-a956-7c06f15c7b0e', '7bd7ce83-4d61-5a22-a1d4-d21739b6e63e', '22222222-2222-4222-8222-222222222802', '51c8a694-844a-5139-ab7a-759de0d60f83', '2026-10-30 16:08:55'),
('66e49101-617a-5fd9-9e76-d6aa9b0558ec', '291178fe-4854-5ec9-9988-f3bdd467c08c', '22222222-2222-4222-8222-222222222802', '0de551c5-542b-5e52-8406-4aa74ae5ef76', '2026-11-27 16:08:55'),
('4b19152a-e603-5fec-b9c3-eaca2bd6981c', '704f5a2a-45f2-592e-bda4-2e7283e19d1f', '22222222-2222-4222-8222-222222222802', '3f90805f-0c6b-5461-a5eb-a8719fc4df7f', '2026-10-09 16:08:55');

--
-- Triggers `procedure_cancellation`
--
DELIMITER $$
CREATE TRIGGER `cancel_procedure` AFTER INSERT ON `procedure_cancellation` FOR EACH ROW BEGIN
    UPDATE procedure_order
    SET procedure_status_id = (SELECT procedure_status_id FROM procedure_status WHERE procedure_status = 'Cancelled' LIMIT 1)
    WHERE order_id = NEW.order_id;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `procedure_code`
--

CREATE TABLE `procedure_code` (
  `Procedure_Code_ID` uuid NOT NULL DEFAULT uuid(),
  `Procedure_Code` varchar(20) NOT NULL,
  `Coding_System_ID` uuid NOT NULL,
  `Procedure_Complexity_ID` uuid NOT NULL,
  `Procedure_Name` varchar(150) NOT NULL,
  `Procedure_Description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `procedure_code`
--

INSERT INTO `procedure_code` (`Procedure_Code_ID`, `Procedure_Code`, `Coding_System_ID`, `Procedure_Complexity_ID`, `Procedure_Name`, `Procedure_Description`) VALUES
('44444444-4444-4444-8444-444444444201', 'K49.1', '44444444-4444-4444-8444-444444444101', '44444444-4444-4444-8444-444444444401', 'Percutaneous transluminal coronary angioplasty', 'Catheter-based balloon dilation and stenting of coronary artery'),
('44444444-4444-4444-8444-444444444202', 'H01.2', '44444444-4444-4444-8444-444444444101', '44444444-4444-4444-8444-444444444402', 'Emergency excision of appendix', 'Laparoscopic appendicectomy');

-- --------------------------------------------------------

--
-- Table structure for table `procedure_complexity`
--

CREATE TABLE `procedure_complexity` (
  `Procedure_Complexity_ID` uuid NOT NULL DEFAULT uuid(),
  `Complexity_Type` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `procedure_complexity`
--

INSERT INTO `procedure_complexity` (`Procedure_Complexity_ID`, `Complexity_Type`) VALUES
('44444444-4444-4444-8444-444444444402', 'Intermediate'),
('44444444-4444-4444-8444-444444444401', 'Major');

-- --------------------------------------------------------

--
-- Table structure for table `procedure_equipment_items`
--

CREATE TABLE `procedure_equipment_items` (
  `Procedure_Equipment_ID` uuid NOT NULL DEFAULT uuid(),
  `Order_ID` uuid NOT NULL,
  `Inventory_ID` uuid NOT NULL,
  `Quantity_Used` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `procedure_equipment_items`
--

INSERT INTO `procedure_equipment_items` (`Procedure_Equipment_ID`, `Order_ID`, `Inventory_ID`, `Quantity_Used`) VALUES
('fda3e62d-2fc1-5e4d-8baa-1e4312221210', 'c087936e-2497-582a-aead-6939e7e2996f', 'ae84df9f-845a-5c88-8d32-94e890ac2c4c', 2),
('5421c198-8824-55c6-8a21-22658f558af2', '52def935-153b-59dc-88db-a0a5146c2f77', '37ab1e86-465e-528c-8baa-e32548b80a9c', 2),
('46c463af-90f6-5893-8046-25929dd3928d', 'efd147ad-d8c2-56fc-ac7b-70ab634e2bae', '26a634b3-3d4e-505d-b383-3b3d8c86ac98', 2),
('44444444-4444-4444-8444-444444444801', '55555555-5555-4555-8555-555555555001', 'abababab-abab-4bab-8bab-ababababab01', 2),
('fb13a9b7-6fb9-54d7-b2b5-4c5552d7f5f9', '0cdbe8a4-3bf9-5f7f-a429-08300708c4af', 'e72a42e3-afbe-5e90-8b0e-5a9ded9b1144', 2),
('5c5156a3-fa5d-588e-8df7-4f241747ac37', '00fb5ab4-c221-5dfc-9d3c-a75470b04e7f', '96181167-0459-55f5-b1bb-7f457fcc1b87', 2),
('3f3334ea-5013-5569-ab41-62bb4cbc7464', '67a953a0-991b-5326-a553-cab8bf2d892f', '5ef8bd71-7da4-5ee1-9132-0812af6be64b', 2),
('d0266dec-f391-5abb-b4e1-d2431907c69a', '2a13ec85-67a6-5528-a83a-803cf6282900', '28e191fe-0b86-5810-95b4-9709024e6761', 2),
('067bb324-64ad-5762-9c80-e4b02e62d22d', '4a5d9061-02a7-5cd0-81e7-62195684397a', '760f9c91-1228-5d1f-bd61-cbc5ac215e23', 2);

-- --------------------------------------------------------

--
-- Table structure for table `procedure_order`
--

CREATE TABLE `procedure_order` (
  `Order_ID` uuid NOT NULL,
  `Procedure_Code_ID` uuid NOT NULL,
  `Room_ID` uuid DEFAULT NULL,
  `Procedure_Status_ID` uuid NOT NULL,
  `Anaesthesia_Type_ID` uuid DEFAULT NULL,
  `Scheduled_Start_DateTime` datetime NOT NULL,
  `Scheduled_End_DateTime` datetime NOT NULL,
  `Actual_Start_DateTime` datetime DEFAULT NULL,
  `Actual_End_DateTime` datetime DEFAULT NULL,
  `Procedure_Complications` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `procedure_order`
--

INSERT INTO `procedure_order` (`Order_ID`, `Procedure_Code_ID`, `Room_ID`, `Procedure_Status_ID`, `Anaesthesia_Type_ID`, `Scheduled_Start_DateTime`, `Scheduled_End_DateTime`, `Actual_Start_DateTime`, `Actual_End_DateTime`, `Procedure_Complications`) VALUES
('0cdbe8a4-3bf9-5f7f-a429-08300708c4af', '44444444-4444-4444-8444-444444444202', '11111111-1111-4111-8111-111111111803', '44444444-4444-4444-8444-444444444302', '44444444-4444-4444-8444-444444444501', '2026-11-06 08:00:00', '2026-11-06 09:15:00', '2026-11-06 08:05:00', '2026-11-06 09:08:00', NULL),
('6a8b20e2-50cb-5912-b046-258c1d4c590a', '44444444-4444-4444-8444-444444444201', '11111111-1111-4111-8111-111111111803', '44444444-4444-4444-8444-444444444303', '44444444-4444-4444-8444-444444444502', '2026-11-08 10:00:00', '2026-11-08 11:30:00', NULL, NULL, NULL),
('704f5a2a-45f2-592e-bda4-2e7283e19d1f', '44444444-4444-4444-8444-444444444201', '11111111-1111-4111-8111-111111111803', '44444444-4444-4444-8444-444444444303', '44444444-4444-4444-8444-444444444502', '2026-10-11 10:00:00', '2026-10-11 11:30:00', NULL, NULL, NULL),
('19ba3bce-5246-5a1a-af21-425f42c73720', '44444444-4444-4444-8444-444444444201', '11111111-1111-4111-8111-111111111803', '44444444-4444-4444-8444-444444444303', '44444444-4444-4444-8444-444444444502', '2026-11-15 10:00:00', '2026-11-15 11:30:00', NULL, NULL, NULL),
('e25afe43-0831-5d44-a38f-43823ba6b92f', '44444444-4444-4444-8444-444444444201', '11111111-1111-4111-8111-111111111803', '44444444-4444-4444-8444-444444444303', '44444444-4444-4444-8444-444444444502', '2026-11-22 10:00:00', '2026-11-22 11:30:00', NULL, NULL, NULL),
('55555555-5555-4555-8555-555555555001', '44444444-4444-4444-8444-444444444202', '11111111-1111-4111-8111-111111111803', '44444444-4444-4444-8444-444444444302', '44444444-4444-4444-8444-444444444501', '2026-12-04 08:00:00', '2026-12-04 09:15:00', '2026-12-04 08:05:00', '2026-12-04 09:08:00', NULL),
('55555555-5555-4555-8555-555555555002', '44444444-4444-4444-8444-444444444201', '11111111-1111-4111-8111-111111111803', '44444444-4444-4444-8444-444444444303', '44444444-4444-4444-8444-444444444502', '2026-12-06 10:00:00', '2026-12-06 11:30:00', NULL, NULL, NULL),
('4a5d9061-02a7-5cd0-81e7-62195684397a', '44444444-4444-4444-8444-444444444202', '11111111-1111-4111-8111-111111111803', '44444444-4444-4444-8444-444444444302', '44444444-4444-4444-8444-444444444501', '2026-10-23 08:00:00', '2026-10-23 09:15:00', '2026-10-23 08:05:00', '2026-10-23 09:08:00', NULL),
('c087936e-2497-582a-aead-6939e7e2996f', '44444444-4444-4444-8444-444444444202', '11111111-1111-4111-8111-111111111803', '44444444-4444-4444-8444-444444444302', '44444444-4444-4444-8444-444444444501', '2026-11-27 08:00:00', '2026-11-27 09:15:00', '2026-11-27 08:05:00', '2026-11-27 09:08:00', NULL),
('efd147ad-d8c2-56fc-ac7b-70ab634e2bae', '44444444-4444-4444-8444-444444444202', '11111111-1111-4111-8111-111111111803', '44444444-4444-4444-8444-444444444302', '44444444-4444-4444-8444-444444444501', '2026-11-20 08:00:00', '2026-11-20 09:15:00', '2026-11-20 08:05:00', '2026-11-20 09:08:00', NULL),
('f22c1963-76fb-5282-a42d-716dbe747706', '44444444-4444-4444-8444-444444444201', '11111111-1111-4111-8111-111111111803', '44444444-4444-4444-8444-444444444303', '44444444-4444-4444-8444-444444444502', '2026-10-18 10:00:00', '2026-10-18 11:30:00', NULL, NULL, NULL),
('2a13ec85-67a6-5528-a83a-803cf6282900', '44444444-4444-4444-8444-444444444202', '11111111-1111-4111-8111-111111111803', '44444444-4444-4444-8444-444444444302', '44444444-4444-4444-8444-444444444501', '2026-10-30 08:00:00', '2026-10-30 09:15:00', '2026-10-30 08:05:00', '2026-10-30 09:08:00', NULL),
('52def935-153b-59dc-88db-a0a5146c2f77', '44444444-4444-4444-8444-444444444202', '11111111-1111-4111-8111-111111111803', '44444444-4444-4444-8444-444444444302', '44444444-4444-4444-8444-444444444501', '2026-11-13 08:00:00', '2026-11-13 09:15:00', '2026-11-13 08:05:00', '2026-11-13 09:08:00', NULL),
('00fb5ab4-c221-5dfc-9d3c-a75470b04e7f', '44444444-4444-4444-8444-444444444202', '11111111-1111-4111-8111-111111111803', '44444444-4444-4444-8444-444444444302', '44444444-4444-4444-8444-444444444501', '2026-10-16 08:00:00', '2026-10-16 09:15:00', '2026-10-16 08:05:00', '2026-10-16 09:08:00', NULL),
('8f3c4d1d-4892-5c45-b3a5-c40e8fdbfc07', '44444444-4444-4444-8444-444444444201', '11111111-1111-4111-8111-111111111803', '44444444-4444-4444-8444-444444444303', '44444444-4444-4444-8444-444444444502', '2026-10-25 10:00:00', '2026-10-25 11:30:00', NULL, NULL, NULL),
('67a953a0-991b-5326-a553-cab8bf2d892f', '44444444-4444-4444-8444-444444444202', '11111111-1111-4111-8111-111111111803', '44444444-4444-4444-8444-444444444302', '44444444-4444-4444-8444-444444444501', '2026-10-09 08:00:00', '2026-10-09 09:15:00', '2026-10-09 08:05:00', '2026-10-09 09:08:00', NULL),
('7bd7ce83-4d61-5a22-a1d4-d21739b6e63e', '44444444-4444-4444-8444-444444444201', '11111111-1111-4111-8111-111111111803', '44444444-4444-4444-8444-444444444303', '44444444-4444-4444-8444-444444444502', '2026-11-01 10:00:00', '2026-11-01 11:30:00', NULL, NULL, NULL),
('291178fe-4854-5ec9-9988-f3bdd467c08c', '44444444-4444-4444-8444-444444444201', '11111111-1111-4111-8111-111111111803', '44444444-4444-4444-8444-444444444303', '44444444-4444-4444-8444-444444444502', '2026-11-29 10:00:00', '2026-11-29 11:30:00', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `procedure_staff`
--

CREATE TABLE `procedure_staff` (
  `Procedure_Staff_ID` uuid NOT NULL DEFAULT uuid(),
  `Order_ID` uuid NOT NULL,
  `Staff_ID` uuid NOT NULL,
  `Procedure_Staff_Role_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `procedure_staff`
--

INSERT INTO `procedure_staff` (`Procedure_Staff_ID`, `Order_ID`, `Staff_ID`, `Procedure_Staff_Role_ID`) VALUES
('32625cfc-9600-56fe-a2da-878f3d27c606', '0cdbe8a4-3bf9-5f7f-a429-08300708c4af', 'f40e0fe0-ce28-5137-9d96-af6d3a054365', '44444444-4444-4444-8444-444444444601'),
('44444444-4444-4444-8444-444444444701', '55555555-5555-4555-8555-555555555001', '88888888-8888-4888-8888-888888888002', '44444444-4444-4444-8444-444444444601'),
('722582cb-69e0-593e-b9f4-852ac518d2af', '4a5d9061-02a7-5cd0-81e7-62195684397a', '9f4276f3-a220-582b-89ce-bd5ea1ef8045', '44444444-4444-4444-8444-444444444601'),
('58011d90-aa02-5bc6-aa82-fe24e1a40bf4', 'c087936e-2497-582a-aead-6939e7e2996f', 'afe48677-19a1-5551-b463-7c288a7e8213', '44444444-4444-4444-8444-444444444601'),
('c978e703-6300-5389-90c4-ccad2ff615a8', 'efd147ad-d8c2-56fc-ac7b-70ab634e2bae', '2934bbbe-2ec4-55f3-b4b5-fe9d8c451b4f', '44444444-4444-4444-8444-444444444601'),
('7a82ad7f-514a-5696-9ba0-5dd544f68f90', '2a13ec85-67a6-5528-a83a-803cf6282900', 'e18e02fe-b7cd-57c2-b073-b9883e8b2344', '44444444-4444-4444-8444-444444444601'),
('0c2cb91e-60b2-5d02-8692-68e5af5b1c6c', '52def935-153b-59dc-88db-a0a5146c2f77', '36329177-aca3-5ce2-abc2-fb07810275fc', '44444444-4444-4444-8444-444444444601'),
('dcd4bc53-45dd-580b-8866-bd9bbc66ad62', '00fb5ab4-c221-5dfc-9d3c-a75470b04e7f', 'ddc42dfb-ea7a-570d-b3da-779d415623dd', '44444444-4444-4444-8444-444444444601'),
('d0736d8b-6c1a-527f-a1a4-56995281bd8b', '67a953a0-991b-5326-a553-cab8bf2d892f', 'c056220a-f95e-5e8a-b211-245933f08607', '44444444-4444-4444-8444-444444444601');

-- --------------------------------------------------------

--
-- Table structure for table `procedure_staff_role`
--

CREATE TABLE `procedure_staff_role` (
  `Procedure_Staff_Role_ID` uuid NOT NULL DEFAULT uuid(),
  `Procedure_Staff_Role` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `procedure_staff_role`
--

INSERT INTO `procedure_staff_role` (`Procedure_Staff_Role_ID`, `Procedure_Staff_Role`) VALUES
('44444444-4444-4444-8444-444444444601', 'Lead Surgeon');

-- --------------------------------------------------------

--
-- Table structure for table `procedure_status`
--

CREATE TABLE `procedure_status` (
  `Procedure_Status_ID` uuid NOT NULL DEFAULT uuid(),
  `Procedure_Status` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `procedure_status`
--

INSERT INTO `procedure_status` (`Procedure_Status_ID`, `Procedure_Status`) VALUES
('44444444-4444-4444-8444-444444444303', 'Cancelled'),
('44444444-4444-4444-8444-444444444302', 'Completed'),
('44444444-4444-4444-8444-444444444301', 'Scheduled');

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

--
-- Dumping data for table `procurement`
--

INSERT INTO `procurement` (`Invoice_Item_ID`, `Supplier_Product_ID`, `Procurement_Status_ID`, `Purchase_Quantity`, `Expected_Delivery_DateTime`) VALUES
('42fefcb7-9574-5b38-9d60-1089ea40ae50', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e101', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e111', 15, '2026-11-01 17:40:04'),
('f8d42b9d-7f1a-52e4-8183-358f839e4eae', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e101', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e111', 11, '2026-11-15 17:40:04'),
('ff6e6ece-f77a-5408-8c36-5c3286935be7', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e101', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e111', 21, '2026-10-11 17:40:04'),
('2a3ae2be-aed2-58b3-b7db-720afc42d9cc', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e101', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e111', 9, '2026-11-22 17:40:04'),
('ad0c1b40-c9c2-51e8-ab7d-7b50af7fce4c', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e101', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e111', 17, '2026-10-25 17:40:04'),
('6f8622d4-5cf2-51d8-935e-7e4b5f8cd8f5', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e101', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e111', 19, '2026-10-18 17:40:04'),
('553eeb91-041c-512f-a8cf-81946971c495', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e101', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e111', 13, '2026-11-08 17:40:04'),
('b2f97b83-7c28-5821-bcab-d4d466c765e2', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e101', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e111', 7, '2026-11-29 17:40:04'),
('e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e051', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e101', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e111', 50, '2026-12-06 17:40:04');

-- --------------------------------------------------------

--
-- Table structure for table `procurement_status_type`
--

CREATE TABLE `procurement_status_type` (
  `Procurement_Status_ID` uuid NOT NULL DEFAULT uuid(),
  `Procurement_Status_Type` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `procurement_status_type`
--

INSERT INTO `procurement_status_type` (`Procurement_Status_ID`, `Procurement_Status_Type`) VALUES
('80df7916-98b1-5bb6-8552-22eed0ef6662', 'Cancelled'),
('17c4901b-61a2-587e-a05e-7be12156f026', 'Dispatched'),
('baf7be1b-5894-53b2-88d6-8923654eaf59', 'Pending'),
('f014c023-86a3-5457-be76-bcd7aff57e33', 'Ordered'),
('e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e111', 'Delivered'),
('e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e112', 'Awaiting Delivery');

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `Product_ID` uuid NOT NULL DEFAULT uuid(),
  `Storage_Type_ID` uuid NOT NULL,
  `Product_Name` text NOT NULL,
  `Product_Details` text NOT NULL,
  `Storage_Conditions` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`Product_ID`, `Storage_Type_ID`, `Product_Name`, `Product_Details`, `Storage_Conditions`) VALUES
('95678731-875a-5918-a593-182ae0c2a8a9', 'abababab-abab-4bab-8bab-ababababab11', 'Surgical Gloves', 'Sterile disposable surgical gloves', 'Dry environment away from direct sunlight'),
('548cc4ea-664d-5b34-bd86-92998385554c', 'abababab-abab-4bab-8bab-ababababab11', 'Nitrile Examination Gloves', 'Powder-free disposable examination gloves', 'Dry environment at room temperature'),
('ad2d3614-1972-52b5-a02f-a229913fee81', 'abababab-abab-4bab-8bab-ababababab11', 'Blood Collection Tubes', 'Vacuum-sealed tubes for blood sample collection', 'Dry environment away from direct sunlight'),
('abababab-abab-4bab-8bab-ababababab21', 'abababab-abab-4bab-8bab-ababababab11', 'Latex Examination Gloves', 'Single-use latex medical examination gloves', 'Store in a cool, dry environment'),
('abababab-abab-4bab-8bab-ababababab22', 'abababab-abab-4bab-8bab-ababababab11', 'Alcohol Wipes', 'Alcohol-based disinfectant wipes', 'Store away from heat and ignition sources'),
('8553c700-caf5-55e6-9773-d12288194c93', 'abababab-abab-4bab-8bab-ababababab11', 'ECG Electrodes', 'Disposable electrodes for cardiac monitoring', 'Dry environment in sealed packaging'),
('c07be0e6-43de-572a-9a27-d232e8fad20f', 'abababab-abab-4bab-8bab-ababababab11', 'Surgical Masks', 'Single-use protective surgical face masks', 'Dry environment in original packaging'),
('34a4c340-832e-575d-9999-eeaafae9e0d7', 'abababab-abab-4bab-8bab-ababababab11', 'Sterile Syringes', 'Sterile single-use medical syringes', 'Store in sealed packaging at room temperature');

-- --------------------------------------------------------

--
-- Table structure for table `record_update_history`
--

CREATE TABLE `record_update_history` (
  `Record_Update_ID` uuid NOT NULL,
  `Patient_ID` uuid NOT NULL,
  `Record_Update_Action` varchar(255) NOT NULL,
  `Update_DateTime` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `record_update_history`
--

INSERT INTO `record_update_history` (`Record_Update_ID`, `Patient_ID`, `Record_Update_Action`, `Update_DateTime`) VALUES
('7f78445b-8170-5063-8ad1-0470019e534e', 'f1277ac9-fabf-5dd1-b912-f736e28de2d9', 'Recorded outpatient cardiology vitals and working angina diagnosis', '2026-11-27 17:44:51'),
('98e82881-d5c0-5152-9caa-1dd689847a5e', '568c9f9a-4f52-584f-be0f-760e370e2209', 'Recorded outpatient cardiology vitals and working angina diagnosis', '2026-10-09 17:44:51'),
('59b00f89-9b52-5310-b0ae-3f2375be300c', 'de37636d-7a37-5a7a-83af-5ecfd97d164d', 'Recorded outpatient cardiology vitals and working angina diagnosis', '2026-10-23 17:44:51'),
('b85e0042-e592-5378-a5c7-4ad59a7bbb51', 'af49eb84-9b42-5bc6-9f87-620df8ced562', 'Recorded outpatient cardiology vitals and working angina diagnosis', '2026-11-13 17:44:51'),
('9c24a2f0-0cac-5a25-974d-766e3cb476b6', '8e0c099f-fa3f-59d1-b61b-5c5c9bc85c81', 'Recorded outpatient cardiology vitals and working angina diagnosis', '2026-11-06 17:44:51'),
('a1a1a1a1-a1a1-4a1a-8a1a-a1a1a1a1a091', '99999999-9999-4999-8999-999999999401', 'Recorded outpatient cardiology vitals and working angina diagnosis', '2026-12-04 17:44:51'),
('2b120f00-9b01-511e-99c4-a91578fcd253', 'bff1f94b-3d9f-5bae-a802-cba74a710594', 'Recorded outpatient cardiology vitals and working angina diagnosis', '2026-11-20 17:44:51'),
('8d1edf9e-5a7f-5cc1-8de6-cf41ca90db89', '1c1c7255-8bdb-5586-a35a-ace50ff952e2', 'Recorded outpatient cardiology vitals and working angina diagnosis', '2026-10-30 17:44:51'),
('2d2eaec6-74b2-58db-849a-e7ab93a2485a', 'daae12cf-2a33-5259-9970-12c46e1773a1', 'Recorded outpatient cardiology vitals and working angina diagnosis', '2026-10-16 17:44:51');

-- --------------------------------------------------------

--
-- Table structure for table `room`
--

CREATE TABLE `room` (
  `Room_ID` uuid NOT NULL DEFAULT uuid(),
  `Room_Number` varchar(20) NOT NULL,
  `Room_Type_ID` uuid NOT NULL,
  `Ward_ID` uuid DEFAULT NULL,
  `Department_ID` uuid DEFAULT NULL,
  `Floor_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `room`
--

INSERT INTO `room` (`Room_ID`, `Room_Number`, `Room_Type_ID`, `Ward_ID`, `Department_ID`, `Floor_ID`) VALUES
('11111111-1111-4111-8111-111111111801', 'K3-01', '11111111-1111-4111-8111-111111111701', '11111111-1111-4111-8111-111111111601', NULL, '11111111-1111-4111-8111-111111111302'),
('11111111-1111-4111-8111-111111111802', 'S1-04', '11111111-1111-4111-8111-111111111701', '11111111-1111-4111-8111-111111111602', NULL, '11111111-1111-4111-8111-111111111303'),
('11111111-1111-4111-8111-111111111803', 'OT-01', '11111111-1111-4111-8111-111111111702', NULL, '11111111-1111-4111-8111-111111111402', '11111111-1111-4111-8111-111111111303'),
('11111111-1111-4111-8111-111111111804', 'ED-R1', '11111111-1111-4111-8111-111111111703', NULL, '11111111-1111-4111-8111-111111111403', '11111111-1111-4111-8111-111111111301');

-- --------------------------------------------------------

--
-- Table structure for table `room_type`
--

CREATE TABLE `room_type` (
  `Room_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `Room_Type` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `room_type`
--

INSERT INTO `room_type` (`Room_Type_ID`, `Room_Type`) VALUES
('11111111-1111-4111-8111-111111111703', 'ED Resus Bay'),
('11111111-1111-4111-8111-111111111701', 'Inpatient Bay'),
('11111111-1111-4111-8111-111111111702', 'Operating Theatre');

-- --------------------------------------------------------

--
-- Table structure for table `severity_type`
--

CREATE TABLE `severity_type` (
  `Severity_Type_ID` uuid NOT NULL,
  `Severity_Type` varchar(20) NOT NULL,
  `Description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `severity_type`
--

INSERT INTO `severity_type` (`Severity_Type_ID`, `Severity_Type`, `Description`) VALUES
('75757575-7575-4757-8757-757575757001', 'Moderate', 'Requires timely specialist investigation and outpatient follow-up'),
('75757575-7575-4757-8757-757575757002', 'Severe', 'Requires urgent hospital admission and surgical intervention');

-- --------------------------------------------------------

--
-- Table structure for table `speciality`
--

CREATE TABLE `speciality` (
  `Speciality_ID` uuid NOT NULL DEFAULT uuid(),
  `Speciality` varchar(100) NOT NULL,
  `Speciality_Description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `speciality`
--

INSERT INTO `speciality` (`Speciality_ID`, `Speciality`, `Speciality_Description`) VALUES
('11111111-1111-4111-8111-111111111001', 'Cardiology', 'Diagnosis and treatment of cardiovascular disorders'),
('11111111-1111-4111-8111-111111111002', 'General Surgery', 'Surgical procedures of the abdomen and soft tissues'),
('11111111-1111-4111-8111-111111111003', 'Emergency Medicine', 'Acute emergency triage, resuscitation and trauma care');

-- --------------------------------------------------------

--
-- Table structure for table `staff_availability`
--

CREATE TABLE `staff_availability` (
  `Staff_Availability_ID` uuid NOT NULL DEFAULT uuid(),
  `Staff_ID` uuid NOT NULL,
  `Department_ID` uuid NOT NULL,
  `Availability_Type_ID` uuid NOT NULL,
  `Day_Of_Week` varchar(15) NOT NULL,
  `Start_Of_Availability_Time` time NOT NULL,
  `End_Of_Availability_Time` time NOT NULL,
  `Created_DateTime` datetime NOT NULL DEFAULT current_timestamp(),
  `Updated_DateTime` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff_availability`
--

INSERT INTO `staff_availability` (`Staff_Availability_ID`, `Staff_ID`, `Department_ID`, `Availability_Type_ID`, `Day_Of_Week`, `Start_Of_Availability_Time`, `End_Of_Availability_Time`, `Created_DateTime`, `Updated_DateTime`) VALUES
('3d0a5a97-9299-53d8-9636-0b6dbdb3b53e', '51c8a694-844a-5139-ab7a-759de0d60f83', '11111111-1111-4111-8111-111111111401', '22222222-2222-4222-8222-222222222501', 'Friday', '09:00:00', '13:00:00', '2026-10-30 16:08:53', '2026-10-30 16:08:53'),
('fe187954-11ab-57f3-8a7e-1ec40633ec84', '0de551c5-542b-5e52-8406-4aa74ae5ef76', '11111111-1111-4111-8111-111111111401', '22222222-2222-4222-8222-222222222501', 'Friday', '09:00:00', '13:00:00', '2026-11-27 16:08:53', '2026-11-27 16:08:53'),
('22222222-2222-4222-8222-222222222511', '88888888-8888-4888-8888-888888888001', '11111111-1111-4111-8111-111111111401', '22222222-2222-4222-8222-222222222501', 'Friday', '09:00:00', '13:00:00', '2026-12-04 16:08:53', '2026-12-04 16:08:53'),
('359571c9-28f6-596d-b9e0-2375b103d5be', '3f90805f-0c6b-5461-a5eb-a8719fc4df7f', '11111111-1111-4111-8111-111111111401', '22222222-2222-4222-8222-222222222501', 'Friday', '09:00:00', '13:00:00', '2026-10-09 16:08:53', '2026-10-09 16:08:53'),
('134b58ba-a2c8-5c0b-8c07-64240bf4dc96', '7055f698-1bd4-5a6f-a1f2-ca4a370749f7', '11111111-1111-4111-8111-111111111401', '22222222-2222-4222-8222-222222222501', 'Friday', '09:00:00', '13:00:00', '2026-10-23 16:08:53', '2026-10-23 16:08:53'),
('c8baa91e-4734-5fab-8210-7821ba4c79c6', '3ff9a113-ca51-516f-9b43-6223e3201005', '11111111-1111-4111-8111-111111111401', '22222222-2222-4222-8222-222222222501', 'Friday', '09:00:00', '13:00:00', '2026-10-16 16:08:53', '2026-10-16 16:08:53'),
('9405ea48-f028-5b13-bdb0-9534a2cf998c', '1f5f4520-2859-5adc-b901-95d11afd062f', '11111111-1111-4111-8111-111111111401', '22222222-2222-4222-8222-222222222501', 'Friday', '09:00:00', '13:00:00', '2026-11-13 16:08:53', '2026-11-13 16:08:53'),
('3e8a501d-3edb-584c-b035-de3d5e7c583c', '2dfc4226-afb1-507c-8912-52999078bd43', '11111111-1111-4111-8111-111111111401', '22222222-2222-4222-8222-222222222501', 'Friday', '09:00:00', '13:00:00', '2026-11-06 16:08:53', '2026-11-06 16:08:53'),
('ab64e9ab-3104-5754-aa20-eaa1d5ce6bfa', '54a1ebfc-149a-57fe-b365-162094f2bf7b', '11111111-1111-4111-8111-111111111401', '22222222-2222-4222-8222-222222222501', 'Friday', '09:00:00', '13:00:00', '2026-11-20 16:08:53', '2026-11-20 16:08:53');

-- --------------------------------------------------------

--
-- Table structure for table `staff_case_history`
--

CREATE TABLE `staff_case_history` (
  `Staff_ID` uuid NOT NULL,
  `Case_Id` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `staff_case_history`
--

INSERT INTO `staff_case_history` (`Staff_ID`, `Case_Id`) VALUES
('54a1ebfc-149a-57fe-b365-162094f2bf7b', '20bf0ca2-d2f9-5992-bd59-139378a2582f'),
('0de551c5-542b-5e52-8406-4aa74ae5ef76', 'da331ae6-b79a-5b78-8c20-bec160b2f343'),
('2dfc4226-afb1-507c-8912-52999078bd43', 'e9a2d7aa-3304-5359-9443-113055ceca2f'),
('3ff9a113-ca51-516f-9b43-6223e3201005', '98b08267-6792-5d7b-a550-83b4372b3194'),
('51c8a694-844a-5139-ab7a-759de0d60f83', '3b4ee058-589b-5c66-bc63-8f8f16f589a7'),
('88888888-8888-4888-8888-888888888001', 'a1a1a1a1-a1a1-4a1a-8a1a-a1a1a1a1a041'),
('1f5f4520-2859-5adc-b901-95d11afd062f', '8022d8dc-95dc-5068-8d66-e80cb970d2a0'),
('3f90805f-0c6b-5461-a5eb-a8719fc4df7f', '8192ada5-ce98-509e-aa5b-38e402a9fb9e'),
('7055f698-1bd4-5a6f-a1f2-ca4a370749f7', '07dbc9be-3e64-57de-9cf8-4221abb80ed7');

-- --------------------------------------------------------

--
-- Table structure for table `staff_master_record`
--

CREATE TABLE `staff_master_record` (
  `Staff_ID` uuid NOT NULL,
  `User_ID` uuid NOT NULL,
  `Department_ID` uuid NOT NULL,
  `Schedule_ID` uuid NOT NULL,
  `Staff_role` varchar(100) NOT NULL,
  `Office_number` int(11) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `staff_master_record`
--

INSERT INTO `staff_master_record` (`Staff_ID`, `User_ID`, `Department_ID`, `Schedule_ID`, `Staff_role`, `Office_number`, `is_active`, `deleted_at`) VALUES
('54a1ebfc-149a-57fe-b365-162094f2bf7b', 'db80ad20-5bc6-529b-a1c1-0f3824037001', '11111111-1111-4111-8111-111111111401', '2274da24-bd79-5fd2-8f62-f32099cfdc65', 'Consultant Cardiologist', 204, 1, NULL),
('c056220a-f95e-5e8a-b211-245933f08607', '746f9c18-f4e3-54ff-88bd-9a633e4d64e8', '11111111-1111-4111-8111-111111111402', '971b3a47-e2d6-5c8b-9a4c-2eee86649ee1', 'Consultant Surgeon', 112, 1, NULL),
('0de551c5-542b-5e52-8406-4aa74ae5ef76', '42fa15d9-be58-53e0-b333-cde89d7b576c', '11111111-1111-4111-8111-111111111401', '50b4d75a-e236-503b-887e-c7148561700f', 'Consultant Cardiologist', 204, 1, NULL),
('2dfc4226-afb1-507c-8912-52999078bd43', 'b83a9bd3-6653-5b68-a26a-628fa8790211', '11111111-1111-4111-8111-111111111401', '11362e77-9b65-5370-b90e-e197da62c7ac', 'Consultant Cardiologist', 204, 1, NULL),
('3ff9a113-ca51-516f-9b43-6223e3201005', '417a945c-fa61-5c0a-b785-6a461aeb2036', '11111111-1111-4111-8111-111111111401', 'cc02b297-0503-50f5-8585-0f7e1b5f9c16', 'Consultant Cardiologist', 204, 1, NULL),
('51c8a694-844a-5139-ab7a-759de0d60f83', 'e5df0a03-441e-5730-b295-67e75549d1bb', '11111111-1111-4111-8111-111111111401', '0b16406d-4d55-5a0e-8fd0-16fc6e0c38e2', 'Consultant Cardiologist', 204, 1, NULL),
('ddc42dfb-ea7a-570d-b3da-779d415623dd', '1b784de8-dc0a-597c-a2ad-275242aa460b', '11111111-1111-4111-8111-111111111402', '6df69cbc-94a6-59b8-9e81-1cb7199de547', 'Consultant Surgeon', 112, 1, NULL),
('afe48677-19a1-5551-b463-7c288a7e8213', '77b1ae88-2f9c-5700-a102-6a06e35b043f', '11111111-1111-4111-8111-111111111402', '5e702b7e-35cc-5eb9-81d9-ee167af10401', 'Consultant Surgeon', 112, 1, NULL),
('88888888-8888-4888-8888-888888888001', '99999999-9999-4999-8999-999999999203', '11111111-1111-4111-8111-111111111401', '88888888-8888-4888-8888-888888888901', 'Consultant Cardiologist', 204, 1, NULL),
('88888888-8888-4888-8888-888888888002', '99999999-9999-4999-8999-999999999204', '11111111-1111-4111-8111-111111111402', '88888888-8888-4888-8888-888888888902', 'Consultant Surgeon', 112, 1, NULL),
('1f5f4520-2859-5adc-b901-95d11afd062f', '29c3cde8-a83a-53fa-99d8-70ec7e816bca', '11111111-1111-4111-8111-111111111401', 'b469a688-c537-5a83-b242-49173d731385', 'Consultant Cardiologist', 204, 1, NULL),
('3f90805f-0c6b-5461-a5eb-a8719fc4df7f', '61acc928-f85f-52ff-8678-36098a5a0444', '11111111-1111-4111-8111-111111111401', '3901f08a-4735-5c14-a887-5cc208651e84', 'Consultant Cardiologist', 204, 1, NULL),
('f40e0fe0-ce28-5137-9d96-af6d3a054365', 'd4eb3a0e-a391-5960-84f7-b42ce49f47db', '11111111-1111-4111-8111-111111111402', 'f41e6c13-9756-586a-9551-c172a225f1df', 'Consultant Surgeon', 112, 1, NULL),
('e18e02fe-b7cd-57c2-b073-b9883e8b2344', '758eba6d-2d2f-53d1-83ac-a9c606d17e2e', '11111111-1111-4111-8111-111111111402', '9cb5f323-1ae4-54d8-ba88-fa3cd9f16342', 'Consultant Surgeon', 112, 1, NULL),
('9f4276f3-a220-582b-89ce-bd5ea1ef8045', '0ca2f6af-0694-52eb-baad-d6fea3de4389', '11111111-1111-4111-8111-111111111402', '5e4aaea3-9b76-571f-9955-c0c995b4c619', 'Consultant Surgeon', 112, 1, NULL),
('7055f698-1bd4-5a6f-a1f2-ca4a370749f7', 'de9752d8-4039-5e06-a9d7-82c8ffbeab54', '11111111-1111-4111-8111-111111111401', '6350443e-7f9a-5e34-b337-6add05c1d296', 'Consultant Cardiologist', 204, 1, NULL),
('36329177-aca3-5ce2-abc2-fb07810275fc', '348bbdcf-778a-5225-83a1-5d510a70fb9f', '11111111-1111-4111-8111-111111111402', '8cd99e92-8aa9-5900-8ffa-2b0eb4405ecd', 'Consultant Surgeon', 112, 1, NULL),
('2934bbbe-2ec4-55f3-b4b5-fe9d8c451b4f', '0d096dd8-e791-510a-bbda-5296c6ff319b', '11111111-1111-4111-8111-111111111402', '6a99a12e-8002-54f3-a1df-f30041026fe8', 'Consultant Surgeon', 112, 1, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `staff_sensitive_info`
--

CREATE TABLE `staff_sensitive_info` (
  `Staff_ID` uuid NOT NULL,
  `Address` varchar(255) NOT NULL,
  `Password_Hash` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `staff_sensitive_info`
--

INSERT INTO `staff_sensitive_info` (`Staff_ID`, `Address`, `Password_Hash`) VALUES
('54a1ebfc-149a-57fe-b365-162094f2bf7b', '20 Sample Road, Test Town', '!DISABLED_SYNTHETIC_ACCOUNT!'),
('c056220a-f95e-5e8a-b211-245933f08607', '81 Sample Road, Test Town', '!DISABLED_SYNTHETIC_ACCOUNT!'),
('0de551c5-542b-5e52-8406-4aa74ae5ef76', '10 Sample Road, Test Town', '!DISABLED_SYNTHETIC_ACCOUNT!'),
('2dfc4226-afb1-507c-8912-52999078bd43', '40 Sample Road, Test Town', '!DISABLED_SYNTHETIC_ACCOUNT!'),
('3ff9a113-ca51-516f-9b43-6223e3201005', '70 Sample Road, Test Town', '!DISABLED_SYNTHETIC_ACCOUNT!'),
('51c8a694-844a-5139-ab7a-759de0d60f83', '50 Sample Road, Test Town', '!DISABLED_SYNTHETIC_ACCOUNT!'),
('ddc42dfb-ea7a-570d-b3da-779d415623dd', '71 Sample Road, Test Town', '!DISABLED_SYNTHETIC_ACCOUNT!'),
('afe48677-19a1-5551-b463-7c288a7e8213', '11 Sample Road, Test Town', '!DISABLED_SYNTHETIC_ACCOUNT!'),
('88888888-8888-4888-8888-888888888001', '14 Downing Street, Cambridge CB2 3EL', '$2y$10$syntheticHashedPasswordExample9876543210'),
('88888888-8888-4888-8888-888888888002', '9 Chesterton Road, Cambridge CB4 3AD', '$2y$10$syntheticHashedPasswordExample1234567890'),
('1f5f4520-2859-5adc-b901-95d11afd062f', '30 Sample Road, Test Town', '!DISABLED_SYNTHETIC_ACCOUNT!'),
('3f90805f-0c6b-5461-a5eb-a8719fc4df7f', '80 Sample Road, Test Town', '!DISABLED_SYNTHETIC_ACCOUNT!'),
('f40e0fe0-ce28-5137-9d96-af6d3a054365', '41 Sample Road, Test Town', '!DISABLED_SYNTHETIC_ACCOUNT!'),
('e18e02fe-b7cd-57c2-b073-b9883e8b2344', '51 Sample Road, Test Town', '!DISABLED_SYNTHETIC_ACCOUNT!'),
('9f4276f3-a220-582b-89ce-bd5ea1ef8045', '61 Sample Road, Test Town', '!DISABLED_SYNTHETIC_ACCOUNT!'),
('7055f698-1bd4-5a6f-a1f2-ca4a370749f7', '60 Sample Road, Test Town', '!DISABLED_SYNTHETIC_ACCOUNT!'),
('36329177-aca3-5ce2-abc2-fb07810275fc', '31 Sample Road, Test Town', '!DISABLED_SYNTHETIC_ACCOUNT!'),
('2934bbbe-2ec4-55f3-b4b5-fe9d8c451b4f', '21 Sample Road, Test Town', '!DISABLED_SYNTHETIC_ACCOUNT!');

-- --------------------------------------------------------

--
-- Table structure for table `storage_type`
--

CREATE TABLE `storage_type` (
  `Storage_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `Storage_Type` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `storage_type`
--

INSERT INTO `storage_type` (`Storage_Type_ID`, `Storage_Type`) VALUES
('791a220e-6d1d-5daa-83bb-042b7d7a28c2', 'Refrigerated'),
('f945d029-db8b-525f-8669-6a042063c99b', 'Frozen'),
('04903b17-24e7-58e0-a61c-9c4516a5c136', 'Dry Ambient'),
('abababab-abab-4bab-8bab-ababababab11', 'Sterile Ambient');

-- --------------------------------------------------------

--
-- Table structure for table `supplier`
--

CREATE TABLE `supplier` (
  `Supplier_ID` uuid NOT NULL DEFAULT uuid(),
  `Card_ID` uuid DEFAULT NULL,
  `Supplier_Name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `supplier`
--

INSERT INTO `supplier` (`Supplier_ID`, `Card_ID`, `Supplier_Name`) VALUES
('e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e091', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e041', 'Cambridge Surgical Supplies Ltd');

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
-- Dumping data for table `supplier_product`
--

INSERT INTO `supplier_product` (`Supplier_Product_ID`, `Supplier_ID`, `Product_ID`) VALUES
('88629cc7-389a-5096-a67f-973a2139a0e7', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e091', '8553c700-caf5-55e6-9773-d12288194c93'),
('302346c6-24cc-5422-87c1-9a02d99f09b5', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e091', '95678731-875a-5918-a593-182ae0c2a8a9'),
('17f9ef8b-92bc-52b3-9c99-9cc6bd94cf08', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e091', 'c07be0e6-43de-572a-9a27-d232e8fad20f'),
('120f2260-f931-5921-a8a8-9fe17d49a240', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e091', '34a4c340-832e-575d-9999-eeaafae9e0d7'),
('022673ba-b5a8-59cd-b229-b8792cfc7129', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e091', 'ad2d3614-1972-52b5-a02f-a229913fee81'),
('e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e101', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e091', 'abababab-abab-4bab-8bab-ababababab21'),
('2c66c4e8-7c2d-5dca-bebc-fb3d78ec1dfa', 'e1e1e1e1-e1e1-4e1e-8e1e-e1e1e1e1e091', '548cc4ea-664d-5b34-bd86-92998385554c');

-- --------------------------------------------------------

--
-- Table structure for table `symptom_list`
--

CREATE TABLE `symptom_list` (
  `Symptom_ID` uuid NOT NULL,
  `Symptom_Description` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `symptom_list`
--

INSERT INTO `symptom_list` (`Symptom_ID`, `Symptom_Description`) VALUES
('b6ee808f-7185-58a5-8f7c-186e8945e900', 'Fatigue'),
('e1b81c1f-f55e-5f2e-af7f-210533a21aa4', 'Fever'),
('18854114-ca0c-5e30-ad32-29473e569e91', 'Shortness of breath'),
('bc195f22-2d0d-553e-bbc7-5334b92bb608', 'Dizziness'),
('a1a1a1a1-a1a1-4a1a-8a1a-a1a1a1a1a099', 'Acute right lower abdominal pain'),
('e41698f2-4cca-55fc-98be-b279af0a4106', 'Nausea'),
('afcaa2d7-832e-5ac9-af6c-e6f9f201b1e1', 'Exertional chest discomfort');

-- --------------------------------------------------------

--
-- Table structure for table `triage_level`
--

CREATE TABLE `triage_level` (
  `Triage_Level_ID` uuid NOT NULL DEFAULT uuid(),
  `Triage_Level_Name` varchar(50) NOT NULL,
  `Priority_Level` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `triage_level`
--

INSERT INTO `triage_level` (`Triage_Level_ID`, `Triage_Level_Name`, `Priority_Level`) VALUES
('09ae3ef2-ee5a-11f1-967a-5811223facac', 'Immediate', 1),
('09ae634b-ee5a-11f1-967a-5811223facac', 'Very Urgent', 2),
('09ae656a-ee5a-11f1-967a-5811223facac', 'Urgent', 3),
('09ae681c-ee5a-11f1-967a-5811223facac', 'Standard', 4),
('09ae69ef-ee5a-11f1-967a-5811223facac', 'Non-Urgent', 5);

-- --------------------------------------------------------

--
-- Table structure for table `user_contact_info`
--

CREATE TABLE `user_contact_info` (
  `User_contact_info_ID` uuid NOT NULL,
  `User_ID` uuid NOT NULL,
  `Phone_number_ID` uuid NOT NULL,
  `Email` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_contact_info`
--

INSERT INTO `user_contact_info` (`User_contact_info_ID`, `User_ID`, `Phone_number_ID`, `Email`) VALUES
('0ed1fa8b-87c7-5c88-ac2d-068df6976857', 'e2f07d67-dca9-5145-879d-9fcf915c9887', '1e1fa8c5-fac9-5370-be62-4b4094ed8ac7', 'patient07.2@example.invalid'),
('4c7a5e15-7c2a-5827-9812-0977ee32a3fa', 'f249dad0-91b8-5719-bae0-65bb88ccbca0', 'c44ddc48-ac81-5cdd-9b2d-4d31eee09732', 'patient08.1@example.invalid'),
('3d39a583-6987-5fcc-9d7c-1796b223e7f1', 'ccb07c12-481c-56de-aaa8-2aff3baa6196', '297d78bf-fcdb-5588-ba7a-b8af4d718850', 'patient05.1@example.invalid'),
('1c859ae6-785a-5097-9bbb-19c1825aba2c', '696ac09d-0a9f-563e-aac4-cd75139d2c3f', '314d6ae4-f3d0-559c-a514-e5ec47558d78', 'patient04.1@example.invalid'),
('ea9e2477-653e-5791-b852-1cdd1501948e', 'd2adc9c8-3a73-533e-99fc-5cd7aefed850', '5adb82a3-e818-5a49-9ad4-780271728b9f', 'patient05.2@example.invalid'),
('b2e3ee2a-0ea4-5661-aac4-1e9f2bf1c1c3', '0f6a3cbe-4097-5462-aa3a-9efd65e114f5', '7795b137-c11c-50da-abfd-0bbf081011ea', 'patient06.1@example.invalid'),
('32229bda-0da1-5f0a-afe7-3ee78bd972b8', 'f32900d7-c4ee-5f06-bab9-b5f74ef61a9a', '02e0b826-1009-5022-a538-fd331278cc67', 'patient02.1@example.invalid'),
('6e6e10b6-3605-5415-9831-41c86d0d0ee5', '5a0a86d6-a709-54b6-8e7a-ea294bf1c251', '587ae3b3-88ab-55df-a6b6-9b55211f0c75', 'patient07.1@example.invalid'),
('f0adc1f9-acd8-5c49-969e-49a4fa5373ae', '691d6b6e-54a4-56c7-93fc-997d8ee18065', '91ecf57f-9fbd-5529-aff0-65d640575096', 'patient06.2@example.invalid'),
('99999999-9999-4999-8999-999999999301', '99999999-9999-4999-8999-999999999201', '99999999-9999-4999-8999-999999999101', 'eleanor.whitaker@example.co.uk'),
('99999999-9999-4999-8999-999999999302', '99999999-9999-4999-8999-999999999202', '99999999-9999-4999-8999-999999999102', 'marcus.vance@example.co.uk'),
('498fa3e8-3668-577d-8ad9-c1b47365bfc4', '986f239a-13e7-590f-a5e7-c5ac90641fbe', 'adf40795-3cff-5635-8cdc-16ae55a8d8fb', 'patient03.1@example.invalid'),
('6bd7079c-9833-565f-a1f8-c3abb36b5366', 'b0ddeeef-f050-5ad1-b5f1-0420ec048f24', 'c58fcae1-19eb-5824-af92-38ef1674194f', 'patient02.2@example.invalid'),
('5e127de2-bcb2-5741-9b25-d233ac8c386f', '8da41cb5-5205-5eb2-a2d2-41cbce592428', '326919f7-1180-5ae4-9f6d-0fba854b6c59', 'patient01.1@example.invalid'),
('a5979769-66d9-52f0-8ab8-d8eba266a865', 'afea6c58-5a06-5060-bc89-b61d391fad90', '3aff3288-6423-5495-ab52-22fe4bf1ad1f', 'patient03.2@example.invalid'),
('eb4355aa-b141-5084-93dd-dc4c1767d3ff', 'bf0a19f1-41a6-5f16-b793-4745016aff27', '6f8e3d8f-006b-5698-9809-1e80e74f8af7', 'patient08.2@example.invalid'),
('3b5b1b71-dada-5fcf-8e32-f348abb191ad', '1df00d2a-7eed-536b-b027-2f1976780e0f', 'bb2b9e8b-a44c-518c-bca4-3d877241f08a', 'patient04.2@example.invalid'),
('b5d627d8-7a20-530f-8587-fb63ec202871', 'b3f032c3-ec56-5bc1-8cff-5198bf474c2d', '45ba3545-051c-56ca-a5ab-c44100bdc537', 'patient01.2@example.invalid');

-- --------------------------------------------------------

--
-- Table structure for table `user_details`
--

CREATE TABLE `user_details` (
  `User_ID` uuid NOT NULL,
  `FirstName` varchar(100) NOT NULL,
  `MiddleName_ID` uuid DEFAULT NULL,
  `Surname` varchar(100) NOT NULL,
  `Sex_ID` uuid NOT NULL,
  `DOB` date NOT NULL,
  `Phone_Number_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_details`
--

INSERT INTO `user_details` (`User_ID`, `FirstName`, `MiddleName_ID`, `Surname`, `Sex_ID`, `DOB`, `Phone_Number_ID`) VALUES
('b0ddeeef-f050-5ad1-b5f1-0420ec048f24', 'Noah', NULL, 'Hughes', '99999999-9999-4999-8999-999999999002', '1977-04-15', 'c58fcae1-19eb-5824-af92-38ef1674194f'),
('db80ad20-5bc6-529b-a1c1-0f3824037001', 'Maya', NULL, 'Patel', '99999999-9999-4999-8999-999999999001', '1980-05-15', '730b9fc3-77a8-5678-90c9-d2ccec4e4b68'),
('1b784de8-dc0a-597c-a2ad-275242aa460b', 'Lucas', NULL, 'Gray', '99999999-9999-4999-8999-999999999002', '1981-11-15', 'd5798044-f0eb-5087-b641-510ecd6a0942'),
('ccb07c12-481c-56de-aaa8-2aff3baa6196', 'Ruby', '2b08800b-d4d3-520e-9df3-0953c5d3026c', 'Stone', '99999999-9999-4999-8999-999999999001', '1995-06-15', '297d78bf-fcdb-5588-ba7a-b8af4d718850'),
('1df00d2a-7eed-536b-b027-2f1976780e0f', 'Sam', NULL, 'Foster', '99999999-9999-4999-8999-999999999002', '1991-06-15', 'bb2b9e8b-a44c-518c-bca4-3d877241f08a'),
('61acc928-f85f-52ff-8678-36098a5a0444', 'Ivy', NULL, 'Hart', '99999999-9999-4999-8999-999999999001', '1985-11-15', 'c0bf1766-85ee-5273-bbd3-da8d2cd5559e'),
('8da41cb5-5205-5eb2-a2d2-41cbce592428', 'Alice', '63070b1a-5079-57ce-98ab-12085784f872', 'Morgan', '99999999-9999-4999-8999-999999999001', '1967-02-15', '326919f7-1180-5ae4-9f6d-0fba854b6c59'),
('bf0a19f1-41a6-5f16-b793-4745016aff27', 'Hugo', NULL, 'Dean', '99999999-9999-4999-8999-999999999002', '1982-10-15', '6f8e3d8f-006b-5698-9809-1e80e74f8af7'),
('b3f032c3-ec56-5bc1-8cff-5198bf474c2d', 'James', NULL, 'Reed', '99999999-9999-4999-8999-999999999002', '1970-03-15', '45ba3545-051c-56ca-a5ab-c44100bdc537'),
('0d096dd8-e791-510a-bbda-5296c6ff319b', 'Leo', NULL, 'Wright', '99999999-9999-4999-8999-999999999002', '1983-06-15', '7e034f6f-8066-57ae-b745-9790ede3c315'),
('d2adc9c8-3a73-533e-99fc-5cd7aefed850', 'Isaac', NULL, 'Bell', '99999999-9999-4999-8999-999999999002', '1961-07-15', '5adb82a3-e818-5a49-9ad4-780271728b9f'),
('348bbdcf-778a-5225-83a1-5d510a70fb9f', 'Adam', NULL, 'Cole', '99999999-9999-4999-8999-999999999002', '1990-07-15', '4c3d676b-e45d-5577-a7a9-1db3f502ac7d'),
('b83a9bd3-6653-5b68-a26a-628fa8790211', 'Nina', NULL, 'Scott', '99999999-9999-4999-8999-999999999001', '1994-07-15', 'eed2f876-bda2-5250-8fc3-c92da3d25c82'),
('f249dad0-91b8-5719-bae0-65bb88ccbca0', 'Freya', '2553a97b-4df3-5933-b48d-6dad5bf14c59', 'Mills', '99999999-9999-4999-8999-999999999001', '1979-09-15', 'c44ddc48-ac81-5cdd-9b2d-4d31eee09732'),
('e5df0a03-441e-5730-b295-67e75549d1bb', 'Eva', NULL, 'Wood', '99999999-9999-4999-8999-999999999001', '1964-08-15', '4abf520d-1bde-5ae9-bc47-5e0c8f9be61e'),
('77b1ae88-2f9c-5700-a102-6a06e35b043f', 'Oliver', NULL, 'Bennett', '99999999-9999-4999-8999-999999999002', '1976-05-15', 'a9fe0e82-d5a5-5f6b-afd8-832246448da6'),
('417a945c-fa61-5c0a-b785-6a461aeb2036', 'Aisha', NULL, 'Khan', '99999999-9999-4999-8999-999999999001', '1978-10-15', '2a26069e-a72b-5073-a7f2-ea22110a56ce'),
('29c3cde8-a83a-53fa-99d8-70ec7e816bca', 'Isla', NULL, 'Brooks', '99999999-9999-4999-8999-999999999001', '1987-06-15', 'ec24b7c8-85a4-556a-9afd-038e3f085f6c'),
('de9752d8-4039-5e06-a9d7-82c8ffbeab54', 'Holly', NULL, 'Ford', '99999999-9999-4999-8999-999999999001', '1971-09-15', 'fabaa4cc-b461-5c38-9e4c-13e2326bc2fd'),
('691d6b6e-54a4-56c7-93fc-997d8ee18065', 'Theo', NULL, 'West', '99999999-9999-4999-8999-999999999002', '1968-08-15', '91ecf57f-9fbd-5529-aff0-65d640575096'),
('99999999-9999-4999-8999-999999999201', 'Eleanor', NULL, 'Whitaker', '99999999-9999-4999-8999-999999999001', '1978-04-12', '99999999-9999-4999-8999-999999999101'),
('99999999-9999-4999-8999-999999999202', 'Marcus', NULL, 'Vance', '99999999-9999-4999-8999-999999999002', '1965-11-03', '99999999-9999-4999-8999-999999999102'),
('99999999-9999-4999-8999-999999999203', 'Hannah', NULL, 'Sterling', '99999999-9999-4999-8999-999999999001', '1982-08-19', '99999999-9999-4999-8999-999999999103'),
('99999999-9999-4999-8999-999999999204', 'David', NULL, 'Okafor', '99999999-9999-4999-8999-999999999002', '1985-02-27', '99999999-9999-4999-8999-999999999104'),
('746f9c18-f4e3-54ff-88bd-9a633e4d64e8', 'Ben', NULL, 'May', '99999999-9999-4999-8999-999999999002', '1988-12-15', '5b48654e-291f-56ca-8409-731615d23f6b'),
('0f6a3cbe-4097-5462-aa3a-9efd65e114f5', 'Zara', '964ba211-4ed0-5f73-a513-86c5e48df3d3', 'Hunt', '99999999-9999-4999-8999-999999999001', '1965-07-15', '7795b137-c11c-50da-abfd-0bbf081011ea'),
('e2f07d67-dca9-5145-879d-9fcf915c9887', 'Finn', NULL, 'Ross', '99999999-9999-4999-8999-999999999002', '1975-09-15', '1e1fa8c5-fac9-5370-be62-4b4094ed8ac7'),
('758eba6d-2d2f-53d1-83ac-a9c606d17e2e', 'Oscar', NULL, 'King', '99999999-9999-4999-8999-999999999002', '1967-09-15', 'a4eba81a-db57-589d-9e8a-ba078a469167'),
('d4eb3a0e-a391-5960-84f7-b42ce49f47db', 'Ethan', NULL, 'Hill', '99999999-9999-4999-8999-999999999002', '1960-08-15', 'cb6c9647-1389-535e-8cb5-427f8f462b08'),
('f32900d7-c4ee-5f06-bab9-b5f74ef61a9a', 'Amelia', '20b3099c-ad3f-548d-9d20-7069ab484b9e', 'Clarke', '99999999-9999-4999-8999-999999999001', '1974-03-15', '02e0b826-1009-5022-a538-fd331278cc67'),
('afea6c58-5a06-5060-bc89-b61d391fad90', 'Daniel', NULL, 'Green', '99999999-9999-4999-8999-999999999002', '1984-05-15', '3aff3288-6423-5495-ab52-22fe4bf1ad1f'),
('986f239a-13e7-590f-a5e7-c5ac90641fbe', 'Sofia', '9ac7847f-dc53-501c-87aa-a6182f4394c7', 'Ellis', '99999999-9999-4999-8999-999999999001', '1981-04-15', 'adf40795-3cff-5635-8cdc-16ae55a8d8fb'),
('696ac09d-0a9f-563e-aac4-cd75139d2c3f', 'Grace', '2232b423-7baa-58c0-adce-b409e6e52b88', 'Ward', '99999999-9999-4999-8999-999999999001', '1988-05-15', '314d6ae4-f3d0-559c-a514-e5ec47558d78'),
('42fa15d9-be58-53e0-b333-cde89d7b576c', 'Priya', NULL, 'Shah', '99999999-9999-4999-8999-999999999001', '1973-04-15', 'd3658938-f53b-51d4-b322-0a6a28b791dd'),
('0ca2f6af-0694-52eb-baad-d6fea3de4389', 'Max', NULL, 'Lane', '99999999-9999-4999-8999-999999999002', '1974-10-15', '48a72153-2d06-5eb6-a9fc-ee3a08d1ab45'),
('5a0a86d6-a709-54b6-8e7a-ea294bf1c251', 'Lily', '1368d08c-9900-59e8-9ea0-a17fc4221710', 'Fox', '99999999-9999-4999-8999-999999999001', '1972-08-15', '587ae3b3-88ab-55df-a6b6-9b55211f0c75');

-- --------------------------------------------------------

--
-- Table structure for table `user_sex`
--

CREATE TABLE `user_sex` (
  `Sex_ID` uuid NOT NULL,
  `Sex_Type` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_sex`
--

INSERT INTO `user_sex` (`Sex_ID`, `Sex_Type`) VALUES
('99999999-9999-4999-8999-999999999001', 'Female'),
('99999999-9999-4999-8999-999999999002', 'Male');

-- --------------------------------------------------------

--
-- Table structure for table `ward`
--

CREATE TABLE `ward` (
  `Ward_ID` uuid NOT NULL DEFAULT uuid(),
  `Ward_Name` varchar(100) NOT NULL,
  `Wing_Section` varchar(100) NOT NULL,
  `Ward_Type_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ward`
--

INSERT INTO `ward` (`Ward_ID`, `Ward_Name`, `Wing_Section`, `Ward_Type_ID`) VALUES
('11111111-1111-4111-8111-111111111601', 'Ward K3 - Cardiology', 'North Wing', '11111111-1111-4111-8111-111111111501'),
('11111111-1111-4111-8111-111111111602', 'Ward S1 - Surgical', 'East Wing', '11111111-1111-4111-8111-111111111502');

-- --------------------------------------------------------

--
-- Table structure for table `ward_type`
--

CREATE TABLE `ward_type` (
  `Ward_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `Ward_Type` varchar(100) NOT NULL,
  `Ward_Type_Description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ward_type`
--

INSERT INTO `ward_type` (`Ward_Type_ID`, `Ward_Type`, `Ward_Type_Description`) VALUES
('11111111-1111-4111-8111-111111111501', 'Cardiac Care Unit', 'High-dependency inpatient ward for acute cardiac monitoring'),
('11111111-1111-4111-8111-111111111502', 'Surgical Recovery Ward', 'Post-operative inpatient surgical care ward');

-- --------------------------------------------------------

--
-- Table structure for table `weight_history`
--

CREATE TABLE `weight_history` (
  `Weight_History_ID` uuid NOT NULL,
  `Patient_ID` uuid NOT NULL,
  `Weight` int(11) NOT NULL,
  `Date` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `weight_history`
--

INSERT INTO `weight_history` (`Weight_History_ID`, `Patient_ID`, `Weight`, `Date`) VALUES
('6de1102e-f6bf-584f-a591-1e5809a15afb', 'af49eb84-9b42-5bc6-9f87-620df8ced562', 66, '2026-11-13 00:00:00'),
('10821c48-1e4c-58f7-a9d2-411543d0c62f', '1c1c7255-8bdb-5586-a35a-ace50ff952e2', 70, '2026-10-30 00:00:00'),
('c47b13cc-4199-528e-9a60-97be4043850e', '8e0c099f-fa3f-59d1-b61b-5c5c9bc85c81', 68, '2026-11-06 00:00:00'),
('a1a1a1a1-a1a1-4a1a-8a1a-a1a1a1a1a101', '99999999-9999-4999-8999-999999999401', 72, '2026-12-04 00:00:00'),
('9ea5f30e-20cf-5b45-bd23-b01187e45af5', 'de37636d-7a37-5a7a-83af-5ecfd97d164d', 72, '2026-10-23 00:00:00'),
('f9a15dcb-fbfd-5ae4-b3db-baf3f008aeeb', '568c9f9a-4f52-584f-be0f-760e370e2209', 76, '2026-10-09 00:00:00'),
('19882ca7-0301-5285-bcec-bb79f6f4686c', 'daae12cf-2a33-5259-9970-12c46e1773a1', 74, '2026-10-16 00:00:00'),
('e93e087a-fac1-547a-aaa8-c6f961f0baa7', 'bff1f94b-3d9f-5bae-a802-cba74a710594', 64, '2026-11-20 00:00:00'),
('4f3847ed-e131-5c6c-8758-de46a5b559ea', 'f1277ac9-fabf-5dd1-b912-f736e28de2d9', 62, '2026-11-27 00:00:00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admission`
--
ALTER TABLE `admission`
  ADD PRIMARY KEY (`Admission_ID`),
  ADD KEY `fk_admission_type` (`Admission_Type_ID`),
  ADD KEY `fk_admission_bed` (`Bed_ID`),
  ADD KEY `fk_admission_order` (`Order_ID`);

--
-- Indexes for table `admission_type`
--
ALTER TABLE `admission_type`
  ADD PRIMARY KEY (`Admission_Type_ID`),
  ADD UNIQUE KEY `Admission_Type` (`Admission_Type`);

--
-- Indexes for table `alerts`
--
ALTER TABLE `alerts`
  ADD PRIMARY KEY (`Alert_ID`),
  ADD KEY `fk_alerts_comm` (`Communication_ID`);

--
-- Indexes for table `amount_due`
--
ALTER TABLE `amount_due`
  ADD PRIMARY KEY (`Amount_Due_ID`),
  ADD KEY `Invoice_ID` (`Invoice_ID`);

--
-- Indexes for table `anaesthesia_type`
--
ALTER TABLE `anaesthesia_type`
  ADD PRIMARY KEY (`Anaesthesia_Type_ID`),
  ADD UNIQUE KEY `Anaesthesia_Type` (`Anaesthesia_Type`);

--
-- Indexes for table `appointment`
--
ALTER TABLE `appointment`
  ADD PRIMARY KEY (`Appointment_ID`),
  ADD UNIQUE KEY `unique_appointment_patient` (`Appointment_ID`,`Patient_ID`),
  ADD UNIQUE KEY `unique_staff_appointment_start` (`Staff_ID`,`Scheduled_Start_DateTime`),
  ADD KEY `Appointment_Priority_ID` (`Appointment_Priority_ID`),
  ADD KEY `Appointment_Status_ID` (`Appointment_Status_ID`),
  ADD KEY `Appointment_Type_ID` (`Appointment_Type_ID`),
  ADD KEY `Referral_ID` (`Referral_ID`),
  ADD KEY `Clinic_ID` (`Clinic_ID`),
  ADD KEY `Staff_ID` (`Staff_ID`),
  ADD KEY `Patient_ID` (`Patient_ID`),
  ADD KEY `index_appointment_patient_start` (`Patient_ID`,`Scheduled_Start_DateTime`),
  ADD KEY `index_appointment_staff_start` (`Staff_ID`,`Scheduled_Start_DateTime`),
  ADD KEY `index_appointment_clinic_start` (`Clinic_ID`,`Scheduled_Start_DateTime`);

--
-- Indexes for table `appointment_priority`
--
ALTER TABLE `appointment_priority`
  ADD PRIMARY KEY (`Appointment_Priority_ID`),
  ADD UNIQUE KEY `Appointment_Priority` (`Appointment_Priority`);

--
-- Indexes for table `appointment_status`
--
ALTER TABLE `appointment_status`
  ADD PRIMARY KEY (`Appointment_Status_ID`),
  ADD KEY `Appointment_Status` (`Appointment_Status`);

--
-- Indexes for table `appointment_type`
--
ALTER TABLE `appointment_type`
  ADD PRIMARY KEY (`Appointment_Type_ID`),
  ADD UNIQUE KEY `Appointment_Type` (`Appointment_Type`);

--
-- Indexes for table `arrival_mode`
--
ALTER TABLE `arrival_mode`
  ADD PRIMARY KEY (`Arrival_Mode_ID`),
  ADD UNIQUE KEY `Arrival_Mode_Name` (`Arrival_Mode_Name`);

--
-- Indexes for table `attending_staff`
--
ALTER TABLE `attending_staff`
  ADD PRIMARY KEY (`Attending_Staff_ID`),
  ADD KEY `fk_as_patient` (`Patient_ID`),
  ADD KEY `fk_as_staff` (`Staff_ID`);

--
-- Indexes for table `attending_staff_datetime`
--
ALTER TABLE `attending_staff_datetime`
  ADD PRIMARY KEY (`Attending_Staff_ID`,`Attending_DateTime`),
  ADD KEY `idx_attending_datetime` (`Attending_DateTime`);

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
-- Indexes for table `availability_type`
--
ALTER TABLE `availability_type`
  ADD PRIMARY KEY (`Availability_Type_ID`),
  ADD UNIQUE KEY `Availability_Type` (`Availability_Type`);

--
-- Indexes for table `bed`
--
ALTER TABLE `bed`
  ADD PRIMARY KEY (`Bed_ID`),
  ADD UNIQUE KEY `unique_room_bed` (`Room_ID`,`Bed_Number`),
  ADD KEY `Room_ID` (`Room_ID`),
  ADD KEY `Bed_Availability_Status` (`Bed_Availability_Status_ID`);

--
-- Indexes for table `bed_assignment`
--
ALTER TABLE `bed_assignment`
  ADD PRIMARY KEY (`Bed_Assignment_ID`),
  ADD KEY `fk_bed_assignment_admission` (`Admission_ID`),
  ADD KEY `fk_bed_assignment_bed` (`Bed_ID`);

--
-- Indexes for table `bed_availability_status`
--
ALTER TABLE `bed_availability_status`
  ADD PRIMARY KEY (`Bed_Availability_Status_ID`),
  ADD UNIQUE KEY `Availability_Status` (`Availability_Status`);

--
-- Indexes for table `billing_details`
--
ALTER TABLE `billing_details`
  ADD PRIMARY KEY (`Billing_ID`),
  ADD KEY `User_ID` (`User_ID`);

--
-- Indexes for table `building`
--
ALTER TABLE `building`
  ADD PRIMARY KEY (`Building_ID`),
  ADD KEY `Facility_ID` (`Facility_ID`);

--
-- Indexes for table `cancellation`
--
ALTER TABLE `cancellation`
  ADD PRIMARY KEY (`Cancellation_ID`),
  ADD UNIQUE KEY `Appointment_ID` (`Appointment_ID`),
  ADD KEY `Staff_ID` (`Staff_ID`),
  ADD KEY `Cancellation_Reason_ID` (`Cancellation_Reason_ID`);

--
-- Indexes for table `cancellation_reason`
--
ALTER TABLE `cancellation_reason`
  ADD PRIMARY KEY (`Cancellation_Reason_ID`),
  ADD UNIQUE KEY `Cancellation_Reason` (`Cancellation_Reason`);

--
-- Indexes for table `card_details`
--
ALTER TABLE `card_details`
  ADD PRIMARY KEY (`Card_ID`),
  ADD KEY `Billing_ID` (`Billing_ID`);

--
-- Indexes for table `check_in`
--
ALTER TABLE `check_in`
  ADD PRIMARY KEY (`Check_In_ID`),
  ADD UNIQUE KEY `Appointment_ID` (`Appointment_ID`),
  ADD KEY `Staff_ID` (`Staff_ID`),
  ADD KEY `Check_In_Type_ID` (`Check_In_Type_ID`);

--
-- Indexes for table `check_in_type`
--
ALTER TABLE `check_in_type`
  ADD PRIMARY KEY (`Check_In_Type_ID`),
  ADD UNIQUE KEY `Check_In_Type` (`Check_In_Type`);

--
-- Indexes for table `clinic`
--
ALTER TABLE `clinic`
  ADD PRIMARY KEY (`Clinic_ID`),
  ADD KEY `Department_ID` (`Department_ID`),
  ADD KEY `Clinic_Type_ID` (`Clinic_Type_ID`),
  ADD KEY `Floor_ID` (`Floor_ID`);

--
-- Indexes for table `clinical_assessment`
--
ALTER TABLE `clinical_assessment`
  ADD PRIMARY KEY (`Clinical_Assessment_ID`),
  ADD KEY `Encounter_ID` (`Encounter_ID`),
  ADD KEY `Clinical_Notes_ID` (`Clinical_Notes_ID`),
  ADD KEY `Staff_ID` (`Staff_ID`);

--
-- Indexes for table `clinical_notes`
--
ALTER TABLE `clinical_notes`
  ADD PRIMARY KEY (`Clinical_Notes_ID`);

--
-- Indexes for table `clinic_type`
--
ALTER TABLE `clinic_type`
  ADD PRIMARY KEY (`Clinic_Type_ID`),
  ADD UNIQUE KEY `Clinic_Type` (`Clinic_Type`);

--
-- Indexes for table `coding_system`
--
ALTER TABLE `coding_system`
  ADD PRIMARY KEY (`Coding_System_ID`),
  ADD UNIQUE KEY `unique_coding_system_version` (`Coding_System_Name`,`Version`);

--
-- Indexes for table `communication`
--
ALTER TABLE `communication`
  ADD PRIMARY KEY (`Communication_ID`),
  ADD KEY `idx_comm_timestamp` (`Timestamp`),
  ADD KEY `fk_comm_user` (`User_ID`),
  ADD KEY `fk_comm_message` (`Message_ID`);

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
-- Indexes for table `department`
--
ALTER TABLE `department`
  ADD PRIMARY KEY (`Department_ID`),
  ADD KEY `Facility_ID` (`Facility_ID`),
  ADD KEY `Speciality_ID` (`Speciality_ID`);

--
-- Indexes for table `department_building`
--
ALTER TABLE `department_building`
  ADD PRIMARY KEY (`Department_ID`,`Building_ID`),
  ADD KEY `Building_ID` (`Building_ID`);

--
-- Indexes for table `diagnoses_details`
--
ALTER TABLE `diagnoses_details`
  ADD PRIMARY KEY (`Diagnoses_ID`),
  ADD KEY `fk_dd_patient` (`Patient_ID`),
  ADD KEY `fk_dd_staff` (`Staff_ID`);

--
-- Indexes for table `diagnosis`
--
ALTER TABLE `diagnosis`
  ADD PRIMARY KEY (`Diagnosis_ID`),
  ADD KEY `Severity_Type_ID` (`Severity_Type_ID`),
  ADD KEY `fk_diagnosis_procedure` (`Diagnosis_Procedures_ID`);

--
-- Indexes for table `diagnosis_code`
--
ALTER TABLE `diagnosis_code`
  ADD PRIMARY KEY (`Diagnosis_Code_ID`),
  ADD UNIQUE KEY `unique_coding_diagnosis` (`Coding_System_ID`,`Diagnosis_Code`),
  ADD KEY `Coding_System_ID` (`Coding_System_ID`);

--
-- Indexes for table `diagnosis_procedures`
--
ALTER TABLE `diagnosis_procedures`
  ADD PRIMARY KEY (`Diagnosis_Procedures_ID`),
  ADD KEY `Diagnosis_ID` (`Diagnosis_ID`);

--
-- Indexes for table `discharge`
--
ALTER TABLE `discharge`
  ADD PRIMARY KEY (`Discharge_ID`),
  ADD UNIQUE KEY `Admission_ID` (`Admission_ID`),
  ADD KEY `fk_discharge_staff` (`Staff_ID`);

--
-- Indexes for table `documents`
--
ALTER TABLE `documents`
  ADD PRIMARY KEY (`Document_ID`),
  ADD KEY `File_Storage_ID` (`File_Storage_ID`);

--
-- Indexes for table `emergency_contact_number`
--
ALTER TABLE `emergency_contact_number`
  ADD PRIMARY KEY (`Emergency_Contact_ID`,`Patient_ID`,`Phone_Number_ID`),
  ADD KEY `fk_ecn_patient` (`Patient_ID`),
  ADD KEY `fk_ecn_phone` (`Phone_Number_ID`);

--
-- Indexes for table `emergency_staff`
--
ALTER TABLE `emergency_staff`
  ADD PRIMARY KEY (`Emergency_Staff_ID`),
  ADD KEY `fk_emergency_staff_visit` (`Emergency_Visit_ID`),
  ADD KEY `fk_emergency_staff_responder` (`First_Responder_ID`);

--
-- Indexes for table `emergency_triage`
--
ALTER TABLE `emergency_triage`
  ADD PRIMARY KEY (`Triage_ID`),
  ADD KEY `fk_triage_emergency_staff` (`Emergency_Staff_ID`),
  ADD KEY `fk_triage_level` (`Triage_Level_ID`);

--
-- Indexes for table `emergency_visit`
--
ALTER TABLE `emergency_visit`
  ADD PRIMARY KEY (`Emergency_Visit_ID`),
  ADD KEY `fk_emergency_arrival_mode` (`Arrival_Mode_ID`),
  ADD KEY `fk_emergency_visit_encounter` (`Encounter_ID`),
  ADD KEY `fk_emergency_visit_room` (`Room_ID`);

--
-- Indexes for table `encounter`
--
ALTER TABLE `encounter`
  ADD PRIMARY KEY (`Encounter_ID`),
  ADD UNIQUE KEY `Appointment_ID` (`Appointment_ID`),
  ADD KEY `Patient_ID` (`Patient_ID`),
  ADD KEY `Clinic_ID` (`Clinic_ID`),
  ADD KEY `Department_ID` (`Department_ID`),
  ADD KEY `Admission_ID` (`Admission_ID`),
  ADD KEY `Encounter_Status_ID` (`Encounter_Status_ID`),
  ADD KEY `Encounter_Type_ID` (`Encounter_Type_ID`),
  ADD KEY `index_encounter_patient_start` (`Patient_ID`,`Start_DateTime`),
  ADD KEY `Appointment_ID_2` (`Appointment_ID`,`Patient_ID`);

--
-- Indexes for table `encounter_diagnosis`
--
ALTER TABLE `encounter_diagnosis`
  ADD PRIMARY KEY (`Encounter_Diagnosis_ID`),
  ADD UNIQUE KEY `unique_encounter_diagnosis` (`Encounter_ID`,`Diagnosis_ID`),
  ADD KEY `Encounter_ID` (`Encounter_ID`),
  ADD KEY `Diagnosis_ID` (`Diagnosis_ID`);

--
-- Indexes for table `encounter_notes`
--
ALTER TABLE `encounter_notes`
  ADD PRIMARY KEY (`Encounter_Notes_ID`),
  ADD KEY `Encounter_ID` (`Encounter_ID`),
  ADD KEY `Note_Type_ID` (`Note_Type_ID`),
  ADD KEY `Staff_ID` (`Staff_ID`);

--
-- Indexes for table `encounter_staff`
--
ALTER TABLE `encounter_staff`
  ADD PRIMARY KEY (`Encounter_Staff_ID`),
  ADD UNIQUE KEY `unique_encounter_staff` (`Encounter_ID`,`Staff_ID`),
  ADD KEY `Encounter_ID` (`Encounter_ID`),
  ADD KEY `Staff_ID` (`Staff_ID`);

--
-- Indexes for table `encounter_status`
--
ALTER TABLE `encounter_status`
  ADD PRIMARY KEY (`Encounter_Status_ID`),
  ADD UNIQUE KEY `Encounter_Status` (`Encounter_Status`);

--
-- Indexes for table `encounter_type`
--
ALTER TABLE `encounter_type`
  ADD PRIMARY KEY (`Encounter_Type_ID`),
  ADD UNIQUE KEY `Encounter_Type` (`Encounter_Type`);

--
-- Indexes for table `encounter_vitals`
--
ALTER TABLE `encounter_vitals`
  ADD PRIMARY KEY (`Encounter_Vitals_ID`),
  ADD KEY `Encounter_ID` (`Encounter_ID`),
  ADD KEY `Staff_ID` (`Staff_ID`),
  ADD KEY `index_vitals_encounter_time` (`Encounter_ID`,`Recorded_At_DateTime`);

--
-- Indexes for table `facility`
--
ALTER TABLE `facility`
  ADD PRIMARY KEY (`Facility_ID`),
  ADD UNIQUE KEY `Facility_Name` (`Facility_Name`),
  ADD KEY `Speciality_ID` (`Speciality_ID`);

--
-- Indexes for table `file_storage`
--
ALTER TABLE `file_storage`
  ADD PRIMARY KEY (`File_Storage_ID`),
  ADD KEY `User_ID` (`User_ID`),
  ADD KEY `File_Type_ID` (`File_Type_ID`);

--
-- Indexes for table `file_type`
--
ALTER TABLE `file_type`
  ADD PRIMARY KEY (`File_Type_ID`);

--
-- Indexes for table `first_responders`
--
ALTER TABLE `first_responders`
  ADD PRIMARY KEY (`First_Responder_ID`),
  ADD KEY `fk_responder_type` (`Responder_type_ID`),
  ADD KEY `fk_first_responder_staff` (`Staff_ID`);

--
-- Indexes for table `first_responders_type`
--
ALTER TABLE `first_responders_type`
  ADD PRIMARY KEY (`Responder_type_ID`),
  ADD UNIQUE KEY `Responder_type_name` (`Responder_type_name`);

--
-- Indexes for table `floor`
--
ALTER TABLE `floor`
  ADD PRIMARY KEY (`Floor_ID`),
  ADD UNIQUE KEY `unique_building_floor` (`Building_ID`,`Floor_Number`),
  ADD KEY `Building_ID` (`Building_ID`);

--
-- Indexes for table `follow_up_test_chain`
--
ALTER TABLE `follow_up_test_chain`
  ADD PRIMARY KEY (`Test_chain_ID`,`Laboratory_test_info_ID`,`Laboratory_order_ID`),
  ADD KEY `fk_futc_testinfo` (`Laboratory_test_info_ID`),
  ADD KEY `fk_futc_laborder` (`Laboratory_order_ID`);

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
-- Indexes for table `medication_order`
--
ALTER TABLE `medication_order`
  ADD PRIMARY KEY (`Medication_ID`),
  ADD KEY `Order_ID` (`Order_ID`),
  ADD KEY `Pharmacy_ID` (`Pharmacy_ID`);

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
-- Indexes for table `note_type`
--
ALTER TABLE `note_type`
  ADD PRIMARY KEY (`Note_Type_ID`),
  ADD UNIQUE KEY `Note_Type` (`Note_Type`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`Notifications_ID`),
  ADD KEY `idx_notif_timestamp` (`Timestamp`),
  ADD KEY `fk_notif_user` (`User_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`Order_ID`),
  ADD KEY `Priority` (`Priority`),
  ADD KEY `Encounter_ID` (`Encounter_ID`);

--
-- Indexes for table `order_invoice`
--
ALTER TABLE `order_invoice`
  ADD KEY `Invoice_Item_ID` (`Invoice_Item_ID`,`Order_ID`),
  ADD KEY `Order_ID` (`Order_ID`);

--
-- Indexes for table `patient_allergies`
--
ALTER TABLE `patient_allergies`
  ADD PRIMARY KEY (`Allergy_ID`),
  ADD KEY `fk_patient_allergies_patient` (`Patient_ID`);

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
-- Indexes for table `patient_handover`
--
ALTER TABLE `patient_handover`
  ADD PRIMARY KEY (`Patient_Handover_ID`),
  ADD KEY `fk_handover_emergency_visit` (`Emergency_Visit_ID`),
  ADD KEY `fk_handover_from_staff` (`Handover_From_Staff_ID`),
  ADD KEY `fk_handover_to_staff` (`Handover_To_Staff_ID`);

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
-- Indexes for table `patient_transfer`
--
ALTER TABLE `patient_transfer`
  ADD PRIMARY KEY (`Patient_Transfer_ID`),
  ADD KEY `fk_transfer_admission` (`Admission_ID`),
  ADD KEY `fk_transfer_from_bed` (`From_Bed_ID`),
  ADD KEY `fk_transfer_to_bed` (`To_Bed_ID`);

--
-- Indexes for table `pharmacy`
--
ALTER TABLE `pharmacy`
  ADD PRIMARY KEY (`Pharmacy_ID`),
  ADD KEY `Prescription_ID` (`Prescription_ID`);

--
-- Indexes for table `phone_number`
--
ALTER TABLE `phone_number`
  ADD PRIMARY KEY (`Phone_number_ID`),
  ADD KEY `fk_phonenumber_user` (`User_ID`);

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
-- Indexes for table `procedure_cancellation`
--
ALTER TABLE `procedure_cancellation`
  ADD PRIMARY KEY (`Procedure_Cancellation_ID`),
  ADD UNIQUE KEY `Order_ID` (`Order_ID`),
  ADD KEY `Cancellation_Reason_ID` (`Cancellation_Reason_ID`),
  ADD KEY `Staff_ID` (`Staff_ID`);

--
-- Indexes for table `procedure_code`
--
ALTER TABLE `procedure_code`
  ADD PRIMARY KEY (`Procedure_Code_ID`),
  ADD UNIQUE KEY `unique_coding_procedure` (`Coding_System_ID`,`Procedure_Code`),
  ADD KEY `Coding_System_ID` (`Coding_System_ID`),
  ADD KEY `Procedure_Complexity_ID` (`Procedure_Complexity_ID`);

--
-- Indexes for table `procedure_complexity`
--
ALTER TABLE `procedure_complexity`
  ADD PRIMARY KEY (`Procedure_Complexity_ID`),
  ADD UNIQUE KEY `Complexity_Type` (`Complexity_Type`);

--
-- Indexes for table `procedure_equipment_items`
--
ALTER TABLE `procedure_equipment_items`
  ADD PRIMARY KEY (`Procedure_Equipment_ID`),
  ADD UNIQUE KEY `unique_procedure_inventory` (`Order_ID`,`Inventory_ID`),
  ADD KEY `Order_ID` (`Order_ID`),
  ADD KEY `Inventory_ID` (`Inventory_ID`);

--
-- Indexes for table `procedure_order`
--
ALTER TABLE `procedure_order`
  ADD PRIMARY KEY (`Order_ID`),
  ADD UNIQUE KEY `unique_room_procedure_start` (`Room_ID`,`Scheduled_Start_DateTime`),
  ADD KEY `Procedure_Code_ID` (`Procedure_Code_ID`),
  ADD KEY `Room_ID` (`Room_ID`),
  ADD KEY `Procedure_Status_ID` (`Procedure_Status_ID`),
  ADD KEY `Anaesthesia_Type_ID` (`Anaesthesia_Type_ID`),
  ADD KEY `index_procedure_room_start` (`Room_ID`,`Scheduled_Start_DateTime`);

--
-- Indexes for table `procedure_staff`
--
ALTER TABLE `procedure_staff`
  ADD PRIMARY KEY (`Procedure_Staff_ID`),
  ADD UNIQUE KEY `unique_procedure_staff_role` (`Order_ID`,`Staff_ID`,`Procedure_Staff_Role_ID`),
  ADD KEY `Order_ID` (`Order_ID`),
  ADD KEY `Staff_ID` (`Staff_ID`),
  ADD KEY `Procedure_Staff_Role_ID` (`Procedure_Staff_Role_ID`);

--
-- Indexes for table `procedure_staff_role`
--
ALTER TABLE `procedure_staff_role`
  ADD PRIMARY KEY (`Procedure_Staff_Role_ID`),
  ADD UNIQUE KEY `Procedure_Staff_Role` (`Procedure_Staff_Role`);

--
-- Indexes for table `procedure_status`
--
ALTER TABLE `procedure_status`
  ADD PRIMARY KEY (`Procedure_Status_ID`),
  ADD UNIQUE KEY `Procedure_Status` (`Procedure_Status`);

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
-- Indexes for table `record_update_history`
--
ALTER TABLE `record_update_history`
  ADD PRIMARY KEY (`Record_Update_ID`),
  ADD KEY `fk_ruh_patient` (`Patient_ID`);

--
-- Indexes for table `room`
--
ALTER TABLE `room`
  ADD PRIMARY KEY (`Room_ID`),
  ADD UNIQUE KEY `unique_floor_room` (`Floor_ID`,`Room_Number`),
  ADD KEY `Room_Type_ID` (`Room_Type_ID`),
  ADD KEY `Ward_ID` (`Ward_ID`),
  ADD KEY `Department_ID` (`Department_ID`),
  ADD KEY `Floor_ID` (`Floor_ID`),
  ADD KEY `Ward_ID_2` (`Ward_ID`,`Floor_ID`);

--
-- Indexes for table `room_type`
--
ALTER TABLE `room_type`
  ADD PRIMARY KEY (`Room_Type_ID`),
  ADD UNIQUE KEY `Room_Type` (`Room_Type`);

--
-- Indexes for table `severity_type`
--
ALTER TABLE `severity_type`
  ADD PRIMARY KEY (`Severity_Type_ID`),
  ADD UNIQUE KEY `Severity_Type` (`Severity_Type`);

--
-- Indexes for table `speciality`
--
ALTER TABLE `speciality`
  ADD PRIMARY KEY (`Speciality_ID`),
  ADD UNIQUE KEY `Speciality` (`Speciality`);

--
-- Indexes for table `staff_availability`
--
ALTER TABLE `staff_availability`
  ADD PRIMARY KEY (`Staff_Availability_ID`),
  ADD KEY `Staff_ID` (`Staff_ID`),
  ADD KEY `Department_ID` (`Department_ID`),
  ADD KEY `Availability_Type_ID` (`Availability_Type_ID`);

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
-- Indexes for table `symptom_list`
--
ALTER TABLE `symptom_list`
  ADD PRIMARY KEY (`Symptom_ID`);

--
-- Indexes for table `triage_level`
--
ALTER TABLE `triage_level`
  ADD PRIMARY KEY (`Triage_Level_ID`),
  ADD UNIQUE KEY `Triage_Level_Name` (`Triage_Level_Name`),
  ADD UNIQUE KEY `Priority_Level` (`Priority_Level`);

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
-- Indexes for table `ward`
--
ALTER TABLE `ward`
  ADD PRIMARY KEY (`Ward_ID`),
  ADD KEY `Ward_Type_ID` (`Ward_Type_ID`);

--
-- Indexes for table `ward_type`
--
ALTER TABLE `ward_type`
  ADD PRIMARY KEY (`Ward_Type_ID`),
  ADD UNIQUE KEY `Ward_Type` (`Ward_Type`);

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
-- Constraints for table `admission`
--
ALTER TABLE `admission`
  ADD CONSTRAINT `fk_admission_bed` FOREIGN KEY (`Bed_ID`) REFERENCES `bed` (`Bed_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_admission_order` FOREIGN KEY (`Order_ID`) REFERENCES `procedure_order` (`Order_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_admission_type` FOREIGN KEY (`Admission_Type_ID`) REFERENCES `admission_type` (`Admission_Type_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `alerts`
--
ALTER TABLE `alerts`
  ADD CONSTRAINT `fk_alerts_comm` FOREIGN KEY (`Communication_ID`) REFERENCES `communication` (`Communication_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `amount_due`
--
ALTER TABLE `amount_due`
  ADD CONSTRAINT `Connect Amount_Due to Invoice` FOREIGN KEY (`Invoice_ID`) REFERENCES `invoice` (`Invoice_ID`) ON DELETE CASCADE;

--
-- Constraints for table `appointment`
--
ALTER TABLE `appointment`
  ADD CONSTRAINT `appointment_ibfk_1` FOREIGN KEY (`Clinic_ID`) REFERENCES `clinic` (`Clinic_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `appointment_ibfk_2` FOREIGN KEY (`Appointment_Type_ID`) REFERENCES `appointment_type` (`Appointment_Type_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `appointment_ibfk_3` FOREIGN KEY (`Appointment_Status_ID`) REFERENCES `appointment_status` (`Appointment_Status_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `appointment_ibfk_4` FOREIGN KEY (`Appointment_Priority_ID`) REFERENCES `appointment_priority` (`Appointment_Priority_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `appointment_ibfk_5` FOREIGN KEY (`Patient_ID`) REFERENCES `patient_medical_record` (`Patient_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `appointment_ibfk_6` FOREIGN KEY (`Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `attending_staff`
--
ALTER TABLE `attending_staff`
  ADD CONSTRAINT `fk_as_patient` FOREIGN KEY (`Patient_ID`) REFERENCES `patient_medical_record` (`Patient_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_as_staff` FOREIGN KEY (`Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `attending_staff_datetime`
--
ALTER TABLE `attending_staff_datetime`
  ADD CONSTRAINT `fk_asdt_attending_staff` FOREIGN KEY (`Attending_Staff_ID`) REFERENCES `attending_staff` (`Attending_Staff_ID`) ON DELETE CASCADE ON UPDATE CASCADE;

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
  ADD CONSTRAINT `Connect Audit_Log to Audit_Type` FOREIGN KEY (`Action_Type_ID`) REFERENCES `audit_type` (`Action_Type_ID`),
  ADD CONSTRAINT `Connect Audit_Log to User_Details` FOREIGN KEY (`User_ID`) REFERENCES `user_details` (`User_ID`);

--
-- Constraints for table `bed`
--
ALTER TABLE `bed`
  ADD CONSTRAINT `bed_ibfk_1` FOREIGN KEY (`Room_ID`) REFERENCES `room` (`Room_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `bed_ibfk_2` FOREIGN KEY (`Bed_Availability_Status_ID`) REFERENCES `bed_availability_status` (`Bed_Availability_Status_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `bed_assignment`
--
ALTER TABLE `bed_assignment`
  ADD CONSTRAINT `fk_bed_assignment_admission` FOREIGN KEY (`Admission_ID`) REFERENCES `admission` (`Admission_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_bed_assignment_bed` FOREIGN KEY (`Bed_ID`) REFERENCES `bed` (`Bed_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `billing_details`
--
ALTER TABLE `billing_details`
  ADD CONSTRAINT `Connect Billing_Details to User_Details` FOREIGN KEY (`User_ID`) REFERENCES `user_details` (`User_ID`) ON DELETE CASCADE;

--
-- Constraints for table `building`
--
ALTER TABLE `building`
  ADD CONSTRAINT `building_ibfk_1` FOREIGN KEY (`Facility_ID`) REFERENCES `facility` (`Facility_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `cancellation`
--
ALTER TABLE `cancellation`
  ADD CONSTRAINT `cancellation_ibfk_1` FOREIGN KEY (`Appointment_ID`) REFERENCES `appointment` (`Appointment_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `cancellation_ibfk_2` FOREIGN KEY (`Cancellation_Reason_ID`) REFERENCES `cancellation_reason` (`Cancellation_Reason_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `cancellation_ibfk_3` FOREIGN KEY (`Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `card_details`
--
ALTER TABLE `card_details`
  ADD CONSTRAINT `Connect Card_Details to Billing_Details` FOREIGN KEY (`Billing_ID`) REFERENCES `billing_details` (`Billing_ID`) ON DELETE CASCADE;

--
-- Constraints for table `check_in`
--
ALTER TABLE `check_in`
  ADD CONSTRAINT `check_in_ibfk_1` FOREIGN KEY (`Appointment_ID`) REFERENCES `appointment` (`Appointment_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `check_in_ibfk_2` FOREIGN KEY (`Check_In_Type_ID`) REFERENCES `check_in_type` (`Check_In_Type_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `check_in_ibfk_3` FOREIGN KEY (`Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `clinic`
--
ALTER TABLE `clinic`
  ADD CONSTRAINT `clinic_ibfk_1` FOREIGN KEY (`Department_ID`) REFERENCES `department` (`Department_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `clinic_ibfk_2` FOREIGN KEY (`Clinic_Type_ID`) REFERENCES `clinic_type` (`Clinic_Type_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `clinic_ibfk_3` FOREIGN KEY (`Floor_ID`) REFERENCES `floor` (`Floor_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `clinical_assessment`
--
ALTER TABLE `clinical_assessment`
  ADD CONSTRAINT `clinical_assessment_ibfk_1` FOREIGN KEY (`Encounter_ID`) REFERENCES `encounter` (`Encounter_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `clinical_assessment_ibfk_2` FOREIGN KEY (`Clinical_Notes_ID`) REFERENCES `clinical_notes` (`Clinical_Notes_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `clinical_assessment_ibfk_3` FOREIGN KEY (`Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `communication`
--
ALTER TABLE `communication`
  ADD CONSTRAINT `fk_comm_message` FOREIGN KEY (`Message_ID`) REFERENCES `message` (`Message_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_comm_user` FOREIGN KEY (`User_ID`) REFERENCES `user_details` (`User_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `consent`
--
ALTER TABLE `consent`
  ADD CONSTRAINT `Connect Consent to Consent_Type` FOREIGN KEY (`Consent_Type_ID`) REFERENCES `consent_type` (`Consent_Type_ID`),
  ADD CONSTRAINT `Connect Consent to Patient_Medical_Record` FOREIGN KEY (`Patient_ID`) REFERENCES `patient_medical_record` (`Patient_ID`) ON DELETE CASCADE;

--
-- Constraints for table `department`
--
ALTER TABLE `department`
  ADD CONSTRAINT `department_ibfk_1` FOREIGN KEY (`Facility_ID`) REFERENCES `facility` (`Facility_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `department_ibfk_2` FOREIGN KEY (`Speciality_ID`) REFERENCES `speciality` (`Speciality_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `department_building`
--
ALTER TABLE `department_building`
  ADD CONSTRAINT `department_building_ibfk_1` FOREIGN KEY (`Department_ID`) REFERENCES `department` (`Department_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `department_building_ibfk_2` FOREIGN KEY (`Building_ID`) REFERENCES `building` (`Building_ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `diagnoses_details`
--
ALTER TABLE `diagnoses_details`
  ADD CONSTRAINT `fk_dd_patient` FOREIGN KEY (`Patient_ID`) REFERENCES `patient_medical_record` (`Patient_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_dd_staff` FOREIGN KEY (`Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `diagnosis`
--
ALTER TABLE `diagnosis`
  ADD CONSTRAINT `diagnosis_ibfk_1` FOREIGN KEY (`Severity_Type_ID`) REFERENCES `severity_type` (`Severity_Type_ID`),
  ADD CONSTRAINT `fk_diagnosis_procedure` FOREIGN KEY (`Diagnosis_Procedures_ID`) REFERENCES `diagnosis_procedures` (`Diagnosis_Procedures_ID`);

--
-- Constraints for table `diagnosis_code`
--
ALTER TABLE `diagnosis_code`
  ADD CONSTRAINT `diagnosis_code_ibfk_1` FOREIGN KEY (`Coding_System_ID`) REFERENCES `coding_system` (`Coding_System_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `diagnosis_procedures`
--
ALTER TABLE `diagnosis_procedures`
  ADD CONSTRAINT `diagnosis_procedures_ibfk_1` FOREIGN KEY (`Diagnosis_ID`) REFERENCES `diagnosis` (`Diagnosis_ID`);

--
-- Constraints for table `discharge`
--
ALTER TABLE `discharge`
  ADD CONSTRAINT `fk_discharge_admission` FOREIGN KEY (`Admission_ID`) REFERENCES `admission` (`Admission_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_discharge_staff` FOREIGN KEY (`Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `documents`
--
ALTER TABLE `documents`
  ADD CONSTRAINT `Connect Documents to File_Storage` FOREIGN KEY (`File_Storage_ID`) REFERENCES `file_storage` (`File_Storage_ID`) ON DELETE CASCADE;

--
-- Constraints for table `emergency_contact_number`
--
ALTER TABLE `emergency_contact_number`
  ADD CONSTRAINT `fk_ecn_patient` FOREIGN KEY (`Patient_ID`) REFERENCES `patient_medical_record` (`Patient_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_ecn_phone` FOREIGN KEY (`Phone_Number_ID`) REFERENCES `phone_number` (`Phone_number_ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `emergency_staff`
--
ALTER TABLE `emergency_staff`
  ADD CONSTRAINT `fk_emergency_staff_responder` FOREIGN KEY (`First_Responder_ID`) REFERENCES `first_responders` (`First_Responder_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_emergency_staff_visit` FOREIGN KEY (`Emergency_Visit_ID`) REFERENCES `emergency_visit` (`Emergency_Visit_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `emergency_triage`
--
ALTER TABLE `emergency_triage`
  ADD CONSTRAINT `fk_triage_emergency_staff` FOREIGN KEY (`Emergency_Staff_ID`) REFERENCES `emergency_staff` (`Emergency_Staff_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_triage_level` FOREIGN KEY (`Triage_Level_ID`) REFERENCES `triage_level` (`Triage_Level_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `emergency_visit`
--
ALTER TABLE `emergency_visit`
  ADD CONSTRAINT `fk_emergency_arrival_mode` FOREIGN KEY (`Arrival_Mode_ID`) REFERENCES `arrival_mode` (`Arrival_Mode_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_emergency_visit_encounter` FOREIGN KEY (`Encounter_ID`) REFERENCES `encounter` (`Encounter_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_emergency_visit_room` FOREIGN KEY (`Room_ID`) REFERENCES `room` (`Room_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `encounter`
--
ALTER TABLE `encounter`
  ADD CONSTRAINT `encounter_ibfk_1` FOREIGN KEY (`Clinic_ID`) REFERENCES `clinic` (`Clinic_ID`),
  ADD CONSTRAINT `encounter_ibfk_2` FOREIGN KEY (`Department_ID`) REFERENCES `department` (`Department_ID`),
  ADD CONSTRAINT `encounter_ibfk_3` FOREIGN KEY (`Encounter_Status_ID`) REFERENCES `encounter_status` (`Encounter_Status_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `encounter_ibfk_4` FOREIGN KEY (`Encounter_Type_ID`) REFERENCES `encounter_type` (`Encounter_Type_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `encounter_ibfk_5` FOREIGN KEY (`Appointment_ID`,`Patient_ID`) REFERENCES `appointment` (`Appointment_ID`, `Patient_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `encounter_ibfk_6` FOREIGN KEY (`Patient_ID`) REFERENCES `patient_medical_record` (`Patient_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `encounter_ibfk_7` FOREIGN KEY (`Admission_ID`) REFERENCES `admission` (`Admission_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `encounter_diagnosis`
--
ALTER TABLE `encounter_diagnosis`
  ADD CONSTRAINT `encounter_diagnosis_ibfk_1` FOREIGN KEY (`Encounter_ID`) REFERENCES `encounter` (`Encounter_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `encounter_diagnosis_ibfk_2` FOREIGN KEY (`Diagnosis_ID`) REFERENCES `diagnosis` (`Diagnosis_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `encounter_notes`
--
ALTER TABLE `encounter_notes`
  ADD CONSTRAINT `encounter_notes_ibfk_1` FOREIGN KEY (`Encounter_ID`) REFERENCES `encounter` (`Encounter_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `encounter_notes_ibfk_2` FOREIGN KEY (`Note_Type_ID`) REFERENCES `note_type` (`Note_Type_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `encounter_notes_ibfk_3` FOREIGN KEY (`Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `encounter_staff`
--
ALTER TABLE `encounter_staff`
  ADD CONSTRAINT `encounter_staff_ibfk_1` FOREIGN KEY (`Encounter_ID`) REFERENCES `encounter` (`Encounter_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `encounter_staff_ibfk_2` FOREIGN KEY (`Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `encounter_vitals`
--
ALTER TABLE `encounter_vitals`
  ADD CONSTRAINT `encounter_vitals_ibfk_1` FOREIGN KEY (`Encounter_ID`) REFERENCES `encounter` (`Encounter_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `encounter_vitals_ibfk_2` FOREIGN KEY (`Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `facility`
--
ALTER TABLE `facility`
  ADD CONSTRAINT `facility_ibfk_1` FOREIGN KEY (`Speciality_ID`) REFERENCES `speciality` (`Speciality_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `file_storage`
--
ALTER TABLE `file_storage`
  ADD CONSTRAINT `Connect File_Storage to User_Details` FOREIGN KEY (`User_ID`) REFERENCES `user_details` (`User_ID`) ON DELETE SET NULL,
  ADD CONSTRAINT `file_storage_ibfk_1` FOREIGN KEY (`File_Type_ID`) REFERENCES `file_type` (`File_Type_ID`);

--
-- Constraints for table `first_responders`
--
ALTER TABLE `first_responders`
  ADD CONSTRAINT `fk_first_responder_staff` FOREIGN KEY (`Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_responder_type` FOREIGN KEY (`Responder_type_ID`) REFERENCES `first_responders_type` (`Responder_type_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `floor`
--
ALTER TABLE `floor`
  ADD CONSTRAINT `floor_ibfk_1` FOREIGN KEY (`Building_ID`) REFERENCES `building` (`Building_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `follow_up_test_chain`
--
ALTER TABLE `follow_up_test_chain`
  ADD CONSTRAINT `fk_futc_laborder` FOREIGN KEY (`Laboratory_order_ID`) REFERENCES `laboratory_order` (`Laboratory_order_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_futc_testinfo` FOREIGN KEY (`Laboratory_test_info_ID`) REFERENCES `laboratory_test_info` (`Laboratory_test_info_ID`) ON DELETE CASCADE ON UPDATE CASCADE;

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
  ADD CONSTRAINT `Connect Inventory to Facility` FOREIGN KEY (`Facility_ID`) REFERENCES `facility` (`Facility_ID`) ON DELETE CASCADE,
  ADD CONSTRAINT `Connect Inventory to Product` FOREIGN KEY (`Product_ID`) REFERENCES `product` (`Product_ID`);

--
-- Constraints for table `invoice`
--
ALTER TABLE `invoice`
  ADD CONSTRAINT `Connect Invoice to Billing_Details ` FOREIGN KEY (`Billing_ID`) REFERENCES `billing_details` (`Billing_ID`),
  ADD CONSTRAINT `Connect Invoice to Facility` FOREIGN KEY (`Facility_ID`) REFERENCES `facility` (`Facility_ID`),
  ADD CONSTRAINT `Connect Invoice to Invoice_Status` FOREIGN KEY (`Invoice_Status_ID`) REFERENCES `invoice_status` (`Invoice_Status_ID`),
  ADD CONSTRAINT `Connect Invoice to Staff_Master_Record` FOREIGN KEY (`Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`);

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
-- Constraints for table `laboratory_order`
--
ALTER TABLE `laboratory_order`
  ADD CONSTRAINT `fk_laborder_chain` FOREIGN KEY (`Test_chain_ID`) REFERENCES `follow_up_test_chain` (`Test_chain_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_laborder_testinfo` FOREIGN KEY (`Laboratory_test_info_ID`) REFERENCES `laboratory_test_info` (`Laboratory_test_info_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `laboratory_order_ibfk_1` FOREIGN KEY (`Order_ID`) REFERENCES `orders` (`Order_ID`);

--
-- Constraints for table `laboratory_test_info`
--
ALTER TABLE `laboratory_test_info`
  ADD CONSTRAINT `fk_labtest_staff` FOREIGN KEY (`Staff_id`) REFERENCES `staff_master_record` (`Staff_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `medication_order`
--
ALTER TABLE `medication_order`
  ADD CONSTRAINT `medication_order_ibfk_1` FOREIGN KEY (`Order_ID`) REFERENCES `orders` (`Order_ID`),
  ADD CONSTRAINT `medication_order_ibfk_2` FOREIGN KEY (`Pharmacy_ID`) REFERENCES `pharmacy` (`Pharmacy_ID`);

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
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`Priority`) REFERENCES `priority` (`Priority_Status_ID`),
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`Encounter_ID`) REFERENCES `encounter` (`Encounter_ID`);

--
-- Constraints for table `order_invoice`
--
ALTER TABLE `order_invoice`
  ADD CONSTRAINT `Connect Order_Invoice to Invoice_Item` FOREIGN KEY (`Invoice_Item_ID`) REFERENCES `invoice_item` (`Invoice_Item_ID`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_invoice_ibfk_1` FOREIGN KEY (`Order_ID`) REFERENCES `orders` (`Order_ID`) ON DELETE CASCADE;

--
-- Constraints for table `patient_allergies`
--
ALTER TABLE `patient_allergies`
  ADD CONSTRAINT `fk_patient_allergies_patient` FOREIGN KEY (`Patient_ID`) REFERENCES `patient_medical_record` (`Patient_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `patient_case_info`
--
ALTER TABLE `patient_case_info`
  ADD CONSTRAINT `fk_case_attending_staff` FOREIGN KEY (`Attending_staff_list_ID`) REFERENCES `attending_staff` (`Attending_Staff_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_case_symptom` FOREIGN KEY (`Symptom_ID`) REFERENCES `symptom_list` (`Symptom_ID`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `patient_handover`
--
ALTER TABLE `patient_handover`
  ADD CONSTRAINT `fk_handover_emergency_visit` FOREIGN KEY (`Emergency_Visit_ID`) REFERENCES `emergency_visit` (`Emergency_Visit_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_handover_from_staff` FOREIGN KEY (`Handover_From_Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_handover_to_staff` FOREIGN KEY (`Handover_To_Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`) ON UPDATE CASCADE;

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
-- Constraints for table `patient_transfer`
--
ALTER TABLE `patient_transfer`
  ADD CONSTRAINT `fk_transfer_admission` FOREIGN KEY (`Admission_ID`) REFERENCES `admission` (`Admission_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_transfer_from_bed` FOREIGN KEY (`From_Bed_ID`) REFERENCES `bed` (`Bed_ID`),
  ADD CONSTRAINT `fk_transfer_to_bed` FOREIGN KEY (`To_Bed_ID`) REFERENCES `bed` (`Bed_ID`);

--
-- Constraints for table `pharmacy`
--
ALTER TABLE `pharmacy`
  ADD CONSTRAINT `pharmacy_ibfk_1` FOREIGN KEY (`Prescription_ID`) REFERENCES `prescription` (`Prescription_ID`);

--
-- Constraints for table `phone_number`
--
ALTER TABLE `phone_number`
  ADD CONSTRAINT `fk_phonenumber_user` FOREIGN KEY (`User_ID`) REFERENCES `user_details` (`User_ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `prescription`
--
ALTER TABLE `prescription`
  ADD CONSTRAINT `prescription_ibfk_1` FOREIGN KEY (`Consuming_Time_ID`) REFERENCES `prescription_consumption_time` (`Consuming_Time_ID`);

--
-- Constraints for table `privacy_preference`
--
ALTER TABLE `privacy_preference`
  ADD CONSTRAINT `Connect Privacy_Preference to Privacy_Preference_Type` FOREIGN KEY (`Privacy_Preference_Type_ID`) REFERENCES `privacy_preference_type` (`Privacy_Preference_Type_ID`) ON DELETE CASCADE,
  ADD CONSTRAINT `Connect Privacy_Preference to User_Details` FOREIGN KEY (`User_ID`) REFERENCES `user_details` (`User_ID`) ON DELETE CASCADE;

--
-- Constraints for table `procedure_cancellation`
--
ALTER TABLE `procedure_cancellation`
  ADD CONSTRAINT `procedure_cancellation_ibfk_1` FOREIGN KEY (`Order_ID`) REFERENCES `procedure_order` (`Order_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `procedure_cancellation_ibfk_2` FOREIGN KEY (`Cancellation_Reason_ID`) REFERENCES `cancellation_reason` (`Cancellation_Reason_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `procedure_cancellation_ibfk_3` FOREIGN KEY (`Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `procedure_code`
--
ALTER TABLE `procedure_code`
  ADD CONSTRAINT `procedure_code_ibfk_1` FOREIGN KEY (`Coding_System_ID`) REFERENCES `coding_system` (`Coding_System_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `procedure_code_ibfk_2` FOREIGN KEY (`Procedure_Complexity_ID`) REFERENCES `procedure_complexity` (`Procedure_Complexity_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `procedure_equipment_items`
--
ALTER TABLE `procedure_equipment_items`
  ADD CONSTRAINT `procedure_equipment_items_ibfk_1` FOREIGN KEY (`Order_ID`) REFERENCES `procedure_order` (`Order_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `procedure_equipment_items_ibfk_2` FOREIGN KEY (`Inventory_ID`) REFERENCES `inventory` (`Inventory_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `procedure_order`
--
ALTER TABLE `procedure_order`
  ADD CONSTRAINT `procedure_order_ibfk_1` FOREIGN KEY (`Procedure_Code_ID`) REFERENCES `procedure_code` (`Procedure_Code_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `procedure_order_ibfk_2` FOREIGN KEY (`Room_ID`) REFERENCES `room` (`Room_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `procedure_order_ibfk_3` FOREIGN KEY (`Procedure_Status_ID`) REFERENCES `procedure_status` (`Procedure_Status_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `procedure_order_ibfk_4` FOREIGN KEY (`Anaesthesia_Type_ID`) REFERENCES `anaesthesia_type` (`Anaesthesia_Type_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `procedure_staff`
--
ALTER TABLE `procedure_staff`
  ADD CONSTRAINT `procedure_staff_ibfk_1` FOREIGN KEY (`Order_ID`) REFERENCES `procedure_order` (`Order_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `procedure_staff_ibfk_2` FOREIGN KEY (`Procedure_Staff_Role_ID`) REFERENCES `procedure_staff_role` (`Procedure_Staff_Role_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `procedure_staff_ibfk_3` FOREIGN KEY (`Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`) ON UPDATE CASCADE;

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
-- Constraints for table `record_update_history`
--
ALTER TABLE `record_update_history`
  ADD CONSTRAINT `fk_ruh_patient` FOREIGN KEY (`Patient_ID`) REFERENCES `patient_medical_record` (`Patient_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `room`
--
ALTER TABLE `room`
  ADD CONSTRAINT `room_ibfk_1` FOREIGN KEY (`Room_Type_ID`) REFERENCES `room_type` (`Room_Type_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `room_ibfk_2` FOREIGN KEY (`Department_ID`) REFERENCES `department` (`Department_ID`),
  ADD CONSTRAINT `room_ibfk_3` FOREIGN KEY (`Floor_ID`) REFERENCES `floor` (`Floor_ID`),
  ADD CONSTRAINT `room_ibfk_4` FOREIGN KEY (`Ward_ID`) REFERENCES `ward` (`Ward_ID`);

--
-- Constraints for table `staff_availability`
--
ALTER TABLE `staff_availability`
  ADD CONSTRAINT `staff_availability_ibfk_1` FOREIGN KEY (`Department_ID`) REFERENCES `department` (`Department_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `staff_availability_ibfk_2` FOREIGN KEY (`Availability_Type_ID`) REFERENCES `availability_type` (`Availability_Type_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `staff_availability_ibfk_3` FOREIGN KEY (`Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`) ON UPDATE CASCADE;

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
-- Constraints for table `ward`
--
ALTER TABLE `ward`
  ADD CONSTRAINT `ward_ibfk_2` FOREIGN KEY (`Ward_Type_ID`) REFERENCES `ward_type` (`Ward_Type_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `weight_history`
--
ALTER TABLE `weight_history`
  ADD CONSTRAINT `fk_wh_patient` FOREIGN KEY (`Patient_ID`) REFERENCES `patient_medical_record` (`Patient_ID`) ON UPDATE CASCADE;
SET FOREIGN_KEY_CHECKS=1;
COMMIT;


-- Hospital database merge patch for database_with_data (4).sql only.
-- Embedded in the standalone merged export.
-- No database name or DROP statements; no Git operations.
-- Derived from the four exports on Merged-sql-edits, reviewed 2026-12-06.
-- Existing source rows and identifiers are retained unless explicitly updated below.
SET FOREIGN_KEY_CHECKS = 1;

-- Restore original product descriptions from the three matching older exports.
-- Retain the latest TEXT types and existing Product_ID values.
UPDATE `product` SET `Product_Name`='Sterile syringes 10ml', `Product_Details`='Single-use syringes', `Storage_Conditions`='Dry storage' WHERE `Product_ID`='95678731-875a-5918-a593-182ae0c2a8a9';
UPDATE `product` SET `Product_Name`='Nitrile examination gloves', `Product_Details`='Powder-free examination gloves', `Storage_Conditions`='Dry storage' WHERE `Product_ID`='548cc4ea-664d-5b34-bd86-92998385554c';
UPDATE `product` SET `Product_Name`='Blood collection tubes', `Product_Details`='Venous specimen collection tubes', `Storage_Conditions`='Dry storage' WHERE `Product_ID`='ad2d3614-1972-52b5-a02f-a229913fee81';
UPDATE `product` SET `Product_Name`='Laparoscopic Trocar Kit 12mm', `Product_Details`='Single-use sterile surgical trocar set', `Storage_Conditions`='Store dry at 15-25C' WHERE `Product_ID`='abababab-abab-4bab-8bab-ababababab21';
UPDATE `product` SET `Product_Name`='Aspirin 75mg Dispersible Tablets (28 pack)', `Product_Details`='Antiplatelet therapy for cardiovascular prophylaxis', `Storage_Conditions`='Store below 25C in dry place' WHERE `Product_ID`='abababab-abab-4bab-8bab-ababababab22';
UPDATE `product` SET `Product_Name`='ECG electrodes', `Product_Details`='Disposable monitoring electrodes', `Storage_Conditions`='Dry storage' WHERE `Product_ID`='8553c700-caf5-55e6-9773-d12288194c93';
UPDATE `product` SET `Product_Name`='Sterile gauze pack', `Product_Details`='Single-use dressing pack', `Storage_Conditions`='Dry storage' WHERE `Product_ID`='c07be0e6-43de-572a-9a27-d232e8fad20f';
UPDATE `product` SET `Product_Name`='Saline 0.9% 500ml', `Product_Details`='Sterile infusion solution', `Storage_Conditions`='Store at ambient temperature' WHERE `Product_ID`='34a4c340-832e-575d-9999-eeaafae9e0d7';

-- All nine file_storage rows are PDFs in all three older exports.
-- Preserve the latest normalized file_type table and its existing key.
UPDATE `file_type` SET `File_Type`='.pdf' WHERE `File_Type_ID`='00000000-0000-0000-0000-000000000000' AND `File_Type`='.txt';

-- Restore ward-to-floor relationship and the two original floor assignments.
-- Room floor values agree with these assignments. Do not add redundant
-- UNIQUE(Ward_ID, Floor_ID): Ward_ID is already the primary key.
ALTER TABLE `ward` ADD COLUMN `Floor_ID` uuid DEFAULT NULL AFTER `Ward_Name`;
UPDATE `ward` SET `Floor_ID`='11111111-1111-4111-8111-111111111302' WHERE `Ward_ID`='11111111-1111-4111-8111-111111111601';
UPDATE `ward` SET `Floor_ID`='11111111-1111-4111-8111-111111111303' WHERE `Ward_ID`='11111111-1111-4111-8111-111111111602';
ALTER TABLE `ward`
    MODIFY `Floor_ID` uuid NOT NULL,
    ADD KEY `Floor_ID` (`Floor_ID`),
    ADD CONSTRAINT `ward_ibfk_1` FOREIGN KEY (`Floor_ID`) REFERENCES `floor` (`Floor_ID`) ON UPDATE CASCADE;

-- Restore additional foreign keys/indexes from hospital (1).sql.
ALTER TABLE `diagnosis`
    ADD KEY `fk_diagnosis_patient` (`Patient_ID`),
    ADD KEY `fk_diagnosis_staff` (`Staff_ID`),
    ADD KEY `fk_diagnosis_code` (`Diagnosis_Code_ID`),
    ADD CONSTRAINT `fk_diagnosis_patient` FOREIGN KEY (`Patient_ID`) REFERENCES `patient_medical_record` (`Patient_ID`),
    ADD CONSTRAINT `fk_diagnosis_staff` FOREIGN KEY (`Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`),
    ADD CONSTRAINT `fk_diagnosis_code` FOREIGN KEY (`Diagnosis_Code_ID`) REFERENCES `diagnosis_code` (`Diagnosis_Code_ID`);
ALTER TABLE `diagnosis_procedures`
    ADD KEY `fk_dp_staff` (`Staff_ID`),
    ADD CONSTRAINT `fk_dp_staff` FOREIGN KEY (`Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`);
ALTER TABLE `medication_order`
    ADD KEY `fk_mo_product` (`Product_ID`),
    ADD KEY `fk_mo_staff` (`Staff_ID`),
    ADD KEY `fk_mo_document` (`Document_ID`),
    ADD CONSTRAINT `fk_mo_product` FOREIGN KEY (`Product_ID`) REFERENCES `product` (`Product_ID`),
    ADD CONSTRAINT `fk_mo_staff` FOREIGN KEY (`Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`),
    ADD CONSTRAINT `fk_mo_document` FOREIGN KEY (`Document_ID`) REFERENCES `documents` (`Document_ID`);
ALTER TABLE `orders`
    ADD KEY `fk_orders_consent` (`Consent_ID`),
    ADD KEY `fk_orders_staff` (`Staff_ID`),
    ADD CONSTRAINT `fk_orders_consent` FOREIGN KEY (`Consent_ID`) REFERENCES `consent` (`Consent_ID`),
    ADD CONSTRAINT `fk_orders_staff` FOREIGN KEY (`Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`);
ALTER TABLE `pharmacy`
    ADD KEY `fk_pharmacy_document` (`Document_ID`),
    ADD CONSTRAINT `fk_pharmacy_document` FOREIGN KEY (`Document_ID`) REFERENCES `documents` (`Document_ID`);

-- Restore additional foreign keys/indexes from merged_db (1).sql.
ALTER TABLE `laboratory_order`
    ADD KEY `fk_laborder_department` (`Department_ID`),
    ADD CONSTRAINT `fk_laborder_department` FOREIGN KEY (`Department_ID`) REFERENCES `department` (`Department_ID`) ON UPDATE CASCADE;
ALTER TABLE `staff_master_record`
    ADD KEY `fk_staff_department` (`Department_ID`),
    ADD CONSTRAINT `fk_staff_department` FOREIGN KEY (`Department_ID`) REFERENCES `department` (`Department_ID`) ON UPDATE CASCADE;
ALTER TABLE `patient_medical_record`
    ADD KEY `fk_pmr_prescription` (`Prescription_ID`),
    ADD CONSTRAINT `fk_pmr_prescription` FOREIGN KEY (`Prescription_ID`) REFERENCES `prescription` (`Prescription_ID`) ON DELETE SET NULL ON UPDATE CASCADE;

-- Restore procedure_order subtype relationship from external.sql.
-- Order_ID is already the primary key, so no separate index is required.
ALTER TABLE `procedure_order`
    ADD CONSTRAINT `procedure_order_ibfk_5` FOREIGN KEY (`Order_ID`) REFERENCES `orders` (`Order_ID`) ON UPDATE CASCADE;

-- Reconstructed CHECK constraints, not present in any source export.
-- These four rules agree with the existing dummy rows and earlier requested checks.
ALTER TABLE `consent`
    ADD CONSTRAINT `CHK_Consent_Withdrawal_DateTime`
    CHECK (`Consent_Withdrawal_DateTime` IS NULL OR `Consent_Withdrawal_DateTime` > `Consent_DateTime`);
ALTER TABLE `file_storage`
    ADD CONSTRAINT `CHK_File_Storage_Update_DateTime`
    CHECK (`Update_DateTime` IS NULL OR `Update_DateTime` >= `Created_At_DateTime`);
ALTER TABLE `card_details`
    ADD CONSTRAINT `CHK_Card_Last_4_Digits` CHECK (`Last_4_Digits` REGEXP '^[0-9]{4}$'),
    ADD CONSTRAINT `CHK_Card_Sort_Code` CHECK (`Sort_Code` REGEXP '^[0-9]{6}$');

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
