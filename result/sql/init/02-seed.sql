-- Synthetic seed data. Runs after 01-schema.sql on first container start.
\set ON_ERROR_STOP on
SET search_path = app, public;

INSERT INTO app.healthcheck (note) VALUES ('database initialised');
