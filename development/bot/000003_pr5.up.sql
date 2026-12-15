-- Create "memory_conversation" table
CREATE TABLE "memory_conversation" ("id" bigint NOT NULL GENERATED ALWAYS AS IDENTITY, "feature" text NOT NULL, "user_id" bigint NOT NULL, "channel_id" bigint NULL, "message_url" text NOT NULL DEFAULT '', "thread_url" text NOT NULL DEFAULT '', "question" text NOT NULL, "answer" text NOT NULL DEFAULT '', "created_at" timestamptz NOT NULL DEFAULT now(), "search" tsvector NULL GENERATED ALWAYS AS (to_tsvector('simple'::regconfig, ((question || ' '::text) || answer))) STORED, PRIMARY KEY ("id"));
-- Create index "memory_conversation_created_at" to table: "memory_conversation"
CREATE INDEX "memory_conversation_created_at" ON "memory_conversation" ("created_at");
-- Create index "memory_conversation_search" to table: "memory_conversation"
CREATE INDEX "memory_conversation_search" ON "memory_conversation" USING gin ("search");
-- Create index "memory_conversation_user_id_created_at" to table: "memory_conversation"
CREATE INDEX "memory_conversation_user_id_created_at" ON "memory_conversation" ("user_id", "created_at");
