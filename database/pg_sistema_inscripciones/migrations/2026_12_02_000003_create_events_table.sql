-- Migration: create_events_table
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

CREATE TABLE public.events (
    id text NOT NULL,
    title text NOT NULL,
    slug text NOT NULL,
    description text NOT NULL,
    syllabus text,
    requirements text,
    event_type text DEFAULT 'WORKSHOP'::text NOT NULL,
    modality text DEFAULT 'VIRTUAL'::text NOT NULL,
    location_or_url text,
    start_date timestamp(3) without time zone NOT NULL,
    end_date timestamp(3) without time zone NOT NULL,
    max_capacity integer NOT NULL,
    price numeric(10,2) DEFAULT 0 NOT NULL,
    currency text DEFAULT 'BOB'::text NOT NULL,
    academic_hours integer DEFAULT 4 NOT NULL,
    status text DEFAULT 'OPEN'::text NOT NULL,
    speaker_id text,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL,
    deleted_at timestamp(3) without time zone
);

ALTER TABLE ONLY public.events
    ADD CONSTRAINT events_pkey PRIMARY KEY (id);

CREATE UNIQUE INDEX events_slug_key ON public.events USING btree (slug);

CREATE INDEX events_start_date_idx ON public.events USING btree (start_date);

CREATE INDEX events_status_idx ON public.events USING btree (status);

ALTER TABLE ONLY public.events
    ADD CONSTRAINT events_speaker_id_fkey FOREIGN KEY (speaker_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE SET NULL;
