-- =====================================================================
-- Flyway Migration V160: Guest Login Support & Candidate Resume JSON
--
-- 1. Adds 'guest' to authuser.role ENUM
-- 2. Adds candidate.is_guest flag (default 0)
-- 3. Adds candidate.resume_json (JSON NULL)
-- =====================================================================

-- 1. Allow 'guest' role in authuser
ALTER TABLE `authuser`
    MODIFY COLUMN `role` ENUM('admin', 'employee', 'candidate', 'guest') NULL DEFAULT 'candidate';

-- 2. Add candidate.is_guest if not already present
SET @col_exists := (
    SELECT COUNT(*)
    FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = 'candidate'
      AND COLUMN_NAME = 'is_guest'
);
SET @sql := IF(
    @col_exists = 0,
    'ALTER TABLE `candidate` ADD COLUMN `is_guest` TINYINT(1) NOT NULL DEFAULT 0',
    'SELECT 1'
);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 3. Add candidate.resume_json if not already present
SET @col_exists := (
    SELECT COUNT(*)
    FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = 'candidate'
      AND COLUMN_NAME = 'resume_json'
);
SET @sql := IF(
    @col_exists = 0,
    'ALTER TABLE `candidate` ADD COLUMN `resume_json` JSON NULL',
    'SELECT 1'
);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;