CREATE TABLE IF NOT EXISTS leads(
 id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 email text NOT NULL UNIQUE CHECK(email ~ '^[^@ ]+@[^@ ]+\.[^@ ]+$' AND length(email)<=254),
 name text NOT NULL DEFAULT '' CHECK(length(name)<=120),
 message text NOT NULL DEFAULT '' CHECK(length(message)<=2000),
 consent_at timestamptz NOT NULL DEFAULT now());
