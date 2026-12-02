-- Seeder: events_seeder (6 registros)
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

INSERT INTO public.events (id, title, slug, description, syllabus, requirements, event_type, modality, location_or_url, start_date, end_date, max_capacity, price, currency, academic_hours, status, speaker_id, created_at, updated_at, deleted_at) VALUES
	('0e6fd490-e756-49a6-a09d-c91d8fa224d8', 'Taller Práctico: Arquitectura de Microservicios con Docker y Kubernetes', 'taller-microservicios-docker-kubernetes', 'Domina el diseño, contenerización y orquestación de aplicaciones backend modernas con multi-stage Docker builds, Services, Deployments en K8s y pipelines CI/CD.', '### Módulo 1: Fundamentos de Contenerización
- Multi-stage builds eficientes para Node.js y Go.
- Redes, volúmenes y variables seguras.

### Módulo 2: Orquestación con Kubernetes
- Control Plane, Pods, Deployments y ConfigMaps.
- Exposición con Ingress Controller y Rolling Updates.', 'Laptop con 8GB RAM, Docker Desktop, VS Code y terminal Linux/Git.', 'WORKSHOP', 'VIRTUAL', 'Google Meet (Enlace enviado al ticket digital)', '2026-11-18 18:00:00', '2026-11-18 22:00:00', 35, 0.00, 'BOB', 6, 'OPEN', '330dcfaf-792b-4e5f-97e6-a8f32606bf19', '2026-11-13 15:07:47.914', '2026-11-13 15:07:47.914', NULL),
	('1fcff4bd-10ab-4582-b8bd-79fdeebc7ba9', 'Masterclass: Seguridad Ofensiva y Endurecimiento OWASP Top 10 en APIs Node.js', 'masterclass-seguridad-apis-nodejs-owasp', 'Simula ataques éticos y blinda vulnerabilidades críticas en APIs modernas: SQL Injection, BOLA, JWT HttpOnly, Rate Limiting, CORS y saneamiento estricto.', '### Sesión 1: Vectores OWASP API Top 10
- Prevención real de BOLA e Inyección SQL/NoSQL.

### Sesión 2: Endurecimiento en Producción
- Cookies HttpOnly, CSP, Redis Rate Limiting y auditoría CI/CD.', 'Conocimientos intermedios de Node.js/TypeScript y cliente API REST.', 'WORKSHOP', 'HYBRID', 'Auditorio Central de Ingeniería & Streaming HD', '2026-11-24 15:00:00', '2026-11-24 20:00:00', 50, 60.00, 'BOB', 8, 'OPEN', '9afb1328-9ce4-4547-9b96-19b4f83904c9', '2026-11-13 15:07:47.926', '2026-11-13 15:07:47.926', NULL),
	('efe20156-2f57-4cd2-8f01-524fe3c63ca9', 'Conferencia Magistral: La Revolución de los Agentes de IA en Ingeniería de Software', 'conferencia-agentes-ia-ingenieria-software', 'Descubre cómo la IA agéntica y el Model Context Protocol (MCP) conectan LLMs con PostgreSQL, repositorios y flujos de Spec-Driven Development.', '### Keynote 1: Sistemas Multi-Agente y SDD
- Transición de asistentes simples a agentes autónomos verificados.

### Keynote 2: Servidores MCP en Producción
- Integración segura de herramientas, esquemas SQL y observabilidad.', 'Navegador web actualizado e interés en arquitectura de IA.', 'CONFERENCE', 'VIRTUAL', 'Transmisión Privada Interactiva', '2026-12-01 19:00:00', '2026-12-01 22:00:00', 250, 0.00, 'BOB', 4, 'OPEN', 'e71147b3-dd38-406f-b059-31e0b0233c38', '2026-11-13 15:07:47.929', '2026-11-13 15:07:47.929', NULL),
	('74995a95-1ceb-4d8c-bdb7-6c4d46af3fb2', 'Bootcamp: Clean Architecture, Domain-Driven Design y PostgreSQL 18', 'bootcamp-clean-architecture-ddd-postgresql', 'Construye un backend desacoplado de nivel empresarial aplicando entidades de dominio, DTOs con Zod, transacciones ACID e indexación avanzada en PostgreSQL.', '### Día 1: Modelado Táctico DDD & Prisma
- Agregados, casos de uso puros y puertos/adaptadores.

### Día 2: Rendimiento SQL & Consistencia
- Locks transaccionales, índices parciales y auditoría.', 'Experiencia previa con TypeScript y bases de datos relacionales.', 'BOOTCAMP', 'PRESENTIAL', 'Laboratorio B-204 • Facultad de Ingeniería de Sistemas', '2026-12-07 14:00:00', '2026-12-07 20:00:00', 30, 120.00, 'BOB', 12, 'OPEN', 'e71147b3-dd38-406f-b059-31e0b0233c38', '2026-11-13 15:07:47.931', '2026-11-13 15:07:47.931', NULL),
	('9e133c80-0dae-40bd-ab85-2ea99bd5c061', 'Taller Avanzado: Observabilidad Cloud Native con OpenTelemetry y Grafana', 'taller-observabilidad-opentelemetry-grafana', 'Instrumenta microservicios con métricas Prometheus, trazas distribuidas OpenTelemetry y tableros de alertas en tiempo real.', '### Módulo 1: Instrumentación Distribuida
- Spans, traces y correlación de logs JSON.

### Módulo 2: Dashboards & SLOs
- Alertamiento proactivo en Grafana y análisis de latencia p99.', 'Conocimientos básicos de Docker Compose y HTTP APIs.', 'WORKSHOP', 'HYBRID', 'Auditorio Tech Lab & Transmisión en Vivo', '2026-12-13 17:00:00', '2026-12-13 21:00:00', 40, 80.00, 'BOB', 6, 'OPEN', '330dcfaf-792b-4e5f-97e6-a8f32606bf19', '2026-11-13 15:07:47.933', '2026-11-13 15:07:47.933', NULL),
	('836e9be5-afac-43a3-a832-180c0b9b4859', 'Conferencia Técnica: Plataformas Next.js 16 y Seguridad Zero-Trust Edge', 'conferencia-nextjs-zero-trust-edge', 'Buenas prácticas de Server Actions seguras, renderizado híbrido de alto rendimiento y despliegue resiliente en arquitecturas modernas.', '### Sesión Única
- Server Components, validación en bordes y monitoreo de latencia.', 'Conocimientos generales de desarrollo web React/TypeScript.', 'CONFERENCE', 'VIRTUAL', 'Sala Virtual DevCon Stream', '2026-12-21 19:00:00', '2026-12-21 22:00:00', 180, 0.00, 'BOB', 3, 'OPEN', '9afb1328-9ce4-4547-9b96-19b4f83904c9', '2026-11-13 15:07:47.934', '2026-11-13 15:07:47.934', NULL);
