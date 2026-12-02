-- Seeder: users_seeder (5 registros)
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

INSERT INTO public.users (id, email, password_hash, full_name, role, created_at, updated_at, deleted_at) VALUES
	('e71147b3-dd38-406f-b059-31e0b0233c38', 'admin@ingeniero.tech', '$2b$10$VkdOJE1AWune5b28sskhSOf1Tg6lobd9FbUkklylxI5tAzLQRZgba', 'Ing. Alex Martínez - Systems Engineer & Cloud Architect', 'ADMIN', '2026-11-13 15:07:47.895', '2026-11-13 15:07:47.895', NULL),
	('330dcfaf-792b-4e5f-97e6-a8f32606bf19', 'docente@ingeniero.tech', '$2b$10$yQW4VITnY2i9xR2rIKelYeR/brvcvNDx4lRTcMivPkCOyzkbDXfIi', 'Dr. Carlos Siles - Cloud & Microservices Lead', 'SPEAKER', '2026-11-13 15:07:47.906', '2026-11-13 15:07:47.906', NULL),
	('9afb1328-9ce4-4547-9b96-19b4f83904c9', 'maria.torres@ingeniero.tech', '$2b$10$yQW4VITnY2i9xR2rIKelYeR/brvcvNDx4lRTcMivPkCOyzkbDXfIi', 'Ing. María Torres - DevSecOps & Security Auditor', 'SPEAKER', '2026-11-13 15:07:47.907', '2026-11-13 15:07:47.907', NULL),
	('70cff6ea-ac1a-44a4-859d-d85e1a097a28', 'staff@ingeniero.tech', '$2b$10$5.biX.s8Uq7L7BW7cgjkheIJ8DAbLE5y97vREnRezbr8/h6.pIbtq', 'Lic. Mariana Vega - Coordinadora de Acreditación & Puerta', 'STAFF', '2026-11-13 15:07:47.909', '2026-11-13 15:07:47.909', NULL),
	('986e734a-13f9-43c2-8027-3dcbc485771e', 'juan.logistica@ingeniero.tech', '$2b$10$5.biX.s8Uq7L7BW7cgjkheIJ8DAbLE5y97vREnRezbr8/h6.pIbtq', 'Tec. Juan Quispe - Operador de Escáner QR', 'STAFF', '2026-11-13 15:07:47.91', '2026-11-13 15:07:47.91', NULL);
