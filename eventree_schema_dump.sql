--
-- PostgreSQL database dump
--

-- Dumped from database version 14.14 (Homebrew)
-- Dumped by pg_dump version 14.14 (Homebrew)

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

--
-- Name: tbl_users; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tbl_users (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    fullname character varying(255),
    email character varying(255),
    phone character varying(255),
    password text NOT NULL,
    dealer character varying(255),
    city character varying(255),
    meal_preferences character varying(255),
    parent_user character varying(255),
    category character varying(255),
    gender text,
    company_id character varying(255),
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone
);


ALTER TABLE public.tbl_users OWNER TO lutfi;

--
-- Name: tbl_users tbl_users_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tbl_users
    ADD CONSTRAINT tbl_users_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

