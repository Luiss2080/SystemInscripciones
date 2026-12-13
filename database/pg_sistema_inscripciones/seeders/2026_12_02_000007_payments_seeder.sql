-- Seeder: payments_seeder (7 registros)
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

INSERT INTO public.payments (id, registration_id, amount, proof_file_url, status, verified_at, created_at, updated_at) VALUES
	('e0ae9177-002c-49f7-9c01-b01ec8007e96', 'be21cb46-940f-4f0a-b00e-66e9d6179a32', 60.00, NULL, 'APPROVED', '2026-11-12 03:07:47.911', '2026-11-13 15:07:47.971', '2026-11-13 15:07:47.971'),
	('f42fbbf9-5292-4e31-950d-1411066b3525', 'f663a370-a381-43d7-9941-059fd186a3a3', 60.00, NULL, 'APPROVED', '2026-11-13 00:07:47.911', '2026-11-13 15:07:47.975', '2026-11-13 15:07:47.975'),
	('fa931ba3-240d-4ac2-b8ec-29309ee27341', 'f6c8ca39-5121-4897-b856-0f8ad98f4410', 60.00, NULL, 'PENDING', NULL, '2026-11-13 15:07:47.978', '2026-11-13 15:07:47.978'),
	('80f50723-4744-42b3-94b9-4ff581194ff2', 'ce8fc2e6-f27f-4899-967a-124db778b7da', 120.00, NULL, 'APPROVED', '2026-11-13 07:07:47.911', '2026-11-13 15:07:47.985', '2026-11-13 15:07:47.985'),
	('88baa8b4-205b-4de5-8f34-0538e4e45432', '97489223-2e3a-4cfa-89f1-31abcd92dd0f', 120.00, NULL, 'PENDING', NULL, '2026-11-13 15:07:47.987', '2026-11-13 15:07:47.987'),
	('c2f90726-5f7d-4d09-a6a4-75c13dca7239', '096dd13a-a01a-4dfd-8589-fa9d1fde886b', 80.00, NULL, 'APPROVED', '2026-11-12 19:07:47.911', '2026-11-13 15:07:47.99', '2026-11-13 15:07:47.99'),
	('7aadf2f0-61c7-4350-8a81-7fd1c0567301', '9e991aa0-0981-40de-a0f4-13efbf82c796', 80.00, NULL, 'PENDING', NULL, '2026-11-13 15:07:47.993', '2026-11-13 15:07:47.993');
