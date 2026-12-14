CREATE TABLE IF NOT EXISTS projects(
  id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  slug text NOT NULL UNIQUE, name text NOT NULL);
CREATE TABLE IF NOT EXISTS contents(
  id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  project_id bigint NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
  title text NOT NULL, url text NOT NULL, source text NOT NULL, topic text NOT NULL,
  published_at timestamptz NOT NULL DEFAULT now(), sent_at timestamptz,
  status text NOT NULL DEFAULT 'pending' CHECK (status IN ('pending','publishing','published','failed')),
  attempts int NOT NULL DEFAULT 0,
  UNIQUE(project_id,url));
CREATE INDEX IF NOT EXISTS contents_queue ON contents(project_id,status,published_at DESC);
CREATE TABLE IF NOT EXISTS errors(
  id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  workflow text NOT NULL, message text NOT NULL, created_at timestamptz NOT NULL DEFAULT now());
INSERT INTO projects(slug,name) VALUES('vytron','VYTRON') ON CONFLICT DO NOTHING;
