-- Seeder: _prisma_migrations_seeder (1 registros)
-- Base: sistema_inscripciones (PostgreSQL)
SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

INSERT INTO public._prisma_migrations (id, checksum, finished_at, migration_name, logs, rolled_back_at, started_at, applied_steps_count) VALUES
	('d41d5e64-c038-419f-9f55-2e2fdba8fbc9', '1d2531cc6118655b2e7559c2b3d1675bf7cfe65a1d7c1d5464ab2ee3ae717e2f', '2026-11-09 11:11:29.041922-04', '20261109151128_init', NULL, NULL, '2026-11-09 11:11:28.940025-04', 1);
