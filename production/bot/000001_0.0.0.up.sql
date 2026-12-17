-- Create "memory_conversation" table
CREATE TABLE "memory_conversation" ("id" bigint NOT NULL GENERATED ALWAYS AS IDENTITY, "feature" text NOT NULL, "user_id" bigint NOT NULL, "channel_id" bigint NULL, "message_url" text NOT NULL DEFAULT '', "thread_url" text NOT NULL DEFAULT '', "question" text NOT NULL, "answer" text NOT NULL DEFAULT '', "created_at" timestamptz NOT NULL DEFAULT now(), "search" tsvector NULL GENERATED ALWAYS AS (to_tsvector('simple'::regconfig, ((question || ' '::text) || answer))) STORED, PRIMARY KEY ("id"));
-- Create index "memory_conversation_created_at" to table: "memory_conversation"
CREATE INDEX "memory_conversation_created_at" ON "memory_conversation" ("created_at");
-- Create index "memory_conversation_search" to table: "memory_conversation"
CREATE INDEX "memory_conversation_search" ON "memory_conversation" USING gin ("search");
-- Create index "memory_conversation_user_id_created_at" to table: "memory_conversation"
CREATE INDEX "memory_conversation_user_id_created_at" ON "memory_conversation" ("user_id", "created_at");
-- Create "memory_incident" table
CREATE TABLE "memory_incident" ("id" bigint NOT NULL GENERATED ALWAYS AS IDENTITY, "title" text NOT NULL, "alertnames" text NOT NULL DEFAULT '', "namespaces" text NOT NULL DEFAULT '', "symptoms" text NOT NULL DEFAULT '', "cause" text NOT NULL DEFAULT '', "fix" text NOT NULL DEFAULT '', "failed_attempts" text NOT NULL DEFAULT '', "commands" text NOT NULL DEFAULT '', "resolved_by_id" bigint NULL, "thread_url" text NOT NULL DEFAULT '', "started_at" timestamptz NULL, "resolved_at" timestamptz NOT NULL DEFAULT now(), "updated_at" timestamptz NOT NULL DEFAULT now(), "search" tsvector NULL GENERATED ALWAYS AS (to_tsvector('simple'::regconfig, ((((((((((((title || ' '::text) || alertnames) || ' '::text) || namespaces) || ' '::text) || symptoms) || ' '::text) || cause) || ' '::text) || fix) || ' '::text) || commands))) STORED, PRIMARY KEY ("id"));
-- Create index "memory_incident_resolved_at" to table: "memory_incident"
CREATE INDEX "memory_incident_resolved_at" ON "memory_incident" ("resolved_at");
-- Create index "memory_incident_search" to table: "memory_incident"
CREATE INDEX "memory_incident_search" ON "memory_incident" USING gin ("search");
-- Create "memory_note" table
CREATE TABLE "memory_note" ("id" bigint NOT NULL GENERATED ALWAYS AS IDENTITY, "text" text NOT NULL, "scope" text NOT NULL DEFAULT '', "author_id" bigint NULL, "source_url" text NOT NULL DEFAULT '', "created_at" timestamptz NOT NULL DEFAULT now(), "expires_at" timestamptz NULL, "search" tsvector NULL GENERATED ALWAYS AS (to_tsvector('simple'::regconfig, ((scope || ' '::text) || text))) STORED, PRIMARY KEY ("id"));
-- Create index "memory_note_expires_at" to table: "memory_note"
CREATE INDEX "memory_note_expires_at" ON "memory_note" ("expires_at");
-- Create index "memory_note_search" to table: "memory_note"
CREATE INDEX "memory_note_search" ON "memory_note" USING gin ("search");
