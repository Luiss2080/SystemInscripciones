-- Migration: create_certificates_table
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

CREATE TABLE public.certificates (
    id text NOT NULL,
    registration_id text NOT NULL,
    certificate_code text NOT NULL,
    pdf_url text,
    issued_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);

ALTER TABLE ONLY public.certificates
    ADD CONSTRAINT certificates_pkey PRIMARY KEY (id);

CREATE INDEX certificates_certificate_code_idx ON public.certificates USING btree (certificate_code);

CREATE UNIQUE INDEX certificates_certificate_code_key ON public.certificates USING btree (certificate_code);

CREATE UNIQUE INDEX certificates_registration_id_key ON public.certificates USING btree (registration_id);

ALTER TABLE ONLY public.certificates
    ADD CONSTRAINT certificates_registration_id_fkey FOREIGN KEY (registration_id) REFERENCES public.registrations(id) ON UPDATE CASCADE ON DELETE CASCADE;
