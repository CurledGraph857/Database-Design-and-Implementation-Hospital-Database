-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 02, 2026 at 03:53 PM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.5.13

SET FOREIGN_KEY_CHECKS=0;
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `hospital-database-ddi`
--

-- --------------------------------------------------------

--
-- Table structure for table `anaesthesia_type`
--

CREATE TABLE `anaesthesia_type` (
  `Anaesthesia_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `Anaesthesia_Type` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ;

-- --------------------------------------------------------

--
-- Table structure for table `appointment_priority`
--

CREATE TABLE `appointment_priority` (
  `Appointment_Priority_ID` uuid NOT NULL DEFAULT uuid(),
  `Appointment_Priority` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `appointment_status`
--

CREATE TABLE `appointment_status` (
  `Appointment_Status_ID` uuid NOT NULL DEFAULT uuid(),
  `Appointment_Status` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `appointment_type`
--

CREATE TABLE `appointment_type` (
  `Appointment_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `Appointment_Type` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `availability_type`
--

CREATE TABLE `availability_type` (
  `Availability_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `Availability_Type` varchar(50) NOT NULL,
  `Type_Description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bed`
--

CREATE TABLE `bed` (
  `Bed_ID` uuid NOT NULL DEFAULT uuid(),
  `Bed_Number` varchar(20) NOT NULL,
  `Room_ID` uuid NOT NULL,
  `Bed_Availability_Status` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bed_availability_status`
--

CREATE TABLE `bed_availability_status` (
  `Bed_Availability_Status_ID` uuid NOT NULL DEFAULT uuid(),
  `Availability_Status` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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

-- --------------------------------------------------------

--
-- Table structure for table `check_in_type`
--

CREATE TABLE `check_in_type` (
  `Check_In_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `Check_In_Type` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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

-- --------------------------------------------------------

--
-- Table structure for table `clinic_type`
--

CREATE TABLE `clinic_type` (
  `Clinic_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `Clinic_Type` varchar(100) NOT NULL,
  `Clinic_Type_Description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `coding_system`
--

CREATE TABLE `coding_system` (
  `Coding_System_ID` uuid NOT NULL DEFAULT uuid(),
  `Coding_System_Name` varchar(50) NOT NULL,
  `Version` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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

-- --------------------------------------------------------

--
-- Table structure for table `department_building`
--

CREATE TABLE `department_building` (
  `Department_ID` uuid NOT NULL,
  `Building_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
-- Table structure for table `diagnosis_code`
--

CREATE TABLE `diagnosis_code` (
  `Diagnosis_Code_ID` uuid NOT NULL DEFAULT uuid(),
  `Diagnosis_Code` varchar(20) NOT NULL,
  `Coding_System_ID` uuid NOT NULL,
  `Diagnosis_Name` varchar(150) NOT NULL,
  `Diagnosis_Description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ;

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

-- --------------------------------------------------------

--
-- Table structure for table `encounter_staff`
--

CREATE TABLE `encounter_staff` (
  `Encounter_Staff_ID` uuid NOT NULL DEFAULT uuid(),
  `Encounter_ID` uuid NOT NULL,
  `Staff_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `encounter_status`
--

CREATE TABLE `encounter_status` (
  `Encounter_Status_ID` uuid NOT NULL DEFAULT uuid(),
  `Encounter_Status` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `encounter_type`
--

CREATE TABLE `encounter_type` (
  `Encounter_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `Encounter_Type` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ;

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

-- --------------------------------------------------------

--
-- Table structure for table `floor`
--

CREATE TABLE `floor` (
  `Floor_ID` uuid NOT NULL DEFAULT uuid(),
  `Floor_Number` int(11) NOT NULL,
  `Building_ID` uuid NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `note_type`
--

CREATE TABLE `note_type` (
  `Note_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `Note_Type` varchar(100) NOT NULL,
  `Note_Type_Description` text DEFAULT NULL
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

-- --------------------------------------------------------

--
-- Table structure for table `procedure_complexity`
--

CREATE TABLE `procedure_complexity` (
  `Procedure_Complexity_ID` uuid NOT NULL DEFAULT uuid(),
  `Complexity_Type` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `procedure_equipment_items`
--

CREATE TABLE `procedure_equipment_items` (
  `Procedure_Equipment_ID` uuid NOT NULL DEFAULT uuid(),
  `Order_ID` uuid NOT NULL,
  `Inventory_ID` uuid NOT NULL,
  `Quantity_Used` int(11) NOT NULL DEFAULT 1
) ;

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
) ;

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

-- --------------------------------------------------------

--
-- Table structure for table `procedure_staff_role`
--

CREATE TABLE `procedure_staff_role` (
  `Procedure_Staff_Role_ID` uuid NOT NULL DEFAULT uuid(),
  `Procedure_Staff_Role` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `procedure_status`
--

CREATE TABLE `procedure_status` (
  `Procedure_Status_ID` uuid NOT NULL DEFAULT uuid(),
  `Procedure_Status` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ;

-- --------------------------------------------------------

--
-- Table structure for table `room_type`
--

CREATE TABLE `room_type` (
  `Room_Type_ID` uuid NOT NULL DEFAULT uuid(),
  `Room_Type` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `speciality`
--

CREATE TABLE `speciality` (
  `Speciality_ID` uuid NOT NULL DEFAULT uuid(),
  `Speciality` varchar(100) NOT NULL,
  `Speciality_Description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ;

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
-- Indexes for dumped tables
--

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
  ADD KEY `Bed_Availability_Status` (`Bed_Availability_Status`);

--
-- Indexes for table `bed_availability_status`
--
ALTER TABLE `bed_availability_status`
  ADD PRIMARY KEY (`Bed_Availability_Status_ID`),
  ADD UNIQUE KEY `Availability_Status` (`Availability_Status`);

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
-- Indexes for table `diagnosis_code`
--
ALTER TABLE `diagnosis_code`
  ADD PRIMARY KEY (`Diagnosis_Code_ID`),
  ADD UNIQUE KEY `unique_coding_diagnosis` (`Coding_System_ID`,`Diagnosis_Code`),
  ADD KEY `Coding_System_ID` (`Coding_System_ID`);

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
-- Indexes for table `floor`
--
ALTER TABLE `floor`
  ADD PRIMARY KEY (`Floor_ID`),
  ADD UNIQUE KEY `unique_building_floor` (`Building_ID`,`Floor_Number`),
  ADD KEY `Building_ID` (`Building_ID`);

--
-- Indexes for table `note_type`
--
ALTER TABLE `note_type`
  ADD PRIMARY KEY (`Note_Type_ID`),
  ADD UNIQUE KEY `Note_Type` (`Note_Type`);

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
-- Constraints for dumped tables
--

--
-- Constraints for table `appointment`
--
ALTER TABLE `appointment`
  ADD CONSTRAINT `appointment_ibfk_1` FOREIGN KEY (`Clinic_ID`) REFERENCES `clinic` (`Clinic_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `appointment_ibfk_2` FOREIGN KEY (`Appointment_Type_ID`) REFERENCES `appointment_type` (`Appointment_Type_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `appointment_ibfk_3` FOREIGN KEY (`Appointment_Status_ID`) REFERENCES `appointment_status` (`Appointment_Status_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `appointment_ibfk_4` FOREIGN KEY (`Appointment_Priority_ID`) REFERENCES `appointment_priority` (`Appointment_Priority_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `bed`
--
ALTER TABLE `bed`
  ADD CONSTRAINT `bed_ibfk_1` FOREIGN KEY (`Room_ID`) REFERENCES `room` (`Room_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `bed_ibfk_2` FOREIGN KEY (`Bed_Availability_Status`) REFERENCES `bed_availability_status` (`Bed_Availability_Status_ID`) ON UPDATE CASCADE;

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
  ADD CONSTRAINT `cancellation_ibfk_2` FOREIGN KEY (`Cancellation_Reason_ID`) REFERENCES `cancellation_reason` (`Cancellation_Reason_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `check_in`
--
ALTER TABLE `check_in`
  ADD CONSTRAINT `check_in_ibfk_1` FOREIGN KEY (`Appointment_ID`) REFERENCES `appointment` (`Appointment_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `check_in_ibfk_2` FOREIGN KEY (`Check_In_Type_ID`) REFERENCES `check_in_type` (`Check_In_Type_ID`) ON UPDATE CASCADE;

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
  ADD CONSTRAINT `clinical_assessment_ibfk_1` FOREIGN KEY (`Encounter_ID`) REFERENCES `encounter` (`Encounter_ID`) ON UPDATE CASCADE;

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
-- Constraints for table `diagnosis_code`
--
ALTER TABLE `diagnosis_code`
  ADD CONSTRAINT `diagnosis_code_ibfk_1` FOREIGN KEY (`Coding_System_ID`) REFERENCES `coding_system` (`Coding_System_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `encounter`
--
ALTER TABLE `encounter`
  ADD CONSTRAINT `encounter_ibfk_1` FOREIGN KEY (`Clinic_ID`) REFERENCES `clinic` (`Clinic_ID`),
  ADD CONSTRAINT `encounter_ibfk_2` FOREIGN KEY (`Department_ID`) REFERENCES `department` (`Department_ID`),
  ADD CONSTRAINT `encounter_ibfk_3` FOREIGN KEY (`Encounter_Status_ID`) REFERENCES `encounter_status` (`Encounter_Status_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `encounter_ibfk_4` FOREIGN KEY (`Encounter_Type_ID`) REFERENCES `encounter_type` (`Encounter_Type_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `encounter_ibfk_5` FOREIGN KEY (`Appointment_ID`,`Patient_ID`) REFERENCES `appointment` (`Appointment_ID`, `Patient_ID`) ON UPDATE CASCADE;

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
  ADD CONSTRAINT `encounter_notes_ibfk_2` FOREIGN KEY (`Note_Type_ID`) REFERENCES `note_type` (`Note_Type_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `encounter_staff`
--
ALTER TABLE `encounter_staff`
  ADD CONSTRAINT `encounter_staff_ibfk_1` FOREIGN KEY (`Encounter_ID`) REFERENCES `encounter` (`Encounter_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `encounter_vitals`
--
ALTER TABLE `encounter_vitals`
  ADD CONSTRAINT `encounter_vitals_ibfk_1` FOREIGN KEY (`Encounter_ID`) REFERENCES `encounter` (`Encounter_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `facility`
--
ALTER TABLE `facility`
  ADD CONSTRAINT `facility_ibfk_1` FOREIGN KEY (`Speciality_ID`) REFERENCES `speciality` (`Speciality_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `floor`
--
ALTER TABLE `floor`
  ADD CONSTRAINT `floor_ibfk_1` FOREIGN KEY (`Building_ID`) REFERENCES `building` (`Building_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `procedure_cancellation`
--
ALTER TABLE `procedure_cancellation`
  ADD CONSTRAINT `procedure_cancellation_ibfk_1` FOREIGN KEY (`Order_ID`) REFERENCES `procedure_order` (`Order_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `procedure_cancellation_ibfk_2` FOREIGN KEY (`Cancellation_Reason_ID`) REFERENCES `cancellation_reason` (`Cancellation_Reason_ID`) ON UPDATE CASCADE;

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
  ADD CONSTRAINT `procedure_equipment_items_ibfk_1` FOREIGN KEY (`Order_ID`) REFERENCES `procedure_order` (`Order_ID`) ON UPDATE CASCADE;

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
  ADD CONSTRAINT `procedure_staff_ibfk_2` FOREIGN KEY (`Procedure_Staff_Role_ID`) REFERENCES `procedure_staff_role` (`Procedure_Staff_Role_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `room`
--
ALTER TABLE `room`
  ADD CONSTRAINT `room_ibfk_1` FOREIGN KEY (`Room_Type_ID`) REFERENCES `room_type` (`Room_Type_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `room_ibfk_2` FOREIGN KEY (`Department_ID`) REFERENCES `department` (`Department_ID`),
  ADD CONSTRAINT `room_ibfk_3` FOREIGN KEY (`Floor_ID`) REFERENCES `floor` (`Floor_ID`),
  ADD CONSTRAINT `room_ibfk_4` FOREIGN KEY (`Ward_ID`,`Floor_ID`) REFERENCES `ward` (`Ward_ID`, `Floor_ID`);

--
-- Constraints for table `staff_availability`
--
ALTER TABLE `staff_availability`
  ADD CONSTRAINT `staff_availability_ibfk_1` FOREIGN KEY (`Department_ID`) REFERENCES `department` (`Department_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `staff_availability_ibfk_2` FOREIGN KEY (`Availability_Type_ID`) REFERENCES `availability_type` (`Availability_Type_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `ward`
--
ALTER TABLE `ward`
  ADD CONSTRAINT `ward_ibfk_1` FOREIGN KEY (`Floor_ID`) REFERENCES `floor` (`Floor_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `ward_ibfk_2` FOREIGN KEY (`Ward_Type_ID`) REFERENCES `ward_type` (`Ward_Type_ID`) ON UPDATE CASCADE;
SET FOREIGN_KEY_CHECKS=1;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
