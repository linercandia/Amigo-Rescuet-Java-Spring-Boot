-- ============================================================
-- AnimalPlus — Database initialization script
-- Runs automatically on first PostgreSQL container startup.
-- animalplus_auth is created by the POSTGRES_DB env variable.
-- ============================================================

CREATE DATABASE animalplus_users;
CREATE DATABASE animalplus_publications;
CREATE DATABASE animalplus_media;

GRANT ALL PRIVILEGES ON DATABASE animalplus_auth TO animalplus;
GRANT ALL PRIVILEGES ON DATABASE animalplus_users TO animalplus;
GRANT ALL PRIVILEGES ON DATABASE animalplus_publications TO animalplus;
GRANT ALL PRIVILEGES ON DATABASE animalplus_media TO animalplus;
