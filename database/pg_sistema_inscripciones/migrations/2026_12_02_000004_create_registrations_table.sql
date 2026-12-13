-- Migration: create_registrations_table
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

CREATE TABLE public.registrations (
    id text NOT NULL,
    event_id text NOT NULL,
    attendee_name text NOT NULL,
    attendee_email text NOT NULL,
    attendee_phone text NOT NULL,
    attendee_occupation text NOT NULL,
    attendee_organization text,
    status text DEFAULT 'CONFIRMED'::text NOT NULL,
    attended_at timestamp(3) without time zone,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL,
    deleted_at timestamp(3) without time zone
);

ALTER TABLE ONLY public.registrations
    ADD CONSTRAINT registrations_pkey PRIMARY KEY (id);

CREATE INDEX registrations_attendee_email_idx ON public.registrations USING btree (attendee_email);

CREATE UNIQUE INDEX registrations_event_id_attendee_email_key ON public.registrations USING btree (event_id, attendee_email);

CREATE INDEX registrations_status_idx ON public.registrations USING btree (status);

ALTER TABLE ONLY public.registrations
    ADD CONSTRAINT registrations_event_id_fkey FOREIGN KEY (event_id) REFERENCES public.events(id) ON UPDATE CASCADE ON DELETE RESTRICT;
