-- Modify "memory_incident" table
ALTER TABLE "memory_incident" DROP COLUMN "resolved_by", ADD COLUMN "resolved_by_id" bigint NULL;
-- Modify "memory_note" table
ALTER TABLE "memory_note" DROP COLUMN "author", ADD COLUMN "author_id" bigint NULL;
