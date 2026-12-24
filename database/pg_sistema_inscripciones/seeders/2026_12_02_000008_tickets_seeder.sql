-- Seeder: tickets_seeder (14 registros)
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

INSERT INTO public.tickets (id, registration_id, ticket_code, qr_hash, issued_at) VALUES
	('e605f20f-c0b4-4f2e-9c4f-045a0389a2a3', 'db18fb25-b2ad-46f3-8500-ed6bdab0d233', 'TCK-ENG-84920', 'hash-ticket-carlos-mendoza-84920', '2026-11-13 15:07:47.936'),
	('fef2ef61-ecfe-49ad-93df-7d6e0db5b604', '15fcea7a-6ccb-4fa2-a6ed-d74481508dd7', 'TCK-ENG-84921', 'hash-ticket-valeria-rojas-84921', '2026-11-13 15:07:47.961'),
	('3953ec82-9e94-4342-aa4f-6c0af67073cb', 'af178d71-a8bb-4cf1-883d-fecb042ff98f', 'TCK-ENG-84922', 'hash-ticket-diego-fernandez-84922', '2026-11-13 15:07:47.965'),
	('6c28a0dc-dee8-452b-b12b-60a25dcb02e4', 'f1ae65e3-fc88-485f-8c53-89cdcaad57e2', 'TCK-ENG-84923', 'hash-ticket-sofia-camacho-84923', '2026-11-13 15:07:47.968'),
	('1992e7f4-13f3-4f3c-a5b6-87d59688a2cf', 'be21cb46-940f-4f0a-b00e-66e9d6179a32', 'TCK-ENG-84924', 'hash-ticket-mateo-siles-84924', '2026-11-13 15:07:47.971'),
	('7ab711af-5aeb-440b-8f67-4041e8844a66', 'f663a370-a381-43d7-9941-059fd186a3a3', 'TCK-ENG-84925', 'hash-ticket-lucia-paredes-84925', '2026-11-13 15:07:47.975'),
	('c7dc0d10-3ddc-4b2d-a834-437ff3d65ef2', 'f6c8ca39-5121-4897-b856-0f8ad98f4410', 'TCK-ENG-84926', 'hash-ticket-andres-zeballos-84926', '2026-11-13 15:07:47.978'),
	('79841369-f6d0-4fca-8b99-7ecc1021df59', '196c48d0-c971-43e5-bc4a-b7d0024925c4', 'TCK-ENG-84927', 'hash-ticket-camila-antezana-84927', '2026-11-13 15:07:47.98'),
	('0cdb5f43-65e3-4fcb-99d5-5316ad77d311', '69e6ed9a-85ee-46b4-b66e-058dc37db25a', 'TCK-ENG-84928', 'hash-ticket-gabriel-arce-84928', '2026-11-13 15:07:47.983'),
	('d0991e21-7617-4e99-95ac-aef72c63ed1a', 'ce8fc2e6-f27f-4899-967a-124db778b7da', 'TCK-ENG-84929', 'hash-ticket-natalia-salvatierra-84929', '2026-11-13 15:07:47.985'),
	('0f0c42ff-125f-4da3-87f4-671dcd0260d1', '97489223-2e3a-4cfa-89f1-31abcd92dd0f', 'TCK-ENG-84930', 'hash-ticket-ruben-ejemplo-84930', '2026-11-13 15:07:47.987'),
	('94ff5ac4-fee3-4685-bba9-643858a5b725', '096dd13a-a01a-4dfd-8589-fa9d1fde886b', 'TCK-ENG-84931', 'hash-ticket-mariana-guzman-84931', '2026-11-13 15:07:47.99'),
	('4307b966-8738-46aa-af28-0493252f12c5', '9e991aa0-0981-40de-a0f4-13efbf82c796', 'TCK-ENG-84932', 'hash-ticket-julia-muestra-84932', '2026-11-13 15:07:47.993'),
	('e8e2f687-d064-41f7-8e55-369ada7a19a2', 'ad935616-da6d-4315-b0a3-d7597666ac42', 'TCK-ENG-84933', 'hash-ticket-elena-cespedes-84933', '2026-11-13 15:07:47.995');
