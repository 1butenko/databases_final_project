-- Schema for the final project. Runs automatically on first container start.
\set ON_ERROR_STOP on

CREATE SCHEMA IF NOT EXISTS app;
DO $$ BEGIN
    EXECUTE format('ALTER DATABASE %I SET search_path = app, public', current_database());
END $$;
SET search_path = app, public;

-- Replace with the real tables once the scenario is chosen.
CREATE TABLE IF NOT EXISTS app.healthcheck (
    id         integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    note       text        NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now()
);
