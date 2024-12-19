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
-- Name: session; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.session (
    sid character varying NOT NULL,
    sess json NOT NULL,
    expire timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.session OWNER TO postgres;

--
-- Name: tbl_faq; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tbl_faq (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    title character varying NOT NULL,
    description character varying,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone
);


ALTER TABLE public.tbl_faq OWNER TO postgres;

--
-- Name: tbl_news_gallery; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tbl_news_gallery (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    title_id character varying,
    title_en character varying,
    description_id character varying,
    description_en character varying,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone
);


ALTER TABLE public.tbl_news_gallery OWNER TO postgres;

--
-- Name: tbl_news_gallery_image; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tbl_news_gallery_image (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    image character varying,
    ng_id uuid NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone
);


ALTER TABLE public.tbl_news_gallery_image OWNER TO postgres;

--
-- Name: tbl_program_dress_code; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tbl_program_dress_code (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    program_id uuid,
    title_id character varying,
    title_en character varying,
    image character varying,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone
);


ALTER TABLE public.tbl_program_dress_code OWNER TO postgres;

--
-- Name: tbl_program_rules; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tbl_program_rules (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    program_id uuid,
    title_id character varying,
    title_en character varying,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone
);


ALTER TABLE public.tbl_program_rules OWNER TO postgres;

--
-- Name: tbl_programs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tbl_programs (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    title_id character varying,
    title_en character varying,
    description_id character varying,
    description_en character varying,
    address character varying,
    venue character varying,
    latitude double precision,
    longitude double precision,
    date date,
    start_time time with time zone,
    end_time time with time zone,
    setting_layout character varying,
    image character varying,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone,
    access_pass character varying
);


ALTER TABLE public.tbl_programs OWNER TO postgres;

--
-- Name: tbl_survey; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tbl_survey (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    program_id uuid,
    finish_message_title_en character varying,
    finish_message_description_en character varying,
    finish_message_title_id character varying,
    finish_message_description_id character varying,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone
);


ALTER TABLE public.tbl_survey OWNER TO postgres;

--
-- Name: tbl_survey_question; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tbl_survey_question (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    survey_id uuid NOT NULL,
    question_id character varying,
    question_en character varying,
    type character varying,
    option_question_id character varying[],
    option_question_en character varying[],
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone
);


ALTER TABLE public.tbl_survey_question OWNER TO postgres;

--
-- Name: tbl_user_program; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tbl_user_program (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid,
    program_id uuid,
    venue_gate character varying,
    venue_seat character varying,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone,
    checkin_date timestamp with time zone
);


ALTER TABLE public.tbl_user_program OWNER TO postgres;

--
-- Name: tbl_user_survey; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tbl_user_survey (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    survey_id uuid,
    user_id uuid,
    status character varying,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone
);


ALTER TABLE public.tbl_user_survey OWNER TO postgres;

--
-- Name: tbl_users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tbl_users (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    fullname character varying(255),
    email character varying(255),
    phone character varying(255),
    password text NOT NULL,
    city character varying(255),
    meal_preferences character varying(255),
    parent_user character varying(255),
    category character varying(255),
    gender text,
    company_name character varying(255),
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone,
    company_branch character varying,
    "position" character varying
);


ALTER TABLE public.tbl_users OWNER TO postgres;


--
-- Name: session session_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.session
    ADD CONSTRAINT session_pkey PRIMARY KEY (sid);


--
-- Name: tbl_faq tbl_faq_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_faq
    ADD CONSTRAINT tbl_faq_pkey PRIMARY KEY (id);


--
-- Name: tbl_news_gallery_image tbl_news_gallery_image_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_news_gallery_image
    ADD CONSTRAINT tbl_news_gallery_image_pkey PRIMARY KEY (id);


--
-- Name: tbl_news_gallery tbl_news_gallery_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_news_gallery
    ADD CONSTRAINT tbl_news_gallery_pkey PRIMARY KEY (id);


--
-- Name: tbl_program_dress_code tbl_program_dress_code_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_program_dress_code
    ADD CONSTRAINT tbl_program_dress_code_pkey PRIMARY KEY (id);


--
-- Name: tbl_program_rules tbl_program_rules_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_program_rules
    ADD CONSTRAINT tbl_program_rules_pkey PRIMARY KEY (id);


--
-- Name: tbl_programs tbl_programs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_programs
    ADD CONSTRAINT tbl_programs_pkey PRIMARY KEY (id);


--
-- Name: tbl_survey tbl_survey_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_survey
    ADD CONSTRAINT tbl_survey_pkey PRIMARY KEY (id);


--
-- Name: tbl_survey_question tbl_survey_question_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_survey_question
    ADD CONSTRAINT tbl_survey_question_pkey PRIMARY KEY (id);


--
-- Name: tbl_user_program tbl_user_program_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_user_program
    ADD CONSTRAINT tbl_user_program_pkey PRIMARY KEY (id);


--
-- Name: tbl_user_survey tbl_user_survey_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_user_survey
    ADD CONSTRAINT tbl_user_survey_pkey PRIMARY KEY (id);


--
-- Name: tbl_users tbl_users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_users
    ADD CONSTRAINT tbl_users_pkey PRIMARY KEY (id);


--
-- Name: tbl_users unique_email_phone; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_users
    ADD CONSTRAINT unique_email_phone UNIQUE (email, phone);


--
-- Name: IDX_session_expire; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IDX_session_expire" ON public.session USING btree (expire);


--
-- PostgreSQL database dump complete
--

