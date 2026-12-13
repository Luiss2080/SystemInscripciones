-- Seeder: event_resources_seeder (3 registros)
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

INSERT INTO public.event_resources (id, event_id, title, url, resource_type, created_at) VALUES
	('f2e013df-3e83-485c-86dd-747b1ae4710c', '0e6fd490-e756-49a6-a09d-c91d8fa224d8', 'Repositorio GitHub del Taller', 'https://github.com/ingeniero-tech/workshop-k8s-microservices', 'GITHUB', '2026-11-13 15:07:47.914'),
	('7242a641-e9cd-443a-9e74-153aaa8c2aeb', '0e6fd490-e756-49a6-a09d-c91d8fa224d8', 'Guía de Instalación y Prerrequisitos', 'https://docs.ingeniero.tech/k8s-setup', 'SLIDES', '2026-11-13 15:07:47.914'),
	('1770ce02-b09b-45c6-b8ef-263734238d92', '1fcff4bd-10ab-4582-b8bd-79fdeebc7ba9', 'Laboratorio Práctico OWASP Sandbox', 'https://github.com/ingeniero-tech/owasp-api-hardening-lab', 'GITHUB', '2026-11-13 15:07:47.926');
