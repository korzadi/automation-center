ALTER TABLE contents ADD COLUMN IF NOT EXISTS summary text;
ALTER TABLE contents ADD COLUMN IF NOT EXISTS updated_at timestamptz NOT NULL DEFAULT now();
CREATE OR REPLACE FUNCTION touch() RETURNS trigger LANGUAGE plpgsql AS $$BEGIN NEW.updated_at=now(); RETURN NEW; END$$;
CREATE OR REPLACE TRIGGER contents_touch BEFORE UPDATE ON contents FOR EACH ROW EXECUTE FUNCTION touch();
CREATE TABLE IF NOT EXISTS publications(
 content_id bigint REFERENCES contents(id) ON DELETE CASCADE, network text NOT NULL,
 status text NOT NULL DEFAULT 'publishing' CHECK(status IN('publishing','published','failed')),
 created_at timestamptz NOT NULL DEFAULT now(), PRIMARY KEY(content_id,network));
CREATE TABLE IF NOT EXISTS ai_providers(
 role text PRIMARY KEY CHECK(role IN('primary','fallback')), base_url text NOT NULL, model text NOT NULL);
CREATE TABLE IF NOT EXISTS ai_usage(
 id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY, model text, tokens int NOT NULL DEFAULT 0,
 created_at timestamptz NOT NULL DEFAULT now());
CREATE TABLE IF NOT EXISTS budgets(id int PRIMARY KEY DEFAULT 1 CHECK(id=1), daily_tokens int NOT NULL);
INSERT INTO budgets(daily_tokens) VALUES(20000) ON CONFLICT DO NOTHING;
