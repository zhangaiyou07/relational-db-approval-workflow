-- DML: Insert sample data
INSERT INTO Role (role_id, role_name) VALUES
(1, 'Author'),
(2, 'Reviewer'),
(3, 'Administrator'),
(4, 'Instructor'),
(5, 'ProjectManager');

INSERT INTO Users (user_id, name, email, role_id) VALUES
(1, 'John Smith',   'jsmith@example.com', 1),
(2, 'Maria Gomez',  'mgomez@example.com', 1),
(3, 'Tom Green',    'tgreen@example.com', 3),
(4, 'Amit Kumar',   'akumar@example.com', 3),
(5, 'Alice Nguyen', 'anguyen@example.com', 1),
(6, 'Raj Patel',    'rpatel@example.com', 2),
(7, 'Sarah Wong',   'swong@example.com', 4),
(8, 'David Lee',    'dlee@example.com', 5);

INSERT INTO Product (product_id, name, family, type, standard, year, product_type, created_by, created_on, status) VALUES
('P001', 'Honda CRV Sim 2019',   'Honda','SUV','2.1', 2019, 'Civil', 1, '2024-11-12', 'Active'),
('P002', 'Toyota Prius 2021',    'Toyota', 'Hatchback','3.0', 2021, 'Civil', 2, '2024-12-03', 'Active'),
('P003', 'Humvee Tactical 2020', 'AM General','Military Vehicle', '1.3', 2020, 'Military', 3, '2025-01-21', 'Archived'),
('P004', 'Audi Q7 Sim 2022',     'Audi', 'SUV','4.0', 2022, 'Civil', 4, '2025-02-11', 'Active'),
('P005', 'Ford Mustang 2018',    'Ford','Sports Car', '1.8', 2018, 'Civil', 1, '2023-09-19', 'Deprecated');

INSERT INTO ProductOption (option_id, product_id, option_name, data_type) VALUES
(1,  'P001', 'Engine',        'Enum'),
(2,  'P001', 'Transmission',  'Enum'),
(3,  'P001', 'AC',     'Boolean'),
(4,  'P001', 'Seat Material', 'Enum'),
(5,  'P001', 'Infotainment',  'Enum'),
(6,  'P001', 'Color',         'Text'),
(7,  'P002', 'Engine',        'Enum'),
(8,  'P002', 'Color',         'Text'),
(9,  'P002', 'AC',            'Boolean'),
(10, 'P003', 'Engine',        'Enum'),
(11, 'P003', 'Armor',         'Boolean'),
(12, 'P004', 'Engine',        'Enum'),
(13, 'P004', 'Transmission',  'Enum'),
(14, 'P004', 'Infotainment',  'Enum'),
(15, 'P005', 'Engine',        'Enum'),
(16, 'P005', 'Transmission',  'Enum'),
(17, 'P005', 'Color',         'Text');

INSERT INTO ProductOptionValue (option_value_id, option_id, option_value) VALUES
(1,'1','gas'),(2,'1','hybrid'),(3,'1','electric'),
(4,'2','automatic'),(5,'2','manual'),
(6,'3','true'),(7,'3','false'),
(8,'4','leather'),(9,'4','fabric'),
(10,'5','basic'),(11,'5','advanced'),
(12,'7','gas'),(13,'7','hybrid'),
(14,'9','true'),(15,'9','false'),
(16,'10','diesel'),(17,'10','gas'),
(18,'11','true'),(19,'11','false'),
(20,'12','gas'),(21,'12','hybrid'),(22,'12','electric'),
(23,'13','automatic'),(24,'13','manual'),
(25,'14','basic'),(26,'14','advanced'),
(27,'15','V6'),(28,'15','V8'),
(29,'16','automatic'),(30,'16','manual');

INSERT INTO Platform (platform_id, name, version, year, tech_level, support_4d, platform_type, created_by, created_on, status) VALUES
('PLT001', 'ACME SimCore Basic', '1.0', 2018, 'low',    FALSE, 'Civil', 4, '2023-05-10', 'Active'),
('PLT002', 'ACME SimCore Pro',   '2.0', 2021, 'high',   TRUE,  'Civil', 4, '2025-01-05', 'Active'),
('PLT003', 'ACME SimCore Mil',   '1.5', 2020, 'medium', FALSE, 'Military', 3, '2024-03-15', 'Active'),
('PLT004', 'ACME SimCore Lite',  '1.2', 2022, 'low',    FALSE, 'Civil', 2, '2024-06-20', 'Deprecated'),
('PLT005', 'ACME SimCore Elite', '3.0', 2023, 'high',   TRUE,  'Civil', 5, '2025-04-01', 'Active');

INSERT INTO PlatformOption (option_id, platform_id, option_name, data_type) VALUES
(1,  'PLT001', '4D',              'Boolean'),
(2,  'PLT001', 'Tech Level',      'Enum'),
(3,  'PLT002', '4D',              'Boolean'),
(4,  'PLT002', 'Tech Level',      'Enum'),
(5,  'PLT002', 'Language Pack',   'Enum'),
(6,  'PLT002', 'Motion Platform', 'Boolean'),
(7,  'PLT003', '4D',              'Boolean'),
(8,  'PLT003', 'Tech Level',      'Enum'),
(9,  'PLT004', 'Tech Level',      'Enum'),
(10, 'PLT005', '4D',              'Boolean'),
(11, 'PLT005', 'Tech Level',      'Enum'),
(12, 'PLT005', 'Language Pack',   'Enum');

INSERT INTO PlatformOptionValue (option_value_id, option_id, option_value) VALUES
(1,'1','true'),(2,'1','false'),
(3,'2','low'),(4,'2','medium'),
(5,'3','true'),(6,'3','false'),
(7,'4','low'),(8,'4','medium'),(9,'4','high'),
(10,'5','en-US'),(11,'5','fr-CA'),(12,'5','de-DE'),
(13,'6','true'),(14,'6','false'),
(15,'7','true'),(16,'7','false'),
(17,'8','medium'),(18,'8','high'),
(19,'9','low'),(20,'9','medium'),
(21,'10','true'),(22,'10','false'),
(23,'11','medium'),(24,'11','high'),
(25,'12','en-US'),(26,'12','fr-CA');

INSERT INTO Document (document_id, doc_code, document_name, description, product_id, platform_id, created_by, created_on) VALUES
(1, 'ENG-01', 'Engine Start & Diagnostics', 'Procedures for ignition, hybrid/gas modes, and diagnostics', 'P001', NULL, 1, '2025-07-18'),
(2, 'CLI-02', 'Climate Control System', 'AC and airflow testing instructions','P001', NULL, 1, '2025-07-12'),
(3, 'SAFE-03', 'Safety Checks', 'Standard safety checklist and hazard protocols','P001', NULL, 5, '2025-07-16'),
(4, 'PLT-SETUP-01', 'Platform Initial Setup', 'Boot and power-on sequence for the simulator platform', NULL, 'PLT002', 2, '2025-08-01'),
(5, 'PLT-CAL-02','4D & Motion Calibration','4D sensor and motion base calibration steps', NULL, 'PLT002', 2, '2025-07-25'),
(6, 'TOY-ENG-01','Prius Hybrid Engine Guide',  'Hybrid start-up procedure for the Prius','P002', NULL, 2, '2025-07-30');

INSERT INTO DocumentLock (lock_id, document_id, locked_by, locked_at, unlocked_at) VALUES
(1, 1, 1, '2025-07-05 10:00:00', '2025-07-07 15:00:00'),
(2, 1, 5, '2025-07-10 09:00:00', '2025-07-12 17:00:00'),
(3, 1, 5, '2025-07-16 08:30:00', '2025-07-18 14:00:00'),
(4, 2, 1, '2025-07-20 09:00:00', NULL),
(5, 4, 2, '2025-08-01 11:00:00', '2025-08-01 16:00:00'),
(6, 3, 5, '2025-08-05 09:00:00', NULL);

INSERT INTO DocumentRow (row_id, document_id, row_type) VALUES
('r101', 1, 'H1'), ('r102', 1, 'TEXT'), ('r103', 1, 'ACTION'), ('r104', 1, 'ACTION'),
('r105', 1, 'ACTION'), ('r106', 1, 'H2'), ('r107', 1, 'TEXT'), ('r108', 1, 'H1'),
('r109', 1, 'TEXT'), ('r110', 1, 'ACTION'), ('r111', 1, 'ACTION'), ('r112', 1, 'ACTION'),
('r201', 2, 'H1'), ('r202', 2, 'ACTION'), ('r203', 2, 'ACTION'), ('r204', 2, 'ACTION'),
('r301', 3, 'H1'), ('r302', 3, 'ACTION'), ('r303', 3, 'ACTION'), ('r304', 3, 'ACTION'),
('r401', 4, 'H1'), ('r402', 4, 'ACTION'), ('r403', 4, 'ACTION'),
('r501', 5, 'H1'), ('r502', 5, 'ACTION'),
('r601', 6, 'H1'), ('r602', 6, 'ACTION');

INSERT INTO Version (version_id, document_id, version_no, created_by, created_on, status, release_id) VALUES
('V0-ENG-01', 1, 0, 1, '2025-06-30', 'Approved', 'R0-ENG-01'),
('V1-ENG-01', 1, 1, 5, '2025-07-07', 'Rejected', NULL),
('V2-ENG-01', 1, 2, 5, '2025-07-12', 'Approved', 'R2-ENG-01'),
('V3-ENG-01', 1, 3, 5, '2025-07-18', 'Approved', 'R3-ENG-01'),
('V0-CLI-02', 2, 0, 1, '2025-07-12', 'Approved', 'R0-CLI-02'),
('V1-CLI-02', 2, 1, 1, '2025-07-20', 'Draft',    NULL),
('V0-SAFE-03', 3, 0, 5, '2025-07-16', 'Approved', 'R0-SAFE-03'),
('V1-SAFE-03', 3, 1, 5, '2025-08-05', 'InReview', NULL),
('V0-PLTSETUP-01', 4, 0, 2, '2025-08-01', 'Approved', 'R0-PLTSETUP-01'),
('V0-PLTCAL-02', 5, 0, 2, '2025-07-25', 'Approved', 'R0-PLTCAL-02'),
('V0-TOYENG-01', 6, 0, 2, '2025-07-30', 'Approved', 'R0-TOYENG-01');

INSERT INTO RowContent (row_content_id, row_id, version_id, order_num, content, observation, condition_expr, row_comment) VALUES
-- V0-ENG-01 (9 rows, baseline)
(1,'r101','V0-ENG-01',1000,'Engine Start Procedure',NULL,NULL,NULL),
(2,'r102','V0-ENG-01',2000,'Turn the ignition key to ON position',NULL,NULL,NULL),
(3,'r103','V0-ENG-01',3000,'Check dashboard for battery indicator light','Should illuminate',NULL,NULL),
(4,'r104','V0-ENG-01',4000,'Start vehicle with hybrid system','Hybrid system initializes correctly','Engine = ''hybrid''',NULL),
(5,'r105','V0-ENG-01',5000,'Start vehicle with fuel injection','Fuel injection system activates','Engine = ''gas''',NULL),
(6,'r108','V0-ENG-01',8000,'Diagnostics',NULL,NULL,NULL),
(7,'r109','V0-ENG-01',9000,'Run onboard diagnostics',NULL,NULL,'Technician access only'),
(8,'r110','V0-ENG-01',10000,'Run 4D sensor calibration utility','Calibration successful','4D = true',NULL),
(9,'r112','V0-ENG-01',12000,'Run minimal diagnostics package','Basic checks complete','Tech Level = ''low''',NULL),
-- V1-ENG-01 (11 rows, rejected draft - new H2 section added)
(10,'r101','V1-ENG-01',1000,'Engine Start Procedure',NULL,NULL,NULL),
(11,'r102','V1-ENG-01',2000,'Turn the ignition key to ON position',NULL,NULL,NULL),
(12,'r103','V1-ENG-01',3000,'Check dashboard for battery indicator light','Should illuminate',NULL,NULL),
(13,'r104','V1-ENG-01',4000,'Start vehicle with hybrid system','Hybrid system initializes correctly','Engine = ''hybrid''',NULL),
(14,'r105','V1-ENG-01',5000,'Start vehicle with fuel injection','Fuel injection system activates','Engine = ''gas''',NULL),
(15,'r106','V1-ENG-01',6000,'Ignition Feedback Sensors',NULL,NULL,'Section added recently'),
(16,'r107','V1-ENG-01',7000,'Observe indicator light behavior post-start',NULL,NULL,NULL),
(17,'r108','V1-ENG-01',8000,'Diagnostics',NULL,NULL,NULL),
(18,'r109','V1-ENG-01',9000,'Run onboard diagnostics',NULL,NULL,'Technician access only'),
(19,'r110','V1-ENG-01',10000,'Run 4D sensor calibration utility','Calibration successful','4D = true',NULL),
(20,'r112','V1-ENG-01',12000,'Run minimal diagnostics package','Basic checks complete','Tech Level = ''low''',NULL),
-- V2-ENG-01 (12 rows, approved - feedback addressed, r111 added)
(21,'r101','V2-ENG-01',1000,'Engine Start Procedure',NULL,NULL,NULL),
(22,'r102','V2-ENG-01',2000,'Turn the ignition key to ON position',NULL,NULL,'User must wait 2 seconds'),
(23,'r103','V2-ENG-01',3000,'Check dashboard for battery indicator light','Should illuminate',NULL,NULL),
(24,'r104','V2-ENG-01',4000,'Start vehicle with hybrid system','Hybrid system initializes correctly','Engine = ''hybrid''',NULL),
(25,'r105','V2-ENG-01',5000,'Start vehicle with fuel injection','Fuel injection system activates','Engine = ''gas''',NULL),
(26,'r106','V2-ENG-01',6000,'Ignition Feedback Sensors',NULL,NULL,'Section added recently'),
(27,'r107','V2-ENG-01',7000,'Observe indicator light behavior post-start',NULL,NULL,'Confirm light turns off'),
(28,'r108','V2-ENG-01',8000,'Diagnostics',NULL,NULL,NULL),
(29,'r109','V2-ENG-01',9000,'Run onboard diagnostics',NULL,NULL,'Technician access only'),
(30,'r110','V2-ENG-01',10000,'Run 4D sensor calibration utility','Calibration successful','4D = true',NULL),
(31,'r111','V2-ENG-01',11000,'Run tech-level 3 diagnostics package','All tests pass in high-tier diagnostics','Tech Level = ''high''',NULL),
(32,'r112','V2-ENG-01',12000,'Run minimal diagnostics package','Basic checks complete','Tech Level = ''low''',NULL),
-- V3-ENG-01 (12 rows, approved, final polish - matches Figure 6/7 exactly)
(33,'r101','V3-ENG-01',1000,'Engine Start Procedure',NULL,NULL,NULL),
(34,'r102','V3-ENG-01',2000,'Turn the ignition key to ON position',NULL,NULL,'User must wait 2 seconds'),
(35,'r103','V3-ENG-01',3000,'Check dashboard for battery indicator light','Should illuminate',NULL,NULL),
(36,'r104','V3-ENG-01',4000,'Start vehicle with hybrid system','Hybrid system initializes correctly','Engine = ''hybrid''',NULL),
(37,'r105','V3-ENG-01',5000,'Start vehicle with fuel injection','Fuel injection system activates','Engine = ''gas''',NULL),
(38,'r106','V3-ENG-01',6000,'Ignition Feedback Sensors',NULL,NULL,'Section added recently'),
(39,'r107','V3-ENG-01',7000,'Observe indicator light behavior post-start',NULL,NULL,'Confirm light turns off'),
(40,'r108','V3-ENG-01',8000,'Diagnostics',NULL,NULL,NULL),
(41,'r109','V3-ENG-01',9000,'Run onboard diagnostics',NULL,NULL,'Technician access only'),
(42,'r110','V3-ENG-01',10000,'Run 4D sensor calibration utility','Calibration successful','4D = true','Take backup first'),
(43,'r111','V3-ENG-01',11000,'Run tech-level 3 diagnostics package','All tests pass in high-tier diagnostics','Tech Level = ''high''',NULL),
(44,'r112','V3-ENG-01',12000,'Run minimal diagnostics package','Basic checks complete','Tech Level = ''low''',NULL),
-- CLI-02: V0 (approved) and V1 (draft, one new row added)
(45,'r201','V0-CLI-02',1000,'Climate Control Test',NULL,NULL,NULL),
(46,'r202','V0-CLI-02',2000,'Turn on AC','Airflow should start within 3 seconds','AC = true',NULL),
(47,'r203','V0-CLI-02',3000,'Check airflow direction','Airflow follows selected vent mode',NULL,NULL),
(48,'r201','V1-CLI-02',1000,'Climate Control Test',NULL,NULL,NULL),
(49,'r202','V1-CLI-02',2000,'Turn on AC','Airflow should start within 3 seconds','AC = true',NULL),
(50,'r203','V1-CLI-02',3000,'Check airflow direction','Airflow follows selected vent mode',NULL,NULL),
(51,'r204','V1-CLI-02',4000,'Check heater output','Heater reaches target temperature within 60 seconds',NULL,'Newly added, pending review'),
-- SAFE-03: V0 (approved) and V1 (in review, one new row added)
(52,'r301','V0-SAFE-03',1000,'Pre-Drive Safety Checklist',NULL,NULL,NULL),
(53,'r302','V0-SAFE-03',2000,'Check seatbelt sensor','Warning light off when buckled',NULL,NULL),
(54,'r303','V0-SAFE-03',3000,'Check airbag light','Light turns off after self-test',NULL,NULL),
(55,'r301','V1-SAFE-03',1000,'Pre-Drive Safety Checklist',NULL,NULL,NULL),
(56,'r302','V1-SAFE-03',2000,'Check seatbelt sensor','Warning light off when buckled',NULL,NULL),
(57,'r303','V1-SAFE-03',3000,'Check airbag light','Light turns off after self-test',NULL,NULL),
(58,'r304','V1-SAFE-03',4000,'Check ABS warning light','Light turns off after self-test',NULL,'Newly added, pending review'),
-- PLT-SETUP-01: V0 (approved)
(59,'r401','V0-PLTSETUP-01',1000,'Platform Boot Sequence',NULL,NULL,NULL),
(60,'r402','V0-PLTSETUP-01',2000,'Power on platform','Boot completes within 90 seconds',NULL,NULL),
(61,'r403','V0-PLTSETUP-01',3000,'Calibrate motion base','Motion base returns to home position',NULL,NULL),
-- PLT-CAL-02: V0 (approved)
(62,'r501','V0-PLTCAL-02',1000,'4D & Motion Calibration',NULL,NULL,NULL),
(63,'r502','V0-PLTCAL-02',2000,'Run 4D calibration utility','Calibration successful','4D = true',NULL),
-- TOY-ENG-01: V0 (approved)
(64,'r601','V0-TOYENG-01',1000,'Prius Hybrid Start',NULL,NULL,NULL),
(65,'r602','V0-TOYENG-01',2000,'Start hybrid system','Hybrid system initializes correctly','Engine = ''hybrid''',NULL);

INSERT INTO ChangeLog (change_log_id, version_id, row_id, change_type, changed_by, changed_at) VALUES
(1, 'V1-ENG-01', 'r106', 'ADD',    5, '2025-07-07 09:15:00'),
(2, 'V1-ENG-01', 'r107', 'ADD',    5, '2025-07-07 09:20:00'),
(3, 'V2-ENG-01', 'r106', 'EDIT',   5, '2025-07-12 10:00:00'),
(4, 'V2-ENG-01', 'r111', 'ADD',    5, '2025-07-12 10:30:00'),
(5, 'V3-ENG-01', 'r110', 'EDIT',   5, '2025-07-18 08:45:00'),
(6, 'V3-ENG-01', 'r112', 'REORDER',5, '2025-07-18 09:00:00'),
(7, 'V1-CLI-02', 'r204', 'ADD',    1, '2025-07-20 09:30:00'),
(8, 'V1-SAFE-03','r304', 'ADD',    5, '2025-08-05 09:15:00');

INSERT INTO ApprovalTask (approval_task_id, version_id, reviewer_id, comments, outcome, reviewed_at) VALUES
(1, 'V0-ENG-01', 3, 'Looks good, matches baseline spec', 'Approved', '2025-06-30 16:00:00'),
(2, 'V1-ENG-01', 3, 'New Ignition Feedback Sensors section needs clearer pass/fail criteria', 'Rejected', '2025-07-08 11:00:00'),
(3, 'V2-ENG-01', 3, 'Feedback addressed, approved', 'Approved', '2025-07-12 15:30:00'),
(4, 'V3-ENG-01', 4, 'Final polish approved for release', 'Approved', '2025-07-18 17:00:00'),
(5, 'V0-CLI-02', 3, 'AC test steps verified', 'Approved', '2025-07-12 14:00:00'),
(6, 'V0-SAFE-03', 4, 'Safety checklist confirmed', 'Approved', '2025-07-16 13:00:00'),
(7, 'V1-SAFE-03', 4, NULL, 'Pending', NULL),
(8, 'V0-PLTSETUP-01', 3, 'Setup verified on Pro platform', 'Approved', '2025-08-01 16:30:00'),
(9, 'V0-PLTCAL-02', 4, 'Calibration steps confirmed', 'Approved', '2025-07-25 12:00:00'),
(10, 'V0-TOYENG-01', 3, 'Hybrid start steps verified', 'Approved', '2025-07-30 11:15:00');


INSERT INTO Project (project_id, project_name, client_name, product_id, platform_id, owner_id, start_date, status, created_on, last_updated) VALUES
('SIM-CRV-000', 'CRV Baseline Test',              'ACME Internal QA',        'P001', 'PLT001', 1, '2025-06-28', 'Completed',        '2025-06-28', '2025-06-30'),
('SIM-CRV-001', 'Red Arrow Hybrid Training System','Red Arrow Automotive Ltd.','P001', 'PLT002', 1, '2025-07-31', 'In Configuration', '2025-07-31', '2025-08-02'),
('SIM-CRV-002', 'Toyota Prius Certification',      'Toyota North America',    'P002', 'PLT002', 2, '2025-07-10', 'Active',           '2025-07-10', '2025-07-15'),
('SIM-CRV-003', 'AutoTech Canada Verification',    'AutoTech Canada',         'P001', 'PLT005', 5, '2025-07-20', 'Active',           '2025-07-20', '2025-07-21'),
('SIM-CRV-004', 'Mustang Track Day Prep',          'Apex Motorsport Team',    'P005', 'PLT004', 8, '2025-08-01', 'In Configuration', '2025-08-01', '2025-08-01'),
('SIM-CRV-005', 'Humvee Driver Certification',     'National Guard Training Div', 'P003', 'PLT003', 3, '2025-08-05', 'In Configuration', '2025-08-05', '2025-08-05');


INSERT INTO ProjectProductOptionSelection (project_id, option_id, option_value_id, selected_value) VALUES
('SIM-CRV-000', 1, 1, NULL),          -- Engine = gas
('SIM-CRV-000', 2, 4, NULL),          -- Transmission = automatic
('SIM-CRV-000', 3, 7, NULL),          -- AC = false
('SIM-CRV-001', 1, 2, NULL),          -- Engine = hybrid
('SIM-CRV-001', 2, 4, NULL),          -- Transmission = automatic
('SIM-CRV-001', 3, 6, NULL),          -- AC = true
('SIM-CRV-001', 4, 8, NULL),          -- Seat Material = leather
('SIM-CRV-001', 5, 11, NULL),         -- Infotainment = advanced
('SIM-CRV-001', 6, NULL, 'Red'),      -- Color = Red (Text option)
('SIM-CRV-002', 7, 13, NULL),         -- Engine = hybrid
('SIM-CRV-002', 8, NULL, 'Blue'),     -- Color = Blue
('SIM-CRV-003', 1, 2, NULL),          -- Engine = hybrid
('SIM-CRV-003', 2, 5, NULL),          -- Transmission = manual
('SIM-CRV-003', 3, 6, NULL),          -- AC = true
('SIM-CRV-003', 6, NULL, 'White'),    -- Color = White
('SIM-CRV-004', 15, 28, NULL),        -- Engine = V8
('SIM-CRV-004', 16, 30, NULL),        -- Transmission = manual
('SIM-CRV-004', 17, NULL, 'Yellow'),  -- Color = Yellow
('SIM-CRV-005', 10, 16, NULL),        -- Engine = diesel
('SIM-CRV-005', 11, 18, NULL);        -- Armor = true
 
 
 INSERT INTO ProjectPlatformOptionSelection (project_id, option_id, option_value_id) VALUES
('SIM-CRV-000', 1, 2),   -- 4D = false
('SIM-CRV-000', 2, 3),   -- Tech Level = low
('SIM-CRV-001', 3, 5),   -- 4D = true
('SIM-CRV-001', 4, 9),   -- Tech Level = high
('SIM-CRV-001', 5, 10),  -- Language Pack = en-US
('SIM-CRV-001', 6, 13),  -- Motion Platform = true
('SIM-CRV-002', 3, 5),   -- 4D = true
('SIM-CRV-002', 4, 8),   -- Tech Level = medium
('SIM-CRV-002', 5, 10),  -- Language Pack = en-US
('SIM-CRV-002', 6, 14),  -- Motion Platform = false
('SIM-CRV-003', 10, 21), -- 4D = true
('SIM-CRV-003', 11, 24), -- Tech Level = high
('SIM-CRV-003', 12, 26), -- Language Pack = fr-CA
('SIM-CRV-004', 9, 19),  -- Tech Level = low
('SIM-CRV-005', 7, 16),  -- 4D = false
('SIM-CRV-005', 8, 17);  -- Tech Level = medium



INSERT INTO ProjectDocumentVersion (project_id, version_id) VALUES
('SIM-CRV-000', 'V0-ENG-01'),
('SIM-CRV-001', 'V3-ENG-01'),
('SIM-CRV-001', 'V0-CLI-02'),
('SIM-CRV-001', 'V0-SAFE-03'),
('SIM-CRV-002', 'V0-TOYENG-01'),
('SIM-CRV-002', 'V0-PLTSETUP-01'),
('SIM-CRV-003', 'V3-ENG-01'),
('SIM-CRV-003', 'V0-PLTCAL-02');


INSERT INTO TestResult (test_result_id, project_id, row_content_id, phase, result, tested_by, tested_at) VALUES
(1,  'SIM-CRV-003', 35, 'Company', 'Pass', 5, '2025-07-19 10:00:00'),
(2,  'SIM-CRV-003', 36, 'Company', 'Pass', 5, '2025-07-19 10:05:00'),
(3,  'SIM-CRV-003', 42, 'Company', 'Pass', 5, '2025-07-19 10:10:00'),
(4,  'SIM-CRV-003', 43, 'Company', 'Pass', 5, '2025-07-19 10:15:00'),
(5,  'SIM-CRV-003', 44, 'Company', 'Pass', 5, '2025-07-19 10:20:00'),
(6,  'SIM-CRV-003', 35, 'Client',  'Pass', 7, '2025-07-21 09:00:00'),
(7,  'SIM-CRV-003', 36, 'Client',  'Fail', 7, '2025-07-21 09:05:00'),
(8,  'SIM-CRV-003', 42, 'Client',  'N/A',  7, '2025-07-21 09:10:00'),
(9,  'SIM-CRV-003', 43, 'Client',  'Pass', 7, '2025-07-21 09:15:00'),
(10, 'SIM-CRV-003', 44, 'Client',  'Pass', 7, '2025-07-21 09:20:00'),
(11, 'SIM-CRV-001', 35, 'Company', 'Pass', 1, '2025-07-19 14:00:00'),
(12, 'SIM-CRV-001', 36, 'Company', 'Pass', 1, '2025-07-19 14:05:00');


INSERT INTO Notification (notification_id, user_id, related_entity_type, related_entity_id, message, created_at, is_read) VALUES
(1, 4, 'Version',  'V1-ENG-01',   'Version V1-ENG-01 submitted for review',      '2025-07-07 09:25:00', TRUE),
(2, 4, 'Version',  'V1-SAFE-03',  'Version V1-SAFE-03 submitted for review',     '2025-08-05 09:20:00', FALSE),
(3, 1, 'Document', '2',           'Document CLI-02 is now locked',               '2025-07-20 09:00:00', TRUE),
(4, 5, 'Document', '3',           'Document SAFE-03 is now locked',              '2025-08-05 09:00:00', TRUE),
(5, 8, 'Project',  'SIM-CRV-004', 'Project SIM-CRV-004 is awaiting configuration','2025-08-01 08:00:00', FALSE),
(6, 3, 'Project',  'SIM-CRV-005', 'Project SIM-CRV-005 is awaiting configuration','2025-08-05 08:00:00', FALSE),
(7, 1, 'Version',  'V1-ENG-01',   'Version V1-ENG-01 was rejected',              '2025-07-08 11:05:00', TRUE);




