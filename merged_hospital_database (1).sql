-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 04, 2026 at 06:13 PM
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
-- Database: `merged hospital database`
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
('77777777-7777-4777-8777-777777777001', '11111111-1111-4111-8111-111111111913', NULL, '09b85c0a-ee5a-11f1-967a-5811223facac', '2026-12-03 16:08:54', NULL);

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
('22222222-2222-4222-8222-222222222601', '99999999-9999-4999-8999-999999999401', '88888888-8888-4888-8888-888888888001', '22222222-2222-4222-8222-222222222101', NULL, '2026-12-04 09:30:00', '2026-12-04 10:00:00', '22222222-2222-4222-8222-222222222201', 'Exertional chest pain referred by GP', '22222222-2222-4222-8222-222222222303', '22222222-2222-4222-8222-222222222402', '2026-12-04 16:08:53', '2026-12-04 16:08:53'),
('22222222-2222-4222-8222-222222222602', '99999999-9999-4999-8999-999999999401', '88888888-8888-4888-8888-888888888001', '22222222-2222-4222-8222-222222222101', NULL, '2026-12-04 11:00:00', '2026-12-04 11:30:00', '22222222-2222-4222-8222-222222222202', 'Post-angiogram ECG follow-up', '22222222-2222-4222-8222-222222222301', '22222222-2222-4222-8222-222222222401', '2026-12-04 16:08:53', '2026-12-04 16:08:53'),
('22222222-2222-4222-8222-222222222603', '99999999-9999-4999-8999-999999999402', '88888888-8888-4888-8888-888888888001', '22222222-2222-4222-8222-222222222101', NULL, '2026-12-07 14:00:00', '2026-12-07 14:30:00', '22222222-2222-4222-8222-222222222201', 'Pre-operative cardiac clearance', '22222222-2222-4222-8222-222222222304', '22222222-2222-4222-8222-222222222401', '2026-12-04 16:08:53', '2026-12-04 16:08:54');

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
('22222222-2222-4222-8222-222222222303', 'Completed');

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

-- --------------------------------------------------------

--
-- Table structure for table `attending_staff_date_time`
--

CREATE TABLE `attending_staff_date_time` (
  `Attending_Staff_ID` uuid NOT NULL,
  `Attending_DateTime` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
('f1f1f1f1-f1f1-4f1f-8f1f-f1f1f1f1f131', 'f1f1f1f1-f1f1-4f1f-8f1f-f1f1f1f1f121', 'Diagnosis_Notes', 'Initial chest pain assessment', 'Working diagnosis of stable angina pending angiogram');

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
('f1f1f1f1-f1f1-4f1f-8f1f-f1f1f1f1f121', 'f1f1f1f1-f1f1-4f1f-8f1f-f1f1f1f1f111', 'encounter_diagnosis', '33333333-3333-4333-8333-333333333701');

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
('f1f1f1f1-f1f1-4f1f-8f1f-f1f1f1f1f111', '99999999-9999-4999-8999-999999999203', 'f1f1f1f1-f1f1-4f1f-8f1f-f1f1f1f1f101', '2026-12-04 16:08:56');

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
('11111111-1111-4111-8111-111111111911', 'Bed A', '11111111-1111-4111-8111-111111111801', '11111111-1111-4111-8111-111111111903'),
('11111111-1111-4111-8111-111111111912', 'Bed B', '11111111-1111-4111-8111-111111111801', '11111111-1111-4111-8111-111111111902'),
('11111111-1111-4111-8111-111111111913', 'Bed A', '11111111-1111-4111-8111-111111111802', '11111111-1111-4111-8111-111111111901');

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
('22222222-2222-4222-8222-222222222811', '22222222-2222-4222-8222-222222222603', '88888888-8888-4888-8888-888888888001', '22222222-2222-4222-8222-222222222801', '2026-12-04 16:08:54', 'Patient requested next-week slot');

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
('22222222-2222-4222-8222-222222222711', '22222222-2222-4222-8222-222222222601', NULL, '22222222-2222-4222-8222-222222222702', '2026-12-04 09:18:00');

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
('33333333-3333-4333-8333-333333333501', '33333333-3333-4333-8333-333333333201', '09bcdd8a-ee5a-11f1-967a-5811223facac', '88888888-8888-4888-8888-888888888001', '2026-12-04 16:08:54', '2026-12-04 16:08:54');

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
('09bcafab-ee5a-11f1-967a-5811223facac', 'Patient responding well to treatment.', '2026-12-02 14:09:50'),
('09bcdd8a-ee5a-11f1-967a-5811223facac', 'Patient requires further clinical assessment.', '2026-12-02 14:09:50'),
('09bcdece-ee5a-11f1-967a-5811223facac', 'Patient condition stable following treatment.', '2026-12-02 14:09:50');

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
('c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c101', '99999999-9999-4999-8999-999999999401', 'c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c001', '2026-12-04 09:20:00', NULL),
('c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c102', '99999999-9999-4999-8999-999999999402', 'c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c001', '2026-12-03 16:56:16', NULL);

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
('c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c001', 'Treatment Consent', 'Patient consent for clinical investigations, procedures and medication');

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
('66666666-6666-4666-8666-666666666001', '99999999-9999-4999-8999-999999999401', 'I20.9 - Angina pectoris, unspecified (exertional chest pain)', '88888888-8888-4888-8888-888888888001', 1, NULL),
('66666666-6666-4666-8666-666666666002', '99999999-9999-4999-8999-999999999402', 'K35.8 - Acute appendicitis, unspecified', '88888888-8888-4888-8888-888888888002', 1, NULL);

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

-- --------------------------------------------------------

--
-- Table structure for table `emergency_contact_number`
--

CREATE TABLE `emergency_contact_number` (
  `Emergency_Contact_ID` uuid NOT NULL,
  `Patient_ID` uuid NOT NULL,
  `Phone_Number_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `emergency_staff`
--

CREATE TABLE `emergency_staff` (
  `Emergency_Staff_ID` uuid NOT NULL DEFAULT uuid(),
  `Emergency_Visit_ID` uuid NOT NULL,
  `First_Responder_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
('33333333-3333-4333-8333-333333333201', '99999999-9999-4999-8999-999999999401', '22222222-2222-4222-8222-222222222601', '22222222-2222-4222-8222-222222222101', NULL, NULL, '33333333-3333-4333-8333-333333333102', '33333333-3333-4333-8333-333333333001', 'Evaluation of intermittent exertional chest pain', '2026-12-04 09:32:00', '2026-12-04 09:58:00', '2026-12-04 16:08:54', '2026-12-04 16:08:54'),
('33333333-3333-4333-8333-333333333202', '99999999-9999-4999-8999-999999999402', NULL, NULL, '11111111-1111-4111-8111-111111111403', '77777777-7777-4777-8777-777777777001', '33333333-3333-4333-8333-333333333101', '33333333-3333-4333-8333-333333333002', 'Acute right iliac fossa abdominal pain', '2026-12-03 16:08:54', NULL, '2026-12-04 16:08:54', '2026-12-04 16:08:54');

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
('33333333-3333-4333-8333-333333333701', '33333333-3333-4333-8333-333333333201', '66666666-6666-4666-8666-666666666001', 'Working diagnosis of stable angina pending angiogram', '2026-12-04 16:08:55', '2026-12-04 16:08:55'),
('33333333-3333-4333-8333-333333333702', '33333333-3333-4333-8333-333333333202', '66666666-6666-4666-8666-666666666002', 'Confirmed acute appendicitis; scheduled for emergency appendicectomy', '2026-12-04 16:08:55', '2026-12-04 16:08:55');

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
('33333333-3333-4333-8333-333333333611', '33333333-3333-4333-8333-333333333201', '33333333-3333-4333-8333-333333333601', 'Avoid heavy exertion until stress ECG and coronary angiogram review.', '88888888-8888-4888-8888-888888888001', '2026-12-04 16:08:54');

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
('33333333-3333-4333-8333-333333333301', '33333333-3333-4333-8333-333333333201', '88888888-8888-4888-8888-888888888001'),
('33333333-3333-4333-8333-333333333302', '33333333-3333-4333-8333-333333333202', '88888888-8888-4888-8888-888888888002');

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
('33333333-3333-4333-8333-333333333401', '33333333-3333-4333-8333-333333333201', 78, 134, 84, 36.8, 72.40, 168.50, 98, 16, '88888888-8888-4888-8888-888888888001', '2026-12-04 16:08:54'),
('33333333-3333-4333-8333-333333333402', '33333333-3333-4333-8333-333333333202', 104, 118, 76, 38.3, 81.00, 179.00, 97, 20, '88888888-8888-4888-8888-888888888002', '2026-12-04 16:08:54');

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
  `File_Type` varchar(10) NOT NULL,
  `File_Size` bigint(10) UNSIGNED NOT NULL,
  `Storage_Key` text NOT NULL,
  `Created_At_DateTime` datetime NOT NULL DEFAULT current_timestamp(),
  `Update_DateTime` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `first_responders`
--

CREATE TABLE `first_responders` (
  `First_Responder_ID` uuid NOT NULL DEFAULT uuid(),
  `Staff_ID` uuid NOT NULL,
  `Responder_type_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
('cdcdcdcd-cdcd-4cdc-8cdc-cdcdcdcdcd11', 'cdcdcdcd-cdcd-4cdc-8cdc-cdcdcdcdcd01', 'cdcdcdcd-cdcd-4cdc-8cdc-cdcdcdcdcd21');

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

--
-- Dumping data for table `inventory`
--

INSERT INTO `inventory` (`Inventory_ID`, `Facility_ID`, `Product_ID`, `Item_Quantity`, `Exporation_Date`) VALUES
('abababab-abab-4bab-8bab-ababababab01', '11111111-1111-4111-8111-111111111101', 'abababab-abab-4bab-8bab-ababababab21', 45, '2028-06-30');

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
('efefefef-efef-4efe-8efe-efefefefef21', '88888888-8888-4888-8888-888888888001', 'efefefef-efef-4efe-8efe-efefefefef01', '11111111-1111-4111-8111-111111111101', 'efefefef-efef-4efe-8efe-efefefefef11', 'Cardiology Consultation & ECG');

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

--
-- Dumping data for table `invoice_status`
--

INSERT INTO `invoice_status` (`Invoice_Status_ID`, `Invoice_Status`) VALUES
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
('cdcdcdcd-cdcd-4cdc-8cdc-cdcdcdcdcd21', '55555555-5555-4555-8555-555555555001', '11111111-1111-4111-8111-111111111401', 'cdcdcdcd-cdcd-4cdc-8cdc-cdcdcdcdcd11', 'cdcdcdcd-cdcd-4cdc-8cdc-cdcdcdcdcd01', 1, NULL);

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
('cdcdcdcd-cdcd-4cdc-8cdc-cdcdcdcdcd01', '14', 'Cardiac Biomarkers', 'Venous blood sample', 'TROP-HS', 'ng/L', 14, 'Normal', 'Verified', '88888888-8888-4888-8888-888888888001', 1, NULL);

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
('74747474-7474-4747-8747-747474747001', 'abababab-abab-4bab-8bab-ababababab22', '55555555-5555-4555-8555-555555555003', '88888888-8888-4888-8888-888888888001', NULL, 'Aspirin 75mg', '2026-12-04 09:55:00', '73737373-7373-4737-8737-737373737001', '2027-06-04 00:00:00', 'Dispensed', 'Dissolve one 75mg tablet in water each morning after food', 28, 28, 2);

-- --------------------------------------------------------

--
-- Table structure for table `message`
--

CREATE TABLE `message` (
  `Message_ID` uuid NOT NULL,
  `Message_contents` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `middlename`
--

CREATE TABLE `middlename` (
  `MiddleName_ID` uuid NOT NULL,
  `User_ID` uuid NOT NULL,
  `MiddleName` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `next_of_kin_info`
--

CREATE TABLE `next_of_kin_info` (
  `Next_Of_Kin_ID` uuid NOT NULL,
  `Phone_Number_ID` uuid NOT NULL,
  `Last_Name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
('55555555-5555-4555-8555-555555555001', '70707070-7070-4707-8707-707070707001', 'c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c102', '33333333-3333-4333-8333-333333333202', '88888888-8888-4888-8888-888888888002', '2026-12-03 16:59:31', 'Prep patient for emergency laparoscopic appendicectomy in OT-01', '2026-12-04 16:59:31', NULL),
('55555555-5555-4555-8555-555555555002', '70707070-7070-4707-8707-707070707002', 'c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c101', '33333333-3333-4333-8333-333333333201', '88888888-8888-4888-8888-888888888001', '2026-12-04 09:50:00', 'Schedule elective coronary angioplasty and troponin follow-up', '2026-12-04 16:59:31', NULL),
('55555555-5555-4555-8555-555555555003', '70707070-7070-4707-8707-707070707002', 'c1c1c1c1-c1c1-4c1c-8c1c-c1c1c1c1c101', '33333333-3333-4333-8333-333333333201', '88888888-8888-4888-8888-888888888001', '2026-12-04 09:55:00', 'Dispense anti-anginal GTN spray and aspirin from outpatient pharmacy', '2026-12-04 16:59:31', NULL);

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
-- Table structure for table `patient_allergies`
--

CREATE TABLE `patient_allergies` (
  `Allergy_ID` uuid NOT NULL DEFAULT uuid(),
  `Patient_ID` uuid NOT NULL,
  `Allergy_Note` text DEFAULT NULL,
  `Allergen_Name` varchar(150) NOT NULL,
  `Allergy_Type` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
('99999999-9999-4999-8999-999999999401', 'NHS-CAM-100421', '99999999-9999-4999-8999-999999999201', NULL, NULL, '99999999-9999-4999-8999-999999999301', NULL, NULL, NULL, '24 Mill Road, Cambridge CB1 2AD', 168.500, 1, NULL),
('99999999-9999-4999-8999-999999999402', 'NHS-CAM-100422', '99999999-9999-4999-8999-999999999202', NULL, NULL, '99999999-9999-4999-8999-999999999302', NULL, NULL, NULL, '18 Trumpington Street, Cambridge CB2 1QA', 179.000, 1, NULL);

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
('77777777-7777-4777-8777-777777777101', '77777777-7777-4777-8777-777777777001', '11111111-1111-4111-8111-111111111911', '11111111-1111-4111-8111-111111111913', 'Transferred from Cardiac Care to Surgical Recovery post-op', '2026-12-04 16:08:54');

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
('73737373-7373-4737-8737-737373737001', NULL, '72727272-7272-4727-8727-727272727001', 'Outpatient Concourse, Addenbrooke\'s, Cambridge', 'pharmacy.addenbrookes@example.nhs.uk', '+44 1223 245400');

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
('99999999-9999-4999-8999-999999999101', '99999999-9999-4999-8999-999999999201', '+44 7700 900111'),
('99999999-9999-4999-8999-999999999102', '99999999-9999-4999-8999-999999999202', '+44 7700 900222'),
('99999999-9999-4999-8999-999999999103', '99999999-9999-4999-8999-999999999203', '+44 7700 900333'),
('99999999-9999-4999-8999-999999999104', '99999999-9999-4999-8999-999999999204', '+44 7700 900444');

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
('72727272-7272-4727-8727-727272727001', '71717171-7171-4717-8717-717171717001', 'Aspirin Dispersible', '75mg', 1),
('72727272-7272-4727-8727-727272727002', '71717171-7171-4717-8717-717171717002', 'Glyceryl Trinitrate (GTN) Spray', '400mcg', 2);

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

-- --------------------------------------------------------

--
-- Table structure for table `privacy_preference_type`
--

CREATE TABLE `privacy_preference_type` (
  `Privacy_Preference_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `Privacy_Preference_Type` varchar(25) NOT NULL,
  `Preference Description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
('44444444-4444-4444-8444-444444444901', '55555555-5555-4555-8555-555555555002', '22222222-2222-4222-8222-222222222802', '88888888-8888-4888-8888-888888888001', '2026-12-04 16:08:55');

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
('44444444-4444-4444-8444-444444444801', '55555555-5555-4555-8555-555555555001', 'abababab-abab-4bab-8bab-ababababab01', 2);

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
('55555555-5555-4555-8555-555555555001', '44444444-4444-4444-8444-444444444202', '11111111-1111-4111-8111-111111111803', '44444444-4444-4444-8444-444444444302', '44444444-4444-4444-8444-444444444501', '2026-12-04 08:00:00', '2026-12-04 09:15:00', '2026-12-04 08:05:00', '2026-12-04 09:08:00', NULL),
('55555555-5555-4555-8555-555555555002', '44444444-4444-4444-8444-444444444201', '11111111-1111-4111-8111-111111111803', '44444444-4444-4444-8444-444444444303', '44444444-4444-4444-8444-444444444502', '2026-12-06 10:00:00', '2026-12-06 11:30:00', NULL, NULL, NULL);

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
('44444444-4444-4444-8444-444444444701', '55555555-5555-4555-8555-555555555001', '88888888-8888-4888-8888-888888888002', '44444444-4444-4444-8444-444444444601');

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

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`Product_ID`, `Storage_Type_ID`, `Product_Name`, `Product_Details`, `Storage_Conditions`) VALUES
('abababab-abab-4bab-8bab-ababababab21', 'abababab-abab-4bab-8bab-ababababab11', 'Laparoscopic Trocar Kit 12mm', 'Single-use sterile surgical trocar set', 'Store dry at 15-25C'),
('abababab-abab-4bab-8bab-ababababab22', 'abababab-abab-4bab-8bab-ababababab11', 'Aspirin 75mg Dispersible Tablets (28 pack)', 'Antiplatelet therapy for cardiovascular prophylaxis', 'Store below 25C in dry place');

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
('22222222-2222-4222-8222-222222222511', '88888888-8888-4888-8888-888888888001', '11111111-1111-4111-8111-111111111401', '22222222-2222-4222-8222-222222222501', 'Friday', '09:00:00', '13:00:00', '2026-12-04 16:08:53', '2026-12-04 16:08:53');

-- --------------------------------------------------------

--
-- Table structure for table `staff_case_history`
--

CREATE TABLE `staff_case_history` (
  `Staff_ID` uuid NOT NULL,
  `Case_Id` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
('88888888-8888-4888-8888-888888888001', '99999999-9999-4999-8999-999999999203', '11111111-1111-4111-8111-111111111401', '88888888-8888-4888-8888-888888888901', 'Consultant Cardiologist', 204, 1, NULL),
('88888888-8888-4888-8888-888888888002', '99999999-9999-4999-8999-999999999204', '11111111-1111-4111-8111-111111111402', '88888888-8888-4888-8888-888888888902', 'Consultant Surgeon', 112, 1, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `staff_sensitive_info`
--

CREATE TABLE `staff_sensitive_info` (
  `Staff_ID` uuid NOT NULL,
  `Address` varchar(255) NOT NULL,
  `Password_Hash` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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

-- --------------------------------------------------------

--
-- Table structure for table `supplier_product`
--

CREATE TABLE `supplier_product` (
  `Supplier_Product_ID` uuid NOT NULL DEFAULT uuid(),
  `Supplier_ID` uuid NOT NULL,
  `Product_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `symptom_list`
--

CREATE TABLE `symptom_list` (
  `Symptom_ID` uuid NOT NULL,
  `Symptom_Description` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
('99999999-9999-4999-8999-999999999301', '99999999-9999-4999-8999-999999999201', '99999999-9999-4999-8999-999999999101', 'eleanor.whitaker@example.co.uk'),
('99999999-9999-4999-8999-999999999302', '99999999-9999-4999-8999-999999999202', '99999999-9999-4999-8999-999999999102', 'marcus.vance@example.co.uk');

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
('99999999-9999-4999-8999-999999999201', 'Eleanor', NULL, 'Whitaker', '99999999-9999-4999-8999-999999999001', '1978-04-12', '99999999-9999-4999-8999-999999999101'),
('99999999-9999-4999-8999-999999999202', 'Marcus', NULL, 'Vance', '99999999-9999-4999-8999-999999999002', '1965-11-03', '99999999-9999-4999-8999-999999999102'),
('99999999-9999-4999-8999-999999999203', 'Hannah', NULL, 'Sterling', '99999999-9999-4999-8999-999999999001', '1982-08-19', '99999999-9999-4999-8999-999999999103'),
('99999999-9999-4999-8999-999999999204', 'David', NULL, 'Okafor', '99999999-9999-4999-8999-999999999002', '1985-02-27', '99999999-9999-4999-8999-999999999104');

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
  `Floor_ID` uuid NOT NULL,
  `Wing_Section` varchar(100) NOT NULL,
  `Ward_Type_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ward`
--

INSERT INTO `ward` (`Ward_ID`, `Ward_Name`, `Floor_ID`, `Wing_Section`, `Ward_Type_ID`) VALUES
('11111111-1111-4111-8111-111111111601', 'Ward K3 - Cardiology', '11111111-1111-4111-8111-111111111302', 'North Wing', '11111111-1111-4111-8111-111111111501'),
('11111111-1111-4111-8111-111111111602', 'Ward S1 - Surgical', '11111111-1111-4111-8111-111111111303', 'East Wing', '11111111-1111-4111-8111-111111111502');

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
  ADD UNIQUE KEY `Appointment_Status` (`Appointment_Status`);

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
-- Indexes for table `attending_staff_date_time`
--
ALTER TABLE `attending_staff_date_time`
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
  ADD KEY `User_ID` (`User_ID`);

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
  ADD KEY `Priority` (`Priority`);

--
-- Indexes for table `order_invoice`
--
ALTER TABLE `order_invoice`
  ADD KEY `Invoice_Item_ID` (`Invoice_Item_ID`,`Order_ID`);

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
  ADD UNIQUE KEY `unique_ward_floor` (`Ward_ID`,`Floor_ID`),
  ADD KEY `Floor_ID` (`Floor_ID`),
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
-- Constraints for table `attending_staff_date_time`
--
ALTER TABLE `attending_staff_date_time`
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
  ADD CONSTRAINT `encounter_diagnosis_ibfk_1` FOREIGN KEY (`Encounter_ID`) REFERENCES `encounter` (`Encounter_ID`) ON UPDATE CASCADE;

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
  ADD CONSTRAINT `Connect File_Storage to User_Details` FOREIGN KEY (`User_ID`) REFERENCES `user_details` (`User_ID`) ON DELETE SET NULL;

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
  ADD CONSTRAINT `fk_laborder_testinfo` FOREIGN KEY (`Laboratory_test_info_ID`) REFERENCES `laboratory_test_info` (`Laboratory_test_info_ID`) ON UPDATE CASCADE;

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
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`Priority`) REFERENCES `priority` (`Priority_Status_ID`);

--
-- Constraints for table `order_invoice`
--
ALTER TABLE `order_invoice`
  ADD CONSTRAINT `Connect Order_Invoice to Invoice_Item` FOREIGN KEY (`Invoice_Item_ID`) REFERENCES `invoice_item` (`Invoice_Item_ID`) ON DELETE CASCADE;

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
  ADD CONSTRAINT `ward_ibfk_1` FOREIGN KEY (`Floor_ID`) REFERENCES `floor` (`Floor_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `ward_ibfk_2` FOREIGN KEY (`Ward_Type_ID`) REFERENCES `ward_type` (`Ward_Type_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `weight_history`
--
ALTER TABLE `weight_history`
  ADD CONSTRAINT `fk_wh_patient` FOREIGN KEY (`Patient_ID`) REFERENCES `patient_medical_record` (`Patient_ID`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
