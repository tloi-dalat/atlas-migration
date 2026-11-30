-- Modify "judge_language" table
ALTER TABLE `judge_language` ADD COLUMN `is_disabled` bool NOT NULL DEFAULT 0;
