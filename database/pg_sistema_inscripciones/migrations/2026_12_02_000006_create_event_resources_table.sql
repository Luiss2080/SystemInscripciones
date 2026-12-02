-- Migration: create_event_resources_table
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

SET default_tablespace = '';

SET default_table_access_method = heap;

CREATE TABLE public.event_resources (
    id text NOT NULL,
    event_id text NOT NULL,
    title text NOT NULL,
    url text NOT NULL,
    resource_type text DEFAULT 'GITHUB'::text NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

ALTER TABLE ONLY public.event_resources
    ADD CONSTRAINT event_resources_pkey PRIMARY KEY (id);

ALTER TABLE ONLY public.event_resources
    ADD CONSTRAINT event_resources_event_id_fkey FOREIGN KEY (event_id) REFERENCES public.events(id) ON UPDATE CASCADE ON DELETE CASCADE;
