-- DDL: Creating table with integrity constraints

-- Role: the set of roles that a user can hold, like author, reviewer, administrator etc.
CREATE TABLE Role (
  role_id INT AUTO_INCREMENT,
  role_name VARCHAR(50) NOT NULL,
  CONSTRAINT pk_role PRIMARY KEY (role_id),
  CONSTRAINT uq_role_name UNIQUE (role_name)
);

-- Users: people who authors, locks, reviews, approved, or owns document, product, platform and projects
CREATE TABLE Users (
  user_id INT AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL,
  role_id INT NOT NULL,
  CONSTRAINT pk_users PRIMARY KEY (user_id),
  CONSTRAINT uq_users_email UNIQUE (email),
  CONSTRAINT fk_users_role FOREIGN KEY (role_id) REFERENCES Role(role_id)
);

-- Product: a car model and configuration
CREATE TABLE Product (
  product_id VARCHAR(10),
  name VARCHAR(100) NOT NULL,
  family VARCHAR(50),
  type VARCHAR(50),
  standard VARCHAR(10),
  year INT,
  product_type ENUM('Civil','Military') NOT NULL,
  created_by INT NOT NULL,
  created_on DATE NOT NULL,
  status  ENUM('Active','Deprecated','Archived') NOT NULL DEFAULT 'Active',
  CONSTRAINT pk_product PRIMARY KEY (product_id),
  CONSTRAINT fk_product_creator FOREIGN KEY (created_by) REFERENCES Users(user_id)
);

-- ProductOption: a configurable option belonging to a Product
CREATE TABLE ProductOption (
  option_id INT AUTO_INCREMENT,
  product_id VARCHAR(10) NOT NULL,
  option_name VARCHAR(50) NOT NULL,
  data_type   ENUM('Enum','Boolean','Text') NOT NULL,
  CONSTRAINT pk_productoption PRIMARY KEY (option_id),
  CONSTRAINT fk_productoption_product FOREIGN KEY (product_id) REFERENCES Product(product_id),
  CONSTRAINT uq_productoption UNIQUE (product_id, option_name)
);

-- ProductOptionValue: valid values for a ProductOption
CREATE TABLE ProductOptionValue (
  option_value_id INT AUTO_INCREMENT,
  option_id INT NOT NULL,
  option_value    VARCHAR(50) NOT NULL,
  CONSTRAINT pk_productoptionvalue PRIMARY KEY (option_value_id),
  CONSTRAINT fk_productoptionvalue_option FOREIGN KEY (option_id) REFERENCES ProductOption(option_id),
  CONSTRAINT uq_productoptionvalue UNIQUE (option_id, option_value)
);

-- Platform: a simulator hardware or software configuration
CREATE TABLE Platform (
  platform_id VARCHAR(10),
  name VARCHAR(100) NOT NULL,
  version VARCHAR(10),
  year INT,
  tech_level      ENUM('low','medium','high'),
  support_4d BOOLEAN,
  platform_type   ENUM('Civil','Military') NOT NULL,
  created_by INT NOT NULL,
  created_on DATE NOT NULL,
  status        ENUM('Active','Deprecated','Archived') NOT NULL DEFAULT 'Active',
  CONSTRAINT pk_platform PRIMARY KEY (platform_id),
  CONSTRAINT fk_platform_creator FOREIGN KEY (created_by) REFERENCES Users(user_id)
);

-- PlatformOption: a configurable option belonging to one Platform
CREATE TABLE PlatformOption (
  option_id INT AUTO_INCREMENT,
  platform_id VARCHAR(10) NOT NULL,
  option_name VARCHAR(50) NOT NULL,
  data_type       ENUM('Enum','Boolean') NOT NULL,
  CONSTRAINT pk_platformoption PRIMARY KEY (option_id),
  CONSTRAINT fk_platformoption_platform FOREIGN KEY (platform_id) REFERENCES Platform(platform_id),
  CONSTRAINT uq_platformoption UNIQUE (platform_id, option_name)
);

-- PlatformOptionValue: valid values for a PlatformOption
CREATE TABLE PlatformOptionValue (
  option_value_id INT AUTO_INCREMENT,
  option_id INT NOT NULL,
  option_value VARCHAR(50) NOT NULL,
  CONSTRAINT pk_platformoptionvalue PRIMARY KEY (option_value_id),
  CONSTRAINT fk_platformoptionvalue_option FOREIGN KEY (option_id) REFERENCES PlatformOption(option_id),
  CONSTRAINT uq_platformoptionvalue UNIQUE (option_id, option_value)
);

-- Document: a reusable content unit, links to either a product or a platform
CREATE TABLE Document (
  document_id INT AUTO_INCREMENT,
  doc_code VARCHAR(20) NOT NULL,
  document_name VARCHAR(150) NOT NULL,
  description VARCHAR(255),
  product_id VARCHAR(10) NULL,
  platform_id VARCHAR(10) NULL,
  created_by INT NOT NULL,
  created_on DATE NOT NULL,
  CONSTRAINT pk_document PRIMARY KEY (document_id),
  CONSTRAINT uq_document_doccode UNIQUE (doc_code),
  CONSTRAINT fk_document_product FOREIGN KEY (product_id) REFERENCES Product(product_id),
  CONSTRAINT fk_document_platform FOREIGN KEY (platform_id) REFERENCES Platform(platform_id),
  CONSTRAINT fk_document_creator FOREIGN KEY (created_by) REFERENCES Users(user_id),
  CONSTRAINT chk_document_owner CHECK ((product_id IS NOT NULL AND platform_id IS NULL) OR(product_id IS NULL AND platform_id IS NOT NULL))
);

-- DocumentLock: history of every lock and unlock operation on a Document
CREATE TABLE DocumentLock (
  lock_id INT AUTO_INCREMENT,
  document_id INT NOT NULL,
  locked_by INT NOT NULL,
  locked_at DATETIME NOT NULL,
  unlocked_at DATETIME NULL,
  CONSTRAINT pk_documentlock PRIMARY KEY (lock_id),
  CONSTRAINT fk_documentlock_document FOREIGN KEY (document_id) REFERENCES Document(document_id),
  CONSTRAINT fk_documentlock_user FOREIGN KEY (locked_by) REFERENCES Users(user_id)
);

-- DocumentRow: the stable identity of a row within a Document which row_id never changes across versions, only its content might change.
CREATE TABLE DocumentRow (
  row_id VARCHAR(10),
  document_id INT NOT NULL,
  row_type      ENUM('H1','H2','TEXT','ACTION') NOT NULL,
  CONSTRAINT pk_documentrow PRIMARY KEY (row_id),
  CONSTRAINT fk_documentrow_document FOREIGN KEY (document_id) REFERENCES Document(document_id)
);

-- Version: an immutable snapshot of a Document at a point in time.
CREATE TABLE Version (
  version_id VARCHAR(20),
  document_id INT NOT NULL,
  version_no INT NOT NULL,
  created_by INT NOT NULL,
  created_on DATE NOT NULL,
  status          ENUM('Draft','InReview','Approved','Rejected') NOT NULL DEFAULT 'Draft',
  release_id VARCHAR(20) NULL,
  CONSTRAINT pk_version PRIMARY KEY (version_id),
  CONSTRAINT uq_version_release UNIQUE (release_id),
  CONSTRAINT uq_version_docno UNIQUE (document_id, version_no),
  CONSTRAINT fk_version_document FOREIGN KEY (document_id) REFERENCES Document(document_id),
  CONSTRAINT fk_version_creator FOREIGN KEY (created_by) REFERENCES Users(user_id),
  CONSTRAINT chk_version_release CHECK ((status = 'Approved' AND release_id IS NOT NULL) OR (status <> 'Approved'))
);

-- RowContent: the actual content of one DocumentRow within one Version
CREATE TABLE RowContent (
  row_content_id INT AUTO_INCREMENT,
  row_id VARCHAR(10) NOT NULL,
  version_id VARCHAR(20) NOT NULL,
  order_num INT NOT NULL,
  content VARCHAR(500),
  observation VARCHAR(255),
  condition_expr VARCHAR(255),
  row_comment VARCHAR(255),
  CONSTRAINT pk_rowcontent PRIMARY KEY (row_content_id),
  CONSTRAINT uq_rowcontent UNIQUE (row_id, version_id),
  CONSTRAINT fk_rowcontent_row FOREIGN KEY (row_id) REFERENCES DocumentRow(row_id),
  CONSTRAINT fk_rowcontent_version FOREIGN KEY (version_id) REFERENCES Version(version_id)
);

-- ChangeLog: audit trail of every add, edit, delete or reorder action per Version
CREATE TABLE ChangeLog (
  change_log_id   INT AUTO_INCREMENT,
  version_id      VARCHAR(20) NOT NULL,
  row_id          VARCHAR(10) NULL,
  change_type     ENUM('ADD','EDIT','DELETE','REORDER') NOT NULL,
  changed_by      INT NOT NULL,
  changed_at      DATETIME NOT NULL,
  CONSTRAINT pk_changelog PRIMARY KEY (change_log_id),
  CONSTRAINT fk_changelog_version FOREIGN KEY (version_id) REFERENCES Version(version_id),
  CONSTRAINT fk_changelog_row FOREIGN KEY (row_id) REFERENCES DocumentRow(row_id),
  CONSTRAINT fk_changelog_user FOREIGN KEY (changed_by) REFERENCES Users(user_id)
);

-- ApprovalTask: links a Version to the User reviewing it, with the outcome
CREATE TABLE ApprovalTask (
  approval_task_id INT AUTO_INCREMENT,
  version_id VARCHAR(20) NOT NULL,
  reviewer_id INT NOT NULL,
  comments VARCHAR(500),
  outcome             ENUM('Pending','Approved','Rejected') NOT NULL DEFAULT 'Pending',
  reviewed_at DATETIME NULL,
  CONSTRAINT pk_approvaltask PRIMARY KEY (approval_task_id),
  CONSTRAINT fk_approvaltask_version FOREIGN KEY (version_id) REFERENCES Version(version_id),
  CONSTRAINT fk_approvaltask_reviewer FOREIGN KEY (reviewer_id) REFERENCES Users(user_id)
);

-- Project: a client's order, combine one Product configure and one Platform configure
CREATE TABLE Project (
  project_id VARCHAR(20),
  project_name VARCHAR(150) NOT NULL,
  client_name VARCHAR(150) NOT NULL,
  product_id VARCHAR(10) NOT NULL,
  platform_id VARCHAR(10) NOT NULL,
  owner_id INT NOT NULL,
  start_date DATE NOT NULL,
  status VARCHAR(30) NOT NULL DEFAULT 'In Configuration',
  created_on DATE NOT NULL,
  last_updated DATE NOT NULL,
  CONSTRAINT pk_project PRIMARY KEY (project_id),
  CONSTRAINT fk_project_product FOREIGN KEY (product_id) REFERENCES Product(product_id),
  CONSTRAINT fk_project_platform FOREIGN KEY (platform_id) REFERENCES Platform(platform_id),
  CONSTRAINT fk_project_owner FOREIGN KEY (owner_id) REFERENCES Users(user_id)
);

-- ProjectProductOptionSelection: the value a Project chose for each ProductOption.
CREATE TABLE ProjectProductOptionSelection (
  project_id VARCHAR(20) NOT NULL,
  option_id INT NOT NULL,
  option_value_id INT NULL,
  selected_value VARCHAR(50) NULL,
  CONSTRAINT pk_ppos PRIMARY KEY (project_id, option_id),
  CONSTRAINT fk_ppos_project FOREIGN KEY (project_id) REFERENCES Project(project_id),
  CONSTRAINT fk_ppos_option FOREIGN KEY (option_id) REFERENCES ProductOption(option_id),
  CONSTRAINT fk_ppos_value FOREIGN KEY (option_value_id) REFERENCES ProductOptionValue(option_value_id),
  CONSTRAINT chk_ppos_onevalue CHECK ((option_value_id IS NOT NULL AND selected_value IS NULL) OR (option_value_id IS NULL AND selected_value IS NOT NULL))
);

-- ProjectPlatformOptionSelection: the value a Project chose for each PlatformOption.
CREATE TABLE ProjectPlatformOptionSelection (
  project_id VARCHAR(20) NOT NULL,
  option_id INT NOT NULL,
  option_value_id INT NOT NULL,
  CONSTRAINT pk_ppls PRIMARY KEY (project_id, option_id),
  CONSTRAINT fk_ppls_project FOREIGN KEY (project_id) REFERENCES Project(project_id),
  CONSTRAINT fk_ppls_option FOREIGN KEY (option_id) REFERENCES PlatformOption(option_id),
  CONSTRAINT fk_ppls_value FOREIGN KEY (option_value_id) REFERENCES PlatformOptionValue(option_value_id)
);

-- ProjectDocumentVersion: The specific Version (releaseID) a Project deploys
CREATE TABLE ProjectDocumentVersion (
  project_id VARCHAR(20) NOT NULL,
  version_id VARCHAR(20) NOT NULL,
  CONSTRAINT pk_pdv PRIMARY KEY (project_id, version_id),
  CONSTRAINT fk_pdv_project FOREIGN KEY (project_id) REFERENCES Project(project_id),
  CONSTRAINT fk_pdv_version FOREIGN KEY (version_id) REFERENCES Version(version_id)
);

-- TestResult: outcome of one testing result of Company or Client phase 
CREATE TABLE TestResult (
  test_result_id INT AUTO_INCREMENT,
  project_id VARCHAR(20) NOT NULL,
  row_content_id INT NOT NULL,
  phase           ENUM('Company','Client') NOT NULL,
  result          ENUM('Pass','Fail','N/A') NOT NULL,
  tested_by INT NOT NULL,
  tested_at DATETIME NOT NULL,
  CONSTRAINT pk_testresult PRIMARY KEY (test_result_id),
  CONSTRAINT fk_testresult_project FOREIGN KEY (project_id) REFERENCES Project(project_id),
  CONSTRAINT fk_testresult_rowcontent FOREIGN KEY (row_content_id) REFERENCES RowContent(row_content_id),
  CONSTRAINT fk_testresult_tester FOREIGN KEY (tested_by) REFERENCES Users(user_id)
);

-- Notification: alerts a User about a lock, review request, or project event. The related_entity_id is intentionally NOT a foreign key: it can point to a Document, Version, or Project depending on related_entity_type.
CREATE TABLE Notification (
  notification_id INT AUTO_INCREMENT,
  user_id INT NOT NULL,
  related_entity_type ENUM('Document','Version','Project') NOT NULL,
  related_entity_id VARCHAR(20) NOT NULL,
  message VARCHAR(255) NOT NULL,
  created_at DATETIME NOT NULL,
  is_read BOOLEAN NOT NULL DEFAULT FALSE,
  CONSTRAINT pk_notification PRIMARY KEY (notification_id),
  CONSTRAINT fk_notification_user FOREIGN KEY (user_id) REFERENCES Users(user_id)
);




