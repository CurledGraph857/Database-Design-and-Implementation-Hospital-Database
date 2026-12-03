-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 03, 2026 at 07:36 PM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.5.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `hospital_database`
--

-- --------------------------------------------------------

--
-- Table structure for table `admission`
--

CREATE TABLE `admission` (
  `Admission_ID` char(36) NOT NULL DEFAULT uuid(),
  `Bed_ID` char(36) NOT NULL,
  `Order_ID` char(36) DEFAULT NULL,
  `Admission_Type_ID` char(36) NOT NULL,
  `Admission_DateTime` datetime NOT NULL DEFAULT current_timestamp(),
  `Discharge_DateTime` datetime DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `admission_type`
--

CREATE TABLE `admission_type` (
  `Admission_Type_ID` char(36) NOT NULL DEFAULT uuid(),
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
-- Table structure for table `arrival_mode`
--

CREATE TABLE `arrival_mode` (
  `Arrival_Mode_ID` char(36) NOT NULL DEFAULT uuid(),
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
-- Table structure for table `bed_assignment`
--

CREATE TABLE `bed_assignment` (
  `Bed_Assignment_ID` char(36) NOT NULL DEFAULT uuid(),
  `Admission_ID` char(36) NOT NULL,
  `Bed_ID` char(36) NOT NULL,
  `Assignment_Reason` text NOT NULL,
  `Assigned_DateTime` datetime NOT NULL DEFAULT current_timestamp(),
  `Released_DateTime` datetime DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `clinical_assessment`
--

CREATE TABLE `clinical_assessment` (
  `Clinical_Assessment_ID` char(36) NOT NULL DEFAULT uuid(),
  `Encounter_ID` char(36) NOT NULL,
  `Clinical_Notes_ID` char(36) NOT NULL,
  `Staff_ID` char(36) NOT NULL,
  `Assessed_DateTime` datetime NOT NULL DEFAULT current_timestamp(),
  `Updated_DateTime` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `clinical_notes`
--

CREATE TABLE `clinical_notes` (
  `Clinical_Notes_ID` char(36) NOT NULL DEFAULT uuid(),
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
-- Table structure for table `discharge`
--

CREATE TABLE `discharge` (
  `Discharge_ID` char(36) NOT NULL DEFAULT uuid(),
  `Admission_ID` char(36) NOT NULL,
  `Staff_ID` char(36) NOT NULL,
  `Patient_Condition` varchar(255) NOT NULL,
  `Discharge_Status` varchar(50) NOT NULL,
  `Discharge_DateTime` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `emergency_staff`
--

CREATE TABLE `emergency_staff` (
  `Emergency_Staff_ID` char(36) NOT NULL DEFAULT uuid(),
  `Emergency_Visit_ID` char(36) NOT NULL,
  `First_Responder_ID` char(36) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `emergency_triage`
--

CREATE TABLE `emergency_triage` (
  `Triage_ID` char(36) NOT NULL DEFAULT uuid(),
  `Emergency_Staff_ID` char(36) NOT NULL,
  `Triage_Level_ID` char(36) NOT NULL,
  `Triage_note` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `emergency_visit`
--

CREATE TABLE `emergency_visit` (
  `Emergency_Visit_ID` char(36) NOT NULL DEFAULT uuid(),
  `Arrival_Mode_ID` char(36) NOT NULL,
  `Room_ID` char(36) DEFAULT NULL,
  `Encounter_ID` char(36) NOT NULL,
  `Incident_location` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `first_responders`
--

CREATE TABLE `first_responders` (
  `First_Responder_ID` char(36) NOT NULL DEFAULT uuid(),
  `Staff_ID` char(36) NOT NULL,
  `Responder_type_ID` char(36) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `first_responders_type`
--

CREATE TABLE `first_responders_type` (
  `Responder_type_ID` char(36) NOT NULL DEFAULT uuid(),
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
-- Table structure for table `patient_allergies`
--

CREATE TABLE `patient_allergies` (
  `Allergy_ID` char(36) NOT NULL DEFAULT uuid(),
  `Patient_ID` char(36) NOT NULL,
  `Allergy_Note` text DEFAULT NULL,
  `Allergen_Name` varchar(150) NOT NULL,
  `Allergy_Type` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `patient_handover`
--

CREATE TABLE `patient_handover` (
  `Patient_Handover_ID` char(36) NOT NULL DEFAULT uuid(),
  `Emergency_Visit_ID` char(36) NOT NULL,
  `Handover_From_Staff_ID` char(36) NOT NULL,
  `Handover_To_Staff_ID` char(36) NOT NULL,
  `Handover_Datetime` datetime NOT NULL DEFAULT current_timestamp(),
  `Handover_Reason` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `patient_transfer`
--

CREATE TABLE `patient_transfer` (
  `Patient_Transfer_ID` char(36) NOT NULL DEFAULT uuid(),
  `Admission_ID` char(36) NOT NULL,
  `From_Bed_ID` char(36) NOT NULL,
  `To_Bed_ID` char(36) NOT NULL,
  `Transfer_Reason` varchar(255) NOT NULL,
  `Transfer_DateTime` datetime NOT NULL DEFAULT current_timestamp()
) ;

-- --------------------------------------------------------

--
-- Table structure for table `triage_level`
--

CREATE TABLE `triage_level` (
  `Triage_Level_ID` char(36) NOT NULL DEFAULT uuid(),
  `Triage_Level_Name` varchar(50) NOT NULL,
  `Priority_Level` int(11) NOT NULL
) ;

--
-- Dumping data for table `triage_level`
--

INSERT INTO `triage_level` (`Triage_Level_ID`, `Triage_Level_Name`, `Priority_Level`) VALUES
('09ae3ef2-ee5a-11f1-967a-5811223facac', 'Immediate', 1),
('09ae634b-ee5a-11f1-967a-5811223facac', 'Very Urgent', 2),
('09ae656a-ee5a-11f1-967a-5811223facac', 'Urgent', 3),
('09ae681c-ee5a-11f1-967a-5811223facac', 'Standard', 4),
('09ae69ef-ee5a-11f1-967a-5811223facac', 'Non-Urgent', 5);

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
-- Indexes for table `arrival_mode`
--
ALTER TABLE `arrival_mode`
  ADD PRIMARY KEY (`Arrival_Mode_ID`),
  ADD UNIQUE KEY `Arrival_Mode_Name` (`Arrival_Mode_Name`);

--
-- Indexes for table `bed_assignment`
--
ALTER TABLE `bed_assignment`
  ADD PRIMARY KEY (`Bed_Assignment_ID`),
  ADD KEY `fk_bed_assignment_admission` (`Admission_ID`),
  ADD KEY `fk_bed_assignment_bed` (`Bed_ID`);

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
-- Indexes for table `discharge`
--
ALTER TABLE `discharge`
  ADD PRIMARY KEY (`Discharge_ID`),
  ADD UNIQUE KEY `Admission_ID` (`Admission_ID`),
  ADD KEY `fk_discharge_staff` (`Staff_ID`);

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
-- Indexes for table `patient_allergies`
--
ALTER TABLE `patient_allergies`
  ADD PRIMARY KEY (`Allergy_ID`),
  ADD KEY `fk_patient_allergies_patient` (`Patient_ID`);

--
-- Indexes for table `patient_handover`
--
ALTER TABLE `patient_handover`
  ADD PRIMARY KEY (`Patient_Handover_ID`),
  ADD KEY `fk_handover_emergency_visit` (`Emergency_Visit_ID`),
  ADD KEY `fk_handover_from_staff` (`Handover_From_Staff_ID`),
  ADD KEY `fk_handover_to_staff` (`Handover_To_Staff_ID`);

--
-- Indexes for table `patient_transfer`
--
ALTER TABLE `patient_transfer`
  ADD PRIMARY KEY (`Patient_Transfer_ID`),
  ADD KEY `fk_transfer_admission` (`Admission_ID`),
  ADD KEY `fk_transfer_from_bed` (`From_Bed_ID`),
  ADD KEY `fk_transfer_to_bed` (`To_Bed_ID`);

--
-- Indexes for table `triage_level`
--
ALTER TABLE `triage_level`
  ADD PRIMARY KEY (`Triage_Level_ID`),
  ADD UNIQUE KEY `Triage_Level_Name` (`Triage_Level_Name`),
  ADD UNIQUE KEY `Priority_Level` (`Priority_Level`);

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
-- Constraints for table `bed_assignment`
--
ALTER TABLE `bed_assignment`
  ADD CONSTRAINT `fk_bed_assignment_admission` FOREIGN KEY (`Admission_ID`) REFERENCES `admission` (`Admission_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_bed_assignment_bed` FOREIGN KEY (`Bed_ID`) REFERENCES `bed` (`Bed_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `clinical_assessment`
--
ALTER TABLE `clinical_assessment`
  ADD CONSTRAINT `clinical_assessment_ibfk_1` FOREIGN KEY (`Encounter_ID`) REFERENCES `encounter` (`Encounter_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_assessment_clinical_notes` FOREIGN KEY (`Clinical_Notes_ID`) REFERENCES `clinical_notes` (`Clinical_Notes_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_assessment_staff` FOREIGN KEY (`Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `discharge`
--
ALTER TABLE `discharge`
  ADD CONSTRAINT `fk_discharge_admission` FOREIGN KEY (`Admission_ID`) REFERENCES `admission` (`Admission_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_discharge_staff` FOREIGN KEY (`Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`) ON UPDATE CASCADE;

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
-- Constraints for table `first_responders`
--
ALTER TABLE `first_responders`
  ADD CONSTRAINT `fk_first_responder_staff` FOREIGN KEY (`Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_responder_type` FOREIGN KEY (`Responder_type_ID`) REFERENCES `first_responders_type` (`Responder_type_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `patient_allergies`
--
ALTER TABLE `patient_allergies`
  ADD CONSTRAINT `fk_patient_allergies_patient` FOREIGN KEY (`Patient_ID`) REFERENCES `patient_medical_record` (`Patient_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `patient_handover`
--
ALTER TABLE `patient_handover`
  ADD CONSTRAINT `fk_handover_emergency_visit` FOREIGN KEY (`Emergency_Visit_ID`) REFERENCES `emergency_visit` (`Emergency_Visit_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_handover_from_staff` FOREIGN KEY (`Handover_From_Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_handover_to_staff` FOREIGN KEY (`Handover_To_Staff_ID`) REFERENCES `staff_master_record` (`Staff_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `patient_transfer`
--
ALTER TABLE `patient_transfer`
  ADD CONSTRAINT `fk_transfer_admission` FOREIGN KEY (`Admission_ID`) REFERENCES `admission` (`Admission_ID`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_transfer_from_bed` FOREIGN KEY (`From_Bed_ID`) REFERENCES `bed` (`Bed_ID`),
  ADD CONSTRAINT `fk_transfer_to_bed` FOREIGN KEY (`To_Bed_ID`) REFERENCES `bed` (`Bed_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
