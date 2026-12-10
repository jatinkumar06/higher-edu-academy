-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Aug 24, 2026 at 07:08 AM
-- Server version: 11.8.8-MariaDB-log
-- PHP Version: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `u869521967_education`
--

-- --------------------------------------------------------

--
-- Table structure for table `adminregisteer`
--

CREATE TABLE `adminregisteer` (
  `id` int(11) NOT NULL,
  `user_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `adminregisteer`
--

INSERT INTO `adminregisteer` (`id`, `user_name`, `email`, `password`) VALUES
(1, 'admin', 'highereducationacademybbsr@gmail.com', '$2y$10$.uVfaMMM04zV1kuq85oA/ebg3CrRqvMZkKUXg52rOBTGx/JKo2t.C');

-- --------------------------------------------------------

--
-- Table structure for table `colleges`
--

CREATE TABLE `colleges` (
  `id` int(11) NOT NULL,
  `college_type` varchar(100) NOT NULL,
  `college_name` varchar(100) NOT NULL,
  `college_photo` varchar(100) NOT NULL,
  `college_details` varchar(5000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `colleges`
--

INSERT INTO `colleges` (`id`, `college_type`, `college_name`, `college_photo`, `college_details`) VALUES
(1, 'Management', 'college', 'u2.jpg', 'demo1');

-- --------------------------------------------------------

--
-- Table structure for table `collegetype`
--

CREATE TABLE `collegetype` (
  `id` int(11) NOT NULL,
  `coursetype` varchar(200) NOT NULL,
  `collegetype` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `collegetype`
--

INSERT INTO `collegetype` (`id`, `coursetype`, `collegetype`) VALUES
(1, 'Management', 'BBA / BBM Colleges & Specializations'),
(2, 'Engineering', 'B.E / B.Tech Colleges'),
(3, 'Engineering', 'M.E / M.Tech Colleges'),
(5, 'Engineering', 'MCA Colleges'),
(6, 'Law', 'LLB Colleges'),
(7, 'Law', 'LLM Colleges'),
(8, 'Commerce', 'B.COM Colleges'),
(9, 'Commerce', 'M.COM Colleges'),
(10, 'Medical', 'MBBS Colleges'),
(11, 'Medical', 'MS Colleges'),
(12, 'Dental', 'BDS Colleges'),
(13, 'Dental', 'MDS Colleges');

-- --------------------------------------------------------

--
-- Table structure for table `contact`
--

CREATE TABLE `contact` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(12) NOT NULL,
  `subject` varchar(300) NOT NULL,
  `message` varchar(5000) NOT NULL,
  `courses` varchar(100) NOT NULL,
  `status` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `course_overview` text DEFAULT NULL,
  `eligible_criteria` text DEFAULT NULL,
  `syllabus` text DEFAULT NULL,
  `price_structure` text DEFAULT NULL,
  `installment_view` text DEFAULT NULL,
  `course_fee` varchar(255) DEFAULT NULL,
  `course_start_date` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`id`, `name`, `image`, `content`, `created_at`, `course_overview`, `eligible_criteria`, `syllabus`, `price_structure`, `installment_view`, `course_fee`, `course_start_date`) VALUES
(4, 'B.Ed', 'uploads/1783591592_1387_file_000000002ab871f5997d47b03cf0f710.png', 'HELLO EVERYONE \r\n\r\nଆଜି ଆମେ ଜାଣିବା B.Ed (Bachelor of Education) କୋର୍ସ ବିଷୟରେ।\r\nB.Ed କ\'ଣ?\r\nB.Ed ହେଉଛି ଏକ Professional Teacher Training Course, ଯାହା ଶିକ୍ଷକ ହେବାକୁ ଇଚ୍ଛୁକ ଛାତ୍ରଛାତ୍ରୀଙ୍କୁ ଶିକ୍ଷାଦାନ କୌଶଳ, ଶିକ୍ଷା ମନୋବିଜ୍ଞାନ, କ୍ଲାସରୁମ୍ ପରିଚାଳନା ଏବଂ ଶିକ୍ଷଣ ପଦ୍ଧତି ବିଷୟରେ ପ୍ରଶିକ୍ଷଣ ଦେଇଥାଏ।\r\nକୋର୍ସର ଅବଧି:\r\n✅ ୨ ବର୍ଷ (୪ ସେମିଷ୍ଟର)\r\nଯୋଗ୍ୟତା:\r\n✅ B.A./B.Sc./B.Com କିମ୍ବା ସମକକ୍ଷ ଡିଗ୍ରୀ ପାସ୍।\r\n✅ ସାଧାରଣତଃ ନ୍ୟୁନତମ ୫୦% ମାର୍କ ଆବଶ୍ୟକ ହୋଇପାରେ।\r\n✅ ଭର୍ତ୍ତି Entrance Test କିମ୍ବା Merit ଆଧାରରେ ହୋଇଥାଏ।\r\nପାଠ୍ୟ ବିଷୟ:\r\n📚 Childhood and Growing Up\r\n📚 Educational Psychology\r\n📚 Contemporary India and Education\r\n📚 Pedagogy of School Subjects\r\n📚 Educational Technology\r\n📚 Guidance and Counselling\r\n📚 Assessment and Evaluation\r\n📚 School Internship & Teaching Practice\r\nଚାକିରିର ସୁଯୋଗ:\r\n✅ Secondary School Teacher\r\n✅ TGT (Trained Graduate Teacher)\r\n✅ PGT (ଅତିରିକ୍ତ ଯୋଗ୍ୟତା ଅନୁସାରେ)\r\n✅ Education Counsellor\r\n✅ Coaching Institute Faculty\r\n✅ Content Developer\r\n✅ School Administrator\r\nB.Ed ସମ୍ପୂର୍ଣ୍ଣ କରିବା ପରେ CTET, OTET ଏବଂ ବିଭିନ୍ନ ରାଜ୍ୟ TET ପରୀକ୍ଷା ଦେଇ ସରକାରୀ ଓ ବେସରକାରୀ ବିଦ୍ୟାଳୟରେ ଶିକ୍ଷକ ଭାବେ ଚାକିରି କରିପାରିବେ।\r\nଯଦି ଆପଣ B.Ed କୋର୍ସରେ Admission କରିବାକୁ ଚାହୁଁଛନ୍ତି, ତେବେ Higher Education Academy, Jaydev Vihar, Bhubaneswar ସହିତ ଯୋଗାଯୋଗ କରନ୍ତୁ।\r\n📞 ମୋବାଇଲ୍: 9861953662', '2026-07-06 17:23:05', 'B.Ed ସମ୍ପୂର୍ଣ୍ଣ କରିବା ପରେ CTET, OTET OSSTET ଏବଂ ବିଭିନ୍ନ ରାଜ୍ୟ TET ପରୀକ୍ଷା ଦେଇ ସରକାରୀ ଓ ବେସରକାରୀ ବିଦ୍ୟାଳୟରେ ଶିକ୍ଷକ ଭାବେ ଚାକିରି କରିପାରିବେ।', 'ଯୋଗ୍ୟତା:\r\n✅ B.A./B.Sc./B.Com କିମ୍ବା ସମକକ୍ଷ ଡିଗ୍ରୀ ପାସ୍।\r\n✅ ସାଧାରଣତଃ ନ୍ୟୁନତମ ୫୦% ମାର୍କ ଆବଶ୍ୟକ ହୋଇପାରେ। Sc,St,Obc catagory minimum Aggregate percentage 45%\r\n✅ ଭର୍ତ୍ତି No Entrance Direct admission ', 'Childhood and Growing Up\r\nEducational Psychology\r\nContemporary India and Education\r\nPedagogy of School Subjects\r\nEducational Technology\r\nGuidance and Counselling\r\nAssessment and Evaluation\r\nSchool Internship & Teaching Practice', '', 'YES INSTALLATION PAYMENT AVAILABLE HERE..LIKE 4 INSTALLMENT 4  SEMESTER EXAM IN 2YRS.', '', '2026-07-30'),
(5, 'B.P.Ed', 'uploads/1783591701_7355_file_000000000d2c71f7a5f8642485c03ef3.png', 'HELLO EVERYONE\r\nଆଜି ଆମେ ଜାଣିବା B.P.Ed (BACHELOR IN PHYSICAL EDUCATION) କୋର୍ସ ବିଷୟରେ।\r\nଆପଣ ଯଦି Sports, Fitness ଏବଂ Teaching କ୍ଷେତ୍ରରେ ନିଜର ଭବିଷ୍ୟତ ଗଢ଼ିବାକୁ ଚାହୁଁଛନ୍ତି, ତେବେ B.P.Ed (Bachelor of Physical Education) ଆପଣଙ୍କ ପାଇଁ ଏକ ଉତ୍ତମ Professional Course ହୋଇପାରେ।\r\nB.P.Ed କ\'ଣ?\r\nB.P.Ed ହେଉଛି ଏକ Professional Degree Course, ଯେଉଁଥିରେ Physical Education, Sports Coaching, Yoga, Health Education, Sports Psychology, Sports Training ଓ Teaching Method ସମ୍ବନ୍ଧୀୟ ଜ୍ଞାନ ଏବଂ Practical Training ଦିଆଯାଏ।\r\nକିଏ ଆବେଦନ କରିପାରିବେ?\r\nଯେଉଁ ପ୍ରାର୍ଥୀମାନେ Graduation ସମ୍ପୂର୍ଣ୍ଣ କରିଛନ୍ତି ଏବଂ ସମ୍ବନ୍ଧିତ ଯୋଗ୍ୟତା ପୂରଣ କରନ୍ତି, ସେମାନେ B.P.Ed ପାଇଁ ଆବେଦନ କରିପାରିବେ। ଭର୍ତ୍ତି ନିୟମ ସଂସ୍ଥା ଓ ବିଶ୍ୱବିଦ୍ୟାଳୟ ଅନୁସାରେ ଭିନ୍ନ ହୋଇପାରେ।\r\nB.P.Ed ପରେ ଚାକିରି ସୁଯୋଗ:\r\nPhysical Education Teacher (PET)\r\nSports Coach\r\nFitness Trainer\r\nGym Instructor\r\nSports Academy Trainer\r\nSchool, College ଓ University ରେ Physical Education Faculty\r\nSports Department ର ବିଭିନ୍ନ ପଦବୀ\r\nଯଦି ଆପଣ B.P.Ed Course ବିଷୟରେ ଅଧିକ ସୂଚନା କିମ୍ବା Admission କରିବାକୁ ଚାହୁଁଛନ୍ତି, ତେବେ ଆଜିହିଁ Higher Education Academy, Jaydev Vihar, Bhubaneswar ସହିତ ଯୋଗାଯୋଗ କରନ୍ତୁ।\r\n📞 Mob: 9861953662', '2026-07-07 15:12:12', 'B.P.Ed ପରେ ଚାକିରି ସୁଯୋଗ:\r\nPhysical Education Teacher (PET)\r\nSports Coach\r\nFitness Trainer\r\nGym Instructor\r\nSports Academy Trainer\r\nSchool, College ଓ University ରେ Physical Education Faculty', 'ଯୋଗ୍ୟତା:\r\nଯେଉଁ ପ୍ରାର୍ଥୀମାନେ any stream Graduation ସମ୍ପୂର୍ଣ୍ଣ କରିଛନ୍ତି ଏବଂ ସମ୍ବନ୍ଧିତ ଯୋଗ୍ୟତା ପୂରଣ କରନ୍ତି, ସେମାନେ B.P.Ed ପାଇଁ ଆବେଦନ କରିପାରିବେ। ଭର୍ତ୍ତି ନିୟମ ସଂସ୍ଥା ଓ ବିଶ୍ୱବିଦ୍ୟାଳୟ ଅନୁସାରେ ଭିନ୍ନ ହୋଇପାରେ।', 'Physical Education, Sports Coaching, Yoga, Health Education, Sports Psychology, Sports Training ଓ Teaching Method', '', 'YES INSTALLATION PAYMENT AVAILABLE HERE..LIKE 4 INSTALLMENT 4  SEMESTER EXAM IN 2YRS.', '', '2026-07-31'),
(6, 'D.P.ED', 'uploads/1783502769_6782_file_0000000095d4720b8b832882578febdc.png', 'HELLO EVERYONE\r\n\r\nଆଜି ଆମେ ଜାଣିବା D.P.Ed (Diploma in Physical Education) କୋର୍ସ ବିଷୟରେ।\r\nD.P.Ed କ\'ଣ?\r\nD.P.Ed ହେଉଛି ଏକ Professional Diploma Course, ଯାହା ଶାରୀରିକ ଶିକ୍ଷା, କ୍ରୀଡ଼ା, Fitness ଏବଂ Sports Training କ୍ଷେତ୍ରରେ କ୍ୟାରିୟର ଗଢ଼ିବା ପାଇଁ ପ୍ରସ୍ତୁତ କରେ।\r\nକୋର୍ସର ଅବଧି:\r\nସାଧାରଣତଃ D.P.Ed କୋର୍ସର ଅବଧି ୨ ବର୍ଷ।\r\nଯୋଗ୍ୟତା:\r\n+2 (Arts/Science/Commerce) ପାସ୍।\r\nକିଛି ସଂସ୍ଥାରେ ନିର୍ଦ୍ଦିଷ୍ଟ ମାର୍କ ଓ Sports Trial/Physical Fitness Test ଆବଶ୍ୟକ ହୋଇପାରେ।\r\nପାଠ୍ୟ ବିଷୟ:\r\nPhysical Education\r\nSports Training\r\nYoga\r\nHealth Education\r\nAnatomy & Physiology\r\nSports Psychology\r\nPractical Games\r\nଚାକିରିର ସୁଯୋଗ:\r\nPhysical Education Instructor\r\nSports Coach\r\nGym Trainer\r\nFitness Trainer\r\nSports Academy Trainer\r\nବିଭିନ୍ନ Sports Club ଓ Fitness Centre ରେ ଚାକିରି\r\nଯଦି ଆପଣ D.P.Ed କୋର୍ସରେ Admission କରିବାକୁ ଚାହୁଁଛନ୍ତି, ତେବେ Higher Education Academy, Jaydev Vihar, Bhubaneswar ସହିତ ଯୋଗାଯୋଗ କରନ୍ତୁ।\r\n📞 ମୋବାଇଲ୍: 9861953662', '2026-07-08 09:26:10', 'Diploma in Physics Education', 'ଯୋଗ୍ୟତା:\r\n+2 (Arts/Science/Commerce) ପାସ୍।\r\nକିଛି ସଂସ୍ଥାରେ ନିର୍ଦ୍ଦିଷ୍ଟ ମାର୍କ ଓ Sports Trial/Physical Fitness Test ଆବଶ୍ୟକ ହୋଇପାରେ', 'Dped', '', 'YES INSTALLATION PAYMENT AVAILABLE HERE..LIKE 4 INSTALLMENT 4  SEMESTER EXAM IN 2YRS.', '100000', '2026-07-01'),
(7, 'M.ED', 'uploads/1783506886_7705_file_00000000d6b471f8ba5fd4a2711e3759.png', 'HELLO EVERYONE\r\n\r\nଆଜି ଆମେ ଜାଣିବା M.Ed (Master of Education) କୋର୍ସ ବିଷୟରେ।\r\nM.Ed କ\'ଣ?\r\nM.Ed ହେଉଛି ଏକ Postgraduate Professional Course। ଏହି କୋର୍ସଟି ବିଶେଷ ଭାବରେ ସେହି ଛାତ୍ରଛାତ୍ରୀଙ୍କ ପାଇଁ, ଯେଉଁମାନେ B.Ed ସମ୍ପୂର୍ଣ୍ଣ କରି ଶିକ୍ଷା କ୍ଷେତ୍ରରେ ଉଚ୍ଚ ଯୋଗ୍ୟତା ହାସଲ କରିବାକୁ ଚାହୁଁଛନ୍ତି। ଏଥିରେ ଶିକ୍ଷା ଗବେଷଣା, ପାଠ୍ୟକ୍ରମ ବିକାଶ, ଶିକ୍ଷା ପରିଚାଳନା ଓ ଆଧୁନିକ ଶିକ୍ଷା ପଦ୍ଧତି ବିଷୟରେ ଗଭୀର ଅଧ୍ୟୟନ କରାଯାଏ।\r\nକୋର୍ସର ଅବଧି:\r\n✅ ୨ ବର୍ଷ\r\nଯୋଗ୍ୟତା:\r\n✅ B.Ed କିମ୍ବା ସମକକ୍ଷ ଡିଗ୍ରୀ ପାସ୍।\r\n✅ ଭର୍ତ୍ତି ନିୟମ ଓ ନ୍ୟୁନତମ ମାର୍କ ବିଶ୍ୱବିଦ୍ୟାଳୟ ଅନୁସାରେ ଭିନ୍ନ ହୋଇପାରେ।\r\nM.Ed ରେ ପଢ଼ାଯାଉଥିବା ବିଷୟ:\r\nEducational Psychology\r\nEducational Research\r\nCurriculum Development\r\nTeacher Education\r\nEducational Technology\r\nGuidance & Counselling\r\nDissertation / Research Project\r\nM.Ed ପରେ ଚାକିରିର ସୁଯୋଗ:\r\n✔️ Assistant Professor (ନିୟମାନୁସାରେ ଆବଶ୍ୟକ ଯୋଗ୍ୟତା ସହିତ)\r\n✔️ Teacher Educator\r\n✔️ Education Consultant\r\n✔️ School Principal / Academic Coordinator\r\n✔️ Curriculum Developer\r\n✔️ Education Researcher\r\n✔️ Government ଓ Private Education Department ର ବିଭିନ୍ନ ପଦବୀ\r\nଯଦି ଆପଣ M.Ed କୋର୍ସରେ ଆଡମିଶନ୍ କରିବାକୁ ଚାହୁଁଛନ୍ତି, ତେବେ Higher Education Academy, Jaydev Vihar, Bhubaneswar ସହିତ ଯୋଗାଯୋଗ କରନ୍ତୁ।\r\n📞 ମୋବାଇଲ୍: 9861953662', '2026-07-08 10:34:47', 'M.Ed ପରେ ଚାକିରିର ସୁଯୋଗ:\r\n✔️ Assistant Professor (ନିୟମାନୁସାରେ ଆବଶ୍ୟକ ଯୋଗ୍ୟତା ସହିତ)\r\n✔️ Teacher Educator\r\n✔️ Education Consultant\r\n✔️ School Principal / Academic Coordinator\r\n✔️ Curriculum Developer\r\n✔️ Education Researcher\r\n✔️ Government ଓ Private Education Department ର ବିଭିନ୍ନ ପଦବୀ', '✅ B.Ed କିମ୍ବା ସମକକ୍ଷ ଡିଗ୍ରୀ ପାସ୍।\r\n✅ ଭର୍ତ୍ତି ନିୟମ ଓ ନ୍ୟୁନତମ ମାର୍କ ବିଶ୍ୱବିଦ୍ୟାଳୟ ଅନୁସାରେ ଭିନ୍ନ ହୋଇପାରେ', 'The Master of Education (M.Ed.) is a 2-year postgraduate program (4 semesters) focused on advanced educational theory, research, and teacher training. The curriculum bridges foundational perspectives, research tools, practical internships, and a specialized dissertation.', '', 'YES INSTALLATION PAYMENT AVAILABLE HERE..LIKE 4 INSTALLMENT 4  SEMESTER EXAM IN 2YRS.', '', '2026-07-01'),
(8, 'B.H.ED (HINDI B.ED)', 'uploads/1783509184_8908_file_00000000edec71fda0e506f661400256.png', 'HELLO EVERYONE\r\n\r\nଆଜି ଆମେ ଜାଣିବା ହିନ୍ଦୀ B.Ed (B.H.Ed – Bachelor of Hindi Education) କୋର୍ସ ବିଷୟରେ।\r\nହିନ୍ଦୀ B.Ed କ\'ଣ?\r\nହିନ୍ଦୀ B.Ed ହେଉଛି ଏକ Professional Teacher Training Course। ଏହି କୋର୍ସରେ ହିନ୍ଦୀ ଭାଷା ଓ ସାହିତ୍ୟ ସହିତ ଶିକ୍ଷାଦାନ ପଦ୍ଧତି, ଶିକ୍ଷା ମନୋବିଜ୍ଞାନ, କ୍ଲାସରୁମ୍ ମ୍ୟାନେଜମେଣ୍ଟ ଏବଂ ସ୍କୁଲ୍ ଇଣ୍ଟର୍ନଶିପ୍ ବିଷୟରେ ପ୍ରଶିକ୍ଷଣ ଦିଆଯାଏ।\r\nକୋର୍ସର ଅବଧି:\r\n✅ ସାଧାରଣତଃ ୨ ବର୍ଷ\r\nଯୋଗ୍ୟତା:\r\n✅ B.A./B.Sc.ରେ ହିନ୍ଦୀ ବିଷୟ ଥିବା କିମ୍ବା ହିନ୍ଦୀ ସମ୍ବନ୍ଧୀୟ ସମକକ୍ଷ ଯୋଗ୍ୟତା।\r\n✅ ଭର୍ତ୍ତି ନିୟମ ଓ ନ୍ୟୁନତମ ମାର୍କ ବିଶ୍ୱବିଦ୍ୟାଳୟ କିମ୍ବା ସଂସ୍ଥା ଅନୁସାରେ ଭିନ୍ନ ହୋଇପାରେ।\r\nପାଠ୍ୟ ବିଷୟ:\r\nହିନ୍ଦୀ ଭାଷା ଓ ସାହିତ୍ୟ\r\nଶିକ୍ଷା ମନୋବିଜ୍ଞାନ\r\nହିନ୍ଦୀ ଶିକ୍ଷାଦାନ ପଦ୍ଧତି (Hindi Pedagogy)\r\nଶିକ୍ଷା ପ୍ରଯୁକ୍ତି (Educational Technology)\r\nସ୍କୁଲ୍ ଇଣ୍ଟର୍ନଶିପ୍ ଓ ପ୍ରାକ୍ଟିକାଲ୍ ଟ୍ରେନିଂ\r\nକୋର୍ସ ପରେ ଚାକିରିର ସୁଯୋଗ:\r\n✅ ହିନ୍ଦୀ ଶିକ୍ଷକ\r\n✅ TGT/PGT (ପ୍ରଚଳିତ ନିୟମ ଅନୁଯାୟୀ)\r\n✅ ସରକାରୀ ଓ ବେସରକାରୀ ବିଦ୍ୟାଳୟ\r\n✅ କୋଚିଂ ସେଣ୍ଟର\r\n✅ ଶିକ୍ଷା ସଂସ୍ଥା ଓ ଭାଷା ପ୍ରଶିକ୍ଷଣ କେନ୍ଦ୍ର\r\nଯଦି ଆପଣ Hindi B.Ed (B.H.Ed) କୋର୍ସରେ ଆଡମିଶନ୍ କରିବାକୁ ଚାହୁଁଛନ୍ତି, ତେବେ Higher Education Academy, Jaydev Vihar, Bhubaneswar ସହିତ ଯୋଗାଯୋଗ କରନ୍ତୁ।\r\n📞 ମୋବାଇଲ୍: 9861953662', '2026-07-08 11:13:04', 'ହିନ୍ଦୀ B.Ed ହେଉଛି ଏକ (Professional Teacher Training Course) you may be Eligible for Govt. Hindi Teacher। ଏହି କୋର୍ସରେ ହିନ୍ଦୀ ଭାଷା ଓ ସାହିତ୍ୟ ସହିତ ଶିକ୍ଷାଦାନ ପଦ୍ଧତି, ଶିକ୍ଷା ମନୋବିଜ୍ଞାନ, କ୍ଲାସରୁମ୍ ମ୍ୟାନେଜମେଣ୍ଟ ଏବଂ ସ୍କୁଲ୍ ଇଣ୍ଟର୍ନଶିପ୍ ବିଷୟରେ ପ୍ରଶିକ୍ଷଣ ଦିଆଯାଏ।\r\n', ' B.A./B.Sc.ରେ ହିନ୍ଦୀ ବିଷୟ ଥିବା କିମ୍ବା ହିନ୍ଦୀ ସମ୍ବନ୍ଧୀୟ ସମକକ୍ଷ ଯୋଗ୍ୟତା।\r\n✅ ଭର୍ତ୍ତି ନିୟମ ଓ ନ୍ୟୁନତମ ମାର୍କ ବିଶ୍ୱବିଦ୍ୟାଳୟ କିମ୍ବା ସଂସ୍ଥା ଅନୁସାରେ ଭିନ୍ନ ହୋଇପାରେ', 'B.H.ED (HINDI B.ED)\r\nHindi B.Ed (Bachelor of Hindi Education) is a 2-year professional teacher training course divided into 4 semesters. The course focuses on Hindi language, literature, teaching methodology, educational psychology, and school internship.', '', 'YES INSTALLATION PAYMENT AVAILABLE HERE..LIKE 4 INSTALLMENT 4  SEMESTER EXAM IN 2YRS.', '', '2026-07-01'),
(9, 'SANSKRIT B.ED (SHIKSHA SHASTRI)', 'uploads/1787028539_6764_IMG-20260727-WA0025.jpg', 'HELLO EVERYONE\r\n\r\nଆଜି ଆମେ ଜାଣିବା ସଂସ୍କୃତ B.Ed କିମ୍ବା ଶିକ୍ଷା ଶାସ୍ତ୍ରୀ (Shiksha Shastri) କୋର୍ସ ବିଷୟରେ।\r\nଶିକ୍ଷା ଶାସ୍ତ୍ରୀ କ\'ଣ?\r\nଶିକ୍ଷା ଶାସ୍ତ୍ରୀ ହେଉଛି ସଂସ୍କୃତ B.Ed ସମକକ୍ଷ ଏକ Professional Teacher Education Course। ଏହି କୋର୍ସରେ ସଂସ୍କୃତ ଭାଷା, ଶିକ୍ଷାଦାନ ପଦ୍ଧତି, ଶିଶୁ ମନୋବିଜ୍ଞାନ, ଶିକ୍ଷଣ କୌଶଳ ଏବଂ ସ୍କୁଲ୍ ଇଣ୍ଟର୍ନଶିପ୍ ବିଷୟରେ ପ୍ରଶିକ୍ଷଣ ଦିଆଯାଏ।\r\nକୋର୍ସର ଅବଧି:\r\n✅ ୨ ବର୍ଷ (୪ ସେମିଷ୍ଟର)\r\nଯୋଗ୍ୟତା:\r\n✅ ଶାସ୍ତ୍ରୀ / B.A. (Sanskrit) କିମ୍ବା ସମକକ୍ଷ ଯୋଗ୍ୟତା।\r\n✅ ଭର୍ତ୍ତି ନିୟମ ଓ ନ୍ୟୁନତମ ମାର୍କ ବିଶ୍ୱବିଦ୍ୟାଳୟ ଅନୁସାରେ ଭିନ୍ନ ହୋଇପାରେ।\r\nପାଠ୍ୟ ବିଷୟ:\r\nସଂସ୍କୃତ ଭାଷା ଓ ସାହିତ୍ୟ\r\nଶିକ୍ଷା ମନୋବିଜ୍ଞାନ\r\nଶିକ୍ଷାଦାନ ପଦ୍ଧତି (Pedagogy)\r\nଶିକ୍ଷା ପ୍ରଯୁକ୍ତି (Educational Technology)\r\nସ୍କୁଲ୍ ଇଣ୍ଟର୍ନଶିପ୍ ଓ ପ୍ରାକ୍ଟିକାଲ୍ ଟ୍ରେନିଂ\r\nକୋର୍ସ ପରେ ଚାକିରିର ସୁଯୋଗ:\r\n✅ ସଂସ୍କୃତ ଶିକ୍ଷକ\r\n✅ TGT/PGT (ପ୍ରଚଳିତ ନିୟମ ଓ ଯୋଗ୍ୟତା ଅନୁସାରେ)\r\n✅ ସରକାରୀ ଓ ବେସରକାରୀ ସ୍କୁଲ୍\r\n✅ ଗୁରୁକୁଳ ଓ ସଂସ୍କୃତ ଶିକ୍ଷା ଅନୁଷ୍ଠାନ\r\n✅ କୋଚିଂ ସେଣ୍ଟର ଓ ଶିକ୍ଷା ସଂସ୍ଥା\r\nଯଦି ଆପଣ ସଂସ୍କୃତ B.Ed / ଶିକ୍ଷା ଶାସ୍ତ୍ରୀ କୋର୍ସରେ ଆଡମିଶନ୍ କରିବାକୁ ଚାହୁଁଛନ୍ତି, ତେବେ Higher Education Academy, Jaydev Vihar, Bhubaneswar ସହିତ ଯୋଗାଯୋଗ କରନ୍ତୁ।\r\n📞 ମୋବାଇଲ୍: 9861953662', '2026-07-08 11:22:37', 'କୋର୍ସ ପରେ ଚାକିରିର ସୁଯୋଗ:\r\n✅ ସଂସ୍କୃତ ଶିକ୍ଷକ\r\n✅ TGT/PGT (ପ୍ରଚଳିତ ନିୟମ ଓ ଯୋଗ୍ୟତା ଅନୁସାରେ)\r\n✅ ସରକାରୀ ଓ ବେସରକାରୀ ସ୍କୁଲ୍\r\n✅ ଗୁରୁକୁଳ ଓ ସଂସ୍କୃତ ଶିକ୍ଷା ଅନୁଷ୍ଠାନ\r\n✅ କୋଚିଂ ସେଣ୍ଟର ଓ ଶିକ୍ଷା ସଂସ୍ଥା', 'ଶାସ୍ତ୍ରୀ / B.A. (Sanskrit) କିମ୍ବା ସମକକ୍ଷ ଯୋଗ୍ୟତା।\r\n✅ ଭର୍ତ୍ତି ନିୟମ ଓ ନ୍ୟୁନତମ ମାର୍କ ବିଶ୍ୱବିଦ୍ୟାଳୟ ଅନୁସାରେ ଭିନ୍ନ ହୋଇପାରେ।', 'ପାଠ୍ୟ ବିଷୟ:\r\nସଂସ୍କୃତ ଭାଷା ଓ ସାହିତ୍ୟ\r\nଶିକ୍ଷା ମନୋବିଜ୍ଞାନ\r\nଶିକ୍ଷାଦାନ ପଦ୍ଧତି (Pedagogy)\r\nଶିକ୍ଷା ପ୍ରଯୁକ୍ତି (Educational Technology)\r\nସ୍କୁଲ୍ ଇଣ୍ଟର୍ନଶିପ୍ ଓ ପ୍ରାକ୍ଟିକାଲ୍ ଟ୍ରେନିଂ', '', 'YES INSTALLATION PAYMENT AVAILABLE HERE..LIKE 4 INSTALLMENT 4  SEMESTER EXAM IN 2YRS.', '', '2026-07-01');

-- --------------------------------------------------------

--
-- Table structure for table `images`
--

CREATE TABLE `images` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `image` varchar(300) NOT NULL,
  `uploaded_at` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `images`
--

INSERT INTO `images` (`id`, `name`, `image`, `uploaded_at`) VALUES
(7, 'B.ED GROUP-2024', 'IMG-20260711-WA0070.jpg', '2026-07-11 08:25:47'),
(13, 'B.ED GROUP-2025', 'IMG-20260712-WA0000.jpg', '2026-07-12 04:55:24'),
(14, 's', '3e8bf2a54ed9424fe946a3142383c06d.jpg', '2026-08-18 17:44:50');

-- --------------------------------------------------------

--
-- Table structure for table `notices`
--

CREATE TABLE `notices` (
  `id` int(11) NOT NULL,
  `notice_text` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notices`
--

INSERT INTO `notices` (`id`, `notice_text`, `created_at`) VALUES
(14, '<p><strong>ADMISSION OPEN FOR [Academic Year/Session :2026-2027] Applications are invited from eligible candidates for admission into the following undergraduate and postgraduate programs with Teachers training courses like B.ED, B.P.ED ,D.P.ED &nbsp;Apply now to Higher Education Academy, Jaydev Vihar Bhubaneswar. Last date:31-07-2026</strong></p>', '2026-07-09 00:28:15'),
(16, '<p>RAYALASEEMA UNIVERSITY B.ED 1 st Semester Regular &amp; Supplementary Results published <a href=\"https://ruk.ac.in/results/pgresults.php?id=bed_i_sem_reg_sup_march_2026\">https://ruk.ac.in/results/pgresults.php?id=bed_i_sem_reg_sup_march_2026</a></p>', '2026-07-24 22:47:07'),
(17, '<p><strong>RAYALASEEMA UNIVERSITY B.ED IV SEMESTER RESULTS </strong><a href=\"https://ruk.ac.in/results/pgresults.php?id=bed_iv_sem_reg_sup_april_2026\"><strong>https://ruk.ac.in/results/pgresults.php?id=bed_iv_sem_reg_sup_april_2026</strong></a></p>', '2026-08-18 05:16:02');

-- --------------------------------------------------------

--
-- Table structure for table `short_notices`
--

CREATE TABLE `short_notices` (
  `id` int(11) NOT NULL,
  `notice_text` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `short_notices`
--

INSERT INTO `short_notices` (`id`, `notice_text`, `created_at`) VALUES
(1, 'Welcome to Higher Education Academy! Admissions are now open for the new session.', '2026-07-09 17:18:39'),
(2, 'Welcome to Higher Education Academy I RATHA YATRA -2026 SPECIAL OPPORTUNITY I Admissions Available Now 2026-28', '2026-07-12 11:43:56'),
(3, 'Welcome to Higher Education Academy I B.ED ,M.ED, B.P.ED ,D.P.ED,HINDI B.ED & SANSKRIT B.ED I Admissions Available Now 2026-28', '2026-07-24 22:45:09');

-- --------------------------------------------------------

--
-- Table structure for table `subcourse`
--

CREATE TABLE `subcourse` (
  `id` int(11) NOT NULL,
  `collegetypeid` int(11) NOT NULL,
  `subcourse` varchar(300) NOT NULL,
  `details` longtext NOT NULL,
  `image` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subcourse`
--

INSERT INTO `subcourse` (`id`, `collegetypeid`, `subcourse`, `details`, `image`) VALUES
(3, 1, 'BBA / BBM in Computer Science', 'Focuses on IT fundamentals, software systems, data analysis, and business technology.', '1770448065_Untitled.png'),
(4, 1, 'Hospital Management', 'Covers healthcare administration, hospital operations, and medical management systems.', '1770448135_Untitled.png'),
(5, 1, 'Design Management', 'Combines creativity with business strategy, branding, and product design leadership.', '1770447919_Untitled.png'),
(6, 2, 'Civil Engineering', 'Civil Engineering deals with planning, designing, constructing, and maintaining infrastructure such as buildings, roads, bridges, and water systems. It plays a vital role in urban development and offers stable career opportunities in both government and private sectors.', '1770448742_civil-engineer-ss2470319003.webp'),
(7, 3, 'Structural Engineering', 'Structural Engineering specializes in designing and analyzing structures such as buildings, bridges, and towers to ensure strength, stability, and safety under all loads and conditions.', '1770449233_structural_engineer.jpg'),
(10, 2, 'Mechanical Engineering', 'Mechanical Engineering focuses on the design, manufacturing, and maintenance of machines and mechanical systems. It combines principles of physics and materials science and offers wide career opportunities in industries like automotive, manufacturing, energy, and aerospace.', '1770448987_ME-111.jpg'),
(11, 3, 'Highway Technology', 'Highway Technology focuses on the planning, design, construction, and maintenance of roads and highways to ensure safe, efficient, and durable transportation systems.', '1770449368_download.jpg'),
(12, 5, 'Master of Computer Application (MCA)', 'Master of Computer Application (MCA) is a postgraduate program focused on software development, programming, and computer systems, preparing graduates for careers in IT, software engineering, and technology management.', '1770449585_MCA.png'),
(13, 6, 'Intellectual Property Law', 'Intellectual Property Law is a specialized law course that deals with the legal protection of inventions, trademarks, copyrights, and patents, helping safeguard creative and innovative work.', '1770449853_Intellectual-Property-Rights-in-India-1280x720-1.jpg'),
(14, 6, 'General Law', 'General Law covers the fundamental principles of legal systems, including civil, criminal, constitutional, and administrative law, providing a broad foundation for legal practice and public service.', '1770450024_General-Law-Course.jpg'),
(15, 7, 'Environmental Law', 'Environmental Law focuses on laws and regulations that protect the environment, control pollution, and promote sustainable use of natural resources.', '1770450207_images.jpg'),
(16, 7, 'Labor Law', 'Labor Law deals with the legal rights and duties of employers and employees, covering wages, working conditions, industrial relations, and workplace safety.', '1770450311_Capture-48.jpg'),
(17, 8, 'Office Management', 'Office Management deals with the efficient handling of daily administrative work in an organization. It involves organizing office activities, managing staff, records, communication, and resources to ensure smooth operations. Proper office management improves productivity, saves time, and supports overall business efficiency.', '1770453662_Office-management-2-2048.webp'),
(18, 8, 'Taxation', 'Taxation is the system through which the government collects money from individuals and businesses to fund public services and development. It includes different types of taxes such as income tax, corporate tax, and indirect taxes. Proper understanding of taxation helps ensure legal compliance and effective financial planning.', '1770453749_Taxation-img.jpg'),
(19, 9, 'Entrepreneurship', 'Entrepreneurship is the ability to identify business opportunities and turn ideas into successful ventures. It involves innovation, risk-taking, and effective management of resources to create value. Entrepreneurs contribute to economic growth by generating employment, introducing new ideas, and solving real-world problems. Through creativity and determination, entrepreneurship encourages self-reliance and long-term business growth.', '1770455146_1697114187603.jpg'),
(20, 9, 'International Business', 'International Business refers to trade and business activities conducted across national borders. It includes the exchange of goods, services, technology, and capital between different countries. By operating globally, businesses gain access to new markets, resources, and customers, while contributing to economic growth and international cooperation.', '1770455274_International-Business-Management.webp'),
(21, 10, 'General Medicine', 'General Medicine is a branch of medical science focused on the prevention, diagnosis, and treatment of a wide range of diseases in adults. It deals with common health problems, chronic illnesses, and overall patient care without surgical intervention, emphasizing accurate diagnosis and long-term management.', '1770456087_Services-Facilities.jpg'),
(22, 11, 'Human Anatomy', 'Human Anatomy is the study of the structure of the human body. It explains the organization of organs, tissues, and systems and how they are arranged to support normal body functions and overall health.', '1770456241_the-human-body-diagram.jpg'),
(23, 11, ' Ayurveda', 'Ayurveda is an ancient system of medicine that focuses on maintaining health through natural therapies, balanced diet, and lifestyle practices. It emphasizes harmony between the body, mind, and spirit to prevent disease and promote overall well-being.', '1770456318_TR-3.webp'),
(24, 12, 'General Dentistry', 'General Dentistry focuses on the prevention, diagnosis, and treatment of common oral health issues. It includes routine check-ups, cleaning, fillings, and basic dental care to maintain healthy teeth and gums.', '1770456463_images (1).jpg'),
(25, 13, 'Oral Radiology', '\r\n**Oral Radiology** is a dental specialty that uses imaging techniques such as X-rays to diagnose diseases of the teeth, jaws, and surrounding structures. It helps in accurate treatment planning and early detection of oral conditions.\r\n', '1770456587_oral-diagnosis-and-radiology-28257_b.webp'),
(26, 13, 'Endodontics', 'Endodontics is a branch of dentistry concerned with the diagnosis and treatment of dental pulp and root canal-related problems. It focuses on saving natural teeth by treating infections and injuries inside the tooth.', '1770456691_What-is-Endodontics-Understanding-the-Basics-scaled.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `university`
--

CREATE TABLE `university` (
  `id` int(11) NOT NULL,
  `university_name` varchar(100) NOT NULL,
  `university_photo` varchar(200) NOT NULL,
  `university_details` varchar(5000) NOT NULL,
  `logo` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `university`
--

INSERT INTO `university` (`id`, `university_name`, `university_photo`, `university_details`, `logo`) VALUES
(1, 'ANDHRA KESARI UNIVERSITY ', 'AKU-Photos-4-3-1024x512.png', 'Andhra Kesari University (AKU) is a public state university in Ongole, Andhra Pradesh, established on January 11, 2022. Named after the prominent freedom fighter Tanguturi Prakasam Pantulu (the first chief minister of Andhra State), the university offers over 300 undergraduate, postgraduate, and diploma courses across five constituent colleges and four campuses.', 'images (15).jpeg'),
(2, 'ACHARYA NAGARJUNA UNIVERSITY', '9c577aaafce826ae40f27dd6b2651841.jpg', 'Acharya Nagarjuna University (ANU) is a premier state public university in Guntur, Andhra Pradesh, established in 1976. Located on a 300-acre campus on NH-16 between Vijayawada and Guntur, it holds an A+ NAAC grade and offers 39 departments for UG, PG, and technical courses.', 'emblem.jpg'),
(4, 'RAYALASEEMA UNIVERSITY ', '1754304716phpGzCfzt.jpeg', 'Rayalaseema University, established in 2008 in Kurnool, Andhra Pradesh, is a NAAC-B accredited state university. Originating from a 1977 Sri Venkateswara University PG center, it provides undergraduate, postgraduate, and doctoral programs across Engineering, Science, Commerce, and Management, with placements in top IT companies.', 'images (16).jpeg'),
(5, 'BR.AMBEDKAR UNIVERSITY ', 'versity.jpg', 'Dr. B.R. Ambedkar University, Srikakulam (BRAU) is a state university in Etcherla, Andhra Pradesh. Established in 2008, it spans a 195-acre campus and offers over 50 UG, PG, and Ph.D. programs across 22 departments in Arts, Science, Engineering, Law, and Management.', 'images (17).jpeg'),
(6, 'DAKSHINA BHARAT HINDI PRACHAR SABHA, MADRAS', 'images (18).jpeg', 'The Dakshina Bharat Hindi Prachar Sabha was founded in 1918 by Mahatma Gandhi to promote Hindi in South India. Its headquarters are in T. Nagar, Chennai (Madras). It is an institution of national importance, declared by Parliament.', 'loginLogo (1).png'),
(7, 'GURU JAMBHESHWAR UNIVERSITY  OF SCIENCE & TECHNOLOGY', 'orig_origgju-116826816401683330113_1683765189.jpg', 'Guru Jambheshwar University of Science and Technology (GJUS&T) is a premier state university located in Hisar, Haryana. Established in 1995, it is named after the 15th-century saint and environmentalist, Guru Jambheshwar Ji Maharaj. The university is accredited with an A+ Grade by NAAC and offers a wide range of undergraduate, postgraduate, and Ph.D. programs with a strong focus on technology, pharmacy, environmental studies, and management.', 'FB_IMG_1783555022290.jpg'),
(8, 'MATS UNIVERSITY ', 'images (20).jpeg', 'MATS UNIVERSITY Founded in 2006, MATS University is a prominent private university located in Raipur, Chhattisgarh. NAAC A+ UNIVERSITY,It offers over 50 UG, PG, and Diploma courses across engineering, law, and management', 'unnamed (1).jpg'),
(9, 'CHHATRAPATI SHAHU JI MAHARAJ UNIVERSITY', 'COVER-IMAGE_KdMDouCF2.jpeg', 'Chhatrapati Shahu Ji Maharaj University (CSJMU),NAAC A++ UNIVERSITY formerly Kanpur University, is a prominent public state university located in Kanpur, Uttar Pradesh. Established in 1966, it spans a 264-acre campus and affiliates over 900 colleges across 11 districts, catering to hundreds of thousands of students.', 'images.png'),
(11, 'VIDYASAGAR UNIVERSITY ', 'IMG-20260726-WA0074.jpg', 'Vidyasagar University is a public state research university located in Midnapore, West Bengal. Established on September 29, 1981, it was named after the iconic educator and social reformer Pandit Iswar Chandra Vidyasagar.', 'IMG-20260726-WA0075.jpg');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `adminregisteer`
--
ALTER TABLE `adminregisteer`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `colleges`
--
ALTER TABLE `colleges`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `collegetype`
--
ALTER TABLE `collegetype`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact`
--
ALTER TABLE `contact`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `images`
--
ALTER TABLE `images`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notices`
--
ALTER TABLE `notices`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `short_notices`
--
ALTER TABLE `short_notices`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subcourse`
--
ALTER TABLE `subcourse`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `university`
--
ALTER TABLE `university`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `adminregisteer`
--
ALTER TABLE `adminregisteer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `colleges`
--
ALTER TABLE `colleges`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `collegetype`
--
ALTER TABLE `collegetype`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `contact`
--
ALTER TABLE `contact`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `images`
--
ALTER TABLE `images`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `notices`
--
ALTER TABLE `notices`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `short_notices`
--
ALTER TABLE `short_notices`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `subcourse`
--
ALTER TABLE `subcourse`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `university`
--
ALTER TABLE `university`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
