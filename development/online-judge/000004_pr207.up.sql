-- Modify "judge_language" table
ALTER TABLE `judge_language` ADD COLUMN `is_disable` bool NOT NULL DEFAULT 0;
