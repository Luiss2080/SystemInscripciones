-- Seeder: registrations_seeder (14 registros)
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

INSERT INTO public.registrations (id, event_id, attendee_name, attendee_email, attendee_phone, attendee_occupation, attendee_organization, status, attended_at, created_at, updated_at, deleted_at) VALUES
	('db18fb25-b2ad-46f3-8500-ed6bdab0d233', '0e6fd490-e756-49a6-a09d-c91d8fa224d8', 'Carlos Mendoza Quispe', 'carlos.mendoza@example.com', '+591 71234567', 'Software Developer', 'Tech Innovations Bolivia', 'CONFIRMED', NULL, '2026-11-12 17:07:47.911', '2026-11-13 15:07:47.936', NULL),
	('15fcea7a-6ccb-4fa2-a6ed-d74481508dd7', '0e6fd490-e756-49a6-a09d-c91d8fa224d8', 'Valeria Rojas Torrico', 'valeria.rojas@cloudlabs.bo', '+591 72481902', 'Site Reliability Engineer', 'CloudLabs Andina', 'ATTENDED', '2026-11-13 09:07:47.911', '2026-11-11 15:07:47.911', '2026-11-13 15:07:47.961', NULL),
	('af178d71-a8bb-4cf1-883d-fecb042ff98f', '0e6fd490-e756-49a6-a09d-c91d8fa224d8', 'Diego Fernández Mamani', 'diego.fernandez@fintech.bo', '+591 76512034', 'Backend Engineer', 'Banca Digital Sur', 'ATTENDED', '2026-11-13 11:07:47.911', '2026-11-11 19:07:47.911', '2026-11-13 15:07:47.965', NULL),
	('f1ae65e3-fc88-485f-8c53-89cdcaad57e2', '0e6fd490-e756-49a6-a09d-c91d8fa224d8', 'Sofía Camacho Gutiérrez', 'sofia.camacho@uni.edu.bo', '+591 70941283', 'DevOps Junior', 'Facultad de Sistemas', 'CONFIRMED', NULL, '2026-11-12 21:07:47.911', '2026-11-13 15:07:47.968', NULL),
	('be21cb46-940f-4f0a-b00e-66e9d6179a32', '1fcff4bd-10ab-4582-b8bd-79fdeebc7ba9', 'Mateo Siles Justiniano', 'mateo.siles@secops.bo', '+591 78114509', 'AppSec Analyst', 'CiberDefensa SA', 'ATTENDED', '2026-11-13 12:07:47.911', '2026-11-12 03:07:47.911', '2026-11-13 15:07:47.971', NULL),
	('f663a370-a381-43d7-9941-059fd186a3a3', '1fcff4bd-10ab-4582-b8bd-79fdeebc7ba9', 'Lucía Paredes Vargas', 'lucia.paredes@apiworks.dev', '+591 71590234', 'Tech Lead Node.js', 'APIWorks Studio', 'CONFIRMED', NULL, '2026-11-13 00:07:47.911', '2026-11-13 15:07:47.975', NULL),
	('f6c8ca39-5121-4897-b856-0f8ad98f4410', '1fcff4bd-10ab-4582-b8bd-79fdeebc7ba9', 'Andrés Zeballos Suárez', 'andres.zeballos@consultora.bo', '+591 73409812', 'Full Stack Developer', 'Nexo Digital', 'PENDING_PAYMENT', NULL, '2026-11-13 10:07:47.911', '2026-11-13 15:07:47.978', NULL),
	('196c48d0-c971-43e5-bc4a-b7d0024925c4', 'efe20156-2f57-4cd2-8f01-524fe3c63ca9', 'Camila Antezana Morales', 'camila.antezana@ia-research.org', '+591 74920115', 'AI Platform Engineer', 'Lab IA Bolivia', 'ATTENDED', '2026-11-13 13:07:47.911', '2026-11-12 13:07:47.911', '2026-11-13 15:07:47.98', NULL),
	('69e6ed9a-85ee-46b4-b66e-058dc37db25a', 'efe20156-2f57-4cd2-8f01-524fe3c63ca9', 'Gabriel Arce Chávez', 'gabriel.arce@ingenieria.tech', '+591 77623019', 'Systems Architect', 'CoreSystems', 'CONFIRMED', NULL, '2026-11-13 05:07:47.911', '2026-11-13 15:07:47.983', NULL),
	('ce8fc2e6-f27f-4899-967a-124db778b7da', '74995a95-1ceb-4d8c-bdb7-6c4d46af3fb2', 'Natalia Salvatierra Cruz', 'natalia.salvatierra@enterprise.bo', '+591 75234890', 'Senior Software Engineer', 'Fintech Nacional', 'CONFIRMED', NULL, '2026-11-13 07:07:47.911', '2026-11-13 15:07:47.985', NULL),
	('97489223-2e3a-4cfa-89f1-31abcd92dd0f', '74995a95-1ceb-4d8c-bdb7-6c4d46af3fb2', 'Rodrigo Paz Loayza', 'rodrigo.paz@startup.io', '+591 72091845', 'Backend Lead', 'AndesCloud', 'PENDING_PAYMENT', NULL, '2026-11-13 12:07:47.911', '2026-11-13 15:07:47.987', NULL),
	('096dd13a-a01a-4dfd-8589-fa9d1fde886b', '9e133c80-0dae-40bd-ab85-2ea99bd5c061', 'Mariana Guzmán Ortiz', 'mariana.guzman@observability.dev', '+591 79812044', 'Platform Engineer', 'KubeOps Latam', 'ATTENDED', '2026-11-13 14:07:47.911', '2026-11-12 19:07:47.911', '2026-11-13 15:07:47.99', NULL),
	('9e991aa0-0981-40de-a0f4-13efbf82c796', '9e133c80-0dae-40bd-ab85-2ea99bd5c061', 'Jorge Quiroga Hinojosa', 'jorge.quiroga@telecom.bo', '+591 71190455', 'Network & Cloud Admin', 'RedTel Ingeniería', 'PENDING_PAYMENT', NULL, '2026-11-13 14:07:47.911', '2026-11-13 15:07:47.993', NULL),
	('ad935616-da6d-4315-b0a3-d7597666ac42', '836e9be5-afac-43a3-a832-180c0b9b4859', 'Elena Céspedes Mendoza', 'elena.cespedes@edgeweb.dev', '+591 76340129', 'Frontend Architect', 'EdgeWeb Lab', 'CONFIRMED', NULL, '2026-11-13 13:07:47.911', '2026-11-13 15:07:47.995', NULL);
