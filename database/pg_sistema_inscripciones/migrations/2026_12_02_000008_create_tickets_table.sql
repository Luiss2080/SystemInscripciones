-- Migration: create_tickets_table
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

CREATE TABLE public.tickets (
    id text NOT NULL,
    registration_id text NOT NULL,
    ticket_code text NOT NULL,
    qr_hash text NOT NULL,
    issued_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT tickets_pkey PRIMARY KEY (id);

CREATE INDEX tickets_qr_hash_idx ON public.tickets USING btree (qr_hash);

CREATE UNIQUE INDEX tickets_qr_hash_key ON public.tickets USING btree (qr_hash);

CREATE UNIQUE INDEX tickets_registration_id_key ON public.tickets USING btree (registration_id);

CREATE UNIQUE INDEX tickets_ticket_code_key ON public.tickets USING btree (ticket_code);

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT tickets_registration_id_fkey FOREIGN KEY (registration_id) REFERENCES public.registrations(id) ON UPDATE CASCADE ON DELETE CASCADE;
