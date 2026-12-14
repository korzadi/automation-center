CREATE TABLE IF NOT EXISTS messages(
 id text PRIMARY KEY, sender text NOT NULL, subject text NOT NULL, category text NOT NULL,
 created_at timestamptz NOT NULL DEFAULT now());
CREATE TABLE IF NOT EXISTS blocked_terms(term text PRIMARY KEY CHECK(length(trim(term))>=3));
CREATE TABLE IF NOT EXISTS moderation_log(
 id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY, chat_id bigint NOT NULL, user_id bigint NOT NULL,
 term text NOT NULL, created_at timestamptz NOT NULL DEFAULT now());
