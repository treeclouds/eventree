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
-- Name: session; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.session (
    sid character varying NOT NULL,
    sess json NOT NULL,
    expire timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.session OWNER TO lutfi;

--
-- Name: tbl_program_dress_code; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tbl_program_dress_code (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    program_id uuid,
    value character varying,
    image character varying,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone
);


ALTER TABLE public.tbl_program_dress_code OWNER TO lutfi;

--
-- Name: tbl_program_rules; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tbl_program_rules (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    program_id uuid,
    value character varying,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone
);


ALTER TABLE public.tbl_program_rules OWNER TO lutfi;

--
-- Name: tbl_programs; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tbl_programs (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    title character varying,
    description character varying,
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
    deleted_at timestamp with time zone
);


ALTER TABLE public.tbl_programs OWNER TO lutfi;

--
-- Name: tbl_user_program; Type: TABLE; Schema: public; Owner: lutfi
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
    access_pass character varying
);


ALTER TABLE public.tbl_user_program OWNER TO lutfi;

--
-- Name: tbl_users; Type: TABLE; Schema: public; Owner: lutfi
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


ALTER TABLE public.tbl_users OWNER TO lutfi;

--
-- Data for Name: session; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.session (sid, sess, expire) FROM stdin;
ZKYYWGQLzSnl4P6lschhP6Wqul0En-tV	{"cookie":{"originalMaxAge":null,"expires":null,"secure":false,"httpOnly":true,"path":"/"},"csrfSecret":"5BuYsB08t4FhvdiAa8KEOc05","messages":[]}	2024-12-15 01:14:59
\.


--
-- Data for Name: tbl_program_dress_code; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tbl_program_dress_code (id, program_id, value, image, created_at, updated_at, deleted_at) FROM stdin;
b23a8a75-bb77-455c-ab58-3298983cc281	f18a80d4-e20f-477e-9204-f902d149a6c6	Formal	20241213T021958769Z183403.jpeg	2024-12-13 09:19:58.792226+07	\N	\N
\.


--
-- Data for Name: tbl_program_rules; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tbl_program_rules (id, program_id, value, created_at, updated_at, deleted_at) FROM stdin;
b0c18001-1156-4921-afaa-722cc0a1967e	f18a80d4-e20f-477e-9204-f902d149a6c6	Dilarang Membawa Senjata Tajam	2024-12-13 09:21:08.771691+07	\N	\N
\.


--
-- Data for Name: tbl_programs; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tbl_programs (id, title, description, address, venue, latitude, longitude, date, start_time, end_time, setting_layout, image, created_at, updated_at, deleted_at) FROM stdin;
f18a80d4-e20f-477e-9204-f902d149a6c6	Toyota Meet 2024	MeetOwner	Pekayon,Jakarta	Gedung 1RUKAN	\N	\N	2025-01-15	09:00:00+07	12:00:00+07	\N	20241213T021958769Z421208.jpeg	2024-12-13 09:19:58.769756+07	\N	\N
\.


--
-- Data for Name: tbl_user_program; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tbl_user_program (id, user_id, program_id, venue_gate, venue_seat, created_at, updated_at, deleted_at, access_pass) FROM stdin;
c941b308-a34b-4683-b4b9-b6575b72a329	385e5885-67d4-4b75-b826-7a32d6fb3603	f18a80d4-e20f-477e-9204-f902d149a6c6	5	D5	2024-12-13 09:43:54.52276+07	\N	\N	\N
\.


--
-- Data for Name: tbl_users; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tbl_users (id, fullname, email, phone, password, city, meal_preferences, parent_user, category, gender, company_name, created_at, updated_at, deleted_at, company_branch, "position") FROM stdin;
055dbc3e-d13a-4806-964a-a3a4fc98e5c1	Christoper Pangestu	lutfi020117@gmail.com	8112510909	$2a$10$28nnvxL5HPdRgL44XLSY7.uKB4jghisGUHWRmnVCGrgB4pML8bgIm		\N	\N	VIP	Mr.	AAB	2024-12-12 18:30:19.505586+07	\N	\N		President Director
385e5885-67d4-4b75-b826-7a32d6fb3603	Wisnu Kusumawardhana	lutfi020117@gmail.com	87412313213	$2a$10$JmbnwS/Py1eKBYdC3TdiPem9Bqxk7mEzfaoCs1foLNrxzA/npVLHW		\N	\N	VIP	Mr.	AAB	2024-12-12 18:30:19.60148+07	\N	\N		Retail Business & Digital Director
e450d3b2-bffb-4ea5-a179-f9999bcf7259	Hendry Christian Wong 	lutfiadyshh@gmail.com	8278123412	$2a$10$ISrtzcfh6XpexH1o0h.0peWd6jaiRJeIOiUSaW7z3UqevaRo/7AaO		\N	\N	VIP	Mr.	ACC	2024-12-12 18:30:19.66836+07	\N	\N		Chief Executive Officer
01d351cc-07f6-4f8d-a9a5-4ed7e7c385af	Tan Chian Hok	lutfi@treeclouds.com	9112234123	$2a$10$rhGnZq3Hhf4kt0/RJqby1OMyNOOwddK4cV/4FjgN1Du9P892foTSW		\N	\N	VIP	Mr.	ACC	2024-12-12 18:30:19.73354+07	\N	\N		Chief Marketing & Sales Officer
\.


--
-- Name: session session_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.session
    ADD CONSTRAINT session_pkey PRIMARY KEY (sid);


--
-- Name: tbl_program_dress_code tbl_program_dress_code_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tbl_program_dress_code
    ADD CONSTRAINT tbl_program_dress_code_pkey PRIMARY KEY (id);


--
-- Name: tbl_program_rules tbl_program_rules_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tbl_program_rules
    ADD CONSTRAINT tbl_program_rules_pkey PRIMARY KEY (id);


--
-- Name: tbl_programs tbl_programs_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tbl_programs
    ADD CONSTRAINT tbl_programs_pkey PRIMARY KEY (id);


--
-- Name: tbl_user_program tbl_user_program_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tbl_user_program
    ADD CONSTRAINT tbl_user_program_pkey PRIMARY KEY (id);


--
-- Name: tbl_users tbl_users_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tbl_users
    ADD CONSTRAINT tbl_users_pkey PRIMARY KEY (id);


--
-- Name: tbl_users unique_email_phone; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tbl_users
    ADD CONSTRAINT unique_email_phone UNIQUE (email, phone);


--
-- Name: IDX_session_expire; Type: INDEX; Schema: public; Owner: lutfi
--

CREATE INDEX "IDX_session_expire" ON public.session USING btree (expire);


--
-- PostgreSQL database dump complete
--

