-- Seeder: certificates_seeder (3 registros)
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

INSERT INTO public.certificates (id, registration_id, certificate_code, pdf_url, issued_at) VALUES
	('9ad5c7a4-1f18-41a8-99a2-c9b2b38df5f7', '15fcea7a-6ccb-4fa2-a6ed-d74481508dd7', 'CERT-2026-ENG-K8S01A', NULL, '2026-11-13 15:07:47.961'),
	('43fbcc01-3afa-496c-b9d4-69449ee5ed7d', 'be21cb46-940f-4f0a-b00e-66e9d6179a32', 'CERT-2026-ENG-SEC02B', NULL, '2026-11-13 15:07:47.971'),
	('c6133bbb-8804-4dfc-9ae0-8882bde9943f', '096dd13a-a01a-4dfd-8589-fa9d1fde886b', 'CERT-2026-ENG-OTL03C', NULL, '2026-11-13 15:07:47.99');
