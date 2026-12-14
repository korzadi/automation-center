ALTER TABLE projects ADD COLUMN IF NOT EXISTS telegram_chat text;
UPDATE projects SET telegram_chat='@VytronCommunity' WHERE slug='vytron' AND telegram_chat IS NULL;
CREATE TABLE IF NOT EXISTS feeds(project_id bigint NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
 source text NOT NULL, url text NOT NULL, topic text NOT NULL, PRIMARY KEY(project_id,url));
INSERT INTO feeds SELECT p.id,f.* FROM projects p,(VALUES
 ('OpenAI News','https://openai.com/news/rss.xml','ia'),
 ('The Verge','https://www.theverge.com/rss/index.xml','tecnologia'),
 ('BleepingComputer','https://www.bleepingcomputer.com/feed/','ciberseguridad')) f(s,u,t)
 WHERE p.slug='vytron' ON CONFLICT DO NOTHING;
CREATE TABLE IF NOT EXISTS campaigns(id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 project_id bigint NOT NULL REFERENCES projects(id) ON DELETE CASCADE, message text NOT NULL CHECK(length(message)<=4000),
 send_at timestamptz NOT NULL, status text NOT NULL DEFAULT 'scheduled' CHECK(status IN('scheduled','sending','sent','failed')));
CREATE TABLE IF NOT EXISTS tasks(id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 project_id bigint NOT NULL REFERENCES projects(id) ON DELETE CASCADE, title text NOT NULL,
 due_date date NOT NULL, done boolean NOT NULL DEFAULT false);
CREATE TABLE IF NOT EXISTS media_queue(id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 network text NOT NULL CHECK(network IN('instagram','youtube','tiktok')), media_url text NOT NULL CHECK(media_url LIKE 'https://%'),
 caption text NOT NULL, status text NOT NULL DEFAULT 'pending' CHECK(status IN('pending','publishing','published','failed')));
CREATE TABLE IF NOT EXISTS audit_log(id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY, table_name text NOT NULL,
 action text NOT NULL, db_user text NOT NULL DEFAULT current_user, data jsonb, created_at timestamptz NOT NULL DEFAULT now());
CREATE OR REPLACE FUNCTION audit() RETURNS trigger LANGUAGE plpgsql AS $f$BEGIN
 INSERT INTO audit_log(table_name,action,data) VALUES(TG_TABLE_NAME,TG_OP,to_jsonb(CASE WHEN TG_OP='DELETE' THEN OLD ELSE NEW END)); RETURN NULL; END$f$;
CREATE OR REPLACE TRIGGER a_projects AFTER INSERT OR UPDATE OR DELETE ON projects FOR EACH ROW EXECUTE FUNCTION audit();
CREATE OR REPLACE TRIGGER a_feeds AFTER INSERT OR UPDATE OR DELETE ON feeds FOR EACH ROW EXECUTE FUNCTION audit();
CREATE OR REPLACE TRIGGER a_campaigns AFTER INSERT OR UPDATE OR DELETE ON campaigns FOR EACH ROW EXECUTE FUNCTION audit();
