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
-- Name: session; Type: TABLE; Schema: public; Owner: p0sgr3s
--

CREATE TABLE public.session (
    sid character varying NOT NULL,
    sess json NOT NULL,
    expire timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.session OWNER TO p0sgr3s;

--
-- Name: tbl_accommodation; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tbl_accommodation (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    hotel_name character varying,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone,
    image character varying,
    address text
);


ALTER TABLE public.tbl_accommodation OWNER TO lutfi;

--
-- Name: tbl_accommodation_instruction; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tbl_accommodation_instruction (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    accommodation_id uuid,
    title_id character varying,
    title_en character varying,
    description_id character varying,
    description_en character varying,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at time with time zone,
    deleted_at timestamp with time zone
);


ALTER TABLE public.tbl_accommodation_instruction OWNER TO lutfi;

--
-- Name: tbl_faq; Type: TABLE; Schema: public; Owner: p0sgr3s
--

CREATE TABLE public.tbl_faq (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    title character varying NOT NULL,
    description character varying,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone
);


ALTER TABLE public.tbl_faq OWNER TO p0sgr3s;

--
-- Name: tbl_news_gallery; Type: TABLE; Schema: public; Owner: p0sgr3s
--

CREATE TABLE public.tbl_news_gallery (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    title_id character varying,
    title_en character varying,
    description_id character varying,
    description_en character varying,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone,
    program_id uuid
);


ALTER TABLE public.tbl_news_gallery OWNER TO p0sgr3s;

--
-- Name: tbl_news_gallery_image; Type: TABLE; Schema: public; Owner: p0sgr3s
--

CREATE TABLE public.tbl_news_gallery_image (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    image character varying,
    ng_id uuid NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone
);


ALTER TABLE public.tbl_news_gallery_image OWNER TO p0sgr3s;

--
-- Name: tbl_program_dress_code; Type: TABLE; Schema: public; Owner: p0sgr3s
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


ALTER TABLE public.tbl_program_dress_code OWNER TO p0sgr3s;

--
-- Name: tbl_program_dress_code_rules; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tbl_program_dress_code_rules (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    program_id uuid,
    title_id character varying,
    title_en character varying,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.tbl_program_dress_code_rules OWNER TO lutfi;

--
-- Name: tbl_program_rules; Type: TABLE; Schema: public; Owner: p0sgr3s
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


ALTER TABLE public.tbl_program_rules OWNER TO p0sgr3s;

--
-- Name: tbl_program_rundown; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tbl_program_rundown (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    program_id uuid,
    start_time time with time zone,
    activity_id character varying,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone,
    activity_en character varying
);


ALTER TABLE public.tbl_program_rundown OWNER TO lutfi;

--
-- Name: tbl_programs; Type: TABLE; Schema: public; Owner: p0sgr3s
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
    access_pass character varying,
    qr_data character varying
);


ALTER TABLE public.tbl_programs OWNER TO p0sgr3s;

--
-- Name: tbl_survey; Type: TABLE; Schema: public; Owner: p0sgr3s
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


ALTER TABLE public.tbl_survey OWNER TO p0sgr3s;

--
-- Name: tbl_survey_question; Type: TABLE; Schema: public; Owner: p0sgr3s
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


ALTER TABLE public.tbl_survey_question OWNER TO p0sgr3s;

--
-- Name: tbl_user_accommodation; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tbl_user_accommodation (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    accommodation_id uuid,
    room_no character varying,
    room_type character varying,
    room_preferences character varying,
    room_remark character varying,
    check_in character varying,
    check_out character varying,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone,
    user_id uuid
);


ALTER TABLE public.tbl_user_accommodation OWNER TO lutfi;

--
-- Name: tbl_user_additional_info; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tbl_user_additional_info (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    lang character varying,
    secretary_name character varying,
    secretary_mail character varying,
    secretary_phone character varying,
    arrival_flight character varying,
    est_arrival_date character varying,
    est_arrival_time character varying,
    departure_flight character varying,
    est_departure_date character varying,
    est_departure_time character varying,
    user_id uuid,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    deleted_at timestamp with time zone,
    updated_at timestamp with time zone,
    transport character varying
);


ALTER TABLE public.tbl_user_additional_info OWNER TO lutfi;

--
-- Name: tbl_user_program; Type: TABLE; Schema: public; Owner: p0sgr3s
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


ALTER TABLE public.tbl_user_program OWNER TO p0sgr3s;

--
-- Name: tbl_user_survey; Type: TABLE; Schema: public; Owner: p0sgr3s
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


ALTER TABLE public.tbl_user_survey OWNER TO p0sgr3s;

--
-- Name: tbl_users; Type: TABLE; Schema: public; Owner: p0sgr3s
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
    "position" character varying,
    type character varying,
    is_eligible_spouse boolean
);


ALTER TABLE public.tbl_users OWNER TO p0sgr3s;

--
-- Data for Name: session; Type: TABLE DATA; Schema: public; Owner: p0sgr3s
--

COPY public.session (sid, sess, expire) FROM stdin;
M7omRSVPPe9s28BVCAXwHmlPudiv9eEp	{"cookie":{"originalMaxAge":null,"expires":null,"secure":false,"httpOnly":true,"path":"/"},"passport":{"user":"36842942-6342-4e68-8ef7-b56bb903df37"},"messages":[],"flash":{"success":["MUHAMAD LUTFI ARDIANSYAH invitation has been sent!"]}}	2024-12-24 20:17:16
Nl_b4so2ig9lKNqJcSUCsx6BgcvEyxXo	{"cookie":{"originalMaxAge":null,"expires":null,"secure":false,"httpOnly":true,"path":"/"},"passport":{"user":"36842942-6342-4e68-8ef7-b56bb903df37"},"messages":[],"flash":{}}	2024-12-24 23:56:10
3swL0gDC-JfBoG1zXHdCnHvNmPg05T-8	{"cookie":{"originalMaxAge":null,"expires":null,"secure":false,"httpOnly":true,"path":"/"},"messages":[]}	2024-12-25 09:39:39
T-Y-7Rf88yPmZ05xIlBfJs6hUw_wBqAW	{"cookie":{"originalMaxAge":null,"expires":null,"secure":false,"httpOnly":true,"path":"/"},"messages":[]}	2024-12-25 09:39:39
rb74XvdQ4JkabPeKqFHIfPlSrTx3f1C_	{"cookie":{"originalMaxAge":null,"expires":null,"secure":false,"httpOnly":true,"path":"/"},"messages":[]}	2024-12-25 09:39:39
i91LsTAw6psP09-qVY24hgogZGtaaj5a	{"cookie":{"originalMaxAge":null,"expires":null,"secure":false,"httpOnly":true,"path":"/"},"passport":{"user":"36842942-6342-4e68-8ef7-b56bb903df37"},"messages":[],"flash":{}}	2024-12-25 10:55:08
FueAFIVA9LoLl_hSAgZpyabflUpjxj7b	{"cookie":{"originalMaxAge":null,"expires":null,"secure":false,"httpOnly":true,"path":"/"},"messages":[]}	2024-12-25 11:06:34
\.


--
-- Data for Name: tbl_accommodation; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tbl_accommodation (id, hotel_name, created_at, updated_at, deleted_at, image, address) FROM stdin;
98098a02-109c-4757-8711-518fb8dd7021	The Apurva Kempinski, Nusa Dua	2024-12-19 20:04:25.807736+07	\N	\N	\N	\N
a1cdfc9b-4fea-456d-8594-5e119423adda	No Hotel (Tdk Menginap)	2024-12-19 20:04:26.075403+07	\N	\N	\N	\N
7a17a1c3-2424-4eb8-a1b9-125f7b68f030	Conrad, Nusa Dua	2024-12-19 20:04:25.882639+07	\N	\N	\N	\N
5c7a5b55-987a-48e7-aabd-5e099693a0ba	Sofitel, Nusa Dua	2024-12-19 20:04:25.882107+07	\N	\N	\N	\N
\.


--
-- Data for Name: tbl_accommodation_instruction; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tbl_accommodation_instruction (id, accommodation_id, title_id, title_en, description_id, description_en, created_at, updated_at, deleted_at) FROM stdin;
\.


--
-- Data for Name: tbl_faq; Type: TABLE DATA; Schema: public; Owner: p0sgr3s
--

COPY public.tbl_faq (id, title, description, created_at, updated_at, deleted_at) FROM stdin;
\.


--
-- Data for Name: tbl_news_gallery; Type: TABLE DATA; Schema: public; Owner: p0sgr3s
--

COPY public.tbl_news_gallery (id, title_id, title_en, description_id, description_en, created_at, updated_at, deleted_at, program_id) FROM stdin;
27660111-df45-4c03-bd2c-57902ea1db37	Lorem ipsum dolor sit amet	Lorem ipsum dolor sit amet	Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet	Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet	2024-12-24 10:24:38.037749+07	\N	\N	5fc2bfb8-ce94-4aa8-9e53-7202fcc29f4d
\.


--
-- Data for Name: tbl_news_gallery_image; Type: TABLE DATA; Schema: public; Owner: p0sgr3s
--

COPY public.tbl_news_gallery_image (id, image, ng_id, created_at, updated_at, deleted_at) FROM stdin;
bb3fb91e-eb9c-48b6-a2c3-5805ddbaf2b6	news_gallery/20241224T032438040Z245477.jpeg	27660111-df45-4c03-bd2c-57902ea1db37	2024-12-24 10:24:38.044237+07	\N	\N
e06f5606-f8c0-438c-b5c4-0ec1104fbfa9	news_gallery/20241224T032438044Z800080.jpeg	27660111-df45-4c03-bd2c-57902ea1db37	2024-12-24 10:24:38.046482+07	\N	\N
\.


--
-- Data for Name: tbl_program_dress_code; Type: TABLE DATA; Schema: public; Owner: p0sgr3s
--

COPY public.tbl_program_dress_code (id, program_id, title_id, title_en, image, created_at, updated_at, deleted_at) FROM stdin;
2edbf419-35fa-4518-8dfa-df5aab6585c4	948c4b26-e523-403f-8bb5-a42c4d97f007	test	test	20241219T100845888Z141201.png	2024-12-19 17:08:45.9897+07	\N	\N
9b9f045b-91af-4bf9-a559-6564a5a13c71	80b63277-a044-4fb5-8181-e30bfa90264c	tes	testtt	\N	2024-12-21 15:14:01.034564+07	\N	\N
107dbabb-7c8b-4939-9775-018013a5f7c9	9dd631a7-9a18-4fa6-bea6-5563ee628cd1	tes	testtt	20241221T084420523Z890699.jpeg	2024-12-21 15:44:20.522082+07	\N	\N
32917238-560b-47b1-83bc-6b3cc11aff85	d5bc4da3-e59b-4e65-a150-f467b5b12e00			dress_code/20241223T120813089Z215953.png	2024-12-23 18:38:22.17461+07	\N	\N
d76e8b0f-e259-4f2b-a442-f936f6e99d4c	4ac5165f-0ff3-4916-9628-17d2d600669f	tes	tesEN	dress_code/20241223T104736004Z527390.png	2024-12-23 17:47:36.002987+07	\N	\N
daa67c0e-73e2-4518-bc24-76f7a780fe66	45a81bb5-3c2d-45ad-aa8d-873c696c28ca	tes	testt	dress_code/20241223T155813158Z354197.jpeg	2024-12-23 22:58:13.154239+07	\N	\N
d29ec1c9-f8da-40e0-9afb-56cce2591764	82eb42fb-fecd-4e5d-8451-de24f17960b9	tes	test	dress_code/20241223T160005028Z743032.jpeg	2024-12-23 23:00:05.026653+07	\N	\N
a4e3e6ae-eae6-47f6-8762-e02c86a431a4	5fc2bfb8-ce94-4aa8-9e53-7202fcc29f4d	tidak diperbolehkan membawa	not allowed to bring 	dress_code/20241223T081550749Z916324.jpeg	2024-12-23 12:10:04.049725+07	\N	\N
277e3742-9235-41f1-b9e8-d74f73619aa3	39e6eadc-ec83-4763-8d28-065b7a87beab	tes	testt EN	dress_code/20241223T061300644Z152526.jpeg	2024-12-23 13:13:00.639854+07	\N	\N
951ea6d3-c172-4d45-ae38-bbecb6d47974	a3c55a5b-0856-49ad-80fb-669a0488f073	test ID	test EN	dress_code/20241223T060912388Z257375.jpeg	2024-12-23 13:09:12.384427+07	\N	\N
1ff4d42d-c2a1-4b47-998b-d2695980d323	36455de9-09ef-404e-8bf0-dde9e28061a7			\N	2024-12-23 17:14:30.636681+07	\N	\N
\.


--
-- Data for Name: tbl_program_dress_code_rules; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tbl_program_dress_code_rules (id, program_id, title_id, title_en, created_at) FROM stdin;
7f1c10e6-68cb-42f8-b99b-21b1142363f6	82eb42fb-fecd-4e5d-8451-de24f17960b9	tes	testt	2024-12-23 23:23:10.803602+07
2a2f1d16-deb8-40c7-83c6-6e001267fa16	82eb42fb-fecd-4e5d-8451-de24f17960b9	id 	en	2024-12-23 23:23:10.803602+07
88557b50-e049-49bc-8067-8e6dceb07631	82eb42fb-fecd-4e5d-8451-de24f17960b9	id2	en2	2024-12-23 23:23:10.803602+07
8de5d6dc-c6a5-4f37-a2e2-c969522089fb	5fc2bfb8-ce94-4aa8-9e53-7202fcc29f4d	ID	EN	2024-12-23 23:33:52.170387+07
74e8ac6c-9916-4555-9318-d924f283f887	5fc2bfb8-ce94-4aa8-9e53-7202fcc29f4d	ID2	EN2	2024-12-23 23:33:52.170387+07
\.


--
-- Data for Name: tbl_program_rules; Type: TABLE DATA; Schema: public; Owner: p0sgr3s
--

COPY public.tbl_program_rules (id, program_id, title_id, title_en, created_at, updated_at, deleted_at) FROM stdin;
146725aa-7bd3-41de-9297-c7b2257de646	67480fd5-8946-408c-b6d1-ab0cc0d81d4a	tes	test	2024-12-18 23:17:10.215299+07	\N	\N
08390248-7efe-414b-895a-08c7ec3cdaae	2f197ce0-dbff-4abd-9856-16e6f2c5dd1c	tes	testtt	2024-12-19 10:07:24.413774+07	\N	\N
4e4f8ab6-7b3a-4348-bf1d-6170b1391406	2f197ce0-dbff-4abd-9856-16e6f2c5dd1c	tes	testtt	2024-12-19 10:07:24.415593+07	\N	\N
db7efed3-e02c-45cf-bd3c-eaaefb38b548	\N	test	testt	2024-12-21 11:57:50.914338+07	\N	\N
d31b1fec-89ed-4f50-a0ad-e3b4a51f003a	\N	testm	testt	2024-12-21 11:57:50.917159+07	\N	\N
07985791-3ae7-4bb1-b9d9-3cca6544fa35	\N	testm	testtmm	2024-12-21 11:57:50.917645+07	\N	\N
1bfd05f4-bfac-45b3-88b6-5d44174a4c9e	\N	test	testt	2024-12-21 11:59:37.710729+07	\N	\N
a0cc2b81-0b99-4e02-b5fc-22e358a7e767	\N	testm	testt	2024-12-21 11:59:37.712103+07	\N	\N
ab8e1b24-a9f9-4be2-9fed-ecbfbe50027b	\N	testm	testtmm	2024-12-21 11:59:37.712539+07	\N	\N
6826a5a8-5320-42cc-9f4f-85e9e22ca1e1	\N	test	testt	2024-12-21 12:00:04.90141+07	\N	\N
d3606bbd-0eba-4737-a501-861264ae1798	\N	testm	testt	2024-12-21 12:00:04.901932+07	\N	\N
58849dc4-674b-493e-abed-03c6b8dd9593	\N	testm	testtmm	2024-12-21 12:00:04.902203+07	\N	\N
74d8b76e-c18b-4533-890a-b7be9a64c406	\N	test	testt	2024-12-21 12:00:28.846305+07	\N	\N
da5c1267-6084-41f3-9031-23733abd6d1a	\N	testm	testt	2024-12-21 12:00:28.847289+07	\N	\N
8d987e40-8061-4282-99dc-65b1553febf1	\N	testm	testtmm	2024-12-21 12:00:28.847692+07	\N	\N
1d87c4fb-ef7b-4369-bbe0-63fa854caaad	39e6eadc-ec83-4763-8d28-065b7a87beab	riles	rules 2	2024-12-23 13:13:00.639854+07	\N	\N
69beaa42-6b33-49c0-a899-89e01e5fe573	a3c55a5b-0856-49ad-80fb-669a0488f073	tes	test	2024-12-23 13:43:08.404935+07	\N	\N
bc40865e-08ae-4e1e-b097-dc31005c9ae1	45a81bb5-3c2d-45ad-aa8d-873c696c28ca	tes	testtt	2024-12-23 22:58:13.154239+07	\N	\N
c7a21956-df60-40f7-82c4-27c9e7f66488	5fc2bfb8-ce94-4aa8-9e53-7202fcc29f4d	tes1	test1	2024-12-23 23:33:52.170387+07	\N	\N
81eff3b0-b31f-4b9e-bf49-7497e2f51499	5fc2bfb8-ce94-4aa8-9e53-7202fcc29f4d	tes3 	testt	2024-12-23 23:33:52.170387+07	\N	\N
5a204a64-bde5-4341-9e0a-c7b436988c85	5fc2bfb8-ce94-4aa8-9e53-7202fcc29f4d	tidak boleh membawa senjata tajam	must not carry sharp weapons	2024-12-23 23:33:52.170387+07	\N	\N
\.


--
-- Data for Name: tbl_program_rundown; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tbl_program_rundown (id, program_id, start_time, activity_id, created_at, updated_at, deleted_at, activity_en) FROM stdin;
1af44c1e-9aaf-4c07-a1bd-6450203b02c8	36455de9-09ef-404e-8bf0-dde9e28061a7	06:00:00+07	tes	2024-12-23 17:16:25.363799+07	\N	\N	testtstt
3f81a75e-96f9-41dd-9499-8015e55c4595	36455de9-09ef-404e-8bf0-dde9e28061a7	06:00:00+07	tes	2024-12-23 17:16:25.37402+07	\N	\N	testtt
58606397-f45a-4e93-ace6-26e5284c8026	45a81bb5-3c2d-45ad-aa8d-873c696c28ca	06:00:00+07	tes	2024-12-23 22:58:13.154239+07	\N	\N	testtt
\.


--
-- Data for Name: tbl_programs; Type: TABLE DATA; Schema: public; Owner: p0sgr3s
--

COPY public.tbl_programs (id, title_id, title_en, description_id, description_en, address, venue, latitude, longitude, date, start_time, end_time, setting_layout, image, created_at, updated_at, deleted_at, access_pass, qr_data) FROM stdin;
82eb42fb-fecd-4e5d-8451-de24f17960b9	tes	test	test	tesss	tess	112313	\N	\N	2024-12-26	00:00:00+07	10:00:00+07	setting_layout/20241223T160005028Z556508.jpeg	program/20241223T160005026Z438369.jpeg	2024-12-23 23:00:05.026653+07	\N	\N	22694	programQR/20241223T162310816Z638022.png
5fc2bfb8-ce94-4aa8-9e53-7202fcc29f4d	TAM MICROSITESSSS	TAM MICRO ENs	description ID TAM	description EN TAM	jl address	Downhill Town Square	\N	\N	2024-12-27	00:00:00+07	06:00:00+07	null20241223T051230696Z380985.jpeg	program/20241223T051338305Z128610.jpeg	2024-12-21 21:56:10.147705+07	\N	\N	FD838	programQR/20241223T163352182Z391224.png
39e6eadc-ec83-4763-8d28-065b7a87beab	tes	test	test	tes	tes	tes	\N	\N	2024-12-27	00:00:00+07	05:00:00+07	setting_layout/20241223T061300644Z257888.jpeg	program/20241223T061300640Z795929.jpeg	2024-12-23 13:13:00.639854+07	\N	\N	58BED	programQR/39e6eadc-ec83-4763-8d28-065b7a87beab.png
36455de9-09ef-404e-8bf0-dde9e28061a7	tes	testt	tes	testt	address	venue	\N	\N	2024-12-25	00:00:00+07	13:00:00+07	setting_layout/20241223T095235599Z994665.png	program/20241223T095235598Z685442.png	2024-12-23 16:52:35.598578+07	\N	\N	A68A5	programQR/36455de9-09ef-404e-8bf0-dde9e28061a7.png
a3c55a5b-0856-49ad-80fb-669a0488f073	tes	testt	desc	desc EN	tess	va	\N	\N	2024-12-25	00:00:00+07	12:00:00+07	setting_layout/20241223T060912387Z742610.jpeg	program/20241223T060912384Z867336.jpeg	2024-12-23 13:09:12.384427+07	\N	\N	2E8CA	programQR/a3c55a5b-0856-49ad-80fb-669a0488f073.png
d5bc4da3-e59b-4e65-a150-f467b5b12e00	tes	testt	tes	testtt	test address 	venuee 	\N	\N	2024-12-25	00:00:00+07	21:00:00+07	setting_layout/20241223T105346385Z864421.png	program/20241223T105346384Z124153.png	2024-12-23 17:53:46.384394+07	\N	\N	3CF28	{"key":"programQR/20241223T120813101Z787236.png","name":"20241223T120813101Z787236.png"}
520eaa5f-7486-4dfc-90be-56879b7cb3e1	tes	tes	tes	tes	tes	tes	\N	\N	2024-12-25	00:00:00+07	13:00:00+07	\N	\N	2024-12-23 16:45:27.76948+07	\N	\N	E1344	programQR/520eaa5f-7486-4dfc-90be-56879b7cb3e1.png
4ac5165f-0ff3-4916-9628-17d2d600669f	tes	testEN	testID	testEN	test	tes	\N	\N	2024-12-24	00:00:00+07	15:00:00+07	setting_layout/20241223T104736004Z517474.png	program/20241223T104736003Z403066.png	2024-12-23 17:47:36.002987+07	\N	\N	9B1F6	{"key":"programQR/20241223T120826193Z753590.png","name":"20241223T120826193Z753590.png"}
45a81bb5-3c2d-45ad-aa8d-873c696c28ca	tes	testt	tes	testt	testt address	TEST	\N	\N	2024-12-25	00:00:00+07	12:00:00+07	setting_layout/20241223T155813158Z894764.jpeg	program/20241223T155813154Z458762.jpeg	2024-12-23 22:58:13.154239+07	\N	\N	D529B	programQR/20241223T155813193Z797648.png
\.


--
-- Data for Name: tbl_survey; Type: TABLE DATA; Schema: public; Owner: p0sgr3s
--

COPY public.tbl_survey (id, program_id, finish_message_title_en, finish_message_description_en, finish_message_title_id, finish_message_description_id, created_at, updated_at, deleted_at) FROM stdin;
799aed8f-bcd8-4cd8-a2a0-87d250361434	15fbfbda-a81f-4b5b-9293-a0a8d8569a70	Thank you for filling out the survey!	We’re so excited to review your feedback, so that we can make this event better next time. And as our token of gratitude, we would like to give you some souvenirs for your contributions in making this event better. Please redeem the souvenir in our counter by showing the souvenir coupon to the Usher.\r\n                  	Terima kasih telah mengisi survei!	Kami sangat bersemangat untuk meninjau masukan Anda, sehingga kami dapat membuat acara ini lebih baik lagi di lain waktu. Dan sebagai rasa terima kasih kami, kami ingin memberikan beberapa cenderamata atas kontribusi Anda dalam menjadikan acara ini lebih baik lagi. Silakan tukarkan souvenir di counter kami dengan menunjukkan kupon souvenir kepada Usher.\r\n                    	2024-12-19 15:40:47.879897+07	\N	\N
\.


--
-- Data for Name: tbl_survey_question; Type: TABLE DATA; Schema: public; Owner: p0sgr3s
--

COPY public.tbl_survey_question (id, survey_id, question_id, question_en, type, option_question_id, option_question_en, created_at, updated_at, deleted_at) FROM stdin;
\.


--
-- Data for Name: tbl_user_accommodation; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tbl_user_accommodation (id, accommodation_id, room_no, room_type, room_preferences, room_remark, check_in, check_out, created_at, updated_at, deleted_at, user_id) FROM stdin;
cc28cace-a684-4309-a12c-43c5995cc7ab	98098a02-109c-4757-8711-518fb8dd7021	AP035	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.311222+07	\N	\N	3b1eb8ea-0b1f-4a56-a888-14ff680556b4
77ae95c7-0ef6-431c-8c4c-2123ebccffa3	98098a02-109c-4757-8711-518fb8dd7021	AP037	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.370489+07	\N	\N	850900ec-7b0a-4899-934f-8e52c5986d13
d4f7b594-ffb8-432c-a19b-ef35168b885a	98098a02-109c-4757-8711-518fb8dd7021	AP049	King		5-6 Feb PA 8-10 Feb PA  //Akses near By Lift	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:20.000+07:00	2024-12-21 16:58:37.370624+07	\N	\N	63c793fa-f685-4ec1-9968-e31a090f4184
101957a0-d717-4445-a20b-00a2c0dce05b	98098a02-109c-4757-8711-518fb8dd7021	AP050	King		5-6 Feb PA	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.370763+07	\N	\N	1c43c9d2-4c0d-4078-a273-2d31022ce5e4
f0b0b197-f9a0-432e-afee-b295e287ed90	98098a02-109c-4757-8711-518fb8dd7021	AP051	King		5-6 Feb PA	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.370988+07	\N	\N	a75f8d55-f1b2-43eb-bbca-090c1167ea4c
cd5cf9df-3f92-4b7b-8fbc-3d561ab0d1a0	98098a02-109c-4757-8711-518fb8dd7021	AP052	King		5-6 Feb PA// Kamar berdekatan dengan Ibu Daning	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.371204+07	\N	\N	e4fd5163-0170-4012-b6fd-d7bde774965c
5f5e7c9c-fa76-49b5-8784-ededbe1bcb37	98098a02-109c-4757-8711-518fb8dd7021	AP053	King		5-6 Feb PA	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.371313+07	\N	\N	317db133-b062-4561-a255-213ef27a61b0
90e77927-efb4-49e0-a21b-585b7150db54	98098a02-109c-4757-8711-518fb8dd7021	AP054	King		5-6 Feb PA	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.371393+07	\N	\N	e425523f-13e5-4647-8a33-d59ae21f6c43
1900077c-dcf9-4756-a062-49aa57410389	98098a02-109c-4757-8711-518fb8dd7021	AP056	King		5-6 Feb PA	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.371585+07	\N	\N	ce6f8859-634d-4e36-9663-63ffc8d16c7a
78ca571b-98b9-4fa1-b4c6-7313cada1c50	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST146	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.371735+07	\N	\N	f2a67f9b-c6ae-414f-82ae-e560706ea038
43ec1e67-31bf-4ec0-b5ed-78d9921bd8b4	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST146	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.371849+07	\N	\N	e721bc28-db79-4654-832e-732d37d15d5b
38cadc55-0998-4e80-9139-514a10079756	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST144	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.372082+07	\N	\N	45ba1061-cfb2-48fc-8acb-45394e0f4ddd
cc853c5a-7e97-46b7-a94a-2e1b1342aa71	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST147	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.372186+07	\N	\N	44674a09-3cf7-4e67-a8a6-a26d4ccc5b95
b0f560ca-ca1d-4293-9d9e-55d17e7a5a50	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	90	TWIN	1	2	00:00	06:00	2024-12-22 23:09:15.742924+07	\N	\N	5c0b288f-faad-496a-ac0a-d1464c4c730a
42e615da-7895-4296-b671-aa8e69c953f2	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST013	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.372358+07	\N	\N	08e8db20-2bb0-4edb-8365-1b1331e165d2
95b59957-a170-403c-af3d-dd4eba2ea8aa	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST014	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.372442+07	\N	\N	28b89b63-d380-467a-aa39-c80b5262fe75
59718afe-09ed-4fea-9ea6-82bb06130164	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN001	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.372517+07	\N	\N	ba8a07f1-60ea-411f-b131-9e9c72f7c6cd
875dac5b-93a3-4930-91b0-17c8dbf9016f	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN002	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.37263+07	\N	\N	8aef5a10-8915-44af-83db-3aff1bafde50
55fa1740-0242-4dcf-891b-48f5e83ac507	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN003	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.372717+07	\N	\N	3bab2add-2d9e-4ea3-b407-006cc9544f33
a59ab3ee-5530-4c51-8ac8-01b243fd5121	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST015	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.372814+07	\N	\N	72a234c4-6eac-4ee6-a0d2-900ce26b7474
377bf581-9d0d-482e-b519-49040d87afbb	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST016	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.372901+07	\N	\N	cca3faf0-06ab-49a6-af5e-84d686bcb588
a3884ef7-209c-49c0-ad54-f198a1177ad2	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST017	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.372978+07	\N	\N	2cc60941-037c-4501-a5ad-f3947d5679ae
2319c09f-3b26-490d-879e-f5c4b276ba95	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST019	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.373053+07	\N	\N	8b7e111b-b12a-433c-a77a-6c604d18fd6b
2787e6c2-96c8-4fb5-aa80-e1dece1f38a9	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN004	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.373131+07	\N	\N	f2c5c15b-39f9-4c2a-85b4-9734edeac94a
e675f2bc-9ae2-4654-af76-16e47ebafaa2	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN005	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.3732+07	\N	\N	bcfe8fbc-353c-4f73-84c5-08e78c7792cd
096b48a9-f901-4802-b021-f60ea6c30ce1	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN006	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.373284+07	\N	\N	6647cb5b-745c-42c5-b485-bcacf5b8cf3b
24e9df2b-4e54-4d6f-9943-07d1644ffcd4	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN007	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.373363+07	\N	\N	9cc29844-0bbb-4db8-902e-add9d2ad981b
d31dacdc-45be-4226-b1cf-e993a4004c08	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN008	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.373429+07	\N	\N	06340d45-850d-47e7-a0ca-e23cdb95c2e9
1290365f-afd2-44d4-8467-29ecb607ade1	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST020	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.416009+07	\N	\N	df5389fa-ec05-4cc0-8b4c-03da063732ad
519671ff-5753-44e3-aaeb-307fa372a414	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST021	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.416178+07	\N	\N	782a8a32-c6a7-4fbc-9b2b-cf9a975fc1f8
3c433e7b-2e1b-45c7-8652-a9a00fa91bef	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN009	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.416297+07	\N	\N	07627d52-651a-4828-a0bc-918550a9970f
772ff0d0-8494-4167-a66b-5fc3d7ca5bcb	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN010	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.416399+07	\N	\N	30280855-a1df-436c-8699-6c0013978e0d
231e64bd-1b0a-41f6-988f-924e4fd56029	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST022	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.416485+07	\N	\N	484ef657-b66f-47c8-9164-1d0fb64d96b2
9607b5f4-b02b-4436-8c8c-a4b02aa1a726	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST023	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.416589+07	\N	\N	cfd6aa9b-1cf1-441e-9262-eaadb77a7329
964f383e-757b-4eb0-824e-f23a7f1f22f0	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN170	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.416992+07	\N	\N	aabb3a22-f4b5-4890-bcaf-718c07020b27
88605bab-57d6-425d-8ef0-bcd8dd48ffda	98098a02-109c-4757-8711-518fb8dd7021	AP055	King		5-6 Feb PA	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.436535+07	\N	\N	ae25c351-f29b-4bb4-9bbb-c8ce384711c3
d2872f68-0b2b-44c3-b60c-44d3b7fd6d27	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST147	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.436671+07	\N	\N	40acbefb-df05-4c28-9a70-cf1c492d27dd
b97fcbe2-eec6-4f81-a79e-4eef86b0f8cf	98098a02-109c-4757-8711-518fb8dd7021	AP057	King		Near By lift	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:10.000+07:00	2024-12-21 16:58:37.436855+07	\N	\N	84846770-0235-4674-81d9-f5bf0fff4906
e5162d90-8ce0-4ce2-8047-a27a12ac620a	98098a02-109c-4757-8711-518fb8dd7021	AP038	King		4-6 Feb Cover by Lexus 	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.437041+07	\N	\N	901972b6-f815-4128-9c7c-53a21598391c
788bc655-f970-49e1-b2ff-f85694a5cd9f	98098a02-109c-4757-8711-518fb8dd7021	AP058	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.437358+07	\N	\N	19dcf262-a163-4bba-8a0b-75b2c28a0980
06f1375f-70d7-4d06-a013-795eacf8984c	98098a02-109c-4757-8711-518fb8dd7021	AP059	King		5-6 Feb PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.437464+07	\N	\N	3172585a-ebf7-4e8d-ac6e-b3d40df17d07
a11f0e19-a958-4bff-9a75-ba49939295e4	98098a02-109c-4757-8711-518fb8dd7021	AP060	King		CONNECTING ROOM // 1 KAMAR 1 Extra Bed and Set up Baby Crip 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.437567+07	\N	\N	d7580113-0a22-489f-a0a0-6635a000499d
b42d988e-20a4-4df1-9868-c422004367e6	98098a02-109c-4757-8711-518fb8dd7021	AP061	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.437756+07	\N	\N	362a5a3c-b9c6-4bb3-a7a0-a2b9acdf14e6
3bb21771-958e-48df-ac5d-2e1fb3db906e	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST129	King		5-6 Feb PA	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.437839+07	\N	\N	1e2ece97-4d3d-433f-a8e4-9070065d8729
cf4bf828-d2b7-4db2-8961-b98e4d3dc820	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST148	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.437911+07	\N	\N	62787adb-d6d1-4343-8c78-b7e8eb11b95c
cdee122b-6e22-42b3-8659-0750df6f2ce2	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN011	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.448685+07	\N	\N	7568fc72-0d5e-4ae3-a048-9044333c79f9
16e18a2b-4441-4889-bd6e-0f43fe400ae4	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST024	King		req akses pool (free)	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.448975+07	\N	\N	5b123c81-5ed8-4d22-b98e-9c9616d78eb4
9d2437c8-18d3-4651-8941-01e61b2cedcf	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN012	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.449144+07	\N	\N	3f191d43-5da7-4378-b19e-d16ffe68f661
51e2eb57-f0bb-40cc-9523-d8025cce2a4c	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN013	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.449415+07	\N	\N	d5a88d14-a16a-4f74-8975-98a06441b35a
4d3efdf0-5bf1-4f40-aa95-91b1d2dd858c	98098a02-109c-4757-8711-518fb8dd7021	AP062	King		5-6 Feb PA // CONNECTING ROOM  W/ ARN0002	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.450224+07	\N	\N	30003c51-7dd0-4b30-a7a2-9d353380306d
c5cf914d-258a-44ba-b0e3-da82e3c0061e	98098a02-109c-4757-8711-518fb8dd7021	AP063	King		5-6 Feb PA // CONNECTING ROOM  W/ ARN0001	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.450313+07	\N	\N	086f989b-90c0-4009-91b8-d2d04a231270
4f829efa-84f4-4adf-8650-290edf9a84aa	98098a02-109c-4757-8711-518fb8dd7021	AP064	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.450724+07	\N	\N	b81f81f5-1998-4710-a979-cfece4a5c087
20f80338-c4fd-4016-9255-1851a8f4919d	98098a02-109c-4757-8711-518fb8dd7021	AP065	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.450803+07	\N	\N	f0f38377-ce29-4728-bd52-2dbcc552cc79
11529131-1398-4228-9bae-e1b5f962cd51	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN014	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.450906+07	\N	\N	2024c7a4-6bc2-4a17-9eb1-1c212f7d4b7c
5b26f3da-7224-4a8d-ba86-72f3ad8b3f20	98098a02-109c-4757-8711-518fb8dd7021	AP066	King		5-6 Feb Stay Hotel Lain 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.451418+07	\N	\N	a9cff95d-9063-47ff-b27c-9e78147001b5
f88c7a97-561a-4b29-a277-2585b4d77ce3	98098a02-109c-4757-8711-518fb8dd7021	AP067	King		5-6 Feb Stay Hotel Lain 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.451502+07	\N	\N	b211d8f3-91f2-40fd-91b8-e737fade4650
b9bfe300-387f-40f8-80ea-3d1e466d2676	98098a02-109c-4757-8711-518fb8dd7021	AP068	King		5-6 Feb Stay Hotel Lain 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.451732+07	\N	\N	1cfa91c1-ac48-433b-b6a3-d30822ec6ab0
6a7a9ef0-ffc9-4ddd-8761-1b97735dc25f	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST130	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.451863+07	\N	\N	c8febdca-de2d-4714-b8e6-dfb88907898a
3efc678a-2f21-488e-bfb3-a4e4587d8ee5	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST009	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.451977+07	\N	\N	0095f157-b0bf-4700-91c7-a8bfd9167ff8
9545122c-7ef1-4efe-bffb-18a048b42498	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST149	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.452059+07	\N	\N	feb472fd-c65d-41c9-8679-360b60e65c40
41804165-1275-48e8-aa4c-f2d779bb726a	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST149	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.452135+07	\N	\N	b8f1dcfd-74ab-4e1a-a559-3567e6e2c4dd
f0e5374f-1ce0-47e4-92c2-92db9ee894e7	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST026	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.452292+07	\N	\N	3b65a05c-a9ce-4ee1-b82e-f181c1187ce1
49181a32-5e0e-43b4-8f56-175abe475024	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST027	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.452382+07	\N	\N	45132da1-e4fd-493a-b92b-4a3dee7e5a52
5063c2d9-1cca-4221-bead-80e32e382e19	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN015	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.452458+07	\N	\N	e166eea9-d6e6-45a2-b97a-9a96e5a04dec
4fa2fa10-b41e-472b-af4d-6b9bcf8de181	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN016	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.452537+07	\N	\N	b24bb32c-e08c-490b-96a8-b71878a2ccc3
78a638d6-3c10-457f-a6d4-4f4ef58a4123	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN017	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.452617+07	\N	\N	6235cc91-fd1d-4637-b650-769f7b2c351d
3edb984b-e7e7-4b0c-b103-5597271a7934	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN018	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.452688+07	\N	\N	f807c251-2cea-4e07-80a0-fbe7ed33b015
b5b339da-c444-4ecb-b0fd-babb74e0a5e6	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN019	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.452767+07	\N	\N	badecee2-6d8f-4eb1-ab69-dabcc9207781
f9ad5cf2-ebbc-4e79-b91c-641810829d29	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN020	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.452843+07	\N	\N	b6fe006a-4205-4a8c-a64c-5a98fb4ca577
325bde9b-46d0-4f4d-a41f-04f1a38fabb9	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST028	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.452919+07	\N	\N	45d550b3-62ec-41b1-8b1f-a1bfbdcf5574
dee4041d-e2e2-4391-b96e-5be393c5e6a6	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN021	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.45299+07	\N	\N	ecd45750-fa31-4be8-ae4e-bdce038c92dd
25953d20-898b-48a1-bb72-cadb9b010c67	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN022	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.453067+07	\N	\N	6d184e9b-0688-4b9d-be2c-fdfc8bcc8b99
3ec659a2-9bb5-4102-84d3-b425da02ffce	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST029	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.453146+07	\N	\N	e75ab6c6-e870-40e1-bd39-c1ab4112b1e1
380dee55-86c4-47b4-9990-e2195572d1b4	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN023	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.453222+07	\N	\N	f226c3cc-1c7b-486f-bcba-bcbbbc3996c4
856fa220-7536-4739-b015-3d4258de7a97	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN024	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.453299+07	\N	\N	d2d78748-9db2-4485-b838-62c158c4a219
7db17c77-9cf6-44cb-b55f-5e9ad537497b	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN025	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.453385+07	\N	\N	b1fa39e0-3abc-471c-9018-97494d663296
9c0b6c0e-2c47-428b-90cd-e5d094afb83c	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN026	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.453458+07	\N	\N	d31899d7-bfb2-4d89-b799-a9849c9ee82c
005e85a6-166d-49cc-844b-857f56cc6a8d	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN027	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.453541+07	\N	\N	865fd002-9ca9-41e1-8a28-8d895d05ec1e
ac66642d-97d2-4f40-93d5-ce0d4ebefdd4	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST030	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.453615+07	\N	\N	5d109ae9-a29d-4873-a4ff-1485ec12216e
e915ca31-0093-4006-a490-8ba05dc5c5c3	\N	90	KING	1	2	00:00	20:00	2024-12-23 20:11:12.922246+07	\N	\N	bdfe43f6-5e09-4623-a779-1737f070b877
463a6c8f-5d95-4360-bc06-e7823fb0fe04	98098a02-109c-4757-8711-518fb8dd7021	AP069	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.478484+07	\N	\N	7bd228d2-fcff-4590-a8b9-c17cd1be567d
33c12b69-7eba-44d2-8c4f-5a60ab6a0e54	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST140	King		3-5 Feb Cover by Lexus /081360626767	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.478582+07	\N	\N	64e2f1ad-e879-4169-b2e4-3db9d0cd9bc5
0d09365c-ac48-459b-95a7-a9cf25fb4c89	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN028	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.478703+07	\N	\N	5d92b63d-aa01-4123-a85c-be872b87a73b
dc6ad438-41d9-47f0-9cc2-222c4632d05d	98098a02-109c-4757-8711-518fb8dd7021	AP070	King		5-6 Feb PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.478863+07	\N	\N	ea97955d-634d-417a-80e5-1edac92420ee
e030cc84-061d-41a1-a800-2b3a2fd33157	98098a02-109c-4757-8711-518fb8dd7021	AP071	King		5-6 Feb PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.479061+07	\N	\N	758b640e-85b0-4950-a8bb-112c8171d912
769cb5da-bda8-4c16-bc18-c831bd516d30	98098a02-109c-4757-8711-518fb8dd7021	AP072	King		5-6 Feb PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.47917+07	\N	\N	280b9c8e-8492-42b2-82bb-f6b2ee3728e1
b94d987f-d085-45f4-9e96-71a0599e8b7b	98098a02-109c-4757-8711-518fb8dd7021	AP074	King		5-6 Feb PA/ CONFIRMED WITH BU AMI 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.479269+07	\N	\N	31acaf03-824d-42b7-ae07-128390023f16
2ad271f9-d793-421b-94bb-d77287bf13de	98098a02-109c-4757-8711-518fb8dd7021	AP076	King		5-6 Feb PA/ CONFIRMED WITH BU AMI 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.479364+07	\N	\N	7c65262e-f192-4f30-b3eb-78cbab4dd49a
ef40459a-a636-481e-8baa-ad67900840b8	98098a02-109c-4757-8711-518fb8dd7021	AP077	King		5-6 Feb PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.479435+07	\N	\N	a938852b-dc34-44c0-8cc5-5dddb0f33f5f
47c52711-9c41-4184-b1a3-934ea3b89374	98098a02-109c-4757-8711-518fb8dd7021	AP078	King		5-6 Feb PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.479519+07	\N	\N	140a4a7f-a803-4be5-b59e-1b36654e96b6
527c7bd0-21f2-4bc7-8846-97d7b38acfba	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST006	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.479696+07	\N	\N	f822b0b5-c292-4f5e-8511-3d8490d18071
bb4d7d6f-868f-4969-ac42-9eb4829c9ddd	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST007	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.479789+07	\N	\N	46bdf601-3657-4e91-b66a-c6048f706825
ad2927c8-88f2-410d-82f4-21eaed6e8646	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST004	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.479884+07	\N	\N	c31e4d8e-876f-489d-997c-729c62fa383b
64063ccd-d0d8-441f-bd30-297327d9b7a3	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST001	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.479983+07	\N	\N	ba84de0a-2cd1-48ca-a52f-d92776935e26
06353879-1dc5-4b73-8bb8-0c0e5eed3f85	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST002	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.480063+07	\N	\N	76b3d964-18bf-49f7-b5f1-0f56b686cc48
f33a2f34-4681-4cd9-89c3-c466450b4fca	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST003	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.480154+07	\N	\N	b217600f-d3ba-4c82-a14b-c24745b15c02
15e1dada-2725-4666-ae6f-29b547d89612	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST005	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.480245+07	\N	\N	c16c0a0c-b2b2-4214-a275-595eddc7325f
790189e9-4311-442e-b093-2178e68af2b1	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST170	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.480344+07	\N	\N	9b800ae2-4297-4767-9113-b821b0773376
9f154a49-9805-4acd-bb83-2c7c820f63b2	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST142	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.480683+07	\N	\N	d7360a38-e41f-47ab-807a-7ee28ab012e5
6c0d72f8-a826-462f-8fa5-ee35ff0985ed	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST142	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.480791+07	\N	\N	8b91dcb8-5d68-499a-a94a-9f9acd93f6dc
8da8c38a-b16c-4243-b431-654b0394220c	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST143	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.480947+07	\N	\N	54503103-d813-4816-8fc0-59d9e0a6f2f3
d9a1f284-e68c-4ec5-b665-7ac887690fca	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST145	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.481108+07	\N	\N	2d2b803a-319f-43ce-9922-799f2e20a2f8
ac102914-2b0d-48d7-87d5-37f2fa6831ff	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST143	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.481216+07	\N	\N	ef936abc-6a7b-41ff-95de-392848845ae6
85a535c5-6ab9-4445-a8f0-566686ed036f	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST144	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.481308+07	\N	\N	3ecd6ad5-2f05-4e20-aa58-671bb35f663a
e4fe9214-a2ef-46d6-8432-75d692d9693c	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST145	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.481385+07	\N	\N	f987d907-eb13-4f7c-bccc-66cd9a1caba0
25aa2d86-44e7-4c44-b8c1-6429d2f47f2d	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN029	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.481501+07	\N	\N	d6d2f969-b16b-479d-8bbe-ce3364aad610
23afe1f1-617d-48b2-94c1-174d6447cef8	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST031	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.481634+07	\N	\N	6616f872-8a5c-4ab4-a2a8-833b6dc3b534
f26b2f60-eaff-4840-a1c8-f8ec5c5a2d7b	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN030	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.481753+07	\N	\N	121510b8-9be1-4a81-9714-8b6b456e50b9
6daa34ee-04b9-4b59-8166-ec37180f5c15	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST032	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.481938+07	\N	\N	a0c0fab3-18d3-449f-b93b-e7b044ba2563
ed5a09e2-e7f6-448b-a177-de1ada2ee754	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN168	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.482052+07	\N	\N	66611c39-74dd-4e86-9fdf-f76a10d9d16f
c7777cff-c62e-4147-b425-3aa86b345e0c	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN031	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.482145+07	\N	\N	3412305b-c3c2-471e-98b8-4bc6382de1a6
86fbe565-385a-4ad0-978c-f68790363182	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN032	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.482241+07	\N	\N	05012833-43bc-4892-8463-1143ba928b64
94f36efd-be31-495a-934e-fad5ac8bd8af	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN033	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.48239+07	\N	\N	f2e4f584-4565-4d69-b622-3ac333660867
a5845d03-c441-4714-b936-97268f655a4e	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST033	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.482476+07	\N	\N	6a242d67-0d44-4e58-9fd0-7aebbf35878e
0fdf200e-54c8-4062-9a2d-4f4fc33d1ad5	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST034	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.482564+07	\N	\N	ae017d6e-5880-4b04-a74c-a5049bc16bd3
052ec5e7-cd2d-4727-90ee-e7d3558c1945	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST035	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.518626+07	\N	\N	94720bda-60a2-4c02-bea6-fff92687e4cb
50ab9466-30de-4710-ab5d-78150d886893	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN034	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.537321+07	\N	\N	c4ffe9cd-7d54-461a-be84-b3b3c26ff813
45a2f1cf-34a5-4929-993f-48efbd17bd53	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST036	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.537569+07	\N	\N	4993eb4b-89e5-4da8-a110-ced65c53ed3d
6ca6c099-494f-4d35-bbb9-508ac58bd6ce	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST037	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.538091+07	\N	\N	02f0825b-ad0a-43c3-a3ed-38ff889ae1e7
abbad95b-a663-4e22-87c6-1eaec944612a	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN035	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.539501+07	\N	\N	8ba304c3-8209-44c8-8041-bb1101fb1786
9601a486-d03a-4517-8d5b-7d9a96761674	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST038	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.539774+07	\N	\N	5763b198-f5df-4e73-a79a-fdeee255e158
be730d0b-944b-4e7c-a0fe-f8b2a87c627a	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST039	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.540034+07	\N	\N	cda81773-4103-49a8-9645-53330b51b51d
2dcde90c-111d-4ce8-b253-49c8a2f9c50f	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN036	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.540156+07	\N	\N	e3e5ddd6-5a9a-4346-bd27-dc5219723347
763578af-e109-4900-8e52-df02980c7b59	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST040	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.561933+07	\N	\N	b67d9d6e-cd41-4046-8058-ccb5e123e87f
a1d5295d-e308-4b97-9f2d-0dda3ee9854e	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST041	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.564258+07	\N	\N	92a6e5cc-624b-4378-809e-5b66ab8bcc25
bf7526fa-ff62-4bee-80ba-95ec5ad005c2	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST042	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.564483+07	\N	\N	0f8472d1-6e1f-4442-abd9-a0b5acf2bd3b
ae2db445-7c7a-43d0-869a-11f5558a0142	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN037	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.564649+07	\N	\N	4cfd9762-8169-483e-b373-3bdcdb2d13e4
a158dde6-98c8-4301-ba9d-2d25baffc10e	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST043	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.564786+07	\N	\N	a7dfed31-e5ab-477e-afba-381af5611a39
980a722a-31bf-4615-853c-41f04ab9b332	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST044	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.565114+07	\N	\N	de796163-5d38-4c8c-9f43-19b57b5bf7c6
007f777a-b456-4650-9b64-c1c0f8ddba22	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN038	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.56535+07	\N	\N	2bdc4824-3263-41f6-8890-d08849df2b0f
cbffa3a0-176c-46ed-aaff-a6edc0dd0c25	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST045	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.565505+07	\N	\N	404ef55d-5662-4deb-bce1-b4269bba1c7b
0cfdfccb-637b-40fe-b8fc-b135917b8daa	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN040	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.569019+07	\N	\N	1caf50ea-d01e-45b4-ae67-883aea385b4c
7fd83544-876c-402e-a21e-f436350d2f18	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN041	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.56928+07	\N	\N	3d17e867-9a87-4180-86cd-8cb7b2180190
627f972e-f6b5-437f-9d14-19f140fb124f	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST046	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.598478+07	\N	\N	33663f2f-1675-4a5c-b572-236d061214d0
af40423b-0046-4822-8bc5-86c5ce6992ce	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN042	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.604289+07	\N	\N	256a5e8f-9f97-4887-89c9-a960a3216489
e8a53541-35b1-4c13-9ba9-57dda2181839	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST047	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.60452+07	\N	\N	03ec259c-0be6-4b12-b45c-74c955d97099
bea03e73-cd77-4863-9114-dae7d029f020	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN043	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.606513+07	\N	\N	62f1cd93-8b78-4c2d-b90a-fe4120db3b26
ba6f6159-4133-4b68-a083-c60628c29020	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN044	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.608504+07	\N	\N	aab48e29-3031-4b51-a24d-0999ce253544
050836b4-4d7a-4742-aa04-49d95e3b3658	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST048	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.608685+07	\N	\N	f4c33616-fd01-4c63-9e64-b131a9588d0c
3605a683-7d7c-4e68-bc3d-0dd1b06490f3	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST049	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.609466+07	\N	\N	e98b7440-0b91-4d21-b07e-487ba19bef45
9a407f76-fbde-4e4b-95ec-7a5f8230b6ad	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST050	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.609962+07	\N	\N	f0b68293-f8d7-4355-8681-ac7214645e7a
2bfdf8bc-441f-4c57-8be7-612b63050400	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN047	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.611243+07	\N	\N	7ee6aa62-4e35-498a-89b2-5bb93667266f
892ce47c-fa90-4547-a6e1-cd1f930ed34b	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN048	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.611682+07	\N	\N	caf1967f-5c43-4001-a4d9-867bcba33dcf
26ecba70-4a3d-4817-b515-3884f1da39d0	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN049	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.61412+07	\N	\N	74cfedd2-3d9a-4fb7-b306-cb10a0953f84
1141a5c7-a0f0-4b9f-93ab-a1a6ee5eda35	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN050	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.614716+07	\N	\N	f5b351c0-cd39-46b2-927d-18af16db220c
3d558e38-ef97-48ec-9b97-8db905b3ae74	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST051	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.631111+07	\N	\N	224cb42a-a7fe-47b3-9a10-8cd2c6effa37
d214515a-ef3c-47a4-a0fb-4f6d07d6ba7e	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN051	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.631646+07	\N	\N	04ff23d1-51fb-4f17-b151-75e9f0251387
1877382f-b165-48e1-b28b-79994f5de533	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN052	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.631834+07	\N	\N	93797c20-a6f0-4b07-b766-38a8fdec4256
ea5c9b22-a218-4625-b5e9-c1bd0da09934	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN053	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.632321+07	\N	\N	25d22d6f-5c08-465e-9dc2-2df94d13131e
c7796563-c88c-401c-b6f4-7e64ff2dc7e5	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN054	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.632618+07	\N	\N	74070429-dd06-447f-8e3f-876072fb4350
da449647-595e-4852-be9c-1f3c4dd7edd2	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST052	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.635428+07	\N	\N	a6e448a3-1bc0-49e4-bb17-0bbd23277498
20b49c31-f586-4c65-9b24-bca51cb99bc9	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN055	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.63569+07	\N	\N	1111e792-a2b3-4d96-8548-558e257d8dc5
a0c850ac-c643-49d4-a261-8638a16dbfdc	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN056	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.636078+07	\N	\N	02baa66a-b348-465b-a870-a874358dd6f4
e14bec13-3361-4498-a770-3688ef39f9a0	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN057	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.63861+07	\N	\N	dd881091-f724-478d-bce9-baee939f9f95
88c95862-c20c-4f75-9429-82d0ac45f4cb	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN058	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.643427+07	\N	\N	a8b718c4-fe6f-4057-af23-e671a438085c
4debe691-244b-44c3-86e9-23d3722737c0	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN059	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.643814+07	\N	\N	8028796a-e973-4d7d-8bd5-f282e67fa5f4
b7d828f9-39ec-4b1a-9715-a31de0a4e979	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN060	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.659862+07	\N	\N	86a613af-0792-4b35-a7a7-28d3d123bdc7
b53f80c7-66b3-4b6f-bb6b-c84d923dee0e	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN061	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.661523+07	\N	\N	0fb2ad22-8e92-49b0-b29f-88dbe73dd70e
fb8a6e79-4ea0-4452-8504-36718f1daf05	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN062	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.662354+07	\N	\N	0099a3b9-428a-4175-8ca7-fa7992c84e80
7b32e355-ac80-4d34-a37c-cda5a20ecd11	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN063	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.663601+07	\N	\N	6537d00d-e7c2-4585-bfce-e8ac56700366
5cdbd567-82d7-4ca8-9185-4fa309d6ba29	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN166	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.664312+07	\N	\N	63863760-e457-4156-8800-0c3f0434aa48
1154fc2b-3e8e-4845-a5fa-e8655e58a802	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN064	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.664673+07	\N	\N	75900555-1015-4201-a717-c1f69c243b3f
7c9f05cb-1454-417c-a9a3-2d20e5abba85	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST055	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.665083+07	\N	\N	8068f954-2b5c-4947-b025-d758164a1093
0addc26b-9c58-4b4f-b46e-15aa85f19be3	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN065	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.665555+07	\N	\N	f27155f2-3c44-4bd5-b271-2596d42f07ad
2baed903-24fa-41ed-9566-d4ddc37d1158	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST056	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.665727+07	\N	\N	099544bd-d6a7-4042-9b10-d0d4f36a0031
d39630c9-8771-4991-93ae-2e9b76019ad4	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST057	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.665974+07	\N	\N	792344d3-c54e-406e-8b2f-c613ce08444f
a06b7255-2a6e-4723-bcea-eb411986fdda	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST058	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.6661+07	\N	\N	7d7111e1-5893-4335-a639-432c13d5a2ef
1522ec8f-7f93-4a4f-be38-e7ef8d5ceda4	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN066	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.677435+07	\N	\N	00176ddc-92ca-4137-98c5-b68facf6387f
bc10a1b3-9fd4-4554-b72f-32f3ae8dec15	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN067	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.690021+07	\N	\N	bef55a77-6914-4d38-a24d-d524ff3db02a
762c6dac-9e55-43bc-bbfe-dc639569b734	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN068	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.690666+07	\N	\N	f049944f-8250-4476-90c9-2cb4c8a79095
e79a62ec-c107-4115-8595-a5efa32a8626	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN069	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.691072+07	\N	\N	539de4c3-f6a9-428e-bdb8-981da2775faf
025b3fab-1490-418f-8e87-679a05fd8937	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST059	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.691388+07	\N	\N	8ecd65f7-ba3a-4fdc-85ef-8169956a01dc
59e99a5a-a81c-454c-b10f-67df89846aca	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN070	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.691694+07	\N	\N	089ef197-3366-4315-9281-9b43935b432e
ed4e252b-8f15-4626-9cf9-33f611f8e8f4	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN072	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.691893+07	\N	\N	9f734ca6-c04c-44f0-ac27-3d9bc01ccbff
26b5aa5f-4152-42bd-b407-dc08b47cd58a	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN073	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.692071+07	\N	\N	7522205a-6de1-402d-b1ae-f24c23bab745
8b56ac38-afa2-404c-bba0-47a64da8d855	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN074	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.692287+07	\N	\N	09692add-ddbe-4fd0-92fb-e32b12902a1b
a071fa40-cf01-4d88-8cdd-ee1a8755e069	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN075	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.692493+07	\N	\N	8963b995-8942-46da-8fbb-6073d34f43d4
c5fadd42-a1ba-4830-9f6d-3d4c8d73b41d	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN077	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.692702+07	\N	\N	5dc1a959-8f8f-4e2d-acb9-191bd7701f6d
620cd19a-bfa6-4367-8239-772644de21a7	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN171	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.692928+07	\N	\N	8e0cb3ec-ad06-4e28-9b40-629c7943062f
b0542782-caca-4946-80f9-6d43b88b6217	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN078	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.693094+07	\N	\N	7d024ba7-a808-4032-9e6c-b7d8d8cee960
b5bb1f99-fefc-444b-9146-520bad609fa6	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN079	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.693287+07	\N	\N	e3f2eebc-57b8-414f-b840-7c349c9f4167
75dfd49d-72f1-4da8-aa23-36de5a634701	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN080	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.693491+07	\N	\N	84f71779-0e30-4dcf-83d3-0e04842b2652
3d96d75b-5780-4d76-b23f-3600a2d355c4	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST060	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.693656+07	\N	\N	f8f243c1-096c-4365-b947-9fed67ccc820
e5a08d57-b832-42bc-acc7-f0f671375728	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST061	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.693917+07	\N	\N	0fe680ef-bf43-4cc1-a0e1-71d45ee721e7
a6ae34da-417b-4889-ba98-6a6f8b27488c	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN081	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.694186+07	\N	\N	80c2a9bb-dc78-4073-b328-3f7dd5319f3b
573bf059-cf5a-4d65-84b0-a401600bdb01	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN082	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.694376+07	\N	\N	feb4380c-3adb-4a67-acdc-f75d9c1363ab
3ab5bc1f-288e-48a4-abbc-70d95c5cf78b	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN083	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.69458+07	\N	\N	c289bbca-6ea2-43f5-8129-66536a10b3ca
daf75495-7a78-4d4b-b56d-a34ece673dfe	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN084	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.69485+07	\N	\N	1cefaa9a-77fd-4d92-a713-bf6ad08db24a
d74b058d-9ec3-47df-bd6b-96a9eacfb7a9	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST062	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.695085+07	\N	\N	0cb77ce5-0ee6-4bda-a891-2186d6f2d3e9
f1fb7e8f-e189-4968-94c4-b41320f0f93b	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN085	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.69532+07	\N	\N	9190549a-b738-40f0-a7ba-5c928d7b7b22
3e06bfeb-028c-442c-8678-3b49b8daaa01	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST063	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.695574+07	\N	\N	f3a5be9a-3380-4179-a67d-db3cb2969110
57d7df6f-cb7a-44b4-a63e-7fd819ee409e	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN086	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.695775+07	\N	\N	db5b6a40-4202-495f-8ed8-12384589863a
938a0091-2958-4099-a90c-3c5e5d84ad6b	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN087	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.696112+07	\N	\N	826b10ec-3374-4aaf-8cc6-58b91892702b
9149692a-32e8-4b9a-bd1e-8a87aff61061	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN088	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.696478+07	\N	\N	1b267e57-b708-4606-8834-6228ea726ea8
f943eb00-475e-4d6e-80c7-7147f7dbb1d6	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST064	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.69674+07	\N	\N	55a7e011-ce7e-42ba-a517-837fee44eb72
b83feccb-cb2e-4560-be34-6ff3b14bdd41	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN090	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.697146+07	\N	\N	3d065cc6-7d8d-47a0-b132-7103447c2ef1
fae3cc41-363c-4b55-8f82-a4e5ce0421df	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN091	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.697616+07	\N	\N	6b2b0cc5-aa0b-4a33-b190-91043300c63d
98e04749-477d-4416-b9aa-6e542e39012a	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST065	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.697866+07	\N	\N	1a62d0d2-b064-4652-ad80-47a6f442d762
4e7cc6f0-6219-4c5d-9c06-49e55abc8b7d	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST066	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.698382+07	\N	\N	97f9df7e-7c3a-46fa-945a-8dfd8370c1e4
7f22ad9e-b6cf-4a92-9ea4-49be9bcc7579	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN092	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.698719+07	\N	\N	c06509f2-4f7e-4000-9749-45f1fcd3c105
46314e86-73a6-423f-9729-a47d4405508b	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST067	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.698947+07	\N	\N	c3a5bc13-c9b7-4e3d-b536-52c05ec251ab
b4d8da8f-77ed-437f-859d-603e511aadc1	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN093	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.699112+07	\N	\N	c98254ba-f04b-4544-9403-f4020378b1ef
33e6d45c-d083-4634-9bad-48b8694003c9	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN094	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.699359+07	\N	\N	777a8605-9c5f-4e14-9bc9-845f5c5788e2
3935911c-e9b8-40cf-bd0f-e2c2451ce3e0	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN095	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.699546+07	\N	\N	479b1594-2c4f-4293-accd-870d4bf7f8fa
b8ec373c-aac3-4f53-ab84-0baea4531f47	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST068	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.699809+07	\N	\N	541261d5-ca71-425b-8572-db5a29faa33e
cf17790b-4967-4103-945f-3db3180db834	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST069	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.700049+07	\N	\N	f70ca186-38e1-4a7c-9270-4d70158c2500
bbc2b9b4-670e-4576-9a5f-3945803fee9f	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST070	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.70051+07	\N	\N	018fe611-2669-4005-b1a6-c61da5d95bb2
36dce50e-eed8-47ae-ae54-b2bb8b160abc	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST071	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.700745+07	\N	\N	b5752f83-409a-4699-9b6b-a723f3189be3
59be71ef-13d3-4bd3-a22d-7bc15851ef84	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN096	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.700915+07	\N	\N	aba01043-ae86-440b-aaa0-56dcbbb7b594
63a5b481-d136-4977-be61-1763fb2e996f	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN097	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.701166+07	\N	\N	cfff10d5-7aa7-427a-95c3-56bddc8ab786
994cf354-1bfd-43a1-9b1a-a24a2f9b4c34	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN098	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.70133+07	\N	\N	5c6ee261-e95c-403a-9388-def6f728f1b6
af4eeb04-f171-4b41-bb2e-f27d7ea1f5ef	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN099	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.701463+07	\N	\N	7354d372-75b0-498d-9f65-54bb72596f44
c49be1e5-fa06-4680-b905-3e17b3dce3e1	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN100	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.73521+07	\N	\N	ef9af729-7b2d-4d84-af9c-3a74e3e71582
34d15a8e-b744-4983-8268-0ae4571403db	98098a02-109c-4757-8711-518fb8dd7021	AP079	King		5-6 Feb Stay Hotel Lain 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.73552+07	\N	\N	4fb83da0-60b9-4172-969d-8859f10e9b4e
8c2ca9a7-5803-46b3-be40-67d392281675	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST072	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.735773+07	\N	\N	f764cc16-003e-4ff4-85ad-9fa810e13759
a96d9410-dc5f-4cc6-88c7-484aa3fa1dc0	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN199	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.735874+07	\N	\N	5f306a4e-2cd4-4366-b08a-925954d26db4
c00016e1-adcc-4f58-a805-c97f8939a3cb	98098a02-109c-4757-8711-518fb8dd7021	AP081	King		5-6 Feb PA // king non smooking/ Kamar bersebelahan 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.736248+07	\N	\N	5afe6523-a9dc-4b3d-9515-26c92ecc9a83
fb059071-8be2-404c-9064-ea7c4fc08afb	98098a02-109c-4757-8711-518fb8dd7021	AP141	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.736407+07	\N	\N	29bbe960-19b8-4cca-b057-75af7db513e4
ecd2a24d-2f0e-4c9c-a3f3-0d4e371d56e3	98098a02-109c-4757-8711-518fb8dd7021	AP082	King		Req :Bersebelahan dan Kamar Smooking Room	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.736831+07	\N	\N	345caf80-cca2-4086-9ad8-c71b7df74346
1b004e7d-ac77-4589-8026-151d7e716625	98098a02-109c-4757-8711-518fb8dd7021	AP083	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.736967+07	\N	\N	ca2aaf49-7956-46c1-a509-3502bb2f88f2
a85aca4a-6159-48ec-b3a9-b9beb4ec7174	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST131	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.737198+07	\N	\N	5a4d35c4-a4fa-4a0f-bc5f-f4808dca427a
0b69910c-5f75-46f9-8a8b-10502faccf2c	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST150	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.737311+07	\N	\N	d881fec7-156c-46e8-b98d-710a8d99c467
2cc0428f-12df-49a6-a1be-4320da8b291e	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN101	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.737425+07	\N	\N	23177bcd-1c29-4a17-b672-a76c1056b913
82cb1ad9-89e6-410a-a1ec-b53dca6c5da4	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN102	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.73754+07	\N	\N	7160cf08-736c-4432-af3b-433c97ce114b
3e664512-d9bb-4a95-8af4-e15be5b24a21	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN103	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.73825+07	\N	\N	18aaad43-113b-48ff-8b38-074fd324d55b
65236423-b364-4184-b0cd-ad7aa5dc1653	98098a02-109c-4757-8711-518fb8dd7021	AP085	King		5-6 Feb Stay Hotel Lain 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.738579+07	\N	\N	be82f970-5c47-474f-b390-0ae6cf406bc4
7774695f-2353-4777-ab35-3aed54f5b013	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST073	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.738687+07	\N	\N	739ee125-da7a-4149-8313-66856a4fc015
e8d9143c-c648-4c35-a4e8-9492bac8e307	98098a02-109c-4757-8711-518fb8dd7021	AP086	King		Pak Edward Period 6-9 Feb (6-8 Feb Cover by TAM // 8-9 Feb Cover Personal Account)	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:10.000+07:00	2024-12-21 16:58:37.738907+07	\N	\N	e4c312c7-10dd-4df3-bb9d-451fc1fc2346
74fc8d83-a603-4a74-b239-f09156003661	98098a02-109c-4757-8711-518fb8dd7021	AP087	King		TBC 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:10.000+07:00	2024-12-21 16:58:37.739011+07	\N	\N	ca711b62-323d-490e-81c7-6d4094356f9e
803b4784-dfe5-4551-ab97-d69da558dd39	98098a02-109c-4757-8711-518fb8dd7021	AP088	King		Ibu Melani Period 4- 9 Feb (4-5 Feb Cover by Lexus// 5-6 Feb Personal Account// 6-8  Feb TAM//8-9 Feb Personal Account)\nReq Early Checkin 12:00	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:10.000+07:00	2024-12-21 16:58:37.739118+07	\N	\N	333736fd-276f-4dab-9ff8-6d78190b2d54
60392ab9-d808-4632-8533-0da5fb56ba9c	98098a02-109c-4757-8711-518fb8dd7021	AP089	King		5-6 Feb Stay Hotel Lain 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.739226+07	\N	\N	9b3cb55f-589e-4ece-9b20-85378410d9bf
9b9783cb-947e-406d-9273-02fc1ba58249	98098a02-109c-4757-8711-518fb8dd7021	AP090	King		5-6 Feb Stay Hotel Lain 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.739335+07	\N	\N	0c4f3cfb-efc5-4772-9965-b70e986427b9
42cd316f-60ce-4023-ae86-79addc04bfee	98098a02-109c-4757-8711-518fb8dd7021	AP091	King		5-6 Feb Stay Hotel Lain 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.739442+07	\N	\N	d5a24223-c690-4584-b437-2b40e7a1b2bd
e6be83a1-0962-4df0-a8e1-c7d42102e37b	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST151	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.739551+07	\N	\N	36b94b98-322f-4348-b2ce-222180ce0ecb
5043b2e9-4194-46b8-a17c-988ed706a337	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST152	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.739664+07	\N	\N	39cacfbf-25ec-4243-8eb6-c350d923922a
93a2bdb4-b40f-4ab5-b689-86d586f87700	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST152	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.739777+07	\N	\N	0c179b4d-29d5-4a26-a396-14ea342b6d64
f07b875b-f4b5-40ed-9849-d8bfe6fad11c	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST153	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.739885+07	\N	\N	fa9e41aa-2805-4619-802e-985353ec2a2c
4e8b2099-b892-4425-b8c5-aea6e1260f1c	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST153	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.739991+07	\N	\N	b58e105e-2b0f-49e7-a41e-6627e2082a2a
f4ed14f5-79dd-4d40-a3b4-3ffd6855b622	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST074	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.740736+07	\N	\N	152b5c4a-a31d-4bc7-aeed-1e77134a1cde
2e91cde6-fa8c-49bf-99c6-54acc7204f57	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN104	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.740849+07	\N	\N	0a0fde27-ad7b-43ea-88ed-f70c0b50ca3d
c3f713ce-73dd-4bcf-9474-6bc300967375	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN105	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.740961+07	\N	\N	c4863aae-b5d4-4622-9955-c6b4505e2f2a
a3180c4d-287f-4ea6-b744-36b3ab9fac71	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN106	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.741072+07	\N	\N	e6642a4f-64f6-4286-a3b1-bbe2522501b3
af31b912-a72d-4891-9198-d69f4442cf5a	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN107	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.741182+07	\N	\N	66f96843-5a9b-4243-ac56-fbb4c20af96d
b8140fb1-4225-4e73-8506-508ddac2ab30	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN108	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.741288+07	\N	\N	529dcc7b-3646-49cd-8aae-6ee2193d13ec
4dc0e42c-cb08-411a-9365-9c9539ece3d4	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN109	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.741402+07	\N	\N	86eb5434-5c9a-4708-9f6e-8a882f8e64b6
ee68d72f-5732-4d3c-b7c2-16f568a59610	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN110	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.741514+07	\N	\N	db5bbac3-5596-4b3c-9342-7325bb5fccc6
8a98b803-f9ce-4a4c-8e4d-d44a17aa586f	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN111	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.741616+07	\N	\N	7a3a2e6a-5c3c-46b7-b44f-f102ffcd0c97
4b2f5323-ddc3-4fe6-acc5-520b2248038b	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN112	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.741726+07	\N	\N	052ec681-b681-4e5d-b1c1-fe99fbc84758
e24bb670-ff8a-4ad8-ba28-6a41deecbe39	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN113	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.741831+07	\N	\N	2bc7d982-596c-4445-893d-fe18dfdbc882
d586fe07-2c0b-487b-880b-f4607774b625	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN114	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.741943+07	\N	\N	a9546ac7-8a1f-4107-927d-43c68414c73e
ca6a4547-b8c7-4843-bbf8-7d2c131bad56	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN115	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.742056+07	\N	\N	e1cee153-0b6f-4aa3-8f7a-9f70721566be
50a7e274-42a4-4e8f-9e66-d172bdffb877	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN116	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.74218+07	\N	\N	7f1c2dfe-f4af-4fb7-9a03-6ad86c3b2ed3
db018164-7fbc-4fcb-9395-b34b8e5a4118	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST075	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.745654+07	\N	\N	9dc3e5c3-0ad6-4772-ad94-d3c8d773ac6d
c5564edb-325b-42d6-b25e-e6bdbdd111e9	98098a02-109c-4757-8711-518fb8dd7021	AP093	King		5-6 Feb PA // king non smooking 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.746105+07	\N	\N	cf488f7b-27db-4b63-9518-f740c36c786e
eb07605e-c96d-4c76-8fad-7a1c4794b55b	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN117	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.746214+07	\N	\N	bd32890e-d6c9-4194-a333-bd5ce6fa5412
4026ab7e-2e30-408c-8db5-b64c44f6680b	98098a02-109c-4757-8711-518fb8dd7021	AP094	King		5-6 PA	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.74646+07	\N	\N	7d0346ef-a57f-441b-ab51-ac196a044a61
58f1243f-c8c2-42b7-b0cd-7311da3c34c9	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN118	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.746581+07	\N	\N	662af3ed-2d52-4ba1-9d18-ffb9f7a37011
4a1c05e5-9f25-4984-b382-8dca24cca8f3	98098a02-109c-4757-8711-518fb8dd7021	AP095	King		5-6 Feb PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.746847+07	\N	\N	98fc6439-7934-4bbe-8d74-fe06b5ca6163
f9bded5a-6ce8-44c0-9f98-26b8019a68c3	98098a02-109c-4757-8711-518fb8dd7021	AP096	King		5-6 Feb PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.746977+07	\N	\N	512105cd-e374-439f-862a-d6d9b6d4140f
8604e5f1-59e4-4240-af24-0b76bd4a555c	98098a02-109c-4757-8711-518fb8dd7021	AP097	King		5-6 Feb PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.747104+07	\N	\N	15ec723d-4b9f-478f-9c74-4ff402619299
30ac2973-f299-4f93-8627-29eebb32d1fc	98098a02-109c-4757-8711-518fb8dd7021	AP098	King		5-6 Feb PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.747231+07	\N	\N	22f36500-7b67-4c44-874a-807ac231c4ac
9c147e17-3526-4d19-9eaa-480f26fbfe56	98098a02-109c-4757-8711-518fb8dd7021	AP099	King		5-6 Feb PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.747358+07	\N	\N	debf15c5-4935-4fab-b321-1b31cdffd2c9
51d3bf7b-2959-4492-92f5-1b05468c75fd	98098a02-109c-4757-8711-518fb8dd7021	AP100	King		5-6 Feb PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.747493+07	\N	\N	6cae6c9c-8667-4fa2-8a29-d888e6c297cf
0929376c-3bcf-4d81-8baf-a10d730c8748	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST154	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.747751+07	\N	\N	b93ba25e-4b27-4a76-b884-6d08e99b214a
ffca168a-1f67-4e09-a094-c5283b037bdb	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST154	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.747865+07	\N	\N	65200624-3400-47bb-9e81-da914500808f
d5672f86-a22b-4cb2-914a-6164b50b5d54	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST155	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.747998+07	\N	\N	95b41584-fb4b-4d7d-89ba-a02c5b2e3731
3e21a745-53f6-496a-a903-6737e0600986	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST155	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.748128+07	\N	\N	fa90d9b4-2213-4300-917d-12bb43ad26b2
d18a9db2-c000-4300-96ba-8cc22310c907	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST158	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.748265+07	\N	\N	d856a8c1-8988-48e6-bff0-87bb2f462cb5
72c54448-0f63-47e8-b95f-663334d5b4a6	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST156	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.759225+07	\N	\N	cb408e3a-e4c7-4f3b-818d-37b5022174c7
adcac3e6-ce0f-491d-92c1-ebd4cc32b9a1	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN121	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.759419+07	\N	\N	5ad26425-7033-4947-8e69-b029844c3ab2
8cc33ef9-bd3c-4a5f-b98b-3499d97aa4b6	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST157	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.75997+07	\N	\N	a48ca549-cbf8-4a95-8e02-016df1a2802d
26daae7d-60a5-41bc-b18c-effa0488ca63	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST076	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.760085+07	\N	\N	0645a4c2-93ab-4516-823a-b25cef62898d
6b355f4f-8094-4379-86f3-555f825ba302	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST077	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.760214+07	\N	\N	1a4da4c2-9947-46b4-bac4-7037865f198d
96ca5399-b3ed-412d-b4a6-8e02c16fe7bb	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST078	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.760324+07	\N	\N	78ca6edb-c944-4629-be41-813f8232e6c2
9e619bd8-16f6-4c03-8f74-cdb201cb1a67	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN119	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.760502+07	\N	\N	2eb2e652-c615-4e04-9e32-e28228804392
0544aa36-2896-4c67-95ab-365791e03120	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN120	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.76063+07	\N	\N	e5ed2361-ca7b-409d-865c-5c8049780517
960f08fa-7e6d-4613-bdf2-06300adbc6fb	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN122	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.760747+07	\N	\N	17ef1ba8-ec43-4b79-855b-97a11f26513e
d33f84b3-8400-4e39-b8da-a8df9157d0ce	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN124	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.76088+07	\N	\N	49a0b648-cf78-4651-aaa5-edcf6dfaea61
c56003df-4e19-4cf8-9d55-a3a9b637c517	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST079	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.760994+07	\N	\N	89fd8c63-b877-490f-adad-db945bfd9548
f78af418-7489-4dcb-8e08-72474622ffd4	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN125	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.761115+07	\N	\N	6c1b2d40-cbbc-40ca-b736-63195955287c
e49db03a-1bb9-4d66-a19a-db16df458e31	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN126	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.761231+07	\N	\N	c594750a-ca38-4732-9227-c594232e0dd5
51731908-7d4e-462c-911b-d79debc0029b	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN127	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.761353+07	\N	\N	47694caf-8fdb-495f-a055-3658007c0555
66e8824c-f439-4939-a7b2-111ccaad0af9	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN128	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.761462+07	\N	\N	1c2bb30e-9369-4a4d-830c-98ebc8214636
60197766-99f7-408b-9ffa-94bc58340de9	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN169	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.761586+07	\N	\N	fb1e3e8d-100b-49ad-b177-15cf95b76d1e
0f49a857-253e-447a-9caf-d4178271c733	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST080	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.761686+07	\N	\N	cc51458c-bed3-4e76-8a7f-a508dc152d30
dd1c3eff-831d-4447-96ed-a4735ed2c365	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN129	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.761974+07	\N	\N	2bd95b6e-b034-4f08-9b38-6ffc41c36476
cd19cee9-1e3e-4fd1-ba9f-76019fe3b11a	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN130	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.762097+07	\N	\N	4a09b91b-ca96-485b-8495-1a5f594cb92e
ddc78778-ce5c-4033-bb2d-134467438e95	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN131	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.762209+07	\N	\N	7510a47a-a44b-411b-b286-8a9b1380db1a
9d297ad8-ac5a-4257-a72e-5ab92f28c94a	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST081	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.762324+07	\N	\N	4835a3e1-7eae-471c-b6ef-b48744030a2d
be7cfcb1-389d-4b69-af9d-81ba90f38a33	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN132	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.762437+07	\N	\N	d4fd79bf-016b-4a51-bc43-b11a5486283e
6fd5c1b4-56d7-4a44-9d56-afa384dd9b58	98098a02-109c-4757-8711-518fb8dd7021	AP101	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.766294+07	\N	\N	a8a5dd30-cccc-4b42-b9e5-114eea6d9ed3
56d5e721-ba1b-442b-87c2-9a012aadd56e	98098a02-109c-4757-8711-518fb8dd7021	AP102	King		5-6 Feb PA	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.766415+07	\N	\N	f323b3c8-669d-4687-a074-fbd7a3855522
3d3746e8-e66f-4534-92b1-e09fe9295044	98098a02-109c-4757-8711-518fb8dd7021	AP103	King		req kamar bersebelahan 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.767008+07	\N	\N	08b31756-8a51-4e07-bba2-7bbd8a1e4750
c7efdd9f-62c9-41f2-968b-a7e1bd103ac9	98098a02-109c-4757-8711-518fb8dd7021	AP105	King		5-6 Feb Stay Hotel Lain 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.76756+07	\N	\N	e5ca1ae6-ad17-4c9e-980e-38166709f370
8475e8f5-9806-4c50-9409-98309b439ff0	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST132	King		5-6 Feb (hotel lain)	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.767689+07	\N	\N	5bdb0b16-7fb9-44bb-a6e7-9cf7213504bd
006d89d1-a8e9-4f0b-922b-9fdf588a6f0c	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST083	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.767836+07	\N	\N	0dd577cb-e33a-4c80-817b-7d361e92301f
af6c2bbb-106a-4b30-b8d1-5dcf17f3f400	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST084	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.76797+07	\N	\N	70080662-0bc2-4f6e-9dd8-10622e95b6b7
9207a7a9-1d08-4a08-8e5e-76e4ee1b0a3a	98098a02-109c-4757-8711-518fb8dd7021	AP106	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.768327+07	\N	\N	7cb02f0c-0d78-4df2-a08c-96d40f000bc5
47db53d6-9b45-42cc-b1c5-d1dff0d99584	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN134	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.768448+07	\N	\N	9f8cd7c8-7e22-46b4-8a6e-6a7713936140
662acf74-706e-4fad-ac71-58611e2b92c2	98098a02-109c-4757-8711-518fb8dd7021	AP107	King		5-6 Feb PA // king non smooking // Near by Lift 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.76888+07	\N	\N	d1d606ec-f5ea-4a78-a193-0a20e90289fa
133c60e9-2629-4b5d-8076-41b2c8b7d1e3	98098a02-109c-4757-8711-518fb8dd7021	AP108	King		5-6 Feb PA // king non smooking 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.769143+07	\N	\N	560fc6c1-4281-4def-a0aa-00580fff73bb
c69d34a6-af3c-4088-a19b-7f45f10013dc	98098a02-109c-4757-8711-518fb8dd7021	AP109	King		5-6 Feb Stay Hotel Lain 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.769255+07	\N	\N	64ecf16f-b9b9-4a53-bf36-19ac5482e2da
602e48a8-1a3c-4887-9d18-ee631605662b	98098a02-109c-4757-8711-518fb8dd7021	AP110	King		5-6 Feb Stay Hotel Lain 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.769378+07	\N	\N	c5766328-f23f-4007-99e7-3d0bbceb7400
3d9d0b31-8085-463b-b659-9927e44dce0b	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST159	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.769604+07	\N	\N	92f69aa7-7d81-4cf2-be70-1dec05414773
33a32de5-bc8f-4aa4-8cc9-287cd101807d	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST159	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.769714+07	\N	\N	a0be987c-397e-44b9-8c2e-67b663d8d8da
7ec33a99-324b-431e-b5b0-9419abc94989	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST160	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.769835+07	\N	\N	7ff95dc4-cf3a-4613-8212-e945b521144f
b015aeb2-b555-499c-a986-df808e19d6e7	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST160	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.769942+07	\N	\N	cc0a1bf7-7ca7-4416-8c75-13043e6968b1
50b858d4-a151-4b62-b5e0-a9f613bf5823	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST161	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.770067+07	\N	\N	52c5cfdb-4832-4243-a0da-21871953cb6c
725adf65-b9ef-46b3-aefb-fe8695421749	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST161	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.770177+07	\N	\N	43eb01ee-dea6-4f43-b184-2bb2fb03c1d6
e8c5310d-638c-4310-811e-1c7091e46d56	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN135	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.770407+07	\N	\N	38e22d92-6989-4270-bca1-07fecb85059d
478af4f7-b6a5-4b17-968a-f23dd0ad7081	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST085	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.770513+07	\N	\N	a11b270c-5a5e-49e0-a2de-f4909fd97bce
8de8a731-c1b2-4437-b065-59a3bcbc6de1	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST086	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.770628+07	\N	\N	7510604e-20d9-4d94-bc89-e0a767a5b697
a956ed2c-adca-4096-9c18-ce39fe5eb6e4	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST087	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.770741+07	\N	\N	d660082f-56a8-4651-99a4-4e29a28cc3b3
fe2d2fea-d924-4468-9504-2a9992d4b5ce	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST088	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.770851+07	\N	\N	040fffde-6630-40ac-b299-b1f75488498f
bddb5d2a-2e9e-4305-bb3f-19ff3e6bf62b	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN136	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.770968+07	\N	\N	177d1ad5-51da-4ca7-8f21-232aefa09eb9
a1b9e886-a0df-4484-ad12-44d09dabc785	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST089	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.771082+07	\N	\N	3fa5db37-2a3c-4060-b6ef-afccdbe9fc86
a6935f2f-de1b-4574-9941-9b1ab4e7aa7a	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN137	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.771204+07	\N	\N	89de4ce7-276b-4050-a59c-dba225e7eece
853e4f89-42a1-48b7-9377-9fe7c9d89bce	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST090	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.77131+07	\N	\N	64957fcb-f4ed-43d0-a0fb-deaf24c548af
b9fe2eff-cc75-4607-aa06-2122f88f4f75	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN138	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.771426+07	\N	\N	d530e8a8-4ef3-49fb-96ae-f78d01ed201e
57385247-1abd-403c-9815-e30cb2241185	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST091	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.771553+07	\N	\N	7630b4c5-e2b7-44d1-a016-b4a5458f9732
d081ad86-3d09-4ede-b94f-547cf993a63e	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN139	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.771678+07	\N	\N	54b1d254-e8cf-4d37-9510-d4900ace8229
ddb98070-6a09-4cfc-88a0-269204980b01	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN140	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.771799+07	\N	\N	5a40a635-a882-45dd-bfcf-c0f4c3da4869
d2dbd8ad-af1e-44a2-bb0d-65cdf80eb6ed	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST092	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.77191+07	\N	\N	ba3b5569-6bcf-4a86-97a8-e7af4e8cd649
30488149-65c3-45d6-ba1e-511cf4ddcae3	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST093	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.772034+07	\N	\N	b7cd724c-a98d-4cfe-b5ac-66fcc601fd3f
6c266547-49bf-44ff-84ab-e26d8f72f223	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN141	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.772143+07	\N	\N	5aabcf4b-413a-4840-b16b-34d1a45b738f
51c3ecc6-1e34-42f4-a5a8-792ac88be26f	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN142	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.772251+07	\N	\N	44e65818-9eca-4ce2-aebd-9148d8664f64
3cff6f8b-8d28-4854-b893-71d18967c0d7	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN143	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.772369+07	\N	\N	8af67b6d-a236-4294-a179-cf3877263ab1
a74f7765-cda5-4172-959c-20dc90d7e831	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST094	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.772477+07	\N	\N	e9b23a49-fb6d-47f9-bfc3-fca7a96286f5
68aa286c-da70-4122-804f-bb2264a44d22	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST095	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.772589+07	\N	\N	2592b39c-fb8c-4c68-a6df-dcbe1b137317
4b755d60-09b2-4010-a959-ab2cb4397e99	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST096	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.772706+07	\N	\N	73a9f238-f6b9-4b77-a8e9-fa1d443028a9
6d47c703-2cc6-4b38-8589-22fe9f6cef90	98098a02-109c-4757-8711-518fb8dd7021	AP113	King		4-5 Feb Cover by Lexus //5-6 Feb PA // king non smooking 	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.778608+07	\N	\N	16d0cc08-7211-4220-a461-85ff355aa59f
6c3bb8c8-ff00-4d7f-b0ac-aab56e939ad4	98098a02-109c-4757-8711-518fb8dd7021	AP114	King		check in tgl 5 - 6 Feb dan 8-10 Feb Extend 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:20.000+07:00	2024-12-21 16:58:37.778726+07	\N	\N	12a75f7e-1b05-494d-b636-d11aa49b4f41
f8d35e18-f8d2-477d-8b0f-2fafa7be7e76	98098a02-109c-4757-8711-518fb8dd7021	AP115	King		check in tgl 5 - 6 Feb dan 8-10 Feb Extend 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:20.000+07:00	2024-12-21 16:58:37.778839+07	\N	\N	ab105bdb-86a7-4f21-a2fc-8b409d9dc558
63847372-a568-4c91-91ed-cd0b46f5614f	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST133	King		4-6 Feb PA, 8-10 Feb PA 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.779079+07	\N	\N	734c8b35-8392-4c04-8a2c-4c9ca801a461
684a2532-4b82-46a5-8d22-49b80c21ad43	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST150	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.779193+07	\N	\N	2f654d72-3f50-4c02-9bdf-ccd15f1e0990
033b8d85-bab8-43d4-9e72-cdaaf0899735	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST097	King		4-6 Feb PA	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.779312+07	\N	\N	052b7ba1-36e6-40e3-8763-74c686d68882
b9b07035-852f-4029-9157-bd78fc72fd07	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN144	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.77945+07	\N	\N	d4d349e6-df54-41eb-8d52-5e69aa316ee7
df4d40c2-c506-435f-9cb3-d4f731382709	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN145	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.779567+07	\N	\N	152c9382-061e-45ae-b1c4-31d49fd4f54c
cf089de0-58c8-4ab2-8e60-de89d89cd76b	98098a02-109c-4757-8711-518fb8dd7021	AP117	King		upgrade junior suite bayar PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.78005+07	\N	\N	8676af9f-e95b-4464-a8f3-37157079ba32
c007c945-2831-4d53-adf6-cdfbc34e1112	98098a02-109c-4757-8711-518fb8dd7021	AP118	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.780177+07	\N	\N	1a62404a-cb7d-430e-b5e7-f693e6b84a77
3d00f2c8-ab69-4ffa-9d09-cb721c5463bd	98098a02-109c-4757-8711-518fb8dd7021	AP119	King		Tidak Hadir DPA 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.780292+07	\N	\N	5eae3270-ae86-4b13-b85f-0b7bb654820d
d14fdc48-2ec0-48bb-b56f-739170232857	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST010	King		5-6 Feb PA	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.780564+07	\N	\N	1d6d7d6c-d205-4d22-8dec-fe5ccecdf4db
ea69db8a-b370-479c-931b-9f3d71871367	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST162	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.780698+07	\N	\N	f39cae81-c697-4fa9-bbaa-b48658682710
febde026-4473-4c9b-8086-7b3800f642ed	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST162	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.780812+07	\N	\N	365a78e6-42e9-4d1d-95d7-ee0d806777e3
b47808bf-b350-4d7f-a551-59f59f41ee98	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST098	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.780938+07	\N	\N	65b04925-0a3d-4cea-b319-d739f78fbe0c
c86c2d65-f8c8-4b73-b626-8373cc64d4b2	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST099	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.781036+07	\N	\N	c0613d55-9128-40aa-ad57-89b429c2a7e6
0b703d45-f2e6-4943-8472-ca529c9ae83b	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST100	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.781165+07	\N	\N	bf11b350-1255-47f3-bfeb-e471c1e4c480
b89620e4-d2dc-46a0-b98b-b4674df4a80f	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST101	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.783282+07	\N	\N	f51c8d2f-0487-4769-9aac-2d370ccca09d
5ce03bf3-6496-41b1-8cc8-a503910641e6	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST102	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.783398+07	\N	\N	b42e7c75-6eb6-4af6-840a-5777474f03be
d64cc61a-4475-4b31-a4bf-7ea75b4bb489	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST103	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.783528+07	\N	\N	5684596c-d4dd-4936-86ac-f884ecbb824a
f59f64eb-f488-40ab-ae08-97b7a0eec00f	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST104	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.783645+07	\N	\N	34e0e5c9-6471-4810-be2b-d3f0cfb14842
8a9d13c7-6931-41e4-aa56-32b2dc8f843b	98098a02-109c-4757-8711-518fb8dd7021	AP120	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.784536+07	\N	\N	720124db-c849-4e6b-a795-0451f978aa11
f1d33fe8-78a8-4c6b-8cb7-0135449e566c	98098a02-109c-4757-8711-518fb8dd7021	AP121	King		Kedatangan CGK - DPS  05 Feb24 :  GA422J Jam : 13:00 - 16:00; Kepulangan DPS - CGK 08 Feb24 :  GA411J Jam : 15:55 - 17:00	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.784639+07	\N	\N	a0ed28cf-3e7b-45c7-988a-e4b20fe5abd5
e8e02209-248b-4ee9-bc1c-bbb2ff920097	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST134	King		5-6 Feb (hotel lain)	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.784741+07	\N	\N	93b46e48-a4f3-4e16-98c6-8991a0d2a6c9
bbaccc84-afe3-4831-b681-2139c230c8df	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST164	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.784833+07	\N	\N	dfafd602-012e-466b-8331-8b048f0a2388
b35bdd4b-ad68-403b-887b-1fd08ad63676	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN146	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.78492+07	\N	\N	4ef8f60d-54e4-4ffe-b626-dbae6e32fcc6
7bd146da-aed2-4d0f-85a7-e9ff353e7718	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN148	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.785572+07	\N	\N	208c0b44-4bcf-4763-9cab-bd9ab74152e9
8c13499b-6cf5-4e5d-9b23-c5a20c90dbb3	98098a02-109c-4757-8711-518fb8dd7021	AP123	King		5-6 PA	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.785847+07	\N	\N	daf7c4a5-dff1-421b-b769-0f789b1772ec
5783f3da-a5e6-495e-ad57-4b8bf1189c15	98098a02-109c-4757-8711-518fb8dd7021	AP142	Twin		Tidak Hadir DPA 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.785941+07	\N	\N	d683cb04-3e35-4153-aab7-c68edf2af71a
963bc54e-4265-4409-8cd5-62e7bff3fc10	98098a02-109c-4757-8711-518fb8dd7021	AP124	King		5-6 Feb Stay Hotel Lain 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.78603+07	\N	\N	cb86e913-d0e9-44c7-8f67-7813645f424e
60fcf9f0-d3c3-407e-b392-aff788468ae9	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST138	King		4-5 Feb PA /5-7 Feb Cover by TAM	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.786133+07	\N	\N	5709d548-ea25-4825-8759-af6e514bd30d
fab0b72b-dee0-4e33-b71f-244a5451c7cc	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST011	King		5-6 Feb (hotel lain)	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.78623+07	\N	\N	407c3a90-3aa7-4f17-a4d5-03293fb68927
418274f0-b8ad-40c2-a529-76e5aec53e71	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST165	Twin		5-6 Feb (hotel lain)	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.786324+07	\N	\N	67a39a35-9170-4cb3-8c7b-aa8329dac6f0
533293db-060d-4e86-91f5-b83583a51b97	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST165	Twin		5-6 Feb (hotel lain)	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.786427+07	\N	\N	32d4a702-e544-49a7-b5b3-9898a22ea003
5c60c180-0869-4f03-914f-0326598804de	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN149	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.786531+07	\N	\N	1e629b63-fdf3-445b-b592-8cc1ff30ea81
61535def-9175-408a-8a2c-fda9dd3608c1	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST105	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.786618+07	\N	\N	c04af3d1-0dcd-4fb1-87c9-7cd5eefe5621
7965384d-bd4c-4b4f-9a9b-9264b0bc287c	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN150	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.78671+07	\N	\N	0100004e-4049-4f55-8286-54bf7921e46d
92a5be07-21ff-4115-8e9f-24775c84cd41	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN151	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.78681+07	\N	\N	610ca680-5cbc-4b76-a846-98ae135fb7eb
aaef77e8-03e6-49f6-a1c9-3889efa11681	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN152	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.786901+07	\N	\N	641b9523-d357-45e0-9096-f0d72b813491
35dcca2d-c82f-48b5-bbac-e001cf04b449	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN153	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.786997+07	\N	\N	d886daa5-f846-4a0f-a201-5d7f86fa0145
7f6b923a-9c7d-415d-8f9b-1876b538bb96	98098a02-109c-4757-8711-518fb8dd7021	AP125	King		5-6 Feb Booking Direct tol hotel	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.78779+07	\N	\N	ea9199e2-4ccb-4cd0-aeab-59a84aa06512
cb6a18c6-d9d4-41e0-963a-cc0966759145	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN154	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.787895+07	\N	\N	b0c6e41d-4a04-4703-b811-0d29ef5b00d1
85281e9a-d567-4489-b213-36501bf1549a	98098a02-109c-4757-8711-518fb8dd7021	AP127	King		Tgl 5-6 feb24 & tgl 8-9 feb24 (TWIN); Jadi cek in tgl 5 feb24 & cek out tgl 9 feb24	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.79213+07	\N	\N	c809f172-7766-4bb1-8d97-d9aa114da632
f57635da-17d9-4359-ae98-3f591eb583c7	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST106	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.79224+07	\N	\N	f0f84f37-dc87-4421-9dc3-23a95d81c269
607707b6-d6e8-4fbc-b439-b731e1a9d4dd	98098a02-109c-4757-8711-518fb8dd7021	AP128	King		5-6 Feb Stay Hotel Lain 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.792444+07	\N	\N	f36d5ae4-bf2c-4ee9-a74c-08d9d44bffe8
6f2510b1-5b7a-4adc-a552-4debd3a7988f	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN155	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.792547+07	\N	\N	e75d69f9-dc0e-4eea-8aa1-712643ea86fe
9575fb68-6cdc-499a-9fb1-441459b743d3	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN156	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.792647+07	\N	\N	50536377-35c7-4585-a726-dd30e1d5a1b8
0ad4a118-6814-4e64-9109-bb82699229ab	98098a02-109c-4757-8711-518fb8dd7021	AP129	King		5-6 Feb PA	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.793041+07	\N	\N	276a10a1-db95-4427-a241-51d743fb4fcc
5ee037b9-994d-4efa-976a-d4452b759b8c	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN157	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.793136+07	\N	\N	6823fe4e-ca5e-41ad-a7f9-bb338680ea32
d78cec87-376f-4e81-a422-42ae87fbd3aa	98098a02-109c-4757-8711-518fb8dd7021	AP040	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.793325+07	\N	\N	db656056-3790-4b15-8134-2204e14b5915
fd3bc3c7-b7dd-4c52-acd8-5a77c491d7ec	98098a02-109c-4757-8711-518fb8dd7021	AP041	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.793421+07	\N	\N	c7bbf32f-e7de-4c86-9a1d-0e1b8430359e
5da22387-0183-4560-ba06-bfada9b6490f	98098a02-109c-4757-8711-518fb8dd7021	AP001	King		3-5 Feb Cover by Lexus 	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.793514+07	\N	\N	653ea887-9283-4660-b3b0-9f3ff724b97d
ca8dbcb5-c796-4010-84c6-e250aba61148	98098a02-109c-4757-8711-518fb8dd7021	AP002	King		3-5 Feb Cover by Lexus 	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.793638+07	\N	\N	a0c9049f-1bf1-4505-9d6f-6b6b5b9b776a
73a9a79c-9dd4-4341-b73c-8254ad9b20f4	98098a02-109c-4757-8711-518fb8dd7021	AP003	King		3-5 Feb Cover by Lexus 	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:10.000+07:00	2024-12-21 16:58:37.793731+07	\N	\N	cc21ab84-5db9-4d28-b534-1fcddbcee385
c045fe9e-6d59-45c7-898e-fb6be05bd250	98098a02-109c-4757-8711-518fb8dd7021	AP004	King		3-5 Feb Cover by Lexus // ganti kawashima 	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:10.000+07:00	2024-12-21 16:58:37.793866+07	\N	\N	e39bc1a1-45e4-4c22-bfd0-7202076123cf
2560d325-99bb-4a5a-a409-4c1468cbe45e	98098a02-109c-4757-8711-518fb8dd7021	AP005	King		4-5 Feb Cover by Lexus 	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:10.000+07:00	2024-12-21 16:58:37.793986+07	\N	\N	e1ced018-cc1b-437c-b58b-b32260f5264b
c6b10115-94ee-434e-abbb-d6e3f948c06d	98098a02-109c-4757-8711-518fb8dd7021	AP006	King		4-5 Feb Cover by Lexus 	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.794149+07	\N	\N	0e7a0e69-d057-42e9-8bed-eb072107299d
55a35ea4-ef1c-43f9-941c-275854b18aab	98098a02-109c-4757-8711-518fb8dd7021	AP008	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.794267+07	\N	\N	81903966-8a11-4306-a1fe-80ecc6e7ac61
0e3c173c-f965-4125-8cbf-7413bd322add	98098a02-109c-4757-8711-518fb8dd7021	AP009	King		check out tgl. 7 Feb, request late check out maks. pkl. 17.00	1970-01-06T12:54:30.000+07:00	1970-01-06T12:54:50.000+07:00	2024-12-21 16:58:37.794425+07	\N	\N	3e847a12-f99c-4024-9364-c3a5a101001e
45c6d360-81b7-40c6-9208-5bdca3991ab3	98098a02-109c-4757-8711-518fb8dd7021	AP010	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.794606+07	\N	\N	6aa60953-98fb-40db-a291-47f30fcc7b1b
d17c6db7-090e-44fd-aea4-f29e32a8f17f	98098a02-109c-4757-8711-518fb8dd7021	AP011	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.794711+07	\N	\N	af659862-534d-47ef-b23b-cde8208ac119
91b01d8d-186b-456e-ab98-b82a0aeb75e9	98098a02-109c-4757-8711-518fb8dd7021	AP012	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.794827+07	\N	\N	e67f57f0-9970-455c-acd6-77a364b10701
29fef9e5-0cb0-4dad-8ba4-f3ed5e37ff19	98098a02-109c-4757-8711-518fb8dd7021	AP013	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.794936+07	\N	\N	e85c854c-8018-4e40-8595-162ac2fd7cd3
b4309b5b-7f12-4af6-9e53-1c59b9736695	98098a02-109c-4757-8711-518fb8dd7021	AP016	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.795108+07	\N	\N	c3f3e131-9b66-4a15-99c3-ce9e1ad046fc
a4ecfc32-0d10-48b6-a0fa-fdae68a131f7	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN201	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.795205+07	\N	\N	bbe3566f-7e56-4906-a102-25212558fe22
b24e3a55-2add-4dd6-bc43-8579cb60bdb9	98098a02-109c-4757-8711-518fb8dd7021	AP018	King		Req: Extrabed	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:30.000+07:00	2024-12-21 16:58:37.795306+07	\N	\N	6f372195-d90a-4ad4-b58b-d8689ed43eaa
1c9a71ac-16eb-4ea4-878c-7e9d49a3f68f	98098a02-109c-4757-8711-518fb8dd7021	AP019	King		 tgl. 4-5 Feb nya PA budget divisi, INFO Dewi 23jan	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.795438+07	\N	\N	8510d832-7795-437e-af74-3628730bfbef
f43e8100-b2a6-4c05-b1b7-73f7fea00e26	98098a02-109c-4757-8711-518fb8dd7021	AP021	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.79553+07	\N	\N	f1698219-574c-4436-ae21-79d421d3a694
988e7393-b349-44cc-a0e6-4e1a06296d4c	98098a02-109c-4757-8711-518fb8dd7021	AP022	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.795646+07	\N	\N	ad3ec013-442f-4e9f-960c-f61ef07b211b
8bdae186-ed9d-4c29-a360-6fde0928b972	98098a02-109c-4757-8711-518fb8dd7021	AP024	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.795736+07	\N	\N	e6d44b59-2d3a-42ff-890d-2388a45b081f
66f54234-14de-4e89-ade2-f3cb70c93b62	98098a02-109c-4757-8711-518fb8dd7021	AP025	King		3-5 Feb Cover by Lexus 	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.795829+07	\N	\N	163516db-0255-4140-b892-b79d05f8b6fe
1a8cf6b4-6f2b-4fd0-8176-8df52e0aff42	98098a02-109c-4757-8711-518fb8dd7021	AP026	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.795922+07	\N	\N	6f48dfd2-9fe8-4aaf-be64-14af7791a51d
1d2c3a6c-8932-4c84-9278-9106121005b3	98098a02-109c-4757-8711-518fb8dd7021	AP027	King		Member no : 8648123349, 4-5 FEB PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.796015+07	\N	\N	8c2776f9-4117-4ae2-88f8-d0f208a263ad
30a6c49d-db30-4880-9d3f-53a726dcfae1	98098a02-109c-4757-8711-518fb8dd7021	AP028	King		3-5 Feb Cover by Lexus 	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.79611+07	\N	\N	a330bc20-8049-451c-b8dc-db4fe02247b3
da4286e9-c3cf-4946-b84e-572dcec33f58	98098a02-109c-4757-8711-518fb8dd7021	AP029	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.796219+07	\N	\N	8d0b6d24-9012-4ea0-bc57-4ccc072ade63
c3705f15-932f-4bdf-b9c1-dddb649dd011	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN173	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.796309+07	\N	\N	f97c3795-efa6-4330-8585-f6a1bb968c7f
1147b56d-69f6-49a4-b670-ed94a70b9dbc	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN173	Twin			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.796398+07	\N	\N	cf8553ae-a089-49a8-b9b4-27fcf13c0fcf
61fe2a39-69b8-4534-8cb5-e14ae5528b6e	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN174	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.796491+07	\N	\N	3b71e205-8233-471f-bdd7-d99be6e4463f
27b8554c-209d-4ffb-85ad-3b13374c145f	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN187	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.796578+07	\N	\N	f952a86f-dd27-412b-ae68-b4a0973c349b
36b7f9c4-998b-434c-a155-711d9ce26288	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN185	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.796692+07	\N	\N	0b89b88b-887e-42c1-b2ee-359fbb21b786
8d70b6c1-4b4a-43bc-ab30-f14bfdbab0d1	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN187	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.796803+07	\N	\N	a379d595-94c2-477c-85cd-0e0e2b4e44a6
9b512e53-28da-4c0c-a11d-5d9c0f542ee3	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN174	Twin			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.796985+07	\N	\N	9f443df1-88ca-4080-b1dc-4ac3ebde3aa6
db4a6fcf-0103-46fb-9378-7e41bf0db68a	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN185	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.797102+07	\N	\N	685f7297-de62-44fb-914d-d6bb3014dad4
7d2097f7-b874-4125-a89a-0f662a03f201	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST035	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.7972+07	\N	\N	7786fa9d-8689-457e-9d4f-c1c34706c35f
8854854e-c694-4cc6-8dca-8314fbd5a030	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN198	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.797287+07	\N	\N	c1f66751-31fd-49d5-b1e2-c7417b080ae1
0755ea35-b0b5-4f82-b572-0268362b0542	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN182	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.797387+07	\N	\N	b9a088ce-8def-48f1-a54a-749e4384e832
9f19cb54-59ea-47d4-b265-1bf069b66847	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN181	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.797485+07	\N	\N	ea590a11-aa7f-4ee0-8539-ffcefdfc433d
2e1eff33-6db7-4823-b3ae-0849cf8155c8	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN183	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.798085+07	\N	\N	8df78ad3-7b1c-4628-8f05-cece0d76dd7f
fd21540e-fea6-4174-9796-a6c5c4f04ec0	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN186	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.798171+07	\N	\N	19a75637-f5b2-4e54-9e53-651a962790e2
94cf359d-9c0e-4259-847b-31ffac3ccee3	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN182	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.798284+07	\N	\N	c9c36368-24db-45c8-82b2-566fbd1049e1
cdbb76ee-5895-48f4-b6a8-fa7b9650c543	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN184	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.798369+07	\N	\N	5eeab636-0839-4c96-ac28-72f0a4deabed
5369fd3d-684b-455f-93e6-2d12516a6dbd	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN179	Twin			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.798455+07	\N	\N	8d8e96f2-7c9c-4ef0-af90-64c06fb501e5
dec4660e-1e7b-4575-898b-ca3ad788050b	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN178	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.79855+07	\N	\N	cecbfb74-aab8-4903-a54f-3ae7db08f042
068e33cc-4a0c-49b1-9434-94f99950c989	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN179	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.798638+07	\N	\N	f772da65-4c29-4b6d-8590-6b7a27755afc
63d09500-91f6-436d-98fa-a017b66a6b16	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN193	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.798736+07	\N	\N	ec1a062b-f6aa-47b4-ba62-fe5f4aba2576
e2540220-db92-4024-baa1-1ff5e0e4d412	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN192	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.798823+07	\N	\N	5e24905e-06ab-49d4-b8f7-1348cc865256
43bc6db1-5e96-4efc-b092-5b1123ce902e	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN188	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.79892+07	\N	\N	41090c17-442e-439e-b9cc-1c8b9e7ed773
f527619c-a0e3-4b7a-9463-ff8b43446d4b	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN195	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.799007+07	\N	\N	e451ec59-8e92-427d-901d-b7ed8c25fa34
f86ce28f-da25-4977-aa71-21ed676ecb52	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN191	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.799096+07	\N	\N	7e6673b2-f7d1-4316-acec-c67d61443890
8ea72dea-e992-43e0-9509-aa85ed654287	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN177	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.799183+07	\N	\N	75f9a517-6da8-4ac5-a8ba-b1d3d5f30c1f
cead2831-2e6b-49c7-9d01-eab1df22feec	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN177	Twin			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.79927+07	\N	\N	2857c802-079d-4dfc-8ced-cc404bde2d58
7d0cd32b-9f09-4976-ada9-ffbb7d687397	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN193	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.799362+07	\N	\N	e6c66cb2-9f38-4758-9249-e2b76bf9bff6
1c2a889b-5177-41fc-8fb4-2126ba1700bf	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN178	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.799451+07	\N	\N	b7b4f5a0-90fa-4bd7-b4c4-60b5c209fc64
0449479f-8940-459c-b178-26e14813da30	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN180	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.799637+07	\N	\N	72b1b659-c720-4193-b448-4c692e3ae568
26eaa3f9-d49e-4b2d-b026-aa8d88a39695	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN180	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.799736+07	\N	\N	c170c519-3653-48e2-a62b-c6cea2f2a4c2
3fc4c539-0d17-48a2-b50f-04a2271215d6	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN172	Twin			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.799835+07	\N	\N	e5741e0a-62b3-43a7-a34c-459438910aa8
c5ed27d3-4562-4c00-bea8-ed5cd18c727a	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN175	Twin			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.799924+07	\N	\N	20d129cd-5770-47c9-bb16-56dd416ea237
c7da0987-ba21-4777-8cbb-d254d6b8273e	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN172	Twin			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.800038+07	\N	\N	d2b875c2-27a0-4899-b3fc-24b69e91fb9a
280d8db2-9905-4c3c-a34a-1111c2dbef50	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN189	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.800129+07	\N	\N	ebddcb65-6667-4761-97ba-7c74c5e3342d
9def1224-328a-4076-adf9-33052c303164	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN175	Twin			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.800221+07	\N	\N	ae3097df-681b-46f9-8c04-accf31115b13
1114c806-a606-48d6-85df-3f7392452ea7	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN184	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.800312+07	\N	\N	f1c505f2-50c6-4063-88a3-57208d220cdf
6b5d80ec-39cc-4788-8137-48b971001585	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN189	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.800415+07	\N	\N	04b63c77-4da7-4095-803f-27aa800db0d5
e7033302-9dc8-4751-bf24-fe11f50ca32b	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN176	Twin			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.800703+07	\N	\N	d9721434-32fc-4850-8067-57ea1e92c823
3da2a972-23c0-4e86-8ef1-9dba93ab1a4c	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN188	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.800794+07	\N	\N	74b84d67-2c7f-4dc2-a6e4-648fa6a52bd6
5974939a-c2d6-4cda-93c5-5ddb43a01b40	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN176	Twin			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.800897+07	\N	\N	f37eea7a-eb0c-4b5f-84f5-623a1cd7fa4b
3d2d5cd1-5307-43ce-9659-9516e5afa001	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN190	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.800993+07	\N	\N	ba2668bb-f217-4f7d-91cc-f94a16e3e1ee
583adf8d-566a-4c5a-bbaa-afd92e010ceb	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN181	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.80109+07	\N	\N	016c6b33-b1b0-44c1-8519-df91c49e2738
c287c1e5-3fbb-4b6c-be00-ea30013a7cd5	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN197	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.801311+07	\N	\N	2cfe9e9f-e628-49e6-8d76-efc97588f5b0
8773c173-4218-44b5-8bda-c4d80c203e55	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN197	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.801408+07	\N	\N	d980656d-5ee0-4091-9dd0-5a8d2221b59c
a53aff60-30af-4062-9788-57677e76c6ce	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN192	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.801506+07	\N	\N	d6ecb45e-660a-4d78-8216-79e56e2e4fe4
0af9816f-3fae-4ddd-8b05-28376e1a808c	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN190	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.801614+07	\N	\N	27f2740f-8d6b-484e-abc4-2fbaa9345a85
05ce3888-0be3-4520-be64-cc8f793cebed	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN191	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.801716+07	\N	\N	f8198a0d-e69f-4442-816b-08f0f2ee474a
eca2efa4-fe73-4e2c-9a9e-57c6355e5e38	a1cdfc9b-4fea-456d-8594-5e119423adda	-	-			1970-01-06T12:54:50.000+07:00	1970-01-06T12:54:50.000+07:00	2024-12-21 16:58:37.801811+07	\N	\N	2a73393d-6dcc-462f-9df9-d6e4bed03298
1245d895-e383-4538-b3cf-83568ab82ac0	98098a02-109c-4757-8711-518fb8dd7021	AP031	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.801934+07	\N	\N	b3be9b4e-1a4b-4c9c-b73f-4c0d70921952
745254eb-7135-43b3-a450-634544fd7086	98098a02-109c-4757-8711-518fb8dd7021	AP032	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.802024+07	\N	\N	6ade91ac-8543-4011-a664-8e143fd7742c
6ae158fe-f7fe-42db-ae4e-a67607f385c6	98098a02-109c-4757-8711-518fb8dd7021	AP033	King		3-8 Feb info mba dian wag 23 jan	1970-01-06T12:54:10.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.802125+07	\N	\N	9c0a72d0-6332-4aff-9901-046d75fdeb2a
19c6596a-9d24-4905-8f55-1de639ba0b80	98098a02-109c-4757-8711-518fb8dd7021	AP034	King		3-8 Feb info mba dian wag 23 jan	1970-01-06T12:54:10.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.802244+07	\N	\N	18389773-151d-48d6-8a38-5153be1edc84
5b0795c4-a6e5-4062-b6cb-037797fb39f7	98098a02-109c-4757-8711-518fb8dd7021	AP130	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.803112+07	\N	\N	9f54a086-d8e0-4023-a30f-d18e16856678
13c9b0b8-63da-470d-b979-d3a7ec46bc8d	98098a02-109c-4757-8711-518fb8dd7021	AP131	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.819605+07	\N	\N	c9794f9e-e6c3-473f-a8f1-8c3d87fadcec
d2098115-adbc-45d5-86ec-b38feabfd719	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN194	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:54:50.000+07:00	2024-12-21 16:58:37.821468+07	\N	\N	a7ae14b4-55b5-42ba-840f-5973faf120d6
011359b6-58b8-43c0-b0a2-2c61f90af933	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN194	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:54:50.000+07:00	2024-12-21 16:58:37.856861+07	\N	\N	56a1784b-c3a6-42ce-90e4-856adaeab4a2
70c72c7e-449d-49f6-a6f3-2353d217746a	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN196	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:54:50.000+07:00	2024-12-21 16:58:37.860693+07	\N	\N	9e238816-e6da-4a3e-9c89-66872369e249
dd8904cc-584c-4f48-b76b-0688aa04a6a7	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN196	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:54:50.000+07:00	2024-12-21 16:58:37.861191+07	\N	\N	1710767f-cffc-4880-85c0-2b602606b0c1
c6ebf600-f963-4889-bd86-0bbba2c701dd	98098a02-109c-4757-8711-518fb8dd7021	AP013	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.861355+07	\N	\N	0f9d4c3e-7dab-47be-8829-bd231ae49256
c6bad340-8eb3-4525-8c84-ac3b70d0fcb7	98098a02-109c-4757-8711-518fb8dd7021	AP047	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.867593+07	\N	\N	98b6a6fc-33d7-44f2-9b39-a7b8665d1b42
52fd0a87-ac62-4a44-ab62-2e7888c3d376	98098a02-109c-4757-8711-518fb8dd7021	AP048	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.867754+07	\N	\N	1589491a-fb26-4b13-91f6-13aed56a68b4
50494734-3ffb-4ec4-afd0-e76151fca5c1	98098a02-109c-4757-8711-518fb8dd7021	AP132	King		rencana junior suite ocean front 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.86805+07	\N	\N	fcc3b0ca-ee07-4492-b261-ac151e3bf55a
4f659a68-e068-4eaf-9c45-1c8e12af63cc	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST135	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.868255+07	\N	\N	8e1f892d-a68f-409c-9524-86c24c061b51
1a62d266-6067-4cc4-af21-ed0737c29ab3	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST107	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.868369+07	\N	\N	cda6f315-d6e6-4844-bc9a-2b682fcdd76a
52d98cf2-57fa-4400-ba30-34726e0f8c3b	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN158	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.868507+07	\N	\N	25bcf40c-25e2-4e3f-8b89-b4251188b76d
1b9e0ac1-dc8d-408e-a9b2-821b7751522d	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN159	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.868671+07	\N	\N	ebbf078b-c1fc-4c60-990c-dd7ab34b0a54
c5252807-5c7d-4d8e-a4f4-f3a97a916287	98098a02-109c-4757-8711-518fb8dd7021	AP133	King		Kamar Berdekatan (FAMILY) ; 5-6 Feb PA ; 6-8 Feb PA	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.869214+07	\N	\N	32808eee-3407-4078-98b5-fdc422074e70
c9206d93-ab17-4441-a6fd-fe0d43fa2a6b	98098a02-109c-4757-8711-518fb8dd7021	AP134	King		Period 5-7 Feb (rubah jadwal) 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:54:50.000+07:00	2024-12-21 16:58:37.869338+07	\N	\N	8d5ecd87-d1f9-411c-88c1-70fbb6b58469
44e2b424-7c01-455f-ad04-0e3e8976b950	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST136	King		5-6 Feb PA	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.869461+07	\N	\N	7f92ff79-7373-4fd2-95c9-b1d664d0a2fb
a92d886f-d2c1-4bc3-ae34-91c46a9772e4	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST012	King		5-6 Feb PA	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.869594+07	\N	\N	bb92af4b-0fbf-4d30-bd9e-79aee45679c0
b9a8e8c4-e4bc-46c0-b08f-a3421116b699	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST163	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.869706+07	\N	\N	bcbc4f4e-2094-478f-bcba-d1248276087c
3063fddf-5b94-4b80-b685-49dad7ca8749	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST166	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.869816+07	\N	\N	b9916f4d-63d7-4ffd-bb16-eed49ed86889
00e9d120-a05a-4bfd-a1db-56e429f3423b	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST167	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.869937+07	\N	\N	59e47653-8f60-4ef7-86f0-f5f605963bf2
69953089-c1e5-404e-b8f2-d21cf63939aa	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST108	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.870346+07	\N	\N	c9f47228-3177-452e-9f4c-ee6e76ec8248
1f64f206-404c-4829-8705-3cfed476f682	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST109	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.870518+07	\N	\N	a7224fa3-19b8-4297-bcc2-42b88f26ef84
e1db6bf6-f9c2-4d30-a347-08a9a3a8647e	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST110	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.870627+07	\N	\N	7cf00907-54b1-4117-a74f-5bd7d557a150
aa59d429-da7d-4489-bba8-3fb5c00c7363	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN160	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.870757+07	\N	\N	2f93ce86-4977-4e55-8a29-99cce086f2f5
f4b04dc8-1740-4b54-8aca-dc6ac34953cd	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN161	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.870891+07	\N	\N	964033c5-00ca-4bce-bea9-79fbc65f4f54
9f64690a-6d53-486d-b08a-68ecb9ea95da	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST111	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.871004+07	\N	\N	34117cdc-be1a-4320-8de8-97472cf81f85
74492072-870e-46dd-9d35-0d3de6781ca4	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST112	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.871132+07	\N	\N	f2b6f2f6-3f28-4a84-8413-4c699fb7d43e
e41bfb8d-1d50-4bfa-a5fa-8de6e6dd9562	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST113	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.871255+07	\N	\N	847365b1-4215-4c3b-a4fe-05efe136d541
c7ddd960-6c2a-4774-be58-c41dcb68f7b4	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST114	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.871407+07	\N	\N	952acb47-4bfd-4cdf-9905-b620cec8ab91
f1b448a3-6079-4bc1-9a64-5b64f79f09b7	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST115	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.874871+07	\N	\N	793122d1-04db-4050-808c-e70baaabead3
c886b1f7-0a1d-4951-9d7b-7641eb47ecf2	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN167	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.876219+07	\N	\N	640274e7-ef20-4120-85d5-bacb185d81b4
f263eb08-1c7a-441c-9bce-7979f6858956	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST116	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.876537+07	\N	\N	fee8e748-b33d-486f-903b-7437276bfc9e
185dc7ef-7181-424a-aded-7c5039fc56cf	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST117	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.876839+07	\N	\N	5aa9de79-4ca4-4a25-ab37-93c7f3de16b3
3e89acf3-dbea-4463-b8d2-f39186b7ed0d	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST119	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.877119+07	\N	\N	1b531035-d19e-407d-ae84-5be566386dc9
03dfc226-e461-45c7-b4a3-6f61155cae8d	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN162	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.877339+07	\N	\N	f2132034-57f4-4ea7-80a5-b9979d5786a0
a0cd90a3-7d5c-407d-b65b-dd14a34fd1a9	a1cdfc9b-4fea-456d-8594-5e119423adda	-	-			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.877554+07	\N	\N	8b55684c-c039-421b-b20c-c807581fd33d
6e17d6a7-c664-436f-8969-9886e5050ae5	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST120	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.877812+07	\N	\N	09e1d08d-bd61-4355-855f-5669f734db49
01034591-6494-4058-ab94-4e200e2a8111	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN200	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.878038+07	\N	\N	075bbaab-6e5f-4012-9159-c633d017d2ee
7920f123-80f9-4f9b-875e-7bfc1af2b1c6	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST121	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.878371+07	\N	\N	0ec34593-09f6-48c8-8eed-b74009fe4449
5f16324b-ea6f-49eb-812b-1eb67f7de4be	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST122	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.87863+07	\N	\N	5dd49147-21c9-4a8f-bc46-1dd0cd6ff09a
b227fe21-2295-43e3-96a0-91f64133c797	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST123	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.880331+07	\N	\N	271d1529-6f82-44a2-89fe-8e86756401e3
51d00d80-7b6d-4c9f-b805-2e3666aa8db8	98098a02-109c-4757-8711-518fb8dd7021	AP136	King		period 4-5 lexus , 6-8 tam 	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.885449+07	\N	\N	b86406a2-772b-485c-b3ed-16a86f70ebfd
f757886b-48f7-436f-a77e-2a28567593d2	98098a02-109c-4757-8711-518fb8dd7021	AP137	King		5-6 Feb PA // king non smooking 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.885543+07	\N	\N	5011cd0a-a7dc-4aed-a233-370fcda6964e
e6c2b60d-9335-403c-9ad2-e033449ca6d2	98098a02-109c-4757-8711-518fb8dd7021	AP138	King		5-6 Feb PA // king non smooking 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.885637+07	\N	\N	27fa3ac2-477f-4818-af7e-0842a7a08e1e
2e35c047-d485-4a09-983d-dbcc5a6bb29c	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST137	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.885727+07	\N	\N	8839d4b0-23ee-4104-bf31-867d311fd41e
08f92f3a-10b5-4da8-ae69-3ef3f21bce1f	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST164	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.885823+07	\N	\N	29f0e210-6bc9-4fa9-9f56-5958ff7d6665
e5840867-a3fc-4f46-9311-d1a41380ef5c	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN163	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.885911+07	\N	\N	f290dafd-d012-4860-834b-cf24c2911c4b
688b0ac6-acdf-4d89-8afd-d03f0dbe9a2a	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST124	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.886003+07	\N	\N	3dbc8a89-0623-4d12-b982-69d3179e4050
a75e592f-d764-4944-943c-a6fef184195e	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN164	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.886098+07	\N	\N	35fb8263-09fa-4ca6-9916-77da6f72d7a2
c0a2fbb7-e6b9-4ebb-b235-311bb8f51e4d	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN165	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.886236+07	\N	\N	84b9f781-e858-44e6-b237-42e68085a455
25918ab4-8c19-4c17-8365-c959ab930324	98098a02-109c-4757-8711-518fb8dd7021	AP139	King		5-6 Feb PA// late check out tgl 08 Feb 2024 di pulul 16.00	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.88681+07	\N	\N	e29134c2-2b3d-447e-986b-b3b71dba9886
6fa599df-b183-40e2-b7be-e7b9a612c68f	98098a02-109c-4757-8711-518fb8dd7021	AP140	King		5-6 Feb PA	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.886914+07	\N	\N	351ddf6c-d099-4b81-8e1d-d76388e27f49
46d65f29-894f-4fce-b11d-1971d183c5c5	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST156	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.887033+07	\N	\N	a479bca7-4851-4bb7-84d7-777fec292785
bd209563-057e-44a6-881e-84f5c0d24066	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST125	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.887145+07	\N	\N	c4baa6fc-620a-485c-a814-a05f4d42d105
42c5dca2-9a13-4de5-920a-3db1164734c1	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST126	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.88725+07	\N	\N	e50f9e88-16d9-42f1-b07c-61676439c0cd
bf4d5518-9e56-431d-9e6f-e7ecd718ca13	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST127	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.887365+07	\N	\N	5811ba69-5022-4098-a252-a26296a50fb1
3e100f33-5fb6-4022-a456-e681e642892b	98098a02-109c-4757-8711-518fb8dd7021	AP036	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.888774+07	\N	\N	148f941d-4c02-4b8c-972e-6a75f2e78806
fe15a2e8-7dee-4140-91f0-863911db76fc	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST018	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.888975+07	\N	\N	8b2dd003-d781-4a8f-84a5-5953fe3ff271
e0a37c10-ad7c-4384-8598-6803c534c6d2	98098a02-109c-4757-8711-518fb8dd7021	AP073	King		5-6 Feb PA/ CONFIRMED WITH BU AMI 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.889079+07	\N	\N	e367cdfe-5ba4-4e08-b311-01625a878581
de248242-4aa7-4d6e-b4fd-955cc96fdc25	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST008	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.889199+07	\N	\N	7c4fd838-ae18-4418-9e18-fa9a274373f5
5267e9b5-ae2a-4064-865d-a4fedc37ebc3	98098a02-109c-4757-8711-518fb8dd7021	AP015	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 16:58:37.889313+07	\N	\N	63dc65bd-d3f3-4b00-ac76-70a65d961892
fb7853a4-7701-4c17-8ca4-edd13295bb15	98098a02-109c-4757-8711-518fb8dd7021	AP035	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.336133+07	\N	\N	b466504a-7d22-418c-8c22-1e2e1c32a0b0
2380a918-e006-447b-998d-e3cfbd74eabb	98098a02-109c-4757-8711-518fb8dd7021	AP036	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.340833+07	\N	\N	f300621d-afc6-4778-957e-9f058794967a
9389edbe-474d-40be-9375-05c81bf7dd45	98098a02-109c-4757-8711-518fb8dd7021	AP037	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.34311+07	\N	\N	666b13e9-5e56-4d9d-9d6b-4f78b3c102d2
e1240972-e3a3-4335-b837-104d406dd1bd	98098a02-109c-4757-8711-518fb8dd7021	AP049	King		5-6 Feb PA 8-10 Feb PA  //Akses near By Lift	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:20.000+07:00	2024-12-21 17:12:07.34355+07	\N	\N	b6b909b4-922e-4807-829d-5f90ad70e42e
16e4177b-8e37-4031-bc7b-863f5d225e96	98098a02-109c-4757-8711-518fb8dd7021	AP050	King		5-6 Feb PA	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.344204+07	\N	\N	a12a3814-9e92-41c5-9b8b-e2b8e205ade8
2ff9f394-109f-4c57-a7cd-8008ff196f91	98098a02-109c-4757-8711-518fb8dd7021	AP051	King		5-6 Feb PA	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.344468+07	\N	\N	ec647a2c-c146-45d3-bc27-1d69d3cdff4b
53fe0c0b-0bce-4b16-a0ca-5f53c2263fbb	98098a02-109c-4757-8711-518fb8dd7021	AP052	King		5-6 Feb PA// Kamar berdekatan dengan Ibu Daning	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.34588+07	\N	\N	a59dfcdb-5ee7-4a4c-8a86-cd5aca42c743
0b7ecc3c-040f-4673-b96c-3fa014ada314	98098a02-109c-4757-8711-518fb8dd7021	AP053	King		5-6 Feb PA	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.346264+07	\N	\N	71d0724f-2504-4bbe-84ff-1489a981483d
cb866b5c-fd0e-4e9c-9076-005228dd1a78	98098a02-109c-4757-8711-518fb8dd7021	AP054	King		5-6 Feb PA	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.346421+07	\N	\N	e6dad860-4751-4b68-a9ca-7425edaec2c3
fe262acf-75d6-47a2-8fd5-b112ac6885fb	98098a02-109c-4757-8711-518fb8dd7021	AP056	King		5-6 Feb PA	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.346624+07	\N	\N	1618abf5-0ffc-442e-b865-b28530016691
cbc7f954-96ce-4d34-a965-3468364d2fe5	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST146	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.347+07	\N	\N	26e2a41c-a827-4905-b233-1322eb9e493e
abb20f9a-f544-48ad-ad96-67798340d389	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST144	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.347213+07	\N	\N	485bd3b9-2c7e-422d-a9cc-3172b03bc575
d909ffc4-43eb-48a3-81b1-e779636da960	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST147	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.347747+07	\N	\N	3a41ef76-6486-4cf7-8cf2-f394da264472
1403cd44-e063-4441-927a-3a648829cd89	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST013	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.351185+07	\N	\N	f11f413e-8fd1-4d96-934f-0850ae3609f5
a6c8a774-1ea9-431c-9bd8-7b9f337a892e	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST014	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.351477+07	\N	\N	85742fe0-e54a-4796-a95a-36dd5122a3e6
1b945c94-cf89-4e0d-8b74-dc3808f33e08	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN001	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.351676+07	\N	\N	be043970-4d47-468d-b4bc-36f375f5e543
af731ae6-5cc0-427d-b826-885114db5de8	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN002	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.351989+07	\N	\N	8ebb618f-bd47-465c-9717-58e23a9c75dc
6aaee5ad-1559-4092-af8e-24279e5fd68a	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN003	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.352222+07	\N	\N	59345df5-9eff-488f-bb44-925736f68541
1b2c85c1-8ebc-4d63-b694-a33b07c33dc2	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST015	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.352398+07	\N	\N	9799256c-8909-4d9b-9849-b8fa3016e5f8
ad621f3d-9ca3-4dd8-af9b-a3c6c0b436a8	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST016	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.352556+07	\N	\N	eb57c055-c3d3-4ad2-aa01-4dd5f80d0a43
f879aca3-26ef-49d4-8af3-0bc945323516	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST017	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.352679+07	\N	\N	3fd4a7da-de7e-45bd-85cc-233d1583a48f
b3b8df1c-5be9-4032-8d79-5314c4360719	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST018	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.352813+07	\N	\N	b7877849-991e-44a7-9418-e5307459f186
ca8e3745-02c4-495b-82bc-59bb431e288a	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST019	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.352919+07	\N	\N	21b397a4-a092-409d-9339-6070bd7af4e6
9339bea4-4478-4460-9302-7d6def1deae9	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN004	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.353052+07	\N	\N	584a980a-fee2-4025-af3c-d6c01e264269
9d7822d2-2c59-40d7-8e87-e1e712df2881	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN005	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.353153+07	\N	\N	68caa5b3-e661-43cb-8ff6-b650d98a87ec
5bd062d4-14a6-44cd-9b44-ab61f6c7e61d	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN006	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.353273+07	\N	\N	414a170b-ab8c-4241-8c68-b222600e6a13
9d06794b-1209-4815-8afe-c4ae65fa9b00	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN007	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.353386+07	\N	\N	31f8e938-2df7-4cda-8080-6b9916581f24
90d7c10f-444b-49c1-8266-cdb3fe64135c	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN008	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.353472+07	\N	\N	e25a1a29-2f1a-4995-9f09-776e18e5ac80
503872e7-8186-46f0-a62b-96e1560e9958	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST020	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.353563+07	\N	\N	33d5a834-9007-460a-9df6-28ebcbb7e297
bdc169dc-c997-48d5-977b-a984bf44f82c	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST021	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.353653+07	\N	\N	1706c0ca-42e0-4ed1-a043-e760b4a133be
5c4aaf88-cab0-45c7-b46f-e54cf3929efa	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN009	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.353737+07	\N	\N	982b3e8c-7cca-4305-97af-c34f273d2457
7b73f609-6cee-4bec-8877-0d9a7dbc8879	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN010	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.353827+07	\N	\N	34826e93-4318-482b-8536-3d3e9100b2d1
826ad1a4-f7e8-4acb-83fe-d32fe1624fcd	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST022	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.353911+07	\N	\N	5853dc7c-2301-401b-9c43-0ee0bdf80ede
c68d0f7c-8c4d-48b3-8e9d-3c79fede6058	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST023	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.354+07	\N	\N	fc50efd2-40e5-4a04-b612-77ec43354740
1082b131-ee76-4eee-b6c9-29fc9735ebed	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN170	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.354091+07	\N	\N	7705ed0e-20b5-450d-9144-104744235057
98b7bfbd-2495-460f-9107-35eac640dd24	98098a02-109c-4757-8711-518fb8dd7021	AP055	King		5-6 Feb PA	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.357651+07	\N	\N	05c729de-b818-4471-884a-a14b1af883fa
588fd4fe-738d-45ba-85ed-f0e908417000	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST147	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.357759+07	\N	\N	e640ef42-1b6d-4010-b25b-41289a482d7f
845dcf53-3c8a-48f6-b217-1ca19ee06848	98098a02-109c-4757-8711-518fb8dd7021	AP057	King		Near By lift	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:10.000+07:00	2024-12-21 17:12:07.357972+07	\N	\N	1ba8f945-67c1-4d92-b2e9-4a62455b1afa
cd2a786d-5db4-4a24-88d4-23d2f30d7fd3	98098a02-109c-4757-8711-518fb8dd7021	AP038	King		4-6 Feb Cover by Lexus 	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.358182+07	\N	\N	7f02af92-257a-4b90-a21e-7875862aed43
3bbfe6ed-dd31-4980-9321-4f89b8e16093	98098a02-109c-4757-8711-518fb8dd7021	AP058	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.358607+07	\N	\N	8a7d9657-9203-4beb-950b-571b79370ff9
9f3855e6-33e3-435b-a94a-a910ba5f5638	98098a02-109c-4757-8711-518fb8dd7021	AP059	King		5-6 Feb PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.35871+07	\N	\N	b86aae2e-cfd0-47cd-b664-ad173d5300f4
ff37458d-aca3-4ee2-8193-8a79cf9c1aeb	98098a02-109c-4757-8711-518fb8dd7021	AP060	King		CONNECTING ROOM // 1 KAMAR 1 Extra Bed and Set up Baby Crip 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.358807+07	\N	\N	afba6712-e289-4611-ad05-788621f78abe
78e458dc-4908-4714-b79a-ae3d3fa8cd2a	98098a02-109c-4757-8711-518fb8dd7021	AP061	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.359027+07	\N	\N	fd1daba1-3824-4bdb-8756-dd340ba19d9f
6f6a6cc6-4e4a-4a10-b0f3-5f30d11d630a	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST129	King		5-6 Feb PA	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.359126+07	\N	\N	e13f80ff-36a4-4adc-82ba-db1f27963c74
68ba417c-04d8-4c2f-97cf-4605bce6b3e2	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST148	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.359237+07	\N	\N	06939832-daf0-4de2-a066-d3078bbc63d9
a9a5af33-ff93-4dfd-aaf2-61da69849b58	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN011	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.359431+07	\N	\N	efdc8002-a74a-45b6-a90b-fd55718613c3
ab7e328b-6e5e-47a5-bb4d-eb57a24e848d	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST024	King		req akses pool (free)	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.359542+07	\N	\N	ce7192af-7caa-4d90-8571-2881f25ff3fa
e22ada37-4474-45de-953d-ed7b4fdb1102	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN012	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.359643+07	\N	\N	9e02a7cf-ea57-417c-9a3a-8080862eb6a6
c2ff11ee-99ee-40e9-8b7c-33511c50dff4	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN013	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.359755+07	\N	\N	4cda38aa-4525-4567-b9e7-ea394f9162ac
d54e8d6c-abf0-424d-a6ad-01fee21c016c	98098a02-109c-4757-8711-518fb8dd7021	AP062	King		5-6 Feb PA // CONNECTING ROOM  W/ ARN0002	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.360472+07	\N	\N	0d6dbb48-d7e1-4f64-8447-15677afbdb8a
ec4dc430-a4a5-40ff-bdae-2400d60da804	98098a02-109c-4757-8711-518fb8dd7021	AP063	King		5-6 Feb PA // CONNECTING ROOM  W/ ARN0001	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.360579+07	\N	\N	e0607e1b-4622-4727-b911-46a2b3682582
8d3164e3-37f2-498e-81c4-950836d9c74a	98098a02-109c-4757-8711-518fb8dd7021	AP064	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.360767+07	\N	\N	ea4b71bb-fede-4ee4-a768-2afaa469ec7d
c9c69609-df06-40d8-aab4-600d0cae7e11	98098a02-109c-4757-8711-518fb8dd7021	AP065	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.360879+07	\N	\N	dbb26a6f-1c38-40b1-ab98-2d968793fb9a
923ab250-88f8-4b7d-a023-3eecd8f5d6cd	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN014	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.36098+07	\N	\N	55736704-b9e9-4156-9293-f22ebaf66f6e
7af79198-3b01-4b54-a560-2e946caa0fda	98098a02-109c-4757-8711-518fb8dd7021	AP067	King		5-6 Feb Stay Hotel Lain 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.361513+07	\N	\N	6b8045e4-41d8-4a02-b875-647d538fb63a
705249d0-f0a2-45a7-9246-0a78d630a99d	98098a02-109c-4757-8711-518fb8dd7021	AP068	King		5-6 Feb Stay Hotel Lain 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.361599+07	\N	\N	6d336f79-95da-464a-8600-09f3a1976251
dd1cb784-68f1-47b0-9f3a-8e3b99ad7e16	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST009	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.361689+07	\N	\N	58573af7-8d17-408f-a6c4-22d88755c636
1f0aa25c-c511-4ed8-a0dc-3c10ee0e7d6d	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST149	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.361778+07	\N	\N	d96d8ca5-6a6f-4fa5-b9d3-0e78353e9534
556e1194-b3ae-4564-a0b4-589d84b59840	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST149	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.361867+07	\N	\N	8e3c67cc-7d7d-4954-a031-0eda89eff8ba
993d5ae7-19b1-4bda-a38a-c40e65044113	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST026	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.362041+07	\N	\N	f74ec5ce-e359-4717-8720-72c0594feb4d
93b01a28-d98b-4f77-9207-bb0ab1e675c4	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST027	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.362139+07	\N	\N	ac3d4325-caf6-48c8-bf23-86d7604cbfe4
dc7ba552-0e1f-4eb4-9390-4e84d2ca1aa4	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN015	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.362232+07	\N	\N	54a4cb91-9e3c-43bf-b0d7-a903a7cbfd3c
5662cb25-a647-4069-96f8-92226a2a2841	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN016	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.362317+07	\N	\N	2fbfa1a8-530d-435d-8684-5f734ddc0e62
ae04b3d8-b1d6-48ed-9a14-c07fe4a7ba38	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN017	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.362411+07	\N	\N	af149144-65b9-4ee4-8087-e54cfaa30511
4bc5004b-3f58-4d15-805d-e58a9f60c7a6	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN018	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.362508+07	\N	\N	548df156-d516-4faf-b0bd-1d42afaa7701
27fde8ad-2281-4b7b-87ea-21b859c09808	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN019	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.362611+07	\N	\N	519ccdce-6650-4b24-8b4d-1f35f037c9d3
dfa3b31f-81c9-48ff-8cfa-f88bc6dea902	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN020	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.362707+07	\N	\N	5554ac6b-5006-4487-a6f7-d1f5ddae5446
810a7ea3-80cc-44db-b49e-476f40ee4cf7	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST028	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.362816+07	\N	\N	ab46c52b-1a3b-445a-8003-ceeb2c5b7770
316f4e42-961c-4c49-841d-24af87c3e26e	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN021	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.363065+07	\N	\N	108b8a60-3693-4130-b927-833490556c5e
a6d67206-d629-4bac-bd16-fd52dc3b238f	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN022	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.363166+07	\N	\N	879270d6-724a-4ce9-a72a-7aae43146ad3
efa5db81-f36a-40f0-9006-413c598359cf	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST029	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.363279+07	\N	\N	8747d4ce-acba-48dd-8499-70fca8b6cec2
fca0ec5a-9fd0-4f0b-9d54-caf83feb8386	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN023	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.363372+07	\N	\N	cdb6b6a7-53b9-46b6-b9e3-7df0c793a2cb
832ed5f5-dad9-42be-9e5b-2d6a328305cc	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN024	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.363461+07	\N	\N	58ee4aac-6a79-4dc3-8ca6-30cf1f18c44c
61aa5141-8f64-4f23-80a1-7d5b36ec4821	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN025	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.363557+07	\N	\N	866f31f5-9e39-475d-ab3f-e665f51ca0cb
31dd625f-c888-49c1-9d1e-e45be7f981c6	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN026	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.363653+07	\N	\N	a4a52f39-0ad1-4a22-9f6f-e184c9b1f971
368c29ca-a8dd-4b5a-b9fa-7577832384d1	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN027	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.363759+07	\N	\N	2ea25d7b-95ef-4e73-b300-44ae37cae6ad
8bca4eaa-4a01-40ab-8a60-6e35708bdb41	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST030	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.36385+07	\N	\N	f5e99e3b-2b42-4fd9-966f-69873920e095
c58f6e6c-466b-4a35-ae8d-0b1e719595d1	98098a02-109c-4757-8711-518fb8dd7021	AP069	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.36557+07	\N	\N	07bb69ce-0b5b-4145-adf9-525175e84523
003841fe-7cd7-439e-9300-19a2ef1ca6f9	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST140	King		3-5 Feb Cover by Lexus /081360626767	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.365696+07	\N	\N	70202e72-3e48-47c3-aa7c-b7333f2dd75d
c770a41e-fe3a-4b9b-85c0-55946ab9663d	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN028	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.365783+07	\N	\N	10b7c451-4dc3-40e2-abaf-9289f79a832f
1f2b4f4d-685b-4951-9cf2-c29cea67c204	98098a02-109c-4757-8711-518fb8dd7021	AP070	King		5-6 Feb PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.365996+07	\N	\N	d0a0414a-7535-47a7-892b-78cc726c2dd3
790f3350-c330-4ebe-ae4b-ee6d25308a78	98098a02-109c-4757-8711-518fb8dd7021	AP071	King		5-6 Feb PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.366081+07	\N	\N	9b7429ce-b8d4-451f-9f0a-8a750c584aad
0aef7e44-f605-44af-afb9-feb10a057437	98098a02-109c-4757-8711-518fb8dd7021	AP072	King		5-6 Feb PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.366182+07	\N	\N	831494cc-166c-4b12-9204-aae046a3e4e5
09d6e5ee-1f19-4ebc-a6d0-b8d2e372e096	98098a02-109c-4757-8711-518fb8dd7021	AP073	King		5-6 Feb PA/ CONFIRMED WITH BU AMI 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.366269+07	\N	\N	9d1b1f17-005d-410e-8aba-7fdd2227e7c8
dd13d8bf-9c43-47d3-aa32-49514d627d34	98098a02-109c-4757-8711-518fb8dd7021	AP074	King		5-6 Feb PA/ CONFIRMED WITH BU AMI 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.366375+07	\N	\N	ba9b36a2-6f43-429a-b6f5-befb691cdcdb
ff62111c-7491-4723-beff-74630ef85756	98098a02-109c-4757-8711-518fb8dd7021	AP076	King		5-6 Feb PA/ CONFIRMED WITH BU AMI 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.366479+07	\N	\N	86b3373a-91db-483f-b91e-50fbcb4760e0
79b24bf0-f47c-44ad-ad25-2438ad7de688	98098a02-109c-4757-8711-518fb8dd7021	AP077	King		5-6 Feb PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.366572+07	\N	\N	337e9bb7-8232-45b2-b23e-4b6bbb8b5fd2
78feccd3-0a6a-405d-bb7a-306633bb67ab	98098a02-109c-4757-8711-518fb8dd7021	AP078	King		5-6 Feb PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.366666+07	\N	\N	131760dc-3f47-4600-ba7b-62ea1a7d8b3b
16dace3c-bffe-482b-8a11-9b646f35ebb4	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST006	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.366851+07	\N	\N	67053edc-8806-4985-a91c-73c4b6438f15
ddf84659-d143-4871-b03f-542a6f47346e	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST008	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.366947+07	\N	\N	aa25889b-5255-4d3b-bce2-33fa51313f71
b49c4794-57e8-401d-b165-f4c1aad68427	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST004	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.367038+07	\N	\N	1368c497-bf1d-4d9d-a25d-93a80efaef37
5788d02a-58db-48d9-a466-9e0c3416307c	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST001	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.367119+07	\N	\N	e6fce606-84dc-4c62-a525-58d8739e3a01
79313f44-b71c-48ad-b93e-dc27953d4d3a	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST002	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.367208+07	\N	\N	217fc1fd-03e2-459c-9503-cfaa19aa6e94
b3954af3-3d4d-4b7d-9aa4-0144cf059a63	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST003	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.367293+07	\N	\N	420d1671-67d9-4d7d-9bd7-c9fdda9fc8ee
9ab2373f-a952-4e96-8874-f0f14031f3c2	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST005	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.367376+07	\N	\N	77a6de05-aa8e-480a-b085-046b2b8c71c6
03b76ee9-3e4a-43c6-9161-673e6a2d5380	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST170	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.36748+07	\N	\N	f4401169-b2b8-40d9-94a9-213889ab8151
7e281a57-0512-4132-ab79-9e0116331edf	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST142	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.367841+07	\N	\N	800edef0-a710-4b43-8ba9-658a7adfd4ce
2c51b480-c5a8-4204-a873-006df356a1f1	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST142	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.368092+07	\N	\N	41e2117f-1069-44bd-8d3d-0fff3c90da70
f2b9fc69-f38d-41cb-bf3f-4a41edfca221	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST143	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.368215+07	\N	\N	463dde59-6866-48bc-97c1-33929084422c
3554d2e1-ab89-4a48-9051-c2f1a8ec2d4d	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST145	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.36834+07	\N	\N	af19b61e-431b-4012-806c-c92918035f0b
7ee78612-04df-46dd-aca0-a8b9f7bb8f5f	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST143	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.368448+07	\N	\N	0f61b244-fd70-481c-af26-fa4a1072b86c
f434012b-6759-482d-8931-9cfd6073f79c	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST144	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.368554+07	\N	\N	e27b3281-b0ab-4cbe-b06d-90b0defab882
74a2056b-2c63-4d5e-92ca-60381b6e71a3	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST145	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.368658+07	\N	\N	613698eb-fc77-432b-ae04-608480dfe0fc
b776fc1d-42b6-41a4-8c0a-96efe270dae9	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN029	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.368747+07	\N	\N	6c6d33e5-463d-4988-8600-997445c27135
3784d871-9a3c-4045-93c4-8747783d5aa8	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST031	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.368853+07	\N	\N	5f38a6d8-5d7b-4235-b2de-2d7499269242
72e19f43-5174-4448-88b5-fe275f98134a	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN030	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.368947+07	\N	\N	d63ffb64-8fe8-47d4-8d10-658c939ca99e
91b4258c-0b7c-4499-951e-4799846cf410	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST032	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.369045+07	\N	\N	660d2523-d656-4c2f-8831-18e0f728b8eb
1f51940a-5127-4fa1-95e3-6aa90551b02d	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN168	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.36915+07	\N	\N	8c0919d9-a9f4-443f-afea-fe230385491f
7f13f126-4868-421a-9fd2-8ba84d80abca	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN031	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.369247+07	\N	\N	a663b272-16d7-4f0e-9c00-def78abd3963
b3cfceb9-53eb-4525-8265-6e908b958418	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN032	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.36936+07	\N	\N	cc5c92f6-4812-4f43-ba98-8982f803e7fe
e5eb7728-c7d8-40a1-ad3a-82094a9cd186	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN033	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.369453+07	\N	\N	9ec53ff7-8ff5-492e-aa2c-4800427da04f
da6e11cd-211a-418a-a0f1-fcd9d549615a	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST033	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.369564+07	\N	\N	72811851-428f-4889-82fc-396f3214dc73
a9c4d161-d9bf-46f6-b78b-a25095e6128f	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST034	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.369665+07	\N	\N	26bdab60-e6da-4c29-8bdb-966eee89bb44
0546124f-f280-4c08-bd81-8502672578fc	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST035	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.369787+07	\N	\N	8499f935-f6b8-48a9-9db7-65fab8d784b0
74ca47f7-53b6-4f39-8f99-680fc4c112b4	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN034	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.369872+07	\N	\N	d730be94-c3a3-4583-9ee6-ac1ef25255a5
2d2d6d97-6800-4111-95e8-0da789c466a7	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST036	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.369962+07	\N	\N	a1307b08-aa85-4035-beaf-382b69477212
3615c05e-d0b9-4fd1-8ab3-a5993981758c	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST037	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.370043+07	\N	\N	835c1bdf-abe0-4755-a2b3-0867d7d6e48f
f8a10491-fe6c-49de-9dbe-454bb9f9036a	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN035	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.370131+07	\N	\N	bd5f1dff-cc1f-4a22-add4-1c9099a798dc
e86b2757-e034-4969-9d55-3b0f2e3c04a3	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST038	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.370216+07	\N	\N	67b79a10-7fed-4876-9440-8cd684440f4e
3f098c4b-b31a-44f2-bd78-aa51b0ee2a1d	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST039	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.370304+07	\N	\N	909ec230-b4e6-40e4-915e-f082ef02e17a
b042e508-9275-4d2e-8bb6-6c2b6ac1dbc1	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN036	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.370396+07	\N	\N	d2e563f6-063e-45c6-8d79-c7cf32aa69b9
ab734596-bfe2-4db8-804f-b3d9d95e9b58	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST040	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.370488+07	\N	\N	8de8affa-5a45-4283-b8f4-de27727a637b
75a248e0-39d9-4ef2-a10c-6e7e6e1ac6b5	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST041	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.370573+07	\N	\N	0a040b05-9f9c-4d98-8727-8d9952a72a46
fce43e24-3680-45cc-a623-cdb5d898be93	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST042	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.370659+07	\N	\N	c15dcc35-9435-457c-8cd3-9b4ba295b729
b6ae3b1c-2b98-438f-9495-103384a03b89	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN037	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.370748+07	\N	\N	58af108c-c33c-4abf-a4e7-36f10420663f
7ea47c7f-b27f-4c52-a412-779cbadd9604	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST043	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.370856+07	\N	\N	c451325d-d936-403e-8c55-1fe643351115
8680d0e4-f1c9-4896-93ef-689d32ccf09b	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST044	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.370943+07	\N	\N	96a06f66-2e7d-4559-8892-7928a7b1c2ef
7c982892-45ee-49ae-970b-0cbdee191940	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN038	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.371033+07	\N	\N	f861e942-7bfc-4aae-8b18-cc1e5e27d0cb
446e7e06-e6d4-4582-a062-1052876ab7c5	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST045	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.371142+07	\N	\N	b164440f-c0e2-4713-89a3-d8ed8d7d64b9
bdddedfa-a2ae-42df-bc9a-db7f5d05fd0b	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN040	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.371251+07	\N	\N	aded4bc4-1b7e-45d3-a563-9bd300a56e08
82f98f07-a829-4793-8b8b-81c5ce24f0e8	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN041	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.37135+07	\N	\N	7347f994-55d6-4e95-946d-0c0a12bbd6d4
2a55a53f-3609-430c-ab6d-9da26a0ca2a3	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST046	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.37143+07	\N	\N	31721632-0451-4c04-8889-f72946790106
06bd0409-09c8-4112-89ee-ceb1f278f2c4	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN042	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.371511+07	\N	\N	703ff971-72fa-4229-a1d0-4d0e9df6686e
5770f2f3-3545-4061-a3a3-d383d5833428	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST047	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.371607+07	\N	\N	6f7ad412-e37b-4aff-91e6-5e2c621b14f4
14785167-2b63-4d1c-8fe7-adae891e3afa	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN043	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.371691+07	\N	\N	f99be674-ea80-4a92-9738-c576f178484f
3ece9f88-7f60-4ef2-8574-7b7bbbd3c5a1	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN044	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.371784+07	\N	\N	783d3839-1a53-4a87-9135-2614479467f9
c03996d6-92e4-4fde-915c-d444e3756187	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST048	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.371871+07	\N	\N	79cab934-bb33-4f86-9cac-d36177e89f3d
e6f14fe5-347f-408e-9f5b-8a7d353dbea4	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST049	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.37196+07	\N	\N	eeb7605d-530c-4194-a3fc-f11ae91e1a6f
41e72ae4-72f2-4b05-877c-48bf890158fa	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST050	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.37205+07	\N	\N	70ca1463-79af-4abd-ba7e-b962367ca894
409c19d0-69ec-474d-a890-83aac29d54f1	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN047	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.372132+07	\N	\N	197fae06-ae1b-486d-90ac-55b2b1e0e60c
e00c7763-b6a5-4d8f-9d25-fe67542ae1ca	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN048	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.372238+07	\N	\N	a5e74f84-331e-4552-9b1d-f65695d59ebf
1367ef82-16da-40f7-9df4-d4c3a8d1e911	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN049	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.372346+07	\N	\N	d3bfface-0532-411c-bbb6-abac4f0fe223
b1b381c2-edf7-4c1c-9863-145c857620a3	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN050	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.372443+07	\N	\N	c0006efb-774f-4a6e-a2f1-8559d2541aee
9a055b32-c032-4f88-ad77-435d809f3403	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST051	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.372541+07	\N	\N	f13426c4-bd45-474d-ac72-702b1f6825b4
e6839a01-45e6-4ac2-a8c4-f31b15edfdf6	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN051	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.372634+07	\N	\N	a95f279a-8c46-485d-bab2-8292cf138cf2
ac918e8a-b1b1-4811-ab78-5d857f19ce48	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN052	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.372739+07	\N	\N	69472ebd-4c38-4210-9312-2ae9f30f01ed
a6673216-34a3-4da8-92d3-e8b43c85105f	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN053	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.372831+07	\N	\N	800d4a34-3929-4743-b0f4-85744fa14751
48a4883a-05e9-4396-bafd-81b7adcc2c9a	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN054	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.37293+07	\N	\N	e2255400-0866-4821-b8e9-1544137ee075
563b92e9-636a-4c3b-a664-e6a0397ca9c8	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST052	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.373036+07	\N	\N	f1d3c651-90f9-48ba-ba5e-fe6d56bf4119
4a634567-b700-4c79-bb94-205742e048ec	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN055	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.373135+07	\N	\N	925f59c8-fa89-46d2-a3a2-d8cb3cf262fe
2634aada-0446-40c4-b682-365a3b7b1b60	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN056	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.373336+07	\N	\N	ff69df42-d9c0-48db-9073-06fbe75161c3
4e02a960-762c-403b-a580-07a266c8da9d	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN057	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.373422+07	\N	\N	8e27f78e-6241-4bc5-9818-3f9ee9142bfa
1467d54a-0b43-4018-818c-e5a5846a3e5a	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN058	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.373515+07	\N	\N	2d8c8ac0-f8cb-4a73-9700-0e733f3c19b5
56a4abb5-00d8-4bb2-a1bc-255ef9f736ca	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN059	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.373604+07	\N	\N	947555f5-cd5e-42dc-a5b8-b7c8c4a8ec87
6fc28e66-b5f9-46e4-ad32-c1c3e048fbad	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN060	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.373694+07	\N	\N	38e20e4b-a48a-49cd-a4f1-9028b9562862
ed2446b7-b9fb-439c-bb40-3398546953f2	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN061	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.373807+07	\N	\N	806faef2-c110-405a-8b72-8842304688fb
19b02d6c-ed16-4773-b16b-48ef2750e7f2	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN062	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.373928+07	\N	\N	cf3e0fea-d2be-4140-8a77-0153f657b0c0
46a88877-56c6-4853-a9d0-714c235b04dd	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN063	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.374035+07	\N	\N	018db8d7-c79d-4365-a4b6-5dcc9ce5f5f1
6814f3bc-3e20-448f-afb9-29462130695f	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN166	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.374149+07	\N	\N	0adb89c7-4e74-458b-8cd7-380521198dd2
121a4702-a31a-419a-8eba-51ff4c15e325	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN064	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.374245+07	\N	\N	9962de4c-a591-427c-a3b8-43875284d42b
2893c39e-df7d-42ee-bf35-4d5ee1ada741	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST055	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.374376+07	\N	\N	24bc3121-c79b-4446-857b-4304a60d945a
0dadf238-505d-4f80-9df3-95cd85476e14	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN065	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.37448+07	\N	\N	7da1b712-1c33-4862-8d0a-77cb7c8c5596
9f86aa0b-dffd-494b-b72e-e2c3843e450e	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST056	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.374586+07	\N	\N	18d9a033-e57e-4a28-89b7-0fd6b850400b
5a2b6aba-5871-4e94-899a-edf67145dc26	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST057	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.37469+07	\N	\N	c4d78394-89af-4803-814f-aa8f0721fe1c
41fd726c-994c-4bdd-a5e4-89f3632c0864	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST058	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.374794+07	\N	\N	89b9db08-d855-4ffd-85c3-0a248eca5427
5b49d0ba-15fd-4e18-8928-309a57aa828f	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN066	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.374891+07	\N	\N	bc61db78-d71a-438e-b7dc-6874536ae1fc
6df7323e-522d-442b-9007-a4706209c728	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN067	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.375001+07	\N	\N	9265c72a-3ffe-40a0-8b7b-fcd352799848
d8ddd0cc-8927-4560-9e58-bce4a2fd556c	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN068	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.375098+07	\N	\N	045f915e-a043-49d1-bad4-c90fd286f968
12225781-f803-43df-a366-7ebc58b65554	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN069	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.375208+07	\N	\N	b82f166d-5894-4adc-92d1-9469dfd8b368
85d7ec1b-a09f-4769-9488-932447b47638	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST059	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.375305+07	\N	\N	3aefa75c-5bc9-4c5f-8a70-b525e2f0a28a
a44e5dd6-f122-4535-ac09-3d83fdd7a16b	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN070	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.375403+07	\N	\N	581cd408-1136-476c-83c1-b63b7ac84712
2976b756-3df8-411e-bfcf-6bd9a98aee50	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN072	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.375503+07	\N	\N	13c02130-9d3f-4983-82da-b180cc7a7314
05f2caf1-8060-43ff-94b9-1de06b5d6bae	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN073	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.375632+07	\N	\N	8f1b5686-0f98-439a-af9d-30b1d9ea26ac
31f668d3-6d64-433c-a0b6-8a4e8f811f27	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN074	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.375749+07	\N	\N	3d1aa447-6ded-4968-836f-3fd7a8274703
75b5412b-4fbd-4a68-b007-30f27bd749f7	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN077	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.37588+07	\N	\N	39d09429-7eb0-4c59-a30f-587976806bf9
37c41cf6-a9d0-4632-8513-fe07781252e8	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN171	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.375995+07	\N	\N	08ce28f2-572c-4909-a45f-f52471f917a2
0ab0dacd-d04c-4162-8086-fa12c291ceec	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN078	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.376112+07	\N	\N	911afb92-2328-4cde-bb16-559fe92eaa42
7368ff0c-fcb8-47ca-8628-d25d19c2dd37	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN079	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.376222+07	\N	\N	2814a73a-6a9f-4023-8c0c-3e01ba8f6366
4f0010ad-e07c-4918-b9b2-47f7e9a765c0	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN080	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.376342+07	\N	\N	72561617-b717-4f8a-bebd-9a75ac102bea
57de38d0-da9a-446f-98de-1e14472b4509	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST060	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.376458+07	\N	\N	09942cdc-f8b0-40da-afa1-2435e96c68fd
77d2899b-0077-4ab8-b84e-faa1c2ac8137	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST061	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.376581+07	\N	\N	b32bc2ef-b169-4b3c-977d-25eb5586989d
b39337eb-1d34-492a-b052-fd0f18cb9daa	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN081	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.376698+07	\N	\N	88a3c497-a4f6-4c1d-a093-a60ba2833cf1
833bf41c-8d0d-47b0-9920-ba76e98f72f1	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN082	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.37683+07	\N	\N	67f24ff1-1f90-4e57-a488-93ff007bdf86
f4022cf9-085d-48b7-b10d-b34aaad0d9a0	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN083	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.376945+07	\N	\N	05109d36-3d9f-45bc-abc4-050f45c9179b
e5862e8e-9bdf-42f5-95b7-62fa3bd9784e	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN084	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.377064+07	\N	\N	fc1f542a-3879-494c-bad2-bb47417885d7
25d1cc53-a3ed-40a5-9fda-7eec7da3dff3	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST062	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.377175+07	\N	\N	36c4c823-e772-4ce0-8890-4a928f6d880d
ebedb300-6f79-41d6-8374-d3128ac2d48d	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN085	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.377284+07	\N	\N	bac7a7ae-3d72-428d-ad0c-d50adff3aa89
fe30900e-e6a4-48d7-9c24-b959f956d734	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST063	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.377404+07	\N	\N	3d1f6d49-d79c-461d-9929-ca5f03c31c40
4f33f06e-89a5-4a0f-a4a2-0a1001a3772b	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN086	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.377532+07	\N	\N	7d448fc6-5c86-461e-a4e3-246ee3b389b3
47ba24ea-0b3e-4873-b553-75f178e54700	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN087	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.377659+07	\N	\N	6ae90b5d-d8b3-4744-8d1c-f899a335bb54
49c18b96-9c1f-472c-9021-030abc0d51ae	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN088	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.377784+07	\N	\N	53b18008-d189-4d61-b039-90d26f722b89
cbcba0a5-079e-4161-8da1-b839d162022f	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST064	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.377889+07	\N	\N	530ba45b-5df2-4237-9605-26727c960d60
7aed57cf-a932-4c14-935b-9c6a7eb6d254	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN090	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.378+07	\N	\N	548d176e-8c00-4b6e-8c8a-7cb11f572128
e1593c89-699f-4ede-a1ca-8740c08282f4	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN091	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.378097+07	\N	\N	73a79a14-d154-4c12-baef-c2045ba90a28
6ffa2a60-9aca-491e-ba3e-826121efa58d	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST065	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.378209+07	\N	\N	ea2fcfeb-81f9-4149-a3b1-3afca3e5bac2
0762ad08-1871-46b9-9e0c-ab74a266ede2	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST066	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.378307+07	\N	\N	6de6c0a9-8f3e-4202-ae97-3148595d3343
ed86a461-b0f9-4029-8511-d602d2f36214	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN092	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.378419+07	\N	\N	35e9f156-ff1e-4497-899f-e73ed215bba0
e5c8026e-cbc3-4a8e-8eab-96e25d2111e4	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST067	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.378521+07	\N	\N	5ca933c1-3a5a-488a-b2ed-d24588b2f921
6ee11917-d566-49c7-88f3-88b8fdcab06e	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN093	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.378629+07	\N	\N	e9ff86b3-0c34-4c44-a478-bdb1ae575d3d
693a7b17-fa6a-4551-8b20-cf4487171051	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN094	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.378742+07	\N	\N	26a63664-7d16-4a0b-b25f-d151bdd31de8
712a1da7-3d1b-4d8c-a04b-d894fa6777c9	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN095	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.378863+07	\N	\N	ca3498a9-8888-4bbe-8b65-93106be1bae2
b68ab33c-6cca-4433-9162-f29636c62658	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST068	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.378964+07	\N	\N	98ca2067-b050-4fd1-83a9-498745e1af4f
58dfd2c5-7ec2-4684-95c4-fdf86aef0b03	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST069	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.379242+07	\N	\N	fc072379-ddba-433a-9eb2-7935c8de4b71
aa38ef76-7dca-4d30-ac33-f67fb19e61be	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST070	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.379486+07	\N	\N	313b12ce-dcc2-43a1-84f7-acad0b42e4fe
c6a926d8-13a7-42eb-8696-42d875953a0a	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST071	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.379615+07	\N	\N	31f25a98-6b7e-4f8d-b3e9-e5029f27fbe5
9ede263a-9a99-4fc0-984f-41f00dad99c7	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN096	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.379748+07	\N	\N	63569433-fe0f-4868-abbf-ccd404376e24
516a95d1-61e6-4795-8d6b-b39f9fc39fb0	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN097	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.379888+07	\N	\N	780b0cdf-5a02-4f91-9469-be26605c48d8
ef73dae8-d151-4c3c-9da4-d4f6aa3eb86c	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN098	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.379991+07	\N	\N	606354f5-4ff1-48e8-80e7-ffd2adbf59e8
f2d0b112-ae31-439d-a38d-4671bba366da	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN099	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.380097+07	\N	\N	8c67f822-1128-40bb-a379-ddbefff32746
5cd0ed22-fe32-434e-b116-50b94af02a5e	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN100	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.395683+07	\N	\N	65b7db3b-1676-4a55-ac5c-cd98d7858855
487f5d3f-bc3f-49c9-8753-b22c710944e7	98098a02-109c-4757-8711-518fb8dd7021	AP079	King		5-6 Feb Stay Hotel Lain 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.395893+07	\N	\N	b7b22f34-fe9e-488f-9662-f77732f6fd5c
e934b4af-5519-4555-a0a5-848c0ad8d62b	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST072	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.396138+07	\N	\N	0c9154a7-7340-444a-b041-60381303df2b
d85d2a25-569e-42d2-ab78-fb090d249d64	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN199	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.396254+07	\N	\N	960b7ee0-3011-4fdb-bef1-22b67c9d375b
869f7c3d-a57f-4d65-b90b-7ebb613e8be5	98098a02-109c-4757-8711-518fb8dd7021	AP081	King		5-6 Feb PA // king non smooking/ Kamar bersebelahan 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.39663+07	\N	\N	44eda56e-cbe4-4686-9d6d-cc0714e2e4a0
a9f47426-40a0-4fb2-86b5-c9b5ee9a3194	98098a02-109c-4757-8711-518fb8dd7021	AP141	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.396736+07	\N	\N	fd116498-4e40-49e9-9440-87b012a2b2fe
5b74e73e-865e-4ba6-b3f3-0d7bbf678d43	98098a02-109c-4757-8711-518fb8dd7021	AP082	King		Req :Bersebelahan dan Kamar Smooking Room	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.397191+07	\N	\N	0d049ba9-81d6-4b42-9104-727b72df3ef1
ce0ea3e7-6174-4a9b-838e-701ebbba1548	98098a02-109c-4757-8711-518fb8dd7021	AP083	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.397288+07	\N	\N	8d07574a-4d5c-4d75-b9da-9f72b9287b38
ca72f86d-e42f-49f6-a970-40a243c17179	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST131	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.39752+07	\N	\N	6960c333-d9a1-4e19-b97d-ca00ab9688b6
1a3e5f11-3d30-4288-a22c-c91e6bae55d0	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST150	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.397652+07	\N	\N	b2555a21-4636-4b29-a2a3-2f0b5110213b
52930408-8bdf-4432-b695-3b7b85dd8171	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN101	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.397758+07	\N	\N	174f7d40-74f2-4e0c-a565-fd48744c54e3
4031d033-5c0d-4edb-99da-fde4a4ad2b66	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN102	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.397869+07	\N	\N	23b1183f-7d00-4811-b56e-e144cbbbad3d
95120234-e0df-4619-b545-d93ed4bc72cb	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN103	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.398405+07	\N	\N	69bfe254-e71c-402b-acf4-7a9595849c0d
7beb233e-59b8-4e3c-9163-6778849dd547	98098a02-109c-4757-8711-518fb8dd7021	AP085	King		5-6 Feb Stay Hotel Lain 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.398723+07	\N	\N	02937244-f38f-4d72-a38a-3fbf43dc319d
59c85f07-3e2f-4167-a549-bb58ae7fd3d7	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST073	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.39882+07	\N	\N	020a24f3-d22a-4f86-97d5-2f27d2ab9f40
177ef371-c115-4c82-8dfb-a54b46b85ac1	98098a02-109c-4757-8711-518fb8dd7021	AP086	King		Pak Edward Period 6-9 Feb (6-8 Feb Cover by TAM // 8-9 Feb Cover Personal Account)	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:10.000+07:00	2024-12-21 17:12:07.399083+07	\N	\N	fa965191-ecba-4bc4-931a-c6536bfdfc09
612251aa-0ad0-4542-980d-b8f5adcbdec8	98098a02-109c-4757-8711-518fb8dd7021	AP087	King		TBC 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:10.000+07:00	2024-12-21 17:12:07.399361+07	\N	\N	859b315e-dab4-444b-921c-899065014ed8
5bf9ef8d-8161-4141-a902-9db7e8ae3adf	98098a02-109c-4757-8711-518fb8dd7021	AP088	King		Ibu Melani Period 4- 9 Feb (4-5 Feb Cover by Lexus// 5-6 Feb Personal Account// 6-8  Feb TAM//8-9 Feb Personal Account)\nReq Early Checkin 12:00	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:10.000+07:00	2024-12-21 17:12:07.399469+07	\N	\N	1eb733a5-74fc-4bbf-9bb5-d35e8cd73d7f
e14bf543-20f3-4d29-b955-00940dbe582c	98098a02-109c-4757-8711-518fb8dd7021	AP089	King		5-6 Feb Stay Hotel Lain 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.399602+07	\N	\N	8c1b2108-bf18-441b-a8cc-b84d284819bb
55ee0fb6-a723-4a2d-9fe0-d720745391c0	98098a02-109c-4757-8711-518fb8dd7021	AP090	King		5-6 Feb Stay Hotel Lain 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.399713+07	\N	\N	3714b797-b44f-444c-a2fc-bc75e8284d76
bba1b8a1-1542-4326-86f3-99f4a688587d	98098a02-109c-4757-8711-518fb8dd7021	AP091	King		5-6 Feb Stay Hotel Lain 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.399818+07	\N	\N	2977a095-c071-4ce0-a080-d4c1244fd7b0
f1b7a747-2987-4ba0-b092-bd1c0b95178b	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST151	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.399921+07	\N	\N	fea4a21f-dd4e-4dcb-ba8a-1394ea0d9790
1afd0972-824d-4799-8410-a82a9ea457eb	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST152	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.400032+07	\N	\N	9ac7cbfd-db39-4c36-bb4d-76d0016ed6ab
ed2346de-102e-40bd-9373-dfa06d9e2faf	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST152	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.400127+07	\N	\N	8dec41be-1d21-474f-b16d-8d3e200f15b5
f8cbd1d0-e504-4cb5-835f-11752e2f2f5a	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST153	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.400239+07	\N	\N	5d3f9e21-fff3-4041-9b08-c0a1941d8b20
a32b4849-4546-41f8-8242-2ae96657154e	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST153	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.400336+07	\N	\N	a9fb9d65-b155-4e93-9e73-c9d5dd68894f
437ceebc-ffeb-4be7-b81a-adef615b9831	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST074	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.401124+07	\N	\N	9e5f3557-bd96-4131-9806-290bc1930129
4ab66517-11b8-422c-9b4f-d31f892e5e15	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN104	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.401236+07	\N	\N	f9433ddd-2120-4803-803c-dc1f5092fe01
58a44715-eb52-4200-afdf-bab79d7f59f1	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN105	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.401351+07	\N	\N	64e1afbb-ec62-4d66-877a-5e72337a6fe7
29555861-63b2-480e-b6b1-0def991a7faa	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN106	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.401472+07	\N	\N	53fdb2df-5578-41d9-84fa-d3299bf8a4d9
ad71421d-6a8b-47a1-99ab-15190ce295c3	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN107	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.401595+07	\N	\N	87dfacb5-b22d-4a61-80bb-4212f65ca8e6
ad56c121-b912-4d32-bc55-557b637376a6	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN108	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.40172+07	\N	\N	577a7b74-9248-475d-ad3a-7604b0d6ca0d
b2bee787-9eca-4a0b-815d-4d53dc6923d2	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN109	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.401851+07	\N	\N	68954d45-a9ab-4909-af07-0f169e0d5c76
09076f21-7e94-4b5e-900b-cc5383a56818	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN110	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.401967+07	\N	\N	0b14dba3-1b2f-47d3-860a-e61edee4a39f
be625fb7-0d64-4884-a0e1-cff063a0164a	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN111	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.402079+07	\N	\N	4798e95b-706e-47ef-97f3-5698c009f5cc
08ab4ae7-0de7-4a24-b57d-51ce1b83f3eb	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN112	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.40218+07	\N	\N	b772a8e6-9dce-4715-9767-aa3ff6bdb29e
3f7645ee-2bb3-421c-9f64-1ff19525ecfc	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN113	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.402291+07	\N	\N	95045a9a-0a34-4c94-823e-f0b464cc1be5
b9b962eb-440d-435b-a72f-074812e4bc90	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN114	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.402394+07	\N	\N	6a96022d-60ba-4740-8883-aa0803b06de1
18ac0d20-f7dc-4c52-a6f3-2cc9aee8ac8d	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN115	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.402502+07	\N	\N	6e874ca2-d33b-4f1f-a93e-365fab0fdff7
a8b82826-4482-4f01-8049-b5ca25d055ac	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN116	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.402602+07	\N	\N	f3b49be1-1c8f-41cc-b2d9-f7bce39ee4ac
7dc512b2-e372-45a7-9915-0c8e8c7a5371	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST075	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.405392+07	\N	\N	88e96f3d-00d3-48c5-96af-d7811947f2d9
42a46f1d-8880-4de0-8552-ffe860aee16c	98098a02-109c-4757-8711-518fb8dd7021	AP093	King		5-6 Feb PA // king non smooking 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.40574+07	\N	\N	072e9a17-66e4-4594-99f0-98ba78af57f0
3d270b97-9ad1-4e40-98cd-4658ad188373	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN117	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.405841+07	\N	\N	3a06db40-075b-4e97-b775-36f273631d88
bab30f81-8810-4d83-b779-5350acf1f696	98098a02-109c-4757-8711-518fb8dd7021	AP094	King		5-6 PA	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.406094+07	\N	\N	a78a0bd6-0e3d-4e81-814a-c13b682a4638
efc9db80-3846-4f0b-a678-9b2588bc9152	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN118	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.406216+07	\N	\N	37af0331-c67d-4f25-91ee-2883d0bcd515
6790f628-0131-4afb-9d1c-44485b3712f8	98098a02-109c-4757-8711-518fb8dd7021	AP095	King		5-6 Feb PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.406453+07	\N	\N	133715d8-d692-4cc6-a620-ba06cb5bcea7
15ae6386-09bb-467d-ae19-f7c924ca94a7	98098a02-109c-4757-8711-518fb8dd7021	AP096	King		5-6 Feb PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.406584+07	\N	\N	889dd096-8ca4-4883-ae83-f16d75aed268
3a4081ef-b44d-4af3-b241-1a9c4a8111d9	98098a02-109c-4757-8711-518fb8dd7021	AP097	King		5-6 Feb PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.406701+07	\N	\N	67e93bf8-31bb-4c3f-a525-db3466bc29ab
8b1a7220-db8a-4645-bef7-addcf6d3e603	98098a02-109c-4757-8711-518fb8dd7021	AP098	King		5-6 Feb PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.406818+07	\N	\N	d0f13a3f-217e-415d-b8de-c3795a46e09d
a82c34aa-5c67-4249-8c09-42ba1c5ee48f	98098a02-109c-4757-8711-518fb8dd7021	AP099	King		5-6 Feb PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.406943+07	\N	\N	1196ebad-1bf3-4228-8ba8-a7f7ba816449
36bfa857-8130-4d86-a0a2-cdb936610364	98098a02-109c-4757-8711-518fb8dd7021	AP100	King		5-6 Feb PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.407068+07	\N	\N	cbd3235a-4d3c-49a5-96e1-030e65182ce0
ea870c82-5c12-4869-a952-cea766e225dc	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST154	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.407295+07	\N	\N	29c3c47e-a5ef-4e46-83ad-353a08c30dfa
6e02a7ea-b8e9-4c87-a438-7983d0ae5ba0	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST154	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.407404+07	\N	\N	956595f0-d6f4-4b3e-a52c-39748f7ec529
31a206b6-52c8-4bae-94f8-5adf0485a0ba	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST155	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.407523+07	\N	\N	c05a3dda-6168-4dec-92cb-d8b61c9a0a5b
bce26c24-952b-49f9-8037-03d193976104	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST155	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.407638+07	\N	\N	183e54e5-5bed-4b56-9f83-96073c363eec
9096833d-2ad0-43c8-8c08-51d1c53e80c4	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST158	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.40776+07	\N	\N	b338e127-e330-476e-837d-211131a34d85
a54b4c9a-d650-456a-b8bf-49861a38bcea	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST156	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.407889+07	\N	\N	b6798d49-3ad6-4088-882b-f786d113717e
df95b01e-393c-4339-ba15-160fa2858199	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN121	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.408009+07	\N	\N	ee5b0722-ff75-4558-be8f-0461de4f2c03
666f3987-43c5-4b99-999d-853033d3bad6	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST157	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.408507+07	\N	\N	a32ea23f-6f3d-4528-8b50-a7bba6d77bf3
d51a8e90-5776-499e-b487-40ca7c1e1433	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST076	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.408627+07	\N	\N	95d27ece-4c08-454e-ae64-60e66fb59a6b
a7f2578a-8603-4f83-b942-7cc8875bfdb0	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST078	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.408754+07	\N	\N	4ed428e9-8c5c-4e91-a827-8ffa0730af1a
8760fa86-8846-46eb-8aa0-2022c0907d13	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN119	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.408877+07	\N	\N	3d4da6b1-c4e9-42a2-92b8-6bd8cca5b1d0
cceaeb0b-d750-40c8-a9fb-fceb3619cc43	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN120	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.408991+07	\N	\N	1815a7fd-ddba-4a87-ac4e-d2734aece824
c02dd230-a509-4b6e-9be8-3752e176f4a1	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN122	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.409105+07	\N	\N	5bc3405b-aeda-4c10-a008-2f6d5a48165f
9ae23a3d-09da-428b-a167-1490f2d1aaf6	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN124	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.409229+07	\N	\N	d4d19083-3057-481f-82d6-be0dd436e43e
d204939b-4840-4abf-9155-f760657828f1	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST079	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.409338+07	\N	\N	52fcb6d4-459e-4127-ac0c-be7c06bda4b3
63e775d7-577e-4de8-a986-fb275b5db9f4	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN125	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.409459+07	\N	\N	1a6dcfb5-a7fd-4a26-88e1-bc52880e3bbb
b2b892e4-ed83-41a4-af01-57a69e52766e	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN126	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.409589+07	\N	\N	271d9a4b-e728-45cf-a006-488829c12fae
0a910b6d-44b1-4b55-abd4-e74c13205f89	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN127	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.409712+07	\N	\N	fe2c5b1d-ccb4-4aa4-bf5b-fc1e2f58b56d
7f602e00-5586-4bf8-a2ee-b6baebadc709	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN128	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.409834+07	\N	\N	053fb71f-f669-40d3-b126-ac9fa643ccb9
11a974b6-ee4a-43ec-9db6-b1d3611ba143	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN169	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.409957+07	\N	\N	7f1f4f99-d0b0-47bd-bb51-e533b5543ccf
fd553320-01e3-4145-b455-17611e5031c7	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST080	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.410084+07	\N	\N	d3ee99cb-6127-4985-9b59-439253b33b15
64943f2f-c1b1-461e-b957-137a195e2ea2	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN129	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.4102+07	\N	\N	b5fccc0e-f359-4270-8a0a-dbf6fc529494
4cd0f5d0-e354-4184-9bd3-0800d5d2e824	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN130	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.410321+07	\N	\N	284cba3a-d590-4a76-8b34-92d120ef1099
cadd286f-31b3-47c4-85e0-6a19c4681806	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN131	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.410429+07	\N	\N	d3603134-c713-4857-998a-b59565dc13a7
5fed91d0-8d10-4730-a007-cfa1e9e05098	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST081	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.410539+07	\N	\N	bb41bc05-8a91-4b85-9448-3743cc9270f6
9f250ebf-4390-43e7-9010-f1f756b34838	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN132	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.410635+07	\N	\N	9107e1f4-bf68-45fb-9bff-581efe427fc2
f38b72e1-2ab8-4625-9e41-071ee3f84120	98098a02-109c-4757-8711-518fb8dd7021	AP101	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.413862+07	\N	\N	77cfb179-e45c-4eff-8f9b-96331b6c81c6
64e13f3b-88e3-4a8b-b608-720b998835ad	98098a02-109c-4757-8711-518fb8dd7021	AP102	King		5-6 Feb PA	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.413973+07	\N	\N	f581a638-aeaf-4ac6-90d4-6636b94142ff
bed8b75d-52f8-4791-a882-5b3b8abb424a	98098a02-109c-4757-8711-518fb8dd7021	AP103	King		req kamar bersebelahan 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.414501+07	\N	\N	ced39891-4850-4b44-907c-eb53795e4ca7
ca128890-fd26-46d8-b3a9-5ed0b5081160	98098a02-109c-4757-8711-518fb8dd7021	AP105	King		5-6 Feb Stay Hotel Lain 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.414925+07	\N	\N	a44ff437-7aae-4202-b401-5c69747628b2
ec2310ed-4b3a-492f-845b-bca82836faa6	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST132	King		5-6 Feb (hotel lain)	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.415022+07	\N	\N	18f05df7-ae98-4ecd-985a-6543b91f77fe
61dec548-b6e8-4437-8376-364a776c8775	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST083	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.415126+07	\N	\N	1e8983e4-a332-4902-96e5-b25d3c29eef0
52fa129e-1d1f-4666-8c8e-8447bddd380e	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST084	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.415224+07	\N	\N	716e5ff5-63a1-4791-b8e3-c3aff20f8a81
5c05af85-f6b3-4af7-96f4-c9dae6a16db7	98098a02-109c-4757-8711-518fb8dd7021	AP106	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.41552+07	\N	\N	5be158e2-7007-4238-8f34-1176f47d4038
a4ed1d72-0d2a-479a-89e3-7e7c2f2f2325	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN134	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.415629+07	\N	\N	73fcf63d-f47a-44e5-a8be-e827c735999d
73650492-0dff-4f01-ba51-86fd3e3a126d	98098a02-109c-4757-8711-518fb8dd7021	AP107	King		5-6 Feb PA // king non smooking // Near by Lift 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.416016+07	\N	\N	74b49cc1-6718-4abb-a3fd-dab585a29f75
28f2d4ec-cf46-48bd-ab06-9a42c12f2e20	98098a02-109c-4757-8711-518fb8dd7021	AP108	King		5-6 Feb PA // king non smooking 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.416141+07	\N	\N	70550522-4f07-4a45-9688-bfccfdba79a9
42bcf35d-741c-46b1-b420-65805ff59520	98098a02-109c-4757-8711-518fb8dd7021	AP109	King		5-6 Feb Stay Hotel Lain 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.416254+07	\N	\N	5d313b14-3bbb-43f7-ab95-5d45d187e814
f10e51b2-68a0-4798-933b-25546b907c56	98098a02-109c-4757-8711-518fb8dd7021	AP110	King		5-6 Feb Stay Hotel Lain 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.416357+07	\N	\N	a0e0e0e3-2c6a-4b35-9aaa-d578d7eab7c2
bdea3b15-3c21-4b53-a31b-6e703dd4a68a	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST159	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.41655+07	\N	\N	13f7a6bd-b85a-40ea-b38b-cf1c55f6aea9
4aeb465d-f548-4d22-b855-32ba2c61d862	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST159	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.416658+07	\N	\N	ca0b6d8f-b7fb-4e0f-ba2a-1c327a5b1863
ba48e792-7280-4934-828d-6f612dfa298c	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST160	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.416751+07	\N	\N	72ba813e-9fe2-428c-96d4-d3422cccda23
c2173b98-aebe-46af-b82f-f61824c2a4d0	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST160	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.416848+07	\N	\N	e2ea279f-4a1c-4020-922b-db579a92461a
71d69e5d-dc24-4e93-8c08-b4eb4690db9d	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST161	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.416955+07	\N	\N	5ffb5277-88e1-4ede-b1d4-3a15e463d419
7e324ed3-eeb7-4a8a-b70b-aadb077d5539	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST161	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.417221+07	\N	\N	a57b64c7-d98f-4f9c-aed9-d279f1134a0c
99c39c72-5d33-4497-b5e1-39fed081f974	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN135	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.417429+07	\N	\N	993f90a1-34ae-462b-b479-912cbb9f8555
f1e15385-6b5e-432b-9e40-3591e283e8d8	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST085	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.417532+07	\N	\N	1370d11e-993c-47ce-b71f-c41c4eb975e8
d2b71045-eb47-44a1-8a43-0f389f27e6cc	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST086	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.417629+07	\N	\N	5f29dc13-ecf5-4cae-8c44-9b5494fcf795
3300fdad-54e6-4020-9f77-a4d3379bbc8c	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST087	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.417738+07	\N	\N	368d1b0a-4fbc-4862-97a0-efba06a0d1eb
49f2f368-de72-443c-a215-4d31113dd857	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST088	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.417835+07	\N	\N	1dfbcd48-9859-4dc4-b70b-d78ed2047fa3
1c59aa1f-e731-43fd-a6d3-6f91132ebad8	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN136	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.417949+07	\N	\N	eb4a1c09-f794-40d7-800b-eba23ac24564
4bcc3001-7344-4467-86d7-66e5b8e05d97	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST089	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.418049+07	\N	\N	7613f99e-3814-44f2-b193-f2c741fb985c
45d4e421-aff3-469d-9aa1-bd5934c5fd02	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN137	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.418147+07	\N	\N	3aeec095-6998-4628-ae83-974e012cfbe1
85514040-e5eb-4e7c-a281-cf4b8a021428	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST090	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.418254+07	\N	\N	708548a8-914d-428d-9857-44c5f18fe443
6c5256fa-8f8b-49a8-aa3a-f1fa32859ee5	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN138	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.418356+07	\N	\N	938ae0ca-4e27-46b4-9fc2-e3b70cce1967
334c536f-988c-4ec1-a0da-e2158802fe1b	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST091	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.418446+07	\N	\N	c6adc232-6c58-48b7-a09b-de99e0fa4db3
156f7a8d-cecf-4aa3-b0e6-6f07fbc431d9	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN139	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.418547+07	\N	\N	7385bb15-199b-4c72-b229-055dd5cdd24a
255e3763-ed73-45ff-a8af-8bf58a5302ee	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN140	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.418656+07	\N	\N	b042d97f-4bce-4778-a1b6-645f3efc6e5b
daeeb573-8ce0-4dff-b546-7a57baa34a34	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST092	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.418774+07	\N	\N	4303c635-46d4-44e7-a047-b905429c64e6
07a77c02-b357-4d04-adac-e6456cb42a2f	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST093	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.418871+07	\N	\N	5796387d-e24f-4af8-81c3-3a141a768a78
1ac04f1a-131b-460f-bf6a-ee5d15a7ae2a	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN141	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.418986+07	\N	\N	068c9e8e-9f2b-46c7-8b70-e517fb74f2f5
7fc2321d-9151-4b6c-8b57-33be9d7126d5	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN142	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.419092+07	\N	\N	7b5a3061-1ca8-48ef-8ab1-2435592e68b1
d6b410b0-2f10-4651-9ce9-32debff180f5	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN143	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.419202+07	\N	\N	04305e38-842b-4d50-b96d-e154e43f7d7e
343fae7e-0469-4625-9f46-91f5316e3c6b	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST094	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.419309+07	\N	\N	45c85e06-8543-4fba-b795-b905183456d8
773f158f-611b-446b-978e-b65295bb745d	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST095	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.419414+07	\N	\N	2288dd05-7ac7-4978-bb12-83b534319ed5
d313540e-8807-4993-95b6-08ca203753ef	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST096	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.419511+07	\N	\N	b1e06803-29ca-4212-8b48-6124df1ab5fe
e37ece31-1f00-42e0-ae54-5f5ebeca026d	98098a02-109c-4757-8711-518fb8dd7021	AP113	King		4-5 Feb Cover by Lexus //5-6 Feb PA // king non smooking 	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.422448+07	\N	\N	1791a1f1-ffed-4004-97ed-e76b86e508c5
3a734c9a-e78c-4823-aed8-f0c958c6d8f2	98098a02-109c-4757-8711-518fb8dd7021	AP114	King		check in tgl 5 - 6 Feb dan 8-10 Feb Extend 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:20.000+07:00	2024-12-21 17:12:07.422565+07	\N	\N	e9ce25d4-6f9f-4aff-bac9-97ab6a94d91e
64b134a0-f076-4a64-a5bc-a534d52642bd	98098a02-109c-4757-8711-518fb8dd7021	AP115	King		check in tgl 5 - 6 Feb dan 8-10 Feb Extend 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:20.000+07:00	2024-12-21 17:12:07.422678+07	\N	\N	1608c7c6-39f1-4285-818a-cbb0525a58cf
5acd6d55-2631-45ee-b7e4-7e67199df4bb	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST133	King		4-6 Feb PA, 8-10 Feb PA 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.423013+07	\N	\N	ab5c7a38-0757-49f0-bbbf-55250fcbf1e7
156beaed-62e8-462c-b5ce-8f1d28af1145	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST150	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.423127+07	\N	\N	54f9d8a5-ff3b-4b5f-a6a1-2068755bea67
7f940991-af24-4f47-8dfd-2b173ccc3a10	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST097	King		4-6 Feb PA	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.42324+07	\N	\N	cc59f4f6-0232-47e1-8a75-2db8f65a11d7
17be0e64-894f-44bc-bbcb-a076a98840c7	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN144	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.423344+07	\N	\N	3b6efb60-a75d-4ec2-addd-6a55a7f47e59
d073d9cc-781e-42eb-b168-465ff5063086	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN145	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.423459+07	\N	\N	79985cf9-ea0b-4e6b-b168-229d68474b2b
2bbbf744-6c24-49ff-8a99-480928fd411a	98098a02-109c-4757-8711-518fb8dd7021	AP117	King		upgrade junior suite bayar PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.423892+07	\N	\N	e8ba464e-6fb4-4cb7-91cb-e68b324fac51
1b4c892b-9a02-43af-8e5c-59b215bb7b97	98098a02-109c-4757-8711-518fb8dd7021	AP118	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.424016+07	\N	\N	8563a343-2320-45b1-8090-7dc11b0653c9
85f0e785-a351-479c-9fd2-30782dbb0115	98098a02-109c-4757-8711-518fb8dd7021	AP119	King		Tidak Hadir DPA 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.424132+07	\N	\N	672c3dac-d833-48be-84ec-4eee5b84f99b
d9ddccf6-e821-4508-ad9d-bad0ca8674a4	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST010	King		5-6 Feb PA	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.424353+07	\N	\N	b204494b-f454-48fd-a0f0-96b832dc64f2
228adc66-58ba-4ae4-bfe1-475dbedd323e	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST162	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.424467+07	\N	\N	a770cf65-f9bf-4418-8493-f107d2500d6e
43cd7026-59fc-489b-b16d-90abdaa2f4a4	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST162	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.424578+07	\N	\N	7ada2880-1b7a-4a48-bcc6-0b8668d5251e
acc0ce7f-e9da-44d0-9770-f3eb5d7b2321	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST098	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.424681+07	\N	\N	19612365-816b-41b9-a4a5-185b3ebc720c
2010d95e-7bff-49ec-ae09-eede275cec3d	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST099	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.424802+07	\N	\N	81b97055-548d-4208-90f3-d58675f26afe
5c33732e-7cca-461a-bed5-9ef3dab13f8e	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST100	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.424904+07	\N	\N	9d560d2e-edf6-459a-a167-437b22b7da2e
682f24e0-b6ce-400c-8a00-101e9c650206	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST101	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.425013+07	\N	\N	59e80076-96df-48b4-bd32-00cc6daee658
67c400eb-82ab-4d48-9f1a-295f879cc233	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST102	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.425128+07	\N	\N	63050aae-5c9e-4372-9ffb-20d6382bef2e
44835d17-f2d4-4580-90a7-d5b1d76aac2f	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST103	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.425236+07	\N	\N	6bd428a8-71da-4d76-9bbe-98fb39e653c6
c7aaa278-5d7b-4a90-8ea5-8b5195a9338c	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST104	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.425345+07	\N	\N	9c41d589-e168-4117-b408-90c1ff350281
929c3a75-19c4-4713-8a64-318102b8e15b	98098a02-109c-4757-8711-518fb8dd7021	AP120	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.426382+07	\N	\N	c56a6e85-c112-44e0-bd77-7f421c061867
d6412267-cb90-4cef-a5e5-0409e12102f7	98098a02-109c-4757-8711-518fb8dd7021	AP121	King		Kedatangan CGK - DPS  05 Feb24 :  GA422J Jam : 13:00 - 16:00; Kepulangan DPS - CGK 08 Feb24 :  GA411J Jam : 15:55 - 17:00	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.42651+07	\N	\N	0fcb37e5-f70a-4042-95ed-dac3c4a748cb
5e96d946-d22c-483d-86c1-050a13142f96	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST134	King		5-6 Feb (hotel lain)	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.426622+07	\N	\N	bf93fcfe-b41a-4add-a4fe-3d61a5d29f87
debe442e-88b3-4d22-9b72-d421406b6bc0	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST164	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.426732+07	\N	\N	f2cc4ada-1cb6-4f26-8fab-64a879445383
4a9a2e25-36af-4aad-a576-1b3fbee23082	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN146	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.426835+07	\N	\N	a899f580-4b69-4a0f-a93d-1d8598fc7274
e5d00d98-6594-49db-9265-6b1ec391455d	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN148	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.427585+07	\N	\N	bebcceff-1f74-4b44-a072-80ad45229c95
394782ae-79cd-4ec8-8642-6c7443f172dc	98098a02-109c-4757-8711-518fb8dd7021	AP123	King		5-6 PA	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.427926+07	\N	\N	d45286b3-6d8e-49c9-9dc7-41fc40bc9934
f71cc168-7c98-442c-9d09-19bda0f4400a	98098a02-109c-4757-8711-518fb8dd7021	AP142	Twin		Tidak Hadir DPA 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.428028+07	\N	\N	dfb9cfc4-f758-4f06-b31d-46ee58b6fa36
24234265-649f-4d9f-ac31-191636247d70	98098a02-109c-4757-8711-518fb8dd7021	AP124	King		5-6 Feb Stay Hotel Lain 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.428139+07	\N	\N	d3d494df-992f-4697-b47c-74ce10ecd893
610e86f6-e3a7-40b1-99da-613801ee274e	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST138	King		4-5 Feb PA /5-7 Feb Cover by TAM	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.428257+07	\N	\N	cb264c36-b4a5-45e7-b411-9a5ea066239d
823ced8a-1443-4e1f-8caa-d3b3ea9202ae	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST011	King		5-6 Feb (hotel lain)	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.428357+07	\N	\N	bf831019-185e-44cb-9cc5-0e283247e2b1
762a8e60-668d-4f84-ba00-e3bfa6881a62	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST165	Twin		5-6 Feb (hotel lain)	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.428477+07	\N	\N	3239adf6-549c-4659-80a8-0bbe6f4c4795
77b387a1-c264-4d79-bbe5-31ce947adf8b	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST165	Twin		5-6 Feb (hotel lain)	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.428581+07	\N	\N	db0900fd-3d9c-4242-9a8c-8e7645ca932e
a5ca499d-c80e-43be-a652-d6ee974508ff	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN149	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.428695+07	\N	\N	5cd75060-ec14-4704-9e7e-04722c82cc4f
c24906ad-3bdf-40e0-8780-e0e3ebade75c	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST105	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.428983+07	\N	\N	794d7ff7-d31c-48ce-bc75-a71a5333dbed
55a1e194-3892-4c75-8907-b011914e517d	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN150	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.429093+07	\N	\N	d4b1f7dc-f7a0-4f21-a23a-9316f2edd497
83147a3f-7d0d-48b6-b7b7-2474a38d7eea	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN151	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.429209+07	\N	\N	6a1725d0-ceef-49b7-8023-7699bf3b86cd
459e4f98-48ed-4a76-96e1-7f62f282c30a	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN152	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.429324+07	\N	\N	8895964c-5738-493f-8377-8ce1dba87d51
29937377-b69c-46c4-b27c-c5952c1179d9	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN153	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.429439+07	\N	\N	3de21833-23d3-4dd2-9869-e0c85995d7df
a9e259b9-cb5c-4efd-80a8-899e7986504a	98098a02-109c-4757-8711-518fb8dd7021	AP125	King		5-6 Feb Booking Direct tol hotel	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.430303+07	\N	\N	56b1e256-b421-457e-a396-37a16a0d860a
69d16a6f-0e36-4524-b54c-b8a9c5d52370	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN154	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.4304+07	\N	\N	8b2ff271-91cd-4162-a872-3daf6fe3c073
0a66d9b0-1d89-43fa-a5d7-81e41898e05e	98098a02-109c-4757-8711-518fb8dd7021	AP127	King		Tgl 5-6 feb24 & tgl 8-9 feb24 (TWIN); Jadi cek in tgl 5 feb24 & cek out tgl 9 feb24	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.430822+07	\N	\N	5055cbcb-6dce-4c12-aec4-ddd2043c8099
67ee1cfb-7877-476c-9c3a-bfc981cc4519	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST106	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.430934+07	\N	\N	036fd870-cbf3-4f0f-b631-ad4f15024eca
8db387c9-f72c-4b64-890a-20430bd3f01b	98098a02-109c-4757-8711-518fb8dd7021	AP128	King		5-6 Feb Stay Hotel Lain 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.431123+07	\N	\N	7e1865a0-f514-4a35-94ca-a596f349dcd1
0729c48d-62c4-4720-9015-38bb4bee5110	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN155	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.431226+07	\N	\N	2671ec7f-b980-40f3-be1e-0f1677ac778e
446dbbaf-0660-4950-847e-9ce051e46f1b	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN156	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.431368+07	\N	\N	b4378b28-e234-4227-bb06-4864e0f6481d
28677735-fe83-4dc0-bf61-febf5a440159	98098a02-109c-4757-8711-518fb8dd7021	AP129	King		5-6 Feb PA	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.431823+07	\N	\N	201bad08-b879-4003-8b35-7367e68b2ddc
0b3224d8-4473-4228-b7f6-305923da5521	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN157	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.431927+07	\N	\N	79f162af-3eaa-42cb-85fa-69ac79e58b2b
179d0d4e-6eba-4f08-884e-05a2321c3a16	98098a02-109c-4757-8711-518fb8dd7021	AP041	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.432128+07	\N	\N	41b944c3-87e1-43d4-970f-5c013cf7c758
f63fb7d1-451c-496a-a4a2-a303c4455835	98098a02-109c-4757-8711-518fb8dd7021	AP001	King		3-5 Feb Cover by Lexus 	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.432235+07	\N	\N	76a21335-6db2-48cd-ad56-da9848f0d31f
af288f3b-ddff-440e-8cbf-172baa1abe6c	98098a02-109c-4757-8711-518fb8dd7021	AP002	King		3-5 Feb Cover by Lexus 	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.432341+07	\N	\N	d3b1e5fb-701c-4c27-95df-46e7fce0d70b
b7021e53-2202-4e93-a771-6012975917bd	98098a02-109c-4757-8711-518fb8dd7021	AP003	King		3-5 Feb Cover by Lexus 	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:10.000+07:00	2024-12-21 17:12:07.432441+07	\N	\N	e2c7448e-4bc6-46ab-8348-223b75540510
441da1fd-cbf6-4900-9270-1a7cad0311d7	98098a02-109c-4757-8711-518fb8dd7021	AP005	King		4-5 Feb Cover by Lexus 	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:10.000+07:00	2024-12-21 17:12:07.432535+07	\N	\N	2cb36866-b583-4aff-bcbf-068870057700
5db9f21f-9e8a-4ddd-a771-0c929d596fda	98098a02-109c-4757-8711-518fb8dd7021	AP006	King		4-5 Feb Cover by Lexus 	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.432648+07	\N	\N	b3bfd407-2a6d-4f90-97ce-f98c69c0f3b9
1631256d-e763-40ee-9226-18c469e4d234	98098a02-109c-4757-8711-518fb8dd7021	AP008	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.432743+07	\N	\N	1f4ad773-25d6-423c-a8a7-4d88cc61bb27
14d4e349-204c-4a63-bd04-15877bfbe641	98098a02-109c-4757-8711-518fb8dd7021	AP009	King		check out tgl. 7 Feb, request late check out maks. pkl. 17.00	1970-01-06T12:54:30.000+07:00	1970-01-06T12:54:50.000+07:00	2024-12-21 17:12:07.432862+07	\N	\N	d05d0833-47da-4c2c-be4f-d9f6045002f7
3c024f89-39a3-46b4-a15c-fc50714645e1	98098a02-109c-4757-8711-518fb8dd7021	AP010	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.432978+07	\N	\N	1f5fafa1-8d63-4bc0-bf11-d0c6e64ee33c
65ab9c76-85bf-4b15-9efd-e64ed0436fdd	98098a02-109c-4757-8711-518fb8dd7021	AP011	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.43313+07	\N	\N	586eff3b-6b1f-4f50-9f83-df623d9c1eff
6bab253e-2afb-4280-afb0-211750ac7183	98098a02-109c-4757-8711-518fb8dd7021	AP012	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.433243+07	\N	\N	a613993e-e5b1-4006-ac0c-db2f6aed4dbc
1f376efb-a48f-4dbf-9b40-20f2bc6ab3b5	98098a02-109c-4757-8711-518fb8dd7021	AP013	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.433355+07	\N	\N	d881643f-7e98-4d90-b50c-106b5a389073
756bd600-af7e-431a-9625-6fca7f071135	98098a02-109c-4757-8711-518fb8dd7021	AP015	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.433475+07	\N	\N	d18e97c1-f68c-42ac-84ca-098ff705dd71
67033dc1-e426-4ecc-93b6-65704e6d7482	98098a02-109c-4757-8711-518fb8dd7021	AP016	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.433583+07	\N	\N	72d39dc1-bcc1-4e05-bc4f-e4e932e5f7ac
49295d14-c2a3-4e8a-bc68-47e7aa921eea	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN201	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.433683+07	\N	\N	774684c1-368e-4d82-ba55-45923b9b87f3
c3b4a365-2ebf-4fcc-8d71-bc0f7e0a10d3	98098a02-109c-4757-8711-518fb8dd7021	AP018	King		Req: Extrabed	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:30.000+07:00	2024-12-21 17:12:07.433795+07	\N	\N	f0644954-c285-4961-b6ef-f0b97353b571
ad53a594-4947-4fc8-9520-3a808a150dc2	98098a02-109c-4757-8711-518fb8dd7021	AP019	King		 tgl. 4-5 Feb nya PA budget divisi, INFO Dewi 23jan	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.4339+07	\N	\N	17490dd5-90e7-432e-9151-7ae54bbeb256
ea96b186-7e34-4ff9-b200-d534cbcef9c9	98098a02-109c-4757-8711-518fb8dd7021	AP021	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.434013+07	\N	\N	66d7137d-2e1d-4c4c-812e-2b320eb97943
9847e33c-d3a5-4691-b794-74f6dce4f758	98098a02-109c-4757-8711-518fb8dd7021	AP022	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.434139+07	\N	\N	2989a913-61f2-44cb-8347-cf03e07a0bfa
8c9710fc-f93a-4c27-b3b5-7b822c8a3955	98098a02-109c-4757-8711-518fb8dd7021	AP024	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.434237+07	\N	\N	fbab14a4-7633-4346-b093-3f123e623ae0
413dc186-b3ac-4d89-ab21-1698d80e3c99	98098a02-109c-4757-8711-518fb8dd7021	AP025	King		3-5 Feb Cover by Lexus 	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.434355+07	\N	\N	a68f3439-62db-4cb1-9ae6-5d488c890a61
2b38dd74-2ed7-4b94-a25c-6e2ebfbaaa55	98098a02-109c-4757-8711-518fb8dd7021	AP026	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.434473+07	\N	\N	64349e5d-8f12-431e-b6c9-8fe8bae2f692
4eca39cc-deb4-49f7-905b-21ff78b58f72	98098a02-109c-4757-8711-518fb8dd7021	AP027	King		Member no : 8648123349, 4-5 FEB PA 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.434914+07	\N	\N	591e4922-4b29-41a4-8636-9767828b7594
f8d16549-357c-4dee-beda-0359f0684c9a	98098a02-109c-4757-8711-518fb8dd7021	AP028	King		3-5 Feb Cover by Lexus 	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.435021+07	\N	\N	358ae06b-7ff5-479b-85ea-2afb45ea25e4
8d00c6d4-8df7-403c-9425-e1edacdbb3cf	98098a02-109c-4757-8711-518fb8dd7021	AP029	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.435117+07	\N	\N	17a5cceb-2919-4293-962c-b10292d2a7c9
270028b6-9157-43c1-a073-5d997144777b	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN173	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.435224+07	\N	\N	6f121a2f-b0cb-44e9-afa7-2819e9e92525
e02d8a76-f677-4a69-a3ec-198cdf09dbd1	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN173	Twin			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.435319+07	\N	\N	374f0b0b-d2d4-4723-bf2f-93494efd6acf
cce63716-881d-49b8-96e3-171f41aef029	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN174	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.435414+07	\N	\N	a5b46a05-1dde-44a4-b088-d4e376bdbba4
973f44b0-fd20-49a5-a130-41fe2139fc6a	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN187	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.435529+07	\N	\N	57b217dc-3b53-4081-8796-a7937a67db51
a25c0386-3fbb-49b2-8176-4911ef2eb649	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN185	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.435638+07	\N	\N	3baa9404-c1b9-4942-a1a4-29f491fda50e
ec6a14b9-34dc-4083-899b-7e5eafee0892	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN187	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.435751+07	\N	\N	a48f4919-cc0f-4848-9860-ba8d1d66619a
d0602662-61b4-48c4-bddd-ac521a551362	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN174	Twin			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.43598+07	\N	\N	eb55ee3c-414f-4cdb-a28d-ea1e642ca460
6fdccb1d-ccd6-45b8-8d79-b3e2c62d3715	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN185	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.436105+07	\N	\N	d5378ea8-a813-4a75-a026-0e040723d48e
ad1c1d97-14dc-4d1f-90f3-1e5ff7895ce6	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST035	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.436211+07	\N	\N	fab561ad-275f-4829-8d3a-5e2cf33d3944
33779659-080b-4924-8914-2ba93d863fde	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN198	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.436329+07	\N	\N	1c58b80b-b41e-469a-a7ff-b54ca08e5e67
06c5e963-f029-40da-855d-0251f9d05463	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN182	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.436433+07	\N	\N	9e16c8ca-6a52-44ba-9704-b2d224d08f7b
8280460f-9b9e-402a-aa95-4a290965aff6	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN181	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.436528+07	\N	\N	34eef131-2976-4b7d-96dc-1d4e5e050ede
64b08cc4-7568-450d-b295-da851a0c1ae6	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN183	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.436638+07	\N	\N	44a77c1a-444a-4dbd-93ec-70d09b39ddf9
40c6affa-8ff8-4bab-bcfc-31ea16f41291	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN186	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.436753+07	\N	\N	f44ed3ff-f470-445e-aa13-0f112ff0b15e
954fb785-8382-4fd7-a04a-1e5c09cf0182	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN182	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.43685+07	\N	\N	155a3bc7-c2e0-4874-bf36-320ec79f5144
6159e336-387d-4ad7-9b9b-d5c4e432050d	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN184	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.436969+07	\N	\N	c1ec453f-1c31-47e0-b7f4-343aa714a10e
4218f574-e810-4a4b-8700-969306f5b1b3	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN179	Twin			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.437081+07	\N	\N	b1f7d6af-336b-4fa0-88af-b7db3601608e
b4d204be-02f8-42b1-bb00-58bd0b44881d	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN178	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.437201+07	\N	\N	7698511d-a4b2-4de9-8863-d65315bbc65c
f8e555e7-0d01-486a-ab4e-40b4e6418390	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN179	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.437307+07	\N	\N	1d6d1f11-48a8-4b6a-9a5d-8a52c7e9b3d3
ab894b11-5f4c-42df-be59-29ab653ca5c7	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN193	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.437424+07	\N	\N	37fcb193-07ef-4419-9047-25e953cc4a4c
f748a40a-d176-4324-b352-3b86b9f52fd2	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN192	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.437534+07	\N	\N	5b2fa6b4-c148-4c63-b8a2-4291ac39a303
c42a30b6-cb01-4602-9c92-cf05083a3044	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN188	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.43765+07	\N	\N	d1d8abdf-01af-4e4d-96a1-9d2ef5fd2f0c
6eb930c3-3593-4e33-835b-a02b27942cae	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN195	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.437752+07	\N	\N	2b244dd2-ee42-4f44-9f99-eaabc5fd3c0d
d4bb687e-572d-4440-a634-c6beae1bbb3b	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN191	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.43787+07	\N	\N	fd9a1f41-82c3-411a-ae8e-a4ff5272365f
3fc5cd2b-cc47-4e9c-b6be-8d7722ed4828	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN177	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.437989+07	\N	\N	b7c1dfba-61cb-4a67-adb8-6bb7b747c2aa
7552fab1-6658-41fd-850a-296b02ffcd41	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN177	Twin			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.438104+07	\N	\N	496fb8be-15eb-485c-ade1-1545cccab0aa
b6576b78-09fe-41fe-a1de-eab3a440fa0e	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN193	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.438212+07	\N	\N	aa175e51-53cf-4e9d-9210-bb55e4f481ce
b938c05d-4520-4b17-82bf-7490b49dff73	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN178	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.438321+07	\N	\N	bc338414-0586-485d-8f7f-e234908e1b1a
435b3d47-8bc4-4e45-ae31-aef0860c61ba	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN180	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.438538+07	\N	\N	2d042c71-c5c5-4863-b132-4335cb0eabef
db68615b-8d51-4b6e-a930-af5025942b61	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN180	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.438634+07	\N	\N	fe3713c4-2f9b-4dc2-afe2-24d61dbc042b
0c70d22d-09b9-482d-a3c2-e62d672e678b	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN172	Twin			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.438757+07	\N	\N	66504df7-b28e-4f40-9e23-013ad560efc3
8ff5526f-1ea3-45f5-b4f7-4a33de1d7e28	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN175	Twin			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.438867+07	\N	\N	a0568944-9870-4b78-9aa6-412aa3ef066c
4383182c-c85f-4f00-88c3-2efcecb17da2	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN172	Twin			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.438984+07	\N	\N	83e405f5-62ba-478e-8671-afc1d3c0391d
493a752a-9b27-4a08-97db-781e84da715b	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN189	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.439099+07	\N	\N	184a85eb-879f-4e20-9b42-537a27efe4fd
9e3ba2b6-d72f-41ae-bb26-b958d73005cb	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN175	Twin			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.439201+07	\N	\N	39ad073a-ea56-45e5-8412-5d8c993af542
81b34ed6-dec6-4808-b76e-e7dd9eae9607	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN184	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.439294+07	\N	\N	313a7bb9-0ce1-44dc-8690-544bb261e55d
10016dcb-be6c-45bb-9b84-4c98863b6e72	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN189	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.439395+07	\N	\N	3b48f11b-0a32-4d85-8066-e8dba21fd354
8ab15571-1878-45bb-b667-8aea62a147af	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN176	Twin			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.439762+07	\N	\N	1678dac9-869d-4d8d-9e67-6182beb0efad
512b0135-a0b0-4e81-8126-85779b787177	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN188	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.439874+07	\N	\N	81c931e9-f859-46d1-998a-aaafbca59c73
9e7ed9e5-bd2b-45e9-82b1-cc5ed5ef072b	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN176	Twin			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.439988+07	\N	\N	e15a4dc3-86f2-4041-955e-5f88f93838e5
11d7c9e1-c841-47af-a29c-155e6ef175ce	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN190	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.44011+07	\N	\N	cc081881-b137-4bd5-a070-dd4b96532c96
ff18891e-ec01-4767-bd2b-48273f968f4e	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN181	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.440218+07	\N	\N	1f3daec2-c063-4638-848f-9f3cd4e47187
cd605630-56c2-47ee-9f53-1a356a9e95ef	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN197	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.440452+07	\N	\N	bfa9c142-39f7-451c-9b41-8e0bcac51606
412a9081-a2e9-425a-9618-30af1bca1302	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN197	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.440572+07	\N	\N	b9072a5f-f3eb-48b6-a4f7-2ab9e4c5852b
f23ea0b1-4ae8-4e15-b799-524ab96b141d	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN192	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.44087+07	\N	\N	b86c9ae0-ae7c-4625-8267-dd7c374df405
92784140-ddb8-4d1d-a933-27e7ff399cb5	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN190	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.44099+07	\N	\N	dd9d770d-64e9-4c38-bb0c-60cdaa66dbcf
58869a2f-5958-4ec4-b0d2-396c3df6ae30	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN191	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.44109+07	\N	\N	de887e94-9bd2-4168-81cf-da1e6c2871cb
972ae896-3789-452f-9f18-45ac9f5b9de2	a1cdfc9b-4fea-456d-8594-5e119423adda	-	-			1970-01-06T12:54:50.000+07:00	1970-01-06T12:54:50.000+07:00	2024-12-21 17:12:07.441187+07	\N	\N	4c9f3e8d-4b3b-429f-a81c-18aeeee4e275
16adc085-cbeb-4032-aeb2-e1a9f186ea98	98098a02-109c-4757-8711-518fb8dd7021	AP031	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.441281+07	\N	\N	6c27a818-4d32-4e07-a7c3-7ae320d00b3c
6b07d5a5-b689-440e-969b-fae1838bc624	98098a02-109c-4757-8711-518fb8dd7021	AP032	King			1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.441401+07	\N	\N	6255350e-c3ff-439c-85b3-e663c350eb13
e594874a-345d-4ff5-8e6c-3880e2f31c4d	98098a02-109c-4757-8711-518fb8dd7021	AP033	King		3-8 Feb info mba dian wag 23 jan	1970-01-06T12:54:10.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.441509+07	\N	\N	ab270fb1-9a86-4340-9969-65ae6b69ac9b
dc9193f3-05fb-45b0-88ac-7b7eff2244cb	98098a02-109c-4757-8711-518fb8dd7021	AP034	King		3-8 Feb info mba dian wag 23 jan	1970-01-06T12:54:10.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.441608+07	\N	\N	cb77eae7-c628-4ec3-bb5a-3cd584346231
b311af81-40f9-4e59-ac14-531c39c9d7e7	98098a02-109c-4757-8711-518fb8dd7021	AP130	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.442513+07	\N	\N	2af9e147-12e4-448b-ba8f-37a71567d5a6
14e1839d-bf44-483d-a253-7b14c236ed90	98098a02-109c-4757-8711-518fb8dd7021	AP131	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.442615+07	\N	\N	a74b07a7-f184-4833-b276-84cfa734eedc
7b4e344e-8cf2-4ba7-85e8-69e5396c7a0b	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN194	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:54:50.000+07:00	2024-12-21 17:12:07.442749+07	\N	\N	984599c8-7df2-4a11-b9a0-86693c22c5df
3bc26d34-07a8-4945-9a2e-6a206288839c	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN194	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:54:50.000+07:00	2024-12-21 17:12:07.44286+07	\N	\N	08cb3f29-a771-412d-838f-f5af9fbeca31
5719e12f-4e9d-499c-9df4-3bfddea36d9a	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN196	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:54:50.000+07:00	2024-12-21 17:12:07.442965+07	\N	\N	94a71200-4bd9-416b-a9d2-73d67e9af963
29913790-7670-460a-ba95-5da1b691dd4e	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN196	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:54:50.000+07:00	2024-12-21 17:12:07.443057+07	\N	\N	3320a3b2-f19f-4f50-82a9-ce2998525577
42b43786-b0d5-4859-bedc-4644d4138e39	98098a02-109c-4757-8711-518fb8dd7021	AP013	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.443166+07	\N	\N	aeaf4fa4-70d3-48d1-8b85-2a6177b8ca9e
37af6e92-458e-4439-9cf6-75e33f57f3fe	98098a02-109c-4757-8711-518fb8dd7021	AP047	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.443986+07	\N	\N	aad25733-68e6-4df1-982e-fd840f16f25a
5959fc9f-a346-4af9-991d-f6c480401211	98098a02-109c-4757-8711-518fb8dd7021	AP048	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.444082+07	\N	\N	eee4cc3e-d757-47da-997c-b38ba6e5c1ae
8b44fb09-dfb4-4f96-bc68-0f1e4df788c5	98098a02-109c-4757-8711-518fb8dd7021	AP132	King		rencana junior suite ocean front 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.444286+07	\N	\N	9c08dd77-2296-4683-a219-27ae5e1a385c
a0ca8a41-12d6-43cc-9873-8eea695bef4b	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST135	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.444387+07	\N	\N	0ac31070-1189-42b5-ade4-84f65f9b7ac5
f57ade7a-ca04-45d9-861a-3829f43bf94f	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST107	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.444496+07	\N	\N	17672a47-3ba4-4f18-bac5-0ddc814332d1
e056bee7-3d99-4328-85a3-aba5b06a6ad3	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN158	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.444591+07	\N	\N	30d31381-fa44-4c23-993c-9109a02e7100
30d3b48f-f127-4580-9a13-de5fff546d06	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN159	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.444701+07	\N	\N	0a30d8f4-619c-4e37-a40e-eedc6006ba2f
2ad95140-76a5-463b-a5ba-2075065b6cdb	98098a02-109c-4757-8711-518fb8dd7021	AP133	King		Kamar Berdekatan (FAMILY) ; 5-6 Feb PA ; 6-8 Feb PA	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.445184+07	\N	\N	90e31516-93f9-4125-b76b-ecffd4057c62
51596a49-ec83-4766-8d4f-b69d74e680b6	98098a02-109c-4757-8711-518fb8dd7021	AP134	King		Period 5-7 Feb (rubah jadwal) 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:54:50.000+07:00	2024-12-21 17:12:07.445309+07	\N	\N	202653eb-0ba4-4d05-aedc-d9614e541ac7
606281ff-4d61-47e5-8e9b-c91d1db0d6a1	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST136	King		5-6 Feb PA	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.445417+07	\N	\N	a8dc71fd-dc16-42df-a883-0123be9a41a4
bb8cfff7-a8a6-4bd8-b8bb-765cc550768f	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST012	King		5-6 Feb PA	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.445541+07	\N	\N	e58e6108-0a98-48b5-a366-77d2b2a7ff96
d230a207-3643-4bc8-a947-9f958db030cf	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST163	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.445657+07	\N	\N	840f9bc9-58d4-4db5-8e01-404770f82f9f
f1eef56f-a5b4-438e-972d-32f881b02941	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST166	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.44578+07	\N	\N	899a1a10-4b43-43fa-a577-20b05fe632e0
c282e4c5-267e-43dc-8d73-33e13717f437	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST167	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.445886+07	\N	\N	b5bfd577-200b-4e8d-8cd1-86e08ef6505d
2890f9dc-fb18-409a-9570-f2b3fb686476	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST108	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.446249+07	\N	\N	3f6c158c-84b4-47d9-8475-494e5364241d
7e81ea1d-7da4-42bd-b576-c983ec232a4c	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST109	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.446371+07	\N	\N	bc548dfd-f57d-48d4-be49-bdd12c1034e7
4f2eaaf9-a251-494b-9a52-6cd9e4723aa6	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST110	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.446489+07	\N	\N	15183b2e-ffa9-4f9e-ac30-6acaaee717ae
a78b8d94-02eb-4ed3-9794-ea0de37d1f3b	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN160	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.446759+07	\N	\N	d380779d-7437-4930-900e-3db27c0aca05
eb30d9dc-6a52-4e20-99bd-115870231de7	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST111	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.446887+07	\N	\N	4ed962be-4e75-4e52-a567-0d4d0b6017ee
d3f5ab50-6d3a-45cb-a8fa-965e82173e23	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST112	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.44698+07	\N	\N	8786a38b-9869-42b1-965a-1f0ed5d82053
f98d0cab-c188-4971-a101-5ed9350d59f4	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST113	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.447078+07	\N	\N	1b3d6d43-ba16-402e-9245-36a9049b3830
0667e268-901a-4802-bcba-6256b5ee964b	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST114	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.447182+07	\N	\N	4a580d0f-aaaf-4186-9168-c9aeb96afe99
6144ec1d-fcec-4b7b-862f-9c63063f13e7	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST115	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.44729+07	\N	\N	9a80e4a4-e7c7-4349-96cd-7d35fe189651
ee25450a-a7ea-4234-9b04-673c592b77b7	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN167	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.447394+07	\N	\N	f80a1e7a-b6a9-4233-9f7c-6c29054ecf06
718de011-501c-4130-abf5-06619744dd24	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST117	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.447504+07	\N	\N	146ee1e2-7291-49b6-a806-6439e8301c53
e3a9aa03-d312-4cbb-8407-9cea5ca148b1	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST119	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.447604+07	\N	\N	920eda00-6d42-4eb8-b2ee-e1a808cd7c77
82800618-2320-460e-bd38-732bd4ddcf1c	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN162	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.447705+07	\N	\N	9d39ebdf-5450-43a5-a4d9-8074b25d6fec
ea392049-d60e-4f62-84c9-6faf39218c3d	a1cdfc9b-4fea-456d-8594-5e119423adda	-	-			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.44781+07	\N	\N	dad74cab-1a37-4420-b2f3-ab60011ea64b
d2d73b9d-3ce7-4fde-b896-e1478e382207	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST120	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.44791+07	\N	\N	8ecf93a0-c279-406d-b89a-f722c7c68eec
6956b39e-3b8b-4a82-9ed3-461653cfb77c	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN200	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.448031+07	\N	\N	e16518aa-68bf-4af0-bc36-13a806779f50
dbfb3343-51be-445e-b4ef-1b0a4e42aac4	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST121	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.448129+07	\N	\N	9f0b8762-f8a5-4753-a2d4-e10a0f1ea55d
340c1264-4b1e-4daf-bb27-27d83d9b835a	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST122	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.448234+07	\N	\N	5377b3cb-5ab8-4b1d-97cb-c10ca34ed628
bc79de64-df74-4860-8ff4-4eefac4ff285	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST123	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.448369+07	\N	\N	c8edd765-3511-4b3b-b9f3-dcc1274f02f5
a1e4e78b-f5f1-4c06-94ff-d4c084d2b93c	98098a02-109c-4757-8711-518fb8dd7021	AP136	King		period 4-5 lexus , 6-8 tam 	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.451523+07	\N	\N	49e4537c-9146-4426-a849-0eb0e068ab02
840de347-5988-4777-a46a-64dd95cd871b	98098a02-109c-4757-8711-518fb8dd7021	AP137	King		5-6 Feb PA // king non smooking 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.45162+07	\N	\N	4d3422c2-0eff-466c-b9d8-4d5ed49bbef6
67116897-6828-47d5-8511-4c5987eac327	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST164	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.451714+07	\N	\N	202d3a08-504d-4070-b9c9-5768b5733e78
d8563518-8dae-41d9-9811-8eac85f3f568	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN163	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.451829+07	\N	\N	b48d44b1-b9af-41e4-b2e5-13dbd69cec99
580a2da1-058c-46cb-af19-86a2ac8acb70	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST124	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.451926+07	\N	\N	4eb9f625-f64a-4352-b32c-77c31cc1e62f
67d7456b-d78e-4f84-b38b-f222c70cf432	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN164	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.452026+07	\N	\N	f91eb3a0-b12b-4b97-938f-3cc15580398e
607e6d50-727e-4269-a354-ebaa867ae851	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN165	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.452127+07	\N	\N	7549e0ec-cae7-49c0-8168-bce21349ec2a
0513bed1-4870-4937-b07f-006cc3445809	98098a02-109c-4757-8711-518fb8dd7021	AP139	King		5-6 Feb PA// late check out tgl 08 Feb 2024 di pulul 16.00	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.452986+07	\N	\N	7afaf3e1-d0d9-48b9-a262-4b12c1a4b939
a8a9c01b-b2d1-4318-8f03-21230e7ebda3	98098a02-109c-4757-8711-518fb8dd7021	AP140	King		5-6 Feb PA	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.453093+07	\N	\N	55754c96-6d51-4648-8a5d-11f4dfe42ede
fb232144-15f6-4597-a287-26c2735eeffd	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST156	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.453189+07	\N	\N	129dc639-6153-42ee-96b1-0e079ef4c4a8
2c956281-8a2d-4fac-8443-5d3398ae5373	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST125	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.453286+07	\N	\N	7979fd16-84ea-4870-b764-5d84a9098db9
34267e15-0604-4940-8650-1301e9990a7c	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST126	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.453434+07	\N	\N	71644bbc-c1a1-4f2f-b573-b578ed1d828d
54dfaa79-0906-4ba6-93cb-76591a141d13	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST127	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.453562+07	\N	\N	cdf2c28c-3e15-4f54-89df-7c0a74e5b672
a9d2dfbe-c6bc-4bf8-8722-f8fcc006dd09	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST146	Twin			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.454334+07	\N	\N	cae0e5c9-60a4-458b-b4f7-5d589fa98d07
37f1c096-5caf-42f8-8a0a-70808df04526	98098a02-109c-4757-8711-518fb8dd7021	AP066	King		5-6 Feb Stay Hotel Lain 	1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.454547+07	\N	\N	cd2085e6-5444-40c3-a7ab-1abe0271caf9
dd15b2e0-7b92-472e-a3e4-759f52979975	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST130	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.454644+07	\N	\N	dfe17170-0f83-4a99-80d1-dedcb401e435
d82da641-2fe0-49c1-b566-e83379a44406	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST007	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.454735+07	\N	\N	fa3de1d1-b743-4752-b382-81ea83731df7
7e29af77-1626-451b-96cc-f7ab99116924	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN075	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.454832+07	\N	\N	f49d5837-00b9-463b-9b49-d53c368d8a79
b1daebb4-af44-4920-8fe9-bd37a3c97740	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST077	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.455238+07	\N	\N	b8b0315c-4b7a-4294-a5d7-f9ea912f3847
bc6cef8b-53bc-4b77-b099-5b3d18b116d8	98098a02-109c-4757-8711-518fb8dd7021	AP040	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.455412+07	\N	\N	e0cd5957-da2c-49f3-b261-d2426dd21b62
955871d1-01bf-4ee5-aab2-a34c81223aef	98098a02-109c-4757-8711-518fb8dd7021	AP004	King		3-5 Feb Cover by Lexus // ganti kawashima 	1970-01-06T12:54:20.000+07:00	1970-01-06T12:55:10.000+07:00	2024-12-21 17:12:07.455506+07	\N	\N	0b9000b5-52b4-4ad2-a460-848d8974571a
0607ba6c-d4bd-47b5-91ee-2708935c3d32	7a17a1c3-2424-4eb8-a1b9-125f7b68f030	CN161	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.455612+07	\N	\N	aee7480d-ab57-465d-b71a-33f8d6fbf692
5a594ae3-288a-4543-9925-264e004bcff5	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST116	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.455739+07	\N	\N	056b11df-7618-4eab-b06f-cd2eaf1b0c4e
e8cb9278-af75-453c-a9c3-7a7212f42086	98098a02-109c-4757-8711-518fb8dd7021	AP138	King		5-6 Feb PA // king non smooking 	1970-01-06T12:54:30.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.455832+07	\N	\N	96f83b69-262e-41ac-9f30-9c06d4e6e7df
ca65e6aa-7ecc-44b1-bc6a-09f6660e278a	5c7a5b55-987a-48e7-aabd-5e099693a0ba	ST137	King			1970-01-06T12:54:40.000+07:00	1970-01-06T12:55:00.000+07:00	2024-12-21 17:12:07.455945+07	\N	\N	d1e651ae-109a-43ab-8da7-111d1ce59a65
\.


--
-- Data for Name: tbl_user_additional_info; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tbl_user_additional_info (id, lang, secretary_name, secretary_mail, secretary_phone, arrival_flight, est_arrival_date, est_arrival_time, departure_flight, est_departure_date, est_departure_time, user_id, created_at, deleted_at, updated_at, transport) FROM stdin;
35bb3c26-821f-429c-8683-0fa6b516b5f1	ING	Hilda	hvaleria@asuransiastra.com	081221809462	GA422	2024-02-06 00:00:00	13:00-16:00	GA401	2024-02-08 00:00:00	07:00-08:00	b466504a-7d22-418c-8c22-1e2e1c32a0b0	2024-12-21 17:12:07.837338+07	\N	\N	\N
4a43f92c-9219-4956-86f7-6379a1e1c15d	ING	Jessica	jpricillia@asuransiastra.com	081299379381	GA422	2024-02-06 00:00:00	13:00-16:00	GA401	2024-02-08 00:00:00	07:00-08:00	f300621d-afc6-4778-957e-9f058794967a	2024-12-21 17:12:07.841694+07	\N	\N	\N
0416607b-33d5-4f7a-8fb5-30bbe133b89f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0b3adcce-30a0-4076-a99b-3067356b8209	2024-12-21 17:12:07.841825+07	\N	\N	\N
e8a3923a-d661-4233-904f-c74ad23b6406	ING	Maria Ratri	maria.ratri@acc.co.id	081288376029	\N	\N	\N	\N	\N	\N	666b13e9-5e56-4d9d-9d6b-4f78b3c102d2	2024-12-21 17:12:07.842039+07	\N	\N	\N
6d385ee4-7410-4e4d-959d-23e83ce7e87e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b6b909b4-922e-4807-829d-5f90ad70e42e	2024-12-21 17:12:07.842252+07	\N	\N	\N
ea7f35ad-8aad-4980-a5f5-9c2250fbc3fe	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a12a3814-9e92-41c5-9b8b-e2b8e205ade8	2024-12-21 17:12:07.842422+07	\N	\N	\N
9f2e7384-63fb-41de-8d56-10c29a385bc6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ec647a2c-c146-45d3-bc27-1d69d3cdff4b	2024-12-21 17:12:07.842566+07	\N	\N	\N
950bc873-e142-4698-9782-7acf1ad23344	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	393dffd2-c335-410e-84ce-09da43ea6ec9	2024-12-21 17:12:07.842745+07	\N	\N	\N
62356c21-d1de-4080-8557-7539898fc0a1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a59dfcdb-5ee7-4a4c-8a86-cd5aca42c743	2024-12-21 17:12:07.842865+07	\N	\N	\N
28994da5-6464-4bb5-816a-b3c903c237ed	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	71d0724f-2504-4bbe-84ff-1489a981483d	2024-12-21 17:12:07.842983+07	\N	\N	\N
d43898b8-4559-46b7-a94e-596b04040bc8	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e6dad860-4751-4b68-a9ca-7425edaec2c3	2024-12-21 17:12:07.843144+07	\N	\N	\N
9a3b1a0e-1918-41d2-9c7e-635ec8313682	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1618abf5-0ffc-442e-b865-b28530016691	2024-12-21 17:12:07.843283+07	\N	\N	\N
0c320491-d6fc-4c33-893d-07bdb5f1c4e0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	485bd3b9-2c7e-422d-a9cc-3172b03bc575	2024-12-21 17:12:07.843482+07	\N	\N	\N
519f112a-c369-49e6-9ad5-58b0601d0e30	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4586cd85-f715-433b-a7e9-ac1f126ab9fe	2024-12-21 17:12:07.843674+07	\N	\N	\N
1689da30-bad0-42b9-a85d-97b67e0b3ded	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f11f413e-8fd1-4d96-934f-0850ae3609f5	2024-12-21 17:12:07.843783+07	\N	\N	\N
c4939bdd-5e35-482d-b8f5-10197739830c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	85742fe0-e54a-4796-a95a-36dd5122a3e6	2024-12-21 17:12:07.843883+07	\N	\N	\N
f308f151-4db3-4188-95f0-722607c9ac50	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	be043970-4d47-468d-b4bc-36f375f5e543	2024-12-21 17:12:07.843995+07	\N	\N	\N
aca73beb-7725-48e1-ae76-3ac646491e84	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8ebb618f-bd47-465c-9717-58e23a9c75dc	2024-12-21 17:12:07.844112+07	\N	\N	\N
bfbc3ff0-1676-47d8-ab8b-830eaf277954	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	59345df5-9eff-488f-bb44-925736f68541	2024-12-21 17:12:07.844242+07	\N	\N	\N
acec7814-0696-4f85-b91f-b3ae815cf2f2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9799256c-8909-4d9b-9849-b8fa3016e5f8	2024-12-21 17:12:07.844356+07	\N	\N	\N
d539ddd3-40e2-4a98-ab2a-ad0777bdf171	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	eb57c055-c3d3-4ad2-aa01-4dd5f80d0a43	2024-12-21 17:12:07.844463+07	\N	\N	\N
bd530db4-3745-4813-a463-d8cd7d84c0a6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3fd4a7da-de7e-45bd-85cc-233d1583a48f	2024-12-21 17:12:07.844567+07	\N	\N	\N
968dc7cb-92ff-44cf-bc40-d226fe38ce75	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b7877849-991e-44a7-9418-e5307459f186	2024-12-21 17:12:07.844692+07	\N	\N	\N
1fc4d88d-83c4-46f8-860c-8af326c5bfc4	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	21b397a4-a092-409d-9339-6070bd7af4e6	2024-12-21 17:12:07.844787+07	\N	\N	\N
605156ff-9c0f-4181-a862-995d8134934b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	584a980a-fee2-4025-af3c-d6c01e264269	2024-12-21 17:12:07.844886+07	\N	\N	\N
1f14dc2d-d4a3-4555-93e4-e823d241cc16	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	68caa5b3-e661-43cb-8ff6-b650d98a87ec	2024-12-21 17:12:07.844979+07	\N	\N	\N
4e930bc4-87c5-464b-8b21-0bd77b48375f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	414a170b-ab8c-4241-8c68-b222600e6a13	2024-12-21 17:12:07.845082+07	\N	\N	\N
37a0fa2f-00d3-4958-aabe-8076c28e4a6b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	31f8e938-2df7-4cda-8080-6b9916581f24	2024-12-21 17:12:07.845183+07	\N	\N	\N
5af15805-d98f-44a0-a174-cc47e2464106	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e25a1a29-2f1a-4995-9f09-776e18e5ac80	2024-12-21 17:12:07.845285+07	\N	\N	\N
80533e5e-5377-4cf8-bf14-8951cc94075b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	33d5a834-9007-460a-9df6-28ebcbb7e297	2024-12-21 17:12:07.845386+07	\N	\N	\N
a69ebbbf-5eb6-43f3-befa-a409cfae5ecc	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1706c0ca-42e0-4ed1-a043-e760b4a133be	2024-12-21 17:12:07.845492+07	\N	\N	\N
eecd4bf8-726f-4bfe-bcb6-927ea7f01338	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	982b3e8c-7cca-4305-97af-c34f273d2457	2024-12-21 17:12:07.845591+07	\N	\N	\N
83f288f6-bf04-48da-8ee0-af3807a54860	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	34826e93-4318-482b-8536-3d3e9100b2d1	2024-12-21 17:12:07.845687+07	\N	\N	\N
74ed227d-c3ba-4fda-83ad-c7a74c6053ea	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5853dc7c-2301-401b-9c43-0ee0bdf80ede	2024-12-21 17:12:07.845792+07	\N	\N	\N
2ef15d6a-2ef0-4c98-8f1e-faf37e79036d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	fc50efd2-40e5-4a04-b612-77ec43354740	2024-12-21 17:12:07.845892+07	\N	\N	\N
7d09f748-4b24-4c72-b7b5-bf13d7b64bcc	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	7705ed0e-20b5-450d-9144-104744235057	2024-12-21 17:12:07.845988+07	\N	\N	\N
f238cadd-5d14-4b13-8f0b-988004a7f33d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	c51acebc-2e9e-443c-a954-c37f7e887204	2024-12-21 17:12:07.846086+07	\N	\N	\N
7f836907-2cac-48f7-90e8-e2ec2725de54	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	05c729de-b818-4471-884a-a14b1af883fa	2024-12-21 17:12:07.847953+07	\N	\N	\N
314b9379-ec38-430b-af90-a04bd81e9f0b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	fd06e9af-11d0-4e02-a7e1-2afa3abf8f03	2024-12-21 17:12:07.848146+07	\N	\N	\N
387c4aa8-4e01-446e-b626-87fe9d8f3b19	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1ba8f945-67c1-4d92-b2e9-4a62455b1afa	2024-12-21 17:12:07.848301+07	\N	\N	\N
0ce83c73-ce67-4efd-a6a0-5952be9bb7ef	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d7f02235-f1f3-4724-abcd-e089629360e0	2024-12-21 17:12:07.848439+07	\N	\N	\N
2e964fa8-f4bf-43ab-8e5d-cb75b8f6c3ca	ING	Cecilia Susy	stcecilia@toyota.astra.co.id	081511800075	\N	\N	\N	\N	\N	\N	7f02af92-257a-4b90-a21e-7875862aed43	2024-12-21 17:12:07.848553+07	\N	\N	\N
a956e822-c6e8-45e1-8aea-2c9dc1328298	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	c255d00a-e629-439a-94c4-9b55ba5c4029	2024-12-21 17:12:07.848698+07	\N	\N	\N
392ca480-3b0d-4930-92d1-41967837d7a7	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	778b2435-bd0f-4445-8af1-090d5173091e	2024-12-21 17:12:07.848815+07	\N	\N	\N
7272d5b6-98ff-4dae-a4ea-94ecb0fec3ea	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d4e2b161-543d-46ff-98b4-a170ce8ff845	2024-12-21 17:12:07.848923+07	\N	\N	\N
3980727d-6a85-4272-a1d2-1a42751e1fb1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8a7d9657-9203-4beb-950b-571b79370ff9	2024-12-21 17:12:07.849051+07	\N	\N	\N
3f6ce45c-c37c-43c4-84a4-4f01d6ee86af	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b86aae2e-cfd0-47cd-b664-ad173d5300f4	2024-12-21 17:12:07.849162+07	\N	\N	\N
e6cba1e7-7d67-4e97-b549-c5b696c9c428	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	afba6712-e289-4611-ad05-788621f78abe	2024-12-21 17:12:07.849273+07	\N	\N	\N
bf8cfe2b-6b2b-4ab6-baf1-8d9c6ec81c09	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d82b6183-5ea9-4826-bcbb-55ecb9e6892c	2024-12-21 17:12:07.849386+07	\N	\N	\N
31bb4284-adb2-4aaf-8465-284aca36565e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	fd1daba1-3824-4bdb-8756-dd340ba19d9f	2024-12-21 17:12:07.849481+07	\N	\N	\N
38d4a722-7060-4079-af4e-be472135a77d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e13f80ff-36a4-4adc-82ba-db1f27963c74	2024-12-21 17:12:07.8496+07	\N	\N	\N
10cbb839-fa00-4289-ac15-35b2616c93df	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	06939832-daf0-4de2-a066-d3078bbc63d9	2024-12-21 17:12:07.849747+07	\N	\N	\N
376ea996-5313-4222-9208-e0e563f120a3	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	62cf7c05-bcb2-4ba5-b4fd-03a63e04477c	2024-12-21 17:12:07.849875+07	\N	\N	\N
ce160996-9be8-4643-a3a9-384e31eb6820	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	efdc8002-a74a-45b6-a90b-fd55718613c3	2024-12-21 17:12:07.850197+07	\N	\N	\N
9c0407fe-5413-4ced-a7a0-d6169f48869c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ce7192af-7caa-4d90-8571-2881f25ff3fa	2024-12-21 17:12:07.850382+07	\N	\N	\N
8b481944-3a22-4749-985c-8d562ebb3d3f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9e02a7cf-ea57-417c-9a3a-8080862eb6a6	2024-12-21 17:12:07.850509+07	\N	\N	\N
32b4a05c-c49f-4c9d-8482-49b2fe531b3d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4cda38aa-4525-4567-b9e7-ea394f9162ac	2024-12-21 17:12:07.85061+07	\N	\N	\N
06210db6-9d67-4158-bf9e-baed788effe1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f9b03b7e-b143-4772-a06f-6efb1680dae4	2024-12-21 17:12:07.851051+07	\N	\N	\N
f583e0d4-a7af-4a94-82d1-5028d8ed894e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d87516d1-e26a-48fe-92b3-53fd1767dfed	2024-12-21 17:12:07.851157+07	\N	\N	\N
6469148f-eec1-4700-8a7f-f25cddb27af7	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0d6dbb48-d7e1-4f64-8447-15677afbdb8a	2024-12-21 17:12:07.851265+07	\N	\N	\N
43d25444-cd3d-4e98-99b4-cea5bc130a0f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e0607e1b-4622-4727-b911-46a2b3682582	2024-12-21 17:12:07.851682+07	\N	\N	\N
d3140698-fa6e-46f3-a67d-aea452ac61f1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ea4b71bb-fede-4ee4-a768-2afaa469ec7d	2024-12-21 17:12:07.851852+07	\N	\N	\N
6f660e1f-1adc-47f6-b5e5-5ab85fe37008	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	dbb26a6f-1c38-40b1-ab98-2d968793fb9a	2024-12-21 17:12:07.851954+07	\N	\N	\N
938d9df8-7eaf-4ba8-a916-2e2267c4d929	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	55736704-b9e9-4156-9293-f22ebaf66f6e	2024-12-21 17:12:07.852056+07	\N	\N	\N
188d6ae7-0bb8-487c-ac2f-65a642a3c2d9	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5843967e-9974-4398-a1f4-787e6b5f3ab7	2024-12-21 17:12:07.852169+07	\N	\N	\N
10c4bc93-341c-40f2-9457-c9365303653e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ad80d0ee-397a-4a80-b9b3-ce5327dece25	2024-12-21 17:12:07.852262+07	\N	\N	\N
6816d9f1-5d66-40fa-9b46-371dea4f4a1c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4e678832-51c5-4114-ba53-e89ce3f13fc8	2024-12-21 17:12:07.852358+07	\N	\N	\N
0b2c9556-015b-447f-a165-2e10e8e1a427	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5c8f2f34-6473-4159-8ca4-c007a991daa4	2024-12-21 17:12:07.852449+07	\N	\N	\N
0600878c-6587-4060-918d-f80a3c4a9d46	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	6b8045e4-41d8-4a02-b875-647d538fb63a	2024-12-21 17:12:07.852548+07	\N	\N	\N
0de74f24-3bf5-481c-8943-52a5e048fa9d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	6d336f79-95da-464a-8600-09f3a1976251	2024-12-21 17:12:07.852653+07	\N	\N	\N
812f780b-e8be-4a3b-bc4c-8f957120246c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	58573af7-8d17-408f-a6c4-22d88755c636	2024-12-21 17:12:07.852762+07	\N	\N	\N
7b9f9a23-7931-4e7e-9eee-da2f6c856204	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1f57d8c7-0580-4f5e-a25f-37c03dd43dff	2024-12-21 17:12:07.853015+07	\N	\N	\N
b97e9a41-0b89-4acc-a7a7-d92aff8c3c00	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f74ec5ce-e359-4717-8720-72c0594feb4d	2024-12-21 17:12:07.853129+07	\N	\N	\N
c0dda71e-6a94-45e5-9ece-752133c9f54a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ac3d4325-caf6-48c8-bf23-86d7604cbfe4	2024-12-21 17:12:07.853243+07	\N	\N	\N
067e062a-67ca-4cea-bf6e-c7871d6f9c90	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	54a4cb91-9e3c-43bf-b0d7-a903a7cbfd3c	2024-12-21 17:12:07.85334+07	\N	\N	\N
0e735f5b-3cf9-4765-a7db-fc96cb63cefb	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	2fbfa1a8-530d-435d-8684-5f734ddc0e62	2024-12-21 17:12:07.853438+07	\N	\N	\N
a1657b41-5268-421e-9bfe-bb55bcf7f8de	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	af149144-65b9-4ee4-8087-e54cfaa30511	2024-12-21 17:12:07.853537+07	\N	\N	\N
c70e7c6b-958f-4394-8979-4e272580afa2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	548df156-d516-4faf-b0bd-1d42afaa7701	2024-12-21 17:12:07.853636+07	\N	\N	\N
2ea46477-f3d1-47c7-93e3-8e6775eed593	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	519ccdce-6650-4b24-8b4d-1f35f037c9d3	2024-12-21 17:12:07.85374+07	\N	\N	\N
2868d82c-4615-4e7d-a289-e181f1c2d38f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5554ac6b-5006-4487-a6f7-d1f5ddae5446	2024-12-21 17:12:07.85385+07	\N	\N	\N
8541cb9e-d193-4696-ba07-46aad632ff74	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ab46c52b-1a3b-445a-8003-ceeb2c5b7770	2024-12-21 17:12:07.853961+07	\N	\N	\N
6f1c325a-6a31-44e5-a7d0-d0485e7f8be6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	108b8a60-3693-4130-b927-833490556c5e	2024-12-21 17:12:07.854081+07	\N	\N	\N
4f3b2526-5c8e-44a4-869f-ed25a482dd10	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	879270d6-724a-4ce9-a72a-7aae43146ad3	2024-12-21 17:12:07.854189+07	\N	\N	\N
50303798-c701-445a-a389-713949eecbb8	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8747d4ce-acba-48dd-8499-70fca8b6cec2	2024-12-21 17:12:07.854299+07	\N	\N	\N
6da1e3ef-a05c-4c48-a6b3-6dd7924b92c2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	cdb6b6a7-53b9-46b6-b9e3-7df0c793a2cb	2024-12-21 17:12:07.854396+07	\N	\N	\N
c4984e84-c88c-4545-bad4-5ad847fe5943	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	58ee4aac-6a79-4dc3-8ca6-30cf1f18c44c	2024-12-21 17:12:07.854496+07	\N	\N	\N
f8dffdf0-5382-4114-b394-5554055db0ed	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	866f31f5-9e39-475d-ab3f-e665f51ca0cb	2024-12-21 17:12:07.854608+07	\N	\N	\N
36d24287-938b-4ea5-bc7d-36cd976d3419	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a4a52f39-0ad1-4a22-9f6f-e184c9b1f971	2024-12-21 17:12:07.854711+07	\N	\N	\N
50740315-f37c-4ec4-a071-ae9cc2c20eb8	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	2ea25d7b-95ef-4e73-b300-44ae37cae6ad	2024-12-21 17:12:07.854821+07	\N	\N	\N
86115f86-0a5b-4897-9453-47c43e634a4c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f5e99e3b-2b42-4fd9-966f-69873920e095	2024-12-21 17:12:07.854928+07	\N	\N	\N
ca5cb3bf-e0f2-47e7-af75-54713f7fe768	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	07bb69ce-0b5b-4145-adf9-525175e84523	2024-12-21 17:12:07.85687+07	\N	\N	\N
5c9392f6-fcc2-4b63-a896-9ec70ab3442f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	70202e72-3e48-47c3-aa7c-b7333f2dd75d	2024-12-21 17:12:07.857067+07	\N	\N	\N
62ec13ea-d7fc-403f-8230-acfd5aa25a8d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	10b7c451-4dc3-40e2-abaf-9289f79a832f	2024-12-21 17:12:07.857322+07	\N	\N	\N
4fadd075-a761-4984-89cf-49e46650ef34	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	7715980f-8946-4a42-a72f-a63691aa616a	2024-12-21 17:12:07.85747+07	\N	\N	\N
a7f58026-eb47-46f8-b0d5-272b3b928acb	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d0a0414a-7535-47a7-892b-78cc726c2dd3	2024-12-21 17:12:07.857661+07	\N	\N	\N
ec74e97f-d3d8-4496-8464-126785e0c265	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9b7429ce-b8d4-451f-9f0a-8a750c584aad	2024-12-21 17:12:07.857859+07	\N	\N	\N
bcb16479-3844-4347-a8d9-ea5e70e33ac7	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	831494cc-166c-4b12-9204-aae046a3e4e5	2024-12-21 17:12:07.858095+07	\N	\N	\N
f5efdfb5-7375-4498-af19-32db3bb03d79	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9d1b1f17-005d-410e-8aba-7fdd2227e7c8	2024-12-21 17:12:07.85831+07	\N	\N	\N
87b8d873-df8d-463f-b719-844af8747052	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ba9b36a2-6f43-429a-b6f5-befb691cdcdb	2024-12-21 17:12:07.858485+07	\N	\N	\N
f3369633-6009-4896-9135-6308e2050d2d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	86b3373a-91db-483f-b91e-50fbcb4760e0	2024-12-21 17:12:07.858898+07	\N	\N	\N
8e501de6-b4b6-4325-be55-ff14cf6358c0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	337e9bb7-8232-45b2-b23e-4b6bbb8b5fd2	2024-12-21 17:12:07.859392+07	\N	\N	\N
d84eb4a7-4125-4eba-a2d3-c72a6a9ba6d7	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	131760dc-3f47-4600-ba7b-62ea1a7d8b3b	2024-12-21 17:12:07.859608+07	\N	\N	\N
f3fa7d41-f0b0-46a3-9486-ad4c64728679	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	99ff9938-8c9a-439c-bd96-807c2c66afe2	2024-12-21 17:12:07.859916+07	\N	\N	\N
107a031d-f0a5-40a3-ba38-1d29c3e5ba65	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	67053edc-8806-4985-a91c-73c4b6438f15	2024-12-21 17:12:07.860462+07	\N	\N	\N
10042578-fd60-417f-9125-610528ba04c8	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	aa25889b-5255-4d3b-bce2-33fa51313f71	2024-12-21 17:12:07.860636+07	\N	\N	\N
987ce3fc-df40-4a63-bf7f-dd7cf91e0b5e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1368c497-bf1d-4d9d-a25d-93a80efaef37	2024-12-21 17:12:07.860925+07	\N	\N	\N
aa645613-5610-4f67-a732-2477688b5570	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e6fce606-84dc-4c62-a525-58d8739e3a01	2024-12-21 17:12:07.861051+07	\N	\N	\N
aca61955-16c3-4663-aba5-1d0c3191ef52	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	217fc1fd-03e2-459c-9503-cfaa19aa6e94	2024-12-21 17:12:07.861476+07	\N	\N	\N
c254aa44-1489-43d2-9aa9-a5861f361dff	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	420d1671-67d9-4d7d-9bd7-c9fdda9fc8ee	2024-12-21 17:12:07.86167+07	\N	\N	\N
100f6c5a-b824-437f-8054-507440797e29	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	77a6de05-aa8e-480a-b085-046b2b8c71c6	2024-12-21 17:12:07.861831+07	\N	\N	\N
0c9252e6-c6d7-403c-b26d-a2989d361c68	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f4401169-b2b8-40d9-94a9-213889ab8151	2024-12-21 17:12:07.862013+07	\N	\N	\N
55918fda-94bc-4636-ae2f-65faf5fb44c3	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f69f3234-3130-44f0-bf4e-8e1cfb707fcc	2024-12-21 17:12:07.862189+07	\N	\N	\N
3b52a5dd-827f-49a2-b369-890d7b4fe29c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b8873a7f-45b4-49da-9d66-e19479b8fa34	2024-12-21 17:12:07.862315+07	\N	\N	\N
13725866-1b6f-4cc2-a567-7bc2c9d1e089	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	c87d380e-3b63-482b-aae5-0cd494ed7577	2024-12-21 17:12:07.862433+07	\N	\N	\N
f644ccbb-2215-46bf-a495-fca8b9b20f57	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	800edef0-a710-4b43-8ba9-658a7adfd4ce	2024-12-21 17:12:07.862536+07	\N	\N	\N
6bc22087-e304-46e1-a1a9-d96d96d94ce1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	463dde59-6866-48bc-97c1-33929084422c	2024-12-21 17:12:07.862734+07	\N	\N	\N
58b707f0-f881-4629-8cb7-7ca5e557f195	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	af19b61e-431b-4012-806c-c92918035f0b	2024-12-21 17:12:07.862873+07	\N	\N	\N
0c8f6e55-4fbe-4505-ad9f-24b529f67e6e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	613698eb-fc77-432b-ae04-608480dfe0fc	2024-12-21 17:12:07.86332+07	\N	\N	\N
fd16f061-bd99-4c9a-b9a4-da596a82300a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5f38a6d8-5d7b-4235-b2de-2d7499269242	2024-12-21 17:12:07.86359+07	\N	\N	\N
6ddc891c-4f6d-4b3d-aeb8-0dcb2f970973	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d63ffb64-8fe8-47d4-8d10-658c939ca99e	2024-12-21 17:12:07.863711+07	\N	\N	\N
cb26e007-2345-47c0-8a1f-7ef22b10477c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	660d2523-d656-4c2f-8831-18e0f728b8eb	2024-12-21 17:12:07.863832+07	\N	\N	\N
cd3e60aa-07e5-4942-8b11-009580494e02	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8c0919d9-a9f4-443f-afea-fe230385491f	2024-12-21 17:12:07.863926+07	\N	\N	\N
66065821-4189-4a9d-9a7e-83a0c2c6f53b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a663b272-16d7-4f0e-9c00-def78abd3963	2024-12-21 17:12:07.86406+07	\N	\N	\N
cf533b5f-2340-4572-86d5-99e13fe4f815	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	cc5c92f6-4812-4f43-ba98-8982f803e7fe	2024-12-21 17:12:07.864168+07	\N	\N	\N
93e2f3c3-fda9-4f2e-b3be-8502ffaebe1d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9ec53ff7-8ff5-492e-aa2c-4800427da04f	2024-12-21 17:12:07.864273+07	\N	\N	\N
8787f9b1-c5c7-4306-bd52-940f118fc759	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	72811851-428f-4889-82fc-396f3214dc73	2024-12-21 17:12:07.864418+07	\N	\N	\N
b358a1ef-739b-4350-bc07-5b6749c8bd04	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	26bdab60-e6da-4c29-8bdb-966eee89bb44	2024-12-21 17:12:07.864528+07	\N	\N	\N
2b5996f2-ad6e-4883-a742-09317a79a6dd	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8499f935-f6b8-48a9-9db7-65fab8d784b0	2024-12-21 17:12:07.864639+07	\N	\N	\N
cfb7eaa4-820e-44c0-8058-6cd671f96510	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d730be94-c3a3-4583-9ee6-ac1ef25255a5	2024-12-21 17:12:07.864744+07	\N	\N	\N
0c27c5ee-b5cc-4e9f-9de8-56705a05e7e5	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a1307b08-aa85-4035-beaf-382b69477212	2024-12-21 17:12:07.864879+07	\N	\N	\N
80830f62-b43e-4bd3-98f2-ac069362c2bb	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	835c1bdf-abe0-4755-a2b3-0867d7d6e48f	2024-12-21 17:12:07.865029+07	\N	\N	\N
2839db0e-e51e-4261-97d0-a7eefd2a9dfa	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	bd5f1dff-cc1f-4a22-add4-1c9099a798dc	2024-12-21 17:12:07.865157+07	\N	\N	\N
6a5573bd-4d32-4011-8938-5be57291680a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	67b79a10-7fed-4876-9440-8cd684440f4e	2024-12-21 17:12:07.865271+07	\N	\N	\N
29f88829-7142-4ee8-abcd-524b3cf06229	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	909ec230-b4e6-40e4-915e-f082ef02e17a	2024-12-21 17:12:07.86539+07	\N	\N	\N
f04fc5a0-5d9f-4259-8158-1dc05c48ae76	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d2e563f6-063e-45c6-8d79-c7cf32aa69b9	2024-12-21 17:12:07.865524+07	\N	\N	\N
3ffbfaa6-7cb3-4566-9b50-769b3807bb39	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8de8affa-5a45-4283-b8f4-de27727a637b	2024-12-21 17:12:07.865645+07	\N	\N	\N
bb1d012a-13a1-4984-bc0c-5c1368b31b25	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0a040b05-9f9c-4d98-8727-8d9952a72a46	2024-12-21 17:12:07.865927+07	\N	\N	\N
adc4f92f-93c1-49f5-8ac0-986c48eaf4aa	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	c15dcc35-9435-457c-8cd3-9b4ba295b729	2024-12-21 17:12:07.866044+07	\N	\N	\N
37cb5892-cc9b-427c-8994-ddb65726dd1b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	58af108c-c33c-4abf-a4e7-36f10420663f	2024-12-21 17:12:07.866171+07	\N	\N	\N
14fdeaea-fca3-44f1-b629-6359d3ad728e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	c451325d-d936-403e-8c55-1fe643351115	2024-12-21 17:12:07.866277+07	\N	\N	\N
96b0533f-1bed-4054-a881-15b229046a21	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	96a06f66-2e7d-4559-8892-7928a7b1c2ef	2024-12-21 17:12:07.866379+07	\N	\N	\N
bb0d3a15-d7fa-481e-830e-464d505d0686	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f861e942-7bfc-4aae-8b18-cc1e5e27d0cb	2024-12-21 17:12:07.866496+07	\N	\N	\N
2b5c07a8-8add-4e92-a50e-51e4695163ea	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b164440f-c0e2-4713-89a3-d8ed8d7d64b9	2024-12-21 17:12:07.866611+07	\N	\N	\N
327acb22-c6e2-47ce-9bfc-da7e074524e7	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	aded4bc4-1b7e-45d3-a563-9bd300a56e08	2024-12-21 17:12:07.866725+07	\N	\N	\N
554e3819-06f7-47d9-b2ed-d14d2bba9e60	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	7347f994-55d6-4e95-946d-0c0a12bbd6d4	2024-12-21 17:12:07.866839+07	\N	\N	\N
abcece46-c144-4107-9b4d-39ab8589f121	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	31721632-0451-4c04-8889-f72946790106	2024-12-21 17:12:07.866953+07	\N	\N	\N
2c4f5f8f-451c-4188-8e00-ebd03bcc0db8	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	703ff971-72fa-4229-a1d0-4d0e9df6686e	2024-12-21 17:12:07.867071+07	\N	\N	\N
5fc7504c-4091-45d7-abec-661bb8abb19c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	6f7ad412-e37b-4aff-91e6-5e2c621b14f4	2024-12-21 17:12:07.867184+07	\N	\N	\N
704ab0db-606b-488b-a017-fa58c57c350d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f99be674-ea80-4a92-9738-c576f178484f	2024-12-21 17:12:07.867296+07	\N	\N	\N
f69baa39-5f85-4313-9dc0-6f1491bf40b6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	783d3839-1a53-4a87-9135-2614479467f9	2024-12-21 17:12:07.867408+07	\N	\N	\N
3696f767-4cde-495e-87f6-6cd1cc75a8e4	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	79cab934-bb33-4f86-9cac-d36177e89f3d	2024-12-21 17:12:07.867518+07	\N	\N	\N
642240e2-ff1b-4674-b11e-0a54fcbbe4bb	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	eeb7605d-530c-4194-a3fc-f11ae91e1a6f	2024-12-21 17:12:07.867643+07	\N	\N	\N
72b298e7-41c3-4107-9aaa-b7852dd34b75	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	70ca1463-79af-4abd-ba7e-b962367ca894	2024-12-21 17:12:07.867749+07	\N	\N	\N
12e3f94e-a7e1-434b-bf28-907ec396fe9a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	197fae06-ae1b-486d-90ac-55b2b1e0e60c	2024-12-21 17:12:07.867887+07	\N	\N	\N
c0c595d4-fddd-43de-9876-7d7c86342bf3	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a5e74f84-331e-4552-9b1d-f65695d59ebf	2024-12-21 17:12:07.868002+07	\N	\N	\N
2de82014-2e78-47e1-97cd-0b914210b80f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d3bfface-0532-411c-bbb6-abac4f0fe223	2024-12-21 17:12:07.868106+07	\N	\N	\N
81cdb587-a80b-40a9-9092-08ba051da20d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	c0006efb-774f-4a6e-a2f1-8559d2541aee	2024-12-21 17:12:07.868205+07	\N	\N	\N
e3a4372f-9b0c-4b17-900d-453e969747e7	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f13426c4-bd45-474d-ac72-702b1f6825b4	2024-12-21 17:12:07.868326+07	\N	\N	\N
1f2a9b0c-6ddf-4973-90dc-ae731821d5e6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a95f279a-8c46-485d-bab2-8292cf138cf2	2024-12-21 17:12:07.868436+07	\N	\N	\N
d00eeb3e-63c1-4351-96c9-7c89d28b8619	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	69472ebd-4c38-4210-9312-2ae9f30f01ed	2024-12-21 17:12:07.868551+07	\N	\N	\N
9c4ff253-182b-41fa-a268-1dae306da988	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	800d4a34-3929-4743-b0f4-85744fa14751	2024-12-21 17:12:07.868645+07	\N	\N	\N
a9aa4efb-9551-490f-b5d2-c293dd31b359	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e2255400-0866-4821-b8e9-1544137ee075	2024-12-21 17:12:07.868774+07	\N	\N	\N
e7f74f57-775f-4022-9cb7-d779949557de	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f1d3c651-90f9-48ba-ba5e-fe6d56bf4119	2024-12-21 17:12:07.868873+07	\N	\N	\N
31bd194b-b409-4249-bbfc-7f5b972809a7	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	925f59c8-fa89-46d2-a3a2-d8cb3cf262fe	2024-12-21 17:12:07.868994+07	\N	\N	\N
a11349ce-55ea-4572-b167-2c1913a65a8d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ff69df42-d9c0-48db-9073-06fbe75161c3	2024-12-21 17:12:07.869119+07	\N	\N	\N
6ca1e8ff-5ec9-4e16-95a5-f694fc91952e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8e27f78e-6241-4bc5-9818-3f9ee9142bfa	2024-12-21 17:12:07.869235+07	\N	\N	\N
62df5989-c748-453d-91bb-556850a46247	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	2d8c8ac0-f8cb-4a73-9700-0e733f3c19b5	2024-12-21 17:12:07.869346+07	\N	\N	\N
d87fad36-b35b-46b1-99ac-39a00a08b9e6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	947555f5-cd5e-42dc-a5b8-b7c8c4a8ec87	2024-12-21 17:12:07.869451+07	\N	\N	\N
58b444a3-f312-478a-a8a3-d89d911e5de9	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	38e20e4b-a48a-49cd-a4f1-9028b9562862	2024-12-21 17:12:07.869585+07	\N	\N	\N
84a758b2-f6ed-4604-a062-04bf34f9ac21	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	806faef2-c110-405a-8b72-8842304688fb	2024-12-21 17:12:07.869696+07	\N	\N	\N
48d89c55-24a8-4e92-8492-f07a084aaab4	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	cf3e0fea-d2be-4140-8a77-0153f657b0c0	2024-12-21 17:12:07.869807+07	\N	\N	\N
e01a63bf-3f76-4be2-9ed5-02e23b9f4a0e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	018db8d7-c79d-4365-a4b6-5dcc9ce5f5f1	2024-12-21 17:12:07.869941+07	\N	\N	\N
6d4ec6fd-4c19-433b-ad5a-2738c59b7ee7	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0adb89c7-4e74-458b-8cd7-380521198dd2	2024-12-21 17:12:07.870058+07	\N	\N	\N
af667a4c-e8fe-44b0-89e6-6c1b293a10b2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9962de4c-a591-427c-a3b8-43875284d42b	2024-12-21 17:12:07.87018+07	\N	\N	\N
3a0a9435-5833-4868-9c0f-1e9dce9783b3	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	24bc3121-c79b-4446-857b-4304a60d945a	2024-12-21 17:12:07.870289+07	\N	\N	\N
4ad76497-2925-4f89-a64b-149fd19233ef	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	7da1b712-1c33-4862-8d0a-77cb7c8c5596	2024-12-21 17:12:07.870395+07	\N	\N	\N
568700f0-06ce-424b-a8b0-fcccd9a09f2d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	18d9a033-e57e-4a28-89b7-0fd6b850400b	2024-12-21 17:12:07.870522+07	\N	\N	\N
48c81d03-610b-44fd-a881-306e3b7aa51a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	c4d78394-89af-4803-814f-aa8f0721fe1c	2024-12-21 17:12:07.870635+07	\N	\N	\N
e8409e7d-0310-4057-a497-c3aecb2d7086	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	89b9db08-d855-4ffd-85c3-0a248eca5427	2024-12-21 17:12:07.870751+07	\N	\N	\N
33b277f4-19e3-4426-8be9-3b5791e07431	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	bc61db78-d71a-438e-b7dc-6874536ae1fc	2024-12-21 17:12:07.87087+07	\N	\N	\N
e77dd4e1-d397-4cef-a660-c2fd6e6d41fe	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9265c72a-3ffe-40a0-8b7b-fcd352799848	2024-12-21 17:12:07.870973+07	\N	\N	\N
0dca7480-d5af-4fd6-ad5c-87411ca03969	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	045f915e-a043-49d1-bad4-c90fd286f968	2024-12-21 17:12:07.871107+07	\N	\N	\N
4eccac09-392d-4967-ad98-a16bbbbea790	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b82f166d-5894-4adc-92d1-9469dfd8b368	2024-12-21 17:12:07.871215+07	\N	\N	\N
58b4e713-6498-4829-abe6-1e88efdf9cd7	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3aefa75c-5bc9-4c5f-8a70-b525e2f0a28a	2024-12-21 17:12:07.871321+07	\N	\N	\N
18cf545a-f164-4b10-8df1-e628e052a051	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	581cd408-1136-476c-83c1-b63b7ac84712	2024-12-21 17:12:07.871443+07	\N	\N	\N
a12efabb-d3b9-453a-9695-499b60a4be59	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	13c02130-9d3f-4983-82da-b180cc7a7314	2024-12-21 17:12:07.871558+07	\N	\N	\N
980b7286-eea5-4082-80bf-1bdbca8f40b1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8f1b5686-0f98-439a-af9d-30b1d9ea26ac	2024-12-21 17:12:07.871656+07	\N	\N	\N
2ff13ca9-64da-4c03-978c-617ab8b5b03c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3d1aa447-6ded-4968-836f-3fd7a8274703	2024-12-21 17:12:07.87179+07	\N	\N	\N
45f85204-9b6d-488e-ab7a-c3beca24651b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	39d09429-7eb0-4c59-a30f-587976806bf9	2024-12-21 17:12:07.871914+07	\N	\N	\N
4f7b00de-5fe7-46cf-8cb0-757525173f6f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	08ce28f2-572c-4909-a45f-f52471f917a2	2024-12-21 17:12:07.872014+07	\N	\N	\N
ad24eb04-5fea-4918-8d20-244294659402	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	911afb92-2328-4cde-bb16-559fe92eaa42	2024-12-21 17:12:07.872112+07	\N	\N	\N
f7855a1f-ac36-4554-84e4-0eecd0ab5907	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	2814a73a-6a9f-4023-8c0c-3e01ba8f6366	2024-12-21 17:12:07.872221+07	\N	\N	\N
1542cb24-39ce-43ce-b2a0-72401198f9f4	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	72561617-b717-4f8a-bebd-9a75ac102bea	2024-12-21 17:12:07.87231+07	\N	\N	\N
950993c9-ea1a-49c6-a977-cee3c2731fc0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	09942cdc-f8b0-40da-afa1-2435e96c68fd	2024-12-21 17:12:07.87241+07	\N	\N	\N
96031d11-c9fc-42b7-ad69-91e27690985d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b32bc2ef-b169-4b3c-977d-25eb5586989d	2024-12-21 17:12:07.872521+07	\N	\N	\N
aab7d43b-43ce-4e46-8348-e310ac75e37f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	88a3c497-a4f6-4c1d-a093-a60ba2833cf1	2024-12-21 17:12:07.872615+07	\N	\N	\N
f3de48ad-782b-4f61-93a4-6a25dc69b5d3	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	67f24ff1-1f90-4e57-a488-93ff007bdf86	2024-12-21 17:12:07.872712+07	\N	\N	\N
3a8c934a-879a-4acf-9d7f-99cb7716ed96	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	05109d36-3d9f-45bc-abc4-050f45c9179b	2024-12-21 17:12:07.872822+07	\N	\N	\N
2ebae49b-c968-4470-a3a4-0259e6fdacaa	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	fc1f542a-3879-494c-bad2-bb47417885d7	2024-12-21 17:12:07.872941+07	\N	\N	\N
435f0a6d-5d87-4fc4-a6a3-ea64743a0845	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	36c4c823-e772-4ce0-8890-4a928f6d880d	2024-12-21 17:12:07.873054+07	\N	\N	\N
495a90ac-d8b9-44dd-a901-9e4af08b1d0f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	bac7a7ae-3d72-428d-ad0c-d50adff3aa89	2024-12-21 17:12:07.873156+07	\N	\N	\N
c1ee04d6-e049-4510-b071-24a4ffe5769b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3d1f6d49-d79c-461d-9929-ca5f03c31c40	2024-12-21 17:12:07.873285+07	\N	\N	\N
2ad51b0b-05b3-48b2-8a63-9a8e4c34c09f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	7d448fc6-5c86-461e-a4e3-246ee3b389b3	2024-12-21 17:12:07.873392+07	\N	\N	\N
04e39d41-6b2a-4ffd-ae1a-06df9ee6274d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	6ae90b5d-d8b3-4744-8d1c-f899a335bb54	2024-12-21 17:12:07.873491+07	\N	\N	\N
26514452-3f49-444e-bea0-dee37f5b46be	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	53b18008-d189-4d61-b039-90d26f722b89	2024-12-21 17:12:07.873618+07	\N	\N	\N
e785d350-4bce-44e8-9325-353d9d656f4a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	530ba45b-5df2-4237-9605-26727c960d60	2024-12-21 17:12:07.873719+07	\N	\N	\N
24a693bf-f4fa-4b38-806e-030260dd5f1c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	548d176e-8c00-4b6e-8c8a-7cb11f572128	2024-12-21 17:12:07.873856+07	\N	\N	\N
6d4f2d84-82de-494c-a821-80b013e818a7	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	73a79a14-d154-4c12-baef-c2045ba90a28	2024-12-21 17:12:07.87398+07	\N	\N	\N
225d3b9c-5b56-4c0c-a862-6a752d0068ae	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ea2fcfeb-81f9-4149-a3b1-3afca3e5bac2	2024-12-21 17:12:07.874125+07	\N	\N	\N
ff32e28d-34c5-4009-94c2-c2f55de94b75	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	6de6c0a9-8f3e-4202-ae97-3148595d3343	2024-12-21 17:12:07.874248+07	\N	\N	\N
bb50c5a1-860d-429c-8621-d602ea66cfa2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	35e9f156-ff1e-4497-899f-e73ed215bba0	2024-12-21 17:12:07.87442+07	\N	\N	\N
647ad5d1-e212-4dfa-bed2-63c3da967969	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5ca933c1-3a5a-488a-b2ed-d24588b2f921	2024-12-21 17:12:07.874769+07	\N	\N	\N
d35c57ec-d7f9-4a1e-81e1-86f0e2bd1a1f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e9ff86b3-0c34-4c44-a478-bdb1ae575d3d	2024-12-21 17:12:07.874877+07	\N	\N	\N
8b45530a-151a-4072-bcb0-ac36528f4374	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	26a63664-7d16-4a0b-b25f-d151bdd31de8	2024-12-21 17:12:07.874998+07	\N	\N	\N
e5de9d12-45b5-4bd1-b315-0b3a83a0ea6c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ca3498a9-8888-4bbe-8b65-93106be1bae2	2024-12-21 17:12:07.875114+07	\N	\N	\N
03d9e1b7-2f4a-4959-936b-877864e8744d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	98ca2067-b050-4fd1-83a9-498745e1af4f	2024-12-21 17:12:07.87523+07	\N	\N	\N
a3dcf252-6524-45ca-bc59-21a426f920aa	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	fc072379-ddba-433a-9eb2-7935c8de4b71	2024-12-21 17:12:07.875342+07	\N	\N	\N
c03ac442-0eda-43ce-b26f-e6416cb82b8c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	313b12ce-dcc2-43a1-84f7-acad0b42e4fe	2024-12-21 17:12:07.875552+07	\N	\N	\N
89091aff-1a09-4dc6-884d-9128e6860176	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	31f25a98-6b7e-4f8d-b3e9-e5029f27fbe5	2024-12-21 17:12:07.875661+07	\N	\N	\N
b8ea7b17-3174-4bb0-a588-c42585fffaee	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	63569433-fe0f-4868-abbf-ccd404376e24	2024-12-21 17:12:07.875773+07	\N	\N	\N
40ad7e08-d250-4a22-88c5-9a0efd23feab	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	780b0cdf-5a02-4f91-9469-be26605c48d8	2024-12-21 17:12:07.875901+07	\N	\N	\N
75bca0c7-8586-4c7d-ac31-54d2bbfc09c1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	606354f5-4ff1-48e8-80e7-ffd2adbf59e8	2024-12-21 17:12:07.876015+07	\N	\N	\N
1d077f61-7416-44e7-846e-2ea8f016a860	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8c67f822-1128-40bb-a379-ddbefff32746	2024-12-21 17:12:07.87613+07	\N	\N	\N
811ded0c-3782-4db3-bef1-8a647bf3456a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	176312f8-4567-4022-98f3-c568ec7f9a3b	2024-12-21 17:12:07.876248+07	\N	\N	\N
ea68a3e5-9b31-4756-9b3a-3caa5e4738ae	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	55d30791-e884-4a3b-a221-88e53acf634a	2024-12-21 17:12:07.876346+07	\N	\N	\N
c6c41e2d-8095-4dd3-814f-e27d4d5a0c9e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1f846662-3142-4823-920c-b734e588df51	2024-12-21 17:12:07.876465+07	\N	\N	\N
1bbc942a-cbf6-41df-8613-3fb02a0b61d2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	28806d23-8ae5-4cc6-96fe-b55d5376a4d3	2024-12-21 17:12:07.87658+07	\N	\N	\N
b9fb2c24-875c-4bf5-8df0-cbe4b59b4bae	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5b33aaeb-60c3-42f4-929c-8fd7f93ee6b1	2024-12-21 17:12:07.8767+07	\N	\N	\N
72ae3aed-4e3d-445d-99a9-2303fbec8bf8	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	80d76812-6840-4125-9c16-4da989ad2619	2024-12-21 17:12:07.876803+07	\N	\N	\N
3f96cf78-cd25-4926-bb4c-bdc72eb87ba3	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9c866dc8-5000-4806-9408-b8ebbfee0337	2024-12-21 17:12:07.876905+07	\N	\N	\N
5204a515-531c-4981-ae4a-a436f96b1305	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5887647e-433b-470c-9741-c65f600ad4f2	2024-12-21 17:12:07.87702+07	\N	\N	\N
2ca807f6-472d-44b2-850c-9fdeb5179000	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3eb57d68-4e60-443f-964c-bd4ed6baa91a	2024-12-21 17:12:07.885294+07	\N	\N	\N
21b72307-1c2c-41a6-a6f5-dda67bce7ee4	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d6e8ac8d-ee61-4c06-b604-b3c072c4a551	2024-12-21 17:12:07.885434+07	\N	\N	\N
6582ddc8-949f-4b2c-8202-efea9403f935	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	02aaa2e3-b34c-4bea-bb1d-92ede19af89a	2024-12-21 17:12:07.885569+07	\N	\N	\N
887e9757-15af-401d-9c3f-da13187bd251	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	65b7db3b-1676-4a55-ac5c-cd98d7858855	2024-12-21 17:12:07.886476+07	\N	\N	\N
e943e32c-604c-4bce-80d7-1e30e5fb3317	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b7b22f34-fe9e-488f-9662-f77732f6fd5c	2024-12-21 17:12:07.886669+07	\N	\N	\N
9c2366d4-bf45-43cd-9488-0a60ea0565de	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	488cffad-7965-44d8-837e-0c049ee6990b	2024-12-21 17:12:07.888865+07	\N	\N	\N
8932abb7-5809-42d6-abd4-21919b1f8820	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0c9154a7-7340-444a-b041-60381303df2b	2024-12-21 17:12:07.889008+07	\N	\N	\N
d7a2844c-a163-4bb2-9592-88a05e80f39e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	960b7ee0-3011-4fdb-bef1-22b67c9d375b	2024-12-21 17:12:07.889114+07	\N	\N	\N
32a0a617-1edd-48f4-8695-9db15a7f0935	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	44eda56e-cbe4-4686-9d6d-cc0714e2e4a0	2024-12-21 17:12:07.889423+07	\N	\N	\N
104d4dd2-534c-4ece-9f19-80820ff399b5	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	fd116498-4e40-49e9-9440-87b012a2b2fe	2024-12-21 17:12:07.889545+07	\N	\N	\N
533efbed-7341-46e2-bf6f-9ed7f51b994a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9d85de46-ed40-47d6-9427-2343d8143062	2024-12-21 17:12:07.889664+07	\N	\N	\N
c139268a-95ca-4bdb-bcde-9b74501a85df	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f365215e-e315-43d0-8ceb-80edb9140ed5	2024-12-21 17:12:07.889793+07	\N	\N	\N
ccfe9dcc-8c7f-447c-89ad-7c03195f9805	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e6db1c4d-24e1-4c10-86c2-801d9b91d59d	2024-12-21 17:12:07.88991+07	\N	\N	\N
8cd4ce81-b50d-4bcc-b0cf-dd0ad55cf103	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0d049ba9-81d6-4b42-9104-727b72df3ef1	2024-12-21 17:12:07.890035+07	\N	\N	\N
991063ab-ddb4-494b-a1d1-0c31967c0d15	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8d07574a-4d5c-4d75-b9da-9f72b9287b38	2024-12-21 17:12:07.890157+07	\N	\N	\N
a901dea1-0f46-46c3-91af-e64ece29d0d3	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9d2d0a76-0ec7-4d7b-b9a4-3097d2f4b421	2024-12-21 17:12:07.890261+07	\N	\N	\N
dd1e4f14-7874-4ce0-ad00-6c23811f10fc	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	6960c333-d9a1-4e19-b97d-ca00ab9688b6	2024-12-21 17:12:07.89038+07	\N	\N	\N
1d96d29b-8754-41fa-af1b-b1aba2ea9981	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b2555a21-4636-4b29-a2a3-2f0b5110213b	2024-12-21 17:12:07.890482+07	\N	\N	\N
ca6d06ca-dd44-42b6-b539-d6454295d423	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	174f7d40-74f2-4e0c-a565-fd48744c54e3	2024-12-21 17:12:07.890597+07	\N	\N	\N
be6fb4e2-e462-4144-bc58-8d371d7e677a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	23b1183f-7d00-4811-b56e-e144cbbbad3d	2024-12-21 17:12:07.890727+07	\N	\N	\N
9520c0dc-ad5f-4779-ac8b-d2b366be10dc	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5eec81ea-b8a3-4d54-bf4b-e3561ef6994d	2024-12-21 17:12:07.891041+07	\N	\N	\N
70af9c11-46cd-4655-95a9-8be2d7141489	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	525ab856-800b-4369-b317-b73212d0a47e	2024-12-21 17:12:07.891164+07	\N	\N	\N
3fda4271-a3f8-4c72-af0d-2eaed302f727	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	69bfe254-e71c-402b-acf4-7a9595849c0d	2024-12-21 17:12:07.891277+07	\N	\N	\N
7519141c-6ebe-4db2-a5af-2bc4ae0f3404	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	eabc95e6-fdcf-4242-8419-c2c97d031b3a	2024-12-21 17:12:07.891406+07	\N	\N	\N
2e890125-751f-45a8-98d9-5368bed788f2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	180ee4b2-126e-48df-a7d7-db494b9d6234	2024-12-21 17:12:07.891518+07	\N	\N	\N
8c9d4e99-05cc-4ad3-bbeb-bc7917aac1f8	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	02937244-f38f-4d72-a38a-3fbf43dc319d	2024-12-21 17:12:07.891632+07	\N	\N	\N
02e3f6fd-0988-4b35-afab-73f6c765f369	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	020a24f3-d22a-4f86-97d5-2f27d2ab9f40	2024-12-21 17:12:07.891758+07	\N	\N	\N
4fbdd423-e663-4884-8116-4aa7e0daf6a2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4b00a150-afc9-4293-97fe-e5a15d1c4c1a	2024-12-21 17:12:07.891882+07	\N	\N	\N
f2ed7606-37d0-47e3-a35d-2cc4336cd76c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	fa965191-ecba-4bc4-931a-c6536bfdfc09	2024-12-21 17:12:07.891997+07	\N	\N	\N
dabcb4bb-7e02-4011-8c03-7def2375380e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	859b315e-dab4-444b-921c-899065014ed8	2024-12-21 17:12:07.892116+07	\N	\N	\N
ebada72f-c2fb-418f-9c72-3a9ed830d194	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1eb733a5-74fc-4bbf-9bb5-d35e8cd73d7f	2024-12-21 17:12:07.89222+07	\N	\N	\N
d7a419c8-9af5-4e7c-b800-5e84a7527a3f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8c1b2108-bf18-441b-a8cc-b84d284819bb	2024-12-21 17:12:07.892323+07	\N	\N	\N
58280903-fa8c-44d6-9f9d-0eef16582d1a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3714b797-b44f-444c-a2fc-bc75e8284d76	2024-12-21 17:12:07.892436+07	\N	\N	\N
955930dd-e723-4181-a332-cdd652e7b7ed	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	2977a095-c071-4ce0-a080-d4c1244fd7b0	2024-12-21 17:12:07.892543+07	\N	\N	\N
ce66be79-95cb-4099-ad8c-2ee1a52856c1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	fea4a21f-dd4e-4dcb-ba8a-1394ea0d9790	2024-12-21 17:12:07.892681+07	\N	\N	\N
e47c279a-0280-4365-a8f7-10da32e53d11	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9ac7cbfd-db39-4c36-bb4d-76d0016ed6ab	2024-12-21 17:12:07.892786+07	\N	\N	\N
c24d108f-caec-4e63-bc21-a21d13124451	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8dec41be-1d21-474f-b16d-8d3e200f15b5	2024-12-21 17:12:07.892909+07	\N	\N	\N
c6c3b3c7-9293-4b6b-a6fb-976be7fab18e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5d3f9e21-fff3-4041-9b08-c0a1941d8b20	2024-12-21 17:12:07.893021+07	\N	\N	\N
f76e7d1f-92d5-4b3b-a0d9-d084ca5f97f7	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a9fb9d65-b155-4e93-9e73-c9d5dd68894f	2024-12-21 17:12:07.89313+07	\N	\N	\N
e90c451c-c030-42e5-a100-1a6eda65cbc2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ee90a5b1-9fc3-4937-ac0c-f9b4e8e8ea66	2024-12-21 17:12:07.89323+07	\N	\N	\N
2903c3e4-42a1-4006-88ee-76bc4168bb03	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8df7d8ee-b6ec-42be-b896-6c2f3057ad71	2024-12-21 17:12:07.893351+07	\N	\N	\N
cc6b22b1-0adf-4b85-9f66-f8c55445fd01	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	928307c1-dc68-4748-9884-362956bc18c3	2024-12-21 17:12:07.893477+07	\N	\N	\N
6e9d0ddb-bf38-488d-a74c-80a0c1184d86	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d963d58d-9c4c-438a-8215-d5b234073f78	2024-12-21 17:12:07.893591+07	\N	\N	\N
5ec533aa-55e6-48fd-a369-96d728a165ad	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ff37fda3-7abb-4f20-8089-279e2b5f3b2b	2024-12-21 17:12:07.893696+07	\N	\N	\N
37e7a150-4aaa-4e5f-a333-13005ab99465	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ed26f54e-a1eb-4cd4-8c28-2478aba96367	2024-12-21 17:12:07.893801+07	\N	\N	\N
47bb02b0-b455-4124-bc55-c3b639a8c559	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9e5f3557-bd96-4131-9806-290bc1930129	2024-12-21 17:12:07.893906+07	\N	\N	\N
65c984c9-5adb-4150-8837-8dc89399f19c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f9433ddd-2120-4803-803c-dc1f5092fe01	2024-12-21 17:12:07.894029+07	\N	\N	\N
07ebb9de-8df4-4c3c-99b9-94c9e38c8685	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	64e1afbb-ec62-4d66-877a-5e72337a6fe7	2024-12-21 17:12:07.894134+07	\N	\N	\N
c3a137e4-00bd-49c0-aa63-4199eb98926b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	53fdb2df-5578-41d9-84fa-d3299bf8a4d9	2024-12-21 17:12:07.894234+07	\N	\N	\N
2bba015e-4616-4919-b478-98b423b94c31	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	87dfacb5-b22d-4a61-80bb-4212f65ca8e6	2024-12-21 17:12:07.894344+07	\N	\N	\N
d7941d62-85f6-4db9-915a-d4a9a6adce70	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	577a7b74-9248-475d-ad3a-7604b0d6ca0d	2024-12-21 17:12:07.894468+07	\N	\N	\N
90cd6481-e29f-44fb-87d5-d691533174e4	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	68954d45-a9ab-4909-af07-0f169e0d5c76	2024-12-21 17:12:07.894573+07	\N	\N	\N
1105520c-19e1-45db-9238-4d93f3319a3f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0b14dba3-1b2f-47d3-860a-e61edee4a39f	2024-12-21 17:12:07.894692+07	\N	\N	\N
4b7f76c5-d877-4e3e-9aa2-60bd9dcc00f0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4798e95b-706e-47ef-97f3-5698c009f5cc	2024-12-21 17:12:07.894801+07	\N	\N	\N
437945d0-f4bf-470e-9e61-1178f8b064ae	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b772a8e6-9dce-4715-9767-aa3ff6bdb29e	2024-12-21 17:12:07.894912+07	\N	\N	\N
2bd99f0c-444f-4d21-bca2-4cba0ebe8677	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	95045a9a-0a34-4c94-823e-f0b464cc1be5	2024-12-21 17:12:07.895026+07	\N	\N	\N
5e203f9f-30e3-478b-9f07-2984bcb1e453	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	6a96022d-60ba-4740-8883-aa0803b06de1	2024-12-21 17:12:07.895663+07	\N	\N	\N
006f6c55-defa-49b9-a517-3f34af7c6ba6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	6e874ca2-d33b-4f1f-a93e-365fab0fdff7	2024-12-21 17:12:07.895808+07	\N	\N	\N
fc0c7ef7-0eef-45ed-9e5b-2b0c8ce7be79	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f3b49be1-1c8f-41cc-b2d9-f7bce39ee4ac	2024-12-21 17:12:07.895946+07	\N	\N	\N
714c9130-4091-4b69-b5b0-feeceb9b60bf	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	10f0ed5b-1892-43f3-a7de-f24f4ab44ad9	2024-12-21 17:12:07.896083+07	\N	\N	\N
daac5859-15a1-4de1-9c5a-843ab4e6a5f0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8051383f-0f38-4134-b326-50698965d526	2024-12-21 17:12:07.89623+07	\N	\N	\N
7a598084-dc14-4d90-a174-7c3d7758f498	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	7e72fa83-347c-4352-968b-f2635119b053	2024-12-21 17:12:07.897774+07	\N	\N	\N
2c2c670d-0e56-42e3-bc95-9ff4cdb21df0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d1ad7718-c093-4258-b519-d7acfd70618e	2024-12-21 17:12:07.897919+07	\N	\N	\N
ff8ac965-800d-4eb7-9771-efd9667b81b3	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	34bae304-acb4-4744-aee9-3316c8259bd9	2024-12-21 17:12:07.89806+07	\N	\N	\N
b8fb686b-ca5b-4575-abd8-91c8d2f36b2e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	fee00bd8-e1a6-4560-b989-cb3ac83a9164	2024-12-21 17:12:07.898382+07	\N	\N	\N
41fcb88b-5c63-4485-afeb-7c16ac7c6e20	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	88e96f3d-00d3-48c5-96af-d7811947f2d9	2024-12-21 17:12:07.898511+07	\N	\N	\N
20b8d7e3-2281-4e2c-9383-c902ca46c0d7	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	35e05df7-c064-4d32-a766-a67cd628e1b6	2024-12-21 17:12:07.898739+07	\N	\N	\N
45fd4d10-ef18-4966-976f-f471f32b11fc	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	072e9a17-66e4-4594-99f0-98ba78af57f0	2024-12-21 17:12:07.898875+07	\N	\N	\N
60f4a7b0-fcc9-43ef-80b3-f11fbc2c1efe	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3a06db40-075b-4e97-b775-36f273631d88	2024-12-21 17:12:07.898981+07	\N	\N	\N
977a93f2-1a9b-4df8-abfe-d5a6a130af14	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	dc19756c-edc7-401a-b6d3-0c9a2a7ed636	2024-12-21 17:12:07.899094+07	\N	\N	\N
d0ea32ed-68b3-498a-a6cd-dc477a639c61	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a78a0bd6-0e3d-4e81-814a-c13b682a4638	2024-12-21 17:12:07.89924+07	\N	\N	\N
f588a03b-3abc-44bf-a733-0441ab4cb2d0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	37af0331-c67d-4f25-91ee-2883d0bcd515	2024-12-21 17:12:07.89937+07	\N	\N	\N
0fd1e070-4d76-4c18-9626-a31aa3121ba8	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	69b951cf-303b-44d0-9d1f-93449eaae4c4	2024-12-21 17:12:07.899491+07	\N	\N	\N
5d7283b4-6541-41ff-8187-29eb2a87ef09	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	133715d8-d692-4cc6-a620-ba06cb5bcea7	2024-12-21 17:12:07.89963+07	\N	\N	\N
1d406053-47ab-4f85-ba67-81b64eec746e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	889dd096-8ca4-4883-ae83-f16d75aed268	2024-12-21 17:12:07.899762+07	\N	\N	\N
f614b05b-debf-408d-8c87-2e58f8446e91	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	67e93bf8-31bb-4c3f-a525-db3466bc29ab	2024-12-21 17:12:07.899897+07	\N	\N	\N
32ae37d1-ab29-474a-b930-9aa0359df041	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d0f13a3f-217e-415d-b8de-c3795a46e09d	2024-12-21 17:12:07.900037+07	\N	\N	\N
6e6583c9-e533-4881-bde5-288bf8f6c7e5	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1196ebad-1bf3-4228-8ba8-a7f7ba816449	2024-12-21 17:12:07.900169+07	\N	\N	\N
4edbc0a4-a19e-4db1-8990-f36aa77d4c1c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	cbd3235a-4d3c-49a5-96e1-030e65182ce0	2024-12-21 17:12:07.900302+07	\N	\N	\N
a45ec98b-8e31-445b-b3e2-25a93b4c4df3	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	c87960cc-901f-4c28-a23d-122e334bd81c	2024-12-21 17:12:07.900431+07	\N	\N	\N
1d6fc8e8-91fc-46fd-9703-b448bf6e54fa	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ee5b0722-ff75-4558-be8f-0461de4f2c03	2024-12-21 17:12:07.901054+07	\N	\N	\N
dab1bcca-bfd9-4b14-b106-0f3954981c64	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8e3fda25-0269-43d2-ac61-0a6a015bad6c	2024-12-21 17:12:07.901215+07	\N	\N	\N
679af024-b195-4b8a-86b9-cd4f97764ac6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e9bb6252-6ba1-4ba9-bd0c-ff3866b315dd	2024-12-21 17:12:07.90134+07	\N	\N	\N
29522f2c-c351-40bc-ace0-63cd49e4effa	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b02b8fc7-6884-48e0-9d27-004f525bf74f	2024-12-21 17:12:07.901446+07	\N	\N	\N
9193f75c-142c-49ac-9c91-683a9c8ac836	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	95d27ece-4c08-454e-ae64-60e66fb59a6b	2024-12-21 17:12:07.901658+07	\N	\N	\N
d3688375-d1bf-424b-bac7-78ee50ac20c6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4ed428e9-8c5c-4e91-a827-8ffa0730af1a	2024-12-21 17:12:07.901776+07	\N	\N	\N
9f3af377-53e6-498e-9aca-a139812ee799	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3d4da6b1-c4e9-42a2-92b8-6bd8cca5b1d0	2024-12-21 17:12:07.913001+07	\N	\N	\N
1c06f345-3af5-41f0-a2b0-d162fbf5146a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1815a7fd-ddba-4a87-ac4e-d2734aece824	2024-12-21 17:12:07.913153+07	\N	\N	\N
f5ace668-53da-4381-9d01-6c803122df47	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5bc3405b-aeda-4c10-a008-2f6d5a48165f	2024-12-21 17:12:07.913297+07	\N	\N	\N
5b99b3e2-08bd-4a16-8794-f8388afdf043	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d4d19083-3057-481f-82d6-be0dd436e43e	2024-12-21 17:12:07.913436+07	\N	\N	\N
276e9ddd-a025-42d7-8109-106756f7c513	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	52fcb6d4-459e-4127-ac0c-be7c06bda4b3	2024-12-21 17:12:07.913619+07	\N	\N	\N
aaead8d8-c5d5-4d68-9677-b4926ce75853	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1a6dcfb5-a7fd-4a26-88e1-bc52880e3bbb	2024-12-21 17:12:07.913727+07	\N	\N	\N
a2aa87bc-2a1a-489c-ac47-bf46f4dc2e12	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	271d9a4b-e728-45cf-a006-488829c12fae	2024-12-21 17:12:07.913868+07	\N	\N	\N
d5e38c35-8c78-42e5-9f72-932c32405978	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	fe2c5b1d-ccb4-4aa4-bf5b-fc1e2f58b56d	2024-12-21 17:12:07.914004+07	\N	\N	\N
6d03e077-8f0f-4812-a9f2-2af030032b08	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	053fb71f-f669-40d3-b126-ac9fa643ccb9	2024-12-21 17:12:07.914116+07	\N	\N	\N
aae230fe-7ce7-440c-842d-d1e8b9e620b9	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	7f1f4f99-d0b0-47bd-bb51-e533b5543ccf	2024-12-21 17:12:07.914272+07	\N	\N	\N
58333886-0456-4b77-8c7b-4dbd455ae703	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d3ee99cb-6127-4985-9b59-439253b33b15	2024-12-21 17:12:07.914386+07	\N	\N	\N
3aa8212b-811e-4cfe-8e8a-b50fe7a226ff	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b5fccc0e-f359-4270-8a0a-dbf6fc529494	2024-12-21 17:12:07.914551+07	\N	\N	\N
e07ded9d-a51a-48ca-ba85-94d5221881ed	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	284cba3a-d590-4a76-8b34-92d120ef1099	2024-12-21 17:12:07.914689+07	\N	\N	\N
00e829d6-8337-42c6-bf7a-9a7721ab2ae7	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d3603134-c713-4857-998a-b59565dc13a7	2024-12-21 17:12:07.914824+07	\N	\N	\N
d3773160-780f-4a3e-9acf-d7097203000a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	bb41bc05-8a91-4b85-9448-3743cc9270f6	2024-12-21 17:12:07.914962+07	\N	\N	\N
529e46f6-539a-4c66-b17c-0d7907129b66	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9107e1f4-bf68-45fb-9bff-581efe427fc2	2024-12-21 17:12:07.915074+07	\N	\N	\N
b824bf53-9fec-416d-8758-ecf42859a372	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	17f78e35-7cd3-422f-9d8b-d78021c5ee9e	2024-12-21 17:12:07.915242+07	\N	\N	\N
4d93ba25-5af1-4eef-8971-33fe4522b9a1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	abdfab6e-0a58-4d81-be6e-77c6c3e767eb	2024-12-21 17:12:07.91549+07	\N	\N	\N
f94a8aa1-06c3-4805-9004-e0e895214173	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	77cfb179-e45c-4eff-8f9b-96331b6c81c6	2024-12-21 17:12:07.917597+07	\N	\N	\N
3ddeba45-f4a5-42fb-9810-767cc051aa00	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f581a638-aeaf-4ac6-90d4-6636b94142ff	2024-12-21 17:12:07.917721+07	\N	\N	\N
e28bc10e-3bc3-4a57-b570-ef83af5b1239	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5d317cbf-9d7f-4cc0-bf20-05283d05ffc8	2024-12-21 17:12:07.917871+07	\N	\N	\N
8e2ed258-35c7-42dd-b045-3100365d499d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	922b0f8e-c342-4174-8999-e89159d06951	2024-12-21 17:12:07.918013+07	\N	\N	\N
b1f0934f-df4b-402f-8b01-699cc919d50b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9b507d29-e40d-476a-886b-97d427e8ce14	2024-12-21 17:12:07.91825+07	\N	\N	\N
a050b54b-63de-43bd-8a8b-122735cc1b12	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ced39891-4850-4b44-907c-eb53795e4ca7	2024-12-21 17:12:07.918399+07	\N	\N	\N
d09239c2-d107-4fce-a49b-1463a923b008	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	02e5137c-dc05-458d-9681-5b97a0ec6948	2024-12-21 17:12:07.918727+07	\N	\N	\N
cb48dd26-c8a0-43e2-9686-52d4b5c47179	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a44ff437-7aae-4202-b401-5c69747628b2	2024-12-21 17:12:07.919029+07	\N	\N	\N
4c3bc34e-5a03-45cc-bd22-cd406cbe4f7b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	18f05df7-ae98-4ecd-985a-6543b91f77fe	2024-12-21 17:12:07.919164+07	\N	\N	\N
9a54f507-6e6f-4c95-9ab9-fa6cf32eb019	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1e8983e4-a332-4902-96e5-b25d3c29eef0	2024-12-21 17:12:07.919308+07	\N	\N	\N
7d8fccf4-ce56-494a-a46c-46f1f1dc6096	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	716e5ff5-63a1-4791-b8e3-c3aff20f8a81	2024-12-21 17:12:07.919434+07	\N	\N	\N
35efd492-4b57-4dc3-943a-53dbcc2c1554	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ec505b60-921c-4ada-8a7c-aea107772911	2024-12-21 17:12:07.919637+07	\N	\N	\N
9736af5d-3ee5-4c7e-bf54-5391d4695456	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5be158e2-7007-4238-8f34-1176f47d4038	2024-12-21 17:12:07.919776+07	\N	\N	\N
bb935987-5da4-46ea-8973-305551bb79e1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	73fcf63d-f47a-44e5-a8be-e827c735999d	2024-12-21 17:12:07.919898+07	\N	\N	\N
5966060a-6ec9-4f92-877a-62e7c859b566	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	28d74da1-c011-48c4-9789-653d98f1f1aa	2024-12-21 17:12:07.920107+07	\N	\N	\N
10609db8-5ff7-44bf-a034-e86599199b33	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	c2751357-f391-4441-acd1-da0f075cd29e	2024-12-21 17:12:07.920239+07	\N	\N	\N
1ec25007-50e6-4ae4-a859-37d7b4bdd0fa	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	74b49cc1-6718-4abb-a3fd-dab585a29f75	2024-12-21 17:12:07.920345+07	\N	\N	\N
924d7b18-167d-4641-a707-af0a443715f4	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	70550522-4f07-4a45-9688-bfccfdba79a9	2024-12-21 17:12:07.920483+07	\N	\N	\N
4324b63a-b77a-40e6-bf76-6c4196c9fc31	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5d313b14-3bbb-43f7-ab95-5d45d187e814	2024-12-21 17:12:07.920611+07	\N	\N	\N
4faf26f2-080a-4bb9-8f93-5be2c0e37b77	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a0e0e0e3-2c6a-4b35-9aaa-d578d7eab7c2	2024-12-21 17:12:07.920771+07	\N	\N	\N
e5f5754c-1e3b-4ca1-9a50-e825f7f3114f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0dbc6952-cc9e-4484-bc14-3b929584a329	2024-12-21 17:12:07.920892+07	\N	\N	\N
e4ea1631-761b-4dbf-9e78-285bd6ee33e0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	13f7a6bd-b85a-40ea-b38b-cf1c55f6aea9	2024-12-21 17:12:07.921027+07	\N	\N	\N
1cf63635-1e80-4e22-b650-1fab4a362a9e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ca0b6d8f-b7fb-4e0f-ba2a-1c327a5b1863	2024-12-21 17:12:07.921164+07	\N	\N	\N
385c4b1d-382a-4a08-a15a-491d417f21e4	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	72ba813e-9fe2-428c-96d4-d3422cccda23	2024-12-21 17:12:07.9213+07	\N	\N	\N
be935532-7aa8-455f-9c20-860f20bb3c41	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e2ea279f-4a1c-4020-922b-db579a92461a	2024-12-21 17:12:07.921414+07	\N	\N	\N
b21d1204-f3a3-44f4-9e74-23b7d31157a2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5ffb5277-88e1-4ede-b1d4-3a15e463d419	2024-12-21 17:12:07.921569+07	\N	\N	\N
acade965-3c44-435d-9721-01ead2d9f188	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a57b64c7-d98f-4f9c-aed9-d279f1134a0c	2024-12-21 17:12:07.921701+07	\N	\N	\N
2a28fece-e522-4ea5-93e4-f3757e333719	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9da499a3-0bc5-4836-8bb7-0dc22211a8eb	2024-12-21 17:12:07.921816+07	\N	\N	\N
582ecd82-15f7-4177-ad43-804084684d30	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	993f90a1-34ae-462b-b479-912cbb9f8555	2024-12-21 17:12:07.921969+07	\N	\N	\N
cccf85e8-f633-4c9b-bb26-26cb3624e686	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1370d11e-993c-47ce-b71f-c41c4eb975e8	2024-12-21 17:12:07.922092+07	\N	\N	\N
4e4ba19e-afb8-4805-9c5a-91084630b241	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5f29dc13-ecf5-4cae-8c44-9b5494fcf795	2024-12-21 17:12:07.922217+07	\N	\N	\N
22e339a1-a36b-485a-9f1d-32af0d63a681	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	368d1b0a-4fbc-4862-97a0-efba06a0d1eb	2024-12-21 17:12:07.922357+07	\N	\N	\N
8fc4f3ad-ca3c-47ab-8555-9abacb442bea	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1dfbcd48-9859-4dc4-b70b-d78ed2047fa3	2024-12-21 17:12:07.922483+07	\N	\N	\N
b973f2bd-77ca-4a37-8d81-d86049bdc3a4	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	eb4a1c09-f794-40d7-800b-eba23ac24564	2024-12-21 17:12:07.922599+07	\N	\N	\N
890a48dc-5786-4254-9579-f2e0a66daf2b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	7613f99e-3814-44f2-b193-f2c741fb985c	2024-12-21 17:12:07.922745+07	\N	\N	\N
5def0833-3422-40c1-9d39-180b980f5877	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3aeec095-6998-4628-ae83-974e012cfbe1	2024-12-21 17:12:07.922899+07	\N	\N	\N
5eff9c52-fc1a-4f40-a501-6f06c02dbeea	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	708548a8-914d-428d-9857-44c5f18fe443	2024-12-21 17:12:07.92303+07	\N	\N	\N
fbd8391e-1a0a-4e9a-8c18-471aa46cb9f1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	938ae0ca-4e27-46b4-9fc2-e3b70cce1967	2024-12-21 17:12:07.923179+07	\N	\N	\N
4c9f3a6f-6add-4b4d-b10d-89962bc56188	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	c6adc232-6c58-48b7-a09b-de99e0fa4db3	2024-12-21 17:12:07.923286+07	\N	\N	\N
e9096c45-1dd5-4f18-a060-7b7b7ee6330c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	7385bb15-199b-4c72-b229-055dd5cdd24a	2024-12-21 17:12:07.923406+07	\N	\N	\N
f283922b-d26c-446d-8e2e-1e3a94cdda0d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b042d97f-4bce-4778-a1b6-645f3efc6e5b	2024-12-21 17:12:07.923527+07	\N	\N	\N
e0661fbc-8cec-4b4c-90af-f81bf649547d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4303c635-46d4-44e7-a047-b905429c64e6	2024-12-21 17:12:07.923639+07	\N	\N	\N
9caa32d8-7844-453b-b23c-c905a839ae2a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5796387d-e24f-4af8-81c3-3a141a768a78	2024-12-21 17:12:07.923767+07	\N	\N	\N
bc8b8803-cc2b-41c9-b869-1130ac6c6ca9	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	068c9e8e-9f2b-46c7-8b70-e517fb74f2f5	2024-12-21 17:12:07.923911+07	\N	\N	\N
f9e2b40b-4a82-4111-8cc6-17fcb00a5381	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	7b5a3061-1ca8-48ef-8ab1-2435592e68b1	2024-12-21 17:12:07.924036+07	\N	\N	\N
c928fd46-693a-4643-971b-5455a4ccc01c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	04305e38-842b-4d50-b96d-e154e43f7d7e	2024-12-21 17:12:07.924167+07	\N	\N	\N
08b3d6a2-85e8-4529-bad5-1cde454c8e80	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	45c85e06-8543-4fba-b795-b905183456d8	2024-12-21 17:12:07.924299+07	\N	\N	\N
a80e112e-7321-40ef-acd3-52c9ef5207dd	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	2288dd05-7ac7-4978-bb12-83b534319ed5	2024-12-21 17:12:07.924433+07	\N	\N	\N
e3361733-1877-4d43-b79d-38f059704918	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b1e06803-29ca-4212-8b48-6124df1ab5fe	2024-12-21 17:12:07.924561+07	\N	\N	\N
3f49cf65-0c4d-426f-ae8b-423a771d2ef3	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0c157a34-6db9-44cc-b508-b4eb407c5ffc	2024-12-21 17:12:07.926235+07	\N	\N	\N
cef54c3c-5877-426e-a3bb-bca873459d9b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e084d35d-5fee-4319-afdf-3314612e1fb2	2024-12-21 17:12:07.926482+07	\N	\N	\N
9a7ec5e0-ea8a-4097-ba67-a1ba2c26059b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	20359702-f033-45a2-87fe-8bae10587d42	2024-12-21 17:12:07.926606+07	\N	\N	\N
33891669-6a40-45e9-82f4-1da40da87b28	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1791a1f1-ffed-4004-97ed-e76b86e508c5	2024-12-21 17:12:07.926889+07	\N	\N	\N
021bd315-497f-42c0-8e08-ccdbb58e3296	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e9ce25d4-6f9f-4aff-bac9-97ab6a94d91e	2024-12-21 17:12:07.92702+07	\N	\N	\N
55657124-6f99-442f-a3a3-2fa3d212617a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1608c7c6-39f1-4285-818a-cbb0525a58cf	2024-12-21 17:12:07.927129+07	\N	\N	\N
6f875a8c-25a6-4567-9bc2-cd40ba4381e9	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ca2daeff-cc7f-42fe-88d5-e569ea4e16e9	2024-12-21 17:12:07.927272+07	\N	\N	\N
dc3a57e9-8847-4c3a-8d94-babb9d895fc0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ab5c7a38-0757-49f0-bbbf-55250fcbf1e7	2024-12-21 17:12:07.927399+07	\N	\N	\N
31e211c3-203b-4de9-a4f3-d24643f049b1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	cc59f4f6-0232-47e1-8a75-2db8f65a11d7	2024-12-21 17:12:07.92763+07	\N	\N	\N
46d92af8-449f-458b-9255-afd416abc49c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3b6efb60-a75d-4ec2-addd-6a55a7f47e59	2024-12-21 17:12:07.927777+07	\N	\N	\N
df846fb5-1ed7-42de-9b88-601e3a118e4a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	79985cf9-ea0b-4e6b-b168-229d68474b2b	2024-12-21 17:12:07.927906+07	\N	\N	\N
3f7e0cc7-6d30-48d9-90dd-9c1f67f854e2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e8ba464e-6fb4-4cb7-91cb-e68b324fac51	2024-12-21 17:12:07.928301+07	\N	\N	\N
7391eacc-06c0-41f6-b1c8-6cfe03cae1fe	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8563a343-2320-45b1-8090-7dc11b0653c9	2024-12-21 17:12:07.928453+07	\N	\N	\N
f12e223e-8789-47a1-ac9c-2458ceeddbc0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	672c3dac-d833-48be-84ec-4eee5b84f99b	2024-12-21 17:12:07.928581+07	\N	\N	\N
e4402486-f641-45c5-818b-4fe990345326	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b204494b-f454-48fd-a0f0-96b832dc64f2	2024-12-21 17:12:07.928809+07	\N	\N	\N
096ac947-bab3-42b4-9aea-dcfe07798b79	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	19612365-816b-41b9-a4a5-185b3ebc720c	2024-12-21 17:12:07.92909+07	\N	\N	\N
49d3f0a5-32f2-4efe-9b34-0e24768c8f60	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	81b97055-548d-4208-90f3-d58675f26afe	2024-12-21 17:12:07.929212+07	\N	\N	\N
8ef5380f-3a5f-4507-be26-452e58c048a8	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9d560d2e-edf6-459a-a167-437b22b7da2e	2024-12-21 17:12:07.929354+07	\N	\N	\N
29556e1e-b762-4160-b4dc-8ea5a6c77535	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	59e80076-96df-48b4-bd32-00cc6daee658	2024-12-21 17:12:07.929485+07	\N	\N	\N
23c0e6c1-5166-49cc-85c0-4d5c6795eca6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	63050aae-5c9e-4372-9ffb-20d6382bef2e	2024-12-21 17:12:07.929615+07	\N	\N	\N
4e27381f-ad32-4e52-8f7b-99573f115077	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	6bd428a8-71da-4d76-9bbe-98fb39e653c6	2024-12-21 17:12:07.929762+07	\N	\N	\N
f5b1ab80-5000-4c77-b1d9-10eb55e7daec	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9c41d589-e168-4117-b408-90c1ff350281	2024-12-21 17:12:07.929872+07	\N	\N	\N
4eded252-edee-40a1-92c3-4bc9bee1446c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	c56a6e85-c112-44e0-bd77-7f421c061867	2024-12-21 17:12:07.930645+07	\N	\N	\N
4e36d82e-9d94-4c67-8632-8df4e2642d71	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0fcb37e5-f70a-4042-95ed-dac3c4a748cb	2024-12-21 17:12:07.930786+07	\N	\N	\N
0901b801-4884-4923-b5db-a814b30955e6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	bf93fcfe-b41a-4add-a4fe-3d61a5d29f87	2024-12-21 17:12:07.930908+07	\N	\N	\N
a1eb4609-5220-4152-853f-6e42e6522ddf	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f2cc4ada-1cb6-4f26-8fab-64a879445383	2024-12-21 17:12:07.931025+07	\N	\N	\N
fc8b0d64-ddd3-4236-b75a-8dfb88c2a481	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a899f580-4b69-4a0f-a93d-1d8598fc7274	2024-12-21 17:12:07.931154+07	\N	\N	\N
60fa39fb-13e0-4a1d-92d9-2390a72c2fc5	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3bf23acd-e173-4b62-a3f5-478874cfc248	2024-12-21 17:12:07.931331+07	\N	\N	\N
2b7e9637-bd6b-4b27-99f0-59b67e44fa57	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4d747fe5-4620-4655-8a54-863f38f065d9	2024-12-21 17:12:07.931455+07	\N	\N	\N
99d64fcd-e8d0-4834-9335-e5c9d69e4951	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4d1ebdd5-b339-4fde-9885-f89fe6466c28	2024-12-21 17:12:07.931668+07	\N	\N	\N
8b58a375-4763-4ebe-844f-078c360f76f6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b4c7f635-deae-4259-991b-cacb6f00a5ad	2024-12-21 17:12:07.931868+07	\N	\N	\N
046c8a3e-ef5c-412e-b3e9-843bbac3116f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	bebcceff-1f74-4b44-a072-80ad45229c95	2024-12-21 17:12:07.931993+07	\N	\N	\N
dbb1f285-7b32-4dd0-9480-3b5762d75480	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d45286b3-6d8e-49c9-9dc7-41fc40bc9934	2024-12-21 17:12:07.932334+07	\N	\N	\N
2df6e3af-98d2-45dd-8533-dee045544a96	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	dfb9cfc4-f758-4f06-b31d-46ee58b6fa36	2024-12-21 17:12:07.93292+07	\N	\N	\N
96628d91-5fd3-4120-a72f-9c755f31e571	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d3d494df-992f-4697-b47c-74ce10ecd893	2024-12-21 17:12:07.93306+07	\N	\N	\N
e309290f-98e6-4e50-903b-184245557cf9	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	cb264c36-b4a5-45e7-b411-9a5ea066239d	2024-12-21 17:12:07.933188+07	\N	\N	\N
d38494a6-d751-4d86-b714-ca73c95efbc5	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	bf831019-185e-44cb-9cc5-0e283247e2b1	2024-12-21 17:12:07.933328+07	\N	\N	\N
6465d641-da26-454b-8622-235d55370ab0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3239adf6-549c-4659-80a8-0bbe6f4c4795	2024-12-21 17:12:07.933459+07	\N	\N	\N
e3b77349-5f82-4ad3-bc35-aec0281580ca	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	db0900fd-3d9c-4242-9a8c-8e7645ca932e	2024-12-21 17:12:07.933584+07	\N	\N	\N
16408c6f-0ddb-4b09-be85-11a8f1659bbc	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5cd75060-ec14-4704-9e7e-04722c82cc4f	2024-12-21 17:12:07.933707+07	\N	\N	\N
fb28b44b-0bd9-4632-9548-30aabd53ba62	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	794d7ff7-d31c-48ce-bc75-a71a5333dbed	2024-12-21 17:12:07.933863+07	\N	\N	\N
a304cad7-92ba-4fd5-ae62-44e82fe28b7d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d4b1f7dc-f7a0-4f21-a23a-9316f2edd497	2024-12-21 17:12:07.933988+07	\N	\N	\N
8913817c-b1f1-4081-bce4-9a069fe20958	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	6a1725d0-ceef-49b7-8023-7699bf3b86cd	2024-12-21 17:12:07.934101+07	\N	\N	\N
b1d48bc4-3b69-4616-8fd5-e44c5240d8d2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8895964c-5738-493f-8377-8ce1dba87d51	2024-12-21 17:12:07.934235+07	\N	\N	\N
de6b20c8-7a85-41ad-9a5b-86f6a6dbea4d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3de21833-23d3-4dd2-9869-e0c85995d7df	2024-12-21 17:12:07.934369+07	\N	\N	\N
27bd3c3d-a626-4e73-9732-c3f3ee577c22	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	55bdde51-edaf-41d4-8aa1-b22ef9bd7917	2024-12-21 17:12:07.935004+07	\N	\N	\N
3c66b2da-4d4f-4374-9e3c-68a71b20cdb2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	56b1e256-b421-457e-a396-37a16a0d860a	2024-12-21 17:12:07.935142+07	\N	\N	\N
82980ef0-00c9-4028-89a2-37c7a57af58a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8b2ff271-91cd-4162-a872-3daf6fe3c073	2024-12-21 17:12:07.935275+07	\N	\N	\N
0ae1e753-941f-4702-ad25-7f85e5135db1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	515e06bd-b1ce-40ca-b7f8-746028e96758	2024-12-21 17:12:07.935396+07	\N	\N	\N
be740747-da42-4cf9-a742-8ba7cfa880c9	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9e03041b-740e-4d13-847d-604277561950	2024-12-21 17:12:07.935521+07	\N	\N	\N
654ec4de-fc49-4131-a5bc-a8420b8d3bc6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	24167da6-9185-4f60-b5e0-35dddd419c80	2024-12-21 17:12:07.935661+07	\N	\N	\N
c2cc00d8-6dd8-4429-b813-4a5cdf9276e1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5055cbcb-6dce-4c12-aec4-ddd2043c8099	2024-12-21 17:12:07.935788+07	\N	\N	\N
6171ef89-ef26-4e15-a70c-b899194a1908	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	036fd870-cbf3-4f0f-b631-ad4f15024eca	2024-12-21 17:12:07.935923+07	\N	\N	\N
82a3d95d-9609-4f8e-89ce-60b70b768c07	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	71173a1b-1e69-4db4-bab1-1005c90b8ea8	2024-12-21 17:12:07.936048+07	\N	\N	\N
a8945a3f-b888-410d-aabb-c83aaab46662	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	7e1865a0-f514-4a35-94ca-a596f349dcd1	2024-12-21 17:12:07.936177+07	\N	\N	\N
a26f5aef-1d18-4c7b-ba5d-5e827750e84a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	2671ec7f-b980-40f3-be1e-0f1677ac778e	2024-12-21 17:12:07.9363+07	\N	\N	\N
92d75436-fdb8-443e-ac9d-5252ce0ca9fe	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b4378b28-e234-4227-bb06-4864e0f6481d	2024-12-21 17:12:07.936424+07	\N	\N	\N
85843824-3b1d-481a-b7df-81e32ab23722	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8476b592-a8b5-4728-ab47-feab07f89bb7	2024-12-21 17:12:07.936552+07	\N	\N	\N
6e8b43f3-2c91-4a6b-b811-da3f1ec6a309	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	86ea128a-93d0-4bed-9571-9121ec993df6	2024-12-21 17:12:07.936666+07	\N	\N	\N
d3614b9c-b437-4146-b2e5-75c00cf20fc8	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4dbd56f0-314a-4633-b350-29ef87845cd9	2024-12-21 17:12:07.936784+07	\N	\N	\N
66a486d3-224b-4218-ae6f-4d0761ad50b9	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	201bad08-b879-4003-8b35-7367e68b2ddc	2024-12-21 17:12:07.936907+07	\N	\N	\N
bd3bf3db-ab2b-4857-996f-7f48b95d4182	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	79f162af-3eaa-42cb-85fa-69ac79e58b2b	2024-12-21 17:12:07.937029+07	\N	\N	\N
da7c9fea-e5de-4b39-9bbf-24923bca8ba0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	630cf9b8-1ab4-478c-850c-ab53bf3e2bd2	2024-12-21 17:12:07.937154+07	\N	\N	\N
f72523f4-9957-42ac-a4b1-7421be0633e8	ING	Ganies	ganies.suci@taf.co.id	08128254657	GA402	2024-02-06 00:00:00	07:05-10:10	GA417	2024-02-08 00:00:00	18:40-19:40	41b944c3-87e1-43d4-970f-5c013cf7c758	2024-12-21 17:12:07.937271+07	\N	\N	\N
d460b255-08ba-4b6d-b50d-1c23612e8a08	ING	Torana	torana.astrid@toyota.co.id	085779347571	GA404	2024-02-03 00:00:00	09.40-12.35	GA417	2024-02-08 00:00:00	18:40-19.40	76a21335-6db2-48cd-ad56-da9848f0d31f	2024-12-21 17:12:07.937405+07	\N	\N	Alphard
2b481a29-a6e7-4988-be1d-f29677ca4e80	IND	Cecilia Susy	stcecilia@toyota.astra.co.id	081511800075	GA404	2024-02-03 00:00:00	09.40-12.35	GA411	2024-02-08 00:00:00	15:55-17:00	d3b1e5fb-701c-4c27-95df-46e7fce0d70b	2024-12-21 17:12:07.937543+07	\N	\N	Alphard
12f2d37a-3c1d-4375-afc4-a94fc0be3373	IND	Rosalia Dian	rosalia.novitasari@toyota.astra.co.id	082299090066	GA404	2024-02-03 00:00:00	09.40-12.35	GA419	2024-02-08 00:00:00	17.20-18.25	e2c7448e-4bc6-46ab-8348-223b75540510	2024-12-21 17:12:07.937675+07	\N	\N	Alphard
1292ce78-8d3f-4b64-a95a-bb35528baa55	IND	Icha Riggy	icha.andari@toyota.astra.co.id	082117718022	GA404	2024-02-04 00:00:00	09.40-12.35	GA407	2024-02-09 00:00:00	12:00-12:55	2cb36866-b583-4aff-bcbf-068870057700	2024-12-21 17:12:07.937796+07	\N	\N	Alphard
3c57d747-7957-4bb3-8f0e-fa3b26d7dc73	ING	Evianita	evi@toyota.co.id	08121066105	GA404	2024-02-04 00:00:00	09.40-12.35	GA411	2024-02-08 00:00:00	15:55-17:00	b3bfd407-2a6d-4f90-97ce-f98c69c0f3b9	2024-12-21 17:12:07.937921+07	\N	\N	Innova Zenix
38b2de6c-91da-444d-9dd8-07d5acc23ca4	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1f4ad773-25d6-423c-a8a7-4d88cc61bb27	2024-12-21 17:12:07.938044+07	\N	\N	\N
96ac7ab0-98eb-4a71-9c21-bf01acb2c9eb	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d05d0833-47da-4c2c-be4f-d9f6045002f7	2024-12-21 17:12:07.938194+07	\N	\N	\N
49713c31-a3a7-4fee-ace0-f867c611aeeb	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1f5fafa1-8d63-4bc0-bf11-d0c6e64ee33c	2024-12-21 17:12:07.938333+07	\N	\N	\N
5117988c-7908-4ff6-9639-fcd62d7f93fa	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	586eff3b-6b1f-4f50-9f83-df623d9c1eff	2024-12-21 17:12:07.938489+07	\N	\N	\N
a7d4d741-ecf3-47a6-b164-f749b08467cc	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a613993e-e5b1-4006-ac0c-db2f6aed4dbc	2024-12-21 17:12:07.938627+07	\N	\N	\N
43c64579-2007-45c0-b94d-368e102b179c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d881643f-7e98-4d90-b50c-106b5a389073	2024-12-21 17:12:07.938742+07	\N	\N	\N
9a4e5427-2cf2-447b-ac28-fa70279fa3a0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d18e97c1-f68c-42ac-84ca-098ff705dd71	2024-12-21 17:12:07.938858+07	\N	\N	\N
97193e88-7b89-45ec-8b73-f52ea4549d64	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	72d39dc1-bcc1-4e05-bc4f-e4e932e5f7ac	2024-12-21 17:12:07.938971+07	\N	\N	\N
ccf8bbbb-57b8-4748-ae26-8224acf3269a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	774684c1-368e-4d82-ba55-45923b9b87f3	2024-12-21 17:12:07.939081+07	\N	\N	\N
c841196a-3728-40b9-b539-a090870a0e98	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f0644954-c285-4961-b6ef-f0b97353b571	2024-12-21 17:12:07.939195+07	\N	\N	\N
d6493b6f-bbfc-4b0a-8e99-2e37dc22a65f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	17490dd5-90e7-432e-9151-7ae54bbeb256	2024-12-21 17:12:07.939327+07	\N	\N	\N
a8b48fb7-bb09-4a44-8a4c-9a8e6b422ac4	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	66d7137d-2e1d-4c4c-812e-2b320eb97943	2024-12-21 17:12:07.939476+07	\N	\N	\N
362e87fb-8c2b-488b-9bc9-eac6712401f7	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	2989a913-61f2-44cb-8347-cf03e07a0bfa	2024-12-21 17:12:07.939613+07	\N	\N	\N
66d7f4ef-6882-4866-b66c-aea35d1fe0a6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	fbab14a4-7633-4346-b093-3f123e623ae0	2024-12-21 17:12:07.939735+07	\N	\N	\N
0eade36b-4ec4-43a1-85b9-190a80a26b51	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a68f3439-62db-4cb1-9ae6-5d488c890a61	2024-12-21 17:12:07.939847+07	\N	\N	\N
7a8e9bff-273a-41bd-98b2-59013970800d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	64349e5d-8f12-431e-b6c9-8fe8bae2f692	2024-12-21 17:12:07.939965+07	\N	\N	\N
1ffde885-8a6c-4983-9919-dfe1e90908f9	\N	\N	081119340221	mariska.septian@toyota.astra.co.id	\N	\N	\N	\N	\N	\N	591e4922-4b29-41a4-8636-9767828b7594	2024-12-21 17:12:07.940086+07	\N	\N	\N
b48013ca-90ff-44c4-8845-1e31da0f7aa6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	358ae06b-7ff5-479b-85ea-2afb45ea25e4	2024-12-21 17:12:07.9402+07	\N	\N	\N
d9e25d01-4826-4755-a8bf-98ecf9e62eea	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	17a5cceb-2919-4293-962c-b10292d2a7c9	2024-12-21 17:12:07.940301+07	\N	\N	\N
f24cf5b3-9252-4cdd-ac10-7a14557e4373	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	6f121a2f-b0cb-44e9-afa7-2819e9e92525	2024-12-21 17:12:07.940413+07	\N	\N	\N
be019d2b-98bd-4b3e-934e-1f7d55e9f4e5	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	374f0b0b-d2d4-4723-bf2f-93494efd6acf	2024-12-21 17:12:07.940513+07	\N	\N	\N
25bfb54a-9705-4154-8a76-d7ee24cd9c16	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a5b46a05-1dde-44a4-b088-d4e376bdbba4	2024-12-21 17:12:07.940626+07	\N	\N	\N
cae218a5-931b-42d5-ac01-ceb0ed9bead3	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	57b217dc-3b53-4081-8796-a7937a67db51	2024-12-21 17:12:07.940753+07	\N	\N	\N
bcbac7b3-dae8-4822-a31c-73cb649b7cda	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3baa9404-c1b9-4942-a1a4-29f491fda50e	2024-12-21 17:12:07.940876+07	\N	\N	\N
4b15796b-77d7-4fad-9575-73a24088bea9	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a48f4919-cc0f-4848-9860-ba8d1d66619a	2024-12-21 17:12:07.94101+07	\N	\N	\N
c0d6efa8-b82e-4da3-aed8-c3fd0a35ceff	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	bb18fc94-42a6-44bc-bb56-d2b8c3de6644	2024-12-21 17:12:07.941119+07	\N	\N	\N
acf906f6-a1b6-4c15-9929-e464821d438b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	eb55ee3c-414f-4cdb-a28d-ea1e642ca460	2024-12-21 17:12:07.941231+07	\N	\N	\N
6c147ce2-8b45-49bd-8dee-e7afe7173f67	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d5378ea8-a813-4a75-a026-0e040723d48e	2024-12-21 17:12:07.941345+07	\N	\N	\N
58b0cdc2-cf67-4609-b768-3f489d8a7c5f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	fab561ad-275f-4829-8d3a-5e2cf33d3944	2024-12-21 17:12:07.941459+07	\N	\N	\N
71381e87-1402-4256-b8eb-db413772555c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1c58b80b-b41e-469a-a7ff-b54ca08e5e67	2024-12-21 17:12:07.941596+07	\N	\N	\N
61feae24-cca4-4d86-ba90-0bc7eb82bff7	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9e16c8ca-6a52-44ba-9704-b2d224d08f7b	2024-12-21 17:12:07.941708+07	\N	\N	\N
61f6071b-8065-4319-a245-2001242dcc33	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	34eef131-2976-4b7d-96dc-1d4e5e050ede	2024-12-21 17:12:07.94185+07	\N	\N	\N
68ef5df2-9822-4c53-921c-0ab35d2c82a2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	44a77c1a-444a-4dbd-93ec-70d09b39ddf9	2024-12-21 17:12:07.941972+07	\N	\N	\N
e2e7289f-2cc7-4686-a7a1-0ff90f1dcdc9	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f44ed3ff-f470-445e-aa13-0f112ff0b15e	2024-12-21 17:12:07.942098+07	\N	\N	\N
368ee5c1-10e7-487a-b7fe-1ba381931c33	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	155a3bc7-c2e0-4874-bf36-320ec79f5144	2024-12-21 17:12:07.942218+07	\N	\N	\N
0077220b-5edc-4e39-95af-be34f22986ce	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	c1ec453f-1c31-47e0-b7f4-343aa714a10e	2024-12-21 17:12:07.94254+07	\N	\N	\N
c9f9b100-577b-48e0-a572-68af3bb997c9	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b1f7d6af-336b-4fa0-88af-b7db3601608e	2024-12-21 17:12:07.942656+07	\N	\N	\N
390b18c4-075b-44a8-822d-250a3a17fb53	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	7698511d-a4b2-4de9-8863-d65315bbc65c	2024-12-21 17:12:07.942781+07	\N	\N	\N
9fa6dadd-264f-488e-a4c4-2db057273ee0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1d6d1f11-48a8-4b6a-9a5d-8a52c7e9b3d3	2024-12-21 17:12:07.942902+07	\N	\N	\N
600edaa6-2d91-4844-884f-9d85a14ba3cb	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	37fcb193-07ef-4419-9047-25e953cc4a4c	2024-12-21 17:12:07.943018+07	\N	\N	\N
6fa88ee5-ee8c-4a91-84f1-6e038bfaf6d4	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5b2fa6b4-c148-4c63-b8a2-4291ac39a303	2024-12-21 17:12:07.94315+07	\N	\N	\N
f0a70331-794a-4579-bcb1-7645e1472fe6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d1d8abdf-01af-4e4d-96a1-9d2ef5fd2f0c	2024-12-21 17:12:07.943271+07	\N	\N	\N
baccb65c-b3b4-40f2-9ec7-3a4bf209856b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	2b244dd2-ee42-4f44-9f99-eaabc5fd3c0d	2024-12-21 17:12:07.943394+07	\N	\N	\N
daf94ca1-acf3-4964-9f93-a8d3acbd80cc	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	fd9a1f41-82c3-411a-ae8e-a4ff5272365f	2024-12-21 17:12:07.943519+07	\N	\N	\N
558384b3-04e5-4846-802d-1726b2d416de	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b7c1dfba-61cb-4a67-adb8-6bb7b747c2aa	2024-12-21 17:12:07.943652+07	\N	\N	\N
d981794d-a0ba-45f7-9ec2-26133853e6ad	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	496fb8be-15eb-485c-ade1-1545cccab0aa	2024-12-21 17:12:07.943803+07	\N	\N	\N
c161d331-c261-4be4-83de-e1f6f2fb46ed	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	aa175e51-53cf-4e9d-9210-bb55e4f481ce	2024-12-21 17:12:07.94394+07	\N	\N	\N
93cc7dab-8112-41e6-a74b-748c26dcdd31	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	bc338414-0586-485d-8f7f-e234908e1b1a	2024-12-21 17:12:07.944086+07	\N	\N	\N
111aa445-efd1-4627-97ca-a5074022f901	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f00e093a-8b6a-4e69-a84d-c21317c0a921	2024-12-21 17:12:07.944215+07	\N	\N	\N
96e55b31-33d3-45e5-9785-20e901f33fad	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	2d042c71-c5c5-4863-b132-4335cb0eabef	2024-12-21 17:12:07.944335+07	\N	\N	\N
cac3ec7f-b645-4964-ba6a-1d1d93750c82	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	fe3713c4-2f9b-4dc2-afe2-24d61dbc042b	2024-12-21 17:12:07.944475+07	\N	\N	\N
9fdb5a5e-5dc3-4845-8dc6-a0de65051d76	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	66504df7-b28e-4f40-9e23-013ad560efc3	2024-12-21 17:12:07.944604+07	\N	\N	\N
0d0946b3-a7bd-405f-bb88-bb9070e2e311	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a0568944-9870-4b78-9aa6-412aa3ef066c	2024-12-21 17:12:07.944755+07	\N	\N	\N
76957554-27cc-4f56-8466-1be8ec8bdb66	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	83e405f5-62ba-478e-8671-afc1d3c0391d	2024-12-21 17:12:07.944878+07	\N	\N	\N
74aa7755-8b33-43b0-a15e-9ad536dfecd6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	184a85eb-879f-4e20-9b42-537a27efe4fd	2024-12-21 17:12:07.945001+07	\N	\N	\N
97dde4d5-fe04-48d1-9572-78337d346156	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	39ad073a-ea56-45e5-8412-5d8c993af542	2024-12-21 17:12:07.945148+07	\N	\N	\N
4f74242a-7fb7-48ee-ba66-0447563b860c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	313a7bb9-0ce1-44dc-8690-544bb261e55d	2024-12-21 17:12:07.945285+07	\N	\N	\N
4713686d-f55d-452d-94b1-facb6a30e1ec	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3b48f11b-0a32-4d85-8066-e8dba21fd354	2024-12-21 17:12:07.945445+07	\N	\N	\N
af584b70-a199-4819-aea3-3a2a81bfe859	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4b7f61cf-7c05-4b8c-a2bf-bcd4bf693efe	2024-12-21 17:12:07.945574+07	\N	\N	\N
7a3bf9d0-58de-4f53-938e-0a8a06f2d561	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b973dbd5-3a1e-463a-8cda-b0a8224af0b1	2024-12-21 17:12:07.945722+07	\N	\N	\N
e2750ab8-5c47-465f-a899-9c855f59e807	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1678dac9-869d-4d8d-9e67-6182beb0efad	2024-12-21 17:12:07.945838+07	\N	\N	\N
2bcc2c44-86c5-4250-89e3-0430ca14e41a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	81c931e9-f859-46d1-998a-aaafbca59c73	2024-12-21 17:12:07.945961+07	\N	\N	\N
fe7363a0-241a-49d2-9641-69973c1e77f1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e15a4dc3-86f2-4041-955e-5f88f93838e5	2024-12-21 17:12:07.946111+07	\N	\N	\N
575637af-ef86-4ed2-8300-7904005e0df1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	cc081881-b137-4bd5-a070-dd4b96532c96	2024-12-21 17:12:07.946228+07	\N	\N	\N
fa76817d-5b11-40e8-8c8c-f36284a27308	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1f3daec2-c063-4638-848f-9f3cd4e47187	2024-12-21 17:12:07.946349+07	\N	\N	\N
6fecc4b5-e7b3-4ee0-9d7a-5bd6f9c2c00b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	59801ba6-45ac-463d-9ff0-7a051279324c	2024-12-21 17:12:07.946465+07	\N	\N	\N
22750f72-a85d-456b-814f-f247930c096e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	bfa9c142-39f7-451c-9b41-8e0bcac51606	2024-12-21 17:12:07.946601+07	\N	\N	\N
f0012368-931e-45d9-b9a6-88b960a5a1cc	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b9072a5f-f3eb-48b6-a4f7-2ab9e4c5852b	2024-12-21 17:12:07.946703+07	\N	\N	\N
6451a5ec-ced3-40e7-89b4-56a01db22dc2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b86c9ae0-ae7c-4625-8267-dd7c374df405	2024-12-21 17:12:07.94681+07	\N	\N	\N
4459ac86-a918-4cc7-9c4b-abfe918faf4c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	dd9d770d-64e9-4c38-bb0c-60cdaa66dbcf	2024-12-21 17:12:07.946937+07	\N	\N	\N
9b38a907-9d39-47eb-b5c9-4be390bbc3fb	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	de887e94-9bd2-4168-81cf-da1e6c2871cb	2024-12-21 17:12:07.947063+07	\N	\N	\N
e3a77949-cb4f-4a22-8b98-039628b4509f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4c9f3e8d-4b3b-429f-a81c-18aeeee4e275	2024-12-21 17:12:07.947195+07	\N	\N	\N
8a12013b-0409-43eb-a035-4c7f4daf8b08	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	6c27a818-4d32-4e07-a7c3-7ae320d00b3c	2024-12-21 17:12:07.947308+07	\N	\N	\N
2a3f33b5-8934-4c7c-b583-b8d25ac38054	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	6255350e-c3ff-439c-85b3-e663c350eb13	2024-12-21 17:12:07.947418+07	\N	\N	\N
ac86396d-2bb0-47bc-a88d-a9c9709fe577	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	afa3b185-2806-4cd0-b81b-62d58bcb8082	2024-12-21 17:12:07.94773+07	\N	\N	\N
f6fd7c9e-7fc2-4bec-ba6c-bfbe6cb6fc2f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	c94cbb66-ecdf-45db-bf08-ad407eaab8c8	2024-12-21 17:12:07.947846+07	\N	\N	\N
32f9c119-773c-4103-8366-3d864a28cf4e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1b75ff98-ac77-4b16-b038-20b0d72af65b	2024-12-21 17:12:07.947969+07	\N	\N	\N
d7745aa4-a993-4d8d-9d6b-e0191e7478c8	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9164dbdc-645f-4817-b82b-799526508f8a	2024-12-21 17:12:07.948073+07	\N	\N	\N
723d2b4b-b829-44ff-8156-2c375a9391e2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a30ae368-d85a-4416-a00f-b21bccbdd8b6	2024-12-21 17:12:07.948185+07	\N	\N	\N
f0e14706-e8e7-40f8-bd0a-d8fa78f39bb8	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e0c3c922-d220-4604-9db7-450324c52bcf	2024-12-21 17:12:07.948298+07	\N	\N	\N
cf8c2002-32c7-4090-8cf7-3c1672bc3e75	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a60241d3-e17c-4d9c-9dc2-15b2783f1435	2024-12-21 17:12:07.948412+07	\N	\N	\N
beaefdcd-bdd4-493a-80c6-421b0027bfde	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	373be4df-f794-4d77-bc91-f7d77c6232a1	2024-12-21 17:12:07.948519+07	\N	\N	\N
edb6f663-d333-47fe-84f4-fe4e627b0006	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	2af9e147-12e4-448b-ba8f-37a71567d5a6	2024-12-21 17:12:07.94863+07	\N	\N	\N
44fb2389-06f6-420d-96fc-e7525e9042e6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a74b07a7-f184-4833-b276-84cfa734eedc	2024-12-21 17:12:07.948741+07	\N	\N	\N
1a089660-664a-415d-bf3b-a259f4de7b3b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	984599c8-7df2-4a11-b9a0-86693c22c5df	2024-12-21 17:12:07.948858+07	\N	\N	\N
d3896708-cff4-43bd-af6a-66acb6e4a85b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	08cb3f29-a771-412d-838f-f5af9fbeca31	2024-12-21 17:12:07.948979+07	\N	\N	\N
722b56e1-ad82-4de5-9ee1-76157135a227	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	94a71200-4bd9-416b-a9d2-73d67e9af963	2024-12-21 17:12:07.949099+07	\N	\N	\N
24269347-b02e-4548-bdbc-feeb14d18d10	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3320a3b2-f19f-4f50-82a9-ce2998525577	2024-12-21 17:12:07.949225+07	\N	\N	\N
dd38e0d6-4898-48e5-b5a7-426aedd444ce	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	aeaf4fa4-70d3-48d1-8b85-2a6177b8ca9e	2024-12-21 17:12:07.949343+07	\N	\N	\N
031f6b23-9187-4537-9685-79d1dd4db830	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ab9f04c0-4441-413f-8cd2-2f497422a54a	2024-12-21 17:12:07.949461+07	\N	\N	\N
20c57ea1-9ad3-4b1e-8364-0d2f37d678f6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3ba635d3-f1f1-489c-a6f9-9f898b103b8e	2024-12-21 17:12:07.949575+07	\N	\N	\N
53d65ed5-ba28-4a3d-afd5-03dc0260faa2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3c6021d9-5f9a-47ba-9acf-c71db0e7c34a	2024-12-21 17:12:07.949699+07	\N	\N	\N
0b3a2cf6-8572-411a-a189-f90046f9fd6c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	91c20ec7-c383-4417-be96-eba5b24cd16c	2024-12-21 17:12:07.94981+07	\N	\N	\N
6e6fd2b7-6f57-4c3d-9a1e-8d95155b0a4e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	65c3c060-d9ac-4ff8-8e38-c0b6520b9967	2024-12-21 17:12:07.949921+07	\N	\N	\N
c609f7d5-c562-4837-8be6-8e0ef7f5d3f8	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	dcf58e42-25a7-464d-aded-1481d9e4f3d8	2024-12-21 17:12:07.950026+07	\N	\N	\N
aef8b4c1-2f28-49a6-b6db-6a25b0700723	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a70133d6-0d62-421b-ab2e-8255dff1c1d7	2024-12-21 17:12:07.950132+07	\N	\N	\N
ab773c3f-62ed-467f-8dfc-7fe2b1d5ebdc	ING	Hane Lea	hane.villavicencio@toyota.co.id	081283741741	GA410	2024-02-02 00:00:00	14:25-17:20	GA407	2024-02-08 00:00:00	12:00-12:55	aad25733-68e6-4df1-982e-fd840f16f25a	2024-12-21 17:12:07.950253+07	\N	\N	\N
21a346f9-9ca4-43ca-8830-9e06744b5715	ING	Aulia Nur Syafitri	aulia.nur@toyota.co.id	082136515213	GA404	2024-02-06 00:00:00	09:40-12:35	GA409	2024-02-08 00:00:00	13:50-14:50	eee4cc3e-d757-47da-997c-b38ba6e5c1ae	2024-12-21 17:12:07.950383+07	\N	\N	\N
47b087e8-c226-4bc7-9901-31f86bcbf92c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	84d3aaab-e02e-44c5-a5da-fd89e1b10645	2024-12-21 17:12:07.95051+07	\N	\N	\N
f0c13355-81fe-4f35-9596-7bcb427662d6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9c08dd77-2296-4683-a219-27ae5e1a385c	2024-12-21 17:12:07.950637+07	\N	\N	\N
e17dc51b-9ce7-4fc7-855c-9dd04dd15537	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0ac31070-1189-42b5-ade4-84f65f9b7ac5	2024-12-21 17:12:07.950766+07	\N	\N	\N
de55a297-586d-4576-8d21-3b381dea69bf	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	17672a47-3ba4-4f18-bac5-0ddc814332d1	2024-12-21 17:12:07.950872+07	\N	\N	\N
29309695-58e9-454e-81ef-b3b67ff2fc8a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	30d31381-fa44-4c23-993c-9109a02e7100	2024-12-21 17:12:07.950977+07	\N	\N	\N
08951b62-847f-4be9-8456-e759791a4def	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0a30d8f4-619c-4e37-a40e-eedc6006ba2f	2024-12-21 17:12:07.951082+07	\N	\N	\N
53b1fc46-eadb-4e09-8f35-ca19fec789cd	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a4629e1d-f027-47cb-9d4e-a65c8f4fbe4e	2024-12-21 17:12:07.951189+07	\N	\N	\N
abb1efee-24fc-47d3-9df3-09db5a3780ac	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f4a8e9c9-dba6-444b-a2c7-7f121a26a5bd	2024-12-21 17:12:07.951292+07	\N	\N	\N
959d45b0-1ef3-40a3-915f-82d6b54d8f3e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f7ef58a9-c3ac-447e-9327-c6889c381142	2024-12-21 17:12:07.951399+07	\N	\N	\N
f0f1c02a-9705-4348-ab83-3b3d2af6d30d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	90e31516-93f9-4125-b76b-ecffd4057c62	2024-12-21 17:12:07.951511+07	\N	\N	\N
dd9b3a09-1596-4d49-b012-c14be0b63ddc	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	202653eb-0ba4-4d05-aedc-d9614e541ac7	2024-12-21 17:12:07.951628+07	\N	\N	\N
c46a876e-4c11-4236-97a0-24ef6fc09119	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a8dc71fd-dc16-42df-a883-0123be9a41a4	2024-12-21 17:12:07.952385+07	\N	\N	\N
7fb3ee48-388b-4bb5-a38e-b859368cd5d4	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e58e6108-0a98-48b5-a366-77d2b2a7ff96	2024-12-21 17:12:07.952509+07	\N	\N	\N
8e724415-b5ca-4710-b56a-a702239c573f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b5bfd577-200b-4e8d-8cd1-86e08ef6505d	2024-12-21 17:12:07.952833+07	\N	\N	\N
5677f6ab-aa40-43eb-9d8e-d1471fe616da	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	eeea795a-d275-4e22-b226-97e7405a238c	2024-12-21 17:12:07.952961+07	\N	\N	\N
a25b0144-8904-4de5-9740-bf649f3dc119	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	068abbe0-72e4-4ff5-ac9b-772157efad6a	2024-12-21 17:12:07.953081+07	\N	\N	\N
7ec397a0-7909-4fad-9473-59408e050a55	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3f6c158c-84b4-47d9-8475-494e5364241d	2024-12-21 17:12:07.9532+07	\N	\N	\N
fcb2948c-3656-4c07-aea1-a87669964759	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	bc548dfd-f57d-48d4-be49-bdd12c1034e7	2024-12-21 17:12:07.953345+07	\N	\N	\N
13aa2b3b-d2b4-468d-9adc-fda12b102a74	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	15183b2e-ffa9-4f9e-ac30-6acaaee717ae	2024-12-21 17:12:07.953472+07	\N	\N	\N
54c47f57-e664-4718-ae80-582c8748d6b9	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d380779d-7437-4930-900e-3db27c0aca05	2024-12-21 17:12:07.953593+07	\N	\N	\N
00f9a331-ef2c-42d9-ade7-989e5086b15b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4ed962be-4e75-4e52-a567-0d4d0b6017ee	2024-12-21 17:12:07.953713+07	\N	\N	\N
b5f232f8-52ca-4c26-8f5e-b319ef7e0494	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8786a38b-9869-42b1-965a-1f0ed5d82053	2024-12-21 17:12:07.953828+07	\N	\N	\N
2f033849-bbb7-4149-84f4-26be0ff75134	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1b3d6d43-ba16-402e-9245-36a9049b3830	2024-12-21 17:12:07.953962+07	\N	\N	\N
ea95b96f-3975-4dfe-b8dd-02fedd6140f8	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4a580d0f-aaaf-4186-9168-c9aeb96afe99	2024-12-21 17:12:07.95411+07	\N	\N	\N
7934e387-862c-45f0-9125-fd13cfbfe026	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9a80e4a4-e7c7-4349-96cd-7d35fe189651	2024-12-21 17:12:07.954225+07	\N	\N	\N
262d9b5a-d117-4dd4-b7c4-c09b1c962f7b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f80a1e7a-b6a9-4233-9f7c-6c29054ecf06	2024-12-21 17:12:07.954345+07	\N	\N	\N
447adc5c-1906-46e6-a5fe-efba634b50d7	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	146ee1e2-7291-49b6-a806-6439e8301c53	2024-12-21 17:12:07.954464+07	\N	\N	\N
bca216f1-aab7-4ddd-a229-fc3967e62f48	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	920eda00-6d42-4eb8-b2ee-e1a808cd7c77	2024-12-21 17:12:07.954561+07	\N	\N	\N
ba55b497-ec2f-4924-b317-507fa907ecb6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9d39ebdf-5450-43a5-a4d9-8074b25d6fec	2024-12-21 17:12:07.954641+07	\N	\N	\N
a7d25d59-4b6e-4399-a70a-0be2f58a8fdf	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	dad74cab-1a37-4420-b2f3-ab60011ea64b	2024-12-21 17:12:07.954724+07	\N	\N	\N
11d59184-ff18-44f3-a826-6fd05b5fb664	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8ecf93a0-c279-406d-b89a-f722c7c68eec	2024-12-21 17:12:07.954818+07	\N	\N	\N
1716a7ca-1912-43a4-8892-815dc57a956e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e16518aa-68bf-4af0-bc36-13a806779f50	2024-12-21 17:12:07.954898+07	\N	\N	\N
a9ee272e-0e05-4f36-b980-72c028bd37e0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9f0b8762-f8a5-4753-a2d4-e10a0f1ea55d	2024-12-21 17:12:07.954978+07	\N	\N	\N
c79a74b2-a8b3-4211-aa1b-093db87684cd	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5377b3cb-5ab8-4b1d-97cb-c10ca34ed628	2024-12-21 17:12:07.955057+07	\N	\N	\N
a69e247f-42db-471c-ade5-adcff5d56b86	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	c8edd765-3511-4b3b-b9f3-dcc1274f02f5	2024-12-21 17:12:07.955145+07	\N	\N	\N
c34c3876-e088-496d-a222-50c1253b0b0c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0db3b79b-12bc-4a1b-9ed1-4b50ecc7c3dd	2024-12-21 17:12:07.955241+07	\N	\N	\N
9f963815-de54-493b-9046-a36e932d491e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1753e601-2cab-4b8e-8c71-4a9c4f9befb0	2024-12-21 17:12:07.955322+07	\N	\N	\N
4a9f0458-9beb-4709-8e50-fb415c38080c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5f90ab15-de2a-4f95-9988-b7b01de623d4	2024-12-21 17:12:07.956853+07	\N	\N	\N
0dcff2eb-1394-4047-8e32-cf60e94d8a01	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	541d1130-effa-4ffe-a551-211f3aca8255	2024-12-21 17:12:07.957068+07	\N	\N	\N
0ac7434b-b06a-4f2e-9e01-6b5736735cd4	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	6af9460f-3159-41b8-b938-7d4ec5ce271a	2024-12-21 17:12:07.957149+07	\N	\N	\N
773fdf43-6c7a-4c39-a0b7-d07310bb26ce	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	49e4537c-9146-4426-a849-0eb0e068ab02	2024-12-21 17:12:07.957228+07	\N	\N	\N
fd5dfbf9-5b58-4b6c-949f-f9a240e55964	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4d3422c2-0eff-466c-b9d8-4d5ed49bbef6	2024-12-21 17:12:07.957306+07	\N	\N	\N
e4827d19-fc73-4d39-b4ba-01c9e464235e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	202d3a08-504d-4070-b9c9-5768b5733e78	2024-12-21 17:12:07.957385+07	\N	\N	\N
fa353d14-bb6d-46d1-8407-bd104498fefa	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b48d44b1-b9af-41e4-b2e5-13dbd69cec99	2024-12-21 17:12:07.957459+07	\N	\N	\N
41e725cf-02eb-480c-a110-bd83cffdfb7f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4eb9f625-f64a-4352-b32c-77c31cc1e62f	2024-12-21 17:12:07.957541+07	\N	\N	\N
d43a3ff8-3499-4e3d-b203-095cd5dd98c9	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f91eb3a0-b12b-4b97-938f-3cc15580398e	2024-12-21 17:12:07.957624+07	\N	\N	\N
3094aec7-232b-47bd-96ba-cf378c1f6f8c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	7549e0ec-cae7-49c0-8168-bce21349ec2a	2024-12-21 17:12:07.957704+07	\N	\N	\N
4fab2d84-b603-4139-a5e6-c42fa58747a6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	7afaf3e1-d0d9-48b9-a262-4b12c1a4b939	2024-12-21 17:12:07.958042+07	\N	\N	\N
828979a4-f9d0-4dc8-8653-97bec49c1758	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	55754c96-6d51-4648-8a5d-11f4dfe42ede	2024-12-21 17:12:07.958128+07	\N	\N	\N
d912dd95-6e53-426b-9386-065e9bc3fdd8	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	129dc639-6153-42ee-96b1-0e079ef4c4a8	2024-12-21 17:12:07.958212+07	\N	\N	\N
c109d3b5-c8a6-4af2-9493-60fd9aefb2ec	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	79256411-54c1-438c-a063-8137109f2683	2024-12-21 17:12:07.958546+07	\N	\N	\N
9d084662-4bc5-47ad-8b88-3847f6074150	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5e71a448-760f-45c2-9388-3a00e93a9ed1	2024-12-21 17:12:07.958667+07	\N	\N	\N
889d084f-6e44-46ed-9f6b-5c37f6703449	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	575ee9d3-0eec-4a5e-abbe-4b3896f68eab	2024-12-21 17:12:07.95877+07	\N	\N	\N
a2482dfb-802e-46bf-a87e-b313ed28f3ac	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e1ef2bca-2546-4794-a298-23e7f15806db	2024-12-21 17:12:07.95892+07	\N	\N	\N
ad5a7230-75d0-4905-8d86-d7e0e7d366d4	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	cd2085e6-5444-40c3-a7ab-1abe0271caf9	2024-12-21 17:12:07.959214+07	\N	\N	\N
3be76f3a-af5c-46e1-aed4-5ba37c71165d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	dfe17170-0f83-4a99-80d1-dedcb401e435	2024-12-21 17:12:07.959344+07	\N	\N	\N
6e3b6ac2-c95c-45b7-a8c5-2131caff0728	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	fa3de1d1-b743-4752-b382-81ea83731df7	2024-12-21 17:12:07.959464+07	\N	\N	\N
35be1f9c-975a-4d7b-9f0c-f82666181d4e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f49d5837-00b9-463b-9b49-d53c368d8a79	2024-12-21 17:12:07.959569+07	\N	\N	\N
2e0db44a-6690-4b18-a3c1-1fb82733fb9a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4f751297-774f-43b9-a646-c96bcd07a5c1	2024-12-21 17:12:07.959851+07	\N	\N	\N
0322f237-3bcd-4a01-be70-1698020527a6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b8b0315c-4b7a-4294-a5d7-f9ea912f3847	2024-12-21 17:12:07.959953+07	\N	\N	\N
d1392f79-4c04-43c2-827a-5565b8fd2f8e	ING	Ganies	ganies.suci@taf.co.id	08128254657	GA422	2024-02-06 00:00:00	13:00-16:00	GA407	2024-02-08 00:00:00	12:00-12:55	e0cd5957-da2c-49f3-b261-d2426dd21b62	2024-12-21 17:12:07.960145+07	\N	\N	\N
6cc1485f-f8a2-419b-8215-3709fd2af83a	ING	Annisa Nur Najmi	annisaa.najmi@toyota.astra.co.id	81310127879	GA404	2024-02-03 00:00:00	09.40-12.35	GA419	2024-02-08 00:00:00	17.20-18.25	0b9000b5-52b4-4ad2-a460-848d8974571a	2024-12-21 17:12:07.96025+07	\N	\N	Alphard
c99deb4a-692e-474e-92cf-a45fb17cd902	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	aee7480d-ab57-465d-b71a-33f8d6fbf692	2024-12-21 17:12:07.960528+07	\N	\N	\N
f1df4374-3191-4639-aec2-ad4f4ee4fa2a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	056b11df-7618-4eab-b06f-cd2eaf1b0c4e	2024-12-21 17:12:07.960632+07	\N	\N	\N
2f8c8a62-7841-4a72-b76d-86b162147c26	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	96f83b69-262e-41ac-9f30-9c06d4e6e7df	2024-12-21 17:12:07.96074+07	\N	\N	\N
c3ed019e-beda-4805-9269-224c6cc15e2d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d1e651ae-109a-43ab-8da7-111d1ce59a65	2024-12-21 17:12:07.960847+07	\N	\N	\N
c833e0ce-1dfb-4b70-a6ad-9313633e8b61	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	26e2a41c-a827-4905-b233-1322eb9e493e	2024-12-21 17:12:07.96095+07	\N	\N	\N
e4349e0b-b61e-423e-acd8-f9de29eac838	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3a41ef76-6486-4cf7-8cf2-f394da264472	2024-12-21 17:12:07.961051+07	\N	\N	\N
55dd3e3e-632e-477b-bc87-12e1aaa517b1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3bf679c6-15b1-429e-9085-92b5cf4ce4b9	2024-12-21 17:12:07.961172+07	\N	\N	\N
7adf02d4-fc62-4076-958d-304527d93c29	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	341649b7-2192-4a87-90fd-bc7454c54735	2024-12-21 17:12:07.962159+07	\N	\N	\N
f63cdc6c-4ebb-4f40-9ff3-d275447168af	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	57b2693a-b284-4cfe-9dc7-084e81db6b66	2024-12-21 17:12:07.962267+07	\N	\N	\N
98390070-688f-457f-adc8-2723a2320fc2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	17a6d509-2d2f-4118-bc29-6e525edf0e2c	2024-12-21 17:12:07.962367+07	\N	\N	\N
d5b67d20-73e8-4de0-a207-92fb0346492d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	cb25a5e6-bb87-458e-9413-3769ae55b90c	2024-12-21 17:12:07.962447+07	\N	\N	\N
b210a365-6c70-470f-81c9-2e8e0343397a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	fccc2feb-e5aa-4031-a10e-ca3969c44cf5	2024-12-21 17:12:07.962526+07	\N	\N	\N
7657b790-3e89-484b-ade1-30559ebca199	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3b833ed1-9891-49c0-97f6-6a14b2a77de9	2024-12-21 17:12:07.962604+07	\N	\N	\N
bb6e1e48-d665-458a-b3d8-edc88fe0c85b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	7e4ad7ac-d89f-486b-9025-cf88c8d124ff	2024-12-21 17:12:07.962682+07	\N	\N	\N
129d7620-1fbd-4c59-ab07-1f1f7471678a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	742a006d-fd3f-47f3-a6b3-31c045327b00	2024-12-21 17:12:07.96276+07	\N	\N	\N
d22666fe-4b3a-48d3-9879-67a557bae1c4	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d41ccc20-1865-4ea6-8e01-4349033b522d	2024-12-21 17:12:07.96284+07	\N	\N	\N
4454cdd8-0584-4189-b99e-7f6b17fb54c1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	466829f8-b2c1-49d6-b38e-0e5514492950	2024-12-21 17:12:07.962916+07	\N	\N	\N
fb685cd6-6d1c-4ef7-bbf0-1cc7f7a01e0b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	6a64cea3-d68e-4b22-aeb9-c896e8b4a05e	2024-12-21 17:12:07.962994+07	\N	\N	\N
e66eb5f4-2d69-4afd-9566-7c3499f133c6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	67f88a10-c8c9-4fe0-991e-c6e7ec0ac4a2	2024-12-21 17:12:07.963072+07	\N	\N	\N
bfe9c139-255c-42ee-b31f-57a530243e57	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1ed75b51-5491-46ad-95a7-37473662a2f3	2024-12-21 17:12:07.963154+07	\N	\N	\N
d7c2bcc1-868f-4c24-8312-f45f4d86753f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	35296102-3541-4a10-9942-f1b138f034cd	2024-12-21 17:12:07.963242+07	\N	\N	\N
110d6e26-1217-4246-b2b6-a86ea0cb89d4	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	922929ff-7121-4cb4-993e-c08140e7f675	2024-12-21 17:12:07.963321+07	\N	\N	\N
bca1a5b8-475b-4100-b240-d40781b490a3	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	405ec49e-a335-4478-a40b-a61419ac5a27	2024-12-21 17:12:07.963398+07	\N	\N	\N
6aedb53d-e5f6-4a51-bd71-ec6f23f4a56a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	665c348f-25d6-4e7d-a64f-e2aa55c48b44	2024-12-21 17:12:07.963477+07	\N	\N	\N
014b536a-29b8-41ba-8161-0f14d8286b45	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	27a36bc5-8766-487f-988b-996aab81419a	2024-12-21 17:12:07.963551+07	\N	\N	\N
c3f931df-2211-49dd-9b04-61c4187d02b7	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d936c038-b1d4-4a38-9f06-b1c440209949	2024-12-21 17:12:07.963626+07	\N	\N	\N
824882de-a524-40c4-81e6-652a1dd48b17	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	bb85d004-3926-44ac-85b0-cd0e14086a48	2024-12-21 17:12:07.963702+07	\N	\N	\N
458d7e5e-d629-4181-8613-2fabf5dbdbb0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8abae4e6-66d7-43b5-bc4f-a24c7d32af69	2024-12-21 17:12:07.963776+07	\N	\N	\N
f11a1dc4-1ea0-446f-b99a-eb70154fd5c5	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4cf90f39-58a9-4dbf-9606-3151923e4f54	2024-12-21 17:12:07.963852+07	\N	\N	\N
d16fc380-c815-496c-a9a1-f85d2df421bd	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	fe4985a2-c690-4725-bf95-4d89938fbb73	2024-12-21 17:12:07.963926+07	\N	\N	\N
ed419da0-2fc3-429a-b92a-50048786e1e8	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	7ed23012-6f23-4a13-9be7-a3ef48760562	2024-12-21 17:12:07.964001+07	\N	\N	\N
7246b019-4b7c-4712-a39d-50f65512adfd	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b749f670-b020-4aaf-991d-14bad24011b0	2024-12-21 17:12:07.964083+07	\N	\N	\N
a9599d63-085f-4fb7-9e7d-100d40517709	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	092136c6-2b43-4407-a34e-f8769fd19439	2024-12-21 17:12:07.964158+07	\N	\N	\N
1ebaf574-4bcf-4ff3-97cd-6857cb3f09b2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e640ef42-1b6d-4010-b25b-41289a482d7f	2024-12-21 17:12:07.964231+07	\N	\N	\N
e042dd75-f178-4345-b206-ce56edbcaaef	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8f4a7db7-a25a-4f52-9cde-485337dcd1f0	2024-12-21 17:12:07.964306+07	\N	\N	\N
a3339f87-9789-4482-b35f-3c974d504a49	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	15c56668-25a9-4d75-8c53-f49473374015	2024-12-21 17:12:07.964382+07	\N	\N	\N
aee6880c-64c1-4ce2-9c36-05ea6d9f39da	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a97e5a17-26ed-4349-b56f-7622f4d1b896	2024-12-21 17:12:07.964453+07	\N	\N	\N
90f9b2b0-403b-432a-b632-4d0edf92cceb	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8fbfa2f2-12f5-4aef-a00c-c64b8254d674	2024-12-21 17:12:07.964528+07	\N	\N	\N
3635dac9-58ee-4fad-91b1-fe902cca48b7	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b6fce0c7-4c21-4cf1-8c46-5110ab29ae3a	2024-12-21 17:12:07.964603+07	\N	\N	\N
59942194-8c5b-4d70-821a-67673fa602e2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d96d8ca5-6a6f-4fa5-b9d3-0e78353e9534	2024-12-21 17:12:07.964674+07	\N	\N	\N
8804e713-b1ad-4d5e-949f-beca6c8915cc	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8e3c67cc-7d7d-4954-a031-0eda89eff8ba	2024-12-21 17:12:07.964748+07	\N	\N	\N
d6643b64-0481-4edd-9506-29495bf2d6df	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f3daf632-6aab-48bd-8f7a-e30ccc8245f8	2024-12-21 17:12:07.964821+07	\N	\N	\N
ec345483-9181-4303-8f6c-13c7e4adab9a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3374774e-6fb6-4b0f-ac01-96dd85c4bc48	2024-12-21 17:12:07.964893+07	\N	\N	\N
631dad71-ac0f-4079-8406-56b9df347335	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f8270169-db35-42ef-9f6e-18f02ceba924	2024-12-21 17:12:07.964971+07	\N	\N	\N
e4f9fc2f-502f-4c14-a07b-13c776b9e270	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e937f7be-f824-42ac-baaa-c7d1e2b86c99	2024-12-21 17:12:07.965047+07	\N	\N	\N
e52722ff-b2c5-4212-8b7c-2db7bbad04d8	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d54c79a8-3cac-4ba9-af92-caf5859459f9	2024-12-21 17:12:07.965118+07	\N	\N	\N
2a42a1db-8960-415e-baed-2b3b1b1d5cea	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ed8095cf-64f0-48d0-9feb-a16d4b3c85aa	2024-12-21 17:12:07.965192+07	\N	\N	\N
3485ee58-0ea3-4e1e-b7e7-b48884dd79df	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0d213dff-aac0-4d9e-a0ad-8bfd06ae5ffc	2024-12-21 17:12:07.965267+07	\N	\N	\N
d0119432-30c4-4ea9-9670-fab0a99f44f6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d4e33548-8299-453c-a590-d33a42abc592	2024-12-21 17:12:07.965342+07	\N	\N	\N
cbf004a7-22a5-48e4-930d-dd25d3a07b23	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	00041b4a-7094-4594-8e5c-3ad01ccadd58	2024-12-21 17:12:07.965416+07	\N	\N	\N
d4f5e066-05a7-4c1b-9c66-51cc8946ead8	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	40aa65d9-07bb-4610-9af6-3319e9c52374	2024-12-21 17:12:07.965489+07	\N	\N	\N
22d965a3-71c2-4c1f-958a-9fe2187cc36d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f4fc92c3-f781-444e-9baa-e8b181f01672	2024-12-21 17:12:07.965561+07	\N	\N	\N
440949a8-2aba-4486-984a-0366cd8e460b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	65a832cd-7292-4473-985e-f7765fe368ab	2024-12-21 17:12:07.965633+07	\N	\N	\N
b96e7e27-bbbe-4f57-b4e3-c52787d6543e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	26ff1f4a-298a-44f0-933f-8e93791a943e	2024-12-21 17:12:07.965707+07	\N	\N	\N
92d3c0d0-e8c5-45c8-99b7-934252bd3a15	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b7eb3232-3a91-456e-ad22-11978c312527	2024-12-21 17:12:07.965783+07	\N	\N	\N
6616b060-f82e-4bdf-ae8f-93b217a1f981	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	dfda1f27-6570-4f84-9cc5-2dc7634946be	2024-12-21 17:12:07.965859+07	\N	\N	\N
0acabeaa-76db-493f-ae57-b9065b3af519	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8bb9698e-7f24-41dc-956c-efd88fbd6ce9	2024-12-21 17:12:07.965934+07	\N	\N	\N
49e8ca2f-9c3e-4694-beb7-c824ac528da1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e0dce9b6-29e4-444e-adcc-14fa348244ae	2024-12-21 17:12:07.966012+07	\N	\N	\N
d7d61e53-3a88-4903-83d9-cb19499ffa1c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	01a6644d-b2bc-446d-b944-8208dc540a54	2024-12-21 17:12:07.966088+07	\N	\N	\N
ecbf59f6-82ad-4133-8ce6-deef0e6db3ab	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	41e2117f-1069-44bd-8d3d-0fff3c90da70	2024-12-21 17:12:07.966162+07	\N	\N	\N
401bb813-8a49-411a-b75d-71768b54fc60	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0f61b244-fd70-481c-af26-fa4a1072b86c	2024-12-21 17:12:07.966238+07	\N	\N	\N
4f536423-a020-4bb1-ab40-63e5761cdd91	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e27b3281-b0ab-4cbe-b06d-90b0defab882	2024-12-21 17:12:07.966313+07	\N	\N	\N
f8dd1149-364f-40af-8ee5-daead181ab9e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	6c6d33e5-463d-4988-8600-997445c27135	2024-12-21 17:12:07.966387+07	\N	\N	\N
ebdce1d1-a618-45f6-b87a-30598284b1d6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	76c83e8b-29c2-407d-b0ca-025051b36004	2024-12-21 17:12:07.966461+07	\N	\N	\N
9be869ad-dd22-44a3-a1cb-491af9c1bc87	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4a0f5254-3d92-40c8-a2f7-b4878184295f	2024-12-21 17:12:07.966534+07	\N	\N	\N
fbab2e22-7d44-49c7-b91f-cf6f0adb3750	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	79256de0-3c62-4948-b5e1-0eef98890a98	2024-12-21 17:12:07.966609+07	\N	\N	\N
f74237fa-ce78-408c-91a5-15228ecf3432	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3cc1d2ac-bf74-4cdc-8a87-1afd5c654749	2024-12-21 17:12:07.966684+07	\N	\N	\N
f75a827c-970e-4fd9-a15a-c43a43031241	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ee6cb4ed-b38c-442f-b43f-97aeebee5487	2024-12-21 17:12:07.966759+07	\N	\N	\N
272561cf-c803-4e9e-a0b3-4afa9c13a874	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1a1595ef-b86b-4170-b279-76961ce0a3b5	2024-12-21 17:12:07.966835+07	\N	\N	\N
1e7b3a3d-dcda-433a-8b8b-e1732896fe14	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8ba50f60-9cc7-4a24-80ec-20c5ab015bb8	2024-12-21 17:12:07.96691+07	\N	\N	\N
e5ed1ec1-afed-4652-860c-4d79ee783ba2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ae4eca24-4632-4c0b-853e-80e4264c8aa5	2024-12-21 17:12:07.966991+07	\N	\N	\N
8b2230f9-7c20-4c45-bd34-eb76d17d1498	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ca0caf8f-01ea-412c-9c7b-50215f46e3e0	2024-12-21 17:12:07.967072+07	\N	\N	\N
34a08ed0-9fc0-4f8f-b10b-1cf957ef85a3	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b8abe8d7-d4bf-4091-aaf8-8ac71a7880d8	2024-12-21 17:12:07.967153+07	\N	\N	\N
dd5b6f2f-b237-4e32-8d64-416c4d7f54f2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	74985a91-6fae-4f83-9555-63ca4b44515f	2024-12-21 17:12:07.967234+07	\N	\N	\N
6bf8a0fc-bf74-4c83-ba38-c0c5b137f890	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a0f6ba0a-710c-4e5b-9f49-45db91de7fde	2024-12-21 17:12:07.967315+07	\N	\N	\N
31de0ae1-30f2-45ff-b355-2c17e5189f88	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8c39f703-af57-47fb-8845-b56b6969fc94	2024-12-21 17:12:07.967393+07	\N	\N	\N
3c8a8b49-e5f1-411a-8548-ad33eca4186b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d64a53b1-493d-4abe-9478-80a2b2b8e549	2024-12-21 17:12:07.967472+07	\N	\N	\N
1efe6a4b-98f2-4448-a2ab-d72479d327db	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	65631d2f-9fb8-487b-958a-85a28158dc1a	2024-12-21 17:12:07.967552+07	\N	\N	\N
e1e4ce3a-0a88-435c-b38d-59dbb928aa5e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ab0ad686-74f4-499b-976d-aac812c1b6ac	2024-12-21 17:12:07.967625+07	\N	\N	\N
5b601705-3879-42d1-a38b-7ede55c6d297	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f06df127-a043-4ae5-b223-6523c9a5142b	2024-12-21 17:12:07.967709+07	\N	\N	\N
3c657c14-d479-46db-932b-82e650e1e696	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	cfffd946-d86f-4015-ad63-b87f13b3b6b5	2024-12-21 17:12:07.967783+07	\N	\N	\N
e0e21325-eb5e-46fc-bc40-3ec9df3c1793	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	895a2ead-0deb-4898-9947-8846a13702f4	2024-12-21 17:12:07.967858+07	\N	\N	\N
10c3daa2-789d-43a7-8841-f04528c86d60	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	25ac00a5-5486-4897-b2a2-c7cceb94ba05	2024-12-21 17:12:07.968232+07	\N	\N	\N
452ba205-2e93-414b-9952-7c56db669231	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	13077c2a-69cb-4b69-914d-eeb3a94faf60	2024-12-21 17:12:07.96831+07	\N	\N	\N
fe4bac7c-0dfe-478b-8b9e-2e6e2c36bd48	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	c6b4acc8-3723-48fd-a690-29027d910cfb	2024-12-21 17:12:07.968384+07	\N	\N	\N
1ff963fd-1ce9-4dd3-934e-4c7f2ce593f7	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4f5e6247-0f3f-48a9-845b-d4d51a426039	2024-12-21 17:12:07.968458+07	\N	\N	\N
0e09636e-15ea-4eac-aaa9-af64fdbf74ff	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	12fdc969-0577-4ab1-abfb-f6e1118e0971	2024-12-21 17:12:07.968533+07	\N	\N	\N
99a868f5-f503-4349-b5c4-76f280335029	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	49143f05-22b3-49ab-a04f-3c47e5935020	2024-12-21 17:12:07.968611+07	\N	\N	\N
dd26cfe5-db11-495a-a12a-e6b0f96c2fb4	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	c473649b-9d48-41c7-a159-db9658d232ce	2024-12-21 17:12:07.968687+07	\N	\N	\N
c6e90bfa-6656-4498-a75c-d0e714e80e6c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	fe5a58b8-945d-4b95-a5a5-25a0f3024974	2024-12-21 17:12:07.968761+07	\N	\N	\N
19e604a4-65a1-4473-aadd-72123308d9e6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8dc6191d-5fcf-4398-b4e6-f4862894c357	2024-12-21 17:12:07.968837+07	\N	\N	\N
9c6ed805-0247-4f7c-ac29-f5b44d0c702e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	53a427e6-827d-40b9-bd81-f277fe5cb3a6	2024-12-21 17:12:07.968914+07	\N	\N	\N
c31f5f4d-d26c-417e-b017-d809efb82177	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ae44d530-e898-4989-b736-0d81e34ca308	2024-12-21 17:12:07.968988+07	\N	\N	\N
f503d1a0-88de-4f27-8676-4bd300781591	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	81a68b57-1e1e-441c-9bc0-9d8155da1bc0	2024-12-21 17:12:07.969063+07	\N	\N	\N
e5164829-7fc3-48ef-a2f4-673586cc4ceb	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	dad17cdb-8772-4ae6-8eaa-b455c2e29a2a	2024-12-21 17:12:07.969138+07	\N	\N	\N
50b76296-ee0b-4838-985b-5a33892b70db	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	eb4ed131-e751-4152-b123-9ddf47f4d508	2024-12-21 17:12:07.969212+07	\N	\N	\N
2d9ea389-ffca-4e15-860c-ec43805a164b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a9edf945-e754-4034-9853-d8673497412c	2024-12-21 17:12:07.96929+07	\N	\N	\N
f1801a1f-ba4d-4c0e-8518-3f9dbf7b2576	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	afb3fe61-7ab1-41d8-b76f-3ae1467a202c	2024-12-21 17:12:07.969384+07	\N	\N	\N
3fb601b4-4683-406c-9b10-41d9ff261676	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	efd911f0-f4da-4056-b65d-83cf6af6caaf	2024-12-21 17:12:07.969462+07	\N	\N	\N
e9ec8aac-7408-4e9f-877f-9bf430b5d421	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	df18c5ce-1eed-4464-bc2a-2bee5e5a8a10	2024-12-21 17:12:07.969543+07	\N	\N	\N
2487d1bc-bef6-4fd6-8b81-814a668858c2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a43bc6ea-726b-443d-a425-573fe9ee6f78	2024-12-21 17:12:07.969623+07	\N	\N	\N
1fac0ef7-f0a4-4c2c-8b02-56f91a5369bd	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4c25d5f2-2d0b-4963-9810-bf85cbc87b4b	2024-12-21 17:12:07.969699+07	\N	\N	\N
5aacfd2f-e1e1-45a2-b6ee-1f691243f4e7	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9b159edd-651e-4c5f-8ee5-f3002eb44604	2024-12-21 17:12:07.969778+07	\N	\N	\N
2742f2f2-d5b3-4c1f-b820-ab524321ad6f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	92667a27-c265-4d4c-9afb-6f61254f848a	2024-12-21 17:12:07.969851+07	\N	\N	\N
b88edec4-e4e1-461a-9254-ae66f85658e5	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f6791fb6-2c9f-4b23-bac2-59344eac84d5	2024-12-21 17:12:07.969927+07	\N	\N	\N
814920a2-fedb-40eb-bb41-19ff76076653	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	7fe9bb97-1594-4254-a7d1-c0d912a332f3	2024-12-21 17:12:07.970009+07	\N	\N	\N
4f66224a-6566-4cd4-995f-73c44731aca3	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	de6f4122-8ebd-4e2c-894c-66adf3030bbb	2024-12-21 17:12:07.970079+07	\N	\N	\N
8fbe41f0-12d9-4675-94b6-37cd6b941543	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	7073632d-7b17-4028-af0c-b8c8601e81c6	2024-12-21 17:12:07.970155+07	\N	\N	\N
867b8d97-6635-42cf-86fa-235ea706d1de	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9de9e4b9-a8b2-4a00-92c9-a989eb35a3fa	2024-12-21 17:12:07.970262+07	\N	\N	\N
b9964a0a-72bb-4908-93e8-44619a9474d8	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	183d6e6d-92cf-4c37-88f4-31733e64d93b	2024-12-21 17:12:07.970368+07	\N	\N	\N
84e24743-c083-4a59-9223-e176f4c2bd95	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4fe5748e-7884-4d70-9951-61c339d63dc3	2024-12-21 17:12:07.970478+07	\N	\N	\N
47c10d22-761c-436e-9c2e-3667c3efbf0f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	295627c9-4ec3-4510-87e0-4388c7a1e878	2024-12-21 17:12:07.970584+07	\N	\N	\N
afe14704-47f5-4da8-a289-6c78e79c096f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8c600cf5-b66b-4f8a-9940-d8e2eec53076	2024-12-21 17:12:07.970692+07	\N	\N	\N
dc8c3c33-498f-45bd-b7e8-af2de9ca3ca3	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d72a0d82-e2ce-4c66-b800-5713c42b4e8a	2024-12-21 17:12:07.970809+07	\N	\N	\N
72d3d1ce-c130-435b-a9b7-f73eb3f8bc5f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3f283384-fd12-4c24-bb15-8a2a57aaba06	2024-12-21 17:12:07.970913+07	\N	\N	\N
e7feaed7-caa7-4318-9f0b-4aea54c59381	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	7fa95635-d3dd-437a-9140-d7532f70fe89	2024-12-21 17:12:07.971016+07	\N	\N	\N
dd374af2-626e-4006-914a-621b3acb6920	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	248f98e3-92a6-43be-b2d4-7fcdb2d7017a	2024-12-21 17:12:07.971117+07	\N	\N	\N
94320642-d2d3-4fc8-87cf-818194d43545	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	25d9fde9-ddd8-44ed-b5d6-4a1a8d6bebe5	2024-12-21 17:12:07.971222+07	\N	\N	\N
1e3291cc-64e8-4d43-99c7-58e62b13c8db	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	873ffdc9-373c-4e2f-8638-fcf6033c6fa3	2024-12-21 17:12:07.971325+07	\N	\N	\N
bf9b6775-a7d8-4ce8-ba14-6c2f31404b96	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	53c4683b-9847-4b6b-81b1-ae74f08381d5	2024-12-21 17:12:07.971432+07	\N	\N	\N
3880bf58-c357-49f7-9c1f-4dc87c6b7429	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	bc54bcb1-62d0-414d-b002-c6afaee793fb	2024-12-21 17:12:07.971532+07	\N	\N	\N
13a3489f-3796-4dd4-a46d-94cc57876654	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	33124a71-d85e-4c40-8de9-05e3a1cf4915	2024-12-21 17:12:07.971639+07	\N	\N	\N
7f092b36-284b-4479-a509-c9f561fdb5cb	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	aecfad3a-d57b-4433-9a34-331768c37f37	2024-12-21 17:12:07.97174+07	\N	\N	\N
ff60f1d4-9577-4047-ba22-0a10263aba2d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	df72d8d4-5bec-4c60-84fa-a8f6e6e6d73f	2024-12-21 17:12:07.971833+07	\N	\N	\N
d8c13455-d91f-491b-b6ef-2c1601061559	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9db0f8a6-02ad-4387-a886-9e2a885639d4	2024-12-21 17:12:07.971934+07	\N	\N	\N
2f200d98-20cf-4a01-8861-8e0dade74d76	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	de1cb67c-2181-4fe5-be17-c8553f9db10b	2024-12-21 17:12:07.972034+07	\N	\N	\N
e3ef429d-1704-4f76-a8ac-3ed7e7636b7a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	477d1f11-eebf-4172-ae7c-5edd580a4b86	2024-12-21 17:12:07.972136+07	\N	\N	\N
95fc8638-dd95-43f6-a291-6d2b56f89b98	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	def85959-53d5-44f9-ba9f-629950a7bbde	2024-12-21 17:12:07.972239+07	\N	\N	\N
1833ebf4-1557-4281-a4c3-53f93966be26	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	af4c673e-8b57-444a-b279-730a406ff2d9	2024-12-21 17:12:07.972341+07	\N	\N	\N
76a8769a-22d0-46c3-855b-8fd0161f121a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8619cf53-a5c1-4d5c-8136-cec5ce4c042e	2024-12-21 17:12:07.972446+07	\N	\N	\N
f1429083-66e1-49de-a2b5-7ccd052e550b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5e9e14cc-0194-49fb-9bfb-d7b40891d308	2024-12-21 17:12:07.972553+07	\N	\N	\N
bb0c3721-7cb4-4219-b324-5f3d720cecaf	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	da0e0139-73fb-44f5-8cf9-947c27d0a63f	2024-12-21 17:12:07.972651+07	\N	\N	\N
bd789f64-7208-4347-8f41-7c7bb4f291cb	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	62574dd9-0d67-4dee-9725-f2cc31c888a2	2024-12-21 17:12:07.97275+07	\N	\N	\N
89f02abf-68c3-4ec4-81fe-7ff4ea322752	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	c147d46f-ec09-4ad0-a756-c72b5327ee42	2024-12-21 17:12:07.972858+07	\N	\N	\N
52564ef6-4444-43e3-bac0-07a736837037	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	eb0b3d0f-0b4e-46da-ace6-af974e484e3e	2024-12-21 17:12:07.972959+07	\N	\N	\N
96da4fd4-1675-4724-bdfd-58d194a34cd8	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	53790c5d-f393-4640-91a0-c1ccd5fa16ce	2024-12-21 17:12:07.973062+07	\N	\N	\N
5518011f-44df-47d0-9935-8834f7a544e0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8e70f9ca-35ba-4662-acb8-14b864d22d1f	2024-12-21 17:12:07.973164+07	\N	\N	\N
e2a8657a-043a-4c89-a725-8e502450d61d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0c8f6f30-a361-46a7-ab9d-9f1120212194	2024-12-21 17:12:07.973269+07	\N	\N	\N
4762d7e3-0dbb-4df7-aa99-15d15541fcf7	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	c3f58026-2523-42cb-991b-67be4ee726af	2024-12-21 17:12:07.973372+07	\N	\N	\N
e25ceb60-e500-45a0-acc3-91395b91d613	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1555ebfb-7800-40b1-9924-6ee17ad27eae	2024-12-21 17:12:07.973476+07	\N	\N	\N
f6cbf281-ff70-422e-b28a-82c7653d9ec4	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0d1ee5b1-3871-46b4-af1b-2467480d1e7d	2024-12-21 17:12:07.973565+07	\N	\N	\N
a368d9ca-da22-46da-bacc-e8e1e3f6ed3e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	186466e0-6f43-4998-912f-66da00c900da	2024-12-21 17:12:07.973765+07	\N	\N	\N
a1f5d119-64bf-49a2-a1e1-e7582bed7fe0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	848217f8-8eea-4538-b573-4336b64f2adc	2024-12-21 17:12:07.973869+07	\N	\N	\N
08298283-40cf-4321-bb81-60fa212caf40	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e2525a15-4eeb-4002-b00f-3c58d555ae17	2024-12-21 17:12:07.973968+07	\N	\N	\N
2bfd4d2b-6dfa-4209-b20e-d607c56ecf72	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	29828bf7-bf51-4c9d-b50b-d177429ca23c	2024-12-21 17:12:07.974058+07	\N	\N	\N
ee1fda27-7045-405d-970c-71b7c4de2e97	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b4906e4e-2610-48c3-a2d1-83749b205796	2024-12-21 17:12:07.974164+07	\N	\N	\N
7e994d52-cad5-402f-b32b-afaf7f98bdcc	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	76c6528f-a29a-4fc0-992a-eeadff6f87ca	2024-12-21 17:12:07.974264+07	\N	\N	\N
831897c8-825b-43d3-acac-fe23f618b053	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	17d45922-813a-49d2-b393-59e70926cf55	2024-12-21 17:12:07.974366+07	\N	\N	\N
0c61a2b8-ffab-42c6-8552-2d0ecfb8d40f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5b8b3e99-1bc6-4ec8-896f-6b0d87a6e59d	2024-12-21 17:12:07.974471+07	\N	\N	\N
4d75fe5c-72d8-46b2-922a-2d874d31beb1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d00bba07-2595-4089-b8a3-9921e360fe72	2024-12-21 17:12:07.974572+07	\N	\N	\N
f273cc68-def8-41c5-9878-6d2dc1783641	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b47b36f9-d86a-4fcf-9623-dbcadb7013a1	2024-12-21 17:12:07.974679+07	\N	\N	\N
12d4dd62-3c1d-4ba3-b484-7592aa9416f4	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f0652316-72f0-4f48-8200-202448fe48d5	2024-12-21 17:12:07.974781+07	\N	\N	\N
d7acc17f-2075-40b8-ae4c-909fd5ccdfd3	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	69b9c138-6938-4c48-a5aa-274b66e2dffb	2024-12-21 17:12:07.974887+07	\N	\N	\N
a436adbb-d04b-4682-bc5a-29ddc378f430	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5bf341bd-0181-44c9-90f0-d0f23d1f0453	2024-12-21 17:12:07.974987+07	\N	\N	\N
22b9f7f5-7be1-4bef-8d91-22e8c3d564aa	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	be1ef744-ffa7-4006-9eef-143bc0cc3f3c	2024-12-21 17:12:07.97509+07	\N	\N	\N
9841175a-d621-41db-8d75-3a1277f16116	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f7f48461-be6c-4c39-b558-7a51f5d0cea5	2024-12-21 17:12:07.975193+07	\N	\N	\N
1b012563-601c-46be-88cf-76bcc9d324fc	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3a484d24-6165-4e16-a45c-e559dcc5dad1	2024-12-21 17:12:07.975286+07	\N	\N	\N
63645489-8b72-4695-ae5b-73342a6cb307	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f9c17cc4-e97f-47e3-bc87-57de01bc96fd	2024-12-21 17:12:07.975386+07	\N	\N	\N
316a8531-f611-449f-9c12-3311bb25e0b3	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	051ae649-fcf3-4cc4-a048-dca057feb074	2024-12-21 17:12:07.975488+07	\N	\N	\N
50ba9915-2883-4a8b-9acc-8fa60703888b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3084a8c9-ca3f-4427-a432-2978d24825f8	2024-12-21 17:12:07.975591+07	\N	\N	\N
bc89d4db-bfdf-4784-adef-b52f52db0d7e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	cedfe680-3649-4055-b11a-673ef6bc6dac	2024-12-21 17:12:07.975693+07	\N	\N	\N
b23375bd-e600-460c-bf2f-fbf5bf4fc032	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e85dfa6a-4fc3-402c-b5db-c4ad7b487cb7	2024-12-21 17:12:07.975792+07	\N	\N	\N
4ecec375-2751-4066-b06f-c2f53b153ac6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	81b511d3-6529-4109-9dd9-7e37371fda75	2024-12-21 17:12:07.975895+07	\N	\N	\N
8597962f-c7d8-4e53-8f88-56e20769b206	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9a364196-d812-4a7a-9f02-82bb4bffa64a	2024-12-21 17:12:07.975998+07	\N	\N	\N
3d473ce3-1cf2-478a-b917-58cb76074efe	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	db8d01b0-b86a-441a-a9ca-2631dc7a1b97	2024-12-21 17:12:07.976102+07	\N	\N	\N
b9b9144a-b9a2-4c27-bdcb-9efc5ba06be0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	6ab5acc6-9e59-4404-ba87-bc3aaaa98446	2024-12-21 17:12:07.976198+07	\N	\N	\N
957a7ef9-220e-4778-b3de-b592bfb627f2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	cd7f8ce8-c474-4add-b82a-804236251eb9	2024-12-21 17:12:07.976296+07	\N	\N	\N
9812f133-f930-4da7-b0de-6436bd21e465	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	968439e5-68ec-47dd-a42f-3cc9a072156a	2024-12-21 17:12:07.976398+07	\N	\N	\N
8e153947-261d-4bd4-897d-f5256fbbd70f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e2bb140d-182f-49f0-a413-ebc10cc947f5	2024-12-21 17:12:07.976499+07	\N	\N	\N
8caaccb7-ebbf-4a32-a896-ebeeaf855f08	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	bd4577b1-5492-4b67-82df-cae65061c14e	2024-12-21 17:12:07.976601+07	\N	\N	\N
7abc8476-f4af-4718-8c3c-768ce072c072	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	c4993797-96dc-40e6-8f02-bb9edf86e1ce	2024-12-21 17:12:07.976702+07	\N	\N	\N
11d8229b-b96a-4593-b0d7-2605d31e36c7	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	7365f752-c37e-4520-a1c3-32406817f21e	2024-12-21 17:12:07.976804+07	\N	\N	\N
759cbb2c-3c26-41b7-8987-d09ddc598b32	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1aedb564-a280-41b7-9234-8d6bcee75bc3	2024-12-21 17:12:07.976906+07	\N	\N	\N
301b5cb9-364e-4f1f-9ac6-c2952afca3ac	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3055b67a-ebaa-4948-9bd9-d72a2a259c79	2024-12-21 17:12:07.977013+07	\N	\N	\N
14cb327e-7b38-4d0b-8759-ac853f531163	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	563596f8-2aae-459d-ab53-3d4c1df656ae	2024-12-21 17:12:07.977115+07	\N	\N	\N
8dc029b7-0616-4011-8fdf-5ab92c06c42a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ed93dde8-5dc5-4b27-8ea4-396c1babfd77	2024-12-21 17:12:07.977213+07	\N	\N	\N
f1c84c26-d46c-4e3f-89b3-a401ec4ecf9c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3a2f7112-de3a-40b6-89dc-bf77dd3cd495	2024-12-21 17:12:07.977314+07	\N	\N	\N
75d79df1-becf-4e2b-bd4a-595bb2811ba6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	629fb22e-33bc-4714-a9ef-f2fcb1260aa4	2024-12-21 17:12:07.977418+07	\N	\N	\N
a44ba82e-0939-46ca-9e42-1c0792b26522	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1a013165-bda8-4e3d-b1bd-44629bdfef60	2024-12-21 17:12:07.97752+07	\N	\N	\N
761c2e46-1898-4a53-b06c-e3519336102c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	45a52491-47f0-428a-8346-de6867a735a2	2024-12-21 17:12:07.977622+07	\N	\N	\N
a591f38f-114d-4138-a335-35ef5c33cf6d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	c7d42c50-c8cb-463a-9f9f-22d53638ff1f	2024-12-21 17:12:07.977724+07	\N	\N	\N
e504e842-efb7-4a0a-9e57-acd488bad9df	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	082461c6-aa15-4c33-9d5c-b70524202ea5	2024-12-21 17:12:07.977828+07	\N	\N	\N
ee672c80-58f0-4d2a-a4c6-5f7f571011cc	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5516713f-12c9-4906-bb4e-a8713d1baad8	2024-12-21 17:12:07.977943+07	\N	\N	\N
2797edcb-57c1-47f8-a9ee-4b49f035b5b4	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	22b1acc4-d5d5-4197-a04b-a811255e0bcb	2024-12-21 17:12:07.978042+07	\N	\N	\N
0e57ea0d-f61a-491c-92b0-9222b651a016	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	cb0f28ae-4b19-473e-af67-f6c6acc53c2c	2024-12-21 17:12:07.97815+07	\N	\N	\N
33242273-4600-4ccb-b2d8-c240a984e5f5	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	27082c11-ff2b-4e1b-b98b-db28b3493d9a	2024-12-21 17:12:07.978259+07	\N	\N	\N
bf8f1a2f-ac15-4642-8a31-68b85918284e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e9ee6a9b-7e47-412b-9789-93733c63de76	2024-12-21 17:12:07.978362+07	\N	\N	\N
b356438d-0b0e-43fa-b8ac-132f057753f4	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	c68a5035-d120-4ef7-8775-92de661771dc	2024-12-21 17:12:07.978478+07	\N	\N	\N
14bb13e1-8160-4a43-b914-d9d92bce6ab4	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	76f3110c-7bad-4b89-8007-81b624dd7521	2024-12-21 17:12:07.978584+07	\N	\N	\N
71f5c7ed-0a68-47c6-89c2-521642fb31b1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	66559272-7c63-49ab-98af-fe555c2173ac	2024-12-21 17:12:07.978693+07	\N	\N	\N
580f28fb-0745-4dc6-a756-14c58b78adab	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	bc5b858e-7475-4786-a821-3e5bd55255ad	2024-12-21 17:12:07.978798+07	\N	\N	\N
03d8ec83-303d-4c06-a931-d97d88d1cb80	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1a7cd057-859d-47ee-98be-5be24924da7e	2024-12-21 17:12:07.9789+07	\N	\N	\N
1815bbad-4f41-419a-a9cd-8f05b20e90de	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	bd7cc76d-6530-419e-b937-04d4772a80ef	2024-12-21 17:12:07.979009+07	\N	\N	\N
f7079d3d-3514-46bf-9b15-9e512ffb3550	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	bc976241-e89a-4965-bab6-7b7b145187b5	2024-12-21 17:12:07.979118+07	\N	\N	\N
2da22193-3ea7-4ac3-80a4-b100e1555adb	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5a9b956c-fe87-4488-8c5b-7be8ad7f9430	2024-12-21 17:12:07.979224+07	\N	\N	\N
f25b06c3-80b7-4e1b-9f90-b93973163664	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b480972f-aed9-4923-813a-a974d9db78a9	2024-12-21 17:12:07.979336+07	\N	\N	\N
29543284-fdcf-4911-aea6-4dffb2c9b44b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	650c0491-7b51-48c8-8ca9-4b4aed41079e	2024-12-21 17:12:07.979446+07	\N	\N	\N
33fe1afd-1d60-4e5f-9eaa-689840348ae9	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0fd92e44-fb17-4f83-9ad5-50b1735da14e	2024-12-21 17:12:07.979554+07	\N	\N	\N
c882bd10-d9e5-4eea-824a-224b68a8a6a2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	2930c520-d831-4609-89c3-c876c8f6d6d8	2024-12-21 17:12:07.979655+07	\N	\N	\N
f9d54f7c-758e-420a-8634-99246c0665fa	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4d5f5c15-d224-4652-b983-473ad8b345ba	2024-12-21 17:12:07.979763+07	\N	\N	\N
4f4efb32-4451-4ba6-a34c-ca010fb07492	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e406ba0a-c9ec-4c3d-a00b-2dd292fb672b	2024-12-21 17:12:07.979871+07	\N	\N	\N
03328ee2-1119-41e9-af62-f7944e541181	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	29c3c47e-a5ef-4e46-83ad-353a08c30dfa	2024-12-21 17:12:07.979971+07	\N	\N	\N
6b0dd58e-915f-4f77-a85a-0d5693338e2f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	956595f0-d6f4-4b3e-a52c-39748f7ec529	2024-12-21 17:12:07.980079+07	\N	\N	\N
72950dc4-293e-4e7b-9141-8c28e3b89555	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	c05a3dda-6168-4dec-92cb-d8b61c9a0a5b	2024-12-21 17:12:07.980189+07	\N	\N	\N
b621e80f-b82a-4f34-a8e3-db6124d65db9	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	183e54e5-5bed-4b56-9f83-96073c363eec	2024-12-21 17:12:07.980293+07	\N	\N	\N
4e33d324-af6e-4e69-8455-bd0983f2b9a0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b338e127-e330-476e-837d-211131a34d85	2024-12-21 17:12:07.980385+07	\N	\N	\N
7ebbfcbf-cbe6-4644-85d7-2896b766c153	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b6798d49-3ad6-4088-882b-f786d113717e	2024-12-21 17:12:07.98049+07	\N	\N	\N
fe2b5cc0-3891-4b2a-870b-017c9a626b9e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a32ea23f-6f3d-4528-8b50-a7bba6d77bf3	2024-12-21 17:12:07.980589+07	\N	\N	\N
d3408162-7fa6-4b74-8a37-3ac1255989b8	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	fa425cdc-5803-4fca-8c4e-47c18dbaba62	2024-12-21 17:12:07.980695+07	\N	\N	\N
de88fda7-11d1-43b9-9d82-4a99ad16079e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	8226fd35-c35c-4df9-bc82-73969401a1cb	2024-12-21 17:12:07.98082+07	\N	\N	\N
757469e8-902f-403c-97b6-485c595a1da3	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	7cb0bc9d-d12d-4627-893e-686970e6f07e	2024-12-21 17:12:07.980925+07	\N	\N	\N
ccf64f2e-0a80-477a-85e1-32febe7b6d15	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9e7d4826-f241-4462-b17f-412740d52d48	2024-12-21 17:12:07.981032+07	\N	\N	\N
ec93cc19-6532-4669-9d73-ceee49fa91ea	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d0dcead7-bf5b-416a-9b7a-8b078055edfa	2024-12-21 17:12:07.981147+07	\N	\N	\N
8af4ef02-69ff-418c-8d9c-cf9c5523944b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3a438425-4e7f-4bab-b5c0-814a62a9fdaa	2024-12-21 17:12:07.981242+07	\N	\N	\N
d4254fed-3197-4eb0-b005-813182551848	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5191fbe6-2f0a-480c-b2fb-68d6e60ff319	2024-12-21 17:12:07.98134+07	\N	\N	\N
4823577c-d9c7-4c0d-b894-7ab4177b3456	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5312f354-a8c7-4e21-ab2a-c0e9cb05e9f6	2024-12-21 17:12:07.981441+07	\N	\N	\N
d5d3eb9e-b6de-4b57-b910-a6fdcfe8b070	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a0ceb6ba-44ba-4e5e-b811-572573d7500d	2024-12-21 17:12:07.983186+07	\N	\N	\N
31d3193e-bb2a-44d3-923e-5fde25af075f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	508e18e5-7a6b-485e-a634-b8e1aefb1826	2024-12-21 17:12:07.983301+07	\N	\N	\N
60b36d71-90a7-4e13-9e55-81f767e2226b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0df5a33b-6b62-41e3-99c6-b56b680d1c1e	2024-12-21 17:12:07.983406+07	\N	\N	\N
54fc8469-e234-4646-ad7d-7dd386ac255f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9b894c71-b2ef-4d54-b726-c790166aa5de	2024-12-21 17:12:07.983513+07	\N	\N	\N
877a3c1a-3019-400f-898f-31a2513c91bc	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ede7b8d7-6676-4118-863a-009117cad2f5	2024-12-21 17:12:07.983632+07	\N	\N	\N
c4f4a5a8-1b14-4028-a5be-28c84318d741	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5994f45b-8739-4cdf-a9e8-5c44156add97	2024-12-21 17:12:07.98374+07	\N	\N	\N
e7961b0d-526b-4164-b239-cd5c2ac77936	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	54e90143-9044-4c20-b1c5-34394dfd504d	2024-12-21 17:12:07.983849+07	\N	\N	\N
302ff8ee-3911-437a-96b3-d12dc15b366f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	102bce0f-3fdb-4cf2-b2f3-787dd92cc8f0	2024-12-21 17:12:07.983953+07	\N	\N	\N
3859d7db-ce5e-4e00-bbfc-0bae52c7ec14	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a8163a77-c5b9-4265-9028-15fa0ebd3f90	2024-12-21 17:12:07.984072+07	\N	\N	\N
cd31b694-6253-47f6-93b3-e3b2285d0e1a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	656f267d-6aa2-46a4-988d-35728839820f	2024-12-21 17:12:07.98417+07	\N	\N	\N
2a04f518-4a12-4f55-8fbc-1e1c593d66d9	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	13d6ef00-bc28-4a31-8d79-2f960942bf86	2024-12-21 17:12:07.984263+07	\N	\N	\N
ca397e1c-c9c7-45f1-9706-dd2731fd06f0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f0a340ac-93be-4aa3-a3ea-f46639ec62e3	2024-12-21 17:12:07.984369+07	\N	\N	\N
fc704384-f6f8-4e5b-bf05-c940ef193c1d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b4bf6902-7f2d-4028-9e27-1b7e9fafac0c	2024-12-21 17:12:07.984462+07	\N	\N	\N
07186633-7a7f-4af8-9482-9a21833fc763	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	cac70314-03bb-4a0c-8aa7-5bbac09054b3	2024-12-21 17:12:07.984562+07	\N	\N	\N
229c724e-36ae-4252-80af-42700f7a1b9c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	c2c02a88-6ba2-4658-a95e-7c7adfa789e6	2024-12-21 17:12:07.98466+07	\N	\N	\N
edf1067f-37a6-4e9b-9fd0-da8eb32c7e15	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	6594a630-243f-45ce-9168-62c130716c2e	2024-12-21 17:12:07.984761+07	\N	\N	\N
395f90a0-f2ce-41c8-8c2d-5b469badb328	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f0ea7449-a1df-4b46-8806-631d71dd0dcb	2024-12-21 17:12:07.984862+07	\N	\N	\N
d092da4a-f8d6-44a5-acde-4fc5f956b3ef	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	9c4be4c2-fc3e-476c-8205-ff09702940bc	2024-12-21 17:12:07.984962+07	\N	\N	\N
f0c3d068-7736-4235-8c71-9d27e27c740d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	2db598a5-28a1-402e-a94f-f6262154f54e	2024-12-21 17:12:07.985066+07	\N	\N	\N
bd241aa2-7da4-477c-9aac-dd42c792e801	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	59f436b5-4fde-4f00-933c-a86be0edf80e	2024-12-21 17:12:07.985168+07	\N	\N	\N
81326a0e-72c0-4963-97a0-bc033678f47b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	cee58102-21a2-4238-8937-0537d3909b18	2024-12-21 17:12:07.985269+07	\N	\N	\N
98a7c517-69b7-4501-a361-c87254cd2d1b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e8c3b29b-0cc7-4f2f-937d-fa8fa0cd54ad	2024-12-21 17:12:07.985372+07	\N	\N	\N
340414bc-94dc-47f5-bfd0-ee9ae5154939	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	2c087dba-457e-4121-9196-2330328e6b23	2024-12-21 17:12:07.985475+07	\N	\N	\N
748df7c7-74ad-4e84-9db4-77d510d41e56	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	cd0e5903-6a43-4887-8a2e-42d20b5ca7f6	2024-12-21 17:12:07.985583+07	\N	\N	\N
b436144d-6365-462c-9f2e-9c91c22f3ec3	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	76909d90-287f-4990-b22f-57651432b853	2024-12-21 17:12:07.985684+07	\N	\N	\N
a52396ce-a99d-48c5-a19c-8bdb9e163ce3	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	680c3593-3012-44e9-8a2e-e104ac1a9761	2024-12-21 17:12:07.985785+07	\N	\N	\N
5d7181ec-6040-42d5-a346-0149891f37fd	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	fcbe4a73-4a70-48b0-b083-80a55c25344d	2024-12-21 17:12:07.985889+07	\N	\N	\N
3df991c2-c3df-4606-9416-ed4096de5d78	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d4316404-4cab-46f9-b1f5-9ae2042b3d1e	2024-12-21 17:12:07.985988+07	\N	\N	\N
85bfd4a9-9216-45e2-8bc5-dcb1e1e357f5	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a6b3c88a-4ae2-4218-9138-b353972e6b0c	2024-12-21 17:12:07.986094+07	\N	\N	\N
f7745bff-2cce-4d57-acab-99e2770bb1c8	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e3532bc4-60f6-4216-adb4-f373bdc7c77e	2024-12-21 17:12:07.9862+07	\N	\N	\N
dd40e03f-5275-4925-9539-f2946b0e39ef	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ed21e111-3574-4049-93ce-0de115f8bef7	2024-12-21 17:12:07.986299+07	\N	\N	\N
945e5ed3-1d13-47af-990b-aedc7b41a172	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f32d944a-4de5-4843-9b1a-8ab2169d432e	2024-12-21 17:12:07.9864+07	\N	\N	\N
ba872b5c-ab65-4871-9e52-de637e716b0f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ee19f59f-fd80-4b4e-b53d-a8e03628c7a1	2024-12-21 17:12:07.986502+07	\N	\N	\N
4dc59d1b-ec08-4ac8-829f-daf200d3d0a5	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	834fb5db-d0e3-4e5b-b821-ebf2c11d4a7e	2024-12-21 17:12:07.986603+07	\N	\N	\N
9e55def4-6dfd-4fb0-b35a-9d073567c246	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	65d0fc99-e014-434a-9fc0-292ce2ca679b	2024-12-21 17:12:07.986705+07	\N	\N	\N
c6c876b0-2e6f-467c-bff7-7b8e15ffbf7f	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	4d5d24d1-973d-4686-af21-a8ee07ab9a57	2024-12-21 17:12:07.986807+07	\N	\N	\N
37cea322-d1e3-45e4-96a3-12cb1c5af977	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	38c8e67b-682b-4209-945a-56839ee66497	2024-12-21 17:12:07.986909+07	\N	\N	\N
53c75570-00eb-414e-ae5b-5e5cff6a3c18	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	3d0748fb-7b62-4c6a-b130-ac7226a54fd7	2024-12-21 17:12:07.987006+07	\N	\N	\N
b98d9d18-eb0a-4496-bd3c-e034d32e3521	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e245c6b7-b606-402f-9209-83c930e67086	2024-12-21 17:12:07.987108+07	\N	\N	\N
aac3fd36-f348-4a82-80d6-45b148d72ed2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	090a0b7d-2503-407c-88f6-e4adbefe16ea	2024-12-21 17:12:07.987211+07	\N	\N	\N
06b03714-c2d4-4e96-aaec-7e3b8d5609fc	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	6015153b-83a5-4a5b-a091-423e7b1dfd8c	2024-12-21 17:12:07.987314+07	\N	\N	\N
02496657-4858-49d5-9662-c13a8ec04977	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a251cb08-dcff-48f1-aee1-8492d39cf2b8	2024-12-21 17:12:07.987415+07	\N	\N	\N
f292f527-d736-4e21-ab8a-dd6a25c6d4a0	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b64e5503-d8d9-49fc-8d2d-a9dbfc4785f7	2024-12-21 17:12:07.987517+07	\N	\N	\N
3ed4b2de-d982-462a-8331-047c8cca8e74	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	54f9d8a5-ff3b-4b5f-a6a1-2068755bea67	2024-12-21 17:12:07.987617+07	\N	\N	\N
36140ee6-f1c7-4c3a-86c8-e65e8bee520e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	cb43e4f0-7ebe-4d30-8d19-7877f7eb966e	2024-12-21 17:12:07.987715+07	\N	\N	\N
32441f6e-7233-4967-adee-27f28fb4d7cb	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	badb75c9-b03a-47ce-a446-d920c56fa9e2	2024-12-21 17:12:07.987816+07	\N	\N	\N
e05004a2-09d6-45a5-9d3c-ff9dd0df8bf2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	83b81d05-f8df-4f45-aad0-65ab30aba2f8	2024-12-21 17:12:07.987922+07	\N	\N	\N
500f8ec5-7a67-40ef-bd40-2d566f7e3914	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	77d671a0-4037-4267-b533-616ef69a967d	2024-12-21 17:12:07.988025+07	\N	\N	\N
894f8f94-8eff-4a1e-b9b5-d111e754a496	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a770cf65-f9bf-4418-8493-f107d2500d6e	2024-12-21 17:12:07.98813+07	\N	\N	\N
d3d2a120-6e9c-4e1c-9e4b-f2900017b7c3	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	7ada2880-1b7a-4a48-bcc6-0b8668d5251e	2024-12-21 17:12:07.988246+07	\N	\N	\N
8fffa3f5-9587-4790-8462-89fa09a8540d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	94f37ab5-4e7b-4ce9-a723-8e100400657b	2024-12-21 17:12:07.988346+07	\N	\N	\N
9bf5b804-8851-4d42-9415-2ea07d3ff7d1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	dd4091e8-e6d3-40ab-bba8-a871f9c5a4c8	2024-12-21 17:12:07.988446+07	\N	\N	\N
a27cae81-105b-4eb6-85f0-2eda1bd92106	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	743e1605-f448-439d-b8b9-fe6b0ee51d51	2024-12-21 17:12:07.988535+07	\N	\N	\N
e3904b93-94e0-4c48-b161-13b2fdc602bb	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	2403e51e-1e8a-4b65-9b37-3aa532d36d0a	2024-12-21 17:12:07.988637+07	\N	\N	\N
8051a4f7-1353-4edd-83f0-8fda3c196f00	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d82ff157-9e2a-44b5-9db8-9c5d27a4b6c1	2024-12-21 17:12:07.988738+07	\N	\N	\N
e829c96b-e53e-475f-bf61-a4085e9cf58b	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0127cbdc-b74d-4229-9a9d-0d3982c762ce	2024-12-21 17:12:07.988838+07	\N	\N	\N
14ffc9df-73ba-4bcd-8cff-4dbcf5582f22	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	b058e764-c4c5-4990-9b5b-48bccbeab186	2024-12-21 17:12:07.988938+07	\N	\N	\N
9396a43b-b790-4850-8349-ef2dc594d9f8	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	6f4acda6-a14e-411a-b546-7adf6895138a	2024-12-21 17:12:07.989041+07	\N	\N	\N
46203993-5f60-45ed-8ef1-9b62768d78f7	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	24963ebe-78af-4bd3-85b2-3c9f404c745f	2024-12-21 17:12:07.989148+07	\N	\N	\N
6155c087-0b51-4ae9-a6dc-c10daf20f662	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	0404bbcc-25d1-4d8f-946e-7a329ba86d56	2024-12-21 17:12:07.98926+07	\N	\N	\N
8bba07b6-4713-4d40-8d17-fcae47b43141	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	cb41be16-e24b-41e6-bae6-7292013d686f	2024-12-21 17:12:07.989378+07	\N	\N	\N
8b7219c4-98b3-4682-8984-348c74916b32	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	89262c3d-f897-47f8-a720-1aa19b9e67bc	2024-12-21 17:12:07.989483+07	\N	\N	\N
a690d488-2bbd-461f-ab92-ca83cc49c51a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	af874ccd-33ce-4db4-a8d0-73a474ad775e	2024-12-21 17:12:07.989592+07	\N	\N	\N
1dc92448-57d5-431b-9da8-83054f4881bc	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	33354926-92e5-431f-a27b-e824215b9d18	2024-12-21 17:12:07.989702+07	\N	\N	\N
83c4ca16-07e4-467f-81a8-0d57948fc354	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	db3c2089-1a32-4fd6-9a98-ad993be7c260	2024-12-21 17:12:07.989808+07	\N	\N	\N
8e053240-db0d-4005-bd10-f85405f79d64	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	50be8b31-1a6b-434c-97c3-1aa4ec8f8421	2024-12-21 17:12:07.989909+07	\N	\N	\N
96d225fc-58da-4c97-ab8e-8362ada57f0d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	cef1d390-5e47-46ac-b30c-cec41474d6f0	2024-12-21 17:12:07.990007+07	\N	\N	\N
2ac78b31-4c1a-4e7a-96ce-9a0b19999681	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	7fee13db-ad98-4ba6-abb1-39c247262cf1	2024-12-21 17:12:07.990099+07	\N	\N	\N
c1a5903b-64ff-44a8-b665-09e2f3f63791	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ab270fb1-9a86-4340-9969-65ae6b69ac9b	2024-12-21 17:12:07.990195+07	\N	\N	\N
1b6697ce-c5bd-4917-be08-aebacb3aa205	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	cb77eae7-c628-4ec3-bb5a-3cd584346231	2024-12-21 17:12:07.990294+07	\N	\N	\N
c41c6f40-9cef-4399-88bf-d82a1f0cf93a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	840f9bc9-58d4-4db5-8e01-404770f82f9f	2024-12-21 17:12:07.990393+07	\N	\N	\N
1ae4e9d1-f59c-4e3f-8a2f-d6e8802e3fa8	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	899a1a10-4b43-43fa-a577-20b05fe632e0	2024-12-21 17:12:07.990496+07	\N	\N	\N
6aa894e9-13cc-49c6-ae10-eac6ecc7fe01	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	2d6aa41e-3c80-4df3-a230-00f251b88a5b	2024-12-21 17:12:07.990601+07	\N	\N	\N
6615205c-bba4-4a95-9321-b2736caedb11	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	462bb537-4fbf-4079-9b37-0519eb55e9f2	2024-12-21 17:12:07.990709+07	\N	\N	\N
fda11a29-81eb-4bcb-a016-0835e7fae9d1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d3c218b5-cb6b-4cb1-b3a3-9423f19b7676	2024-12-21 17:12:07.990827+07	\N	\N	\N
ddbb242b-aeab-4a63-8ceb-71158c5d162d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f0c9122e-51a8-4976-b263-a13109c527fc	2024-12-21 17:12:07.990923+07	\N	\N	\N
7435a280-09a3-446a-bc56-dbf413316b7a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a70564bc-e642-416e-99bb-982c3e764147	2024-12-21 17:12:07.99119+07	\N	\N	\N
dac99c39-9ba5-42f5-9f5d-c994c373c110	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a356265f-0377-45e9-b09e-fa69f8b07957	2024-12-21 17:12:07.991297+07	\N	\N	\N
7d8fc315-1dca-4d9c-a611-0e06a40601b1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ea35900d-6326-49fa-869f-1ceca32c89b9	2024-12-21 17:12:07.9914+07	\N	\N	\N
6e51ceae-4550-4f96-9190-894c975b7498	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d5cd83ff-07cd-483b-8a51-648820b00159	2024-12-21 17:12:07.9915+07	\N	\N	\N
2b55bf46-46b9-40d3-b4de-b6f8fb3abe8c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	72a504a0-e236-4bc6-a272-066761ac752d	2024-12-21 17:12:07.991601+07	\N	\N	\N
08270a47-53ec-4ea0-a397-695515198a0c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d12f80c0-de74-4f9f-88cf-962c9dd42595	2024-12-21 17:12:07.991703+07	\N	\N	\N
0afe9da6-a28a-4528-a7bb-675d6ca6cc8d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d4af4a6a-6339-4076-b1d5-8c57767186c9	2024-12-21 17:12:07.991805+07	\N	\N	\N
32103b4f-bcd2-4aca-ae67-459b1da95e9d	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	acfb441d-91e3-4d27-853a-e4305f1a4a03	2024-12-21 17:12:07.991905+07	\N	\N	\N
05c5fd20-228e-4121-ba94-63b2921812c2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d54a7fc8-2a40-4634-98ce-928bf96ab427	2024-12-21 17:12:07.992006+07	\N	\N	\N
a27b1b73-9535-4b61-ac05-fc4ea438bbe1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	274e900e-e03e-4600-9fdb-aaae7827c1d5	2024-12-21 17:12:07.992099+07	\N	\N	\N
888095f2-fbb5-4513-a531-71bdb28cfe19	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	27adc29b-03fe-4084-9306-0f3ccbf8e521	2024-12-21 17:12:07.992201+07	\N	\N	\N
07432ed3-d5d9-4407-9ae9-e308917ef3fe	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	c39b5e73-ce7c-4848-8dbd-dc3a82d480f2	2024-12-21 17:12:07.992301+07	\N	\N	\N
0e6ced9e-ef09-4350-8b2a-217d6dfdb52c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	02bae530-d4a5-4924-b048-c9dee7115256	2024-12-21 17:12:07.992399+07	\N	\N	\N
6921814b-7be9-4187-9995-c229a89f4930	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	90ce1176-9995-4933-b401-59bbc4772b2b	2024-12-21 17:12:07.992501+07	\N	\N	\N
e541f5e9-7b91-4d46-8790-cf367399ada4	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	e8daf778-cc80-4eca-b2a1-434554e5e464	2024-12-21 17:12:07.992603+07	\N	\N	\N
d05a4799-7ea5-43b2-8542-ebf81f7b9293	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	ac022a6e-911f-475d-9ff0-f4cedc254779	2024-12-21 17:12:07.992705+07	\N	\N	\N
72307fc8-2a2a-4054-a2ce-25b746bf6dee	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	5285dabf-0ae0-465a-a872-6f78dae8bdf6	2024-12-21 17:12:07.992812+07	\N	\N	\N
9fde3841-1eac-45d2-990f-c0cc4447c21a	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	83c548d9-bc4e-4e4b-8c3c-2ffeac6cdf98	2024-12-21 17:12:07.992914+07	\N	\N	\N
7d5a3dae-f798-4c8e-9474-f875c3d0c9df	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	fcd37da6-c623-467a-b5e5-722cc5fe78c4	2024-12-21 17:12:07.993007+07	\N	\N	\N
94f1fe17-7705-4446-b373-949e4be8d809	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	c114b845-aaa2-4ae5-a497-2c69474106fd	2024-12-21 17:12:07.99311+07	\N	\N	\N
9809486c-962d-44ab-b031-b1e0ddf599ef	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	069fb314-cbc9-4c84-bb39-9faf76bfd418	2024-12-21 17:12:07.993216+07	\N	\N	\N
8cf5e923-0b7d-4e2e-8d36-b6530ab2b671	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	a1289265-5598-4f68-b071-21357a12f875	2024-12-21 17:12:07.993319+07	\N	\N	\N
ca84c558-6b17-427c-95a4-e7a5c520cffa	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	58edbf42-43b5-457c-941d-e6d7f91e8195	2024-12-21 17:12:07.993426+07	\N	\N	\N
67feeacb-f182-4d45-939c-747d7ca04734	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	7979fd16-84ea-4870-b764-5d84a9098db9	2024-12-21 17:12:07.993532+07	\N	\N	\N
078076f1-f9c4-4985-8b23-6eb49e7d8b6c	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	71644bbc-c1a1-4f2f-b573-b578ed1d828d	2024-12-21 17:12:07.993634+07	\N	\N	\N
a4901719-a517-45b7-8443-6e8f0357e819	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	cdf2c28c-3e15-4f54-89df-7c0a74e5b672	2024-12-21 17:12:07.99374+07	\N	\N	\N
d084e403-bac5-4fc3-97c1-f6d32a08c3d6	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	cae0e5c9-60a4-458b-b4f7-5d589fa98d07	2024-12-21 17:12:07.993843+07	\N	\N	\N
9bb2f242-c3dd-4b02-9f60-d573cbe6b5d1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	56ce20d2-6e2b-4582-b548-78a6caeeeb50	2024-12-21 17:12:07.993959+07	\N	\N	\N
a3badfb2-4a31-4d83-aef8-e0ab168e624e	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	fd22cbf6-6ff4-4609-8c7e-6348e2be476f	2024-12-21 17:12:07.994056+07	\N	\N	\N
f7fd81ee-d530-495c-a9d6-5d65e860ceda	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	d1c21ae5-333d-4a51-a940-27b9656fa370	2024-12-21 17:12:07.994163+07	\N	\N	\N
19875755-e1d3-4e04-8494-99a3e345c324	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	de25d0cc-bbbf-45a7-af45-c61b9e3e5c57	2024-12-21 17:12:07.994268+07	\N	\N	\N
\.


--
-- Data for Name: tbl_user_program; Type: TABLE DATA; Schema: public; Owner: p0sgr3s
--

COPY public.tbl_user_program (id, user_id, program_id, venue_gate, venue_seat, created_at, updated_at, deleted_at, checkin_date) FROM stdin;
5d5213ab-fa06-4553-a9d5-8607df60a389	36842942-6342-4e68-8ef7-b56bb903df37	5fc2bfb8-ce94-4aa8-9e53-7202fcc29f4d	\N	\N	2024-12-23 09:32:32.476582+07	\N	\N	\N
4371b477-5098-41cc-9256-5590949f4915	5c0b288f-faad-496a-ac0a-d1464c4c730a	39e6eadc-ec83-4763-8d28-065b7a87beab	\N	\N	2024-12-23 14:44:03.83492+07	\N	\N	\N
\.


--
-- Data for Name: tbl_user_survey; Type: TABLE DATA; Schema: public; Owner: p0sgr3s
--

COPY public.tbl_user_survey (id, survey_id, user_id, status, created_at, updated_at, deleted_at) FROM stdin;
\.


--
-- Data for Name: tbl_users; Type: TABLE DATA; Schema: public; Owner: p0sgr3s
--

COPY public.tbl_users (id, fullname, email, phone, password, city, meal_preferences, parent_user, category, gender, company_name, created_at, updated_at, deleted_at, company_branch, "position", type, is_eligible_spouse) FROM stdin;
b466504a-7d22-418c-8c22-1e2e1c32a0b0	Christoper Pangestu	080000000001@tdc.com	080000000001	$2a$10$ZxqFv7Smui8vWrWOPMU70uCfGKYlPIaIP4c4kIGI1oytSCF5tp0yO		\N	\N	VIP	Mr.	AAB	2024-12-21 17:12:06.886019+07	\N	\N		President Director	MAIN	\N
f300621d-afc6-4778-957e-9f058794967a	Wisnu Kusumawardhana	080000000002@tdc.com	080000000002	$2a$10$PTdalGd2jV2DKbivg.Y.g.mDmPKxvfxD041IpB7n7xh7dwCSzuiTy		\N	\N	VIP	Mr.	AAB	2024-12-21 17:12:06.892336+07	\N	\N		Retail Business & Digital Director	MAIN	\N
0b3adcce-30a0-4076-a99b-3067356b8209	Hendry Christian Wong 			$2a$10$ns1cefJqV6qRvSz9Kwnmvudgw4jm6/852Q63xfmX8OoUNsNe1I3Qa		\N	\N	VIP	Mr.	ACC	2024-12-21 17:12:06.892513+07	\N	\N		Chief Executive Officer	MAIN	\N
666b13e9-5e56-4d9d-9d6b-4f78b3c102d2	Tan Chian Hok	080000000004@tdc.com	080000000004	$2a$10$YtvIn1hhA7d0KOHJwoWn4.lGh6BS6rUOgHixHboG4If5KIqu4ph7S		\N	\N	VIP	Mr.	ACC	2024-12-21 17:12:06.892641+07	\N	\N		Chief Marketing & Sales Officer	MAIN	\N
b6b909b4-922e-4807-829d-5f90ad70e42e	M. Ilham Pandjaitan	ilhampandjaitan@gmail.com	0811101956	$2a$10$76dZJHPNx/QjFz.vT4fOxuLCONUqs4pyJIHe76WbCwDUXn0LA5R6K		\N	\N	VIP	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.892946+07	\N	\N		CEO	MAIN	\N
a12a3814-9e92-41c5-9b8b-e2b8e205ade8	Himawan Wahyu W	w.himawan@yahoo.com	08127419009	$2a$10$/pTA8kg1tH.ZVM3dtML/He6XdeLRM8qA2/XBK0vuyPUNxpQuR5dY.		\N	\N	VIP	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.893066+07	\N	\N		COO	MAIN	\N
ec647a2c-c146-45d3-bc27-1d69d3cdff4b	Moshe Darron P.	moshe.panjaitan@agungtoyota.co.id	08119522572	$2a$10$dJOEgKM1b1HhklgZvKS5lOcsGDSc7nIou5bnTSODgreR.PCJmMGUS		\N	\N	VIP	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.893171+07	\N	\N		Vice COO	MAIN	\N
393dffd2-c335-410e-84ce-09da43ea6ec9	Nurjaya Andy			$2a$10$zsbBoQaYgoZddLGiu29VX.eX15op3onEu.bkmTGBvYVMllY4k7beK		\N	\N	VIP	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.893276+07	\N	\N		CAO	MAIN	\N
a59dfcdb-5ee7-4a4c-8a86-cd5aca42c743	Daning Nursilasari	daningn_santoso@yahoo.com	0817219080	$2a$10$JaQwPno6BjfJpyJCi7AhqO.5Qiw3.GpnEDsnQ2ilGMlfV7A3CJ66O		\N	\N	Regular	Ms.	AGUNG TOYOTA	2024-12-21 17:12:06.893395+07	\N	\N		Marketing GM	MAIN	\N
71d0724f-2504-4bbe-84ff-1489a981483d	Mahmud Fauzi	mahmud.fauzi@yahoo.co.id	08127551788	$2a$10$PMLBUWpBEygSsbsNx/9tEuvIOtaqnGe0vKkpZ52LJHJug43RAhA1q		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.893498+07	\N	\N		Operation Manager	MAIN	\N
e6dad860-4751-4b68-a9ca-7425edaec2c3	Yunus Arif Prabowo	yaptoyota@gmail.com	0811748055	$2a$10$0frz7vW7gb6csb5Mvy8Fi.TH4Br32RO.MlfECX4SBAnbuOm9Z6PtK		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.893597+07	\N	\N		Operation Manager	MAIN	\N
1618abf5-0ffc-442e-b865-b28530016691	Galuh Kusumastuties	kusumastutie.galuh@gmail.com	08128428971	$2a$10$hzohHq82y1wkzvsKGUcLaOuLl.F5vPfTd6BQperyrjWy82WdNPD6m		\N	\N	Regular	Ms.	AGUNG TOYOTA	2024-12-21 17:12:06.893692+07	\N	\N		Human Capital DH	MAIN	\N
26e2a41c-a827-4905-b233-1322eb9e493e	Suyatno	papafarell@gmail.com	081366767731	$2a$10$RxmmDOQHdSq5LiIE0ycHe.k00eN7JUgF4.zIIEXteIXbJV8sGX6Jq		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.893869+07	\N	\N		After Sales Service Manager	MAIN	\N
485bd3b9-2c7e-422d-a9cc-3172b03bc575	Yenni Rotua Aruan	yenni.aruan@gmail.com	08996020390	$2a$10$nAfNiQC.wz2qyX3.11U3CO9EnLrcr346pIMLHYXH5XnhcOORV7gK2		\N	\N	Regular	Ms.	AGUNG TOYOTA	2024-12-21 17:12:06.895746+07	\N	\N		Customer Loyalty & Operation Excellence Manager	MAIN	\N
3a41ef76-6486-4cf7-8cf2-f394da264472	Ranggih Wukiranuttama		087785358167	$2a$10$I89AYtOSEzBI51TGWyjtTOPHe4v5nNB7f1fsPKzGCVE0JNvrcYdpW		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.89591+07	\N	\N		Human Resources Manager	MAIN	\N
4586cd85-f715-433b-a7e9-ac1f126ab9fe	Ketut M.			$2a$10$7HGIrYPtp0neTyVgFVV25Ofv5qH.Y/twgV9uT6.6T3LZMZsdGhKzS		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.896227+07	\N	\N		Used Car DpH	MAIN	\N
f11f413e-8fd1-4d96-934f-0850ae3609f5	Andrei Gramico Hamonangan	andrewgromico@yahoo.com	08115447810	$2a$10$JN9VG2.j6dESEy2mCgrbYeNia3i1BHH9y4p/9ONpz/G82WmWArnn.		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.896331+07	\N	\N	Agung Toyota Denpasar	BM	MAIN	\N
85742fe0-e54a-4796-a95a-36dd5122a3e6	Gullit Ngantung	gullit_toyota@yahoo.co.id	081270288000	$2a$10$VYMt7sSSzcv8QuVm9BC2RuRa6az1l7.VdQct6Dj1g0Nh5.JA06i8.		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.896434+07	\N	\N	Agung Toyota Kuta	BM	MAIN	\N
be043970-4d47-468d-b4bc-36f375f5e543	Suryadana Manuaba, Ib Gede	surya.toyota@gmail.com	081338650123	$2a$10$8CALW/jiQcgM9kvQViGxgu6AfIkiN8WtaGN5cWUAhEJ0SAm8pSKLy		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.896539+07	\N	\N	Agung Toyota Singaraja	BM	MAIN	\N
8ebb618f-bd47-465c-9717-58e23a9c75dc	Syamsul Arifin	syamsularifin197604@gmail.com	081230101010	$2a$10$lIJtcXZ9D3/tQ43He9TxOugF6qfIlmeKaZIbf95meHkQ4kCRhAcrS		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.896633+07	\N	\N	Agung Toyota Gianyar	BM	MAIN	\N
59345df5-9eff-488f-bb44-925736f68541	Panca Utama, I Nyoman	panca_toyota@yahoo.com	08113803878	$2a$10$i0fqQxy7WJCo8dqkNi05zeAc5ZMoUmC9f72hEMZ7hh8CHo08SdtfG		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.89673+07	\N	\N	Agung Toyota Tabanan	BM	MAIN	\N
9799256c-8909-4d9b-9849-b8fa3016e5f8	Neill Nixon Manalu	nixonmanalu.toyota@gmail.com	08117681251	$2a$10$lUidbOqWjwGnnuam2RNFcOr8Ng3Ht8zoVAcBo5HMJhotDp0lkSRL.		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.896831+07	\N	\N	Agung Toyota Pekanbaru I (Sutomo)	BM	MAIN	\N
eb57c055-c3d3-4ad2-aa01-4dd5f80d0a43	Vera Farnila	verafarnila@gmail.com	08127546353	$2a$10$MElBqqvSFCxGh8WMeWyJuugOb70WF87w0HVWlcQrbICk38L9oQg72		\N	\N	Regular	Ms.	AGUNG TOYOTA	2024-12-21 17:12:06.896962+07	\N	\N	Agung Toyota Pekanbaru II (Soekarno Hatta)	BM	MAIN	\N
3fd4a7da-de7e-45bd-85cc-233d1583a48f	Nelyta Hasrimar	nellyta_agung@yahoo.com	0811757911	$2a$10$2LIu8u6aXVYJGQ3L0SzrkutrKEE.f0OwA39HTRSVeoEA23keqxKs2		\N	\N	Regular	Ms.	AGUNG TOYOTA	2024-12-21 17:12:06.897067+07	\N	\N	Agung Toyota Pekanbaru III (S.M. Amin)	BM	MAIN	\N
b7877849-991e-44a7-9418-e5307459f186	Budi Wahyuni	budiwahyuni08@yahoo.com	081365647195	$2a$10$638v8zkZ8NW.YwpRMPh3/.x0MLD4paRwPSMYFlE88QxyBXtP/XU66		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.897207+07	\N	\N	Agung Toyota Pekanbaru IV (Harapan Raya)	BM	MAIN	\N
21b397a4-a092-409d-9339-6070bd7af4e6	Budi Gunawan	gunawan.boedi@yahoo.com	08117697898	$2a$10$nnzQGyAd/NS5Kcj2jn5ImOfC1U/ITTap/R.JQ./8yEgsGCjyTrM9q		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.897324+07	\N	\N	Agung Toyota Duri	BM	MAIN	\N
584a980a-fee2-4025-af3c-d6c01e264269	Hendy Bestari	hendy.bestari71@gmail.com	0811661524	$2a$10$bA4tg36jn5P3Z.lsRJzKpezHFPJw0diU3gif8IeWoSXIoSUXKnh4W		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.897433+07	\N	\N	Agung Toyota Pangkalan Kerinci	BM	MAIN	\N
68caa5b3-e661-43cb-8ff6-b650d98a87ec	Andara Yuda, I Gede	andarayuda@yahoo.com	081999886777	$2a$10$RbQlwxd6flsS0WOmm5MRQeXa0iVzAJ8uc8erjeyC/TYFIIo/NOsNm		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.897616+07	\N	\N	Agung Toyota Bagan Batu	BM	MAIN	\N
414a170b-ab8c-4241-8c68-b222600e6a13	Oka Widiastuti	oxa_luvomo@yahoo.com	081376928125	$2a$10$zjhMfOqpYNpfJfLViGiw/.un0CKWG0c1WqvAuoMPW94xdpTywstZy		\N	\N	Regular	Ms.	AGUNG TOYOTA	2024-12-21 17:12:06.897715+07	\N	\N	Agung Toyota Ujung Batu	BM	MAIN	\N
31f8e938-2df7-4cda-8080-6b9916581f24	Yassir Suhari Abbas Nasution	yassirsuhariabbas@gmail.com	081378831788	$2a$10$doOJFgf7EnAvzKmKMS2IbuPf6iJy47F16y2uxIAK3rBz/RDvYt/0O		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.897812+07	\N	\N	Agung Toyota Teluk Kuantan	BM	MAIN	\N
e25a1a29-2f1a-4995-9f09-776e18e5ac80	Butet Nurman	uthe_818@yahoo.com	085271281271	$2a$10$DEXSOHG2QzVBCA0qPCkE3exQISG39K1YAVWzZk1bZDL8QCxFIiLQe		\N	\N	Regular	Ms.	AGUNG TOYOTA	2024-12-21 17:12:06.897903+07	\N	\N	Agung Toyota Dumai	BM	MAIN	\N
33d5a834-9007-460a-9df6-28ebcbb7e297	Trio Desmadyaono	triodesma70@gmail.com	0817454088	$2a$10$42YXxKwfKNl6S5fjQz1E4.p7ZY8W0wxFrhhUpxrmZ3OIFxs9THtpK		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.898+07	\N	\N	Agung Toyota Jambi	BM	MAIN	\N
1706c0ca-42e0-4ed1-a043-e760b4a133be	Ihsan Hafirudin		08129599284	$2a$10$1haca8yGA/rRZ44WRyNTZeqHio2q.0/MBYJtsMDP0Liw/msf7pL6q		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.898097+07	\N	\N	Agung Toyota Jambi II (Pal-10)	BM	MAIN	\N
982b3e8c-7cca-4305-97af-c34f273d2457	Rahmat Putra	rahmat_aam@yahoo.com	082172382997	$2a$10$nLfwO56C4vX1s4rKhI.v5eg4WVfELLGeqp7D.J81hxZNaINswxWn.		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.898192+07	\N	\N	Agung Toyota Muara Bungo	BM	MAIN	\N
34826e93-4318-482b-8536-3d3e9100b2d1	Jeremia Sundayono Sitompul	white.estilo@yahoo.com	081275763033	$2a$10$Z9WtAeUNCa4xitQqT2hiROu8TQZM8hBZaz2r4eG2.IAstqfMCUi0K		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.898452+07	\N	\N	Agung Toyota Tanjung Pinang	BM	MAIN	\N
5853dc7c-2301-401b-9c43-0ee0bdf80ede	Muhammad Dhany Akbar	dann_wsh@yahoo.co.id	0811740217	$2a$10$LWClFFH/ZM4FzlGkfr.nk.ZMzsripZGUBrOxFFrbi7ZtwnOxJIXHm		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.898618+07	\N	\N	Agung Toyota Batam	BM	MAIN	\N
fc50efd2-40e5-4a04-b612-77ec43354740	Aulia Muhammad	aul.aax@gmail.com	08127023477	$2a$10$yxf4Z4QCL3sjo8vVl5hE.uSn31/p.NlMlvtd/arcEwFD1bxaovVca		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.898924+07	\N	\N	Agung Toyota Batam Center	BM	MAIN	\N
7705ed0e-20b5-450d-9144-104744235057	Sudung Lumban Gaol	slg_pku@yahoo.co.id	08127551112	$2a$10$wLNljpPWRfGc2doQXCfNjuGhbsv0aVmSAd8UXr5BQ03NApT0qRt1i		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.899053+07	\N	\N	Agung Toyota Sekupang	BM	MAIN	\N
c51acebc-2e9e-443c-a954-c37f7e887204	Meriani			$2a$10$1jNeRJhw3UAO3k8eyRJTx.79dGZqrUS5UlqfAvzj99jXHSNx8SgTm		\N	\N	Regular	Ms.	AGUNG TOYOTA	2024-12-21 17:12:06.899147+07	\N	\N	Agung Toyota Bengkulu	BM	MAIN	\N
3bf679c6-15b1-429e-9085-92b5cf4ce4b9	Winarno	winarnotoyota13@gmail.com	08127660049	$2a$10$Vdy/dFcMqERg7nxwUNeW7.E8HD1oXYmToFdu/QQklyPCM.LxUQxbO		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.899273+07	\N	\N	Agung Toyota Denpasar	SMGR	MAIN	\N
341649b7-2192-4a87-90fd-bc7454c54735	Antara, Dewa Nyoman	purwaantara07@gmail.com	08123885547	$2a$10$CmEdogCZXXhK9TDKq04DweRGvKQNlw6rj25rDFlO9AicFYqHchkhu		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.899376+07	\N	\N	Agung Toyota Kuta	SMGR	MAIN	\N
57b2693a-b284-4cfe-9dc7-084e81db6b66	Tena, I Wayan	anthena72@gmail.com	081558025552	$2a$10$Xn/91YGlg/Ax0nRb9iKjausx6x.phS9qykRZGAJJZ4Zt1pS1I1e0O		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.899471+07	\N	\N	Agung Toyota Singaraja	SMGR	MAIN	\N
17a6d509-2d2f-4118-bc29-6e525edf0e2c	Budayasa, I Wayan	wyn.penol@yahoo.com	081337615499	$2a$10$nDQDByMyM3pu1HQfzqC67eqXx3UZfZ11LgBsx4up.9dG9IbKf.qwS		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.899575+07	\N	\N	Agung Toyota Gianyar	SMGR	MAIN	\N
cb25a5e6-bb87-458e-9413-3769ae55b90c	Leo Doniartha, I Made	doni33artha@yahoo.co.id	081353334003	$2a$10$TQGCg5gHrX0b1S8wArhgruZaif2iofqFYaatJwU7FWW1q34/s14gG		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.899941+07	\N	\N	Agung Toyota Tabanan	SMGR	MAIN	\N
fccc2feb-e5aa-4031-a10e-ca3969c44cf5	Eka Irwandi	irwandi_eka@yahoo.co.id	08127581435	$2a$10$0/dmWSnA4OnEEfpoJnAIGuomk6dDyfwcRXvM1UJyQroCX/SLftFM6		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.900049+07	\N	\N	Agung Toyota Pekanbaru I (Sutomo)	SMGR	MAIN	\N
3b833ed1-9891-49c0-97f6-6a14b2a77de9	Tri Heriyanto	 tri.heriyanto2020@gmail.com	082171218788	$2a$10$FvkpSY1lETuQmu86L/xzOO/szB9sysIrcwOJ9JPbIiR9MQLf0MAQe		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.90015+07	\N	\N	Agung Toyota Pekanbaru III (S.M. Amin)	SMGR	MAIN	\N
7e4ad7ac-d89f-486b-9025-cf88c8d124ff	Yanto Suardi	 yantosuardi@gmail.com	081268278010	$2a$10$tq6kvvpuTmsuvpnOJpmDEeR750A9gyuMbZg1jFio9CgaTtQRi4yba		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.900247+07	\N	\N	Agung Toyota Pekanbaru IV (Harapan Raya)	SMGR	MAIN	\N
742a006d-fd3f-47f3-a6b3-31c045327b00	Erman	e.dani0202@gmail.com	081365739902	$2a$10$QOAYdounsXMTKKLoJhy/QOfuR.R57qSV7OAUZl.ugZTW3Md137zpO		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.900345+07	\N	\N	Agung Toyota Duri	SMGR	MAIN	\N
d41ccc20-1865-4ea6-8e01-4349033b522d	Agus Sukoco	sukocotoyota13@gmail.com	08126844822	$2a$10$neVMBPqgMJ60RywD64bX8uRuhlyOvtXv3A5jrs3pvi5XN79suUFS2		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.900438+07	\N	\N	Agung Toyota Pangkalan Kerinci	SMGR	MAIN	\N
466829f8-b2c1-49d6-b38e-0e5514492950	Elfindra Edyson	 elfindra.edyson@gmail.com	081365705655	$2a$10$m3s8DwWhJ7ARKVan0OLHJereBLjY3DIevNuNo2Wtr560j00DBPgQS		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.900524+07	\N	\N	Agung Toyota Bagan Batu	SMGR	MAIN	\N
6a64cea3-d68e-4b22-aeb9-c896e8b4a05e	Fuad Dianto	 fuaddianto@gmail.com	081268024376	$2a$10$/vbjotbantjwKgLqNzKG/uPa9yls6njPTFe.xMnu/iVALUAaiN/8a		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.900603+07	\N	\N	Agung Toyota Ujung Batu	SMGR	MAIN	\N
67f88a10-c8c9-4fe0-991e-c6e7ec0ac4a2	Hendra Simamora	heztik.2001@gmail.com	08127403942	$2a$10$BkvZem17BPgAkFdLExBPY.OnUGB9B1J7KJWAC6RQFUm5.vLiTaRp2		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.900686+07	\N	\N	Agung Toyota Teluk Kuantan	SMGR	MAIN	\N
1ed75b51-5491-46ad-95a7-37473662a2f3	Nixxon Parasian Siregar	nixon.p2013@yahoo.com	08126811648	$2a$10$N4YSZPKfikfqMnjRXB8waOPTwiLwvq8ULqJsZyQhAZowZm136y3Y6		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.90083+07	\N	\N	Agung Toyota Dumai	SMGR	MAIN	\N
35296102-3541-4a10-9942-f1b138f034cd	Sutikna	stn_aamjbi@yahoo.co.id	08117411161	$2a$10$CG/b0DZ4nttaC/j1uIXYsuZ2MtCNsGPrLQSJ50UiUjU8Y0HQuFhNO		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.900918+07	\N	\N	Agung Toyota Jambi	SMGR	MAIN	\N
922929ff-7121-4cb4-993e-c08140e7f675	Freddy Yunand Situmorang	yunandfrd@yahoo.co.id	081365373781	$2a$10$FDcmCVRzhB7wC3vJxY1E8uBlc1aNElMM6d2PMYUKqXVfoS8aryXwO		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.901024+07	\N	\N	Agung Toyota Jambi II (Pal-10)	SMGR	MAIN	\N
405ec49e-a335-4478-a40b-a61419ac5a27	Hendra Efendi	hendraefendi9@gmail.com	081365673702	$2a$10$c8NNel3jS9MixwKcvnyx4eBvCePACEd3MhmwbMJ42XYwc1Ek2IN9m		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.901984+07	\N	\N	Agung Toyota Muara Bungo	SMGR	MAIN	\N
665c348f-25d6-4e7d-a64f-e2aa55c48b44	Herwantono	tonoherwan@gmail.com	085268112585	$2a$10$lcg/5Lt7Cp4rccB9pb8ISeWEgdzepwc7G9kOL7nVkD3T9ZLV5ieLy		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.902116+07	\N	\N	Agung Toyota Bengkulu	SMGR	MAIN	\N
27a36bc5-8766-487f-988b-996aab81419a	Tabrizon	tabrizondj@yahoo.com	081266030201	$2a$10$8WNIsfW9nrc2mhzT.V61UO1jHzwA2j7RxARha/QX43tUQmmnSVyK6		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.902249+07	\N	\N	Agung Toyota Tanjung Pinang	SMGR	MAIN	\N
d936c038-b1d4-4a38-9f06-b1c440209949	Denny Fadhel Akbar	dennyfadhelbp@gmail.com	081298276831	$2a$10$lCdgbIWwshqywvFh34TdBeEGeM8/Gm7ddPwlvVxwv2JjbWDgRlOV2		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.902399+07	\N	\N	Agung Toyota Batam	SMGR	MAIN	\N
bb85d004-3926-44ac-85b0-cd0e14086a48	Erwin	erwin.btca@gmail.com	081378019910	$2a$10$1L/SWrkLZatLpWCDspGPf.IkRm27WfbcQranGdM1gvcY0Jx9PC8n.		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.902534+07	\N	\N	Agung Toyota Batam Center	SMGR	MAIN	\N
8abae4e6-66d7-43b5-bc4f-a24c7d32af69	Dasep	dasep.aambtm@yahoo.com	081261019990	$2a$10$4If/Ax7dptZ75Oz0N0.zJ.NC9786R1xIqHENKaiBzUD6PtARbY/Gi		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.902636+07	\N	\N	Agung Toyota Sekupang	SMGR	MAIN	\N
4cf90f39-58a9-4dbf-9606-3151923e4f54	Andika, I Nengah	andicka.nengah@gmail.com	081805411412	$2a$10$Jqse3pmedxJHJHpvFpbuEerOlqlYJ4CPmUYpDJIwQfp92Nm364.N2		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.902779+07	\N	\N	Agung Toyota Tabanan BP	SMBP	MAIN	\N
fe4985a2-c690-4725-bf95-4d89938fbb73	Syamsuardi	syam_aam@yahoo.com	081233984893	$2a$10$JyK8IpgaxIs8HviQhl81LuzLcSrsHzdk77QvkiAC3XZiCUsx/FwCe		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.902889+07	\N	\N	Agung Toyota Pekanbaru III (S.M. Amin)	SMBP	MAIN	\N
7ed23012-6f23-4a13-9be7-a3ef48760562	Katmo	katmo.atbtm@gmail.com	0811700449	$2a$10$Xtru2sZsaUiapFqJEDoR3u4A/Dxo/01yz/hOJ0y4xbJ07Io1QdAnm		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.903001+07	\N	\N	Agung Toyota Jambi II (Pal-10)	SMBP	MAIN	\N
b749f670-b020-4aaf-991d-14bad24011b0	Amsar Rusdi Nasution	amsar_aambkl@yahoo.com	0811739487	$2a$10$2AOotu3XBiju7c9SGVsu1ukDO8.YORVIEGqeYFREMdJQiyRxtfm7W		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.903109+07	\N	\N	Agung Toyota Bengkulu BP	SMBP	MAIN	\N
092136c6-2b43-4407-a34e-f8769fd19439	Denny Yossanda		081382756345	$2a$10$DnmF2YVwPf6nnWzD0pi09O.Pu87DbdlBb2x0caEhirK74WX8cxo0S		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.903211+07	\N	\N	Agung Toyota Batam Center	SMBP	MAIN	\N
05c729de-b818-4471-884a-a14b1af883fa	Rosali Sinarta		087861931873	$2a$10$IF8yo3Z5W/MtU/1tdLpODOoDK/jjTal51P3CnAO.82com8LSrNL8K		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.903327+07	\N	\N		Automotive Business Support OM	MAIN	\N
e640ef42-1b6d-4010-b25b-41289a482d7f	Moch Taufiq	mtaufiq414@gmail.com	0818828240	$2a$10$vtyZMfCT6CUrE2AC7V.YcORSwLSyCA.PRTLqwj4APIuZ.2HeY206.		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.903438+07	\N	\N		Second Channel Workshop DpH	MAIN	\N
fd06e9af-11d0-4e02-a7e1-2afa3abf8f03	Dennis P.			$2a$10$XRr7L2zq6JBUnkzkO70f0u.qNpstFGZ51cdmk0cIybU27Jia2/v8S		\N	\N	VIP	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.903537+07	\N	\N		Commisioner	MAIN	\N
1ba8f945-67c1-4d92-b2e9-4a62455b1afa	H.M. Bukti Panjaitan	iin.husni@gmail.com	081519000920	$2a$10$vVecAMs7WbAyvC3qGAuQk.QmkKWpvtUDp4g65AGcCJOp.92lfTfl.		\N	\N	VIP	Mr.	AGUNG TOYOTA	2024-12-21 17:12:06.90364+07	\N	\N		Chairman	MAIN	\N
d7f02235-f1f3-4724-abcd-e089629360e0	Djony Bunarto Tjondro			$2a$10$7bJTEz39UH4FfU3.kKVL4eEt6timuiy46Bz2mER6gYDp5WmxFABtC		\N	\N	VIP	Mr.	AI	2024-12-21 17:12:06.903777+07	\N	\N		President Director	MAIN	\N
7f02af92-257a-4b90-a21e-7875862aed43	Gita Tiffani Boer	080000000005@tdc.com	080000000005	$2a$10$fZZtTe3N3PrMlCZDsLHyB.hRv8I7mAvrMVgZjr.NgoUBQwr06q8/.		\N	\N	VIP	Ms.	AI	2024-12-21 17:12:06.903888+07	\N	\N		Director	MAIN	\N
c255d00a-e629-439a-94c4-9b55ba5c4029	Akmar Affandi D			$2a$10$t8lvcPG7kWW3v0jmVfZQzefFw5uDzSKmvvWLpMLNR0GhcaipY6hsq		\N	\N	VIP	Mr.	AKASTRA	2024-12-21 17:12:06.904007+07	\N	\N		Director	MAIN	\N
778b2435-bd0f-4445-8af1-090d5173091e	Avid Ramadhan	avidramdhan3@gmail.com	085288190188	$2a$10$vP8fnHjGDcKw68FAQZC9oet1u8b.d9spStL0wc9iHyilZ0ttUBZau		\N	\N	Regular	Mr.	AKASTRA	2024-12-21 17:12:06.904146+07	\N	\N	Akastra Motor	SMBP	MAIN	\N
d4e2b161-543d-46ff-98b4-a170ce8ff845	Miko Prasetyo	prasetyomiko12@gmail.com	087736955906	$2a$10$x.t/essLW1jWDAXY.JojEesoSGmjgxgs.ImTihw4sM//DIOnHtAci		\N	\N	Regular	Mr.	AKASTRA	2024-12-21 17:12:06.90426+07	\N	\N	Akastra Motor	SMGR	MAIN	\N
8a7d9657-9203-4beb-950b-571b79370ff9	L.T. Susanto	kgsusanto@yahoo.com	0811561299	$2a$10$m.0Lzg87tK/09Q31jecw0u1.Sbp5aX/u/fm8XDS/Q2zdrXcX0.JUK		\N	\N	VIP	Mr.	ANZON TOYOTA	2024-12-21 17:12:06.904375+07	\N	\N		President Director	MAIN	\N
b86aae2e-cfd0-47cd-b664-ad173d5300f4	Lisa Susanto	lsusanto2789@gmail.com	0818407634	$2a$10$87Ue97T6eZBkKL6y8ukFE.thRVPvcDc/Dg1s3QApErhqudgPsnlh.		\N	\N	VIP	Ms.	ANZON TOYOTA	2024-12-21 17:12:06.904481+07	\N	\N		Managing Director	MAIN	\N
afba6712-e289-4611-ad05-788621f78abe	Herman Sutrisna	herman.sutrisna.18@gmail.com	08161405076	$2a$10$cb1njzscI8d8WwDvXwM3meZHJMhMRarMYNBKhQlqvx6k.snkeqANi		\N	\N	VIP	Mr.	ANZON TOYOTA	2024-12-21 17:12:06.904592+07	\N	\N		Marketing Director	MAIN	\N
d82b6183-5ea9-4826-bcbb-55ecb9e6892c	Daniel Liong			$2a$10$nzLl/6YYm3MfFRMvkchjCeduoABaMMK455N6qzgBKjyvnhUQIsVuK		\N	\N	VIP	Mr.	ANZON TOYOTA	2024-12-21 17:12:06.904701+07	\N	\N		Deputy Managing Director	MAIN	\N
fd1daba1-3824-4bdb-8756-dd340ba19d9f	Aswin Sutrisna	aswin.ls1910@gmail.com	081226487777	$2a$10$fUvcekF/rN5.bgaUfbCfhexYaN5DrgIZaQrHlpP5qMZVmnsir5Xwa		\N	\N	Regular	Mr.	ANZON TOYOTA	2024-12-21 17:12:06.904813+07	\N	\N		Marketing Deputy Director	MAIN	\N
e13f80ff-36a4-4adc-82ba-db1f27963c74	Eric Christanto	erix78@gmail.com	08129004141	$2a$10$4nCvIMw3kmFq2D72dqNJeOzNlzmxf0OdJvxjbhMLmm8gzGU/tJ4k6		\N	\N	Regular	Mr.	ANZON TOYOTA	2024-12-21 17:12:06.904922+07	\N	\N		Operation Manager	MAIN	\N
06939832-daf0-4de2-a066-d3078bbc63d9	Zulkifli	zulkifli.anzon@gmail.com	085750381892	$2a$10$sryiTuUvnIMivjvBh3O8Vu/iR5MZ.CvvAWqwnpp4CiSDrxn1TsBc2		\N	\N	Regular	Mr.	ANZON TOYOTA	2024-12-21 17:12:06.90507+07	\N	\N		Learning Center Manager	MAIN	\N
62cf7c05-bcb2-4ba5-b4fd-03a63e04477c	Hanny Margaretha			$2a$10$eraXGL77.cCKVznWuy/oK.EkUZgEFzw1CKfGkPdA1a0Rq1JiO7s1e		\N	\N	Regular	Ms.	ANZON TOYOTA	2024-12-21 17:12:06.905189+07	\N	\N		Service Operation Manager	MAIN	\N
efdc8002-a74a-45b6-a90b-fd55718613c3	Hardian Djuniardi	hdj12982@gmail.com	08557842000	$2a$10$.YTdCwjPvo45ZWLZDqO6LOcXyzQeGWZt8JtJfkjGrwQ.aqxBz2UrG		\N	\N	Regular	Mr.	ANZON TOYOTA	2024-12-21 17:12:06.905301+07	\N	\N	Anzon Toyota Tambun	BM	MAIN	\N
ce7192af-7caa-4d90-8571-2881f25ff3fa	Fahmi Yusuf	fahmi40@gmail.com	08129449321	$2a$10$3QlEV4dBRKNcXS5RUswtAOZmRu.nL/u0Nh4U9lMXNvBhAhgs3aYkC		\N	\N	Regular	Mr.	ANZON TOYOTA	2024-12-21 17:12:06.905409+07	\N	\N	Anzon Toyota Sampit	BM	MAIN	\N
9e02a7cf-ea57-417c-9a3a-8080862eb6a6	Deny Saptariadi	deny.saptariadi@fastservice.com	081350158767	$2a$10$mQy/g6uBEqwmFQ6tBY2U.OrpLuegwzkkGsB4YuTeMajOEA8j0P9PK		\N	\N	Regular	Mr.	ANZON TOYOTA	2024-12-21 17:12:06.905517+07	\N	\N	Anzon Toyota Singkawang	BM	MAIN	\N
4cda38aa-4525-4567-b9e7-ea394f9162ac	Agung Tri Wibowo, Se	agungtriwibowo.anzon@gmail.com	081240203544	$2a$10$C6mUIQ3g5qiGNci9dxaXOu9foRZQ5dVjd8unzlfPNZMXDVQBd5Yfe		\N	\N	Regular	Mr.	ANZON TOYOTA	2024-12-21 17:12:06.905636+07	\N	\N	Anzon Toyota Sintang	BM	MAIN	\N
8f4a7db7-a25a-4f52-9cde-485337dcd1f0	Hengky Rubiantoro	Hengky.Rubi@gmail.com	087887815111	$2a$10$t9ecYfCVF7qiAHDtF7TaCOi154NhlC.dKBKrNhnLxiIxL3abhlklO		\N	\N	Regular	Mr.	ANZON TOYOTA	2024-12-21 17:12:06.905763+07	\N	\N	Anzon Toyota Tambun	SMGR	MAIN	\N
15c56668-25a9-4d75-8c53-f49473374015	Ronny Marfira	ronny.marfira@gmail.com	081345922217	$2a$10$oo/yL723zb.fV6wgAFr8uu38qZdyqtjhzi8Hv1yp1.CkzmWH7vC1m		\N	\N	Regular	Mr.	ANZON TOYOTA	2024-12-21 17:12:06.906068+07	\N	\N	Anzon Toyota Pontianak	SMGR	MAIN	\N
a97e5a17-26ed-4349-b56f-7622f4d1b896	Sutiyansyah	sutiyansah.anzon@yahoo.co.id	081345694715	$2a$10$HWGW0XKyv1HWsqKxQOY52.j3JeoVPKR3JsckRPg1lJLiPgGMSG5g.		\N	\N	Regular	Mr.	ANZON TOYOTA	2024-12-21 17:12:06.906192+07	\N	\N	Anzon Toyota Singkawang	SMGR	MAIN	\N
8fbfa2f2-12f5-4aef-a00c-c64b8254d674	Muksin	muksin.akhy@yahoo.com	081257514295	$2a$10$EPf1Qy.G3grPZfUSqj82XOWMRRzO/7ATfpCbmMwuJ6MVOeiZEXHAW		\N	\N	Regular	Mr.	ANZON TOYOTA	2024-12-21 17:12:06.90629+07	\N	\N	Anzon Toyota Sintang	SMGR	MAIN	\N
f9b03b7e-b143-4772-a06f-6efb1680dae4	Andi			$2a$10$f3XlcuxIHtPH/gEBHA8yp.nPOkXvX6wf.upFujT.Ks3h/OeTJcP9G		\N	\N	Regular	Mr.	ANZON TOYOTA	2024-12-21 17:12:06.906374+07	\N	\N	Anzon Toyota Sampit	SMGR	MAIN	\N
d87516d1-e26a-48fe-92b3-53fd1767dfed	Antoni			$2a$10$OU7wRtAq3RrjEN/ENVxZBubccuwtzovSGXmVVUAYq6MSufnqfjE4m		\N	\N	Regular	Mr.	ANZON TOYOTA	2024-12-21 17:12:06.906478+07	\N	\N	Anzon Toyota Pontianak BP	SMBP	MAIN	\N
0d6dbb48-d7e1-4f64-8447-15677afbdb8a	Lily Soebroto	lilysoebroto@yahoo.com	0818575757	$2a$10$11z3TXscurmLNznmTHxvCuG7oTd/KKk5OGpSkh9H/CItF4QmS.Sc.		\N	\N	VIP	Ms.	ARINA MOTOR	2024-12-21 17:12:06.906572+07	\N	\N		Director	MAIN	\N
e0607e1b-4622-4727-b911-46a2b3682582	Steven P Gunarto	stevenpgunarto@gmail.com	081331313131	$2a$10$zdXzFNqu66X17boMllj.We/PAjJ/nyn5I.1WnsIf10Bm39NRIOW8W		\N	\N	Regular	Mr.	ARINA MOTOR	2024-12-21 17:12:06.906674+07	\N	\N	Arina Parama Jaya	BM	MAIN	\N
b6fce0c7-4c21-4cf1-8c46-5110ab29ae3a	Erman	erman.arinatoyota@gmail.com	085393939196	$2a$10$oeZjhA4hR4NZdm9IWIvHau2uZ1X.m5GyJqiNowogBUhA3ID30qgrC		\N	\N	Regular	Mr.	ARINA MOTOR	2024-12-21 17:12:06.906764+07	\N	\N	Arina Parama Jaya	SMGR	MAIN	\N
ea4b71bb-fede-4ee4-a768-2afaa469ec7d	Aman Rasgiono	susanawati.tedjo@gmail.com	0811341337	$2a$10$rIAWGjUEeTQGGGPJfYGpKexMAVkGZyGfcDDVhBiOWojczuWAcTRO6		\N	\N	VIP	Mr.	ASRI MOTOR	2024-12-21 17:12:06.906847+07	\N	\N		President Director	MAIN	\N
dbb26a6f-1c38-40b1-ab98-2d968793fb9a	Segaryanto Tejo		08123023298	$2a$10$bZzTzmIytzCORLfmAfMZmuC9DmA70vRL0a0HY3m5KAMmR7CD/hzqS		\N	\N	VIP	Mr.	ASRI MOTOR	2024-12-21 17:12:06.906925+07	\N	\N		Director	MAIN	\N
55736704-b9e9-4156-9293-f22ebaf66f6e	Nendra Sulaksana	nendra.sulaksana@asrimotor.com	082158586068	$2a$10$JATjZTnBTYOvyUaLGagCEuPCp65uuCjHdn1SJI.P.2FZ/cNe9NmjS		\N	\N	Regular	Mr.	ASRI MOTOR	2024-12-21 17:12:06.907019+07	\N	\N	Asri Motor	BM	MAIN	\N
5843967e-9974-4398-a1f4-787e6b5f3ab7	Rudy Kristanto			$2a$10$lc2nqcKanYFYMPOl1WColuvIfnNGx8sp2WKd.wrcCrQ2f.mVhkhUK		\N	\N	Regular	Mr.	ASRI MOTOR	2024-12-21 17:12:06.907105+07	\N	\N	Asri Motor Taman	BM	MAIN	\N
ad80d0ee-397a-4a80-b9b3-ce5327dece25	R. Dwi Kuncoro	dwi.kuncoro@asrimotor.com	081230920928	$2a$10$i3DMfmCNKLck113DQFRiT.suHWjxocfoAKlzJ6WkgGFT7HwIPBGlC		\N	\N	Regular	Mr.	ASRI MOTOR	2024-12-21 17:12:06.907198+07	\N	\N	Asri Motor BP	SMBP	MAIN	\N
4e678832-51c5-4114-ba53-e89ce3f13fc8	Rizky Tovany		082232160799	$2a$10$rJw74/X4AxNCbx9O6KO4yu9UBA3euuCUrVOWoyKgWdXKQJddViJSO		\N	\N	Regular	Mr.	ASRI MOTOR	2024-12-21 17:12:06.907291+07	\N	\N	Asri Motor	SMGR	MAIN	\N
5c8f2f34-6473-4159-8ca4-c007a991daa4	Edy Supriadi	edy.supriadi@asrimotor.com	0811378161	$2a$10$XgIPxyjvPgXsJLvLbRLGG.M5CM/e4EPFLkHqoL4Wa/hr1DczdXhfG		\N	\N	Regular	Mr.	ASRI MOTOR	2024-12-21 17:12:06.907377+07	\N	\N	Asri Motor Taman	SMGR	MAIN	\N
6b8045e4-41d8-4a02-b875-647d538fb63a	Tony H. Supatra	tony.supatra@astridogroup.com	08121055975	$2a$10$nERZbYRE1akaNHaFCZTluuWZ/DaUE.vmv6yiWRdVOLy.DeLWow.wu		\N	\N	VIP	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.907457+07	\N	\N		Marketing Director	MAIN	\N
6d336f79-95da-464a-8600-09f3a1976251	Francis N. Ferrari	francis.nf@astridogroup.com	081287777779	$2a$10$8SjpLHSi6.qqEP9Iqdw.YeqJt/mkgnYux7PRK.5U2.qLFkwA.rGeu		\N	\N	VIP	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.907538+07	\N	\N		Operational Director	MAIN	\N
58573af7-8d17-408f-a6c4-22d88755c636	Cynthia Fellicianne	cynthia@astridogroup.com	0818187706	$2a$10$uj4msvLAvPHZWu4urjo2HO1wYZ61wFxeiQj7GVrgeMCwVmkI/bpH2		\N	\N	Regular	Ms.	ASTRIDO TOYOTA	2024-12-21 17:12:06.907619+07	\N	\N		HRD GM	MAIN	\N
d96d8ca5-6a6f-4fa5-b9d3-0e78353e9534	Jan Albetta G.	jan.albet@astridogroup.com	081585574286	$2a$10$YklM.3.INhuz4HilVMEa3ersO3SGizBoUsTUvPio/ZksxWBI.F7ki		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.907699+07	\N	\N		Service OM 	MAIN	\N
8e3c67cc-7d7d-4954-a031-0eda89eff8ba	Eko Susanto	eko.susanto@astridogroup.com	082113331175	$2a$10$HefYwcjqrAIBnkeaXLJjYuz.4hllIv4dHhwoXXU7ifTicOmTgOTT2		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.907781+07	\N	\N		Kaizen DpH	MAIN	\N
1f57d8c7-0580-4f5e-a25f-37c03dd43dff	Priska Natalia			$2a$10$LWu2i1nBkgzL0U7ZuYKwc.Xzxxr6/vvyhZ74o3t3dNDXowmip5aKK		\N	\N	Regular	Ms.	ASTRIDO TOYOTA	2024-12-21 17:12:06.907861+07	\N	\N		Talent & Performance Management	MAIN	\N
f74ec5ce-e359-4717-8720-72c0594feb4d	Jo Yudi	jo.yudi@astridogroup.com	0811833130	$2a$10$8gHVsquX/AEPkwcMiN48HubO/ZVnaIRKn/bapypeTyDrfBB.23bq2		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.907942+07	\N	\N	Astrido Toyota Tangerang	BM	MAIN	\N
ac3d4325-caf6-48c8-bf23-86d7604cbfe4	Lukas	lukas@astridogroup.com	08159130057	$2a$10$yUYjXxrF/JYW.t44ER1dKeftuavYVlm/r43XP/SFCuBUzQaMBKK5i		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.908023+07	\N	\N	Astrido Toyota Karawaci	BM	MAIN	\N
54a4cb91-9e3c-43bf-b0d7-a903a7cbfd3c	Steven Yulius	steven.yulius@astridogroup.com	081808992000	$2a$10$3zm0H0sTPHWgb5ITd50B1ONZZeG1dzyRHYLwIGuNgj3I5v0EcPqZO		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.908105+07	\N	\N	Astrido Toyota Pondok Cabe	BM	MAIN	\N
2fbfa1a8-530d-435d-8684-5f734ddc0e62	Andy Njoo	andy.njoo@astridogroup.com	08172342000	$2a$10$4atdgRfVxVJbEjZGxtZgG.Kpu9f6M54R/2KGTCUlVbpQJcymZPiFG		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.908195+07	\N	\N	Astrido Toyota Bandengan	BM	MAIN	\N
af149144-65b9-4ee4-8087-e54cfaa30511	Handa Lestari	handa.lestari@astridogroup.com	081297972177	$2a$10$ovRQfu35fr.tNdRVSWwONuMqyiitHAqol.k.5yTCUMdMkmUjTeipK		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.908278+07	\N	\N	Astrido Toyota Pondok Indah	BM	MAIN	\N
548df156-d516-4faf-b0bd-1d42afaa7701	Wengianto Wenti H	lauwrencius@astridogroup.com	081310120445	$2a$10$Vr06TH8h3KthzRZ3yL01ZehsknZSD2Su.L76RK9Rlb3xQzIUqZ1Z.		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.908355+07	\N	\N	Astrido Toyota Yos Sudarso	BM	MAIN	\N
519ccdce-6650-4b24-8b4d-1f35f037c9d3	Indra Adi Wijaya	indra.aw@astridogroup.com	081806444306	$2a$10$fFQJ5ve.BkJ/QFm84MYNd.yl7OBUkRYbqgmZp2cK6qfKt01FtxyTK		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.908496+07	\N	\N	Astrido Toyota Klender	BM	MAIN	\N
5554ac6b-5006-4487-a6f7-d1f5ddae5446	Henda Lizar	henda.lizar@astridogroup.com	08161657450	$2a$10$6fC2FoclhqPpBViyo8rLluGyMZkLapwe.ROcyne85DaHktg2XGDwW		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.908608+07	\N	\N	Astrido Toyota Bitung	BM	MAIN	\N
ab46c52b-1a3b-445a-8003-ceeb2c5b7770	Septenarius	septenarius@astridogroup.com	081932543590	$2a$10$lkU1RszQ2wtKGHzFtFEn0uWII5XgPxydxkNalIpADKkmdyUFzb0Hi		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.908719+07	\N	\N	Astrido Toyota Kelapa Gading II	BM	MAIN	\N
108b8a60-3693-4130-b927-833490556c5e	Pujianto	pujianto@astridogroup.com	085319986669	$2a$10$X6mzHYjWJGTS9bi5ZFaZ6.JJ3c5URVG6IyztyUyzPUG4bGhM4MfGG		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.908834+07	\N	\N	Astrido Toyota Fatmawati	BM	MAIN	\N
879270d6-724a-4ce9-a72a-7aae43146ad3	Ronny Irawan	ronny.irawan@astridogroup.com	08119529200	$2a$10$DcPyYZXS6bvs8jtnQ8cI7OsjB5hxlOIS.VgyFJCPNxFj0R9a04oti		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.908943+07	\N	\N	Astrido Toyota Pondok Gede	BM	MAIN	\N
8747d4ce-acba-48dd-8499-70fca8b6cec2	Iwi Wijaya	iwi.wijaya@astridogroup.com	08129595529	$2a$10$nwpT0YiRNJypWr9dnBLGEe4MDA2dffN1hnXsLrLpbHfKxB/R8Oa.e		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.909051+07	\N	\N	Astrido Toyota Batu Tulis	BM	MAIN	\N
cdb6b6a7-53b9-46b6-b9e3-7df0c793a2cb	Christina Young	christina.young@astridogroup.com	082110041898	$2a$10$tayrqVVJC5DM97SzPtAMP.8sFBo1x6gsMlq9UIXDz7qAhslp6DtCu		\N	\N	Regular	Ms.	ASTRIDO TOYOTA	2024-12-21 17:12:06.909161+07	\N	\N	Astrido Toyota Harmoni	BM	MAIN	\N
58ee4aac-6a79-4dc3-8ca6-30cf1f18c44c	Hendro	hendro@astridogroup.com	08159935555	$2a$10$f8.OD1b8pg71rLTTmxyR7ekUn3pDBR5RM1Eq2RpGiygbJJvkmjNQO		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.909269+07	\N	\N	Astrido Toyota Kebon Jeruk	BM	MAIN	\N
866f31f5-9e39-475d-ab3f-e665f51ca0cb	Hendra Herkata	hendra.herkata@astridogroup.com	081295364688	$2a$10$Ub7nx9NZQZ7uerJtvpplreNh8206B02JDaD.t1ZdXXbGlFANjb9AW		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.909368+07	\N	\N	Astrido Toyota Cileungsi	BM	MAIN	\N
a4a52f39-0ad1-4a22-9f6f-e184c9b1f971	Sugianto Djan	sugianto.djan@astridogroup.com	08161377898	$2a$10$yk5Zqjf8jfqVucyZ4Xh6DeNd.A1UVsjq1GP8HjCJ3C1W32cqHzKcO		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.909486+07	\N	\N	Astrido Toyota Bekasi	BM	MAIN	\N
2ea25d7b-95ef-4e73-b300-44ae37cae6ad	Chandra Sie	chandra.sie@astridogroup.com	081585579973	$2a$10$sLp4KgySBai/H1qe7jDsteVl62BrFfgK6j0z8nXRFb2THktSoziAi		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.909576+07	\N	\N	Astrido Toyota Kelapa Gading I	BM	MAIN	\N
f5e99e3b-2b42-4fd9-966f-69873920e095	Andhityawan, SE	andhityawan@astridogroup.com	0818887314	$2a$10$MozWgshen9gQrEUtcyie7uFOZu8I1bvYcSWIsMJOJqktfjCdxaZzy		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.909694+07	\N	\N	Astrido Toyota Karawang Barat	BM	MAIN	\N
f3daf632-6aab-48bd-8f7a-e30ccc8245f8	Sahrudin	sahrudin@astridogroup.com	081315890885	$2a$10$AT1w7kuSKZqxaU2NoWppueWmhO1BmE84i2y9BzATeADN0AjTd18Ny		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.9098+07	\N	\N	Astrido Toyota Klender	SMGR	MAIN	\N
3374774e-6fb6-4b0f-ac01-96dd85c4bc48	Noki Kusya Putra	noki@astridogroup.com	08111550309	$2a$10$2T86kUANbczTWPuwoKV/n.yOr4HLOWvggYbRPc9kdnq//UpISvURW		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.909895+07	\N	\N	Astrido Toyota Karawaci	SMGR	MAIN	\N
f8270169-db35-42ef-9f6e-18f02ceba924	Tomy Tri Purwanto	tomi.purwanto@astridogroup.com	081808795987	$2a$10$Rera6/ur8PcTXRy9WTP8LuzKKYsXo2Fji/MedIo8X0KCkITTbfD.W		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.910004+07	\N	\N	Astrido Toyota Bitung	SMGR	MAIN	\N
e937f7be-f824-42ac-baaa-c7d1e2b86c99	Karian Chandra	karian.chandra@astridogroup.com	081367420004	$2a$10$fsOB5deaG98KoyuYMEWGEOWJCBg6kusgm2gPWYP55m.S4W4EHXQeq		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.910191+07	\N	\N	Astrido Toyota Tangerang	SMGR	MAIN	\N
d54c79a8-3cac-4ba9-af92-caf5859459f9	Hary Daniel Sianipar	hary.ds@astridogroup.com	0818911443	$2a$10$bIw/WCd75ozwEUgboWuAEezNsJd8mTbzwfPekH0AmLHSV3iPR6UeG		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.915395+07	\N	\N	Astrido Toyota Yos Sudarso	SMGR	MAIN	\N
ed8095cf-64f0-48d0-9feb-a16d4b3c85aa	Iwan Riyanto	iwan.riyanto@astridogroup.com	081317136813	$2a$10$13o.EWD9TapbUv8OtFmjbOUXqbR34reJW9otvRjyrAi.4ssPTMNlO		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.91583+07	\N	\N	Astrido Toyota Bandengan	SMGR	MAIN	\N
0d213dff-aac0-4d9e-a0ad-8bfd06ae5ffc	Yuswardi	yuswardi@astridogroup.com	085921623173	$2a$10$Kv09bsSs5lzh03zhGy2V0OTet3uRvnmWy1XXJsvxmOJmpawId0Wme		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.915943+07	\N	\N	Astrido Toyota Kelapa Gading II	SMGR	MAIN	\N
d4e33548-8299-453c-a590-d33a42abc592	Son Ashari	son.ashari@astridogroup.com	0817565888	$2a$10$v1/SaZIaUbCoGAieEiZWC.MNBKExDHKFLPZhIn4lTVBXBqZ7Sclxu		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.916042+07	\N	\N	Astrido Toyota Fatmawati	SMGR	MAIN	\N
00041b4a-7094-4594-8e5c-3ad01ccadd58	Suryadi	suryadi@astridogroup.com	081310914545	$2a$10$sgYyDyC2U7KQUzHwCwFcc.RH09xMJjTQxclRVCc3I5LH.dcSLq2zK		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.916156+07	\N	\N	Astrido Toyota Pondok Indah	SMGR	MAIN	\N
40aa65d9-07bb-4610-9af6-3319e9c52374	Udy Harpaz	udy.harpaz@astridogroup.com	085714577699	$2a$10$Tr3U9xTdqMaRI/6R83LPP.dA/BT7Esv7qcZTTzJXHEwdhfvszYIUG		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.916258+07	\N	\N	Astrido Toyota Kebon Jeruk	SMGR	MAIN	\N
f4fc92c3-f781-444e-9baa-e8b181f01672	Siswanto	siswanto@astridogroup.com	085714990579	$2a$10$4UPwMamw0KW8KLRUbv63p.OtkrcvtP99ohJDC6txAcSni3pwyLkdO		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.916357+07	\N	\N	Astrido Toyota Bekasi	SMGR	MAIN	\N
65a832cd-7292-4473-985e-f7765fe368ab	Dedi Hendriyana	dedi.hendriyana@astridogroup.com	08129478387	$2a$10$D2cy/AkS.0tlOC/qJmrZOerA6aSn4onnq9YIOunxy6cpVvIX2DnjW		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.916455+07	\N	\N	Astrido Toyota Pondok Gede	SMGR	MAIN	\N
26ff1f4a-298a-44f0-933f-8e93791a943e	Eko Prasetyo	eko.prasetyo@astridogroup.com	081993457888	$2a$10$fn2KQaSjqiUFpaUE6sceTOrSZ7A2q5tdnZomjEDYE9H/ffJxWcdBq		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.916584+07	\N	\N	Astrido Toyota Cileungsi	SMGR	MAIN	\N
b7eb3232-3a91-456e-ad22-11978c312527	Djojo Poernomo	djojo@astridogroup.com	08156135131	$2a$10$MJ1V5rTxHwg8gMN9YL2ekeix4uAOGea2/27kH.pQnFnBO8bBBMlBq		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.916682+07	\N	\N	Astrido Toyota Karawang Barat	SMGR	MAIN	\N
dfda1f27-6570-4f84-9cc5-2dc7634946be	Anwar Ujang Setiawan	anwar.ujang@astridogroup.com	08118687636	$2a$10$ZR8iwcOKgsi4/dLlZiCaaeIOP6PSz.Y4ntj8uT8PP7b0VzlbMtwS.		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.916763+07	\N	\N	Astrido Toyota Pondok Cabe	SMGR	MAIN	\N
8bb9698e-7f24-41dc-956c-efd88fbd6ce9	Anton Wijanarko	anton.wijanarko@astridogroup.com	081585574354	$2a$10$KPa5ZgnDPhtL527u7VGOUe1rAbeuP.YNjMxh/J47eb3a2PPIZnk7W		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.916849+07	\N	\N	Astrido Toyota Tangerang	SMBP	MAIN	\N
e0dce9b6-29e4-444e-adcc-14fa348244ae	Eri Susandi	eri.susandi@astridogroup.com	08122000614	$2a$10$1S9wd4gbqLe7RebhpVwNuOh9PlMJYXqQWhNkeZyldIEWeij9s/LuC		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.916931+07	\N	\N	Astrido Toyota Yos Sudarso	SMBP	MAIN	\N
01a6644d-b2bc-446d-b944-8208dc540a54	Romi Arfah	romi.arfah@astridogroup.com	081380463946	$2a$10$C7tUmaAN93HgGp0c/4PTaOxomNnFoZtSDphqfK0eXGlMl5w1SYNxa		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.917011+07	\N	\N	Astrido Toyota Pondok Gede	SMBP	MAIN	\N
07bb69ce-0b5b-4145-adf9-525175e84523	Daniel Gunawan	daniel.guna1@astridogroup.com	0812 86853888	$2a$10$Z2niAR9pvOPWDqKhsXfv7uu3LiDHMHA/wVon1/J1Ta2phbdpLiZtC		\N	\N	VIP	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:06.917125+07	\N	\N		President Commisioner	MAIN	\N
70202e72-3e48-47c3-aa7c-b7333f2dd75d	Rian Prawira Sufani	ryan.qishan@gmail.com	081360626767	$2a$10$OO2Q6QKJv5dSHKjgcEDTUOcNUtopXRn/y4L8A0wq4NgBYY5AKiSf6		\N	\N	Regular	Mr.	AUTO NUSA ABADI	2024-12-21 17:12:06.917206+07	\N	\N		Opertaion Manager	MAIN	\N
10b7c451-4dc3-40e2-abaf-9289f79a832f	Supriadi	supriadi@nusatoyota.co.id	081236939991	$2a$10$CmguoN/e/CUeqyM0TuAiDO3cUPoUkGUjdM4U4pHr7qt.w/yKG8kTW		\N	\N	Regular	Mr.	AUTO NUSA ABADI	2024-12-21 17:12:06.917291+07	\N	\N	Auto Nusa Abadi	BM	MAIN	\N
7715980f-8946-4a42-a72f-a63691aa616a	Ricky Pramanta Tambunan	ricky.tambunan@nusatoyota.co.id	085210517981	$2a$10$91RHNVDaipWDCHDkkkWAM.sDePhETEoul94nV2RJ8Fx1QJLA6.9Ri		\N	\N	Regular	Mr.	AUTO NUSA ABADI	2024-12-21 17:12:06.917369+07	\N	\N	Auto Nusa Abadi	SMGR	MAIN	\N
d0a0414a-7535-47a7-892b-78cc726c2dd3	Jap Ernando Demily	ernando.demily@tso.astra.co.id	08121205545	$2a$10$DnGm79M27CWgOFOCMnD0J.sQIU6yhiDzolA3mjqpdUNOojzscYeD.		\N	\N	VIP	Mr.	AUTO2000	2024-12-21 17:12:06.917444+07	\N	\N		CEO	MAIN	\N
9b7429ce-b8d4-451f-9f0a-8a750c584aad	Yagimin	yagimin@tso.astra.co.id	0811640117	$2a$10$gSUcVvOKNI6OPIsf0cgA2OGpAbio50dzEQE/xhgQrH1.xwa9CGI9i		\N	\N	VIP	Mr.	AUTO2000	2024-12-21 17:12:06.917523+07	\N	\N		CMO	MAIN	\N
831494cc-166c-4b12-9204-aae046a3e4e5	Nur Imansyah Tara	nurimansyah.tara@tso.astra.co.id	08159912000	$2a$10$BrlCqlEC7ICdQ7e38acQIOfhPebaPqRGOudqb5EZiTxysldO5CnT6		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.917601+07	\N	\N		Marketing  DH	MAIN	\N
9d1b1f17-005d-410e-8aba-7fdd2227e7c8	Biyouzmal	biyouzmal@tso.astra.co.id	08161854876	$2a$10$0S6gf8vAVo0EOLLqEJ/eZ.a.alA/Cqk6kQFqGbliNWwzp4jt9C27y		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.917677+07	\N	\N		Regional Business DH	MAIN	\N
ba9b36a2-6f43-429a-b6f5-befb691cdcdb	Gondo Handoko	gondo.handoko@tso.astra.co.id	08111112200	$2a$10$tD.1/a9Cv/vd2OzyVHyTpO8TExGobsVDNMdC.SK07w4uLDMbzFUOa		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.917755+07	\N	\N		Regional Business DH	MAIN	\N
86b3373a-91db-483f-b91e-50fbcb4760e0	Royen Bonggal	royen.bonggal@tso.astra.co.id	08121003012	$2a$10$SUWL8CV3WrtQVGK/qn.1NuR7Kc9nOJFPVEbceEdljDdg6RsEcIyTe		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.917833+07	\N	\N		Regional Business DH	MAIN	\N
337e9bb7-8232-45b2-b23e-4b6bbb8b5fd2	Riyanto	riyanto@tso.astra.co.id	08158986716	$2a$10$jTQgtxfhUmgmy8GPPHuDXOLEfJK0nAJeHTMZAt3Wz1nnORLSznKgW		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.917906+07	\N	\N		Customer Experience DH	MAIN	\N
131760dc-3f47-4600-ba7b-62ea1a7d8b3b	Kemas Henry Kurniawan	kemas.henry@tso.astra.co.id	08121055739	$2a$10$EIR0Yr1XdvUmUMr1cOEFu.M0sT6JTg0Ttq.RCO5ZO3Q/bzjHy6UOC		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.917984+07	\N	\N		Business Unit Division	MAIN	\N
99ff9938-8c9a-439c-bd96-807c2c66afe2	Zuriaty			$2a$10$4SN5ucwNpBgLx/GlfdvOxu3kk.V0xaMR5As0wSM/W38HS6.3bUCwG		\N	\N	Regular	Ms.	AUTO2000	2024-12-21 17:12:06.918066+07	\N	\N		Human Capital & General Service DH	MAIN	\N
67053edc-8806-4985-a91c-73c4b6438f15	Lim Steven	lim.steven@tso.astra.co.id	08129095541	$2a$10$mC1LD9kI2.tLZXaNagykZuPWyi.ArDEfkqg9PkiS0NX94/X1I1BHO		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.918147+07	\N	\N		Senior Area Business Manager/ BM	MAIN	\N
aa25889b-5255-4d3b-bce2-33fa51313f71	Wuryanto	wuryanto@tso.astra.co.id	08158812000	$2a$10$g9DWkTucbleIzfYAmDq57uiYrOvxqqCgkNU.sCsUJbEsc.jP5bgLW		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.918226+07	\N	\N		Senior Area Business Manager/ BM	MAIN	\N
1368c497-bf1d-4d9d-a25d-93a80efaef37	Herry Deswanto Tedjo	herry.deswanto@tso.astra.co.id	0811165655	$2a$10$q6aY6fYh4QI5mAIBK.SCveDOXQ9PTbyfLvwH27I9IOS7sbglfnld6		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.918319+07	\N	\N		Senior Area Business Manager/ BM	MAIN	\N
e6fce606-84dc-4c62-a525-58d8739e3a01	Riki Rusdiono	riki.rusdiono@tso.astra.co.id	0811871711	$2a$10$lQy12cQHUyXihk19i8GxmecXFWIzVGYpJz.YjHczTSXccLYiM1vp.		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.918455+07	\N	\N		Senior Area Business Manager	MAIN	\N
217fc1fd-03e2-459c-9503-cfaa19aa6e94	Herry Liu	herry.liu@tso.astra.co.id	08116187799	$2a$10$a4m3uScqLD360MGpUQpJOOZ4HTeHIDjp3YgFpXFG.obJJlaMS.bmy		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.91855+07	\N	\N		Senior Area Business Manager	MAIN	\N
420d1671-67d9-4d7d-9bd7-c9fdda9fc8ee	Haris Prasetya	haris.prasetya@tso.astra.co.id	08161317828	$2a$10$If7ftVBDr/HjaQJpj81CNu2ZWxNsqwO7IN6e5kQs2QllMot7kd9u6		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.918639+07	\N	\N		Senior Area Business Manager	MAIN	\N
77a6de05-aa8e-480a-b085-046b2b8c71c6	Faris Hengky Irawan	faris.henky@tso.astra.co.id	081335820000	$2a$10$RrJ4tcCbHB23hGhMrFUfe.XntE2ozCgqaR2QwLWbdIK8FTw93UC52		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.918747+07	\N	\N		Senior Area Business Manager	MAIN	\N
f4401169-b2b8-40d9-94a9-213889ab8151	Rudy Andre		081806703857	$2a$10$PLH4hdH.OGXEf6HY0AAFFugJLP5Qmtxmqh6Tijr/G1NQE6saX7Bmq		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.918827+07	\N	\N		Senior Area Business Manager	MAIN	\N
f69f3234-3130-44f0-bf4e-8e1cfb707fcc	Arkan Nur Robby			$2a$10$ZM5L31l4gVDOJW/Cqp/aputbezlHGdRI1/C70BdIX.0MSJ7GEdfLO		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.918927+07	\N	\N		Digital Product DpH	MAIN	\N
b8873a7f-45b4-49da-9d66-e19479b8fa34	Edwin Suryahendarta			$2a$10$rUdY2t2ak1Nb5XwS3TyVc.nzcEC4KlogqcPX4r8dnFs35BWpugytG		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.919015+07	\N	\N		Human Capital Development DpH	MAIN	\N
c87d380e-3b63-482b-aae5-0cd494ed7577	Bayu Dwi Prakosa			$2a$10$h7HWVPfe6/dQvNy/DF9MA.2.e7XFEP19izWvZ15ndsQhU1UV8svXa		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.919094+07	\N	\N		Outlet Development Dept. Head	MAIN	\N
800edef0-a710-4b43-8ba9-658a7adfd4ce	Rio Cahyoadi	rio.tjahjoadi@tso.astra.co.id	08128964018	$2a$10$FFj3zjlpKq.IBlE9pxbztex.SW6rJMUq8pRZe9SKwbpyRCUGxHb/m		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.919173+07	\N	\N		Sales Support & Demand Supply DpH	MAIN	\N
41e2117f-1069-44bd-8d3d-0fff3c90da70	Jaka Kardana	jaka.kardana@tso.astra.co.id	08176768476	$2a$10$ENo44yjFxHCCKiecsXByJePgV/7fd6EG7AvD1AG.ur7HH.q9OpCkq		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.91925+07	\N	\N		Sales Program & Marketing Communication DpH	MAIN	\N
463dde59-6866-48bc-97c1-33929084422c	Yusuf Bahtiar	yusuf.bahtiar@tso.astra.co.id 	081806278873	$2a$10$8A3LIQWkRDPb1/Vluf/LN.x7aruviPlpGE1062ssNspke29A0556q		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.919327+07	\N	\N		After Sales DpH	MAIN	\N
af19b61e-431b-4012-806c-c92918035f0b	Henri Fitriadi	henri.fitriadi@tso.astra.co.id	08121055665	$2a$10$Lj5U.Oou5PGS8aPwKWZW.OrUebRPO3y9xMNf0CLvXpLNwB8C44QTi		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.919404+07	\N	\N		Business Strategy & Operation Otoxpert	MAIN	\N
9cfc12c4-c599-49dd-be0e-06f1ade2a427	Sahrudin	NA	NA	$2a$10$liYToboK/tcvew8c8dxikeibrSXMMmXK7hq99E3sloomgVZDHwqJW	\N	\N	3374774e-6fb6-4b0f-ac01-96dd85c4bc48	\N	\N	\N	2024-12-21 17:12:07.592479+07	\N	\N	\N	\N	SPOUSE	\N
0f61b244-fd70-481c-af26-fa4a1072b86c	Raja Nami Siregar	raja.nami@tso.astra.co.id	08562930372	$2a$10$VyVhEh0WTBGGp51Emd/Wsup/83eKXVLTxNnYi4QEu76VWNVbl2efe		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.91948+07	\N	\N		Customer Relationship Management & Data Intelligence DpH	MAIN	\N
e27b3281-b0ab-4cbe-b06d-90b0defab882	Yoke Kurniasih	yoke.kurniasih@tso.astra.co.id	0818733684	$2a$10$jPw08q9pWytZpoF7Me6XkeFbtE6quX8rp2nzgI9FTyvgSctHbcdrm		\N	\N	Regular	Ms.	AUTO2000	2024-12-21 17:12:06.919558+07	\N	\N		Network Development & Customer Relation DpH	MAIN	\N
613698eb-fc77-432b-ae04-608480dfe0fc	David Tuerah 	david.tuerah@tso.astra.co.id	08126052000	$2a$10$pd0mhERCzsTVez4fWQN9yO3cuZf44KNMrHAwr1/0t0V90L.z0u1pq		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.919787+07	\N	\N		TRUST DpH	MAIN	\N
6c6d33e5-463d-4988-8600-997445c27135	Henny Gunawan	henny.ten@tso.astra.co.id	08123031818	$2a$10$oL8oZB1pPCAAIAg93z1.f.RY65Sm7ZL29FN1sngh.M1KKtVLKJXfK		\N	\N	Regular	Ms.	AUTO2000	2024-12-21 17:12:06.919864+07	\N	\N	AUTO2000 Bintaro Jaya	BM	MAIN	\N
5f38a6d8-5d7b-4235-b2de-2d7499269242	Gerardus Felix Widyapranata	gerardus.felix@tso.astra.co.id	08159295339	$2a$10$fZDzn9.NDzw8a..1Mh1mSOvS4f6GLHSpWLiRneGmb11z5R1DQ9oF.		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.919942+07	\N	\N	AUTO2000 Bumi Serpong Damai	BM	MAIN	\N
d63ffb64-8fe8-47d4-8d10-658c939ca99e	Mardi	mardi.raman@tso.astra.co.id	08161171910	$2a$10$V6t.1Xp/cOLKe8GmULE96ea14LDLFwoZa7AKcmwCDrNg2CFjmJJYO		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.920026+07	\N	\N	AUTO2000 Alam Sutera	BM	MAIN	\N
660d2523-d656-4c2f-8831-18e0f728b8eb	Hendry	hendry@tso.astra.co.id	08129023951	$2a$10$QWFyZxv.piv7GuQNKtKIIOkV1LUCStIbXHxL7Gm//DeCm7P2NfJq.		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.920111+07	\N	\N	AUTO2000 Tangerang	BM	MAIN	\N
8c0919d9-a9f4-443f-afea-fe230385491f	Achmad Willy Arifani	achmad.arifani@tso.astra.co.id	081315050800	$2a$10$I4mevYq5moaFBx1I4u8laOcUOyfW203IJtEhPaD/VlJOl6OCaWZ9G		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.920189+07	\N	\N	AUTO2000 BSD City	BM	MAIN	\N
a663b272-16d7-4f0e-9c00-def78abd3963	Ronny Kristiono	ronny.kristiono@tso.astra.co.id	08161807205	$2a$10$2fPnmdAzGTOcATJFirsKVOoDiTM2/ITTIORR1OSBzLz8PzfJwrohW		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.920269+07	\N	\N	AUTO2000 Pasar Kemis	BM	MAIN	\N
cc5c92f6-4812-4f43-ba98-8982f803e7fe	Edy Susanto	edy.susanto@tso.astra.co.id	08192682000	$2a$10$5s2zQ0zuzUftPRZ1QclnN.7o2eqtgLhtu6G5SD17eG5FHF5lyzv7K		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.920348+07	\N	\N	AUTO2000 Serang	BM	MAIN	\N
9ec53ff7-8ff5-492e-aa2c-4800427da04f	Michael Loman	michael.loman@tso.astra.co.id	08176736159	$2a$10$aJMjGs1vQN3yliKl3qeihOZT2DK06IdTiIuwmX4wOQjfGVbZNhlwq		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.920435+07	\N	\N	AUTO2000 Cikupa	BM	MAIN	\N
72811851-428f-4889-82fc-396f3214dc73	Cevano	cevano.nodas@tso.astra.co.id	08122487710	$2a$10$HBEwedmsLSlk6dDd4CLSHeNbbWaLRpEsZMt27yCulNK80RUJCQx3G		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.920533+07	\N	\N	AUTO2000 Kramat Jati	BM	MAIN	\N
26bdab60-e6da-4c29-8bdb-966eee89bb44	Gavin Abdipranoto	gavin@tso.astra.co.id	081320322000	$2a$10$dv.FgGXp8SMCA5kxrJrSd.FgMGw.OuLLSKHCLUJIFXiMYnS8xOkiu		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.920659+07	\N	\N	AUTO2000 Pluit	BM	MAIN	\N
8499f935-f6b8-48a9-9db7-65fab8d784b0	Martin	martin.djakasaputra@tso.astra.co.id	08121055744	$2a$10$.z/gCgdwv/aqtNDjWQcMJOj878tlEGgur/BWKwcwZjT4TRDlqrL1m		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.920759+07	\N	\N	AUTO2000 Yos Sudarso	BM	MAIN	\N
d730be94-c3a3-4583-9ee6-ac1ef25255a5	Meikel Wijaya K.	meikel.wijaya@tso.astra.co.id	0811892198	$2a$10$MGwCBNnRW7PkpXrrHW2yNOPFonevbkmMfJd.RUYQoJ7lclAm0fkuG		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.920841+07	\N	\N	AUTO2000 Muara Karang	BM	MAIN	\N
a1307b08-aa85-4035-beaf-382b69477212	Ricky	ricky@tso.astra.co.id	081389332000	$2a$10$ti8Yp53SgdWZFKI1p8WYEuFqJPcu9acuzE8s9Oh0YH4EXpmDc8oby		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.920949+07	\N	\N	AUTO2000 Kelapa Gading	BM	MAIN	\N
835c1bdf-abe0-4755-a2b3-0867d7d6e48f	Indra Maulana	indra.maulana@tso.astra.co.id	08121333722	$2a$10$0q8Q.V3sPT2e65dgQzm/r.V0Q4qyq8a6uQ8/kL9DnofQByNnqn6lW		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.921026+07	\N	\N	AUTO2000 Cilandak	BM	MAIN	\N
bd5f1dff-cc1f-4a22-add4-1c9099a798dc	Anton Harsoyo Sapoetro	anton.harsoyo@tso.astra.co.id	087816682000	$2a$10$ffxJqmnOSfpm96VNAeyqr.7rHFg1FBSRQVRF.ukOos9q9W67qQOVO		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.921102+07	\N	\N	AUTO2000 Radio Dalam	BM	MAIN	\N
67b79a10-7fed-4876-9440-8cd684440f4e	Joanes Toni	joanes.toni@tso.astra.co.id	0816799917	$2a$10$6I.vHxU4UfyKdLg5YErdI.FIkaVC4xBu71KnsM7NC1.SyM5kGjR1C		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.921179+07	\N	\N	AUTO2000 Tebet Supomo	BM	MAIN	\N
909ec230-b4e6-40e4-915e-f082ef02e17a	Rionaldy Mayer	rionaldy.mayer@tso.astra.co.id	08562311348	$2a$10$cTY/eiVQE24wLFYEHb0r0eIVKBa0oz93vbla28rbLokYuLJEYjyqq		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.921257+07	\N	\N	AUTO2000 Tebet Saharjo	BM	MAIN	\N
d2e563f6-063e-45c6-8d79-c7cf32aa69b9	Eddy Yanto	eddy.yanto@tso.astra.co.id	08174832000	$2a$10$RswKnGgzLsXZ7b.dhaqRde8iGQn90A6n3NLuKvnNGJ5onOzsd/s8S		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.921333+07	\N	\N	AUTO2000 Krida Cilandak	BM	MAIN	\N
8de8affa-5a45-4283-b8f4-de27727a637b	Syaifuddin, S.Sos	syaifuddin@tso.astra.co.id	082257612000	$2a$10$VVH1c23U5nWsOhP/5zjB3u33t00JC/xMfGV.tyHmQ3ZwHKHQuAj0e		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.92141+07	\N	\N	AUTO2000 Lenteng Agung	BM	MAIN	\N
0a040b05-9f9c-4d98-8727-8d9952a72a46	Dhody Trihananto	dhody.trihananto@tso.astra.co.id	0811981980	$2a$10$XGPFxVtvPG0t9LCEpkro2.liI1OJ.TtZqt2mFBFiMl59NXJkcnfPC		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.921487+07	\N	\N	AUTO2000 Wahid Hasyim	BM	MAIN	\N
c15dcc35-9435-457c-8cd3-9b4ba295b729	Chitra Dewi	chitra.dewi@tso.astra.co.id	0818825034	$2a$10$ldqvhMX5gy7W6p9DSaksa.iyVXlvxUmfXXF3zokf4nMnyQlkJS2Hm		\N	\N	Regular	Ms.	AUTO2000	2024-12-21 17:12:06.921572+07	\N	\N	AUTO2000 Juanda	BM	MAIN	\N
58af108c-c33c-4abf-a4e7-36f10420663f	Yanchie	yanchie@tso.astra.co.id	081806356009	$2a$10$OBd8tGV19ypnEetAdxCdIey3OSpo3CoYM3l18irVv7T5GScrnsWqi		\N	\N	Regular	Ms.	AUTO2000	2024-12-21 17:12:06.92168+07	\N	\N	AUTO2000 Bekasi Barat	BM	MAIN	\N
c451325d-d936-403e-8c55-1fe643351115	Johon Laurens	johon.laurens@tso.astra.co.id	081805444838	$2a$10$05gwv2s723GtH0rrVJTctuINmOaMAuAnGXFYuRNHQ1RgL3vN6Mf/i		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.921874+07	\N	\N	AUTO2000 Pramuka	BM	MAIN	\N
96a06f66-2e7d-4559-8892-7928a7b1c2ef	Agustinus Miranda W.	agustinus@tso.astra.co.id	08122022402	$2a$10$JRaYF1g9XQIho3cMHpb4P.tZ7earriA1fTXmf2hIM4ZBw3oKTCG9C		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.922066+07	\N	\N	AUTO2000 Salemba	BM	MAIN	\N
f861e942-7bfc-4aae-8b18-cc1e5e27d0cb	Agus Salim	agus.salim@tso.astra.co.id	0816819072	$2a$10$SH0oKQBFDUlTbF/QY4kq9uKgvVHacqOky6qrih4UcZ3bdnOhA119C		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.922215+07	\N	\N	AUTO2000 Cempaka Putih	BM	MAIN	\N
b164440f-c0e2-4713-89a3-d8ed8d7d64b9	Vicky Fernando	vicky.fernando@tso.astra.co.id	081314762000	$2a$10$hraT9W5k5jhCOi5iDf/e/exhBiBycCmwKowa2jKlHPyoZDfqdi0Ne		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.922378+07	\N	\N	AUTO2000 Sudirman Menara Astra	BM	MAIN	\N
aded4bc4-1b7e-45d3-a563-9bd300a56e08	Andre Iryanto	andre.iryanto@tso.astra.co.id	081809008539	$2a$10$b8iGcXYwKMY0KvXdZLVMyO8PRaD884uhDHcfEsnNSMaL1hmrulmZW		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.922473+07	\N	\N	AUTO2000 Angkasa	BM	MAIN	\N
7347f994-55d6-4e95-946d-0c0a12bbd6d4	Rudy Yohannes	rudy.yohannes@tso.astra.co.id	087881352000	$2a$10$1zhKhgGBgWxFY38yQjVAlOsP9h5bgaEYT1JHiDKml45rEab/sgI7i		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.922588+07	\N	\N	AUTO2000 P. Jayakarta	BM	MAIN	\N
31721632-0451-4c04-8889-f72946790106	Ridwan Tirta Prawiro	ridwan.tirta@tso.astra.co.id	081224923300	$2a$10$TZZws0os55YyVcvuvoX3puzth.q1X5GtcNExvWe/JeozNhtLKNoi2		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.922824+07	\N	\N	AUTO2000 Daan Mogot	BM	MAIN	\N
703ff971-72fa-4229-a1d0-4d0e9df6686e	Junaidi	junaidi@tso.astra.co.id	0816936793	$2a$10$BRY4DdIp1/B9G0ChbeghouMThzCqJ0WJiGaFYax.ebY/AvdbToX9i		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.922927+07	\N	\N	AUTO2000 Puri Kembangan	BM	MAIN	\N
6f7ad412-e37b-4aff-91e6-5e2c621b14f4	Evi Soviasari	evi.sovia@tso.astra.co.id	087882502000	$2a$10$hLIqh2OqgS3kA7ET2SjjUezGVTWMfsmj2VoExa9q7pQFkDkzFD8vK		\N	\N	Regular	Ms.	AUTO2000	2024-12-21 17:12:06.923058+07	\N	\N	AUTO2000 Kapuk	BM	MAIN	\N
f99be674-ea80-4a92-9738-c576f178484f	Teddy Winanto	teddy.winanto@tso.astra.co.id	085231113232	$2a$10$LeSKbAU869KnsIEyAFi1qOty53pwwcMN53jewcsTcb/sxWsuBGWGS		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.923176+07	\N	\N	AUTO2000 Slipi	BM	MAIN	\N
783d3839-1a53-4a87-9135-2614479467f9	Lie David	david2@tso.astra.co.id	081807233299	$2a$10$i2adGZglORT3nCUsb/3Xs.pIODs7DV58chDMirnLTNkfLQDaYNWNy		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.923279+07	\N	\N	AUTO2000 Mangga Dua	BM	MAIN	\N
79cab934-bb33-4f86-9cac-d36177e89f3d	Yayus Sutrisnanto	yayus.sutrisnanto@tso.astra.co.id	0811111438	$2a$10$Ln/DdGu9TH3t9iXOQnnjLuLLGFny67G7dO/ypiANUYZiK8VKjup9C		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.923372+07	\N	\N	AUTO2000 Cikarang	BM	MAIN	\N
eeb7605d-530c-4194-a3fc-f11ae91e1a6f	Budi Sahputra	budi.sahputra@tso.astra.co.id	0818876687	$2a$10$2dIaUptB5z2U7cXtnV.FMuyYWmtPeYx.YIZjLR.tjwFeEWHTm5Fti		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.923457+07	\N	\N	AUTO2000 Bekasi Timur	BM	MAIN	\N
70ca1463-79af-4abd-ba7e-b962367ca894	Iwan Tediyanto	iwan.tediyanto@tso.astra.co.id	082123236125	$2a$10$3/Pr3f39eozsF4CFgM1zKee9c55CCxN3DtnXme5TlIXl2IVYNuMX.		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.923538+07	\N	\N	AUTO2000 Cirebon	BM	MAIN	\N
197fae06-ae1b-486d-90ac-55b2b1e0e60c	Heri Hermawan	heri.hermawan@tso.astra.co.id	0818902000	$2a$10$E43ZOuNEHKb.Ovvvc9B3m.ZVv3iFjEDNwH92CQmNIWrsKKk2l4.qq		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.923618+07	\N	\N	AUTO2000 Bogor Siliwangi	BM	MAIN	\N
a5e74f84-331e-4552-9b1d-f65695d59ebf	Andi Chandra	andi.chandra@tso.astra.co.id	081573070002	$2a$10$gKEOiuxcP.ame1VtvY3oxuSChlwpWFH4/yBCupalEcy1DoJJfuo3K		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.923695+07	\N	\N	AUTO2000 Cibinong	BM	MAIN	\N
d3bfface-0532-411c-bbb6-abac4f0fe223	Suriyawano	suriyawano@tso.astra.co.id	08126089053	$2a$10$TRPTFH005v7XW2AeGlsc3.LzhzEgVStokF3eLqoicT8CF3pZp1u5m		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.923771+07	\N	\N	AUTO2000 Bogor Yasmin	BM	MAIN	\N
c0006efb-774f-4a6e-a2f1-8559d2541aee	Aloysius Socrates	aloysius.socrates@tso.astra.co.id	081218594580	$2a$10$vqjhJ4rthCtsKyPuiMVEcuWVZGxQKkypVSB1pg.dISM3rl9n5/ysy		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.923845+07	\N	\N	AUTO2000 Dramaga Bogor	BM	MAIN	\N
f13426c4-bd45-474d-ac72-702b1f6825b4	Ronald Aloysius Pasman	ronald.aloysius@tso.astra.co.id	08122020698	$2a$10$7nToH5OGVNYte1LYtcaSveO2QnzoRvHI0XIgHPB2AI9wgBqUzJjDa		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.923925+07	\N	\N	AUTO2000 Karawang	BM	MAIN	\N
a95f279a-8c46-485d-bab2-8292cf138cf2	Rahmad	rahmad@tso.astra.co.id	085291040001	$2a$10$z8N/GjlbN9Jm/BIDCTspiuvXXFUIEBOILacnoGJbUcTSzF1KyyT2C		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.924002+07	\N	\N	AUTO2000 Cikampek	BM	MAIN	\N
69472ebd-4c38-4210-9312-2ae9f30f01ed	Tony Susanto	tony.susanto@tso.astra.co.id	081320387557	$2a$10$D5evdK07kc9xW2N/rxLy6OTGpt2FCWm2Ym5UCc93ndrIkBy4bpXRO		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.924081+07	\N	\N	AUTO2000 Purwakarta	BM	MAIN	\N
800d4a34-3929-4743-b0f4-85744fa14751	Allen Hadikusumo	allen.hadikusumo@tso.astra.co.id	08129928978	$2a$10$uCgFEntU9WzjG3wazYD0WOrg.4hbNMh/o6nRPmkYV5tUaAV2hh/kC		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.924249+07	\N	\N	AUTO2000 Pasteur	BM	MAIN	\N
e2255400-0866-4821-b8e9-1544137ee075	Rusman	rusman.halim@tso.astra.co.id	081321392000	$2a$10$8ICwx2MbIwfQ7cmrcR7.1.A82kUd4qoSuOGHx229KqiVrn1z5xtGi		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.924329+07	\N	\N	AUTO2000 Asia Afrika	BM	MAIN	\N
f1d3c651-90f9-48ba-ba5e-fe6d56bf4119	Antonius Fajar S.	fajar.sutrisno@tso.astra.co.id	0811229315	$2a$10$7JSYbZiE6a.Di/iCbHNes.Q6EcD8/fUTLAXYomc.wzD2YgNTXjEd.		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.924409+07	\N	\N	AUTO2000 Soekarno Hatta	BM	MAIN	\N
925f59c8-fa89-46d2-a3a2-d8cb3cf262fe	Jony Alexandra	jony.alexandra@tso.astra.co.id	0811223324	$2a$10$K91QX0RXjkHb5pWrwxfAbOaelYaxZLBK1MQaIQbDQCW2LuSU5g7Dy		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.924487+07	\N	\N	AUTO2000 Garuda	BM	MAIN	\N
ff69df42-d9c0-48db-9073-06fbe75161c3	Romy Syaputra	romy.syaputra@tso.astra.co.id	081324635874	$2a$10$ioRcOHCBiHSe2ee.g8dPaexW4Fn0oNFRNg3bxILLrvoLapCuArR6m		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.924568+07	\N	\N	AUTO2000 Cibiru	BM	MAIN	\N
8e27f78e-6241-4bc5-9818-3f9ee9142bfa	Buddy Setia	buddy.setia@tso.astra.co.id	0818134473	$2a$10$UVPXjLkOvz1PStxCD9O74OHdDuUB9LnXjDMqsdZNnFJjP32DJBi/a		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.924647+07	\N	\N	AUTO2000 Bandung Suci	BM	MAIN	\N
2d8c8ac0-f8cb-4a73-9700-0e733f3c19b5	Pius Wiranata	pius.wiranata@tso.astra.co.id	087726062000	$2a$10$PlFAzsTnur7JvQRfhv1GH.FE/qb8DZByZrwlKRW8yYd/UvFXMCCS6		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.92473+07	\N	\N	AUTO2000 Setiabudi	BM	MAIN	\N
947555f5-cd5e-42dc-a5b8-b7c8c4a8ec87	Luqman Hakim	luqman.hakim@tso.astra.co.id	081233937888	$2a$10$Z5dr2dnYBFIVCCq8QVOROOeE6QcWf61v.574j35jAL50UhKmOai4a		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.924816+07	\N	\N	AUTO2000 Madiun	BM	MAIN	\N
38e20e4b-a48a-49cd-a4f1-9028b9562862	Wahyu Adhie D	wahyu.adhie@tso.astra.co.id	0818201812	$2a$10$WsVC8Ir3vYpH5B9mUZT3duv2MSEUtbAwhqEU7KGY6X.xxTwU0VpU6		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.924947+07	\N	\N	AUTO2000 Sukabumi	BM	MAIN	\N
806faef2-c110-405a-8b72-8842304688fb	Riki Efendi	riki.efendi@tso.astra.co.id 	081806712000	$2a$10$vftO7owlKUBY4PGBYQzZn.KMS0.5sUiEScVN7siN46.ho2PjhcrMS		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.925033+07	\N	\N	AUTO2000 Indramayu	BM	MAIN	\N
cf3e0fea-d2be-4140-8a77-0153f657b0c0	Bernadus Dodie Apriliyanto	bernadus.dodie@tso.astra.co.id	081227032000	$2a$10$16ZG4vas6gAZZlWaBUBVBOFZgiGoDWT2YA7nD7wwaRDrVelzvpXcG		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.925128+07	\N	\N	AUTO2000 Kuningan	BM	MAIN	\N
018db8d7-c79d-4365-a4b6-5dcc9ce5f5f1	Andriana	andriana@tso.astra.co.id	081319068309	$2a$10$tuC0riOexDr0v3HgSUdXD.TukEFmDAssQt8m.FYWFU4UlTXJjzrK2		\N	\N	Regular	Ms.	AUTO2000	2024-12-21 17:12:06.925219+07	\N	\N	AUTO2000 Grand Depok City	BM	MAIN	\N
0adb89c7-4e74-458b-8cd7-380521198dd2	Soen Lay Alias Djoko Soeprapto	djoko.soeprapto@tso.astra.co.id	08123481115	$2a$10$DtTCiC3FQ87OXgZT9IdM5u5tCRvNMs/ngpFzodOKh62w5ZGnVk9Gm		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.925355+07	\N	\N	AUTO2000 A. Yani	BM	MAIN	\N
9962de4c-a591-427c-a3b8-43875284d42b	William Harianto	william.harianto@tso.astra.co.id	0818122000	$2a$10$CmHPfgl29QbSYWB3/hP43ud6bX16vt523nKEjHuZKIP0sWllf1JP6		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.92546+07	\N	\N	AUTO2000 Pecindilan	BM	MAIN	\N
24bc3121-c79b-4446-857b-4304a60d945a	Andreas Awan Nugroho	andreas.awan@tso.astra.co.id	082159592000	$2a$10$i0dX8ZmshFNuvbuQ0ENkru5pNK2xGCKENohupGbhuahtEAx/WmEi2		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.925563+07	\N	\N	AUTO2000 HR Mohammad	BM	MAIN	\N
7da1b712-1c33-4862-8d0a-77cb7c8c5596	Jogi Hartomo	jogi.hartomo@tso.astra.co.id	082231676588	$2a$10$43jDSfbhahYTKdg4fKwiqOnsGrhFBCsNKhVoacjCzVRus84smuifu		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.925846+07	\N	\N	AUTO2000 Jemur sari	BM	MAIN	\N
18d9a033-e57e-4a28-89b7-0fd6b850400b	Michaelwen Kurniawan	michaelwen.kurniawan@tso.astra.co.id	081332242373	$2a$10$tBi9DnZ2sycnv7ck1N6TTehi8U.u.AiofD6Q1CrvlbK8grLaGm.ee		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.925933+07	\N	\N	AUTO2000 Basuki Rachmat	BM	MAIN	\N
c4d78394-89af-4803-814f-aa8f0721fe1c	Jimmy Irawan	jimmy.irawan@tso.astra.co.id	081321377000	$2a$10$UsATAm9qhLEUyP/2OzpxauY1007vT9i32h0x6M9whcvZH8BIVWS2O		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.92602+07	\N	\N	AUTO2000 Kenjeran	BM	MAIN	\N
89b9db08-d855-4ffd-85c3-0a248eca5427	Steve Virgino Tanasaleh	steve.virgino@tso.astra.co.id	08123566730	$2a$10$By8VmH.e36wGJNGcWSE8T.kBf5ncQ9Yg7fpsBRO4xtp.OBDONcUxy		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.926104+07	\N	\N	AUTO2000 Kertajaya	BM	MAIN	\N
bc61db78-d71a-438e-b7dc-6874536ae1fc	Radityo Wicaksono	radityo.wicaksono@tso.astra.co.id	082141202000	$2a$10$kLKRnY2ib99GqjBYWoWXaeJZInGvFB1bz7iOxHeFLN3.Q1JdfTszm		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.926187+07	\N	\N	AUTO2000 Pasuruan	BM	MAIN	\N
9265c72a-3ffe-40a0-8b7b-fcd352799848	Iqbal Husen	iqbal.husen@tso.astra.co.id	081315863218	$2a$10$9k9TrfgXM8Qrk4XqMsa2KedTJ1YVG8DOdHj3lxnoxu2WXPfOQDORm		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.926268+07	\N	\N	AUTO2000 Malang Supriadi	BM	MAIN	\N
045f915e-a043-49d1-bad4-c90fd286f968	Jun Felik	jun.felik@tso.astra.co.id	08113725888	$2a$10$LzDpYkmSdMn8OivZMt88x.T4YBOs9tlAOY/ZqjqFvGwnDi83NMomq		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.926363+07	\N	\N	AUTO2000 Tulungagung	BM	MAIN	\N
b82f166d-5894-4adc-92d1-9469dfd8b368	D. Bachtiar Adjie	d.bachtiar.adjie@tso.astra.co.id	082177551971	$2a$10$cRNrmZvlLgCGBD/A5MOBWexOt/2RHXOhl1e8FT4IJUrlT1GiDey3a		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.926459+07	\N	\N	AUTO2000 Wiyung	BM	MAIN	\N
3aefa75c-5bc9-4c5f-8a70-b525e2f0a28a	Rusli Ardi	rusli.ardi@tso.astra.co.id	081380800694	$2a$10$xSa0rZMmHpHbLF225qn3.uibkRBhAT72OCXFIeEfC.dr4kQZuBliO		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.926557+07	\N	\N	AUTO2000 Jember	BM	MAIN	\N
581cd408-1136-476c-83c1-b63b7ac84712	Sutomo Gautama	sutomo.gautama@tso.astra.co.id	081808291429	$2a$10$ybTc6VwPaWagCIc720mDXu8o.3zwPVu7axwTyI1Y4rEoFY9tNG6aS		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.926649+07	\N	\N	AUTO2000 Malang Soetoyo	BM	MAIN	\N
13c02130-9d3f-4983-82da-b180cc7a7314	Albert Yonathans	albert.yonathans@tso.astra.co.id	081381888229	$2a$10$.2r8epsD96dDVQ909aJYb.AUtIN65jnWc0kYw0EjObf1smOuLR7ai		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.926742+07	\N	\N	AUTO2000 Waru (Dyna Outlet)	BM	MAIN	\N
8f1b5686-0f98-439a-af9d-30b1d9ea26ac	Edi Budi Cahyana	edi.budicahyana@tso.astra.co.id	085105111880	$2a$10$kb7q0eOFuM7lbaHAx1dQi.bxcl26ZQ/PUC7zTipbblaLLGGFh0cT2		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.926851+07	\N	\N	AUTO2000 Tuban	BM	MAIN	\N
3d1aa447-6ded-4968-836f-3fd7a8274703	Dwi Bayu Nugroho	dwi.bayu@tso.astra.co.id	081335672000	$2a$10$M1CPUB5i833TwDDZWG7GSePnCuLccZFbtLvuu8vXHxy.CNT1j1RIu		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.926948+07	\N	\N	AUTO2000 Kediri	BM	MAIN	\N
39d09429-7eb0-4c59-a30f-587976806bf9	Peter Kurniawan	peter.kurniawan@tso.astra.co.id	0818396233	$2a$10$KB2nQcNsd0kT7EIZg9z7juXL49ifTKGiSioVerjwws1l4RBoaKDN2		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.927044+07	\N	\N	AUTO2000 Jombang	BM	MAIN	\N
08ce28f2-572c-4909-a45f-f52471f917a2	Nyoman Gde Tresna Triyana Anom	triyana.anom@tso.astra.co.id	0811385232	$2a$10$.OouHnYoj35Odl.H7hhGNOmP3IAVRRVqZgdV3VKwmPP/h0yBde2eW		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.927147+07	\N	\N	AUTO2000 Gianyar	BM	MAIN	\N
911afb92-2328-4cde-bb16-559fe92eaa42	Arie Soerjono	arie.soerjono@tso.astra.co.id	081231649279	$2a$10$BY6QGruwa..YcCcx.f8fBO4Jy6VQG4l3hmoISyXf00j3ixLH5oRLi		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.927239+07	\N	\N	AUTO2000 Banyuwangi	BM	MAIN	\N
2814a73a-6a9f-4023-8c0c-3e01ba8f6366	Tonggi Silalahi	tonggi.silalahi@tso.astra.co.id	081353330004	$2a$10$X1bZwrsankhPg3jtZ3slkeCmTuTIoHIHbvCI.nV/nBvVp8mzOdq9y		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.927323+07	\N	\N	AUTO2000 Singaraja	BM	MAIN	\N
72561617-b717-4f8a-bebd-9a75ac102bea	Indra Burhan Chan	indra.burhanchan@tso.astra.co.id	081517042000	$2a$10$qSHl27mJDo2p9UvRnhfple/Z4KH56SAYwpaXRzLjqg4qgDrJsYITK		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.927401+07	\N	\N	AUTO2000 Tabanan	BM	MAIN	\N
09942cdc-f8b0-40da-afa1-2435e96c68fd	Aryo Bagus Ardianto	aryo.ardianto@tso.astra.co.id	08111732000	$2a$10$I5OHifUa.9zu8AcjHKRJSOwKcO70Lt1jLuuscrNpU0FKgU9RXtgoO		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.927477+07	\N	\N	AUTO2000 Gatot Subroto	BM	MAIN	\N
b32bc2ef-b169-4b3c-977d-25eb5586989d	David Tju	david.tju@tso.astra.co.id	08116202000	$2a$10$t3.W/BYuvQXKtXOMOrgIveDY3CpEQbJqdvv9Qd7cDHpYv1CFb3JR.		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.927554+07	\N	\N	AUTO2000 Amplas	BM	MAIN	\N
88a3c497-a4f6-4c1d-a093-a60ba2833cf1	Dodi Herwindo	dodi.herwindo@tso.astra.co.id	08126010804	$2a$10$YN5wQsS.3nyn2i8oOveTdusp6vU1vi3B1hG6i5y2yk6aSRDNQ8xqW		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.927632+07	\N	\N	AUTO2000 Pancing	BM	MAIN	\N
67f24ff1-1f90-4e57-a488-93ff007bdf86	Dede Julianto S.	dede.julianto@tso.astra.co.id	0811330796	$2a$10$X/3AybatNoCzFKZf.mYcTeeoc0wPsW8LFGRj8FmRTAI5Rf/Ba.Rcm		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.927708+07	\N	\N	AUTO2000 Medan Marelan	BM	MAIN	\N
05109d36-3d9f-45bc-abc4-050f45c9179b	Yudi Francoice Tango	yudi.tango@tso.astra.co.id	08129535895	$2a$10$2pZ3C/ac8FSgBznT5BKreexI8wK.aoUqngtem5bjJQ9lpbPczitzW		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.927805+07	\N	\N	AUTO2000 Binjai	BM	MAIN	\N
fc1f542a-3879-494c-bad2-bb47417885d7	Yuta Obed Panjaitan	yuta.obed@tso.astra.co.id	08126666610	$2a$10$LL1XS8uPBDWjCq8O91ISUeAw6BVwSl7yGtMeIoz4VzYTopA.ue31u		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.927889+07	\N	\N	AUTO2000 Tanjung Morawa	BM	MAIN	\N
36c4c823-e772-4ce0-8890-4a928f6d880d	Andy Indra Jaya	andy.indrajaya@tso.astra.co.id	081273238809	$2a$10$lWa0HSqeERrhB6MGe/NDuuJigJ6iepa4YT542u3OSwn5wxju5cPqa		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.92798+07	\N	\N	AUTO2000 Rantauprapat	BM	MAIN	\N
bac7a7ae-3d72-428d-ad0c-d50adff3aa89	George Hendrik Tuegeh	george.hendrick@tso.astra.co.id	081351700825	$2a$10$xaiX6M1BJ.XL03pKa.6hdeM2wEdDZAPpCKHf/EjcSTaIxmG.NBKYu		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.928065+07	\N	\N	AUTO2000 Kisaran	BM	MAIN	\N
3d1f6d49-d79c-461d-9929-ca5f03c31c40	Teddy Marisya	teddy.marisya@tso.astra.co.id	085297486228	$2a$10$WLxtwxQivMwRCy0OScqeG.g6Sd9dE0PAh9WnXr.lFzBdATmwSxQIO		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.928141+07	\N	\N	AUTO2000 Padang	BM	MAIN	\N
7d448fc6-5c86-461e-a4e3-246ee3b389b3	Tony Susanto	tony.susanto1@tso.astra.co.id	08188636867	$2a$10$2QO3Bt2mHGx/2SlKBeIwjeLuvbTNypKLqHu6R62EI6mulwgnQ/zv6		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.928218+07	\N	\N	AUTO2000 By Pass Padang	BM	MAIN	\N
6ae90b5d-d8b3-4744-8d1c-f899a335bb54	Lim Beny Gunawan	lim.benygunawan@tso.astra.co.id	081380880869	$2a$10$JTNVOEe9Xshkavz9icxwde9W86s4eCPWEeVeB3vxpvwWBftjVYQ4W		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.928439+07	\N	\N	AUTO2000 Bukit Tinggi	BM	MAIN	\N
53b18008-d189-4d61-b039-90d26f722b89	Imron	imron@tso.astra.co.id	08127309468	$2a$10$Yh.CoiONz8qcfx9yrPPCMerSkPluY55ycVCgQ0ucpjxgcy36S0Osy		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.928516+07	\N	\N	AUTO2000 Tulang Bawang	BM	MAIN	\N
530ba45b-5df2-4237-9605-26727c960d60	Royke Tanralili	royke.tanralili@tso.astra.co.id	081366221117	$2a$10$vQYv9Uocinu/ru4NzLMZauCaLiTPqJRa7B5/16X1sBagm4ezjR8Va		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.928594+07	\N	\N	AUTO2000 Raden Intan	BM	MAIN	\N
548d176e-8c00-4b6e-8c8a-7cb11f572128	David	david1@tso.astra.co.id	081377744582	$2a$10$oW2yc3iAdW0R7krHXIeviOwbQ/guL5NeCJHrKh6MIGmvcfIBsQp2W		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.928672+07	\N	\N	AUTO2000 Way Halim	BM	MAIN	\N
73a79a14-d154-4c12-baef-c2045ba90a28	Rocki Wijaya Hutama	rocki.wijaya@tso.astra.co.id	081347862812	$2a$10$lPTl8mzujAqOlsP0/nuY4eOVNnRlF6rsL07qgauUbm51RZVfDgKfW		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.92875+07	\N	\N	AUTO2000 Kalianda	BM	MAIN	\N
ea2fcfeb-81f9-4149-a3b1-3afca3e5bac2	Julian	julian@tso.astra.co.id	082267100822	$2a$10$KD8lbwGUFjKlYXWQGc/7R.9tG34hKarSenVlEo6UFrYT3TV6WBJDu		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.928825+07	\N	\N	AUTO2000 Veteran	BM	MAIN	\N
6de6c0a9-8f3e-4202-ae97-3148595d3343	Helmi Yansah	helmi.yansah@tso.astra.co.id	08127111576	$2a$10$KegAtDTlKycC.9H4JddND.iPHFFyJNgF.X6q7dYmoB9ykummeTNq.		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.928904+07	\N	\N	AUTO2000 Plaju	BM	MAIN	\N
35e9f156-ff1e-4497-899f-e73ed215bba0	Fris Elyansah	fris.elyansah@tso.astra.co.id	08127882000	$2a$10$Za2G1V.xfaahrU5eiMHp6eXr3RDInwT44fA9tqEqk0jRVjcAnkM3K		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.928983+07	\N	\N	AUTO2000 Baturaja	BM	MAIN	\N
5ca933c1-3a5a-488a-b2ed-d24588b2f921	Denny Kurniaji	denny.kurniaji@tso.astra.co.id	08121405500	$2a$10$XyVkZzj5EQ9ZtXtVUXVXvek/DpwocIlpMPUTrkzaJkrCgqraPVYjO		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.929058+07	\N	\N	AUTO2000 Balikpapan MT Haryono	BM	MAIN	\N
e9ff86b3-0c34-4c44-a478-bdb1ae575d3d	Wahyudi Romadhon	wahyudi.romadhon@tso.astra.co.id  	081334612000	$2a$10$F/akYQj7kSwiqPXrfclv9eMAoC.hp4ulKD7kIdw/8t0bV2gdVaro.		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.929145+07	\N	\N	AUTO2000 Bontang	BM	MAIN	\N
26a63664-7d16-4a0b-b25f-d151bdd31de8	Andiq Firmansyah	andiq.firmansyah@tso.astra.co.id	08123482545	$2a$10$uhRuvzR.KdVZtXgG2x/lTeTi.VHVAN/unmX9YxtxaqDTBDBOpH44K		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.929268+07	\N	\N	AUTO2000 Sangatta	BM	MAIN	\N
ca3498a9-8888-4bbe-8b65-93106be1bae2	Ismail Marzuki	ismail.marzuki@tso.astra.co.id	082148785233	$2a$10$fY2/M6yHJWA/FBysBdiDjOrG8mC8P5R2j8MLjsDCXrUHYC5Jx4yGG		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.92936+07	\N	\N	AUTO2000 Tenggarong	BM	MAIN	\N
98ca2067-b050-4fd1-83a9-498745e1af4f	Muhammad Jainuri	muhamad.zainuri@tso.astra.co.id	08123828669	$2a$10$ooNPaZbrHFNJ8QOH8WW2iuRvotyq87dMTxjH.UHZytBEpBIIch3ZO		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.929458+07	\N	\N	AUTO2000 Ahmad Yani Banjarmasin	BM	MAIN	\N
fc072379-ddba-433a-9eb2-7935c8de4b71	Dede Alexandra Boen	dede.alexandra@tso.astra.co.id	08161120618	$2a$10$q7Ke7SDGNhgH/iw869NfrungXZ5zOg0oPFPwnLKkAHx2YOLubOE6O		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.929551+07	\N	\N	AUTO2000 Supadio Pontianak	BM	MAIN	\N
76c83e8b-29c2-407d-b0ca-025051b36004	Afriandi Ferdinan	afriandi.ferdinan@tso.astra.co.id	08567762491	$2a$10$XnNDYWP03tmZv.X3Gzj2d.si1sW57z0oKxbpd/NW1pPtc7BpU.JXG		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.929651+07	\N	\N	AUTO2000 Jatiasih	BM	MAIN	\N
313b12ce-dcc2-43a1-84f7-acad0b42e4fe	Herry Darmasaputra	herry.darmasaputra@tso.astra.co.id	087802032000	$2a$10$IwePT2JP55Ul4fd0oz4Cs.f4TDhRIHmHJpvKvPK6SdtaQjgqWilqi		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.929739+07	\N	\N	AUTO2000 Kalimalang	BM	MAIN	\N
31f25a98-6b7e-4f8d-b3e9-e5029f27fbe5	Cito Kurnia	cito.kurnia@tso.astra.co.id	081573079971	$2a$10$vVMyNoagf0B7iIJs3sKNuuCxdQmzrABTrhlTYhvAIatghAtu9.2Km		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.92983+07	\N	\N	AUTO2000 Samarinda	BM	MAIN	\N
63569433-fe0f-4868-abbf-ccd404376e24	Tjai Fong	tjai.fong@tso.astra.co.id	0816766565	$2a$10$TXQE3/Wz90X6kasfySruRuBG1K/LaKsXEn7reVnSPwmz8L.uegEgG		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.929914+07	\N	\N	AUTO2000 Ambassador	BM	MAIN	\N
780b0cdf-5a02-4f91-9469-be26605c48d8	Wahyu	wahyu@tso.astra.co.id	081221032000	$2a$10$R3oDs4pMImKuXuiH.F2YiOq2b0FA.agF1vjKxqJ1Nt7SdaWMZnk/a		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.930027+07	\N	\N	AUTO2000 Cikarang Utara	BM	MAIN	\N
606354f5-4ff1-48e8-80e7-ffd2adbf59e8	Andrian	andrian@tso.astra.co.id	082182112000	$2a$10$9N1TL.ZSagCJoUrFRzACoeCsvCG3psKGdQZ6kEaVGlydKth5fQ43O		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.930157+07	\N	\N	AUTO2000 Krakatau	BM	MAIN	\N
8c67f822-1128-40bb-a379-ddbefff32746	Gunawan Wijaya	gunawan.wijaya@tso.astra.co.id	082177888138	$2a$10$JZGhQDlg8NCmjGsq4c.UdukveM/bPQlcoUsTm4WZVWEFxOyqKSMEa		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.930245+07	\N	\N	AUTO2000 Sekayu	BM	MAIN	\N
176312f8-4567-4022-98f3-c568ec7f9a3b	Rio Tjahjoadi			$2a$10$h8w.nFafrpMJmpggH4wNi.TeqUBrALS/YyuK.bDlDwhwmMGXOSzdC		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.930342+07	\N	\N	AUTO2000 HO Duty Free	BM	MAIN	\N
55d30791-e884-4a3b-a221-88e53acf634a	Irvan Budiman			$2a$10$uqPBJqolmAilcX/8ex4l2uM1ehNkkdtbxWDVCFkwvS.PP83tUMjUi		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.930431+07	\N	\N	AUTO2000 Jatiwangi Majalengka	BM	MAIN	\N
1f846662-3142-4823-920c-b734e588df51	M. Nur Hadiwijaya Kesuma			$2a$10$wl5AhBw.ovENH1AE8rY2/uauplp79ZgNCHlEhs6RjnhDhuWWjeP5O		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.930517+07	\N	\N	AUTO2000 Kotabumi	BM	MAIN	\N
28806d23-8ae5-4cc6-96fe-b55d5376a4d3	Angga Frayuda			$2a$10$TU7DvplAke8e2ej1RIajyuTzwi6KGl3UblJIZuERFAyNFMhzG1BVS		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.930598+07	\N	\N	AUTO2000 Pandeglang	BM	MAIN	\N
5b33aaeb-60c3-42f4-929c-8fd7f93ee6b1	Wahyudi			$2a$10$eNCl3ziGNSyKPekrU/7EA.klfmPEFuQJDn.Nl.6AqU.vZ3goTjaJC		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.930682+07	\N	\N	AUTO2000 Permata Hijau	BM	MAIN	\N
80d76812-6840-4125-9c16-4da989ad2619	Manda Galih Putra			$2a$10$/7TfB/7V66SiBJI9tIUvG.S20WhevdG4Mk1sj7/zreLTRGgshawTy		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.930787+07	\N	\N	AUTO2000 Rancaekek	BM	MAIN	\N
9c866dc8-5000-4806-9408-b8ebbfee0337	Deccario Sagita			$2a$10$L74TK5wIiqKfmkmyfNi1WOmuRrIxJRwKI1JJzrG6nIAl14Rm9MX9a		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.930873+07	\N	\N	AUTO2000 Samanhudi	BM	MAIN	\N
5887647e-433b-470c-9741-c65f600ad4f2	Halim Budisutrisno			$2a$10$oqD.NRk9iy7ZhoQJhJUxFu/KdYO2RyYQ4nGQrKyx7CfSqEeHmX33W		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.930961+07	\N	\N	AUTO2000 Singosari	BM	MAIN	\N
4a0f5254-3d92-40c8-a2f7-b4878184295f	Harry Subagio	harry.subagio@tso.astra.co.id	087802094948	$2a$10$VPSQt1L6GFfOuJ/6YLsp1OH3bfbqrqWQe401AqmTfDRBQBjWHIxNm		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.931061+07	\N	\N	AUTO2000 Padang	SMGR	MAIN	\N
79256de0-3c62-4948-b5e1-0eef98890a98	Muhammad Intan Haris	muhammad.intanharis@tso.astra.co.id	082183647474	$2a$10$66TKJzL3PZu7nMyALGVdCee6QmvzDf9QdobetjVmyNcBtCs7aT8Vq		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.931149+07	\N	\N	AUTO2000 Pancing	SMGR	MAIN	\N
3cc1d2ac-bf74-4cdc-8a87-1afd5c654749	Puguh Soeko Wibowo	puguh.soeko.wibowo@tso.astra.co.id	08158712000	$2a$10$JUFEAaRqaNrlhlcbMi4y4.Fvf9TtASatqbZ6PGOrR9gXr3lO9Knr.		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.931237+07	\N	\N	AUTO2000 Bintaro Jaya	SMGR	MAIN	\N
ee6cb4ed-b38c-442f-b43f-97aeebee5487	Kelik Setia Adi	kelik.setia.adi@tso.astra.co.id	08159977229	$2a$10$zUyUllGZL6/Ni1swDnIvPOwvovGb7hskztMmX3EQ0/TD7H.WzSSJS		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.931321+07	\N	\N	AUTO2000 Bumi Serpong Damai	SMGR	MAIN	\N
1a1595ef-b86b-4170-b279-76961ce0a3b5	Andry Sulaiman	andry.sulaiman@tso.astra.co.id	08179903858	$2a$10$9L.GHp3TAl4pFsyMS8fbyeM9nxJ9A7XFr58Hgy2CHMSVtxntEBNrO		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.931405+07	\N	\N	AUTO2000 Alam Sutera	SMGR	MAIN	\N
8ba50f60-9cc7-4a24-80ec-20c5ab015bb8	Gouw Rico Kurniawan	gouw.rico.kurniawan@tso.astra.co.id	08161471930	$2a$10$rgDp4AEHUiT1N5eLRmHM2.Z9sHDuruI83Ba/g51pZrMQVWhHt3TjC		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.931489+07	\N	\N	AUTO2000 Tangerang	SMGR	MAIN	\N
ae4eca24-4632-4c0b-853e-80e4264c8aa5	Antonius Irwan	antonius.irwan@tso.astra.co.id	085211081108	$2a$10$TReqnZghD/r7/3VBIKyDyePppYqjOdaY8lQAQhVZnVd.KGIa4y6Z6		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.931571+07	\N	\N	AUTO2000 BSD City	SMGR	MAIN	\N
ca0caf8f-01ea-412c-9c7b-50215f46e3e0	Grasiadi Hersanto	grasiadi.hersanto@tso.astra.co.id	081322197052	$2a$10$CLOCPOh/D72l9ssPgXG08u40lh9uf7/c2jxNba19Mg/pncT2QZQ42		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.931671+07	\N	\N	AUTO2000 Pasar Kemis	SMGR	MAIN	\N
b8abe8d7-d4bf-4091-aaf8-8ac71a7880d8	Faozan Saptadi	faozan.saptadi@tso.astra.co.id	081317722248	$2a$10$57FhLsDn60i.ZTgvTbSCo.duxhmezZAypXdBMSTf5Y.a8IbMEeDBC		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.931766+07	\N	\N	AUTO2000 Serang	SMGR	MAIN	\N
74985a91-6fae-4f83-9555-63ca4b44515f	Annas Zainur Ridlo	annas.zainur.ridlo@tso.astra.co.id	08179152000	$2a$10$3Lacbh8ass3EIg7/FAFEI.gvhi0L37w68dA3sS3SXs69NrRqeotD6		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.931859+07	\N	\N	AUTO2000 Kramat Jati	SMGR	MAIN	\N
a0f6ba0a-710c-4e5b-9f49-45db91de7fde	Deni Andrian	deni.andrean@tso.astra.co.id	08129987770	$2a$10$mxQda.6yFphwGazjfh713.4X5VDpC.CDtAhIUKbUYD5u3qsRclGy6		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.931954+07	\N	\N	AUTO2000 Kalimalang	SMGR	MAIN	\N
8c39f703-af57-47fb-8845-b56b6969fc94	Agus Rohman	agus.rohman@tso.astra.co.id	08116431555	$2a$10$ZczdAX1aZJiaVJgFKhKVEupM7oQ/A7Kc4K4sOyhIDrkO11Gy.MnKe		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.932042+07	\N	\N	AUTO2000 Pluit	SMGR	MAIN	\N
d64a53b1-493d-4abe-9478-80a2b2b8e549	Yuly Kridiawan	yuly.kridiawan@tso.astra.co.id	081385552500	$2a$10$/xdpFq/GRkCg/XL7P8AwUevejQ0YQxQx3DC0T6ZApRYfhKd5zmNm6		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.932142+07	\N	\N	AUTO2000 Yos Sudarso	SMGR	MAIN	\N
65631d2f-9fb8-487b-958a-85a28158dc1a	Budi Setiyawan	budi.setiyawan@tso.astra.co.id	081394718394	$2a$10$BfpMczynpRR6peGTSKAV6e54S5x7dH.psJ.IweZeq/pT74aBYuOq2		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.932232+07	\N	\N	AUTO2000 Kelapa Gading	SMGR	MAIN	\N
ab0ad686-74f4-499b-976d-aac812c1b6ac	Sapta Agung Nugraha	sapta.agung.nugroho@tso.astra.co.id	08159102000	$2a$10$JcyVoAtrQ61CR1XOg2PqoupSYxdydIAclf4DNEF692Z2nGdnitxI6		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.93234+07	\N	\N	AUTO2000 Cilandak	SMGR	MAIN	\N
f06df127-a043-4ae5-b223-6523c9a5142b	Fauzi Lazuardi	fauzi.lazuardi@tso.astra.co.id	08158872016	$2a$10$0W4nua5wWUE6cT84QvcZTeLYgRabL8ZmrNqTIcnjAKG6pkknPBUqS		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.932447+07	\N	\N	AUTO2000 Ciledug	SMGR	MAIN	\N
cfffd946-d86f-4015-ad63-b87f13b3b6b5	Arton Muhamadi	arton.muhamadi@tso.astra.co.id	08158218604	$2a$10$VfE4D7GwquT4cTN0zevJx.PnCFy4SjuB21rWHgCNJ/GZ3OFc1zHq.		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.932713+07	\N	\N	AUTO2000 Tebet Supomo	SMGR	MAIN	\N
895a2ead-0deb-4898-9947-8846a13702f4	Daniel Christian	daniel.ramaun@tso.astra.co.id	081514174304	$2a$10$r4heQedFWXFE1RLaqpToUOnsc4xvGgRUbrkYecxpzTXbe0o5biyQ6		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.932921+07	\N	\N	AUTO2000 Tebet Saharjo	SMGR	MAIN	\N
25ac00a5-5486-4897-b2a2-c7cceb94ba05	Heri Andriyanto	heri.andriyanto@tso.astra.co.id	085263671471	$2a$10$PRLydBvNiLwNTW0Wsbad/ug58s6XPL5aGommLr2K5cQLklrWJ48gy		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.933177+07	\N	\N	AUTO2000 Cikupa	SMGR	MAIN	\N
13077c2a-69cb-4b69-914d-eeb3a94faf60	Adhara Edy Prabowo	adhara.edyprabowo@tso.astra.co.id	081279383337	$2a$10$Ystlxf.V1IWHJOXEG5ipfe3BarlhJ3ps4pFYoP8uaHHQVvXbBSVxy		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.93329+07	\N	\N	AUTO2000 Raja Basa	SMGR	MAIN	\N
c6b4acc8-3723-48fd-a690-29027d910cfb	Jimmy Hadiarto S.	jimmy.h.susanto@tso.astra.co.id	08121304760	$2a$10$Ayu2qfUWuhJMQsrdudxyFujey2qg42k1mc8..veVS1jliNpY46OcO		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.933405+07	\N	\N	AUTO2000 Garuda	SMGR	MAIN	\N
4f5e6247-0f3f-48a9-845b-d4d51a426039	Suparna	suparna@tso.astra.co.id	08123422000	$2a$10$edCZY.5nDtV7cTNOO8Hap.R6IM/8RNPdT.h2RTsh4UKCZ0FUmpcXm		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.933533+07	\N	\N	AUTO2000 Pramuka	SMGR	MAIN	\N
12fdc969-0577-4ab1-abfb-f6e1118e0971	Slamet Sugiarto	slamet.sugiarto@tso.astra.co.id	081280189167	$2a$10$NVvDlMWdajBOgKtQPX70G.deOb4KusCK9n6o8JxxCNJ1Brt0alMBq		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.93364+07	\N	\N	AUTO2000 Salemba	SMGR	MAIN	\N
49143f05-22b3-49ab-a04f-3c47e5935020	Bungkus Suprapto	bungkus.suprapto@tso.astra.co.id	081646012000	$2a$10$fJ4/REVWQPc7VVaDyuvK5OnyovyDJpyh45qIVArpfeMhucEodEpI2		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.933739+07	\N	\N	AUTO2000 Cempaka Putih	SMGR	MAIN	\N
c473649b-9d48-41c7-a159-db9658d232ce	Elvana Oiro	elvana.oiro@tso.astra.co.id	0811100043	$2a$10$NyE2UF7Ld5Wpi/LT5X7wqOQepXCxrO8b7vf3IhT22nH3kgQeyx2sy		\N	\N	Regular	Ms.	AUTO2000	2024-12-21 17:12:06.933822+07	\N	\N	AUTO2000 P. Jayakarta	SMGR	MAIN	\N
fe5a58b8-945d-4b95-a5a5-25a0f3024974	Johnwen	johnwen@tso.astra.co.id	08161815457	$2a$10$W0ljjaJJ1XtLyXodGiNL0OhiBj4lbcFdnY7cGqXwvmRL3I8whZrpW		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.933929+07	\N	\N	AUTO2000 Daan Mogot	SMGR	MAIN	\N
8dc6191d-5fcf-4398-b4e6-f4862894c357	Fajar	fajar.bustomi@tso.astra.co.id	08161430589	$2a$10$dbxK.A87nKobBpiU5gToX.WiLsel6FDCaCiXYl9Cu4Et0V7BGuyzq		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.93404+07	\N	\N	AUTO2000 Puri Kembangan	SMGR	MAIN	\N
53a427e6-827d-40b9-bd81-f277fe5cb3a6	Hendra Leksmono	hendra.leksmono@tso.astra.co.id	0811814496	$2a$10$Ce6puGa8Y6/rXqY.1erBd.lCSvxCq7OZT4wtP8m0D/ZvVJP8WZBmu		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.934143+07	\N	\N	AUTO2000 Kapuk	SMGR	MAIN	\N
ae44d530-e898-4989-b736-0d81e34ca308	Edwin Dwi Novianto	edwin.dwinovianto@tso.astra.co.id	082117386982	$2a$10$rxhMDV6iZYelhZyOAXiHK.de5mJrPj9bk1qe73vCBASJ4GMq4Z9ry		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.93424+07	\N	\N	AUTO2000 Permata Hijau	SMGR	MAIN	\N
81a68b57-1e1e-441c-9bc0-9d8155da1bc0	Suparman	suparman@tso.astra.co.id	0811618544	$2a$10$4nOaLqedLHJB8kpquRyVKu80QttEvWM7xl3KM7p14IreH.swhEMA2		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.934343+07	\N	\N	AUTO2000 Cikarang	SMGR	MAIN	\N
dad17cdb-8772-4ae6-8eaa-b455c2e29a2a	Rudy Iman Santoso	rudy.imans@tso.astra.co.id	089601902000	$2a$10$G.HCZUUMg0gbHDFcINIhqeatXyhkNSwltMc5JWnTx.6ziPzQZ59SG		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.934453+07	\N	\N	AUTO2000 Cikarang Utara	SMGR	MAIN	\N
eb4ed131-e751-4152-b123-9ddf47f4d508	Suratman	suratman.ths@tso.astra.co.id	081291462121	$2a$10$XT4r8FzIClgwXxEHr7cTvugtnfjHuC2GuYk34hklPLh0O59aUvs1G		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.934554+07	\N	\N	AUTO2000 Bekasi Timur	SMGR	MAIN	\N
a9edf945-e754-4034-9853-d8673497412c	Ariopandji Mintardjo	ariopandji.mintardjo@tso.astra.co.id	087879219044	$2a$10$/akaHu9qpDWoDiK0gUpATen3GixCrXPjQkvIK8mxkm8QfcqTni46C		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.934675+07	\N	\N	AUTO2000 Bekasi Barat	SMGR	MAIN	\N
afb3fe61-7ab1-41d8-b76f-3ae1467a202c	Wahono	wahono@tso.astra.co.id	08128032544	$2a$10$wDSMKbca/tNqKxtSEI/HX.iFUZOrWm4FVnEbgO7MaXmfx22G2jJFi		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.934765+07	\N	\N	AUTO2000 Jatiasih	SMGR	MAIN	\N
efd911f0-f4da-4056-b65d-83cf6af6caaf	Ahmad Azkia Romas	ahmad.azkia@tso.astra.co.id	08158958175	$2a$10$5Qxzhs3sAbvnpM6IW93MIOPqUwHbsWWynqBsEpIZ9tQ7EkDh2Jjsi		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.934868+07	\N	\N	AUTO2000 Bogor Yasmin	SMGR	MAIN	\N
df18c5ce-1eed-4464-bc2a-2bee5e5a8a10	Nicolas Toding	nicolas.toding@tso.astra.co.id	081384006557	$2a$10$bQz0YaHmv19/GCF6Bbb6c.o9c9iS1qzWiIYLrUn.8axS1oZbzz3Wq		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.934952+07	\N	\N	AUTO2000 Cibinong	SMGR	MAIN	\N
a43bc6ea-726b-443d-a425-573fe9ee6f78	Bambang Haryanto	bambang.haryanto@tso.astra.co.id	081802982000	$2a$10$HFdmk2oI8CMUzEc8hCDZ0e0VplQi2qLIfC1jOfMmY5jczTPLfnmKO		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.935036+07	\N	\N	AUTO2000 Plaju	SMGR	MAIN	\N
4c25d5f2-2d0b-4963-9810-bf85cbc87b4b	Mahmud Murad	m.murad@tso.astra.co.id	08117204649	$2a$10$ibSCWu9umhIRiw3q1.e.5.3GAu4ozojtrBg3SVLWXxur/dZRvUhJG		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.93522+07	\N	\N	AUTO2000 Karawang	SMGR	MAIN	\N
9b159edd-651e-4c5f-8ee5-f3002eb44604	Kurniawan Herdiantoro	kurniawan.herdiantoro@tso.astra.co.id	082216243901	$2a$10$obEXLdHKabcTVclKcQiGj.R6SGf3990udkz87UycHfX2EWoyNyvWS		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.935325+07	\N	\N	AUTO2000 Cikampek	SMGR	MAIN	\N
92667a27-c265-4d4c-9afb-6f61254f848a	Arie Ferdiansyah	arie.ferdiansyah@tso.astra.co.id	081617612000	$2a$10$ipB3r5RmdKyiUKwArelUye0P1J0fux62Gy/FAVWi25a6cnFK5i.dK		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.935416+07	\N	\N	AUTO2000 Purwakarta	SMGR	MAIN	\N
f6791fb6-2c9f-4b23-bac2-59344eac84d5	Cucu Nurjaman	cucu.nurjaman@tso.astra.co.id	081320795276	$2a$10$7w257XALZP3iGCyGNB/WNeClE/3MJ18XTn7mVpK2I58IThsLz.qum		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.935537+07	\N	\N	AUTO2000 Pasteur	SMGR	MAIN	\N
7fe9bb97-1594-4254-a7d1-c0d912a332f3	Ken Eric	ken.eric@tso.astra.co.id	081281380094	$2a$10$YRRvghaCDj2THWZK6.BnMeT1AYvUscx5Jlbo25vF4PikyespPSADq		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.935667+07	\N	\N	AUTO2000 Asia Afrika	SMGR	MAIN	\N
de6f4122-8ebd-4e2c-894c-66adf3030bbb	Adi Widiyanggodo	adi.widiyanggodo@tso.astra.co.id	082119984409	$2a$10$8CAtAcn3tv4eGj4V9oq/A.9mWzLr.em.NDcQ4hNina25TOp4Qe9NK		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.93575+07	\N	\N	AUTO2000 Soekarno Hatta	SMGR	MAIN	\N
7073632d-7b17-4028-af0c-b8c8601e81c6	Aji Himawan	aji.himawan@tso.astra.co.id	085710414567	$2a$10$cMQ7RZH7XZEYwopQb24USemoT96qDUtuG3cgSEk4mwn7uWIGInT/O		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.935835+07	\N	\N	AUTO2000 Grand Depok City	SMGR	MAIN	\N
9de9e4b9-a8b2-4a00-92c9-a989eb35a3fa	Muslim Djamil	muslim.djamil@tso.astra.co.id	08122146919	$2a$10$IkYBxJSPTvfRoJLQKJl1pO4LlZDEpd/7hqG3DyJK/6xk1EIbKUSEO		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.935918+07	\N	\N	AUTO2000 Cibiru	SMGR	MAIN	\N
183d6e6d-92cf-4c37-88f4-31733e64d93b	Agung Wahyu Rahmanto	agung.wahyurahmanto@tso.astra.co.id	081380804946	$2a$10$tgxQUQgTRynyoB1US22bXezJFbxhCPkJDgq4XkNNusNId/s3K/xvy		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.936004+07	\N	\N	AUTO2000 Bandung Suci	SMGR	MAIN	\N
4fe5748e-7884-4d70-9951-61c339d63dc3	Joko Purwanto	joko.purwanto@tso.astra.co.id	08159914370	$2a$10$k8GLnohIfa4TGE4DhS9E4.ZtwzMteo9ltJNQ6EU7Yxvxx6.lZnd16		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.936083+07	\N	\N	AUTO2000 Cirebon	SMGR	MAIN	\N
295627c9-4ec3-4510-87e0-4388c7a1e878	Mochamad Arnis	mochamad.arnis@tso.astra.co.id	08121001766	$2a$10$xNCz/2u9T/Cne2ag9YUWIuQvwmR3EP3w/j5LMMXBUGT5xbHjPfakO		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.93617+07	\N	\N	AUTO2000 Jatiwangi Majalengka	SMGR	MAIN	\N
8c600cf5-b66b-4f8a-9940-d8e2eec53076	Bahru Hendaya	bahru.hendaya@tso.astra.co.id	081284239000	$2a$10$KI9T2VYbyCLciR748Xs9A.QClhmvfK4MVda.3/uIH.QqMo8W66sQy		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.936259+07	\N	\N	AUTO2000 Sukabumi	SMGR	MAIN	\N
d72a0d82-e2ce-4c66-b800-5713c42b4e8a	Dani Muhammad Sidik	dani.muhammadsidik@tso.astra.co.id	081394127357	$2a$10$tWUuooI7KmJi5TM9eOVRBOWwwb.slhXm/4nEIv2KvMVVEcRChPpKu		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.936531+07	\N	\N	AUTO2000 Indramayu	SMGR	MAIN	\N
3f283384-fd12-4c24-bb15-8a2a57aaba06	Kabul Suwaskitho	kabul.suwaskitho@tso.astra.co.id	087855512000	$2a$10$QSAQdcHNJzHUxmq3zjIoJOx2FoDtotn16y8skD5AqhG773xi4K78C		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.93691+07	\N	\N	AUTO2000 Kuningan	SMGR	MAIN	\N
7fa95635-d3dd-437a-9140-d7532f70fe89	Primaghany	primaghany@tso.astra.co.id	081291428023	$2a$10$EBrJ0qEeVnizthdLQvvikOBkvBvJGunD5WNsNQEmNVO/n4tsH02cC		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.937014+07	\N	\N	AUTO2000 Radio Dalam	SMGR	MAIN	\N
248f98e3-92a6-43be-b2d4-7fcdb2d7017a	I Ketut Sutena	ketut.sutena@tso.astra.co.id	08113445772	$2a$10$jnyOCcjy79nEenEvCTrdUOuJPCv8fDXX1ohT/5XqHJsW5i005nc.e		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.937097+07	\N	\N	AUTO2000 Basuki Rachmat	SMGR	MAIN	\N
25d9fde9-ddd8-44ed-b5d6-4a1a8d6bebe5	Hendy Surja S.	hendy.surja.setijawan@tso.astra.co.id	082112861863	$2a$10$9MnVxqiZ1jXIjKW1DQE0MOO/y3mtAWUeHe3Q7xWMDjBHjYQ.O1Hje		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.937175+07	\N	\N	AUTO2000 A. Yani	SMGR	MAIN	\N
873ffdc9-373c-4e2f-8638-fcf6033c6fa3	Kasiono	kasiono@tso.astra.co.id	081615178199	$2a$10$GnTKIbGS2tig1i3Dj3a6M.T.hGoX0ci5cbSn4o/F8bhBSy/wihfcG		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.93751+07	\N	\N	AUTO2000 Pecindilan	SMGR	MAIN	\N
53c4683b-9847-4b6b-81b1-ae74f08381d5	Rosa Setioko	rosa.setioko@tso.astra.co.id	081330770005	$2a$10$idDIIMmgA9.dvmAp15p9K.bSUxaI2/r7qZq8VjfdWedCt2JKEsIn.		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.93761+07	\N	\N	AUTO2000 HR Mohammad	SMGR	MAIN	\N
bc54bcb1-62d0-414d-b002-c6afaee793fb	Agus Hadiyarto	agus.hadiyarto@tso.astra.co.id	081336816875	$2a$10$C.hEdwQW2mPlqp9L3q0o8.aF5jIbZJP5K0cfyN4s/7XAwZGewirL6		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.937701+07	\N	\N	AUTO2000 Jemur sari	SMGR	MAIN	\N
33124a71-d85e-4c40-8de9-05e3a1cf4915	Brantas Manunggal W.	brantas.manunggal@tso.astra.co.id	08977777272	$2a$10$DpB8VS5LFm0Z6UFnb1yj1e/zLBaiTz6LolFXOklbkvpjox8aFV.pG		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.937798+07	\N	\N	AUTO2000 Kertajaya	SMGR	MAIN	\N
aecfad3a-d57b-4433-9a34-331768c37f37	Lutfi Kurniawan	lutfi.kurniawan@tso.astra.co.id	081219185758	$2a$10$ZWq.Pk2450AK.OH/ra2Nw.FGynZ/VrLw8xkGUXxmh/CcG00V19s1a		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.937939+07	\N	\N	AUTO2000 Kenjeran	SMGR	MAIN	\N
df72d8d4-5bec-4c60-84fa-a8f6e6e6d73f	Muhammad Aziz	muhammad.aziz@tso.astra.co.id	081556633555	$2a$10$d0mQNZZQVZemr7S2A.Xdk.Tuv82oJ1yvNdCDNKTo6b0wvYsJnjwOa		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.938646+07	\N	\N	AUTO2000 Wiyung	SMGR	MAIN	\N
9db0f8a6-02ad-4387-a886-9e2a885639d4	Kristanto Yuwono	kristanto.yuwono@tso.astra.co.id	08121740924	$2a$10$u5MFCwkX9HxsziApReDqmO7e1yKgX7SjK5TSTc4aUqlFN4EHA3kC6		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.938755+07	\N	\N	AUTO2000 Lenteng Agung	SMGR	MAIN	\N
de1cb67c-2181-4fe5-be17-c8553f9db10b	Mohammad Muktafi	muhammad.muktafi@tso.astra.co.id	08179427734	$2a$10$T1l5UHebPJXAFAssFtJNmuwhbhWJLzN6X/tc/E8W7yzKYtCpO0WLe		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.938886+07	\N	\N	AUTO2000 Kediri	SMGR	MAIN	\N
477d1f11-eebf-4172-ae7c-5edd580a4b86	Moch. Budi Prasetyo	moch.budi@tso.astra.co.id	08121745080	$2a$10$nL/cq4aWFx8O3rVNBh6MY.Imk.KyDvTD.vjkF6up7VoMAgU29oNva		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.938982+07	\N	\N	AUTO2000 Kediri Suharmadji	SMGR	MAIN	\N
def85959-53d5-44f9-ba9f-629950a7bbde	Yohannes Wilhelmus Luber Linthin	yohannes.linthin@tso.astra.co.id	085743573982	$2a$10$D/1op2L9ruWqaf7jj60yWeqY7onnBI8tG5/8VQsRjYfp5ZsROUXH6		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.939061+07	\N	\N	AUTO2000 Banyuwangi	SMGR	MAIN	\N
af4c673e-8b57-444a-b279-730a406ff2d9	Urul Rosad	urul.rosad@tso.astra.co.id	082140686540	$2a$10$kau.T1GAuSPKKRvo.Wy8ZOU7g04jLXd5SIcDuROJ4iGMuwg.uVDc2		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.939139+07	\N	\N	AUTO2000 Jember	SMGR	MAIN	\N
8619cf53-a5c1-4d5c-8136-cec5ce4c042e	Dharma Arindra Dangkua	dharma.arindradangkua@tso.astra.co.id	085655229559	$2a$10$vTShR/tvp5VQhQziwK3Jce1dSQcnnATdvIS.Rjw5FiUph9Xum/itm		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.939216+07	\N	\N	AUTO2000 Malang Soetoyo	SMGR	MAIN	\N
5e9e14cc-0194-49fb-9bfb-d7b40891d308	Ahmad Ali Ridloh	ahmad.aliridloh@tso.astra.co.id	085260058552	$2a$10$uI1SCVidfyzf0oYBoLFPJOK7NL3WPBD6XQTbw/4cg5rPYT4HuIkEK		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.93935+07	\N	\N	AUTO2000 Malang Supriadi	SMGR	MAIN	\N
da0e0139-73fb-44f5-8cf9-947c27d0a63f	Buddy Sukmawan	buddy.sukmawan@tso.astra.co.id	083822238368	$2a$10$dLn1ES5wx/GcWjn2CzOC.OpivG/OFdJ1xQcz.d9KxfgqPq35YWvFu		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.939457+07	\N	\N	AUTO2000 Setiabudi	SMGR	MAIN	\N
62574dd9-0d67-4dee-9725-f2cc31c888a2	Wawan Indrawan	wawan.indrawan@tso.astra.co.id	087815012000	$2a$10$gll1/hRDy4pAJl2tbcppKeu4hvLZG/G/ayaiktYNiNMspHvpC7Afm		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.93955+07	\N	\N	AUTO2000 Manyar Gresik	SMGR	MAIN	\N
c147d46f-ec09-4ad0-a756-c72b5327ee42	Anggit Yuliartono Marsudi	anggit.yuliartonomarsudi@tso.astra.co.id	08122237823	$2a$10$ExBP9kYXS.XSGPF2JdgOte5pWHEooqUjUkOFQA5HVlcfqG1lvgx6S		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.939635+07	\N	\N	AUTO2000 Madiun	SMGR	MAIN	\N
eb0b3d0f-0b4e-46da-ace6-af974e484e3e	Mokhamad Saroni	mokhamad.saroni@tso.astra.co.id	081333252000	$2a$10$7dhsxVuGSeH7WjDkEsLnu.Chlxv/bmv4g.pFiNww4dOaXc93WVrpy		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.939711+07	\N	\N	AUTO2000 Tulungagung	SMGR	MAIN	\N
53790c5d-f393-4640-91a0-c1ccd5fa16ce	Rajendra	rajendra@tso.astra.co.id 	081294045399	$2a$10$YkE2sYAS.F2uRM2vhfwPdO1w43Imdslmjz.0z0ox3Oc3k9pqGf.M.		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.939788+07	\N	\N	AUTO2000 Pasuruan	SMGR	MAIN	\N
8e70f9ca-35ba-4662-acb8-14b864d22d1f	Nurfauzan	nurfauzan@tso.astra.co.id	085722344480	$2a$10$d3gvr1sfQS5rrPJtF10wgORiaSMd7pBCKGJWSbD/lTCpCrywDM4ri		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.939863+07	\N	\N	AUTO2000 Jombang	SMGR	MAIN	\N
0c8f6f30-a361-46a7-ab9d-9f1120212194	Erwin Surianto	erwin.surianto@tso.astra.co.id	08562223325	$2a$10$e5eGuQFqg/K5hX9r6vBdXOpM8cUbkV0W.F65qHLTSqKNvDEsJ0C.6		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.93994+07	\N	\N	AUTO2000 Denpasar	SMGR	MAIN	\N
c3f58026-2523-42cb-991b-67be4ee726af	Eko Cahyohadi Marhaendoko	eko.cahyohadi@tso.astra.co.id	081317828519	$2a$10$7hPESHod.VRO.hbcKf7f..UuopBfkZZYblTQIMzH55BKgxWOH2p3u		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.940015+07	\N	\N	AUTO2000 Sanur	SMGR	MAIN	\N
1555ebfb-7800-40b1-9924-6ee17ad27eae	Andik Kurniawan	andik.kurniawan@tso.astra.co.id	085103475242	$2a$10$yrw5nbXC1aOkxLGiqdRIC.9UzDB2fi6qRwyjkpJfkCMzYGAJxF7YW		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.940092+07	\N	\N	AUTO2000 Probolinggo	SMGR	MAIN	\N
0d1ee5b1-3871-46b4-af1b-2467480d1e7d	Edy Purwanto	edy.purwanto@tso.astra.co.id	081330579202	$2a$10$PMmy51LnA1/nKNoY/5GMouKJoyaUFSPXJ96pRopHVPjpvof/W7hI6		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.940166+07	\N	\N	AUTO2000 Tabanan	SMGR	MAIN	\N
186466e0-6f43-4998-912f-66da00c900da	Sudarto	sudarto@tso.astra.co.id	081361776628	$2a$10$SX09F.mV3Gndo7vPCubwq.WJ5vav8BDxcT/xKOwd.eSO4ZIkOWQsS		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.940257+07	\N	\N	AUTO2000 Gatot Subroto	SMGR	MAIN	\N
848217f8-8eea-4538-b573-4336b64f2adc	Timbul Siregar	timbul.siregar@tso.astra.co.id	081932458807	$2a$10$Q0sanvcL9DhxUgwPjUz6QOVcq8QZbyPHiObFGPzs3oVQR32a/1zRi		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.940346+07	\N	\N	AUTO2000 Amplas	SMGR	MAIN	\N
e2525a15-4eeb-4002-b00f-3c58d555ae17	Taufik Hidayat	taufik.hidayat@tso.astra.co.id	08121898200	$2a$10$s3ItUzbLeA/.Fc/bPeNHzeAR.ZNw7Hb9RzOHojuXT20wW1vm2LX/e		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.940443+07	\N	\N	AUTO2000 Medan Marelan	SMGR	MAIN	\N
29828bf7-bf51-4c9d-b50b-d177429ca23c	Iwan Slamet Widodo	iwan.slamet@tso.astra.co.id	081219458674	$2a$10$oZu6lGZYuSZ2UxtIyGrble3aUbwgI6xlkC2yVGHiWnLgD8O5udZlC		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.940531+07	\N	\N	AUTO2000 Binjai	SMGR	MAIN	\N
b4906e4e-2610-48c3-a2d1-83749b205796	Zulfahmi Tanziel	zulfahmi.tanziel@tso.astra.co.id	081360982000	$2a$10$j7FBrU2wI3SW66IWwtE0/OGZQDBMe9RNno/bo.BbIU839RvytaVbS		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.940622+07	\N	\N	AUTO2000 Tanjung Morawa	SMGR	MAIN	\N
76c6528f-a29a-4fc0-992a-eeadff6f87ca	Teddy Ekatamto	teddy.ekatamto@tso.astra.co.id	081382621562	$2a$10$CD1Elp8zwnYGvQeAvsNkAOxiBJ0rCxJFE5kGIeCHsYzt.S1kE7/Qu		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.940714+07	\N	\N	AUTO2000 Rantauprapat	SMGR	MAIN	\N
17d45922-813a-49d2-b393-59e70926cf55	Heru Dirgono	heru.dirgono@tso.astra.co.id	08128073808	$2a$10$xVkjYMU2W/tJ8HM1nLlrlOQ4jwuv/o5vWc0ekdw.yxO/jRoIUIBfi		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.940804+07	\N	\N	AUTO2000 Kisaran	SMGR	MAIN	\N
5b8b3e99-1bc6-4ec8-896f-6b0d87a6e59d	Danang Pinandhitio	danang.pinandhitio@tso.astra.co.id	085771746000	$2a$10$M1Kzy6Uzc76czLth/lhwPeJnAR.bDufbP5R43XkONTZc93dWtREji		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.940902+07	\N	\N	AUTO2000 By Pass Padang	SMGR	MAIN	\N
d00bba07-2595-4089-b8a3-9921e360fe72	Apri Yosnaldi	apri.yosnaldi@tso.astra.co.id	085280150192	$2a$10$ZuIgQWUq8QH3e9dO4ZdJ7uNiG.QnFdSy81C43XvhpQwK9MIHb9wnS		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.940983+07	\N	\N	AUTO2000 Bukit Tinggi	SMGR	MAIN	\N
b47b36f9-d86a-4fcf-9623-dbcadb7013a1	Suharno	suharno@tso.astra.co.id	08128142576	$2a$10$FZtZCQOor5hLwLTmxU3DLeIGE5hEjMho9kj4MXN75A4cltpOcluTm		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.941059+07	\N	\N	AUTO2000 Raden Intan	SMGR	MAIN	\N
f0652316-72f0-4f48-8200-202448fe48d5	Nurrahman Adi Saputra	nurrahman.adi@tso.astra.co.id	087867262685	$2a$10$UiGL7KIgKWRI1rsCSwdzkeSzG9UlsfRNDEW2ygE/PQv7Pt88oH352		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.941136+07	\N	\N	AUTO2000 Sisingamangaraja	SMGR	MAIN	\N
69b9c138-6938-4c48-a5aa-274b66e2dffb	Muhamad Mulyadi	muhamad.mulyadi@tso.astra.co.id	085778491954	$2a$10$bGZTcG/Ni8nk1O8KqyP2lehdSGXs8XUzGIf5CEvBFpGYaDa85/myq		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.941226+07	\N	\N	AUTO2000 Tulang Bawang	SMGR	MAIN	\N
5bf341bd-0181-44c9-90f0-d0f23d1f0453	Hendri Hartono	hendry.hartono@tso.astra.co.id	08127866314	$2a$10$VZICzHyfYs.AR4YOBq16V.5qE2s3dBT8yViPGMMbTFDGUcibhh2/K		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.941319+07	\N	\N	AUTO2000 Way Halim	SMGR	MAIN	\N
be1ef744-ffa7-4006-9eef-143bc0cc3f3c	Samsudin	samsudin@tso.astra.co.id	081298084224	$2a$10$ZfRpOSdsoRGti0JQa7.b/e4ADgy4c3vZXAp8q0WabySYQBLqFPGAe		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.941396+07	\N	\N	AUTO2000 Kotabumi	SMGR	MAIN	\N
f7f48461-be6c-4c39-b558-7a51f5d0cea5	Suryadi	suryadi1@tso.astra.co.id	081379909179	$2a$10$3BmTrcVHTYwt1BjijOeXM.7f6khNrrUzxKnNf4xTDorLOEAKAJPJS		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.941474+07	\N	\N	AUTO2000 Kalianda	SMGR	MAIN	\N
3a484d24-6165-4e16-a45c-e559dcc5dad1	Ahmad Wirajaya	ahmad.wirajaya@tso.astra.co.id	081297672000	$2a$10$p8ydnxe3vj7MedLHn0i3MOXEASIRLmawiZB/pcQ1LHTbk/89YTnMm		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.941563+07	\N	\N	AUTO2000 Tanjung Api-Api	SMGR	MAIN	\N
f9c17cc4-e97f-47e3-bc87-57de01bc96fd	Tigor Prima Sitompul	tigor.primasitompul@tso.astra.co.id	081296025055	$2a$10$miNLYAStv8Zx5NOPVLQa/uLuiWxjzunEuInIxTn0zPVIJfS9bPXcu		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.941672+07	\N	\N	AUTO2000 Baturaja	SMGR	MAIN	\N
051ae649-fcf3-4cc4-a048-dca057feb074	Aris Priyanto	aris.priyanto@tso.astra.co.id	083856162000	$2a$10$Vm8dcOjSp3zPMh6V0NEMVui/bpy55uc4TfMoB7KJnTeFfaN.bszVe		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.941759+07	\N	\N	AUTO2000 Singosari	SMGR	MAIN	\N
3084a8c9-ca3f-4427-a432-2978d24825f8	Agung Budiwicaksana Arya Pradana	agung.budiwicaksanaarya@tso.astra.co.id	081280670046	$2a$10$K838ooUzEdsVhSoyAPvGTe.c9HGJ3h2RuzOxs.SR3GW8d06ozMLG6		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.941847+07	\N	\N	AUTO2000 Balikpapan Sudirman	SMGR	MAIN	\N
cedfe680-3649-4055-b11a-673ef6bc6dac	Tommy Budi Utama	tommy.budi@tso.astra.co.id	081585220122	$2a$10$pfu3cFbOueGeY45zoOHixePO4or8Cf/mUNR34W5v1dCLUXhN1BAe.		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.941929+07	\N	\N	AUTO2000 Balikpapan MT Haryono	SMGR	MAIN	\N
e85dfa6a-4fc3-402c-b5db-c4ad7b487cb7	Bachtiar Rachman	bachtiar.rachman@tso.astra.co.id	085646256636	$2a$10$Eiwyq5IpG0.iuO8Sqc2L8.1BEq9zlXEJQAiROPHTqPsyH.lN34r/6		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.942008+07	\N	\N	AUTO2000 Samarinda	SMGR	MAIN	\N
81b511d3-6529-4109-9dd9-7e37371fda75	Alfian Yogo Pambudi	alfian.yogopambudi@tso.astra.co.id	081328789252	$2a$10$PB0Y2CwNh5mp/P7jOEkdSuTEYxouWb2yZ320OLAy6jBkc3nInTxH2		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.94209+07	\N	\N	AUTO2000 Bontang	SMGR	MAIN	\N
9a364196-d812-4a7a-9f02-82bb4bffa64a	Jaka Mulyadi	jaka.mulyadi@tso.astra.co.id	082120158348	$2a$10$mS7YaY39zbHyVy6VURsQre5MO/61ocwsWQxcSGV/7gPOi8miKsEEy		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.94217+07	\N	\N	AUTO2000 Sangatta	SMGR	MAIN	\N
db8d01b0-b86a-441a-a9ca-2631dc7a1b97	Nurtah Waji Ribut A.	nurtah.waji@tso.astra.co.id	081233771121	$2a$10$6JZkrb9MkwfN517n28dHoe3xw.hq2Ir7Qj8r49v8B77xvSfnhfgPy		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.942245+07	\N	\N	AUTO2000 Tenggarong	SMGR	MAIN	\N
6ab5acc6-9e59-4404-ba87-bc3aaaa98446	Subagyo	subagyo@tso.astra.co.id	0812 9439 439	$2a$10$EAo5NKswMr5pb1uI3X1KsutyS7.iyEodBrAugCdb0mVBdFfYb60QW		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.942323+07	\N	\N	AUTO2000 Ahmad Yani Banjarmasin	SMGR	MAIN	\N
cd7f8ce8-c474-4add-b82a-804236251eb9	Jonathan Felix Pratama	jonathan.pratama@tso.astra.co.id	085720083915	$2a$10$hveII1pkzVTZl1Ydb0uhC.Peoln0XKV.ncYg0ohba.nUypiSWCDFW		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.942559+07	\N	\N	AUTO2000 Supadio Pontianak	SMGR	MAIN	\N
3eb57d68-4e60-443f-964c-bd4ed6baa91a	Pandu Kurniawan			$2a$10$Lrh5vMUBZSq86VyzlB.X3eCAdAiigvG4pOdFaLZfZZ4mqvrEhJke.		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.942637+07	\N	\N	AUTO2000 Bogor Siliwangi	SMGR	MAIN	\N
d6e8ac8d-ee61-4c06-b604-b3c072c4a551	Sm Veteran			$2a$10$U6wQyepAjnvgy.11qg9zMu1vtra/z8nHNuOEiQMejfMsdGl4gNjj.		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.942715+07	\N	\N	AUTO2000 Veteran	SMGR	MAIN	\N
02aaa2e3-b34c-4bea-bb1d-92ede19af89a	Mochammad Firmansyah			$2a$10$W439D59p/fpWhyQznjj5Ju9s3cizNkQjuGWfUuJ/ebstaJpSboHJO		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.942793+07	\N	\N	AUTO2000 Wahid Hasyim	SMGR	MAIN	\N
968439e5-68ec-47dd-a42f-3cc9a072156a	Bambang Sulistiyanto	bambang.sulistiyanto@tso.astra.co.id	087772494909	$2a$10$MJ8S7YcpEdrCJ1DSb/yCbeqtRSYAKXI//gBcz./g5b745sViXA5bO		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.942871+07	\N	\N	AUTO2000 Ciledug (BP)	SMBP	MAIN	\N
e2bb140d-182f-49f0-a413-ebc10cc947f5	Harmanto Tri Wibowo	hermanto.tri.wibowo@tso.astra.co.id	081933252000	$2a$10$C0NrDLgRG980VKNEvDGjuObNqxJvgYtkHm4RcXEhrLlV365MZYz2a		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.942947+07	\N	\N	AUTO2000 Bekasi Timur	SMBP	MAIN	\N
bd4577b1-5492-4b67-82df-cae65061c14e	Yanto Rudianto	yanto.rudianto@tso.astra.co.id	081316907372	$2a$10$RTM3u/CnnePwo1ij7qRyned9wrZIfj4lXLm8CJFAbZbJOQkPYvADm		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.943025+07	\N	\N	AUTO2000 Bogor Yasmin	SMBP	MAIN	\N
c4993797-96dc-40e6-8f02-bb9edf86e1ce	Iwan Setiawan	iwan.setiawan1@tso.astra.co.id	081319436223	$2a$10$WJ8ydmclkbjBE5HhXRVpMutWPmZ8J.lgGiknDtN41Nx.rbZ/EGwDy		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.943102+07	\N	\N	AUTO2000 Karawang	SMBP	MAIN	\N
7365f752-c37e-4520-a1c3-32406817f21e	Purwanto	purwanto9063@tso.astra.co.id	081332820555	$2a$10$5Xj35L2xheiwDh8qU6RoLei5UPGgCN6kuENUwMXq5Ab8Ec74JYKhO		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.943175+07	\N	\N	AUTO2000 Cibiru	SMBP	MAIN	\N
1aedb564-a280-41b7-9234-8d6bcee75bc3	Totok Trilaksono	totok.trilaksono@tso.astra.co.id	08155008675	$2a$10$vjj6VwtHhPOumRMDE0Joieu8cwa44Lyje.kLu6vRzQDW8LsdGsuo6		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.943256+07	\N	\N	AUTO2000 Kenjeran	SMBP	MAIN	\N
3055b67a-ebaa-4948-9bd9-d72a2a259c79	Pronanda Sultan	pronanda.sultan@tso.astra.co.id	085228750048	$2a$10$jUUw5TAdmCyWBzusLmgjuu4owvOs8lKa2hfknRO5qmYO4jeDKdX.u		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.943333+07	\N	\N	AUTO2000 Amplas	SMBP	MAIN	\N
563596f8-2aae-459d-ab53-3d4c1df656ae	Wahju Teguh Prajitno	wahju.teguh@tso.astra.co.id	08151814079	$2a$10$9SSIBucogF8dxHDfgQad7eG4c8XAULhf640U7QeObl2XBR9sHwN5C		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.943406+07	\N	\N	AUTO2000 Balikpapan BP	SMBP	MAIN	\N
ed93dde8-5dc5-4b27-8ea4-396c1babfd77	Abdul Rahman	abdul.rahman@tso.astra.co.id	08128323050	$2a$10$NmvpSObHxm5O7kfxYmwNye8tOa.A.FJ/ZHNK9rZO192SlSx578tQK		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.943483+07	\N	\N	AUTO2000 Pondok Jagung	SMBP	MAIN	\N
3a2f7112-de3a-40b6-89dc-bf77dd3cd495	Irmansyah	irmansyah@tso.astra.co.id	08129234384	$2a$10$2wHAD.BmGWzZLs7qo5lpceUd/TRGeGnVThIjSC/tln8rzcYfPpV4i		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:06.943561+07	\N	\N	AUTO2000 Tuban	SMBP	MAIN	\N
65b7db3b-1676-4a55-ac5c-cd98d7858855	Antoni Hardja	kacab@budijaya-toyota.com	08122147615	$2a$10$ZdUUqaIkQVhX7bNfsObTC.19js5F/bx30V3S8E559Xe9fNVq.yqi6		\N	\N	Regular	Mr.	BUDI JAYA	2024-12-21 17:12:06.94364+07	\N	\N	Budi Jaya Mobilindo	BM	MAIN	\N
629fb22e-33bc-4714-a9ef-f2fcb1260aa4	Ujang Suryana	kabeng@budijaya-toyota.com	085862750104	$2a$10$o8Cp7VAQj0LXiivR/WYiou/49Aqqrn2ecieI6N4Uo4B6Qb3pP4xZu		\N	\N	Regular	Mr.	BUDI JAYA	2024-12-21 17:12:06.943718+07	\N	\N	Budi Jaya Mobilindo	SMGR	MAIN	\N
b7b22f34-fe9e-488f-9662-f77732f6fd5c	Iwan Hardjanto	gapur263@yahoo.co.id	081224786003	$2a$10$x73N.i7nV8uTWVadtOheiOELCiVrWEAv8pa70dtrbwkmk1MLOLwUC		\N	\N	VIP	Mr.	BUDI JAYA 	2024-12-21 17:12:06.943799+07	\N	\N		Director	MAIN	\N
488cffad-7965-44d8-837e-0c049ee6990b	Afriano Nadianto			$2a$10$LVHWTX3Up2zWb.Z7WzF6ROtEghkYO0x9HvHfrDmTWr5zTXPf6toxO		\N	\N	VIP	Mr.	DAYA TOYOTA	2024-12-21 17:12:06.943878+07	\N	\N		Director	MAIN	\N
0c9154a7-7340-444a-b041-60381303df2b	Intan Khairul Rizal	khairulrizal.toyota@gmail.com	081213133666	$2a$10$vozdQK/RhQ3wTNo3KXqc/.Nknm1OI6W1wWAIS7sqxdmyzEQvH8MJm		\N	\N	Regular	Mr.	DAYA TOYOTA	2024-12-21 17:12:06.943971+07	\N	\N	Daya Toyota Cakung	BM	MAIN	\N
960b7ee0-3011-4fdb-bef1-22b67c9d375b	Teguh Andriyanto	datakontakteguh@gmail.com	08129660137	$2a$10$9iwDVdxhGM4MS9a3DMwN8OgE/u7o/AI1CuKacXpEMucHuR3gsbX5a		\N	\N	Regular	Mr.	DAYA TOYOTA	2024-12-21 17:12:06.944077+07	\N	\N	Daya Toyota Bekasi	BM	MAIN	\N
1a013165-bda8-4e3d-b1bd-44629bdfef60	Syahril	syahril08871@gmail.com	081280953703	$2a$10$y/1Qoo4QecZbn8XXhTOo8ubmGP..F88WjgQb6frFcgautd0ux4EAW		\N	\N	Regular	Mr.	DAYA TOYOTA	2024-12-21 17:12:06.944156+07	\N	\N	Daya Toyota Cakung	SMGR	MAIN	\N
45a52491-47f0-428a-8346-de6867a735a2	Wendy Chayadi	wendy.chayadi@gmail.com	085285465256	$2a$10$N4KJrTx0aM77QqdSAmhhD.ivvChbbymzZKYfHsxRe1qoEy16DbH0O		\N	\N	Regular	Mr.	DAYA TOYOTA	2024-12-21 17:12:06.944236+07	\N	\N	Daya Toyota Bekasi	SMGR	MAIN	\N
44eda56e-cbe4-4686-9d6d-cc0714e2e4a0	Leman Boediman		0811606228	$2a$10$GBuvmi8tn8ApGkS6CADf5uNHiSAdBgUtwfYIY8U22wRDQCyj8xUeW		\N	\N	VIP	Mr.	DELTAMAS	2024-12-21 17:12:06.944329+07	\N	\N		Director	MAIN	\N
fd116498-4e40-49e9-9440-87b012a2b2fe	Nicholas Boediman	nicholas.boediman@hotmail.com	082163138523	$2a$10$ViwqbYlmaDB25msOLmX6O.KToF7WkvaWWgYr/4AOR3n5GFTQ7f//u		\N	\N	Regular	Mr.	DELTAMAS	2024-12-21 17:12:06.944419+07	\N	\N	Deltamas Surya Indah Mulia	BM	MAIN	\N
9d85de46-ed40-47d6-9427-2343d8143062	Poniman	ponimanman11@yahoo.co.id	085297768116	$2a$10$Z6RkcY7mOnZtmEBoqMjOT..VBklvW37cW8EZNAYOP5X.o6c7GQUj.		\N	\N	Regular	Mr.	DELTAMAS	2024-12-21 17:12:06.944502+07	\N	\N	Deltamas Surya Indah Mulia	SMGR	MAIN	\N
f365215e-e315-43d0-8ceb-80edb9140ed5	Syahrul			$2a$10$W2JSwtWK3SNoAFxYWmbAn.Pp28mC6eWVRtbs00YzgwVsAwpCabUhu		\N	\N	Regular	Mr.	DELTAMAS	2024-12-21 17:12:06.94458+07	\N	\N	Deltamas SM Raja	SMGR	MAIN	\N
e6db1c4d-24e1-4c10-86c2-801d9b91d59d	Alamin Rosa			$2a$10$SbTbuwbFGluKbceNeoT1HeW0CVUPSfGAGsjXuRdBNO6wzqd7lc5OK		\N	\N	Regular	Mr.	DELTAMAS	2024-12-21 17:12:06.944658+07	\N	\N	Deltamas SM Raja	SMBP	MAIN	\N
0d049ba9-81d6-4b42-9104-727b72df3ef1	Faozi Muhammad	fouzi@duniabarusa.co.id	0811610279	$2a$10$0.9aceZmX4MNmXVzirB71uETbQXqEGhvDmlSxmIZSDF16QAKLPR3q		\N	\N	VIP	Mr.	DUNIA BARUSA	2024-12-21 17:12:06.944837+07	\N	\N		President Director	MAIN	\N
8d07574a-4d5c-4d75-b9da-9f72b9287b38	Afriady Muhammad	afriady@duniabarusa.co.id	08116800800	$2a$10$nKyQeiOIQeUx7sU8O3Yn1./ykNSkedowZFpjXDaPfMLDblmL2b4Wy		\N	\N	VIP	Mr.	DUNIA BARUSA	2024-12-21 17:12:06.944917+07	\N	\N		Operational Director	MAIN	\N
9d2d0a76-0ec7-4d7b-b9a4-3097d2f4b421	Jufri Muhammad			$2a$10$h34N2cCuZtAINhNzxW/r4uZimF/BVYWm7gU1wEzC6ffJfP0AysHUC		\N	\N	VIP	Mr.	DUNIA BARUSA	2024-12-21 17:12:06.945+07	\N	\N		Marketing Director	MAIN	\N
6960c333-d9a1-4e19-b97d-ca00ab9688b6	Azhar	azhar@duniabarusa.co.id	08126998986	$2a$10$fyi25hcXbygvr0nv75BtterzJ6Yo0m8On7NXqh3kbUfDpt67UwV6y		\N	\N	Regular	Mr.	DUNIA BARUSA	2024-12-21 17:12:06.945079+07	\N	\N		Operation Manager	MAIN	\N
b2555a21-4636-4b29-a2a3-2f0b5110213b	Agus Purnawan	agus.purnawan@duniabarusa.co.id	08116869191	$2a$10$pgIK.rh6lmXTafoVoPwX0O6/v5vWtpnsJRTJzwIXF74zZ3jnxDZE.		\N	\N	Regular	Mr.	DUNIA BARUSA	2024-12-21 17:12:06.945155+07	\N	\N		Service Operation Manager	MAIN	\N
174f7d40-74f2-4e0c-a565-fd48744c54e3	Fakrul Razi	fakrulrazi@duniabarusa.co.id	085217505311	$2a$10$TifoNHsgnxB3e9nwQQ.3zuqz2Ul3bj5ouMyqT7HPTVzMnbOMNAQGy		\N	\N	Regular	Mr.	DUNIA BARUSA	2024-12-21 17:12:06.945229+07	\N	\N	Dunia Barusa Lhokseumawe	BM	MAIN	\N
23b1183f-7d00-4811-b56e-e144cbbbad3d	Abdul Rasyid S	abdul.rasyid@duniabarusa.co.id	082223344453	$2a$10$28Do1cdArrh8ctiD490ij.Vd6ofs/.hHGDw0/tXwIJG8El44Wr4fK		\N	\N	Regular	Mr.	DUNIA BARUSA	2024-12-21 17:12:06.945307+07	\N	\N	Dunia Barusa Meulaboh	BM	MAIN	\N
c7d42c50-c8cb-463a-9f9f-22d53638ff1f	Sahnan Safri Siregar	kabeng.btj@duniabarusa.co.id	081360685961	$2a$10$p3N6i6D4udTpb/iZeYBt2.YA8JbgM7SlVL0a6k7JNtVK2GdWm1CGq		\N	\N	Regular	Mr.	DUNIA BARUSA	2024-12-21 17:12:06.945382+07	\N	\N	Dunia Barusa Banda Aceh	SMGR	MAIN	\N
082461c6-aa15-4c33-9d5c-b70524202ea5	Saiful Anwar	kabeng.lsw@duniabarusa.co.id	08116789070	$2a$10$QXoyqrEbTZ37h8TJxcIDxeWZnRwyyn4AS1Ll2Z5aHJz1DiSsTK92G		\N	\N	Regular	Mr.	DUNIA BARUSA	2024-12-21 17:12:06.945458+07	\N	\N	Dunia Barusa Lhokseumawe	SMGR	MAIN	\N
5eec81ea-b8a3-4d54-bf4b-e3561ef6994d	Rizal Amri	kabeng.mbo@duniabarusa.co.id	082236588012	$2a$10$GqUZgnyxYJwhNnFU9Ihx4OegZiblVtX.lwB1z.s2Mn.TRQ8tQcIkO		\N	\N	Regular	Mr.	DUNIA BARUSA	2024-12-21 17:12:06.945537+07	\N	\N	Dunia Barusa Meulaboh	SMGR	MAIN	\N
525ab856-800b-4369-b317-b73212d0a47e	Khairul Azmi	bp.btj@duniabarusa.co.id	081362388203	$2a$10$FZ/vLFSosiqP.mKKRpaG8OA/dmTNRd1Fs136Je1zQhoisirBShRH2		\N	\N	Regular	Mr.	DUNIA BARUSA	2024-12-21 17:12:06.945614+07	\N	\N	Dunia Barusa Banda Aceh	SMBP	MAIN	\N
69bfe254-e71c-402b-acf4-7a9595849c0d	Unang Suryanto	bm@toyotadutacendana.com	08129771928	$2a$10$nTyNpiu7UaDrI39toz1.1.KkjJQY3V2voG/neSng2DsFP/4oXNXsm		\N	\N	Regular	Mr.	DUTA CENDANA	2024-12-21 17:12:06.945682+07	\N	\N	Duta Cendana Mobilindo	BM	MAIN	\N
eabc95e6-fdcf-4242-8419-c2c97d031b3a	Nanang Murdjono	sm@toyotadutacendana.com	085717155729	$2a$10$j9TpBTVN5hGTRpyVSbRyhOPxKMlMT2c.oIdo0pvMhZKfLx2fdj8a2		\N	\N	Regular	Mr.	DUTA CENDANA	2024-12-21 17:12:06.945759+07	\N	\N	Duta Cendana Mobilindo	SMGR	MAIN	\N
180ee4b2-126e-48df-a7d7-db494b9d6234	Johny Sopandi			$2a$10$yEte3LguvMeiXqdoummpj.rT8SYzHk52jzXymmvdEGZ2c/PpjcC3G		\N	\N	VIP	Mr.	DUTA CENDANA 	2024-12-21 17:12:06.945836+07	\N	\N		Director	MAIN	\N
02937244-f38f-4d72-a38a-3fbf43dc319d	S.A. Lunarso	lunarso@serbamulia.co.id	081347887888	$2a$10$AsrgZbs2hGOUe4JSfrhmzuTDgN57GMOtvEyt1BkAeNNZnUt/MJ6dW		\N	\N	VIP	Mr.	GRAHA TOYOTA	2024-12-21 17:12:06.945914+07	\N	\N		Director	MAIN	\N
020a24f3-d22a-4f86-97d5-2f27d2ab9f40	Tatuk Hendrasmono	thendrasmono@grahatoyota.co.id	081354694516	$2a$10$B1cQ6n5efFt8e0FI57HUC.WJiTJcmcL.KY4E.py5rsj8ocMkXnahO		\N	\N	Regular	Mr.	GRAHA TOYOTA	2024-12-21 17:12:06.946147+07	\N	\N	Graha Toyota Samarinda	BM	MAIN	\N
4b00a150-afc9-4293-97fe-e5a15d1c4c1a	Dimas Sandi Saputra			$2a$10$uAj3/yZ.uwyj63kyQzHZaeLrM.z7xYeQj.jTjXPIIXEXUAyfRlPIi		\N	\N	Regular	Mr.	GRAHA TOYOTA	2024-12-21 17:12:06.946223+07	\N	\N	Graha Toyota Samarinda	SMGR	MAIN	\N
fa965191-ecba-4bc4-931a-c6536bfdfc09	Edward D Lontoh	edward@hasjrat.co.id	081310614080	$2a$10$kbrnpjeoua41x/.TUp37wOwtVUj5T5iVk3FOKpy1SUDf2LqdNUaFe		\N	\N	VIP	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.946331+07	\N	\N		President Director	MAIN	\N
859b315e-dab4-444b-921c-899065014ed8	Roy Tandaju	roy@hasjrat.co.id	081290930503	$2a$10$GYFw.mkXZkM2x5wAkTJ6G.9KH58fRvF9Z5n9ULPTMGGPQ.8k48wIa		\N	\N	VIP	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.946436+07	\N	\N		Vice President Director	MAIN	\N
1eb733a5-74fc-4bbf-9bb5-d35e8cd73d7f	Melanie L. Lontoh	melanie.lontoh@hasjrat.co.id	081318134942	$2a$10$NDRPw5V.b3zGnXpViwhtgeJ8gak.2mhQfvGSuaYO4nCWe6/ZqpOci		\N	\N	VIP	Ms.	HASJRAT TOYOTA	2024-12-21 17:12:06.946518+07	\N	\N		Operation Director	MAIN	\N
8c1b2108-bf18-441b-a8cc-b84d284819bb	Hulman Sitorus	hulman@hasjrat.co.id	08128886110	$2a$10$GQ4qintU8OarUh0SsFNQmeaYN4r.Xd9ghqBOjDZlgyqYHPmVi4N.a		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.946602+07	\N	\N		Marketing DH	MAIN	\N
3714b797-b44f-444c-a2fc-bc75e8284d76	Benny Karundeng	bennyk@hasjrat.co.id	081286281578	$2a$10$sbnglWmQ5iZuhEreX5/UEedQ2AS33MRaFEnScuj53tPkrjxDcQYqi		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.94669+07	\N	\N		After Sales DH	MAIN	\N
2977a095-c071-4ce0-a080-d4c1244fd7b0	Benny Be	benny.be@hasjrat.co.id	08119888089	$2a$10$dxtJomd1Ek6lYFnONfiJCuU5ANZuuqIFBSZdJoVLFoM1P9KtKu2iq		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.946778+07	\N	\N		Operation Manager	MAIN	\N
fea4a21f-dd4e-4dcb-ba8a-1394ea0d9790	Agustinus Sirait	agustinus.sirait@hasjrat.co.id	08138038941	$2a$10$qSTXj8h0g1iFg1mAHc/GTuib7yI/Y.I27R.vCUIdOwkXh82QoyfCC		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.946875+07	\N	\N		Fleet & Sales Operation DpH	MAIN	\N
9ac7cbfd-db39-4c36-bb4d-76d0016ed6ab	B. Ellia Perangin Angin	bena.elia@hasjrat.co.id	082125888734	$2a$10$oRzZ2YEdMsNT0AqRncn2wOJD.cskf/SNk0nrmwMVgQ3oByjgjkK.6		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.94696+07	\N	\N		Parts DpH	MAIN	\N
8dec41be-1d21-474f-b16d-8d3e200f15b5	Dharma Tamuntuan	dharma@hasjrat.co.id	08114500333	$2a$10$2c0hL8TnUkJ36najHwlqe.9GgiX.o2DTNopTDF1KqwJ9TXVCoaVMG		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.947035+07	\N	\N		Service Operation DpH	MAIN	\N
5d3f9e21-fff3-4041-9b08-c0a1941d8b20	Juliadri	juliadri@hasjrat.co.id	085339731991	$2a$10$jNMJV7WzBxG2MrNhl2NbXO8.L4IZ3I.KmX9g0yCSePsLhVcRABPOm		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.947112+07	\N	\N		Customer Relations & Network Development DpH	MAIN	\N
a9fb9d65-b155-4e93-9e73-c9d5dd68894f	Jones Tairas	jones.tairas@hasjrat.co.id	08124200203	$2a$10$7OI6zffG.ATjywZBYT4KrOMaPu0myQh49fXzbeyR9aB2fLdG/.Iwq		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.947192+07	\N	\N		Kaizen DpH	MAIN	\N
ee90a5b1-9fc3-4937-ac0c-f9b4e8e8ea66	Kemas Ody			$2a$10$oi5mrez3P6UiDNCzu27s1uYSTkpnAFurmiBYZl2fUyJmfcWk2tB1W		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.947273+07	\N	\N		Communication & Digital Marketing DpH	MAIN	\N
8df7d8ee-b6ec-42be-b896-6c2f3057ad71	Abdul Dhaman			$2a$10$FkbYeLNp9DxbKYtYEN8Z8O.9eY0Y0bkLit3BNO0LN1GUcUC4Fl7cy		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.947353+07	\N	\N		Sales Area 	MAIN	\N
928307c1-dc68-4748-9884-362956bc18c3	John Making			$2a$10$gxDBYj102vjcjzrepAOJ9OqHSfzj4NcDRcqKysWaSG/yHtfgHM6Ve		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.94743+07	\N	\N		TTC Head	MAIN	\N
d963d58d-9c4c-438a-8215-d5b234073f78	Reidy Muhammad			$2a$10$YFHPyoXjpLWOQA/EyLDOluULudX3gAjH.8Fg45b2E6jmkYDsYOPRm		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.947513+07	\N	\N		Used Car	MAIN	\N
ff37fda3-7abb-4f20-8089-279e2b5f3b2b	Adil Abdul Azis			$2a$10$oANaft.2Y..lPBNtFyKxrudzXcg3HUbD6/fGY0/E1H45wYb1gaX12		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.947601+07	\N	\N		Vehicle Sales DpH	MAIN	\N
ed26f54e-a1eb-4cd4-8c28-2478aba96367	Anita Kartika			$2a$10$8lU47Mr0NXmjYmAAJVbpMO.5rQMX6VasWZD2C2fSZSEwJxZrE6Dki		\N	\N	Regular	Ms.	HASJRAT TOYOTA	2024-12-21 17:12:06.947682+07	\N	\N		Pricing & GSO DpH	MAIN	\N
9e5f3557-bd96-4131-9806-290bc1930129	Nikolas Harold Kansil	harold@hasjrat.co.id	08124309172	$2a$10$uYhYEiByF6XlHVESQRUNE.u6HaZpz.zkgeXUHqghzP1BJaFAhLLZO		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.94776+07	\N	\N	Hasjrat Toyota Manado Sudirman	BM	MAIN	\N
f9433ddd-2120-4803-803c-dc1f5092fe01	Hemsy Tendean	hemsy.tendean@hasjrat.co.id	081340145806	$2a$10$ThjFc44CJThk8CFnGaTfie2ofQxt26U8aF/U.keYf.h2eZVQw9nBK		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.947839+07	\N	\N	Hasjrat Toyota Manado Tendean	BM	MAIN	\N
64e1afbb-ec62-4d66-877a-5e72337a6fe7	Lilis Matali	lilis@hasjrat.co.id	085240118131	$2a$10$ICkvia8wz5qDIuztQJVPj.7k09vUrBp7/ctpnVtSnA5HwDXRWyM.W		\N	\N	Regular	Ms.	HASJRAT TOYOTA	2024-12-21 17:12:06.947916+07	\N	\N	Hasjrat Toyota Kotamobagu	BM	MAIN	\N
53fdb2df-5578-41d9-84fa-d3299bf8a4d9	Rolandy F. Kamea	rolandy.kamea@hasjrat.co.id	081356608096	$2a$10$cvF4GdcE4Db4E1cxe1fkHOO.0QakJCSMxAVV9dxRyhlSm7WnMprSe		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.947992+07	\N	\N	Hasjrat Toyota Bitung	BM	MAIN	\N
87dfacb5-b22d-4a61-80bb-4212f65ca8e6	Firman Kulap	firman.kulap@hasjrat.co.id	082194206337	$2a$10$AmPd6ApBkRsXZZHam1wApO.WAw4xMLBBZFpvgxh4jbM13xhlENVfC		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.948069+07	\N	\N	Hasjrat Toyota Luwuk	BM	MAIN	\N
577a7b74-9248-475d-ad3a-7604b0d6ca0d	Patrick R. Raintama	patrick@hasjrat.co.id	0811450907	$2a$10$sGCYyswS..ntfb2BHQ.kXu30FVMnSAZcTuD3eIso0ntft2vkyZIA6		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.948145+07	\N	\N	Hasjrat Toyota Palu Diponegoro	BM	MAIN	\N
68954d45-a9ab-4909-af07-0f169e0d5c76	Syenny Kairupan	syenny.kairupan@hasjrat.co.id	08114511572	$2a$10$P4ESnFDvvgCwqHwxk.3IIOuV.dg0g.4ZyispD9WxueNtPFuIibAc.		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.948223+07	\N	\N	Hasjrat Toyota Ambon	BM	MAIN	\N
0b14dba3-1b2f-47d3-860a-e61edee4a39f	Erfin Anribali	erfin.anribali@hasjrat.co.id	085255050238	$2a$10$we3oY.HGsIyvoD2nDY7ezeJHOLume03yQwr7cuRPQcumtV1COqhHy		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.948303+07	\N	\N	Hasjrat Toyota Ternate	BM	MAIN	\N
4798e95b-706e-47ef-97f3-5698c009f5cc	Badrun Munir	munir@hasjrat.co.id	0811481592	$2a$10$9Qv/1h7yS5KqbTcdDAks6e/43ZZFtX9Afa4.TpPgOoB3WtNrBZqa2		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.948378+07	\N	\N	Hasjrat Toyota Abepura	BM	MAIN	\N
b772a8e6-9dce-4715-9767-aa3ff6bdb29e	Tommy Sikung	tommy.sikung@hasjrat.co.id	085244488930	$2a$10$3bzyDAz9RutGVAfTa1CcouBPsPe6lJnTUNZ45Na3EkmhWNMsbDKUi		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.948456+07	\N	\N	Hasjrat Toyota Timika	BM	MAIN	\N
95045a9a-0a34-4c94-823e-f0b464cc1be5	Garry B.S. De Winter	garry@hasjrat.co.id	085243313773	$2a$10$kW3RLjSod8LUCW5PW4j90u7OKxSROy36Eedw17p2hf22JO2UeAMUm		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.948539+07	\N	\N	Hasjrat Toyota Biak	BM	MAIN	\N
6a96022d-60ba-4740-8883-aa0803b06de1	Yacolina Payung Allo	yacolina.payung@hasjrat.co.id	085394074447	$2a$10$0rnleLPj4.h8WIF2oUfRiewP6TTxhCxmU0O9HqOXM8173qDh/niwC		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.948623+07	\N	\N	Hasjrat Toyota Jayapura	BM	MAIN	\N
6e874ca2-d33b-4f1f-a93e-365fab0fdff7	Muh. Amin	muh.amin@hasjrat.co.id	081355643979	$2a$10$Wf6sX7mEv26hAj1jRC9RcuQjbIFIqEoN.imp.6I2IIbpHHLe41Nmy		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.948712+07	\N	\N	Hasjrat Toyota Merauke	BM	MAIN	\N
f3b49be1-1c8f-41cc-b2d9-f7bce39ee4ac	Maxi Jufri Sonith	maxi.sonith@hasjrat.co.id	082399498614	$2a$10$0rIFa2HGc2/qkR7aWwElV.nQjGIUcJ6Z2fw1gL5EI6nxVK4wnC0lW		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.948797+07	\N	\N	Hasjrat Toyota Sorong	BM	MAIN	\N
10f0ed5b-1892-43f3-a7de-f24f4ab44ad9	W. Yunilandra			$2a$10$I6xDtL8iP8ulHdDX.3h7/.kUlesXNHQ0FvoBnU.NvLuTzoNjgc4Wa		\N	\N	Regular	Ms.	HASJRAT TOYOTA	2024-12-21 17:12:06.948871+07	\N	\N	Hasjrat Toyota Gorontalo	BM	MAIN	\N
8051383f-0f38-4134-b326-50698965d526	Suprapti			$2a$10$82RUpPF5yIDJTOyQZZxhQ.4ByG5jVuqHv38hA8LH0E96NhKAwwH16		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.948953+07	\N	\N	Hasjrat Toyota Nabire	BM	MAIN	\N
5516713f-12c9-4906-bb4e-a8713d1baad8	Mechen A. Leatemania	mechen.leatemia@hasjrat.co.id	08114854638	$2a$10$X.7GvPwCbTMmE1GazF2zbuHaeM3TMopmxTxfj.kEL8Hte4k0kw4Ni		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.949034+07	\N	\N	Hasjrat Toyota Sorong	SMGR	MAIN	\N
22b1acc4-d5d5-4197-a04b-a811255e0bcb	Demmy S. Korompis	demmy.korompis@hasjrat.co.id	081287112221	$2a$10$5ptqSk2klMjOO8s.Tk3wMOnwzz4DOoBAwqnYplSlZuEr/zlJRU9oK		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.949116+07	\N	\N	Hasjrat Toyota Manado Sudirman	SMGR	MAIN	\N
cb0f28ae-4b19-473e-af67-f6c6acc53c2c	Denny Lalenoh	denny.lalenoh@hasjrat.co.id	08980535832	$2a$10$9WvNH.mr09WPrHEV4SGakegATlC.FJ.qByp3zkCnqcxBGUgDoElPq		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.949198+07	\N	\N	Hasjrat Toyota Manado Tendean	SMGR	MAIN	\N
27082c11-ff2b-4e1b-b98b-db28b3493d9a	Boyke Tulengkey Spd	boyke.t@hasjrat.co.id	085398107775	$2a$10$Me3YGfeUNlzK05B9BpaTZO4To6Bae4i2FLo7hrYCDkBA7mxF44PKC		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.949541+07	\N	\N	Hasjrat Toyota Kotamobagu	SMGR	MAIN	\N
e9ee6a9b-7e47-412b-9789-93733c63de76	Andrias Mandagi	andries.mandagi@hasjrat.co.id	082225942658	$2a$10$.tnjhxPb6pRTje0gl/n.n.pD6ozF0i.Agbklue4qUuDOoaCYNJwmq		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.949749+07	\N	\N	Hasjrat Toyota Bitung	SMGR	MAIN	\N
c68a5035-d120-4ef7-8775-92de661771dc	Septian Achmad Yani	septian.yani@hasjrat.co.id	085283952000	$2a$10$Wf3lNl5K0TjeUqmMkvUhSejzlxF.Z/sIqxpFOiTOJCC5lIKE/MLXK		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.949899+07	\N	\N	Hasjrat Toyota Gorontalo	SMGR	MAIN	\N
76f3110c-7bad-4b89-8007-81b624dd7521	Samuel David	sambabydavid@gmail.com	085240375744	$2a$10$cM5YqpPxbsdbDWVQaM27tOeaA2yQhMGRuERhcsZqckTdoDcCeYKVK		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.949995+07	\N	\N	Hasjrat Toyota Limboto	SMGR	MAIN	\N
66559272-7c63-49ab-98af-fe555c2173ac	Defry Mawuntu	defry.mawuntu@hasjrat.co.id	081340254291	$2a$10$47fHzRGOpEGSJXNnGJ4tMuzoXMHt.qf2wyywv87RnpdavDmtFQWSS		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.950125+07	\N	\N	Hasjrat Toyota Luwuk	SMGR	MAIN	\N
bc5b858e-7475-4786-a821-3e5bd55255ad	Muhtar Husain	muhtar.husain@hasjrat.co.id	085241480090	$2a$10$maIcdOrzORQZVPSPiizCfew9XIjqh1Zh.MC.nDsLfnkMSTuiyXzI6		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.95023+07	\N	\N	Hasjrat Toyota Palu Diponegoro	SMGR	MAIN	\N
1a7cd057-859d-47ee-98be-5be24924da7e	Idham Jafar	idham.jafar@hasjrat.co.id	081341016476	$2a$10$h0zN.whmfK1RNAQlfcLICegZNXsfdrKaJ/xlW/N3yq8/gFDap8eYi		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.950335+07	\N	\N	Hasjrat Toyota Palu Mutiara	SMGR	MAIN	\N
bd7cc76d-6530-419e-b937-04d4772a80ef	Benny M. Toumahuw	benny.toumahuw@hasjrat.co.id	081343009363	$2a$10$TSRe6LZeYluv1GnaTEOtI.ejiK/Qiz96YSD3/TNNoeKgd4XB9L4FO		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.950422+07	\N	\N	Hasjrat Toyota Ambon	SMGR	MAIN	\N
bc976241-e89a-4965-bab6-7b7b145187b5	Rusmin Thaib	rusmin.thaib@hasjrat.co.id	082195632248	$2a$10$KcCer3obmGcIWDhphDdSaebuJNZMgevW50vg5mgcrddrOR7bryN8G		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.950502+07	\N	\N	Hasjrat Toyota Ternate	SMGR	MAIN	\N
5a9b956c-fe87-4488-8c5b-7be8ad7f9430	James R. Siahaya	james.siahaya@hasjrat.co.id	081344168625	$2a$10$kkyd4WIu2Oeoq0.BBVvKdOkbuvF8RFevWpGhGcyW1xefspSnALGXK		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.950776+07	\N	\N	Hasjrat Toyota Jayapura	SMGR	MAIN	\N
b480972f-aed9-4923-813a-a974d9db78a9	Rudianto, St	rudianto@hasjrat.co.id	08114875037	$2a$10$ZRjf8rXpkoNl5Gly2ckSFuaXeOq7RSOHpZmwMQekUYLq670XmwulO		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.950857+07	\N	\N	Hasjrat Toyota Abepura	SMGR	MAIN	\N
650c0491-7b51-48c8-8ca9-4b4aed41079e	Menlif Kowal	menlif.kowal@hasjrat.co.id	085240866844	$2a$10$acjyYS3wuqPRyd5tZMwQguSRuB93Dbolex4Zql4UhzeVdGVNSSP/W		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.950946+07	\N	\N	Hasjrat Toyota Timika	SMGR	MAIN	\N
0fd92e44-fb17-4f83-9ad5-50b1735da14e	Andrey Tahapary	andrey.tahapary@hasjrat.co.id	082199293236	$2a$10$VLChG0Ee62UgH0ior8mdouusd0J5oWfm.yXYqKymt1XzhMjHL4N9W		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.951047+07	\N	\N	Hasjrat Toyota Nabire	SMGR	MAIN	\N
7e72fa83-347c-4352-968b-f2635119b053	Nixzon D. Paisey			$2a$10$6yun9Rq0Mx.AOVIIx/r/v.BJLxh5d0V7jE/b7/Wf/nRgVd.RDkML6		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.951154+07	\N	\N	Hasjrat Toyota Biak	SMGR	MAIN	\N
d1ad7718-c093-4258-b519-d7acfd70618e	Ronny D. Paais			$2a$10$S0ruxPrgoQ6GYNSSzHxVV.MDQOmbPS.FfG3F91tF2WcmNw66DmtzO		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.951242+07	\N	\N	Hasjrat Toyota Merauke	SMGR	MAIN	\N
34bae304-acb4-4744-aee9-3316c8259bd9	Jumbran Wohon			$2a$10$lHB3YOvhtc55XYynKI4Oc.3nG75V/jrFs3e1wtbFR2rjy0YJ2TfFW		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.951347+07	\N	\N	Hasjrat Toyota Manado Kombos	SMGR	MAIN	\N
2930c520-d831-4609-89c3-c876c8f6d6d8	Dea Novelia Kunusa,Sh	dea.kunusa@hasjrat.co.id	082298379514	$2a$10$hN9KIrbt3b3VTw2fznzQq.Ekq0Pj72/yJklsBOV1fjDRjj97jk70W		\N	\N	Regular	Ms.	HASJRAT TOYOTA	2024-12-21 17:12:06.951436+07	\N	\N	Hasjrat Toyota Gorontalo Kasuari	SMBP	MAIN	\N
4d5f5c15-d224-4652-b983-473ad8b345ba	Frids Kowombon	frids.kowombon@hasjrat.co.id	082197005058	$2a$10$ssg2r4c2xK/ubGp9hjX.LueZVfBNMZk0B2xgzUQ8VY1b8CJPucXvK		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.951522+07	\N	\N	Hasjrat Toyota Palu Durian	SMBP	MAIN	\N
fee00bd8-e1a6-4560-b989-cb3ac83a9164	Willy Lontoh			$2a$10$9Frg4p.ymLpgWRh0pSz6huByl0627KbveElPlGLAkRbbu/asFqexa		\N	\N	VIP	Mr.	HASJRAT TOYOTA	2024-12-21 17:12:06.951599+07	\N	\N		Chairman	MAIN	\N
88e96f3d-00d3-48c5-96af-d7811947f2d9	Tjen Imanuel Chandra	tjen.imanuel@gmail.com	08116665656	$2a$10$GnCeW5GrdCapTLhXGr6HPOZsCBj2AihpWju3S4H2D399.ID6uRgX.		\N	\N	Regular	Mr.	INTERCOM	2024-12-21 17:12:06.95168+07	\N	\N	Intercom	BM	MAIN	\N
e406ba0a-c9ec-4c3d-a00b-2dd292fb672b	Arief Neiriza	kbg.grintercom@gmail.com	085711519206	$2a$10$qAAdjG6EtH7B8mqytG4T7.5zB2q8M/NvbyJJWar5E5nXCZDuxjk/W		\N	\N	Regular	Mr.	INTERCOM	2024-12-21 17:12:06.951755+07	\N	\N	Intercom	SMGR	MAIN	\N
35e05df7-c064-4d32-a766-a67cd628e1b6	Doddy Angryawan			$2a$10$qEVuKPgPY0N4pJVkj9oV.e468LwB4HPXVOSxKagU96qIEUGQxeSku		\N	\N	Regular	Mr.	INTERCOM	2024-12-21 17:12:06.951829+07	\N	\N	Intercom BP	SMBP	MAIN	\N
072e9a17-66e4-4594-99f0-98ba78af57f0	Juandy Lie		0811717088	$2a$10$Ped/V6iNTotW4FxJf0Uj6.69GVlb3dqOKHeiVb9k2w58OF4EB/2AK		\N	\N	VIP	Mr.	ISTANA AGUNG	2024-12-21 17:12:06.951907+07	\N	\N		Director	MAIN	\N
3a06db40-075b-4e97-b775-36f273631d88	Syahrial		0811717798	$2a$10$aFywsHMR9wjayhpgn.Ap7.4UoA.id/Iv0eHfXMFV3jyBL7NEXHOI2		\N	\N	Regular	Mr.	ISTANA AGUNG	2024-12-21 17:12:06.951986+07	\N	\N	Istana Agung	BM	MAIN	\N
dc19756c-edc7-401a-b6d3-0c9a2a7ed636	Mardinata	mardinata.toyota@gmail.com	081321150804	$2a$10$XcePTWGYtiwypuhY2VkCOOONDAulDdakUwJZjdGaMlsCekfcVGIAG		\N	\N	Regular	Mr.	ISTANA AGUNG	2024-12-21 17:12:06.952062+07	\N	\N	Istana Agung	SMGR	MAIN	\N
a78a0bd6-0e3d-4e81-814a-c13b682a4638	Michael Suhardianto	michael.suhardianto@jdtoyota.co.id	0816772180	$2a$10$1qXYDdlB1skBRLn2DIdBLu5du95JMHY.kKRriJA8L/rqhpDr0c6je		\N	\N	VIP	Mr.	JD TOYOTA	2024-12-21 17:12:06.952138+07	\N	\N		Director	MAIN	\N
37af0331-c67d-4f25-91ee-2883d0bcd515	Endo Agus Setiawan R	endo.ritonga@jdtoyota.co.id	08568899968	$2a$10$s6frInsaB4HMf71bwpdnK.OkbeW3eBmZjdS4FoEujSbeoRU3XjF9O		\N	\N	Regular	Mr.	JD TOYOTA	2024-12-21 17:12:06.952215+07	\N	\N	JD Toyota Jababeka Cikarang	BM	MAIN	\N
69b951cf-303b-44d0-9d1f-93449eaae4c4	Ragil Kuncoro	Ragil.kuncoro@jdtoyota.co.id	081319350222	$2a$10$1ngoqdRoEKqGj2PsYxU78O9JDjQp6ZQyeoyY2ymDSebRseNIT40ta		\N	\N	Regular	Mr.	JD TOYOTA	2024-12-21 17:12:06.952354+07	\N	\N	JD Toyota Jababeka Cikarang	SMGR	MAIN	\N
133715d8-d692-4cc6-a620-ba06cb5bcea7	Solihin Kalla	sjkalla@kalla.co.id	08111335599	$2a$10$rx4XmWE3dABf/wp6Fp.cA.iihjNYleDgVmmnAsAEVhkBgumSvofI2		\N	\N	VIP	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.952467+07	\N	\N		CEO	MAIN	\N
889dd096-8ca4-4883-ae83-f16d75aed268	Robby Wijaya	robby.wijaya@kalla.co.id	08114119898	$2a$10$D4pQ2aqsThs8aeyVoM9uVuN5tTi6ufKYnSvjulFdGZygNYYItBH3K		\N	\N	VIP	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.952571+07	\N	\N		COO	MAIN	\N
67e93bf8-31bb-4c3f-a525-db3466bc29ab	Suliadin	suliadin@kalla.co.id	082196295020	$2a$10$buLh8.rp17.nVgfxmdCxc.Q9q6dgcM8mRSusrGlMnlprXr0RrJZIq		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.952657+07	\N	\N		Marketing DH	MAIN	\N
d0f13a3f-217e-415d-b8de-c3795a46e09d	M. Noor Iqbal Yafie	m.noor.iqbal.yafie@kalla.co.id	081294933607	$2a$10$VB8fiMZFiNXuZX2oG9e/wu0IhPaPJ1VoZ9Zxnp3.0VNrzWWj0AfCK		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.952754+07	\N	\N		After Sales & CX DH	MAIN	\N
1196ebad-1bf3-4228-8ba8-a7f7ba816449	Andyka Susanto	andyka.susanto@kalla.co.id	08119005749	$2a$10$YLpeNheuZTEQUwH9pXyQjuwjI5Po0suLQ71Sp5gkphHzwJdUUo0b.		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.952843+07	\N	\N		Region DH	MAIN	\N
cbd3235a-4d3c-49a5-96e1-030e65182ce0	Arfan Anwar	arfan.anwar@kalla.co.id	082244444467	$2a$10$guxGdmDB/2xefc.8Sjx3CueBoSg4Xek95MVsATvqvUKRMPeqGog8a		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.95294+07	\N	\N		Region DH	MAIN	\N
c87960cc-901f-4c28-a23d-122e334bd81c	Muhammad Syauki			$2a$10$tTeSadFOjKb1/sijFQHq2eJot5qnTSZE3sVhEJZiIjpoFe2lwvd66		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.953044+07	\N	\N		People DH	MAIN	\N
29c3c47e-a5ef-4e46-83ad-353a08c30dfa	Nurdiana Malik	nurdiana.malik@kalla.co.id 	085255872040	$2a$10$DWEBJ6smVp5gCBLOpZYrkel8eVecxVuacgnDCFqu/XTfTIXozbBMq		\N	\N	Regular	Ms.	KALLA TOYOTA	2024-12-21 17:12:06.95313+07	\N	\N		Sales Area	MAIN	\N
956595f0-d6f4-4b3e-a52c-39748f7ec529	Syamsul Bahri T.	syamsul.bahri.t@kalla.co.id	085242460099	$2a$10$QiOJh/H9kM5xtggYDiz7cuGQm8QtTr/j9i7eAe77WnrREFCKeH5xq		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.953233+07	\N	\N		Sales Area	MAIN	\N
c05a3dda-6168-4dec-92cb-d8b61c9a0a5b	Mifta Farid S Putra	mifta.putra@kalla.co.id	08112292211	$2a$10$Xp5sjRWmXu1uE5Z/pGOooOWyqumTTpdafiGE0x.pFTTBk9dChAD5q		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.953332+07	\N	\N		Customer First DpH	MAIN	\N
183e54e5-5bed-4b56-9f83-96073c363eec	Abdul Hannan	abdul.hannan@kalla.co.id	085236512277	$2a$10$749U5gbOmkbod7NYHRYrV.7Bc71vY.o90P0kyBCoT2xDNwEOP8M9i		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.953441+07	\N	\N		Aftersales Operation DpH	MAIN	\N
b338e127-e330-476e-837d-211131a34d85	Nur Salam Dallle	nursalam.dalle@kalla.co.id	0811418671	$2a$10$9K89kn5pmah74l2zFbyXH.Mn9sJGFJjEndBJIw5xRwzZzXxrt7XNO		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.953526+07	\N	\N		Network Management DpH	MAIN	\N
b6798d49-3ad6-4088-882b-f786d113717e	Idham Multazam	idham.multazam@kalla.co.id	0811414505	$2a$10$za2xBXgCJB9Zv6hFqKY2xODLGAM2uOTrQWp9SG4O6.G01OjRNLr4.		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.95362+07	\N	\N		Used Car DpH	MAIN	\N
ee5b0722-ff75-4558-be8f-0461de4f2c03	Hamka	hamka.baharuddin@kalla.co.id	0811419399	$2a$10$xn7aUS3eHVkquaOQFOb/S.2wf2PD7ooPDLkUibDbKDTZRPbxSvhe2		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.954738+07	\N	\N		Fleet Management DpH	MAIN	\N
8e3fda25-0269-43d2-ac61-0a6a015bad6c	Azandy Abdullah Buloto			$2a$10$wtkkKUR12GxvyUcfZKKhe.awtOj1htIdfMDn02LeSVHOzvMDUGAry		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.954822+07	\N	\N		HC Development & Culture DpH	MAIN	\N
e9bb6252-6ba1-4ba9-bd0c-ff3866b315dd	Amelia Amin			$2a$10$TKQDsMxtiOvx7enm4DE9y.RQKQ83Mb1obHt0f3G5ugZphUeHB.BD2		\N	\N	Regular	Ms.	KALLA TOYOTA	2024-12-21 17:12:06.954903+07	\N	\N		Marketing DpH	MAIN	\N
b02b8fc7-6884-48e0-9d27-004f525bf74f	Arman Usman			$2a$10$yC2VFvHj8nlk0dw5qsVkN.NZK9L3LFM/hvTKXKca9J88/uK717rAC		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.954979+07	\N	\N		Sales Operation DpH	MAIN	\N
a32ea23f-6f3d-4528-8b50-a7bba6d77bf3	Teguh Riyanto	teguh.riyanto@kalla.co.id	08114485959	$2a$10$w18FioF9Aru7jkVjOAw5eeJ1nDzaz4kJqj3ozO71sOrI7fEz4RhkG		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.955079+07	\N	\N	Kalla Toyota Soppeng	BM	MAIN	\N
95d27ece-4c08-454e-ae64-60e66fb59a6b	Awaluddin Mustafa	awaluddin.mustafa@kalla.co.id	081242326878	$2a$10$RVhRg28.EdC78wtmQR6tcu687eDo0iJHqDa2dTOukqhfgEI5luzDe		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.955186+07	\N	\N	Kalla Toyota HOS Cokroaminoto	BM	MAIN	\N
4ed428e9-8c5c-4e91-a827-8ffa0730af1a	Andi Baso Herdi	andi.baso.herdi@kalla.co.id	0811428200	$2a$10$Wg61dQX2GNgnpJbgoXiNYunrGpR6Aj3PS3LQ96r5wNU1m3viS42zm		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.955269+07	\N	\N	Kalla Toyota Alauddin	BM	MAIN	\N
3d4da6b1-c4e9-42a2-92b8-6bd8cca5b1d0	Sulaiman Muhammading	sulaiman.muhammading@kalla.co.id	08124282494	$2a$10$wwSvtWCmtTZN7LD4zkT5yO.78SuKIOCU4WFQxMWjN4YZCbQfL.zSC		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.955352+07	\N	\N	Kalla Toyota Maros	BM	MAIN	\N
1815a7fd-ddba-4a87-ac4e-d2734aece824	Saydiman Hasanuddin	saydiman.hasanuddin@kalla.co.id	08124190079	$2a$10$pZaW2TRAx.7OBOD5PJ73VOjPyNnZk5SHBch5JsDaDtP3V7HPuqO0O		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.95543+07	\N	\N	Kalla Toyota Bulukumba	BM	MAIN	\N
5bc3405b-aeda-4c10-a008-2f6d5a48165f	Wahyudi	wahyudi.adelia@kalla.co.id	08114168382	$2a$10$54KpnQmL6737HuOyFmsKzeJcMAqitirpe4I//da2vjB4fjYpbyd3m		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.955515+07	\N	\N	Kalla Toyota Bone	BM	MAIN	\N
d4d19083-3057-481f-82d6-be0dd436e43e	Irfandi	irfandi.sapada@kalla.co.id	085396166667	$2a$10$a2crjIrcDGw1kHaDQUggD.Kh65WqHxgH3gFMMeCxDSgtv7RGVsWpu		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.955597+07	\N	\N	Kalla Toyota Sengkang	BM	MAIN	\N
52fcb6d4-459e-4127-ac0c-be7c06bda4b3	Gunawan Syuphian	gunawan.syuphian@kalla.co.id	08114695000	$2a$10$L1q/Mr68KwA3409qhFf6L.xf8BWMxUH.4NitkJAseWMw/nz7Y1JPG		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.955675+07	\N	\N	Kalla Toyota Kendari	BM	MAIN	\N
1a6dcfb5-a7fd-4a26-88e1-bc52880e3bbb	Suharman	suharman.caddigau@kalla.co.id	08114610679	$2a$10$Oc4szeofaJr.czABCPVXluAQ1k2FH1a.LaiWjkNyR/iEMu1jS3ekm		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.955774+07	\N	\N	Kalla Toyota Tanatoraja	BM	MAIN	\N
271d9a4b-e728-45cf-a006-488829c12fae	Anny Widyastuty	anny.widyastuty@kalla.co.id	08114131549	$2a$10$n09w63O16PxfGrOkzAxbz.JYF30yxnqCPLg3gmm7xiEiJyNMC4G0e		\N	\N	Regular	Ms.	KALLA TOYOTA	2024-12-21 17:12:06.955858+07	\N	\N	Kalla Toyota Pinrang	BM	MAIN	\N
fe2c5b1d-ccb4-4aa4-bf5b-fc1e2f58b56d	Ariefyanto	ariefyanto.arsjad@kalla.co.id	08124251219	$2a$10$wqB4rsDrcRQ1XWBXSDFTIecU96TTLfQgWPetku8C6.wgrV6qWVYL.		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.955946+07	\N	\N	Kalla Toyota Gowa	BM	MAIN	\N
053fb71f-f669-40d3-b126-ac9fa643ccb9	Idham Khalid Masno	idham.khalid.masno@kalla.co.id	085343630040	$2a$10$agcIPeoDFHkEIJuGR1OH6.bhL0qvvtmSUSoIxB2gNbEjYy7pd2eOm		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.956032+07	\N	\N	Kalla Toyota Sidrap	BM	MAIN	\N
7f1f4f99-d0b0-47bd-bb51-e533b5543ccf	Rizal Nurdin	rizal.nurdin@kalla.co.id	081342630117	$2a$10$wnGETkGiAE0M3Y/VRu3tXuoWgNthBG4/ywkb6UTeyXCxc7q1g42l6		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.956134+07	\N	\N	Kalla Toyota Juanda	BM	MAIN	\N
d3ee99cb-6127-4985-9b59-439253b33b15	Hendrayansyah	hendrayansyah.masdin@kalla.co.id	08114137500	$2a$10$peTr7rq3VPJfCuqk8Zjb/O1DjQsd1MRUC30YlpmfF6nS8yJPhgtpS		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.956236+07	\N	\N	Kalla Toyota Palopo	BM	MAIN	\N
b5fccc0e-f359-4270-8a0a-dbf6fc529494	Dwi Heriyandi	dwi.heriyandi@kalla.co.id	085396789955	$2a$10$mwCOUk3grif.VkvuTF04j.fPernXrdakl/Zx8kV7UKTsO17jwMQ2K		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.956321+07	\N	\N	Kalla Toyota Poso	BM	MAIN	\N
284cba3a-d590-4a76-8b34-92d120ef1099	Achmad Alimuddin	achmad.alimuddin@kalla.co.id	081355241041	$2a$10$h/UtyajsvdNnYK8YiAw7Y.MKLdd/cFXaQgKTcrc1xDF0EHT3kclJe		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.956455+07	\N	\N	Kalla Toyota Polmas	BM	MAIN	\N
d3603134-c713-4857-998a-b59565dc13a7	Idham Haryadi	idham.haryadi@kalla.co.id	08114458980	$2a$10$dRhWnjmlBvQeB6xTr99xVOUu9PdMJ0h7.bNxMTUwLErfh85f9JCxy		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.956552+07	\N	\N	Kalla Toyota Mamuju	BM	MAIN	\N
bb41bc05-8a91-4b85-9448-3743cc9270f6	Abd. Wahab Ramli	abd.wahab.ramli@kalla.co.id	08124249851	$2a$10$U9rkyojg5VMthriQtyxWJO7lslsvDVwTAbWOjaIvEi8gvO/66hoyy		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.956643+07	\N	\N	Kalla Toyota Martadinata	BM	MAIN	\N
9107e1f4-bf68-45fb-9bff-581efe427fc2	Bachtiar	bachtiar.lamide@kalla.co.id	08114005789	$2a$10$KLUOQzozNGzZRVKrIw7MyOil.QvYYWc22HAf2qHMEa3TUD5TVJVuu		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.956723+07	\N	\N	Kalla Toyota Kolaka	BM	MAIN	\N
17f78e35-7cd3-422f-9d8b-d78021c5ee9e	Taqyuddin Djabbar S.			$2a$10$JUY1aVm2YDq7yMrNsfbGGu2bqL1Zj77A2szFA.VYeAAoiSF7fmA6a		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.956807+07	\N	\N	Kalla Toyota Pare-pare	BM	MAIN	\N
fa425cdc-5803-4fca-8c4e-47c18dbaba62	M. Rasyidin Basir	rasyidin.basir@kalla.co.id	081241668954	$2a$10$3Ombs2wcOJ6o8qABzsAU1ulU7rpDto4quAn.zqAcCetRxZPvgLDuG		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.956888+07	\N	\N	Kalla Toyota Serui	SMGR	MAIN	\N
abdfab6e-0a58-4d81-be6e-77c6c3e767eb	Ranu Setiawan	ranu.setiawan@kalla.co.id	0811405443	$2a$10$SE1qFfEXmIy3sskSvG7MXe5K1jGzpD188yAo5dsAjik8G/07Y7BSW		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.956985+07	\N	\N	Kalla Toyota Urip Sumoharjo	SMGR	MAIN	\N
8226fd35-c35c-4df9-bc82-73969401a1cb	Alfian Mardan	alfian.mardan@kalla.co.id	08114603287	$2a$10$.3lFi3XNMuEtjgK0WjMjI.V7Thrs0TrGhJYidX2Lby.UH3kdc7rx2		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.957067+07	\N	\N	Kalla Toyota Alauddin	SMGR	MAIN	\N
7cb0bc9d-d12d-4627-893e-686970e6f07e	Nasir Umar	nasir.umar@kalla.co.id	0811425907	$2a$10$Ia7g2hGPOhY7hcZRKtygwOGmtFGDi4xJxDiFeEPvk2ZLUtswYikOC		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.95717+07	\N	\N	Kalla Toyota Maros	SMGR	MAIN	\N
9e7d4826-f241-4462-b17f-412740d52d48	Hadi Wijaya	hadi.wijaya@kalla.co.id	082216807045	$2a$10$ryZLBy3CU94sBJxuIpV4XeJKSXerQ3wzkQhLAb3J6ePWLrGTxDhv.		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.957279+07	\N	\N	Kalla Toyota Pare-pare	SMGR	MAIN	\N
d0dcead7-bf5b-416a-9b7a-8b078055edfa	Firman Surnawijaya	firman.surnawijaya@kalla.co.id	082187660074	$2a$10$qqrGpmKv1X9LOx7E1CZEtuzoqYrNYiXTty/yY4hiTvYGBpFs17aLq		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.957361+07	\N	\N	Kalla Toyota Bulukumba	SMGR	MAIN	\N
3a438425-4e7f-4bab-b5c0-814a62a9fdaa	Saharuddin	saharuddin.saleh@kalla.co.id	0811418515	$2a$10$.VsOM2IhyvYG4kJCvirReua3UsUAM06VRPMeCRvv6U2wxtiQ4JE5q		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.957446+07	\N	\N	Kalla Toyota Bone	SMGR	MAIN	\N
5191fbe6-2f0a-480c-b2fb-68d6e60ff319	Aidil Ninsar	aidil.ninsar@kalla.co.id	085299299954	$2a$10$AjwO7dv3E8nNwPVvERZ0LuZQDt7su0Sb5brAYzmGMPGanO/mRAUfW		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.957541+07	\N	\N	Kalla Toyota Soppeng	SMGR	MAIN	\N
5312f354-a8c7-4e21-ab2a-c0e9cb05e9f6	Muh. Fauzan	muh.fauzan.sabran@kalla.co.id	081355094374	$2a$10$P1WHWs6T9Lwuaxh4CNTfju2UxpTuLrJUV918mUqec6XAzZHLeOfeG		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.957628+07	\N	\N	Kalla Toyota Sengkang	SMGR	MAIN	\N
a0ceb6ba-44ba-4e5e-b811-572573d7500d	Jaenal	jaenal.maulana@kalla.co.id	085341167960	$2a$10$SNIdYZgw2jeMaShINEmcf.4is9geo58uw0C0e.qAVU/05aOK45MfW		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.957735+07	\N	\N	Kalla Toyota Palopo	SMGR	MAIN	\N
508e18e5-7a6b-485e-a634-b8e1aefb1826	Riskyanto	riskyanto.amiruddin@kalla.co.id	082394793801	$2a$10$TvWQxxqg2.tvO9yYAc7/9.2bUI4sIOEWAt/RMdefZJK4Oshe0CF/C		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.957824+07	\N	\N	Kalla Toyota Tanatoraja	SMGR	MAIN	\N
0df5a33b-6b62-41e3-99c6-b56b680d1c1e	Muh. Irfan	muh.irfan.baharuddin@kalla.co.id	085241657088	$2a$10$sxEgIyI3nmuK4BvSTGLcAe61wJZSujnUr1rIxPpUbzvXeQQXnkB.y		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.957912+07	\N	\N	Kalla Toyota Gowa	SMGR	MAIN	\N
9b894c71-b2ef-4d54-b726-c790166aa5de	Abubakar	abubakar.hafid@kalla.co.id	082310002501	$2a$10$iN1HxxFtP3d4Ce9/zinnL.HkMUtqwnhxiFJO7A7Mjk8NmjLhAgELe		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.957999+07	\N	\N	Kalla Toyota Sidrap	SMGR	MAIN	\N
ede7b8d7-6676-4118-863a-009117cad2f5	Hendra	hendra.baharuddin@kalla.co.id	081355633827	$2a$10$PDYJsUm34ncnXGI0aXLvzeXyfH/EQpL9.mwsck96a0Ruf2L3sC5VK		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.958084+07	\N	\N	Kalla Toyota Juanda	SMGR	MAIN	\N
5994f45b-8739-4cdf-a9e8-5c44156add97	Malindo Katbar	malindo.katbar@kalla.co.id	08114508707	$2a$10$YwpzU1kcWEa7dNwtjGDFf.PgBj5eeP8AUlk4Ln6/QucbeB1QU3ieu		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.958171+07	\N	\N	Kalla Toyota Martadinata	SMGR	MAIN	\N
54e90143-9044-4c20-b1c5-34394dfd504d	Jefrianto Ariangga	jefrianto.ariangga@kalla.co.id	081242001552	$2a$10$6jd78XWZzkwnPEiNAzSpe.EobwNKv7ZuGnMEdREWvylDJ/0VRq2aW		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.958258+07	\N	\N	Kalla Toyota Poso	SMGR	MAIN	\N
102bce0f-3fdb-4cf2-b2f3-787dd92cc8f0	Fadli Nurdin	fadli.nurdin@kalla.co.id	085756935837	$2a$10$6o2/TSKrfHdNLuiqEvL1AOcenapKxflBWGn79s5kWOwn/NX8ORTxO		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.958347+07	\N	\N	Kalla Toyota Polmas	SMGR	MAIN	\N
a8163a77-c5b9-4265-9028-15fa0ebd3f90	Firman	firman.dangkang@kalla.co.id	085399402778	$2a$10$JT525lS8.5KNQgKrdKnySuvfLOX5Zo/efTR7NR0biVQ2GpSegawFm		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.958444+07	\N	\N	Kalla Toyota Mamuju	SMGR	MAIN	\N
656f267d-6aa2-46a4-988d-35728839820f	Zulkifli Luthfi	zulkifli.luthfi@kalla.co.id	085395497929	$2a$10$Oazzq9NCvYcB69B7sYvT8ey7N0wBbODuZMYcC55ulEEs1tBQRWsgq		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.958559+07	\N	\N	Kalla Toyota Kendari	SMGR	MAIN	\N
13d6ef00-bc28-4a31-8d79-2f960942bf86	Sudirman	sudirman.soltan@kalla.co.id	081342295643	$2a$10$4a5QLWXMNnZrqW0Kmjm4k.mGgbelVkjsPK1pBOA3v5fb1Dm1gsa7G		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.958715+07	\N	\N	Kalla Toyota Kolaka	SMGR	MAIN	\N
f0a340ac-93be-4aa3-a3ea-f46639ec62e3	Fachmi Muis	fachmi.muis@kalla.co.id	085242671811	$2a$10$PuVi6K06BYHC2NfNRijMj.2XWIO83KA6gpn66vBp5y7Lgi/mA1e22		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.966589+07	\N	\N	Kalla Toyota Alauddin	SMBP	MAIN	\N
b4bf6902-7f2d-4028-9e27-1b7e9fafac0c	Muh. Hasdar M	muh.hasdar@kalla.co.id	085237240004	$2a$10$bn.cDgiX2Dr.rZQNVzICtOph6bAl.Lqzj77Zf1.qF22dyfLHdJ6SO		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.966838+07	\N	\N	Kalla Toyota Pare-pare	SMBP	MAIN	\N
cac70314-03bb-4a0c-8aa7-5bbac09054b3	Andi Kasming Wadeng	andi.kasming.wadeng@kalla.co.id	082394166939	$2a$10$UCcZ5kobtEOe2jSVVYL5cu0TlqN4yQANfS4eupukK3Vmb18O.PkdG		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.967176+07	\N	\N	Kalla Toyota Martadinata	SMBP	MAIN	\N
c2c02a88-6ba2-4658-a95e-7c7adfa789e6	Marga Adi Widodo	marga.adi.widodo@kalla.co.id	081342030732	$2a$10$uZKuFMd7ao.xsmMuy6/qX.54BomY5E1Xbhj9QGR890MRc/VKuyr/.		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.967326+07	\N	\N	Kalla Toyota Kendari	SMBP	MAIN	\N
6594a630-243f-45ce-9168-62c130716c2e	Irwan	irwan.najamuddin@kalla.co.id	085255499982	$2a$10$Jorc2tOOOkuVvgnAU0gtnOJ8z0SuAVfqNAB/yDEzRnAE4N49W2jDi		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:06.967491+07	\N	\N	Kalla Toyota Kolaka	SMBP	MAIN	\N
77cfb179-e45c-4eff-8f9b-96331b6c81c6	Fatimah Kalla	imakalla@kalla.co.id	0811442535	$2a$10$vGNlH/OOphWYh7Ax7CJy2ee/frU0RH5/ULMPbwWLXs/BllBzQVXOa		\N	\N	VIP	Ms.	KALLA TOYOTA	2024-12-21 17:12:06.967615+07	\N	\N		Founder	MAIN	\N
f581a638-aeaf-4ac6-90d4-6636b94142ff	Hariyanto Iskandar	hariyantoiskandar@yahoo.com	08113038668	$2a$10$wTfJKxV9W6MfDPnLqbRND./ZoRYXl/3bwSY4R..vIjUDvcHrQhBZC		\N	\N	VIP	Mr.	KARTIKA SARI	2024-12-21 17:12:06.967734+07	\N	\N		Director	MAIN	\N
5d317cbf-9d7f-4cc0-bf20-05283d05ffc8	No Name 7			$2a$10$uqBW2p5HEma8hg8DOwXmPuMER0LuuUAcFm984tVvj3CBa2qbfc5uq		\N	\N	Regular	Mr.	KARTIKA SARI	2024-12-21 17:12:06.967847+07	\N	\N	IMM Toyota Mojokerto	BM	MAIN	\N
922b0f8e-c342-4174-8999-e89159d06951	No Name 8			$2a$10$fhjan1NsQ8VVgjpvwOmWd.GGYYiDckrBfi3dWDtfv3BclKCnDoZDS		\N	\N	Regular	Mr.	KARTIKA SARI	2024-12-21 17:12:06.967947+07	\N	\N	Kartika Sari Motor	BM	MAIN	\N
f0ea7449-a1df-4b46-8806-631d71dd0dcb	Mujiburrahman	mujiburrahman@imm-toyota.co.id	081351166991	$2a$10$AyrhHT2luHyD/O4DRmbY6.7.iFEfUYblNVMvdGg71AGIU9M7bQbQq		\N	\N	Regular	Mr.	KARTIKA SARI	2024-12-21 17:12:06.968041+07	\N	\N	IMM Toyota Mojokerto	SMGR	MAIN	\N
9b507d29-e40d-476a-886b-97d427e8ce14	Syams Ramadhan			$2a$10$Mian1NJBwISHK6NfDF4zc.Fa60TQ7L7AokvogtoZXtR98Q249r7Nq		\N	\N	Regular	Mr.	KARTIKA SARI	2024-12-21 17:12:06.968148+07	\N	\N	Kartika Sari Motor	SMGR	MAIN	\N
ced39891-4850-4b44-907c-eb53795e4ca7	Koesnadi	koesnadi@krida-toyota.co.id	0811391250	$2a$10$wbewLqSXHGrAl.t1r2D11.K/gRIiVg2/XrRJgWaujbdXJ/RJYq4ce		\N	\N	VIP	Mr.	KRIDA TOYOTA	2024-12-21 17:12:06.968278+07	\N	\N		Director	MAIN	\N
02e5137c-dc05-458d-9681-5b97a0ec6948	Benny Hendra			$2a$10$t4rhdEeP7MMyNtbJxuTDPOhXDx7LXB91Q9SdDCbkKloxMQ81qdpF6		\N	\N	Regular	Mr.	KRIDA TOYOTA	2024-12-21 17:12:06.968361+07	\N	\N	Krida Toyota	BM	MAIN	\N
9c4be4c2-fc3e-476c-8205-ff09702940bc	I Wayan Sudarsana		081807802199	$2a$10$Wit9qIbZrSYG0Y4HCbJEKur0OU587KuulRZ3ZMOtfPykhp1mP.VSm		\N	\N	Regular	Mr.	KRIDA TOYOTA	2024-12-21 17:12:06.96854+07	\N	\N	Krida Toyota	SMGR	MAIN	\N
2db598a5-28a1-402e-a94f-f6262154f54e	I Made Dwi Parama Putra, Se.	adekparama@krida-toyota.co.id	08174700006	$2a$10$i.4PIIl6bUPdvMZoCRPoUOPyPeixqkXkkeUf/8PMGcBegxOKigk1e		\N	\N	Regular	Mr.	KRIDA TOYOTA	2024-12-21 17:12:06.968724+07	\N	\N	Krida Toyota	SMBP	MAIN	\N
a44ff437-7aae-4202-b401-5c69747628b2	Liek Mulyanto	liekmulyanto@gmail.com	0818320696	$2a$10$xJcsYitvJ4G3cRaxCwarbOhwzmjOXvA6F.gYQCmyFzXlSCZfcFcGS		\N	\N	VIP	Mr.	LIEK MOTOR	2024-12-21 17:12:06.968828+07	\N	\N		President Director	MAIN	\N
18f05df7-ae98-4ecd-985a-6543b91f77fe	Chusnan	chusnan07@gmail.com	0818339527	$2a$10$l7ITxE6d5rEVA4HnwyBEt.HLuiumX/PWWtIf8y5mBsZqzXwLP05/K		\N	\N	Regular	Mr.	LIEK MOTOR	2024-12-21 17:12:06.968915+07	\N	\N		Operation Manager	MAIN	\N
1e8983e4-a332-4902-96e5-b25d3c29eef0	Sinta Retnosari	sintatoyota91@gmail.com	082144456611	$2a$10$wc5b4eX9MehHCc4uXXZ1auJ1fT2sIpaQWcotB2XX0w6TPzMyZE3cG		\N	\N	Regular	Ms.	LIEK MOTOR	2024-12-21 17:12:06.969007+07	\N	\N	Liek Motor Walikota	BM	MAIN	\N
716e5ff5-63a1-4791-b8e3-c3aff20f8a81	Suliatin	didien.azzaro@gmail.com	085100181161	$2a$10$/j.TSkvhJXkV6yTSPUsdX.ymXBlAoI25ap/iR.VqzaRFOFwORqYbq		\N	\N	Regular	Mr.	LIEK MOTOR	2024-12-21 17:12:06.969093+07	\N	\N	Liek Motor Indrapura	BM	MAIN	\N
59f436b5-4fde-4f00-933c-a86be0edf80e	Sentot	sentot.idr@gmail.com	087852361371	$2a$10$tJWRsAkmzGZma1YNJkoTUuYHrL2tvyJbrD19KOy3ZYPmw6PC1R0ae		\N	\N	Regular	Mr.	LIEK MOTOR	2024-12-21 17:12:06.969181+07	\N	\N	Liek Motor Indrapura	SMGR	MAIN	\N
ec505b60-921c-4ada-8a7c-aea107772911	Nurdiyanto			$2a$10$c.Jg1EcHsF39yEKQLduyceON/qtgfjNuaE.zByUftdEXBZZUVaJ4y		\N	\N	Regular	Mr.	LIEK MOTOR	2024-12-21 17:12:06.969262+07	\N	\N	Liek Motor Dupak BP	SMBP	MAIN	\N
5be158e2-7007-4238-8f34-1176f47d4038	Sadikin Kurniawan	sadikin@merdekamotor.com	08122039101	$2a$10$WR3VLQAzSUfHb18nLcEssutqCJq7AtmCGieR26ieTcf6nIoBMdIMW		\N	\N	VIP	Mr.	MERDEKA MOTOR	2024-12-21 17:12:06.96934+07	\N	\N		Director	MAIN	\N
73fcf63d-f47a-44e5-a8be-e827c735999d	Sana Edi Mulyono		082136841108	$2a$10$cL2KM90UpXdgbTf4fo64x.spzUCQBCYWdC/lTxs2pkgjW/o7mB9bW		\N	\N	Regular	Mr.	MERDEKA MOTOR	2024-12-21 17:12:06.969421+07	\N	\N	Merdeka Motor Soreang	BM	MAIN	\N
cee58102-21a2-4238-8937-0537d3909b18	Agus Salim	agus@merdekamotor.com	082125803459	$2a$10$ZFb6TgF77DjaLADE8sri2.CdJeGQqHGg89LUVyYL6pW52uMDeX6pa		\N	\N	Regular	Mr.	MERDEKA MOTOR	2024-12-21 17:12:06.969501+07	\N	\N	Merdeka Motor Soreang	SMGR	MAIN	\N
28d74da1-c011-48c4-9789-653d98f1f1aa	Shikato Takeuchi			$2a$10$vDd42iOwBlyUZ2TlTnxOwepB51vd03Gauxda4mjYWwJH5ahqCLk.u		\N	\N	VIP	Mr.	MSIG	2024-12-21 17:12:06.969578+07	\N	\N		President Director	MAIN	\N
c2751357-f391-4441-acd1-da0f075cd29e	Kardika Risdyanto			$2a$10$POEB6QDKPa9qakkK5BaGAecgpEDbYzbwOjF84/UrTkypP44qylgsm		\N	\N	Regular	Mr.	MSIG	2024-12-21 17:12:06.969663+07	\N	\N		Leasing & Dealer Head	MAIN	\N
74b49cc1-6718-4abb-a3fd-dab585a29f75	Benny Redjo Setyono	benny.rs@nasmoco.co.id	08121069888	$2a$10$OCR8VtLsQhNMN9BtqlljH.W1gP66oC5nPBe8Pxs52z2hvnGEenA/2		\N	\N	VIP	Mr.	NASMOCO	2024-12-21 17:12:06.969743+07	\N	\N		President Director	MAIN	\N
70550522-4f07-4a45-9688-bfccfdba79a9	Hartono Dinata	hartonodinata.hd@gmail.com	08122965566	$2a$10$pVmxSJAyB5uxmLOOStOem.P23Pj2uxy7lPJqxvd8QX0nqMzloZFiC		\N	\N	VIP	Mr.	NASMOCO	2024-12-21 17:12:06.969824+07	\N	\N		Marketing Director	MAIN	\N
5d313b14-3bbb-43f7-ab95-5d45d187e814	Idwan Wiatmojo	idwan.wiatmojo@nasmoco.co.id	081904475151	$2a$10$PsYLE1o9J7nuVQR/YPFez.Eqf6hr64CmbNWOJiGOz3w3ztaYGxaIq		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.969915+07	\N	\N		Regional Business DH	MAIN	\N
a0e0e0e3-2c6a-4b35-9aaa-d578d7eab7c2	Herybertus Budi Siswanto	herybertus@nasmoco.co.id	08122815017	$2a$10$0QMXm32kdCXs/1QWxPaFjuKvjLCE3CP9d9x6BZ0yDtJ7eoHBczEPe		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.970001+07	\N	\N		Marketing DH	MAIN	\N
0dbc6952-cc9e-4484-bc14-3b929584a329	Setiadji Darmosoemarto			$2a$10$WX9VQVly1qR6md5tvqVQjuj5OzXLGDkuTq6tICVaPduBQfM4MnQ/m		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.970086+07	\N	\N		Human Capital DH	MAIN	\N
7fc1f541-4a62-418d-8dfb-866fe8a75cc7	Hary Daniel	NA	NA	$2a$10$KwzighOTaQRMx6nfoZlnWexHD8.Nr1Yc/AcdG.tJgVFRRhsVA/t02	\N	\N	f8270169-db35-42ef-9f6e-18f02ceba924	\N	\N	\N	2024-12-21 17:12:07.592605+07	\N	\N	\N	\N	SPOUSE	\N
13f7a6bd-b85a-40ea-b38b-cf1c55f6aea9	A. Dian Hartanto	alluisius@gmail.com	081227514134	$2a$10$kL0cCPUmbiTJNgSzl2J1Vu5RrfRNkEilmcHL3BNSd8WmRw3hW1N9G		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.970172+07	\N	\N		Vehicle Sales DpH	MAIN	\N
ca0b6d8f-b7fb-4e0f-ba2a-1c327a5b1863	Meidy Pieter R. Sumual	pieter8@yahoo.com	08552778888	$2a$10$qXx24ny2xAxRRbqxJxSzzepup.tskOkbjI1bIOG6Zhdw0gE6FQT2K		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.970249+07	\N	\N		Regional Business Support DpH	MAIN	\N
72ba813e-9fe2-428c-96d4-d3422cccda23	Deni Sofiyanto	deni_sofiyanto@yahoo.co.id	081325334337	$2a$10$8BH6Y7vDDinZLWIAA2qZ0eyHKrasd2aKQvu5BOR9SESPEsOfYOwY.		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.97033+07	\N	\N		After Sales DpH	MAIN	\N
e2ea279f-4a1c-4020-922b-db579a92461a	Dinda Riski Permana	riski_dinper@yahoo.com	085640688444	$2a$10$1d/2Xl5pvibQ/Iq.MWu3OuJnEmp2rKvqV850xjGVigiI7jzXrMPFe		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.97041+07	\N	\N		Marketing Planning & CR DpH	MAIN	\N
5ffb5277-88e1-4ede-b1d4-3a15e463d419	Budhi Pramono	budhipramono@nasmoco.co.id	08156508554	$2a$10$sFfBdMjFmlEblOTWZXU7CeySuxV7MOC/6eUc8V0NQzMvooE9HYC86		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.97049+07	\N	\N		Learning & Kaizen DpH	MAIN	\N
a57b64c7-d98f-4f9c-aed9-d279f1134a0c	Djendro Mardjiono	djendro_mse@yahoo.co.id	0816684908	$2a$10$UpuHDNZnHYj2NF7tr7970eJMCvq2eDmDqti7SmsmJqfjbdaYuCPmO		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.970572+07	\N	\N		Fleet Management & GSO DpH	MAIN	\N
9da499a3-0bc5-4836-8bb7-0dc22211a8eb	Taufik Raharjo			$2a$10$iF8uqkeNPu.Zg9nCaxCex.I9JJtkU7gifzPl53YARKkDUhBRkg9I6		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.97065+07	\N	\N		Used Car	MAIN	\N
993f90a1-34ae-462b-b479-912cbb9f8555	Guntur Setyo Utomo ,St	guntur@nasmoco.co.id	081325292288	$2a$10$rrksplxHH.4EzqzGCTtrhesmpO4FBYFXd3w7ju7GmfGf9IIOwBHYq		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.970737+07	\N	\N	Nasmoco Wonosobo	BM	MAIN	\N
1370d11e-993c-47ce-b71f-c41c4eb975e8	Ign. Wisnu Ananta Praja	wisnumobile79@gmail.com	08122527979	$2a$10$0LI1c/1kZKGKpTxVxXdYD.EDTV5WPYUbgX3KemLDNwm1yqZLryJ66		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.97084+07	\N	\N	Nasmoco Kaligawe	BM	MAIN	\N
5f29dc13-ecf5-4cae-8c44-9b5494fcf795	Ferdian Hendrawan	ferdian.hendrawan@nasmoco.co.id	081328784339	$2a$10$/EtjR3FmRHg4llF58zgjue7TWzvTtM84AqWCs/Z3sv8jhkSq0bZaO		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.970922+07	\N	\N	Nasmoco Pemuda	BM	MAIN	\N
368d1b0a-4fbc-4862-97a0-efba06a0d1eb	Sujaka	ad474ka@yahoo.com	08122978098	$2a$10$QxBcnRSz2OTTM218K3/hnO0Z/LbvEbc9jEcWm6aBRdwtsZdqyDNTO		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.971001+07	\N	\N	Nasmoco Majapahit	BM	MAIN	\N
1dfbcd48-9859-4dc4-b70b-d78ed2047fa3	R.Fx. Rachmat Dwi Asnanto	fx_rahmat@yahoo.com	081326244420	$2a$10$205MNiBb0gbud8jfOUzV7O9UZQglB7oJOJmdDZO0OdTHGz9aOZoxu		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.971083+07	\N	\N	Nasmoco Gombel	BM	MAIN	\N
eb4a1c09-f794-40d7-800b-eba23ac24564	Rasmin	rasminaja81@gmail.com	087832357141	$2a$10$TqstOS9rf1d03LdVCIsrLuhzsMEX3dgCMizu8i1e79UEUBsZjlp1.		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.971162+07	\N	\N	Nasmoco Salatiga	BM	MAIN	\N
7613f99e-3814-44f2-b193-f2c741fb985c	Muhammad Rais Satar Se	mrais_s@yahoo.com	08164241441	$2a$10$k1yf63VY0KdinGye0bVYx.7faAwhY3LlboF4HrWmMlqn04oILdv0a		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.971239+07	\N	\N	Nasmoco Slamet Riyadi	BM	MAIN	\N
3aeec095-6998-4628-ae83-974e012cfbe1	Hariyanto	hariyantonasmocotgl@gmail.com	081325329888	$2a$10$g3y9CqI77SII/fksRWLz0.aGr5Zx.aRbWfSTwcPaPn33CWyOqrM6G		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.973177+07	\N	\N	Nasmoco Ring Road	BM	MAIN	\N
708548a8-914d-428d-9857-44c5f18fe443	Budi Riyanto, Se	b.riyanto_pwt@yahoo.co.id	081325798899	$2a$10$SvX/KwJzt7jT5fhWanaOuu9oS.n/kx8Qw0Wk/KtoXgLss1V1mfNJS		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.973311+07	\N	\N	Nasmoco Solo Baru	BM	MAIN	\N
938ae0ca-4e27-46b4-9fc2-e3b70cce1967	Subekti Jamaludin	jamal@nasmoco.co.id	081313171755	$2a$10$jO70FDHjnP9OxokD.R5r0ejXPjjeTBn1iXaaVAz7UIzU7wJd7XmpO		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.973416+07	\N	\N	Nasmoco Karangjati	BM	MAIN	\N
c6adc232-6c58-48b7-a09b-de99e0fa4db3	Buyung Ama Unky Raharjo	b.a.unky.r@gmail.com	0811266341	$2a$10$P7Du03CuBCiEeR/ZfQGVZOSrdXktEORdsbYUuXXrjREz0XdJ9gf3m		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.973505+07	\N	\N	Nasmoco Purwokerto	BM	MAIN	\N
7385bb15-199b-4c72-b229-055dd5cdd24a	Agus Riyadi		081393700277	$2a$10$KZ1w1hFdbRKprSsLZKEsk.D7aF2KEeMg01xJBRei1zcUolRmcQ8Mu		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.973591+07	\N	\N	Nasmoco Tegal	BM	MAIN	\N
b042d97f-4bce-4778-a1b6-645f3efc6e5b	Edi Pramono	eddypramono@ymail.com	081227567888	$2a$10$kukdMcd0kdMBAdUjEKyixuE9WEq5i4GmC2dOYPPuWQi/u54Szujoy		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.973686+07	\N	\N	Nasmoco Magelang	BM	MAIN	\N
4303c635-46d4-44e7-a047-b905429c64e6	Hendra Tjandrawan	hendra.tjandrawan@nasmoco.co.id	08122755522	$2a$10$0qFJHGvfrLG9NEMM7DLE6.sXgsq6/YlNNG/sU8Vz5H.SOTi1p6emK		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.973782+07	\N	\N	Nasmoco Pekalongan	BM	MAIN	\N
5796387d-e24f-4af8-81c3-3a141a768a78	Pamungkas Agung Suryono	toyopams@gmail.com	081390255665	$2a$10$uJOyVhQd1kb8sZPpIkOaYehJVlbcygNhMNSfFGV8ERCblFfC3RijW		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.973872+07	\N	\N	Nasmoco Siliwangi	BM	MAIN	\N
068c9e8e-9f2b-46c7-8b70-e517fb74f2f5	Tan Haryanto Wibowo	romoharyanto@yahoo.com	08122866015	$2a$10$d2mhn/cYRkHWTf2Yu0PvZOLp2r67d3S9LvMh/0wAWo/1XTcjzjqBa		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.973963+07	\N	\N	Nasmoco Pati	BM	MAIN	\N
7b5a3061-1ca8-48ef-8ab1-2435592e68b1	Heru Dwijo Prismiawan	kapulogo_joe@yahoo.co.id	0818465747	$2a$10$gAi7Lc9VW4BkdWn5z84.necR6rgZYDzfGlDUY51lbCdcQTJHif4Nm		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.974045+07	\N	\N	Nasmoco Klaten	BM	MAIN	\N
04305e38-842b-4d50-b96d-e154e43f7d7e	Dedy Agung Putra Jaya	dedy.agung@nasmoco.co.id	081226464658	$2a$10$FNb1j9WoAcFgmqmd.EPo6OOpGuh4DowdRfosHnvZ1DLAW/XvUZ9RK		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.974157+07	\N	\N	Nasmoco Demak	BM	MAIN	\N
45c85e06-8543-4fba-b795-b905183456d8	M. Afi Prabowo	afi.prabowo@nasmoco.co.id	082225253617	$2a$10$bguUce.BokZVWV9bRgVY5uO.tBF.3bcVamVkCAhO/v5O3yZM6Jd5m		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.974241+07	\N	\N	Nasmoco Mlati	BM	MAIN	\N
2288dd05-7ac7-4978-bb12-83b534319ed5	H Sigit Priyambodo	sigit_68@yahoo.com	0811282506	$2a$10$su1WeLwvZHTUVR1e0ZZ/kOA9T3eR4NMiIsDv6gmS2c/N0cSxDbJT.		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.97433+07	\N	\N	Nasmoco Janti	BM	MAIN	\N
b1e06803-29ca-4212-8b48-6124df1ab5fe	Wiyono	wiyono_spv@yahoo.co.id	087838486545	$2a$10$4HdmkRhxX.dipjby9Qry8O6SEM0jUOoAvFJ.VfSrIzjMMd1QNEUyi		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.974414+07	\N	\N	Nasmoco Bantul	BM	MAIN	\N
e8c3b29b-0cc7-4f2f-937d-fa8fa0cd54ad	Suyadi	sy_adhi@yahoo.co.id	08112818272	$2a$10$3pRqg.p.pIE.oz190IZnx.fTLvHapFvvnQRFoeonmGVw91KczzeE6		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.974504+07	\N	\N	Nasmoco Cilacap	BM	MAIN	\N
2c087dba-457e-4121-9196-2330328e6b23	Wahyu Prasetya	wahyu.prasetya@hotmail.com	08157672463	$2a$10$oP02FtNhcS.ksl7wMv5TOetOCVgmJVDMRPA7j/Cypkm7cdlRZEfES		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.974602+07	\N	\N	Nasmoco Wonosobo	SMGR	MAIN	\N
cd0e5903-6a43-4887-8a2e-42d20b5ca7f6	Mohammad Syafruddin Ma Ruf	syaf46ruddin@yahoo.co.id	081997729000	$2a$10$YIe7ZR4I6aleXXXt41CtbutWpnHxDA8rkkzcsximUVvZH8eSc5Jki		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.974687+07	\N	\N	Nasmoco Kaligawe	SMGR	MAIN	\N
76909d90-287f-4990-b22f-57651432b853	Arif Kurniawan	arif.kurniawan46@ymail.com	087832361074	$2a$10$nKe10xFcHgeSb/nnbffC3.BBR1ZomAbZ6q9vFHURThaD2hCY9e3yi		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.974794+07	\N	\N	Nasmoco Pemuda	SMGR	MAIN	\N
680c3593-3012-44e9-8a2e-e104ac1a9761	Eko Sudaryanto	ekosudar@yahoo.co.id	087832361067	$2a$10$pEWst3GLQHPRXtYmRbyrweE69BADVJKKhMgTNzQ6bBREYD37dK3yy		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.974887+07	\N	\N	Nasmoco Majapahit	SMGR	MAIN	\N
fcbe4a73-4a70-48b0-b083-80a55c25344d	Ardi Rimbawan	ardi.rimbawan@gmail.com	085643176282	$2a$10$zU0ORH0lqtAzl5vZbgpsn.r47VWr7ZRHYAmMGPr.TuX6/DqYLUqqW		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.974966+07	\N	\N	Nasmoco Gombel	SMGR	MAIN	\N
d4316404-4cab-46f9-b1f5-9ae2042b3d1e	Benny Martha Dinata	bangbni@yahoo.com	08156524648	$2a$10$12doH0lI6/IYCQ74U5tDRebQ0.aq8BxpWwBpFZxrakcRW9jsNKp7e		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.97506+07	\N	\N	Nasmoco Klaten	SMGR	MAIN	\N
a6b3c88a-4ae2-4218-9138-b353972e6b0c	Ardian Budiono	ardian@nasmoco.co.id	08156924086	$2a$10$IsrbDIgF69KYHxeeOW.aF.QRkolNAp2hoyUzNWIOThwoU58ZmvNwS		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.975152+07	\N	\N	Nasmoco Slamet Riyadi	SMGR	MAIN	\N
e3532bc4-60f6-4216-adb4-f373bdc7c77e	Erwin Prasetyadi	erwinmgl@yahoo.com	08122623308	$2a$10$7.uY4PMJAbPEF4ljDEUWqeLRHyD0ZMb4i148W3LpH9nGPHOQYHLe2		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.975264+07	\N	\N	Nasmoco Solo Baru	SMGR	MAIN	\N
ed21e111-3574-4049-93ce-0de115f8bef7	Edy Haryanto	edy.haryanto@nasmoco.co.id	085642484809	$2a$10$BThovhX8lGiZN6gPy/g8zOmHzzJMvwsW6MR0uczRGczXUTt.e.nuO		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.975357+07	\N	\N	Nasmoco Siliwangi	SMGR	MAIN	\N
f32d944a-4de5-4843-9b1a-8ab2169d432e	Febian Arief Yudianto Wibowo	febian_arief@yahoo.com	081328934342	$2a$10$YZQGmndsbTcQ19dNmt87F..VXLeQJ5WXXd3BH4dM/rPiWiv2pJsoC		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.975477+07	\N	\N	Nasmoco Purwokerto	SMGR	MAIN	\N
ee19f59f-fd80-4b4e-b53d-a8e03628c7a1	Saifuddiin Azis Qurthubiy	saifuddin_azis@yahoo.com	085229283040	$2a$10$JmhKoZk.R94jZJB/af8NZ.FAVzXt6yeH.04JMCb2OruHkkIPZseSy		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.975585+07	\N	\N	Nasmoco Cilacap	SMGR	MAIN	\N
834fb5db-d0e3-4e5b-b821-ebf2c11d4a7e	Aris Yusuf Setyawan	aries_yoesoef@yahoo.com	081807728331	$2a$10$aPvcCbcmpNuCepS1HWUvouxntj6yY9QD9kZKav6Rz2o0.WVrvtTm.		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.97567+07	\N	\N	Nasmoco Magelang	SMGR	MAIN	\N
65d0fc99-e014-434a-9fc0-292ce2ca679b	Subhan Firdaus	firdaus17.fd66@gmail.com	081901395204	$2a$10$AApNmsQ8UBjaQDBraaOituZgTzaxuhEoHlsp9IjPvPEahWkjGdMPC		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.975824+07	\N	\N	Nasmoco Pekalongan	SMGR	MAIN	\N
4d5d24d1-973d-4686-af21-a8ee07ab9a57	Budi Berlianto	budi_berlianto@hotmail.co.id	08122804793	$2a$10$HTAEbSPF804GEi8m88dvMOYT7Tpf53u9BmIqTwTYW.Kvnx5iYtDwK		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.975951+07	\N	\N	Nasmoco Tegal	SMGR	MAIN	\N
38c8e67b-682b-4209-945a-56839ee66497	Bitok Kasdik Kiarto	bitok.mech@gmail.com	081225500447	$2a$10$aycg9DJ/OojHvxiXB0WF.u0hZgZhkgeHgLB.eweqBVgNMUIuY.cd.		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.97607+07	\N	\N	Nasmoco Pati	SMGR	MAIN	\N
3d0748fb-7b62-4c6a-b130-ac7226a54fd7	Azwar Kurniawan	azwar.kurniawan@gmail.com	081328856882	$2a$10$mGzqYi8SWiu6yq3GIm.0Nupx4.wy7paQzZQf620jpuJA9VjXXyrVO		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.976206+07	\N	\N	Nasmoco Ring Road	SMGR	MAIN	\N
e245c6b7-b606-402f-9209-83c930e67086	Bayu Prasetya	bayuprasetya1510@gmail.com	085640504046	$2a$10$hdrF.02uafeqWFY2.UlxJurePE6ETL4eimZHynBmAf26oGYDgaFnC		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.976318+07	\N	\N	Nasmoco Demak	SMGR	MAIN	\N
090a0b7d-2503-407c-88f6-e4adbefe16ea	Arif Suwandi	arif.suwandi@gmail.com	087832357164	$2a$10$/dl8mcnfkNvxtv9887NsZev/Fr6X410yuWlOkqSs5/q0r/5JlVruu		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.976473+07	\N	\N	Nasmoco Mlati	SMGR	MAIN	\N
0c157a34-6db9-44cc-b508-b4eb407c5ffc	Bambang Sri Haryanto	bambangnrm@gmail.com	08157617111	$2a$10$0HFxH0.lie3RkwYJxu6ulOw3RCfuL6Bcwvi54yWLIWSNu6zUoHfUu		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.976577+07	\N	\N	Nasmoco Janti	SMGR	MAIN	\N
6015153b-83a5-4a5b-a091-423e7b1dfd8c	Nyoman Candradana	nyoman_cdr@yahoo.com	08164888755	$2a$10$HmGGTfkns/5xFpX2Lxgh0OW.Jo6Wqun6OAR6rD8woaokWRXQCnLYS		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.976659+07	\N	\N	Nasmoco Bantul	SMGR	MAIN	\N
e084d35d-5fee-4319-afdf-3314612e1fb2	Heri Setiyawan			$2a$10$S4t1QLRwxUZNYTWtyXRIQe851iFurHSObKMQAfzdtcSC5tvAxwVMy		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.976738+07	\N	\N	Nasmoco Purbalingga	SMGR	MAIN	\N
20359702-f033-45a2-87fe-8bae10587d42	Christiawan Hardi Prasetyo			$2a$10$vn7ASLnqA1I6Etz5Vg1cXuSeyywi/XlhBRbl/ot5axcRzcR/ePlTC		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.976872+07	\N	\N	Nasmoco Salatiga	SMGR	MAIN	\N
a251cb08-dcff-48f1-aee1-8492d39cf2b8	Suwignyo	suwignyojonathan@gmail.com	081327231072	$2a$10$SXcTVLR2veMBzPxKUxhHzet09UqhtJIC0iOS0UnVpvnjGoA/zrTWW		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.977001+07	\N	\N	Nasmoco Kaligawe	SMBP	MAIN	\N
b64e5503-d8d9-49fc-8d2d-a9dbfc4785f7	Rizal Pribadi	pribadi.rizal@nasmoco.co.id	081326151693	$2a$10$GKYM7V8SM/YxxWKPEsyCru/yumSM2FF.WfL37yFZfw9sOOxjJ5lO2		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:06.977127+07	\N	\N	Nasmoco Brebes	SMBP	MAIN	\N
1791a1f1-ffed-4004-97ed-e76b86e508c5	Pribadi Dian N.	anungpribadi@nasmoco.co.id	0811288118	$2a$10$jm59Vv/m376gD0u7.tmQwesnS014G9fHaA6LP.lVfW9IDDCRMps7W		\N	\N	VIP	Mr.	NASMOCO	2024-12-21 17:12:06.977259+07	\N	\N		Owner	MAIN	\N
e9ce25d4-6f9f-4aff-bac9-97ab6a94d91e	Michael Darwis	michaeldarwis@gmail.com	0816807324	$2a$10$izyFXsFf7liFO8EFBgSDU.KaV1UcKQavvQXXFGq7qAFvZaZyPvwAS		\N	\N	VIP	Mr.	PERINTIS PERKASA	2024-12-21 17:12:06.977388+07	\N	\N		President Director	MAIN	\N
1608c7c6-39f1-4285-818a-cbb0525a58cf	Alyssa Maharani	alyssamaharani@gmail.com	081314181877	$2a$10$UtijIrquv3kP246JOu7jJeik9XdEI4plYx1S.Wv3QidiVRRJGWXJC		\N	\N	VIP	Ms.	PERINTIS PERKASA	2024-12-21 17:12:06.977507+07	\N	\N		Director	MAIN	\N
ca2daeff-cc7f-42fe-88d5-e569ea4e16e9	Surina			$2a$10$rwCLdwzr2kkpO03AoxPNmu3yPdi.L5BP8XXQ9CURqJzDwwxSo/HTi		\N	\N	VIP	Ms.	PERINTIS PERKASA	2024-12-21 17:12:06.977638+07	\N	\N		Director	MAIN	\N
ab5c7a38-0757-49f0-bbbf-55250fcbf1e7	Faisal	faisal_perintis@yahoo.co.id	08126076503	$2a$10$FTJ.l9lebC.FrQ3fZhqpUOb52oBYFuV77MIHWNYobPbZ5FnaJeMYm		\N	\N	Regular	Mr.	PERINTIS PERKASA	2024-12-21 17:12:06.977831+07	\N	\N		Operation Manager	MAIN	\N
54f9d8a5-ff3b-4b5f-a6a1-2068755bea67	Amansyah	amansyahtaslim@gmail.com	0811659350	$2a$10$2Vt95/E6TXZ2plFA3Cx6fuOTxCTwU6dUjRGncZV/YDnDniQvXH4Iy		\N	\N	Regular	Mr.	PERINTIS PERKASA	2024-12-21 17:12:06.977991+07	\N	\N		Service Operation Manager	MAIN	\N
cc59f4f6-0232-47e1-8a75-2db8f65a11d7	Heryanto Mutiha H Simanjuntak	herry.joentac@gmail.com	085262975555	$2a$10$7SnSTB/Ndvyn3fu9ju39Zue4Pglb5DZ70bselqVi/xebECaorkh3m		\N	\N	Regular	Mr.	PERINTIS PERKASA	2024-12-21 17:12:06.978328+07	\N	\N	Perintis Perkasa	BM	MAIN	\N
3b6efb60-a75d-4ec2-addd-6a55a7f47e59	Erwan Sofyandi	erwansofyandi@gmail.com	0811612551	$2a$10$xguRjm6MxOC5hL7cM9MQduRgWjEVn7yUYtWxadqda/ZsFXPcR5RNK		\N	\N	Regular	Mr.	PERINTIS PERKASA	2024-12-21 17:12:06.978503+07	\N	\N	Perintis Perkasa Gagak Hitam	BM	MAIN	\N
79985cf9-ea0b-4e6b-b168-229d68474b2b	Benny Leonardi	8ennyleonardi@gmail.com	081360345687	$2a$10$x4EHTpBBLGaut4cY4aQeTeSoeHEoczAAlLWGbK4vU3E7TXTaHhuSm		\N	\N	Regular	Mr.	PERINTIS PERKASA	2024-12-21 17:12:06.978655+07	\N	\N	Perintis Perkasa Flamboyan	BM	MAIN	\N
cb43e4f0-7ebe-4d30-8d19-7877f7eb966e	Muhammad Ridhowan	m.ridhowan@yahoo.com	081262000164	$2a$10$rk/4lsscc7E6FN6j/jPaaOwslsgAEPHJP.jZpfFTqJaJsiwsjiGPK		\N	\N	Regular	Mr.	PERINTIS PERKASA	2024-12-21 17:12:06.978807+07	\N	\N	Perintis Perkasa	SMGR	MAIN	\N
badb75c9-b03a-47ce-a446-d920c56fa9e2	Hardi	hardi.perintis@yahoo.com	08126322107	$2a$10$qLs6wh0rJbv/1zSZjSiU1.x7X6CNIQDt9YNBMhKg8ODzyvGuxbJ06		\N	\N	Regular	Mr.	PERINTIS PERKASA	2024-12-21 17:12:06.978939+07	\N	\N	Perintis Perkasa Flamboyan	SMGR	MAIN	\N
83b81d05-f8df-4f45-aad0-65ab30aba2f8	Santo Wangsa	santowangsa@gmail.com	082168680878	$2a$10$4DNcyzXexmYQqI9K1U5PFeoyuim49F7fF4l5.U/VX80CqWYNNB3iy		\N	\N	Regular	Mr.	PERINTIS PERKASA	2024-12-21 17:12:06.979124+07	\N	\N	Perintis Perkasa Flamboyan	SMBP	MAIN	\N
e8ba464e-6fb4-4cb7-91cb-e68b324fac51	Robert Adhi Wardhana	robert@plazatoyota.co.id	0816837836	$2a$10$fQI/wu9xRGJTFTyF35fg5ehXIY7kO3R/N78DlqSJqcEkIJN450Ub6		\N	\N	VIP	Mr.	PLAZA TOYOTA	2024-12-21 17:12:06.979279+07	\N	\N		President Director	MAIN	\N
8563a343-2320-45b1-8090-7dc11b0653c9	Tibin	tibin@plazatoyota.co.id	08111851000	$2a$10$8IqoRODmpPpwSD4DIcAwT.db5Mz2vQ.9zoF8H7BKGk4hNLWFtiIpW		\N	\N	VIP	Mr.	PLAZA TOYOTA	2024-12-21 17:12:06.979401+07	\N	\N		Operation Director	MAIN	\N
672c3dac-d833-48be-84ec-4eee5b84f99b	Dwi A. Irenaningtyas	dwi.irenaningtyas@plazatoyota.co.id	081314150977	$2a$10$CyKL6y1s5JhqehhJTv7B/e5fWUtYilS.5J375nrRHkKI1n6SRVr9.		\N	\N	VIP	Ms.	PLAZA TOYOTA	2024-12-21 17:12:06.979507+07	\N	\N		Corporate HRGA Director	MAIN	\N
77d671a0-4037-4267-b533-616ef69a967d	Rocky Jonathan	rocky.jonathan@tso.astra.co.id	085295073666	$2a$10$8nWHVZCknKF6vPgw/22HBe577SrPWy2r8xgwNz2tlwISBiqph7Giu		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-21 17:12:06.979679+07	\N	\N		Service Operation Manager	MAIN	\N
b204494b-f454-48fd-a0f0-96b832dc64f2	Rio Samantha	rio.samantha@plazatoyota.co.id	081280009616	$2a$10$Fcr2VfvtUiW0hWF59g99g.5pfmIs3OPCMhwlyCi8CjSNi09P26CSa		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-21 17:12:06.979907+07	\N	\N		Operation Manager	MAIN	\N
a770cf65-f9bf-4418-8493-f107d2500d6e	Yoga Pratama A.	yoga.pratama@plazatoyota.co.id	085648351287	$2a$10$YgR2pXi8dW/KEDGmWfh1m.SZhD5FiUXIQ03aJzIv9vNul8dBZanuW		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-21 17:12:06.98002+07	\N	\N		Marketing Development & CR Manager	MAIN	\N
7ada2880-1b7a-4a48-bcc6-0b8668d5251e	Thomas Aquino Adhita	thomas.aquino@plazatoyota.co.id	081234575747	$2a$10$uuXKCb5r/Zp.r2hHinJDRe227JC.fYXDdhYBoPubxPD6V5lIyhChO		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-21 17:12:06.980117+07	\N	\N		HR Development Manager	MAIN	\N
19612365-816b-41b9-a4a5-185b3ebc720c	Olivia	olivia@plazatoyota.co.id	082112235331	$2a$10$HdsbnZaNbM7XnVfxHfNrWOWNNbP.ku4wiiBvoCB98IIIsKDcLzu7W		\N	\N	Regular	Ms.	PLAZA TOYOTA	2024-12-21 17:12:06.980287+07	\N	\N	Plaza Toyota Serpong	BM	MAIN	\N
81b97055-548d-4208-90f3-d58675f26afe	Irmawati	irmawati@plazatoyota.co.id	082130300833	$2a$10$QXnePh4IacBev.jMY3npA.YXV5qMSovMXuQzYbQFz5NAq.PGLKkCi		\N	\N	Regular	Ms.	PLAZA TOYOTA	2024-12-21 17:12:06.980433+07	\N	\N	Plaza Toyota Pemuda	BM	MAIN	\N
9d560d2e-edf6-459a-a167-437b22b7da2e	Grady Surya	grady.surya@plazatoyota.co.id	081296995993	$2a$10$fNK9li3ALFy0FgaG85rndusHRg2k7l0OBwkRtl8rmiVfI1IjdaNXO		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-21 17:12:06.980723+07	\N	\N	Plaza Toyota Tendean	BM	MAIN	\N
59e80076-96df-48b4-bd32-00cc6daee658	Edward	edward@plazatoyota.co.id	082125872323	$2a$10$Lp37pYspLdnKtvPdlwMsyOe9MdcJibfZc5OuDz5bfDDhJS0f5Sn5e		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-21 17:12:06.98102+07	\N	\N	Plaza Toyota Green Garden	BM	MAIN	\N
63050aae-5c9e-4372-9ffb-20d6382bef2e	Kristin Satryo	kristin.satryo@plazatoyota.co.id	08161859255	$2a$10$38x4QMPF5gsio98195438uu4Cg0WFSqsPZLRVQV9FVksVcKRTkYM2		\N	\N	Regular	Ms.	PLAZA TOYOTA	2024-12-21 17:12:06.981155+07	\N	\N	Plaza Toyota Kyai Tapa	BM	MAIN	\N
6bd428a8-71da-4d76-9bbe-98fb39e653c6	Suprijanto	suprijanto@plazatoyota.co.id	0819703476	$2a$10$PshzKzg9c6Pelyk2IIbVl.H.VpW1ewj4TKmuoe5B0paTpDkGrCqJy		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-21 17:12:06.981281+07	\N	\N	Plaza Toyota Citeureup	BM	MAIN	\N
9c41d589-e168-4117-b408-90c1ff350281	Wiyudi	wiyudi@plazatoyota.co.id	087889099856	$2a$10$3RNOmz/WWutl7UkuQwvz6eQ85ev8HvudHXY3JhWwPEcQP9pgkm/vK		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-21 17:12:06.98144+07	\N	\N	Plaza Toyota Bandung	BM	MAIN	\N
94f37ab5-4e7b-4ce9-a723-8e100400657b	Endriat Tri Winasis	endri@plazatoyota.co.id	08170639838	$2a$10$KJs0Of4X3lenAd6fn/rZcu1bxRdHGxJxDNuXybWNUHT2ekwv9geSe		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-21 17:12:06.981601+07	\N	\N	Plaza Toyota Serpong	SMGR	MAIN	\N
dd4091e8-e6d3-40ab-bba8-a871f9c5a4c8	Supriana	supriana@plazatoyota.co.id	081290272724	$2a$10$oi7eU/X5j8f512aL1fu/z.XP0eYWfCAZgYlkbmDN848fkvqBc6WjK		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-21 17:12:06.98175+07	\N	\N	Plaza Toyota Pemuda	SMGR	MAIN	\N
743e1605-f448-439d-b8b9-fe6b0ee51d51	M Syafei	m.syafei@plazatoyota.co.id	081383441716	$2a$10$zB8145OpdNpyuT4MZ1rKmOQSVtkYjP/iR6oiVKPFHPrB/kFoDCOLe		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-21 17:12:06.98187+07	\N	\N	Plaza Toyota Tendean	SMGR	MAIN	\N
2403e51e-1e8a-4b65-9b37-3aa532d36d0a	Hasan Rachmawan Putra	hasan.rachmawan@plazatoyota.co.id	081272523410	$2a$10$xA0Y3FkkCZUxzBJ8uYhRj.acA4l1P9dWJojLaYVykNB/HNofv490m		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-21 17:12:06.982028+07	\N	\N	Plaza Toyota Kyai Tapa	SMGR	MAIN	\N
d82ff157-9e2a-44b5-9db8-9c5d27a4b6c1	Arief Fadillah	arief_fadillah@plazatoyota.co.id	081282859123	$2a$10$NxykSzqQgMM5jNNohTMoqO06j4Jh//9eqVudJsf2a6Q5W3ev7F5yS		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-21 17:12:06.982298+07	\N	\N	Plaza Toyota Green Garden	SMGR	MAIN	\N
0127cbdc-b74d-4229-9a9d-0d3982c762ce	Saiful Anwar	saiful.anwar@plazatoyota.co.id	081287044469	$2a$10$09oiNm5XpkbxgNk7AgWvROXOl6Fjzs011xT7ptfZ100JFHRxQ6uru		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-21 17:12:06.982456+07	\N	\N	Plaza Toyota Citeureup	SMGR	MAIN	\N
b058e764-c4c5-4990-9b5b-48bccbeab186	Mayzar	mayzar@plazatoyota.co.id	08129558299	$2a$10$w.5OwlzMc0dcXNLhtZ02pOhWboAor3KXah4f9wyxhuyTefRblwOju		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-21 17:12:06.982659+07	\N	\N	Plaza Toyota Bandung	SMGR	MAIN	\N
6f4acda6-a14e-411a-b546-7adf6895138a	Tjaswan	tjaswan@plazatoyota.co.id	085811354638	$2a$10$cbv33eRYDHN9hITD6rubvO0CianagmCAivsBXOyCtbUgqm2n6wbR.		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-21 17:12:06.983239+07	\N	\N	Plaza Toyota Karanggan	SMBP	MAIN	\N
c56a6e85-c112-44e0-bd77-7f421c061867	Rudyanto Hardjanto	rudyanto@plazatoyota.co.id	0816892000	$2a$10$Wv84F/B/QtRfgzdskmP0juEcOsP3Nn29EVIexLOBrzHiaO556SGea		\N	\N	VIP	Mr.	PLAZA TOYOTA	2024-12-21 17:12:06.983371+07	\N	\N		President Commisioner	MAIN	\N
0fcb37e5-f70a-4042-95ed-dac3c4a748cb	Lay Eddy Susanto	lay.eddy@yahoo.com	0811866088	$2a$10$3rntVc4UtSuX1wqmLUj.eOvGEZagrNriDh9l8x5rfso8qoWIFM1UO		\N	\N	VIP	Mr.	REJEKI TOYOTA	2024-12-21 17:12:06.98349+07	\N	\N		President Director	MAIN	\N
bf93fcfe-b41a-4add-a4fe-3d61a5d29f87	Deddy Saputra		087829768066	$2a$10$jKJ.BEihgsegk.6WSO9zie/RJG06TssQB4fjVxcB3knygFmk2g0zi		\N	\N	Regular	Mr.	REJEKI TOYOTA	2024-12-21 17:12:06.983589+07	\N	\N		Operation Manager	MAIN	\N
f2cc4ada-1cb6-4f26-8fab-64a879445383	Untung Mudalkrina	untungmudalkirna@rejekitoyota.co.id	085727208489	$2a$10$2bYb6X/MotqCshR8.S5ffeANmTCd19xW7ptXIyggW.Zf8cv1UG.42		\N	\N	Regular	Mr.	REJEKI TOYOTA	2024-12-21 17:12:06.983685+07	\N	\N		Service Operation Manager	MAIN	\N
a899f580-4b69-4a0f-a93d-1d8598fc7274	Tan Tommy Tansil	tommytansil@rejekitoyota.co.id	0817196688	$2a$10$v6qh9PGJQKZciZPMUnEjAu4n8f5qK6WT6AhHcrR/1JuSvnffbr0xC		\N	\N	Regular	Mr.	REJEKI TOYOTA	2024-12-21 17:12:06.983782+07	\N	\N	Rejeki Toyota Cirebon	BM	MAIN	\N
3bf23acd-e173-4b62-a3f5-478874cfc248	Amiyanto			$2a$10$at3w86uczvf0ga56nK2vlONUp6LZzseZyv1K7NLVxMVsxFUre14w2		\N	\N	Regular	Mr.	REJEKI TOYOTA	2024-12-21 17:12:06.983904+07	\N	\N	Rejeki Toyota Indramayu	BM	MAIN	\N
4d747fe5-4620-4655-8a54-863f38f065d9	Dicky Kurniawan			$2a$10$jooK7wpmhVTH001f5YZas.2JTzYY2/kMGF9kx.d9uKTH4KVTcJjGS		\N	\N	Regular	Mr.	REJEKI TOYOTA	2024-12-21 17:12:06.984008+07	\N	\N	Rejeki Toyota Sumedang	BM	MAIN	\N
24963ebe-78af-4bd3-85b2-3c9f404c745f	Rahmat Hidayat	rahmathidayat@rejekitoyota.co.id	085222293292	$2a$10$U.jYFXAH77ZcDgTUond1a.YOKfs.bPbjtzIWUtRSuYi9tGjPfvRZa		\N	\N	Regular	Mr.	REJEKI TOYOTA	2024-12-21 17:12:06.984116+07	\N	\N	Rejeki Toyota Cirebon	SMGR	MAIN	\N
4d1ebdd5-b339-4fde-9885-f89fe6466c28	Dede Hendayana	dedehendayana@rejekitoyota.co.id	081221115878	$2a$10$DHax9JOF84esp.wVU2zHaegHfe00KLcqhzd.kFJ3tL5PkxcoA/eDC		\N	\N	Regular	Mr.	REJEKI TOYOTA	2024-12-21 17:12:06.984204+07	\N	\N	Rejeki Toyota Sumedang	SMGR	MAIN	\N
0404bbcc-25d1-4d8f-946e-7a329ba86d56	Nandi	nandi@rejekitoyota.co.id	085220030166	$2a$10$aacD6ubE95goTT/D0fwsielIJHl6aZWGCA1Ig.t9emyzzaSPybvyi		\N	\N	Regular	Mr.	REJEKI TOYOTA	2024-12-21 17:12:06.984295+07	\N	\N	Rejeki Toyota Indramayu	SMGR	MAIN	\N
b4c7f635-deae-4259-991b-cacb6f00a5ad	Sulani Indrawati			$2a$10$iHWrbLrPUJDKK6D2/V/tnucunYNQvw4gbRGguZqbwSAaAkDWRI58K		\N	\N	VIP	Ms.	SELAMAT TOYOTA	2024-12-21 17:12:06.984382+07	\N	\N		Director	MAIN	\N
bebcceff-1f74-4b44-a072-80ad45229c95	Setiawan Trijayanto	setiawan.trijayanto@selamat-toyota.com	08126032000	$2a$10$6.9ab.6wxJkUtqNQH5Ikz.LillkHqlA.Hx2AydWzsMo2.0firwEli		\N	\N	Regular	Mr.	SELAMAT TOYOTA	2024-12-21 17:12:06.984472+07	\N	\N	Selamat Toyota Sukabumi	BM	MAIN	\N
cb41be16-e24b-41e6-bae6-7292013d686f	Agus Soleh	agus.soleh@selamat-toyota.com	082122559689	$2a$10$cqTXsE4wYg4BZGcualNDb.dWrccmkyZ45pVfdTeZfGe/JA4W2o05m		\N	\N	Regular	Mr.	SELAMAT TOYOTA	2024-12-21 17:12:06.984569+07	\N	\N	Selamat Toyota Sukabumi	SMGR	MAIN	\N
89262c3d-f897-47f8-a720-1aa19b9e67bc	Derwin Saleh	derwin.saleh@selamat-toyota.com	082165079779	$2a$10$IZ6tfhDtIGMB3kR.XG5Ej.1QE66ZvvAz6L7TWdu8a/cI7YIqp/SMC		\N	\N	Regular	Mr.	SELAMAT TOYOTA	2024-12-21 17:12:06.984667+07	\N	\N	Selamat Toyota Sukabumi BP	SMBP	MAIN	\N
d45286b3-6d8e-49c9-9dc7-41fc40bc9934	Abed Nego Setiawan	sony@setiajaya.co.id	0811923436	$2a$10$OM5RyimOFEU8Q.A.SATYWOK26qoCNcj/6llTRFxJFJfQHOAZfI4X.		\N	\N	VIP	Mr.	SETIAJAYA TOYOTA	2024-12-21 17:12:06.984754+07	\N	\N		President Director	MAIN	\N
dfb9cfc4-f758-4f06-b31d-46ee58b6fa36	Sugeng Djimantoro	sugengjimantoro@yahoo.com	0816984642	$2a$10$bIuc8KojLPCZAe2/8cPqy.B4.ZJizBvhb1DqTscHQ27wosFRQY1pi		\N	\N	VIP	Mr.	SETIAJAYA TOYOTA	2024-12-21 17:12:06.986803+07	\N	\N		Operational Director	MAIN	\N
d3d494df-992f-4697-b47c-74ce10ecd893	Lidia Setiawan	hayzel_sjm@yahoo.com	0811984988	$2a$10$haQzA1SW0JVI1DLcuERpNu5Sq3L9dAKi78jJ.DIYiTEb7boKM6TYe		\N	\N	VIP	Ms.	SETIAJAYA TOYOTA	2024-12-21 17:12:06.986904+07	\N	\N		Marketing Director	MAIN	\N
cb264c36-b4a5-45e7-b411-9a5ea066239d	Hartono Hartawan	hartono.hartawan.tan@gmail.com	081346212000	$2a$10$b/8GXChuJaO72Z0k9t8/0OarCSof6zIBtY0gtb6lj6WiXXULHRGvu		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-21 17:12:06.987049+07	\N	\N		Operation Manager	MAIN	\N
54bd17bc-efde-40f6-8c62-3a59f2daeb06	Siswanto	NA	NA	$2a$10$d9osBPo4RN43yc41fSc/6e3lOb0ij.oxp4IW0eTuhsiSerLx6aPQy	\N	\N	e937f7be-f824-42ac-baaa-c7d1e2b86c99	\N	\N	\N	2024-12-21 17:12:07.592733+07	\N	\N	\N	\N	SPOUSE	\N
bf831019-185e-44cb-9cc5-0e283247e2b1	Susy Alimwidjaya	susy.sjmho@gmail.com	081282029776	$2a$10$m5yMiY7oz5u1d.Ftpwoj1efWYtRKlvjIuX9OLHInOovYwA0PcEoym		\N	\N	Regular	Ms.	SETIAJAYA TOYOTA	2024-12-21 17:12:06.987228+07	\N	\N		Deputy Marketing Director	MAIN	\N
3239adf6-549c-4659-80a8-0bbe6f4c4795	Novian Tjahjadi	novian.tjahjadi@setiajaya.co.id	081297001878	$2a$10$XVKo/gfTjTKuWxfS0Xn3pOyJSdPuTTuJ96Tr27Cq5suOHeTO/1Tza		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-21 17:12:06.987404+07	\N	\N		Deputy Operation Manager	MAIN	\N
db0900fd-3d9c-4242-9a8c-8e7645ca932e	Sepriyadi 	sepriyadi@setiajaya.co.id	081210729133	$2a$10$nQZU1WVH0bcDiyDsF6wtcer8gaQxK05BMy5KwmAB.euJeXjFL7Haa		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-21 17:12:06.987499+07	\N	\N		Marketing Manager	MAIN	\N
5cd75060-ec14-4704-9e7e-04722c82cc4f	Tubagus Ahmad Mastari	olaytb@gmail.com	081310766134	$2a$10$dg.JtX5dOvRf.P5WIxFjEeYtrofeJdS.saSNZ/ZTCPcp4G7IejKWO		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-21 17:12:06.987599+07	\N	\N	Setiajaya Toyota Pamulang	BM	MAIN	\N
794d7ff7-d31c-48ce-bc75-a71a5333dbed	Susilo Dwipantoro	suselsjm@yahoo.com	08161930663	$2a$10$dinUKYQaVNDqboDf96mP9uEY/06A3JqNNQJphzMjwKbJllE64ImXu		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-21 17:12:06.987698+07	\N	\N	Setiajaya Toyota Bogor	BM	MAIN	\N
d4b1f7dc-f7a0-4f21-a23a-9316f2edd497	Welly Tan / Tan Tjeng Wei	weillytan@gmail.com	0816851051	$2a$10$HiwaBBcN2lbDwb8tSbnum.GRDHaYFlw8FEGY87imHH5GFWNHQRsba		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-21 17:12:06.987796+07	\N	\N	Setiajaya Toyota Cibubur	BM	MAIN	\N
6a1725d0-ceef-49b7-8023-7699bf3b86cd	Charles Setiawan	Charles.sjmtoyota@gmail.com	0811917115	$2a$10$nG7qA2Sq9IsNQuucTAJhU.wYKhxuKFCp.RVuTeXWcXwSTqCztoEx6		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-21 17:12:06.987902+07	\N	\N	Setiajaya Toyota Depok	BM	MAIN	\N
8895964c-5738-493f-8377-8ce1dba87d51	Paulus Dermawan	paulusdermawan@gmail.com	08129052245	$2a$10$mJ7fJwyoc2ue.hIJlGQUauyDnVyfN9UtIWMLjK0D9QqHyGdSSSI76		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-21 17:12:06.988+07	\N	\N	Setiajaya Toyota Parung	BM	MAIN	\N
3de21833-23d3-4dd2-9869-e0c85995d7df	Didi Santoso	didier.1501@gmail.com	0811914544	$2a$10$I6JzvuDhncXGRBrHn8BUPeWkeVdx1ObX.BGRTN5BU5y9fvPJwUH/S		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-21 17:12:06.988085+07	\N	\N	Setiajaya Toyota Cimanggis	BM	MAIN	\N
af874ccd-33ce-4db4-a8d0-73a474ad775e	Asep Sonjaya	asep.sonjaya@setiajaya.co.id	081287164490	$2a$10$oQGWmNZuFxXyjvwHQYaQIezIIDeEV34x.SKowx9z5rDKxN83PY.sK		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-21 17:12:06.988169+07	\N	\N	Setiajaya Toyota Pamulang	SMGR	MAIN	\N
33354926-92e5-431f-a27b-e824215b9d18	Dodo Dovalie Eendarto	dodo.dovalie@setiajaya.co.id	087782268282	$2a$10$YoBBJWllnYXFAPJw9BVk9.PO/7o/gW9mNY8ZO/qia.QShPzfstHQO		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-21 17:12:06.988268+07	\N	\N	Setiajaya Toyota Bogor	SMGR	MAIN	\N
db3c2089-1a32-4fd6-9a98-ad993be7c260	Agus Muhamad Ali	agus.ma@setiajaya.co.id	085210225015	$2a$10$hg5Wz6Iog5JhzsInUOgzU.u1Qyu9Rg1RBWxTb0DQgi.W6SjW2cdMi		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-21 17:12:06.988372+07	\N	\N	Setiajaya Toyota Cibubur	SMGR	MAIN	\N
50be8b31-1a6b-434c-97c3-1aa4ec8f8421	Yana Mulyana	yana.mulyana@setiajaya.co.id	081288166661	$2a$10$I5Ckd03EXdq8kPzz85RuXuRgIsdOJ1PpAaUBTBMhdO2MGCwJNQgvy		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-21 17:12:06.988471+07	\N	\N	Setiajaya Toyota Depok	SMGR	MAIN	\N
cef1d390-5e47-46ac-b30c-cec41474d6f0	Sutarto	Sutartosjm@gmail.com	0818102084	$2a$10$w5mUxsIKBs3yKgRRTzm4WuPbcBuDs8QLDTOX6K/DeB2S5LNtPiqTy		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-21 17:12:06.98855+07	\N	\N	Setiajaya Toyota Parung	SMGR	MAIN	\N
7fee13db-ad98-4ba6-abb1-39c247262cf1	Herman Suhendra	herman.suhendra@setiajaya.co.id	08179160349	$2a$10$iYCzZ5gMJQxyhNZMJXqLQ.2vIaSgsMOFGXqGqMJOZx7TGgq8NgDsO		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-21 17:12:06.988629+07	\N	\N	Setiajaya Toyota Cimanggis	SMGR	MAIN	\N
55bdde51-edaf-41d4-8aa1-b22ef9bd7917	Belly Sudrajat	belly.sudrajat@setiajaya.co.id	0811112117	$2a$10$a7JZKYxrxQqigZHBxQCZi.oEdJgzSQhCRXuhu4GqbvQMRnd/YrX7u		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-21 17:12:06.988707+07	\N	\N	Setiajaya Toyota Depok Body & Paint	SMBP	MAIN	\N
56b1e256-b421-457e-a396-37a16a0d860a	Frederick Chairunas	fchairun@gmail.com	081323333250	$2a$10$8CYHjVDAOTP7LS9NLCd0K.TS0R495RDT/SCP1uw2q.L5IdPvi/vEG		\N	\N	VIP	Mr.	SINAR MAS	2024-12-21 17:12:06.988786+07	\N	\N		Director	MAIN	\N
8b2ff271-91cd-4162-a872-3daf6fe3c073	Hendyawan	hendyawan_chan@yahoo.com	08122105888	$2a$10$LvMKKTVr6/PN9E8ltd3Qhe0mc7rIBcCIYdupmX/IuBVuxwrvyw8qu		\N	\N	Regular	Mr.	SINAR MAS	2024-12-21 17:12:06.988862+07	\N	\N	Sinar Mas Tasikmalaya	BM	MAIN	\N
515e06bd-b1ce-40ca-b7f8-746028e96758	Susanti Artista	susantiarista72@gmail.com	081573001855	$2a$10$Fb/hzjFUxDwf.XVjDV0f8eeoSCNFRISO2S.vnRJ8l/hZmNvf.47gm		\N	\N	Regular	Ms.	SINAR MAS	2024-12-21 17:12:06.988941+07	\N	\N	Sinar Mas Tasikmalaya	SMGR	MAIN	\N
9e03041b-740e-4d13-847d-604277561950	Philipus Winartoputra			$2a$10$MXxiJv9NG8OljqXjm0PpC.zJvJWRycUVELIbacxi0yNVLVrVbb.cy		\N	\N	VIP	Mr.	SINAR SURI	2024-12-21 17:12:06.989028+07	\N	\N		Director	MAIN	\N
24167da6-9185-4f60-b5e0-35dddd419c80	Cisilia Welerubun	cisilia@sinarsuri.com	082238743355	$2a$10$GHCRoKQjK7iQNESetMaLAOGLH9jfv0DkMzGZXNAu1DpQWVXXsWQQW		\N	\N	Regular	Mr.	SINAR SURI	2024-12-21 17:12:06.98912+07	\N	\N	Sinar Suri Manokwari	SMGR	MAIN	\N
5055cbcb-6dce-4c12-aec4-ddd2043c8099	Michael Wong	michaelwong.1406@gmail.com	081218181234	$2a$10$cd15as5FgH.HxCjBIn7CBuG9Fl59iTx8AWIvyidBqc1/OLFHc/qEC		\N	\N	VIP	Mr.	SUMBER HARAPAN	2024-12-21 17:12:06.989217+07	\N	\N		Director	MAIN	\N
036fd870-cbf3-4f0f-b631-ad4f15024eca	Edi Gunawan	edi_gunawan@hotmail.com	081250688737	$2a$10$V9w49jrc0SGviZOGTc1HneuB6jSRQZT26oU4bJHwNl7uDiUfvDHyi		\N	\N	Regular	Mr.	SUMBER HARAPAN	2024-12-21 17:12:06.989447+07	\N	\N	Sumber Harapan Tarakan	BM	MAIN	\N
71173a1b-1e69-4db4-bab1-1005c90b8ea8	Erianto Lusandy Tan	sumberharapantoyotaws@gmail.com 	0811560551	$2a$10$gUqnwhi2cVFT8i7LknfeEOiT0DJ4rsDESGhW.qhFlnJAKB3W6g3Dm		\N	\N	Regular	Mr.	SUMBER HARAPAN	2024-12-21 17:12:06.989669+07	\N	\N	Sumber Harapan Tarakan	SMGR	MAIN	\N
7e1865a0-f514-4a35-94ca-a596f349dcd1	Jeffry Hosea	Jeffry.hosea@sunmotor.com	0811295566	$2a$10$tz.jvFipzQPBRJwI.1oD9ONozFzcRkHialOeftamPa/aSfN.g.Tge		\N	\N	VIP	Mr.	SURYA INDAH MOTOR	2024-12-21 17:12:06.989892+07	\N	\N		Director	MAIN	\N
2671ec7f-b980-40f3-be1e-0f1677ac778e	Wawan Sugiarto	wawanharimau79@gmail.com	085225193619	$2a$10$MIQ1Jj/.8ZgrT9mqn0nrounXizT8ymy/M4oG8qXZNL6RoExqHFUGC		\N	\N	Regular	Mr.	SURYA INDAH MOTOR	2024-12-21 17:12:06.990029+07	\N	\N	Surya Indah Motor Kudus	BM	MAIN	\N
b4378b28-e234-4227-bb06-4864e0f6481d	Muhammad Khoirul Muna	mkmuna17@gmail.com	085640970098	$2a$10$GjUIXPcCQ0lQAo.utjKAaORuOou74D0eIIKpOp5jUg7CxdNSc4bU6		\N	\N	Regular	Mr.	SURYA INDAH MOTOR	2024-12-21 17:12:06.990131+07	\N	\N	Surya Indah Motor Jepara	BM	MAIN	\N
8476b592-a8b5-4728-ab47-feab07f89bb7	Ahmad Yusuf	yussimjepara@gmail.com	08562667223	$2a$10$8DYkn9KQRrLVkRnOZ1TU2.r9Y10MJYr6xJhh.ugysnen3b/i2Lhlm		\N	\N	Regular	Mr.	SURYA INDAH MOTOR	2024-12-21 17:12:06.990233+07	\N	\N	Surya Indah Motor Kudus	SMGR	MAIN	\N
86ea128a-93d0-4bed-9571-9121ec993df6	Muh Luluil Maknun	maknun0402@gmail.com	081217558499	$2a$10$4dRGgk3CvQ0MM2P.gxSljutOQVYeN8MMp9Fp2lC8DY9oXCP1WSnL6		\N	\N	Regular	Mr.	SURYA INDAH MOTOR	2024-12-21 17:12:06.990345+07	\N	\N	Surya Indah Motor Jepara	SMGR	MAIN	\N
4dbd56f0-314a-4633-b350-29ef87845cd9	Aris Febrianto			$2a$10$Ir4F0NwVfYN98LDgUISF8.hyJ/rsKDyg3neWoU8b3yk3RJxnl7sza		\N	\N	Regular	Mr.	SURYA INDAH MOTOR	2024-12-21 17:12:06.990542+07	\N	\N	Surya Indah Motor Kudus	SMBP	MAIN	\N
201bad08-b879-4003-8b35-7367e68b2ddc	Alexander K. Sutan	alexandersutan@yahoo.com	08126222000	$2a$10$oAqVaIGYLJZyopah02wuG.LnfeQ8lfkk/x9FR2vH77ifdjBkCrApS		\N	\N	VIP	Mr.	SUTAN INDO	2024-12-21 17:12:06.990644+07	\N	\N		Director	MAIN	\N
79f162af-3eaa-42cb-85fa-69ac79e58b2b	Rudy	rudy.toyotasutan@gmail.com	08126092404	$2a$10$J8ieIhqYBcls3B8KBR2JEeyGXyeEoZPTI7ZO.ZnT2mldHJ.63cc16		\N	\N	Regular	Mr.	SUTAN INDO	2024-12-21 17:12:06.99074+07	\N	\N	Sutan Indo Aneka Mobil	BM	MAIN	\N
630cf9b8-1ab4-478c-850c-ab53bf3e2bd2	John Warisman Sinaga	johnsinaga36@gmail.com	08126434636	$2a$10$z3HIdQVgv4CoaZ0nfb7nM.7pgC1sw0cXXro2dACu9hPHF7a2Mm1qa		\N	\N	Regular	Mr.	SUTAN INDO	2024-12-21 17:12:06.990825+07	\N	\N	Sutan Indo Aneka Mobil	SMGR	MAIN	\N
41b944c3-87e1-43d4-970f-5c013cf7c758	Tomohei Matsushita	080000000008@tdc.com	080000000008	$2a$10$hubQnr.f87iWx6K8npqF3.31PZfTNbHcveagd3GRTHCcbAWaGLg5K		\N	\N	VIP	Mr.	TAFS	2024-12-21 17:12:06.990925+07	\N	\N		Vice President Director	MAIN	\N
76a21335-6db2-48cd-ad56-da9848f0d31f	Hiroyuki Ueda	080000000016@tdc.com	080000000016	$2a$10$d/fuu9yEl1okiCZM2xPuw.UZZldKfimjpl3kCkq3/a3en41B.nqsu		\N	\N	VIP	Mr.	TAM	2024-12-21 17:12:06.991019+07	\N	\N		President Director	MAIN	\N
d3b1e5fb-701c-4c27-95df-46e7fce0d70b	Henry Tanoto	080000000017@tdc.com	080000000017	$2a$10$g8i8obGV6jS.s8Vdcc9sde3ti1xmiRyNk9py.yZfNifk15/lDHE3K		\N	\N	VIP	Mr.	TAM	2024-12-21 17:12:06.991116+07	\N	\N		Vice President Director	MAIN	\N
e2c7448e-4bc6-46ab-8348-223b75540510	Anton Jimmi Suwandy	080000000018@tdc.com	080000000018	$2a$10$XsSRh88m7r.Iwxp0ZoGYz.//NKS69qtq3HBsONg31SFNCqYrDklZ6		\N	\N	VIP	Mr.	TAM	2024-12-21 17:12:06.991201+07	\N	\N		Director	MAIN	\N
2cb36866-b583-4aff-bcbf-068870057700	Suranywaty Tjandrasa	080000000020@tdc.com	080000000020	$2a$10$w7DoJ8bsh02xVv7rv29M7u46aTzOhwwcTkO8j.5YtdtfjgjRJlpGW		\N	\N	VIP	Ms.	TAM	2024-12-21 17:12:06.991285+07	\N	\N		Director	MAIN	\N
b3bfd407-2a6d-4f90-97ce-f98c69c0f3b9	Takeshi Yamakawa	080000000021@tdc.com	080000000021	$2a$10$9QQCs2EsnZRuJX3wgidMSuhUzKny1Oo3kbau2Re15AcVQCmBVuaxK		\N	\N	VIP	Mr.	TAM	2024-12-21 17:12:06.99137+07	\N	\N		Director	MAIN	\N
1f4ad773-25d6-423c-a8a7-4d88cc61bb27	Andri Widiyanto	andri.mpd@toyota.astra.co.id	08121055481	$2a$10$baS5q.SS9EjWlagjuxf1POb9qGtPU.XGvsGm2w816sr1ccJK1aB8S		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:06.991449+07	\N	\N		Division Head: Finance & Accounting	MAIN	\N
d05d0833-47da-4c2c-be4f-d9f6045002f7	Johanes Pandyopranoto	jp-pranoto@toyota.astra.co.id	081808702874	$2a$10$IIinLXTeJjMDfbk55wRWTe4UG1EWQqG6CDd6STifMm1A38dr/xnG6		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:06.991535+07	\N	\N		Division Head: Human Resources & General Affairs	MAIN	\N
1f5fafa1-8d63-4bc0-bf11-d0c6e64ee33c	Wilbertus Darmadi	w.darmadi@gmail.com	08119002012	$2a$10$hU79F0kyv6/ScbN/DbRU2.xupx/0zE68b5H0n2AFm8bdSv6srO516		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:06.995072+07	\N	\N		Division Head: Information System & Technology	MAIN	\N
586eff3b-6b1f-4f50-9f83-df623d9c1eff	Nanang Susminarto	nsusminarto@toyota.astra.co.id	08121055803	$2a$10$7s8pQmvCKOKa0p9yP7j15.n355X35hwfpiUy5VUE/Xgzx/V3CJO2W		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:06.995206+07	\N	\N		Division Head: Vehicle Logistic	MAIN	\N
a613993e-e5b1-4006-ac0c-db2f6aed4dbc	Novi Santosa	santosa@toyota.astra.co.id	081511800078	$2a$10$aOefrFkzxQN8.GJc8I8bY.ttcOv/dRBwppBoqqUKj7PEZNN41CNuu		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:06.995371+07	\N	\N		Division Head: Service Parts Logistic	MAIN	\N
d881643f-7e98-4d90-b50c-106b5a389073	Ima Nurbani Rahmah	ima.nrahmah@gmail.com	08112277604	$2a$10$1z8.5sgDcXO41rU0WYhTyOYv/7u4H3sHyEiXSDJg0/IG0l5avJY0y		\N	\N	Regular	Ms.	TAM	2024-12-21 17:12:06.995475+07	\N	\N		Division Head: Product Planning & Development	MAIN	\N
d18e97c1-f68c-42ac-84ca-098ff705dd71	Ikhsanudin Zaenuri Usman	ikhsanudin@toyota.astra.co.id	08121055692	$2a$10$/gfL.ABAbLOQ.WBaXcZvzeu7toFo54ANDtmz0vN/NssXxdUyU4Gm6		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:06.995612+07	\N	\N		Division Head: Strategic Sales Planning	MAIN	\N
72d39dc1-bcc1-4e05-bc4f-e4e932e5f7ac	Evelyne	Evelyne@toyota.astra.co.id	08118401463	$2a$10$eyd5.zOWlr2d8eL.wqj6ru4a2JSiv3vaSxcZ3nE9gh0KDSIvR0UWm		\N	\N	Regular	Ms.	TAM	2024-12-21 17:12:06.995711+07	\N	\N		Division Head: Area Management	MAIN	\N
774684c1-368e-4d82-ba55-45923b9b87f3	Octavianto Nugroho		085811291284	$2a$10$xovVwyEyK49y5QpIS.JEPu/hNO5syLUYY9DW303DRz7qOkxmG33H.		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:06.995815+07	\N	\N		PJS Division Head: Area Management	MAIN	\N
f0644954-c285-4961-b6ef-f0b97353b571	Agus Setiawan	agus.setiawan@toyota.astra.co.id	081574113332	$2a$10$rYFveb8qM4XZhluhmK0TIOU2F9X2DEwBOs5kzruf8v02LithyX.Hy		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:06.995911+07	\N	\N		Division Head: After Sales Business	MAIN	\N
17490dd5-90e7-432e-9151-7ae54bbeb256	Sutrimono	Sutrimono@toyota.astra.co.id	081511800071	$2a$10$HtzHydTiOC3YOulhXphcUOTcNYeOw6ooWXIX7v5EeMor5MbM6RoVe		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:06.996031+07	\N	\N		Division Head: Customer First Area Management	MAIN	\N
66d7137d-2e1d-4c4c-812e-2b320eb97943	Indra Madyana		081280983719	$2a$10$02cGxlbr8l6XwnHhp9iE1.GpWz4bL3s/Q2XRd5BhpyyB7PAolx1g2		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:06.996179+07	\N	\N		Division Head: Network Management	MAIN	\N
2989a913-61f2-44cb-8347-cf03e07a0bfa	Adrian Tirtadjaja	Adrian.tirtadjaja@toyota.astra.co.id	08121255200	$2a$10$hkj6VP8iarhXh2H2STDP6.R7EM66DV6ECNKnlj6retpBtx1EwbkCS		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:06.99631+07	\N	\N		Division Head: Toyota Training Center	MAIN	\N
fbab14a4-7633-4346-b093-3f123e623ae0	Hideaki Nonaka	nonaka.hideaki@toyota.astra.co.id	081119599134	$2a$10$aa//HeMQrYZTe0/tMEprOu6AJl3e0DknArI9osR8gKl37/afjaZJW		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:06.996439+07	\N	\N		Senior Managing Coordinator: Information System & Technology	MAIN	\N
a68f3439-62db-4cb1-9ae6-5d488c890a61	Toshiaki Matsumura	tam.tax.toshiaki.matsumura@toyota.astra.co.id	NA	$2a$10$WVhQS3azxX0BOWlgMZ.o6elZ5Wc0weBsLtalNEHDtVT8C.6ur6ATW		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:06.996559+07	\N	\N		Senior Executive Coordinator: Network Management	MAIN	\N
64349e5d-8f12-431e-b6c9-8fe8bae2f692	Toru Hasumi	toru.hasumi@toyota.astra.co.id	081119651159	$2a$10$hrn9ss9yr78UBXzNry53L.ZX1ggu1c16J8UaY/lpm47UF9etyCCSG		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:06.996728+07	\N	\N		Senior Executive Coordinator: Marketing Planning	MAIN	\N
591e4922-4b29-41a4-8636-9767828b7594	Sho Nakagawa	mariska.septian@toyota.astra.co.id	081119340221	$2a$10$DLu6hGWk5ruEAwARDIKKxOTOmuruCx948lhTHHjHnLRyDtihQCfcW		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:06.99688+07	\N	\N		Senior Executive Coordinator: Strategic Sales Planning	MAIN	\N
358ae06b-7ff5-479b-85ea-2afb45ea25e4	Hiromichi Nishiwaki	hiromichi.nishiwaki@toyota.astra.co.id	08118720743	$2a$10$u8NK2wMEBOAH6cdyfjL...17A1SMFCLHonz0AUXW9GJzFLSOEG/TK		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:06.997025+07	\N	\N		Senior Executive Coordinator: Customer First Area Management	MAIN	\N
17a5cceb-2919-4293-962c-b10292d2a7c9	Koichi Kobayashi	koichi.kobayashi@toyota.astra.co.id		$2a$10$9PltNo1ZilTpwuyLWxGHF.QgsiPl5WXoGsV2Qpkmoj97BoklLHpNK		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:06.997362+07	\N	\N		Executive Coordinator: After Sales Business	MAIN	\N
6f121a2f-b0cb-44e9-afa7-2819e9e92525	Miranti Hayuningtyas	miranti.hayuningtyas@toyota.astra.co.id	081213298545	$2a$10$37eq05pxreRqFWM8KGiS2.13g39APuK8Q.bRc160IGt6c3GJl3Z6u		\N	\N	Regular	Ms.	TAM	2024-12-21 17:12:06.997697+07	\N	\N		Department Head: DKI 1 Area	MAIN	\N
374f0b0b-d2d4-4723-bf2f-93494efd6acf	Ardhisa Pramuditasari	ardhisa.pramuditasari@toyota.astra.co.id	085729643555	$2a$10$9fJiMwI.NLc2XEnaw8Sv/OjHvS0B9AauzIEc2.QmNOtftrKUWDisa		\N	\N	Regular	Ms.	TAM	2024-12-21 17:12:06.998297+07	\N	\N		Department Head: DKI 3 Area	MAIN	\N
a5b46a05-1dde-44a4-b088-d4e376bdbba4	Andrias Fajarudin	andrias.fajarudin@toyota.astra.co.id	081314695148	$2a$10$kOk8OCRl3qJO9/hJqo8FMeDf.M11biKJTBiaoLR.Lxw2A.YKxmhsO		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:06.998493+07	\N	\N		Department Head: West Java Area	MAIN	\N
57b217dc-3b53-4081-8796-a7937a67db51	Andre Tanuwijaya	andre.tanuwijaya@toyota.astra.co.id	081225075461	$2a$10$iMM4bv9w8OPtgyOGCA6vu.w28a9ejduHF.d5sgzkhIgqBJ9pMuvS2		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:06.999026+07	\N	\N		Department Head: Northern Sumatra Area	MAIN	\N
3baa9404-c1b9-4942-a1a4-29f491fda50e	Hari Setia Nugraha	hari.nugraha@toyota.astra.co.id	081322195344	$2a$10$kw2VUWk5HagfCQqgh1w.yO8k4k/m9aMPQ8.dGHbVxvNVaevuQEieO		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:06.999157+07	\N	\N		Department Head: SSP SUV HB & Sedan	MAIN	\N
a48f4919-cc0f-4848-9860-ba8d1d66619a	Leonard Johanes	leonard.johanes@toyota.astra.co.id	081808223797	$2a$10$jfwuEfD/F/XEQ2hHCxQLwOghjjactZAoi/6mgj9w5uN3NxoIMDk9i		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:06.999496+07	\N	\N		Department Head: Southern Sumatra Area	MAIN	\N
bb18fc94-42a6-44bc-bb56-d2b8c3de6644	Laz Marthino		081384509788	$2a$10$MrgPHJCbJmRBE0fn5EfzuuNR9ax5j3v7hWVKDuRRg.8Knz2te6On2		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:06.999741+07	\N	\N		Department Head: East Java Area	MAIN	\N
eb55ee3c-414f-4cdb-a28d-ea1e642ca460	Philardi Sobari	philardi.sobari@toyota.astra.co.id	08111491130	$2a$10$N35Dli23lHSxeUJeSpi08OBsDajUKWT4oXDwefqmdWivFQ.UJRu.2		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:06.999981+07	\N	\N		Department Head: Interactive Communication	MAIN	\N
d5378ea8-a813-4a75-a026-0e040723d48e	Firmansyah Hanry Tuahunse	firmansyah.tuahunse@toyota.astra.co.id	081291734323	$2a$10$Uc7wxh/fRPcfIG5GThWY4u/kp9PVK0zN9XZVcrE6AXPrXSBfjyby6		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.000204+07	\N	\N		Department Head: National	MAIN	\N
fab561ad-275f-4829-8d3a-5e2cf33d3944	Kurniyaty		08121074398	$2a$10$cv6fQDLaepGXYuIz2hFNnesR3efOCpN.F6B7AVP2av2SGirarlrFS		\N	\N	Regular	Ms.	TAM	2024-12-21 17:12:07.000395+07	\N	\N		Department Head: Fleet Management	MAIN	\N
1c58b80b-b41e-469a-a7ff-b54ca08e5e67	Heri Kusnanto	heri.kusnanto@toyota.astra.co.id	081807942130	$2a$10$.pZZPWJROerTCK26xK1mceDUjVgdf1gdTE1bZ8WUYoo79//LwDyrS		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.000538+07	\N	\N		Department Head: Product Planning	MAIN	\N
9e16c8ca-6a52-44ba-9704-b2d224d08f7b	Elizabeth Saskia	Elizabeth.saskia@toyota.astra.co.id	081310809217	$2a$10$VnCGK/4z5yla4zLbFzeRqe/vngCwskqSzg.lVRbHJoOZx5tUcrzES		\N	\N	Regular	Ms.	TAM	2024-12-21 17:12:07.000741+07	\N	\N		Department Head: Communication & Digital Marketing	MAIN	\N
34eef131-2976-4b7d-96dc-1d4e5e050ede	Cornellia Stefani	cornellia.stefani@toyota.astra.co.id	08118988268	$2a$10$S3TyqIGI0uBvWfIFtPozwOVLAlq4HrhI8WvkTfx2ob8yTboIq10ha		\N	\N	Regular	Ms.	TAM	2024-12-21 17:12:07.000869+07	\N	\N		Department Head: Pricing & C&A Business	MAIN	\N
44a77c1a-444a-4dbd-93ec-70d09b39ddf9	Admal Syayid	admal@toyota.astra.co.id	08121055451	$2a$10$pAWe3/TZ2VlbAuMKQvgyVOUXyAyypCO7i67sxZYoajCWx00/5uqpS		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.016095+07	\N	\N		Department Head: Ushership Business	MAIN	\N
f44ed3ff-f470-445e-aa13-0f112ff0b15e	Helen Sinatraz	helen.sinatraz@toyota.astra.co.id	089613769737	$2a$10$hAsqJ6nddMvQGLN77lHGWubWweFXYUpd2/FuKQxPUkdAu47k865A.		\N	\N	Regular	Ms.	TAM	2024-12-21 17:12:07.016875+07	\N	\N		Department Head: Central Java & DIY Area	MAIN	\N
155a3bc7-c2e0-4874-bf36-320ec79f5144	Maria Mayang Dian Kinasih	mayang.kinasih@toyota.astra.co.id	081214800878	$2a$10$CBrxxMs6CLnHfYi5Dh6AmO.JgNtxMGI1MyMXU694btYYNu.UiArOu		\N	\N	Regular	Ms.	TAM	2024-12-21 17:12:07.017372+07	\N	\N		Department Head: DI DX Customer	MAIN	\N
c1ec453f-1c31-47e0-b7f4-343aa714a10e	Hendra Syahputra	hendra.syahputra@toyota.astra.co.id	08176012640	$2a$10$UTO1CMjppDNKAPX2jsZZwuDrqWK0hlg6hJm6ez1SbBUZdeoYasvta		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.019155+07	\N	\N		Department Head: Research & Data Center	MAIN	\N
b1f7d6af-336b-4fa0-88af-b7db3601608e	Andri Kristanto	andri.lim@toyota.astra.co.id	081281222287	$2a$10$sREOiIsxWz50zA/UrNPxeO.h0hAHsSWLIRq4Z1CuxuEGVvILAKWOq		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.02049+07	\N	\N		Department Head: Customer Touch Point Services	MAIN	\N
7698511d-a4b2-4de9-8863-d65315bbc65c	Zakki Madawvossi	zakki.madawvossi@toyota.astra.co.id	081331319710	$2a$10$LLH2JGO1Ez5cIwOrll6.xOBACCxw3uiAAXMdUSBa0GdB1d3Yon2N6		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.021494+07	\N	\N		Department Head: National Demand Supply	MAIN	\N
1d6d1f11-48a8-4b6a-9a5d-8a52c7e9b3d3	Adrian Permana	permana.adrian@gmail.com	081392481115	$2a$10$wjQt1i/X24ejyhEi6qR4veeiV3rOL/Z4ubTEnqeVnT62ovYOaA7l.		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.02239+07	\N	\N		Department Head: SSP MPV & Commercial	MAIN	\N
37fcb193-07ef-4419-9047-25e953cc4a4c	Ferry Indra Saputra	ferry.saputra@toyota.astra.co.id	08121320333	$2a$10$g4qQcdf/OzSCmbmiQHehyOUPcS3b6QYOKd5O18CY8tx3M6ZNx1jxm		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.023974+07	\N	\N		Department Head: Delivery Administration Control	MAIN	\N
5b2fa6b4-c148-4c63-b8a2-4291ac39a303	Edwin Budianto		081388669208	$2a$10$SdP5wfu0MIAYyUjiGNyinOoXAqrFYxKTFlD8JXDXm8ZKo67w50ndG		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.024361+07	\N	\N		Department Head: HR Management & IR	MAIN	\N
d1d8abdf-01af-4e4d-96a1-9d2ef5fd2f0c	Setiadi Lodewa	setiadi.lodewa@toyota.astra.co.id	08170283736	$2a$10$6uUNC0kVG8KcDiciX069t.L/U.fC3Wzf4qxImCKwGIHLBH.JqAE4a		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.025007+07	\N	\N		Department Head: National Logistic Operation 1	MAIN	\N
2b244dd2-ee42-4f44-9f99-eaabc5fd3c0d	Ida Bagus Made Gunawan B.	gunawan@toyota.astra.co.id	08121055690	$2a$10$6KcK0csh2RO9bVD.3C8mbunxM4e2aDVysswCHV29WewyNRUcjt6I6		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.025297+07	\N	\N		Department Head: Regional Logistic Operation 2	MAIN	\N
fd9a1f41-82c3-411a-ae8e-a4ff5272365f	Imam Setyawan	imam.setyawan@toyota.astra.co.id	08158358825	$2a$10$.yp3HwDo/U3Ucqu4uNa6xuA0gacrLGac1BIvqJQ3WgZgx31zliiUy		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.025464+07	\N	\N		Department Head: National Logistic Operation 2	MAIN	\N
b7c1dfba-61cb-4a67-adb8-6bb7b747c2aa	Cundratno Setiawan	cundratno@toyota.astra.co.id	08161424125	$2a$10$YPaOoCfO1ZtIdbVFniqT5Oy5ijqI9Jm/vN/TyliRfyXyX4SbUzWcO		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.038532+07	\N	\N		Department Head: Supply Management	MAIN	\N
496fb8be-15eb-485c-ade1-1545cccab0aa	Sapta Purnomo	saptaipung@toyota.astra.co.id	081310300692	$2a$10$ucFiDcB.9tLLZ1ME3opod.MbSwFj0aUYgQRg1nSJTSloDGeDYtYrW		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.039261+07	\N	\N		Department Head: Invetory Management	MAIN	\N
aa175e51-53cf-4e9d-9210-bb55e4f481ce	Maickel Pebriano Pandie	maickel.pandie@toyota.astra.co.id	081808334711	$2a$10$.fMz6iWf9xlBVBtJrGEfT.a2IiRGXdOtQBdgKArMf9CBST6hP7xhK		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.042396+07	\N	\N		Department Head: System Operation	MAIN	\N
bc338414-0586-485d-8f7f-e234908e1b1a	Mahardhika Aji Setyawan	mahardhika.setyawan@toyota.astra.co.id	085649879682	$2a$10$FCbFshaiTTsH5V5uinnqLeVvgBZRGokrop0oqNsa4G8G5b9hhgQ56		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.043656+07	\N	\N		Department Head: Parts Business Dept. Head	MAIN	\N
f00e093a-8b6a-4e69-a84d-c21317c0a921	Mikhael		082114092859	$2a$10$pBupftIIlGa6UZ0Mulbyi.gpNkBqTRMYApwYnibmSDF2eBTDFVFm2		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.044407+07	\N	\N		Department Head: Sulawesi & East Indonesia Area	MAIN	\N
2d042c71-c5c5-4863-b132-4335cb0eabef	Tunggul Prabowo	tunggul.prabowo@toyota.astra.co.id	081380208252	$2a$10$PJqi.4OPs3OQW1WdGTmt3On5nEzT12pDyo8N7GUpdeBNMncMMl86e		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.058777+07	\N	\N		Department Head: CF Area II 	MAIN	\N
fe3713c4-2f9b-4dc2-afe2-24d61dbc042b	I Ketut Widhyadnyana Parwatha	ketut.widhyadnyana@toyota.astra.co.id	081511800076	$2a$10$3sGlp8aCccW5mCxz3.61R.6EISHquKNeoAf3itg7Yl6fYU8ij6BES		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.059789+07	\N	\N		Department Head: CF Area III 	MAIN	\N
66504df7-b28e-4f40-9e23-013ad560efc3	Yudha Kusuma Wardana	yudha.wardhana@toyota.astra.co.id	081383550774	$2a$10$2gQxU5cS5MBhsrd4H4.Sq.3p3rRCNjSEDJ5nWRNt84/4q26/a97jS		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.060025+07	\N	\N		Department Head: CF Area I 	MAIN	\N
a0568944-9870-4b78-9aa6-412aa3ef066c	Nursalim Astrid Augustina	astrid.nursalim@toyota.astra.co.id	081316019130	$2a$10$F7B1moldGMomo3MbYed11u5R2Mqt2AYeHJUvOMaeXuXVroqjNaU3G		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.060525+07	\N	\N		Department Head: Customer Relation 	MAIN	\N
83e405f5-62ba-478e-8671-afc1d3c0391d	Eko Arip Riyanto	riyanto@toyota.astra.co.id	087878725696	$2a$10$BNsIPOK7g.FBrd5shGyFD.cA6QYGoEmlPl7pmRI49YrFABz7ogrw.		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.060831+07	\N	\N		Department Head: Product Quality Improvement	MAIN	\N
184a85eb-879f-4e20-9b42-537a27efe4fd	Vincentius Dwi Tjahjo	vincentius.tjahjo@toyota.astra.co.id	081219666778	$2a$10$SvIyzBxkaejZxSIEtxzrEuVX9J4iApYivFknR6QPzMmLzcFiOoLYO		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.061002+07	\N	\N		Department Head: Used Car	MAIN	\N
39ad073a-ea56-45e5-8412-5d8c993af542	Ratna Sulistyaningsih	ratna@toyota.astra.co.id	08121091100	$2a$10$BJIXiu7Kuia.2MxdRA9c6.D/QikmZ5aFaKUdRxybjuZZMqmWzLpUO		\N	\N	Regular	Ms.	TAM	2024-12-21 17:12:07.061182+07	\N	\N		Department Head: Financial & Insurance	MAIN	\N
313a7bb9-0ce1-44dc-8690-544bb261e55d	Iwan Darmawan Priambodo	iwan.priambodo@toyota.astra.co.id	0811940834	$2a$10$NEyoCDPdWeea6PhrsluQSOnYFDI7G18GloqHFF7avs1XMkwWw6pPa		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.062006+07	\N	\N		Department Head: Second Channel Workshop	MAIN	\N
3b48f11b-0a32-4d85-8066-e8dba21fd354	Muhammad Rizka Suhendar	muhammad.suhendar@toyota.astra.co.id	081284898775	$2a$10$DV35y.YMTwA0QI7HdI4kSuY./SIu31AvAvVToyRmKfjSpX6UqzbcS		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.062171+07	\N	\N		Department Head: Retail Accessories	MAIN	\N
4b7f61cf-7c05-4b8c-a2bf-bcd4bf693efe	Margaretha Wijaya	margaretha.wijaya@toyota.astra.co.id	081268000899	$2a$10$u51JwbVU4eNneT4iEHnO9e1MSOrWleCiLiKIcKPZcX3mdgYBGIxl.		\N	\N	Regular	Ms.	TAM	2024-12-21 17:12:07.062496+07	\N	\N		Department Head: Network Planning & Establishment	MAIN	\N
b973dbd5-3a1e-463a-8cda-b0a8224af0b1	Anne Ramadhani	anne.ramadhani@toyota.astra.co.id	081213527359	$2a$10$9ULlVnSZnq0rE47Br.w8v.DE.OqKh4bvR6q/GPIlX/x04WF7iKQ1u		\N	\N	Regular	Ms.	TAM	2024-12-21 17:12:07.063007+07	\N	\N		Department Head: Dealer Process & People Improvement	MAIN	\N
1678dac9-869d-4d8d-9e67-6182beb0efad	Dorkas Henry Tambun	dorkas.henry@toyota.astra.co.id	08121055591	$2a$10$8GpbUFQkdbkiRUHss9ADe.IbRQ2rsaxczZjpLwnUhYLgudY7gPi8i		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.06353+07	\N	\N		Department Head: Training	MAIN	\N
81c931e9-f859-46d1-998a-aaafbca59c73	Agustinus Fandy Yasin	agustinus.yasin@toyota.astra.co.id	08119119787	$2a$10$gKJPtFadlnhIdMaCLRIFUude6PRb4W3qJKDIxbh9sqPLgKxH0WoyC		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.063877+07	\N	\N		Department Head: Planning & Development	MAIN	\N
e15a4dc3-86f2-4041-955e-5f88f93838e5	Dani Rendra Riawan	dani.rendra@toyota.astra.co.id	085882023464	$2a$10$IRkSzk8qmlXl2boUfEleNeHdQutCCGY2eJi3PEoHklTG/VJTL4c.S		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.064737+07	\N	\N		Department Head: Knowledge Management	MAIN	\N
cc081881-b137-4bd5-a070-dd4b96532c96	Denny Pratama Solihin	denny.solihin@toyota.astra.co.id	08170227788	$2a$10$WFoM6pFqIoOCuzkSV7cSjuCTNMB.ArJlHIWhKa8twc6UepxLfXrfG		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.066405+07	\N	\N		Department Head: Finance	MAIN	\N
1f3daec2-c063-4638-848f-9f3cd4e47187	Widya	widya@toyota.astra.co.id	081218656768	$2a$10$aYEdMRgSIZYQOyQlE5au1OrTZWOxAVeGMJGWXESToUBuXb8.RrCuO		\N	\N	Regular	Ms.	TAM	2024-12-21 17:12:07.067192+07	\N	\N		Department Head: Financial Planning & Control	MAIN	\N
59801ba6-45ac-463d-9ff0-7a051279324c	Meiria Kamili	meiria_k@yahoo.com	081807776898	$2a$10$ewzHwflacUrtD5gXyLnJXeHxAmLl/w1ovshe5LJ/Z/k86/0J3250e		\N	\N	Regular	Ms.	TAM	2024-12-21 17:12:07.067598+07	\N	\N		Department Head: Procurement	MAIN	\N
bfa9c142-39f7-451c-9b41-8e0bcac51606	Rouli Hasintongan	rouli.sijabat@toyota.astra.co.id	081212955773	$2a$10$Tcv8fx6eQgX5rIugKNcOv.RBGbYK2bb/VFwLlruCR5mgVC/mw0TBO		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.068021+07	\N	\N		Department Head: Sustainability Management	MAIN	\N
b9072a5f-f3eb-48b6-a4f7-2ab9e4c5852b	Iwan Abdurahman	iwan.abdurahman@toyota.astra.co.id	081514347731	$2a$10$zR2DIc4K5iOjrnDLAVhpqu00rcrgzoyIcaBW5DbVeHq3vxu2WZ6Ky		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.068787+07	\N	\N		Department Head: T-TEP Project	MAIN	\N
b86c9ae0-ae7c-4625-8267-dd7c374df405	Ardhana Wiranata	ardhana.wiranata@toyota.astra.co.id	081314969467	$2a$10$m8VoTgAnnr.BQ0nnb5vS3OtFjMwUEsOK./H0slffd1y1hHu36lkZu		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.069098+07	\N	\N		Department Head: Government Relations	MAIN	\N
dd9d770d-64e9-4c38-bb0c-60cdaa66dbcf	Jeffri Lianto	jeffri.lianto@toyota.astra.co.id	087774587799	$2a$10$KmJ1PLn5d40Mx9riNtlfNeqla7gX3.xLVrGR6b39bDS0YThk5o1ea		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.069248+07	\N	\N		Department Head: Corporate Planning	MAIN	\N
de887e94-9bd2-4168-81cf-da1e6c2871cb	Johanes April Candra	johanes.april@toyota.astra.co.id	08119910276	$2a$10$RmXNmmjfIxctRyDuZulqK.0h4gFAIjyLzDvNVcH32V.VMEduHt/2K		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.069378+07	\N	\N		Department Head: Corporate Legal & Compliance	MAIN	\N
4c9f3e8d-4b3b-429f-a81c-18aeeee4e275	Donny Adhi Yuwono		08161984626	$2a$10$kAvyqtI9ol/q0SQRQDjGeuvnbcyNqVekK/yglkTsO2URtIejmJ8Sm		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.069574+07	\N	\N		Department Head: C&A Planning & Development	MAIN	\N
6c27a818-4d32-4e07-a7c3-7ae320d00b3c	Takahiro Matsuo	takahiro.matsuo@toyota.astra.co.id	081119592487	$2a$10$9yUTXxlU/fbDSg47cNES0u1rvR4KI9Z82RfTR6eFue1YGsSwPjfdG		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.069832+07	\N	\N		Executive Coordinator: Vehicle Logistic	MAIN	\N
6255350e-c3ff-439c-85b3-e663c350eb13	Takao Matsumoto	takao.matsumoto@toyota.astra.co.id	081119592486	$2a$10$a0vXBek8kvtITKVQaqmeP.c7mhO5bGorL3Ifmh/WJyIzo/eWr/klK		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.069987+07	\N	\N		Executive Coordinator: Product Planning & Development	MAIN	\N
ab270fb1-9a86-4340-9969-65ae6b69ac9b	Ryo Numata	ryo.numata@toyota.astra.co.id	081119592489	$2a$10$KQ9FCPzBp6sG92EeW8y.medU2JJUzD8NRwFNYpX9yzy6.uzdOVGPS		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.070103+07	\N	\N		Assistant Advisor: Technical Service	MAIN	\N
cb77eae7-c628-4ec3-bb5a-3cd584346231	Soma kamiya	soma.kamiya@toyota.astra.co.id	081119592488	$2a$10$Inb0/0jX4Loul1njDaTCVuSuNsytNGlfc6h9A9I4ZgWJ9Qvuq0shu		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.070205+07	\N	\N		Assistant Advisor: Strategic Sales Planning	MAIN	\N
afa3b185-2806-4cd0-b81b-62d58bcb8082	Ary Hutomo			$2a$10$IX.sUhYi9z.3tWYoJQHbPul/e.c/2AcjL1t/dx7bGoH2W0JMTELhm		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.07038+07	\N	\N		Department Head: Bali, Nusa Tenggara, Kalimantan Area	MAIN	\N
c94cbb66-ecdf-45db-bf08-ad407eaab8c8	Didi Ahadi			$2a$10$ljdcvO5XW86zwRGUDrMxpu838RLd1rqQpe0zLutPQU6juQ1C204iK		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.071018+07	\N	\N		Department Head: Dealer Technical Support	MAIN	\N
1b75ff98-ac77-4b16-b038-20b0d72af65b	Shita Kurniawati			$2a$10$xbvoqxcaaE3b2juzAQinYu0VwPtppElmVWiO1QPPjcHHBiStXhA6i		\N	\N	Regular	Ms.	TAM	2024-12-21 17:12:07.071517+07	\N	\N		Department Head: DKI 2 Area	MAIN	\N
9164dbdc-645f-4817-b82b-799526508f8a	Fauzan Azmi			$2a$10$fvUuBRqqn5dmYJNNu/tBwuF60J.F/qxGWstqsyt1oXay/O5L1NIpa		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.072513+07	\N	\N		Department Head: Regional Logistic Operation 1	MAIN	\N
a30ae368-d85a-4416-a00f-b21bccbdd8b6	Stevanus Setyo Nugroho			$2a$10$B0MPwZQnR67TAefTtuROreZdqLTZ055xzSx6QIGWPWDCAycu1JOby		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.073069+07	\N	\N		Department Head: System & Infrastructure Development	MAIN	\N
e0c3c922-d220-4604-9db7-450324c52bcf	Yuliana Wijaya			$2a$10$PxFDdiVS7C3O9s/C2Th5heZGskzElvxwbUWRgbUDyjN.g3ov4fSfG		\N	\N	Regular	Ms.	TAM	2024-12-21 17:12:07.07333+07	\N	\N		Division Head: Mobility Solution	MAIN	\N
a60241d3-e17c-4d9c-9dc2-15b2783f1435	Resha Kusuma Atmaja			$2a$10$.3ealsXOxBvQsUq9WMHpPehnQ0CYf0Fuey7J4vEKj8PjnUeBpO8XO		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.073541+07	\N	\N		PJS Division Head: Marketing Planning	MAIN	\N
373be4df-f794-4d77-bc91-f7d77c6232a1	No Name			$2a$10$gMUl5EcQTuvDBmWY9kVOC.TvboDxOkFBL20XZMuJN0V8B7PCvnCjC		\N	\N	Regular	Mr.	TAM	2024-12-21 17:12:07.073711+07	\N	\N		Department Head: xEV	MAIN	\N
2af9e147-12e4-448b-ba8f-37a71567d5a6	Yudhi Kristianto		08121056027	$2a$10$NaEjUMSPpfVc8UvmjGH4ie8glgbwtKxJ60G9NF5cYe9mK8WnFyx5i		\N	\N	VIP	Mr.	TASTI	2024-12-21 17:12:07.073919+07	\N	\N		President Director	MAIN	\N
a74b07a7-f184-4833-b276-84cfa734eedc	Dharmawan Harlim		0817322000	$2a$10$pmppAy19bjlSYTKc/6U7H.4jgtw/GD4uYut6B1iXZ/aF4R4kqumKm		\N	\N	Regular	Mr.	TASTI	2024-12-21 17:12:07.074371+07	\N	\N		General Manager	MAIN	\N
984599c8-7df2-4a11-b9a0-86693c22c5df	Hengki Haryanto		081513577509	$2a$10$uQlf12hmXhHZZ7vesVZCd.UjDgzbHaTRqVyQ2V3iuIFh81ITuxpl.		\N	\N	Regular	Mr.	TASTI	2024-12-21 17:12:07.074583+07	\N	\N		General Manager	MAIN	\N
08cb3f29-a771-412d-838f-f5af9fbeca31	Isa Yahya		087883693960	$2a$10$p4zXw6z2/r0T3l2UhUK6a.ZnLS2J6TEA4T7Ae.53gWWYg.Seb0ksi		\N	\N	Regular	Mr.	TASTI	2024-12-21 17:12:07.087548+07	\N	\N		Deputy General Manager	MAIN	\N
94a71200-4bd9-416b-a9d2-73d67e9af963	Danny Yudhistira		081322809919	$2a$10$u0Swc8bPqf9olXttHyW5f.LE2tcFKentGkCyxbubHOevjfaa3mBXC		\N	\N	Regular	Mr.	TASTI	2024-12-21 17:12:07.088095+07	\N	\N		Operation Manager	MAIN	\N
3320a3b2-f19f-4f50-82a9-ce2998525577	Agus Riyanto		08121452000	$2a$10$fTv/VkLURobv/536hWl1JuLyQ/kp23xpTIkQU/xGU8KUd.ZKRJJt6		\N	\N	Regular	Mr.	TASTI	2024-12-21 17:12:07.088646+07	\N	\N		Operation Manager	MAIN	\N
aeaf4fa4-70d3-48d1-8b85-2a6177b8ca9e	Dimas Ibrahim Saleh Aska	dimas.aska@toyota.astra.co.id	08122039803	$2a$10$GnsezRlqsiYKhDdmPoNvBO.Z7Ow0PHCn1Z0Eq.TE7qrpJDY9.rqky		\N	\N	Regular	Mr.	TASTI	2024-12-21 17:12:07.089297+07	\N	\N		Department Head	MAIN	\N
ab9f04c0-4441-413f-8cd2-2f497422a54a	Shinya Kotera			$2a$10$u/U6tRKkPBOCeVplIDZ8f./2k4O3.qISOC5ZRwChzpTA7t4US6J.K		\N	\N	VIP	Mr.	TFS	2024-12-21 17:12:07.101912+07	\N	\N		GDCEO	MAIN	\N
3ba635d3-f1f1-489c-a6f9-9f898b103b8e	Higuchi			$2a$10$9OAh87Ayz0xtAu.i9iHfC.qcTMfjJ1BeMdWfPXhHmAPZjPB5RliIO		\N	\N	VIP	Mr.	TFS	2024-12-21 17:12:07.102273+07	\N	\N		DCEO	MAIN	\N
3c6021d9-5f9a-47ba-9acf-c71db0e7c34a	Hao Tien			$2a$10$MMhQrxH1sWyN/NrTm3MzIuiCUAfpxmvl6rkHIsJKMZg.5eqR1dizS		\N	\N	VIP	Mr.	TMA	2024-12-21 17:12:07.102507+07	\N	\N		Asian Region Deputy CEO	MAIN	\N
91c20ec7-c383-4417-be96-eba5b24cd16c	Iguchi			$2a$10$A0Py9nMYw1E.oKzuOi8uQ.2n4sQITh/tHefeETRioIw8WKNguEPu2		\N	\N	VIP	Mr.	TMA	2024-12-21 17:12:07.102665+07	\N	\N		EVP of TMA	MAIN	\N
65c3c060-d9ac-4ff8-8e38-c0b6520b9967	Sendo			$2a$10$GRw421SKJcPKMnD1I9Zar./5ctgLIjJwcYEwMf.0ndXsWd5gCVRGi		\N	\N	VIP	Mr.	TMA	2024-12-21 17:12:07.102836+07	\N	\N		EVP of TMA	MAIN	\N
dcf58e42-25a7-464d-aded-1481d9e4f3d8	Yoichi Miyazaki			$2a$10$sHptcoXaeu6n6cbt.VYVXO7RzeBeNkkTfzRXqFd4AybCCEEw8FMaa		\N	\N	VIP	Mr.	TMC	2024-12-21 17:12:07.103003+07	\N	\N		EVP	MAIN	\N
a70133d6-0d62-421b-ab2e-8255dff1c1d7	Masahiko Maeda			$2a$10$n/CYYqmXWtrVq82axiKoOeBMqGbcpcT.4Le93/UqKLECYxPnCw/uC		\N	\N	VIP	Mr.	TMC	2024-12-21 17:12:07.103151+07	\N	\N		Asian Region CEO	MAIN	\N
aad25733-68e6-4df1-982e-fd840f16f25a	Nandi Julyanto	080000000014@tdc.com	080000000014	$2a$10$7PNRqF5krqmj1bdMAoStmuwhVXJdUxVjMO./.eItmC/r4YIdob8te		\N	\N	VIP	Mr.	TMMIN	2024-12-21 17:12:07.103306+07	\N	\N		President Director	MAIN	\N
eee4cc3e-d757-47da-997c-b38ba6e5c1ae	Bob Azam	080000000015@tdc.com	080000000015	$2a$10$bJYRByzRJFJAGKMR2.nDcuPcQFJcUX.wbOV0Bo8qv7WGOQ2ej/yxu		\N	\N	VIP	Mr.	TMMIN	2024-12-21 17:12:07.103461+07	\N	\N		Vice President Director	MAIN	\N
84d3aaab-e02e-44c5-a5da-fd89e1b10645	Setiawan Hartono			$2a$10$B3CW2PoG4t0d8Pgw5t6dfeBT0WpnY3r/jab6giHBBqqVj0Rk7I0.e		\N	\N	VIP	Mr.	TUNAS AUTO GRAHA	2024-12-21 17:12:07.103709+07	\N	\N		President Director	MAIN	\N
9c08dd77-2296-4683-a219-27ae5e1a385c	Richie Setiawan	setrich@gmail.com	08117108129	$2a$10$z8loX1MlfIXhluFhZr0oWu.u5NHusMSnv0Z.MpzycCi7NKhNWVNDq		\N	\N	VIP	Mr.	TUNAS AUTO GRAHA	2024-12-21 17:12:07.103912+07	\N	\N		Director	MAIN	\N
0ac31070-1189-42b5-ade4-84f65f9b7ac5	Dian Saputra	diansaputra.plg@gmail.com	08117800029	$2a$10$ivdYOkkykWMXRRQuKVHobe7Y5lnsp8wddVcDWkHq3F6PlMWjbmkiC		\N	\N	Regular	Mr.	TUNAS AUTO GRAHA	2024-12-21 17:12:07.104051+07	\N	\N		Operation Manager	MAIN	\N
17672a47-3ba4-4f18-bac5-0ddc814332d1	Hadi Maryanto	hadi.maryanto79@gmail.com	0821-76673377	$2a$10$Di2okAzRdK.XhApCEoy8W.mIjJZfOhtLYwkzxwWFrHLKjCN0CxkLe		\N	\N	Regular	Mr.	TUNAS AUTO GRAHA	2024-12-21 17:12:07.104191+07	\N	\N	Tunas Auto Graha Palembang	BM	MAIN	\N
30d31381-fa44-4c23-993c-9109a02e7100	Zatra Ryan Ramadhan	Zatra_ramadhan@yahoo.com	0821-80944100	$2a$10$nQ7ichmuIz8hiFeGyHxhBuIbeyFhopMTvrOQb6ifH7g.dh6h2Lm8S		\N	\N	Regular	Mr.	TUNAS AUTO GRAHA	2024-12-21 17:12:07.104307+07	\N	\N	Tunas Auto Graha Prabumulih	BM	MAIN	\N
0a30d8f4-619c-4e37-a40e-eedc6006ba2f	Muhammad Topan Darmawan	Muhammadtopandarmawan@gmail.com	0852-73409000	$2a$10$gbkkOqIpODgsOdz3NXZ.U.DeQaQM/T.b9c4Ub7i6Av3C2rw/mBx/G		\N	\N	Regular	Mr.	TUNAS AUTO GRAHA	2024-12-21 17:12:07.104421+07	\N	\N	Tunas Auto Graha Lubuk Linggau	BM	MAIN	\N
a4629e1d-f027-47cb-9d4e-a65c8f4fbe4e	Ricky	ricky.tagplg@gmail.com	0898-4223-023	$2a$10$4fVp8GB7hYQ9amt06TRnaOtzhkD3r6KJ/7Jwqi.DhzrYJlyhMtzby		\N	\N	Regular	Mr.	TUNAS AUTO GRAHA	2024-12-21 17:12:07.104527+07	\N	\N	Tunas Auto Graha Palembang	SMGR	MAIN	\N
f4a8e9c9-dba6-444b-a2c7-7f121a26a5bd	Dwi Putranto	dwiputranto.tag@gmail.com	0852-73559890	$2a$10$kTM.Wh/aMH2Q1a49C9UlhOSmcmUHNob0/Ri8o8B88Ar9J.LdStnjC		\N	\N	Regular	Mr.	TUNAS AUTO GRAHA	2024-12-21 17:12:07.104639+07	\N	\N	Tunas Auto Graha Prabumulih	SMGR	MAIN	\N
f7ef58a9-c3ac-447e-9327-c6889c381142	Rudi Pitrajaya	 rudipitrajaya@yahoo.co.id	0821-33013399	$2a$10$WyOaugELWQFqjDqXijnw..kkwcU.lsxLJyWgzTPqfXjrCPU8uql7u		\N	\N	Regular	Mr.	TUNAS AUTO GRAHA	2024-12-21 17:12:07.104756+07	\N	\N	Tunas Auto Graha Lubuk Linggau	SMGR	MAIN	\N
90e31516-93f9-4125-b76b-ecffd4057c62	Rico Setiawan	rico.setiawan@tunasgroup.com	081808988080	$2a$10$vurrtbD2DUZTK.9mW9gF9.ONAlOB8Z0y/wbnBwypnIsFeMRqR2NyS		\N	\N	VIP	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.104864+07	\N	\N		President Director	MAIN	\N
202653eb-0ba4-4d05-aedc-d9614e541ac7	N.I. Permadi	permadi@tunasgroup.com	081808610079	$2a$10$qra5wOlRPJbpPJo7Y9hweetN8EPyFUSOLwrtRAPGeCYYuyFJhsVOu		\N	\N	VIP	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.104972+07	\N	\N		Director	MAIN	\N
a8dc71fd-dc16-42df-a883-0123be9a41a4	Ayak Christian	ayak.christian@tunasgroup.com	081808750008	$2a$10$Pc/fxMMIPTY8fCS3n/dJBeGQ6GvmD4XHF5i/sbqtYKHixHHOb2Cfa		\N	\N	VIP	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.105085+07	\N	\N		Chief Operation Officer	MAIN	\N
e58e6108-0a98-48b5-a366-77d2b2a7ff96	Andi Setiawan 	andi.setiawan@tunasgroup.com	081310353192	$2a$10$N3hMOtinlJhATc371vlx6uZdAPGfsgXmiQfAwp6BSX.rW.eSCTya.		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.105238+07	\N	\N		Marketing & Business Development DH	MAIN	\N
840f9bc9-58d4-4db5-8e01-404770f82f9f	Riyadi	riyadi@tunasgroup.com	08170112080	$2a$10$U6HPvjWcCNh8S.msJ0YcY.7lI5I4slr159d2008/LkSkcjIFjjTH6		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.105578+07	\N	\N		Service Operation Manager	MAIN	\N
899a1a10-4b43-43fa-a577-20b05fe632e0	A. Rheza Pratama	aditya.rheza.arp@gmail.com	082122306892	$2a$10$ZlXNUAvjjJlwBj5HInAy6u61vvNM0iAj9jNmXjDowe3RPLbdkv.YO		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.105696+07	\N	\N		Kaizen & Part DpH	MAIN	\N
b5bfd577-200b-4e8d-8cd1-86e08ef6505d	Winda Gustianda	winda.gustiananda@tunasgroup.com	081918198899	$2a$10$L6HhCgWJ8Rh/GMjfC.46we91Z1kgtcccp0tpKaEemvpFspq9YZm7y		\N	\N	Regular	Ms.	TUNAS TOYOTA	2024-12-21 17:12:07.105809+07	\N	\N		Customer Relation Manager	MAIN	\N
eeea795a-d275-4e22-b226-97e7405a238c	Rizki Gibran			$2a$10$vQeq16BeRLalPOWvPioPYOFWT4KsjgJ3ZiAO/dsk.yWPb9qGE/nyC		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.10592+07	\N	\N		HRBP Manager	MAIN	\N
068abbe0-72e4-4ff5-ac9b-772157efad6a	Edi Gunawan			$2a$10$p3S9O9uSQfCvRJzpQDEb.OlJxtoilOwEEj/A1LayTCujCCdz77ahC		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.106031+07	\N	\N		Operation Manager	MAIN	\N
3f6c158c-84b4-47d9-8475-494e5364241d	Ana Sudarna	dana46gs@gmail.com	082111153887	$2a$10$X2eYxaGGwlV44qTGGJ.q0.U/HsTxEgaBEIs.MguCfacYZ4SB2I5su		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.106144+07	\N	\N	Tunas Toyota Serang	BM	MAIN	\N
bc548dfd-f57d-48d4-be49-bdd12c1034e7	Dody Priyanto	tyt.sr.cilegon@tunasgroup.com	087871888188	$2a$10$eqRvRvDbb6drJUaA0MEm/eBu3GiWW910ZJ4ZaBD6Rqq5YpEc50g5a		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.106336+07	\N	\N	Tunas Toyota Cilegon	BM	MAIN	\N
15183b2e-ffa9-4f9e-ac30-6acaaee717ae	Triswanto	tyt.sr.tangerang@tunasgroup.com	081808756786	$2a$10$aSz8j5DD2yvtWphVul4a4O8fxeVWp1bBmqKqR1WrsoDcqzXBsN3xm		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.106451+07	\N	\N	Tunas Toyota Tangerang	BM	MAIN	\N
d380779d-7437-4930-900e-3db27c0aca05	Ronald Poerwonegoro	ronald.poerwonegoro79@gmail.com	08128663191	$2a$10$f9fdHdJwA8fVQ0a2MeQRPOZm8dadr1oBdrp5ooHoiuI/.8r8VjMIa		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.106583+07	\N	\N	Tunas Toyota Ciputat	BM	MAIN	\N
4ed962be-4e75-4e52-a567-0d4d0b6017ee	Jupri	tyt.sr.balaraja@tunasgroup.com	08118205929	$2a$10$x6wSVvFZFFJUyEXuhA4U6uFcPKrFly3STvW5PA2Fr/pA240pZU0xS		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.106738+07	\N	\N	Tunas Toyota Balaraja	BM	MAIN	\N
8786a38b-9869-42b1-965a-1f0ed5d82053	Syaiful Azwar	tyt.sr.dewisartika@tunasgroup.com	081808618800	$2a$10$XO3ZXtcxKBV6Jw8tFXEl5ORC/.5HkHOUERqXsi2gmk4F/642dSfyW		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.107012+07	\N	\N	Tunas Toyota Dewi Sartika	BM	MAIN	\N
1b3d6d43-ba16-402e-9245-36a9049b3830	Budhiono Santoso	tyt.sr.jatinegara@tunasgroup.com	087880900335	$2a$10$y.VGAFQ9v15l/LMlNDz.a.gAedsi8.OxwOauIvPAtjBZFa0Kk3YZC		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.107135+07	\N	\N	Tunas Toyota Jatinegara	BM	MAIN	\N
4a580d0f-aaaf-4186-9168-c9aeb96afe99	Daniel Daim	daniel.daim@yahoo.com	0818703077	$2a$10$wO1R9X0C2wZZEXKMjmiSQ.cVsGjxe7vhvHwG18qCSA01WEy3PLFV6		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.107277+07	\N	\N	Tunas Toyota Radin Inten	BM	MAIN	\N
9a80e4a4-e7c7-4349-96cd-7d35fe189651	Henni Hamidah	tyt.sr.bintaro@tunasgroup.com	08161422030	$2a$10$7F5ZJDJydP40HLeyg4kfiOXyTMvUjeQNpeRJQ/p5giY1oscRbssya		\N	\N	Regular	Ms.	TUNAS TOYOTA	2024-12-21 17:12:07.107376+07	\N	\N	Tunas Toyota Bintaro	BM	MAIN	\N
f80a1e7a-b6a9-4233-9f7c-6c29054ecf06	Darmawan	darmawan.toyota@gmail.com	0818814473	$2a$10$2zqZyfwcE/RbBNNjNKr4FOh1/UpWa3qlfYm5Fn4KSbDDt8cnXCq9e		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.107457+07	\N	\N	Tunas Toyota Kebayoran Lama	BM	MAIN	\N
146ee1e2-7291-49b6-a806-6439e8301c53	Dina Artika	tyt.sr.pasarminggu@tunasgroup.com	081386532222	$2a$10$SiuljeJmoAdLdWNZzUeKGeb7dheD86jNMPajwzchwa/DzENf4rl4y		\N	\N	Regular	Ms.	TUNAS TOYOTA	2024-12-21 17:12:07.107539+07	\N	\N	Tunas Toyota Pasar Minggu	BM	MAIN	\N
920eda00-6d42-4eb8-b2ee-e1a808cd7c77	Marcellus Suryanegara		081281215812	$2a$10$Q7PvrljbmUwpH3S7RvPml.52qcV3bzBM34xy94HQa0vc4dXiaAojq		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.107623+07	\N	\N	Tunas Toyota Hayam Wuruk	BM	MAIN	\N
9d39ebdf-5450-43a5-a4d9-8074b25d6fec	Bambang Hartoyo	tyt.sr.latumenten@tunasgroup.com	0817777287	$2a$10$sFpIukNHH2LmZoP69BeMO.rUtfFcSLwclwuG3ZsfOfZlkbje2FzmC		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.107704+07	\N	\N	Tunas Toyota Latumenten	BM	MAIN	\N
dad74cab-1a37-4420-b2f3-ab60011ea64b	Handhie Tjahyono	tyt.sr.jatiwaringin@tunasgroup.com	08170923996	$2a$10$rbEd4Fwep4zSblbmqapkcuvNji2SimalQ9lFQZIw4oqWyenomQdyK		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.107783+07	\N	\N	Tunas Toyota Jatiwaringin	BM	MAIN	\N
8ecf93a0-c279-406d-b89a-f722c7c68eec	Arioaji Gandhik	tyt.sr.bekasi@tunasgroup.com	081905163676	$2a$10$WARsLDDdKIK8JQZKuMJQb.qtV0s1bRYbtdBEGIIRKICqZC8j8St3q		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.107858+07	\N	\N	Tunas Toyota Bekasi	BM	MAIN	\N
e16518aa-68bf-4af0-bc36-13a806779f50	Andrias	apola16@gmail.com	081808756899	$2a$10$794WFjQZ5SYoFCkSlI4uzuTjlmH..juvLJOt35dFoAaTNdstEyIOa		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.10794+07	\N	\N	Tunas Toyota Cinere	BM	MAIN	\N
9f0b8762-f8a5-4753-a2d4-e10a0f1ea55d	Oktavianus	tyt.sr.gatotsubroto@tunasgroup.com	081806768080	$2a$10$fO5SGC/Xg7iBLty1N.E0su6NgslH.G04kYqVpjupfzREqLW0VRzLO		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.108017+07	\N	\N	Tunas Toyota Gatot Subroto	BM	MAIN	\N
5377b3cb-5ab8-4b1d-97cb-c10ca34ed628	M.Fajar Noor Syaban	tyt.sr.cimindi@tunasgroup.com	0811235973	$2a$10$2unsJ.HIHcR.q6d8aqSh..laRX459CzPWzCUjHmb0j3rdPvqXUgFG		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.108092+07	\N	\N	Tunas Toyota Cimindi	BM	MAIN	\N
c8edd765-3511-4b3b-b9f3-dcc1274f02f5	Ali Khomsin	ali.khomsin83@gmail.com	081389886517	$2a$10$UwL5w3yi1TmZdEREDXQ9MeABTM1idHzEqNKNYwbF6a7PGsX3mF1xy		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.108179+07	\N	\N	Tunas Toyota Bandar Jaya Lampung	BM	MAIN	\N
0db3b79b-12bc-4a1b-9ed1-4b50ecc7c3dd	Dendi Holius			$2a$10$pa2bUvxP0YKhuu9/AaKsxOsTFEDYAWtlT4n9w/HMQdHO4KbcCqrx.		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.108255+07	\N	\N	Tunas Toyota Kiara Condong	BM	MAIN	\N
1753e601-2cab-4b8e-8c71-4a9c4f9befb0	Risman Budiman			$2a$10$6ilCNzJ44AW3FdIOvhESLeRjfJtnvTG.iDTdgD42bX7Lvzde8Apwq		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.108333+07	\N	\N	Tunas Toyota Mampang	BM	MAIN	\N
2d6aa41e-3c80-4df3-a230-00f251b88a5b	Indro Yuwono	yuwono.j26@gmail.com	0811437826	$2a$10$D.a22t9MMp1j.08EAojvfOrk99YjemEHCxHJdD1jvkyDhFINHpR/m		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.10841+07	\N	\N	Tunas Toyota Serang	SMGR	MAIN	\N
462bb537-4fbf-4079-9b37-0519eb55e9f2	Sugiharto	tyt.ws.cilegon@intra.tunasgroup.com	087884349066	$2a$10$m9mfA3Z7IjWZsqGsU5dMauGfzv9ZsGjoKVqF/7na4ZdZThOvpilkK		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.108487+07	\N	\N	Tunas Toyota Cilegon	SMGR	MAIN	\N
d3c218b5-cb6b-4cb1-b3a3-9423f19b7676	Subo Kastowo	tyt.ws.tangerang@intra.tunasgroup.com	085647331654	$2a$10$wrhgLXQW3hOT3.CSf8HTlOc2GJxFvEqKZChn521pESqTJ6NANh756		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.10857+07	\N	\N	Tunas Toyota Tangerang	SMGR	MAIN	\N
f0c9122e-51a8-4976-b263-a13109c527fc	Novi Feryanto	tyt.ws.ciputat@intra.tunasgroup.com	081212341179	$2a$10$/MXVUraNUF0V62fKUvePb.P6hES5GNCu9rj8luVu1jawyGnf1rGFy		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.108655+07	\N	\N	Tunas Toyota Ciputat	SMGR	MAIN	\N
a70564bc-e642-416e-99bb-982c3e764147	Andi Priyatno	tyt.ws.cipondoh@intra.tunasgroup.com	08569006169	$2a$10$aUBv2kK0B5o9KyuGO1SWk.LuqIIOD4wBNyEb4L2E.9/o8Ism24mUS		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.108732+07	\N	\N	Tunas Toyota Cipondoh	SMGR	MAIN	\N
a356265f-0377-45e9-b09e-fa69f8b07957	Anton Bahtiar	Bahtiar.anton02@gmail.com	081906307592	$2a$10$fRGu1dONVML6xSw7jDJH5.fbpEMvi0Ch1hEMJDcSJJASp./RAffhe		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.108809+07	\N	\N	Tunas Toyota Balaraja	SMGR	MAIN	\N
ea35900d-6326-49fa-869f-1ceca32c89b9	Warsino	tyt.ws.cawang@intra.tunasgroup.com	087887939777	$2a$10$LeR4D2.UhV62N6ykcXkn8OLSgElou5wky957MCqJOb5IgxT6pmTEK		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.108888+07	\N	\N	Tunas Toyota Dewi Sartika	SMGR	MAIN	\N
d5cd83ff-07cd-483b-8a51-648820b00159	Hajat Sudrajat	tyt.ws.jatinegara@intra.tunasgroup.com	081284952935	$2a$10$6tdCwU9WAj0GT9LYUhwd1u7k9aNyKfHPzAjfXLsxisb/nodNT/Tyi		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.108966+07	\N	\N	Tunas Toyota Jatinegara	SMGR	MAIN	\N
72a504a0-e236-4bc6-a272-066761ac752d	Mardiyanto	tyt.ws.radininten@intra.tunasgroup.com	0818403997	$2a$10$DUKjEf0.0mSjo4YG6.4s1ODTonZ93pwtd9YLHQxtPgAZZc2si6G6S		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.109044+07	\N	\N	Tunas Toyota Radin Inten	SMGR	MAIN	\N
d12f80c0-de74-4f9f-88cf-962c9dd42595	Achmad Faisal	tyt.ws.bintaro@intra.tunasgroup.com	081212125393	$2a$10$u0slIsIhzYY0a2/qhO4KNuZ6SGyJZc1zrQAL5zRw7JdDcaVkR9JH.		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.109122+07	\N	\N	Tunas Toyota Bintaro	SMGR	MAIN	\N
d4af4a6a-6339-4076-b1d5-8c57767186c9	Wilheimus Kado	tyt.ws.kebayoranlama@intra.tunasgroup.com	087832612253	$2a$10$Yi1ir10P7tb04bePszysFuZKErNKfsG6MYAuAVe3qM0hH1xJ1j/xC		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.1092+07	\N	\N	Tunas Toyota Kebayoran Lama	SMGR	MAIN	\N
acfb441d-91e3-4d27-853a-e4305f1a4a03	Aji Prasetya Nugraha	tyt.ws.mampang@intra.tunasgroup.com	081333152182	$2a$10$jvyy0UUWo7eG8CsWTMNYdOZhsCajZejq89rsmZ5vEk5Afs9e3NusO		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.109278+07	\N	\N	Tunas Toyota Mampang	SMGR	MAIN	\N
d54a7fc8-2a40-4634-98ce-928bf96ab427	M.Sigit Yulianto	tyt.ws.pasarminggu@intra.tunasgroup.com	087789008141	$2a$10$L4GgTSX3AOu7jG1OQ47z3OpemrRSlGIIrdw5r6wFDdxA.HfUHAGOC		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.109356+07	\N	\N	Tunas Toyota Pasar Minggu	SMGR	MAIN	\N
274e900e-e03e-4600-9fdb-aaae7827c1d5	Amrullah	tyt.ws.batutulis@intra.tunasgroup.com	081703892208	$2a$10$9BdkXlRapSSg3p6/tH/cpORrmVf2aw.oaoqs3PGwivoqrr/l/OJrW		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.109433+07	\N	\N	Tunas Toyota Pecenongan	SMGR	MAIN	\N
27adc29b-03fe-4084-9306-0f3ccbf8e521	Asep Kurnia Permana	tyt.ws.latumenten@intra.tunasgroup.com	081299227671	$2a$10$Ab207vUwdIfjg2mN6.2reO13JEUaCx5W0oyrmj0Cw/VB31mFFumZ.		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.109511+07	\N	\N	Tunas Toyota Latumenten	SMGR	MAIN	\N
c39b5e73-ce7c-4848-8dbd-dc3a82d480f2	Toto Kartono	tyt.ws.jatiwaringin@intra.tunasgroup.com	085771292382	$2a$10$I3LP8tl2Ap5Tv/5Yd1P51OI9OoqFR2mROmM9PNyWHFIdEbpZ2KuVW		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.109589+07	\N	\N	Tunas Toyota Jatiwaringin	SMGR	MAIN	\N
02bae530-d4a5-4924-b048-c9dee7115256	Sumardi	tyt.ws.bekasi@intra.tunasgroup.com	081289012560	$2a$10$wlEDYBT0aUn5KCr0oPxyPO/eY2Tk6/rtyCJY3ZGWmunqdQsxujULi		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.109666+07	\N	\N	Tunas Toyota Bekasi	SMGR	MAIN	\N
90ce1176-9995-4933-b401-59bbc4772b2b	Edwin Prihadi	tyt.ws.cinere@intra.tunasgroup.com	081289012560	$2a$10$Lj69lWPHAJokKPaPwjGYOeogQBSkdPjbdow2sFDmO.fL9lE4/kTGe		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.10974+07	\N	\N	Tunas Toyota Cinere	SMGR	MAIN	\N
e8daf778-cc80-4eca-b2a1-434554e5e464	Reza Agung Andrian	tyt.ws.gatotsubroto@intra.tunasgroup.com	085692913126	$2a$10$rFYu5h5zdS1907b3YK5p0ui/Kj3f60UsVH.QnzD014QBvjN1KRE9G		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.109816+07	\N	\N	Tunas Toyota Gatot Subroto	SMGR	MAIN	\N
ac022a6e-911f-475d-9ff0-f4cedc254779	Lely Prasetyo Negara	tyt.ws.cimindi@intra.tunasgroup.com	082129296868	$2a$10$LmiHWO928hb0cgH6hV04OOnGNN3fFZ6erizcK6DtdTc6IKEZwjU32		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.109894+07	\N	\N	Tunas Toyota Cimindi	SMGR	MAIN	\N
5285dabf-0ae0-465a-a872-6f78dae8bdf6	Bogy Firman Saputro	bogyfirman@gmail.com	081330035332	$2a$10$RxZoBmuiCqcYHr9Zmf5Hb.tW8s9NwQf5tlg/lMUPIQ9XIVkmv7p0.		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.109973+07	\N	\N	Tunas Toyota Kiara Condong	SMGR	MAIN	\N
5f90ab15-de2a-4f95-9988-b7b01de623d4	Riyan Eko Prasetiyo	riyanekoprasetiyo94@gmail.com	08127343346	$2a$10$LkvQ06Fnkxo3lxdT7sPaZe5CBY84.uugOPAQAB8YBpG4T3hZJXzby		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.11005+07	\N	\N	Tunas Toyota Bandar Jaya Lampung	SMGR	MAIN	\N
83c548d9-bc4e-4e4b-8c3c-2ffeac6cdf98	Wahyu Dewanto	tyt.ws.cilegonbp@intra.tunasgroup.com	087884349066	$2a$10$kMqH1uvWhvTNlb11hyg13u3ybuVFcP218/h.9jWwtxbZQ1WkcJfGq		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.110127+07	\N	\N	Tunas Toyota Cilegon	SMBP	MAIN	\N
fcd37da6-c623-467a-b5e5-722cc5fe78c4	Ahmad Fauzi	tyt.ws.bintarobp@intra.tunasgroup.com	081212125393	$2a$10$rC/RDjoaR6j7E9ZxeBxI9u3cVb9lgC78XDJy.U7NBWKOW5ji7vWBW		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.110204+07	\N	\N	Tunas Toyota Bintaro	SMBP	MAIN	\N
541d1130-effa-4ffe-a551-211f3aca8255	M. Pirli			$2a$10$fmWz7fy2rJH5iHmI5tvh.esfcejiC2KlFRHrMOkU94X3yeBqzcyCS		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.110281+07	\N	\N	Tunas Toyota Cakung BP	SMBP	MAIN	\N
6af9460f-3159-41b8-b938-7d4ec5ce271a	Budi Kurniawan			$2a$10$ykZ4vq7gNgCpAK2IuURTdO479kOLze6/oCpQQwV284E8OaQ0qW3Qa		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.110359+07	\N	\N	Tunas Toyota Radin Inten	SMBP	MAIN	\N
49e4537c-9146-4426-a849-0eb0e068ab02	Anton Setiawan	anton.setiawan@tunasgroup.com	0818988080	$2a$10$kb1m1LoSgaq2jDGhZXO3dOYZKCeL5rNKBBvv0r7OoQZPWOxAB4NOK		\N	\N	VIP	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.110437+07	\N	\N		Commisioner	MAIN	\N
4d3422c2-0eff-466c-b9d8-4d5ed49bbef6	Teddy Haryadi	haryaditeddy@yahoo.com	0811222299	$2a$10$VXPkyucfUWnaw31WpD2W9uJV1GZjFOEciPjkvoet/FQYI2f6ee3xW		\N	\N	VIP	Mr.	WIJAYA TOYOTA	2024-12-21 17:12:07.11063+07	\N	\N		Director	MAIN	\N
202d3a08-504d-4070-b9c9-5768b5733e78	Dendy Wardhana	dendyw.wijayatoyota@gmail.com	08157100878	$2a$10$ZIiyP.OlMm9CNgVyzySQ6OZxjY86.amX/CY/UFje/gAShwmPfwRV2		\N	\N	Regular	Mr.	WIJAYA TOYOTA	2024-12-21 17:12:07.110712+07	\N	\N		Service Operation Manager	MAIN	\N
b48d44b1-b9af-41e4-b2e5-13dbd69cec99	Rudianto	rudianto.toyota@yahoo.com	0811208722	$2a$10$rXUkM1swhpcQZxFIkO8LHeEvAh/QIZkudqn.TSN.z/4i31JNabUR2		\N	\N	Regular	Mr.	WIJAYA TOYOTA	2024-12-21 17:12:07.110797+07	\N	\N	Wijaya Toyota A. Yani	BM	MAIN	\N
4eb9f625-f64a-4352-b32c-77c31cc1e62f	Jody Bestaman Hitardijaya	jodywijayatoyota@gmail.com	08112297888	$2a$10$zAAgPtCTN7CsAImvRxHjSuTqJ5UrqNaZr1R3B8SvD9x8F4CKMFQVq		\N	\N	Regular	Mr.	WIJAYA TOYOTA	2024-12-21 17:12:07.110877+07	\N	\N	Wijaya Toyota Dago	BM	MAIN	\N
f91eb3a0-b12b-4b97-938f-3cc15580398e	Wiwik Widianarko	wiwiktoyota@gmail.com	08122384945	$2a$10$H2TaH6N4J65Sk8Fv/ZoHVOg4PnEoZBVURECXlw59oS8XvMcsii1pu		\N	\N	Regular	Mr.	WIJAYA TOYOTA	2024-12-21 17:12:07.110965+07	\N	\N	Wijaya Toyota Padalarang	BM	MAIN	\N
7549e0ec-cae7-49c0-8168-bce21349ec2a	M. Fahmi Basri	fahmibasri66@gmail.com	081214615999	$2a$10$ESTO6vRenc141aA3R9xTHOj4zmluMoHu8WYv2YsjdmeBQ/XdCt266		\N	\N	Regular	Mr.	WIJAYA TOYOTA	2024-12-21 17:12:07.111044+07	\N	\N	Wijaya Toyota Subang	BM	MAIN	\N
c114b845-aaa2-4ae5-a497-2c69474106fd	Ahmad	ahmad.wijayamotor@gmail.com	08121495972	$2a$10$O29vUwkfGpe3WKzv8jmmZOXz/8GsmZ3wgkK3QffTwLRzSQUaKSbie		\N	\N	Regular	Mr.	WIJAYA TOYOTA	2024-12-21 17:12:07.11112+07	\N	\N	Wijaya Toyota A. Yani	SMGR	MAIN	\N
069fb314-cbc9-4c84-bb39-9faf76bfd418	Endi Suhendi	suhendy.endytea@gmail.com	085840035270	$2a$10$3dg/1dzv5PlUPQ63ZJVuuew0jWPV8hJmYEb.0TT3k4hN94NhywbaO		\N	\N	Regular	Mr.	WIJAYA TOYOTA	2024-12-21 17:12:07.111198+07	\N	\N	Wijaya Toyota Dago	SMGR	MAIN	\N
a1289265-5598-4f68-b071-21357a12f875	Suhendar Ferdiana	ferdianasuhendar@gmail.com	082120888222	$2a$10$1aHIvxOoh93Nmb8D1BAmUOHeT1xnn8Sbvh9xxGnyKJE94C5QYdLNG		\N	\N	Regular	Mr.	WIJAYA TOYOTA	2024-12-21 17:12:07.111312+07	\N	\N	Wijaya Toyota Padalarang	SMGR	MAIN	\N
58edbf42-43b5-457c-941d-e6d7f91e8195	Sunarta Ruhiat	sunartaruhiat.wijayatoyota@gmail.com	085321660123	$2a$10$.ilgZnjZnQtXuL3BvvLJKOjrBX3GlN8YHB2UHRJR6ZXw6dCccdOO.		\N	\N	Regular	Mr.	WIJAYA TOYOTA	2024-12-21 17:12:07.111448+07	\N	\N	Wijaya Toyota Subang	SMGR	MAIN	\N
7afaf3e1-d0d9-48b9-a262-4b12c1a4b939	Stephen Halim	stephenhalim@hotmail.com	08119300917	$2a$10$gDiy/6Yr9LOqTofoRwpwueqKdnLzcldIEmAD6DgWMIbiUE3D7f2xa		\N	\N	VIP	Mr.	WIRA MEGAH	2024-12-21 17:12:07.111567+07	\N	\N		President Director	MAIN	\N
55754c96-6d51-4648-8a5d-11f4dfe42ede	Feilina Tanzil	feilina.tanzil@gmail.com	0811510027	$2a$10$js.FpLFuqHHIy4DIHNGnPe.f08AlxBH7Q1jZJ341xUlThZsJY9ALq		\N	\N	VIP	Ms.	WIRA MEGAH	2024-12-21 17:12:07.111702+07	\N	\N		Director	MAIN	\N
129dc639-6153-42ee-96b1-0e079ef4c4a8	Hasbullah	hasbullah.ir@gmail.com	0811500323	$2a$10$0u7ZMTkgbwZXVDZPZ4IIjeIh2RAhL1UmjNksMmNgu6aX76.vJGlSu		\N	\N	Regular	Mr.	WIRA MEGAH	2024-12-21 17:12:07.111812+07	\N	\N		Service Operation Manager	MAIN	\N
7979fd16-84ea-4870-b764-5d84a9098db9	Haris Chandra	chandrawiratoyota@gmail.com	081348727888	$2a$10$zJQh8TeilASqGr1UiBMTpO9PrF76uA775raeYKWEQ6YtBouHupy1q		\N	\N	Regular	Mr.	WIRA MEGAH	2024-12-21 17:12:07.111936+07	\N	\N	Wira Megah Palangkaraya	BM	MAIN	\N
71644bbc-c1a1-4f2f-b573-b578ed1d828d	Stephanus Tjuatjadinata	stefanus2423@gmail.com	08125113888	$2a$10$or0SlhBwL7lJFf3JQrl0Y.tIl6URKeHqvCBiTytCWYBYbbKilpxZW		\N	\N	Regular	Mr.	WIRA MEGAH	2024-12-21 17:12:07.112064+07	\N	\N	Wira Megah Banjarmasin	BM	MAIN	\N
cdf2c28c-3e15-4f54-89df-7c0a74e5b672	Hansye Eduard Pantow	hansyepantow@gmail.com	0811520011	$2a$10$iL38yCQHHGctKiEYtJxttev3E3U6eUua/zMhiYWoQ1AX0iNGjKoze		\N	\N	Regular	Mr.	WIRA MEGAH	2024-12-21 17:12:07.112184+07	\N	\N	Wira Megah Banjarbaru	BM	MAIN	\N
79256411-54c1-438c-a063-8137109f2683	Jumadi Seman	jumadi.flash@gmail.com	085781780111	$2a$10$qiW7IhE6A.TCYNow2UkpJePcNCeh7qQuVVqaQGknkgVLOOrzq.a0O		\N	\N	Regular	Mr.	WIRA MEGAH	2024-12-21 17:12:07.112305+07	\N	\N	Wira Megah Palangkaraya	SMGR	MAIN	\N
5e71a448-760f-45c2-9388-3a00e93a9ed1	Hendri Setiawan	hendrisetiawan706@gmail.com	08115195100	$2a$10$7Ll0TBXGkOmiihou2BkaK.ABXw/09Ux7Hi47k2V0Nkxuf.wWU7sm2		\N	\N	Regular	Mr.	WIRA MEGAH	2024-12-21 17:12:07.112415+07	\N	\N	Wira Megah Banjarmasin	SMGR	MAIN	\N
575ee9d3-0eec-4a5e-abbe-4b3896f68eab	Muhsinin	muhsinin.tyt@gmail.com	08115000878	$2a$10$p2iqJ1fcs6xf4/hUTwPgcOA4Ry41HiXgit9gRfTrnXKZ55Nk4KNqy		\N	\N	Regular	Mr.	WIRA MEGAH	2024-12-21 17:12:07.112531+07	\N	\N	Wira Megah Banjarbaru	SMGR	MAIN	\N
e1ef2bca-2546-4794-a298-23e7f15806db	M. Sugiannor	sugi.wmpbjm@gmail.com	085101769485	$2a$10$G2RBsmBdiPPt1ngzl1q66.UDb.ZxEpl3D2qv0k1ScvFAltAEDNSJm		\N	\N	Regular	Mr.	WIRA MEGAH	2024-12-21 17:12:07.112655+07	\N	\N	Wira Megah Banjarmasin	SMBP	MAIN	\N
cae0e5c9-60a4-458b-b4f7-5d589fa98d07	Danar Hasmoro	danarhasmoro@gmail.com	082260344434	$2a$10$Iij8oD1TNYYR8lfHF8wV9O6e2lgmEab52S8sii5hMyWUM4u36RaJO		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-21 17:12:07.113225+07	\N	\N		Sales Manager	MAIN	\N
56ce20d2-6e2b-4582-b548-78a6caeeeb50	Anny M Sumampouw	anny.m.sumampouw@gmail.com	081322775757	$2a$10$aNkngei7HJq2hBSBuXd80eAoyHVwORnmkMtauwtaGJAid6q.Suixm		\N	\N	Regular	Ms.	ARINA MOTOR	2024-12-21 17:12:07.113947+07	\N	\N	Arina Parama Jaya	SMBP	MAIN	\N
cd2085e6-5444-40c3-a7ab-1abe0271caf9	Fernando Gunawan	ferry.guna1@astridogroup.com	081299996848	$2a$10$NPOpc04tsYIZSq8/KVkfsummN8W0aIoVeGvcEAQ14uaz.l9aD61DG		\N	\N	VIP	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:07.114068+07	\N	\N		President Director	MAIN	\N
dfe17170-0f83-4a99-80d1-dedcb401e435	Budi Antony	budi.antoni@astridogroup.com	0811941739	$2a$10$yq1dJyc3xifZv1Y9NL8C4e77VvarlGVJ1UiRQYL8fYox2fe9MIuTu		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-21 17:12:07.114185+07	\N	\N		Operation Manager	MAIN	\N
fa3de1d1-b743-4752-b382-81ea83731df7	Suprayogi	suprayogi1@tso.astra.co.id	08123388892	$2a$10$fjin28AVzA2nk.gIyoBeYuRmyxcSs5TJxnChCveDVrpIbxfmaqI8e		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:07.114299+07	\N	\N		Senior Area Business Manager/ BM	MAIN	\N
f49d5837-00b9-463b-9b49-d53c368d8a79	Djojo Purwono	djojo.purwono@tso.astra.co.id	0816530949	$2a$10$AtqJKWG/7CihWOegKTc9DOyatQLYaVD6dtC/UagV/goROlWTWMHdq		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:07.114407+07	\N	\N	AUTO2000 Manyar Gresik	BM	MAIN	\N
fd22cbf6-6ff4-4609-8c7e-6348e2be476f	Tony Kusharjono	tony.kusharjono@tso.astra.co.id	08155905080	$2a$10$vEGTCtH4NK7m7zRsLfZsMe9AmVikXHe56fd/W2mgBIZ3qYi1fEB7y		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:07.114515+07	\N	\N	AUTO2000 Waru (Dyna Outlet)	SMGR	MAIN	\N
d1c21ae5-333d-4a51-a940-27b9656fa370	Erwin Tubun H	erwin.tubun@tso.astra.co.id	08161373856	$2a$10$pxnnh8bMAPtXrPuSYeQPhOOfeBgjguC7Dg3CAE63iyh5CagyYRE2m		\N	\N	Regular	Mr.	AUTO2000	2024-12-21 17:12:07.11462+07	\N	\N	AUTO2000 Sunter	SMBP	MAIN	\N
4f751297-774f-43b9-a646-c96bcd07a5c1	Hendra Widjaja			$2a$10$4yeR0FfJHCyKJ8PRQXtt5OoKG4wI0V.ZtuP/zqKxh.vUU9Os9XP46		\N	\N	VIP	Mr.	INTERCOM	2024-12-21 17:12:07.114749+07	\N	\N		Director	MAIN	\N
b8b0315c-4b7a-4294-a5d7-f9ea912f3847	Ruly Adinatha	ruly.adinatha@kalla.co.id	081334307777	$2a$10$3XGczdrjv5wSaeXTo9ajUeMVm9Aapiz0iRCxcHLw8.UhMsxYJsPU6		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-21 17:12:07.114875+07	\N	\N	Kalla Toyota Urip Sumoharjo	BM	MAIN	\N
de25d0cc-bbbf-45a7-af45-c61b9e3e5c57	Aan Wijayanto	aan.jogja83@gmail.com	081802462617	$2a$10$Z3tbJLBy2i4UVNeNIXI4OOLCtIFUPmvcCMeF3uk8tqhxWqH1VJZfW		\N	\N	Regular	Mr.	NASMOCO	2024-12-21 17:12:07.114996+07	\N	\N	Nasmoco Karangjati	SMGR	MAIN	\N
e0cd5957-da2c-49f3-b261-d2426dd21b62	Agus Prayitno Wirawan	080000000007@tdc.com	080000000007	$2a$10$2DgKNyjXGQCK.nPastHeS.aNZxshO9D4tOG0VrGDdIOPpX29ZEbeC		\N	\N	VIP	Mr.	TAFS	2024-12-21 17:12:07.115135+07	\N	\N		President Director	MAIN	\N
0b9000b5-52b4-4ad2-a460-848d8974571a	Hiroyuki Oide	080000000019@tdc.com	080000000019	$2a$10$dQ9b26c2EN65hN63LI.X5.mhJvtMdv0uJ9TW9KKAVh66.a1KXPRia		\N	\N	VIP	Mr.	TAM	2024-12-21 17:12:07.115258+07	\N	\N		Director	MAIN	\N
aee7480d-ab57-465d-b71a-33f8d6fbf692	Agus Wijaya	tyt.sr.cipondoh@tunasgroup.com	087877619898	$2a$10$FI4khAVX6pCrJDN8zVefcOy5GmHiVXniMFADaO.Vs0.f3ZxYO6TKm		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.115404+07	\N	\N	Tunas Toyota Cipondoh	BM	MAIN	\N
056b11df-7618-4eab-b06f-cd2eaf1b0c4e	Ibnu Cahyadi	tyt.sr.mampang@tunasgroup.com	0818685121	$2a$10$aonVKpXxt1fm6gMT8QGEtuEAVl/q4GsMwTgCZ2SLU14cq6ZV9fCB6		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-21 17:12:07.115676+07	\N	\N	Tunas Toyota Pecenongan	BM	MAIN	\N
36842942-6342-4e68-8ef7-b56bb903df37	Lutfi Ardiansyah	lutfiadmin@gmail.com	08111133	$2a$10$mXXUq2c24Cc.ij4rHb5nVuH3JEwgRDd.8YioF/2i0ZORgtWHv4hIi	TREECLOUDS	Jakarta Tyt	\N	SUPERADMIN	Mr. 	TREECLOUDS	2024-12-21 16:38:53.222745+07	\N	\N	\N	SUPERADMIN	MAIN	\N
96f83b69-262e-41ac-9f30-9c06d4e6e7df	Sonny Hithardi	sonnytoyota@yahoo.com	0811222221	$2a$10$yaXy8ObM9xskY2LPINBE9uYcDLaZ5fyrlroNRHLq9W25dcN1ZZFoC		\N	\N	VIP	Mr.	WIJAYA TOYOTA	2024-12-21 17:12:07.115794+07	\N	\N		Director	MAIN	\N
d1e651ae-109a-43ab-8da7-111d1ce59a65	Lili M Kurnia	lili.wijayatoyota@gmail.com	081220001111	$2a$10$yV6EI1EEIUQMhtqlkak.ZunTiWvLsB8V3c10Phj1B6qQXdXzGTqDS		\N	\N	Regular	Mr.	WIJAYA TOYOTA	2024-12-21 17:12:07.115898+07	\N	\N		Operational Manager	MAIN	\N
dbc2dbf6-b817-4c13-9d2a-d396be64901f	Danar Hasmoro	NA	NA	$2a$10$KUl/vOhXYiA42a8ITNrjxO0COnAWGD34G2BpvYAcJtHLp1sETSOPO	\N	\N	26e2a41c-a827-4905-b233-1322eb9e493e	\N	\N	\N	2024-12-21 17:12:07.582923+07	\N	\N	\N	\N	SPOUSE	\N
beaf1c95-c950-4e71-9342-7d8f156d0d25	Moch Taufiq	NA	NA	$2a$10$nZbPlz/TLSBp/cdiw.sOaOHJRMjN2bqSDuApoN/2ldHXKp92.pbK2	\N	\N	3a41ef76-6486-4cf7-8cf2-f394da264472	\N	\N	\N	2024-12-21 17:12:07.583194+07	\N	\N	\N	\N	SPOUSE	\N
ab251a02-13a1-48d7-9b28-af4116afd8f8	HENDRA EFENDI	NA	NA	$2a$10$kvo2iLiCUhTcHM48BlHjq.Z.HplJdorlzXtBV5cI5fgw5qk14wq4.	\N	\N	3bf679c6-15b1-429e-9085-92b5cf4ce4b9	\N	\N	\N	2024-12-21 17:12:07.584753+07	\N	\N	\N	\N	SPOUSE	\N
5f5793ea-9b2b-4b8f-b1c5-8cf101276e90	ANDIKA, I NENGAH	NA	NA	$2a$10$uTxtY6LCB1K9zRJ0mpKdsuFstEZA.DwC008kofbnZgcDocsKhIIgC	\N	\N	341649b7-2192-4a87-90fd-bc7454c54735	\N	\N	\N	2024-12-21 17:12:07.584888+07	\N	\N	\N	\N	SPOUSE	\N
0c214226-7c8d-4202-9e9b-7db455773841	BUDAYASA, I WAYAN	NA	NA	$2a$10$bmHtZVAOOxnh5WyH1rVJxeMXt2.1e69YK6V2G4KQg8oW8r1oxg116	\N	\N	57b2693a-b284-4cfe-9dc7-084e81db6b66	\N	\N	\N	2024-12-21 17:12:07.585031+07	\N	\N	\N	\N	SPOUSE	\N
6deb87ed-915a-4964-a63b-51b851df844c	TENA, I WAYAN	NA	NA	$2a$10$HW1XSzFNa2hfFmnf2HXOxuRgdgCEDq5AQAjUoBTiFAwEgnoHqyLdS	\N	\N	17a6d509-2d2f-4118-bc29-6e525edf0e2c	\N	\N	\N	2024-12-21 17:12:07.585161+07	\N	\N	\N	\N	SPOUSE	\N
bea28cf5-1436-4351-871d-9182940e3f61	KATMO	NA	NA	$2a$10$Ki4XdcYR.41VxUSmrbrZje9mc1DslLdWW4E.V3a865Zkxp6dDwgTK	\N	\N	cb25a5e6-bb87-458e-9413-3769ae55b90c	\N	\N	\N	2024-12-21 17:12:07.58527+07	\N	\N	\N	\N	SPOUSE	\N
9d32dd83-c021-4a12-9b88-50830d4d374f	ERMAN	NA	NA	$2a$10$m1vZGJIXurpRWz7uG0OriuuKx9l5e4NA8Ua4xfSD4bSxAuwXJk7YS	\N	\N	fccc2feb-e5aa-4031-a10e-ca3969c44cf5	\N	\N	\N	2024-12-21 17:12:07.585374+07	\N	\N	\N	\N	SPOUSE	\N
ba4d5bec-8d00-48a4-ba6e-fbdaab9ac369	DASEP	NA	NA	$2a$10$dbtChW9uNcPQwr/Dl/RW4eeZ6dcqOzJRj.t76yCor5SUHKIYWGPgC	\N	\N	3b833ed1-9891-49c0-97f6-6a14b2a77de9	\N	\N	\N	2024-12-21 17:12:07.585497+07	\N	\N	\N	\N	SPOUSE	\N
57e661de-3d1b-4f18-b4d2-cd168c6d1575	ELFINDRA EDYSON	NA	NA	$2a$10$fRzp3kjODR2Fjv3eeDs/P.ZZHSbYC4SGX5kX4VLzsC3..N.rfMXYu	\N	\N	7e4ad7ac-d89f-486b-9025-cf88c8d124ff	\N	\N	\N	2024-12-21 17:12:07.585603+07	\N	\N	\N	\N	SPOUSE	\N
8694b0e2-5bb8-4e13-94d5-ed84e58048c2	EKA IRWANDI	NA	NA	$2a$10$Zt1beNcIt8rRF0j8x9zUau2SFoFr5SxsXbHi.pKuKim9GHBr12tYe	\N	\N	742a006d-fd3f-47f3-a6b3-31c045327b00	\N	\N	\N	2024-12-21 17:12:07.585713+07	\N	\N	\N	\N	SPOUSE	\N
2abcaf10-bfbb-47c2-9122-5bf0b6938c54	DENNY FADHEL AKBAR	NA	NA	$2a$10$VeDPp6L8HwSefRestmQP4u6AQv0n4FL8llLb0xP31GsoNcZGkMC.6	\N	\N	d41ccc20-1865-4ea6-8e01-4349033b522d	\N	\N	\N	2024-12-21 17:12:07.585827+07	\N	\N	\N	\N	SPOUSE	\N
b85b2b1d-ee85-4212-8cbf-75697573abb3	YANTO SUARDI	NA	NA	$2a$10$FZ9atWP1dvdQVOM6ClrTJe9AU3Lk.V8Ck3yUH.V/h5RqGsooV8Dn2	\N	\N	466829f8-b2c1-49d6-b38e-0e5514492950	\N	\N	\N	2024-12-21 17:12:07.585949+07	\N	\N	\N	\N	SPOUSE	\N
5c9bea07-b90a-4576-8ba5-cd574d79d68b	HENDRA SIMAMORA	NA	NA	$2a$10$1HnVTxgRWu7Kxx5shf9KVupV17j3GrdhxIQ3vg6UYu2ygaZnvSmYW	\N	\N	6a64cea3-d68e-4b22-aeb9-c896e8b4a05e	\N	\N	\N	2024-12-21 17:12:07.586049+07	\N	\N	\N	\N	SPOUSE	\N
cd97c8d9-783e-4222-9710-7969baf9e81d	FUAD DIANTO	NA	NA	$2a$10$q7R0thYOowvyIvRt6DY8dejwZKkW3hRrk5rNy8934m8M9LXN5RmDm	\N	\N	67f88a10-c8c9-4fe0-991e-c6e7ec0ac4a2	\N	\N	\N	2024-12-21 17:12:07.586152+07	\N	\N	\N	\N	SPOUSE	\N
3835f1ca-32ce-4661-92ec-97bc43564b94	FREDDY YUNAND S.	NA	NA	$2a$10$mkLIrx/xlC/eyEX19lWiN.FregNt8PjJoT6KKGBbw/iyuycueMbCq	\N	\N	1ed75b51-5491-46ad-95a7-37473662a2f3	\N	\N	\N	2024-12-21 17:12:07.586247+07	\N	\N	\N	\N	SPOUSE	\N
7b5232aa-fc3e-4b23-bb70-b0ea726caaa9	DENY YOSSANDA	NA	NA	$2a$10$vfsSw8XEKFSN4xuxzuhZ0OrpFw.iGeZCEDVfLm7QkySvrn6VXfCuO	\N	\N	35296102-3541-4a10-9942-f1b138f034cd	\N	\N	\N	2024-12-21 17:12:07.586358+07	\N	\N	\N	\N	SPOUSE	\N
a26b190f-7266-4736-9a63-2e757991d960	NIXXON PARASIAN SIREGAR	NA	NA	$2a$10$.09SgrSktnpCUfywQNYZQuX7fcruDy9qqobl3W/At/yE9WkZEus46	\N	\N	922929ff-7121-4cb4-993e-c08140e7f675	\N	\N	\N	2024-12-21 17:12:07.586475+07	\N	\N	\N	\N	SPOUSE	\N
fab99928-a518-40be-a45d-0e494ef0d6ce	WINARNO	NA	NA	$2a$10$YMbsUCz.Kd897fHWEIZQce28I7REbXYr4Q9twzYEFliDujo/yeF.u	\N	\N	405ec49e-a335-4478-a40b-a61419ac5a27	\N	\N	\N	2024-12-21 17:12:07.586582+07	\N	\N	\N	\N	SPOUSE	\N
d212d542-a00b-4409-8bfc-6dd1f3d0afce	AMSAR RUSDI NASUTION	NA	NA	$2a$10$XFI1UG2OW7l9uhn7e02S2OyGLwzZrZSh9XTJWAa3yhlm68rWpEJqi	\N	\N	665c348f-25d6-4e7d-a64f-e2aa55c48b44	\N	\N	\N	2024-12-21 17:12:07.586697+07	\N	\N	\N	\N	SPOUSE	\N
721b72b2-cc68-4805-8f3e-086abecc3928	ERWIN	NA	NA	$2a$10$F.Ww4o6K9Qkt/XSR1k6bMOh05gwRSfr9RzyLMrRrQstBVf2yIUSlK	\N	\N	27a36bc5-8766-487f-988b-996aab81419a	\N	\N	\N	2024-12-21 17:12:07.586801+07	\N	\N	\N	\N	SPOUSE	\N
efa771d4-5326-429d-97ce-5d5d089abc2c	AGUS SUKOCO	NA	NA	$2a$10$Gc2ifZ/HNfIrGIIBZ8iqUusX917sAnSwzx/fFrgemRt/Av20odYMi	\N	\N	d936c038-b1d4-4a38-9f06-b1c440209949	\N	\N	\N	2024-12-21 17:12:07.587298+07	\N	\N	\N	\N	SPOUSE	\N
55650f89-7513-4868-a7ca-59c5396b55f8	TABRIZON	NA	NA	$2a$10$lP6wsdGgwM1R5Vq0yNBDb.fTYS7AFKe6LpfpmUWLkiGC7Nm6FH8uS	\N	\N	bb85d004-3926-44ac-85b0-cd0e14086a48	\N	\N	\N	2024-12-21 17:12:07.587409+07	\N	\N	\N	\N	SPOUSE	\N
2b9c2605-96a5-4ee9-aa2d-b134ca74d1ad	TRI HERIYANTO	NA	NA	$2a$10$MKPmR9/6pgp21/ouyJ4Z1OllzqbpxXZ.UBr9SC.AmoXvdeN1JPZLe	\N	\N	8abae4e6-66d7-43b5-bc4f-a24c7d32af69	\N	\N	\N	2024-12-21 17:12:07.587516+07	\N	\N	\N	\N	SPOUSE	\N
d9510a08-f35d-4ed8-bb95-30ff34a8e436	ANTARA, DEWA NYOMAN	NA	NA	$2a$10$dVLdKHSwPWYe.jAlW75AD.bvrCzxXjTJv1eX1gpKgoeP23RM9zn.q	\N	\N	4cf90f39-58a9-4dbf-9606-3151923e4f54	\N	\N	\N	2024-12-21 17:12:07.587616+07	\N	\N	\N	\N	SPOUSE	\N
9fd8e8c9-7271-4046-84b8-5f2554256a68	HENDRA EFENDI	NA	NA	$2a$10$XWLd6BRLigMrQmB8S0MSPerA.C8fzqMbBoqTSWkUrdt92gew1xXJi	\N	\N	fe4985a2-c690-4725-bf95-4d89938fbb73	\N	\N	\N	2024-12-21 17:12:07.587735+07	\N	\N	\N	\N	SPOUSE	\N
f03b8516-af1b-4fe1-94c9-1bce7e9a2efc	LEO DONIARTHA, I MADE	NA	NA	$2a$10$jJqLiRQiSdYw00126.oFMuMPZAHcF9ziVx0.P4a.UjlO.Ge62SwdG	\N	\N	7ed23012-6f23-4a13-9be7-a3ef48760562	\N	\N	\N	2024-12-21 17:12:07.587839+07	\N	\N	\N	\N	SPOUSE	\N
b05db1b9-a710-4eca-848a-e9b34d39a97e	HERWANTONO	NA	NA	$2a$10$CNxDYm8zMs8xC/kB8WQKiew8eibArvQtweid1pev/lG1kgl0WWwAW	\N	\N	b749f670-b020-4aaf-991d-14bad24011b0	\N	\N	\N	2024-12-21 17:12:07.587968+07	\N	\N	\N	\N	SPOUSE	\N
e5f57500-0c07-4298-b0ce-e208b22cdd54	SUTIKNA	NA	NA	$2a$10$3Aj3USc9v3wBQAZK2SlZbeceOQ5.wUEbxMtGDsm7WH74mqH/.NO9u	\N	\N	092136c6-2b43-4407-a34e-f8769fd19439	\N	\N	\N	2024-12-21 17:12:07.588068+07	\N	\N	\N	\N	SPOUSE	\N
2964f51f-2fb1-4d5c-9457-599302467cb8	Rony Prima Zarta	NA	NA	$2a$10$9UCwDcaPkULtwABNcJykKOOilN8FBlj/fePZpHnc0ODJdBsW4.wMu	\N	\N	e640ef42-1b6d-4010-b25b-41289a482d7f	\N	\N	\N	2024-12-21 17:12:07.588248+07	\N	\N	\N	\N	SPOUSE	\N
7f90a43d-978c-49d7-95e8-2ed08148e97d	RONNY MARFIRA	NA	NA	$2a$10$fUarFlPOpWdHo9jZqj7bGOgpAO1FTGhGbVLYVlFwbg8eoLFvlcF9m	\N	\N	8f4a7db7-a25a-4f52-9cde-485337dcd1f0	\N	\N	\N	2024-12-21 17:12:07.589531+07	\N	\N	\N	\N	SPOUSE	\N
d9dc7c56-b62f-41aa-b25b-f622f5dd7b6c	HENGKY RUBIANTORO	NA	NA	$2a$10$BfsyYVfDPsMDW8BXjAsmhecxI5pMbonGC/pKHIPfw08Qjp5A0hspa	\N	\N	15c56668-25a9-4d75-8c53-f49473374015	\N	\N	\N	2024-12-21 17:12:07.589654+07	\N	\N	\N	\N	SPOUSE	\N
a68347a8-b5f9-41a6-855d-fad7af53f998	MUKSIN	NA	NA	$2a$10$xPH7zLlP0rzLAeV2Yv8JH.0UVMdtYCEyZ4mRbqNV./9y166cjKJt6	\N	\N	a97e5a17-26ed-4349-b56f-7622f4d1b896	\N	\N	\N	2024-12-21 17:12:07.589777+07	\N	\N	\N	\N	SPOUSE	\N
79b473c8-3c31-48f2-baf2-977b9b14389f	SUTIYANSAH	NA	NA	$2a$10$9Hv2bEEYsEh73whWAGuRHukcRK0LJDCGYZifMBrBVv8PV3O5/bI5m	\N	\N	8fbfa2f2-12f5-4aef-a00c-c64b8254d674	\N	\N	\N	2024-12-21 17:12:07.589893+07	\N	\N	\N	\N	SPOUSE	\N
b317351b-6962-419b-9b1f-b793e30c9fef	Mujiburahman	NA	NA	$2a$10$cYP/UAFj.BAZEZyzPYLiAO/xui6mDU3lP7GsrJPeiYB5P57I8UtA2	\N	\N	b6fce0c7-4c21-4cf1-8c46-5110ab29ae3a	\N	\N	\N	2024-12-21 17:12:07.590258+07	\N	\N	\N	\N	SPOUSE	\N
849cada6-1b2e-434a-9dfc-ffc2ffe32754	Eko S.	NA	NA	$2a$10$2eznvam2PMYnBY9wWruJkuevmOD1YYM1bZvftlFuRdmB1yXp7KBna	\N	\N	d96d8ca5-6a6f-4fa5-b9d3-0e78353e9534	\N	\N	\N	2024-12-21 17:12:07.590948+07	\N	\N	\N	\N	SPOUSE	\N
3a37498d-e083-458b-b329-69db4d0eb80a	Jan A.	NA	NA	$2a$10$.x4lSJ9u2Dx3fM3v00TQm.6XYQeMTLJIpNx.nRoBhPj9GQslpV35i	\N	\N	8e3c67cc-7d7d-4954-a031-0eda89eff8ba	\N	\N	\N	2024-12-21 17:12:07.591078+07	\N	\N	\N	\N	SPOUSE	\N
4fd1fe0d-e6f0-402c-87bf-5b13ab13f6ca	Noki K.	NA	NA	$2a$10$RIyI.ltKcFViCj0THEYxnOG3Db0v0h./v2s0dr6ez9peKDOHjJfF2	\N	\N	f3daf632-6aab-48bd-8f7a-e30ccc8245f8	\N	\N	\N	2024-12-21 17:12:07.59234+07	\N	\N	\N	\N	SPOUSE	\N
b224e5e8-9575-4ad4-bf26-1022ca526e2c	Tomy Purwanto	NA	NA	$2a$10$6OEfwtmW1ItD9c4qvzdkDu4.gx0UdNGg/8J7tM7HdhD1kS7M/yWPq	\N	\N	d54c79a8-3cac-4ba9-af92-caf5859459f9	\N	\N	\N	2024-12-21 17:12:07.592852+07	\N	\N	\N	\N	SPOUSE	\N
3d1be5de-ec1e-455b-8508-5ea8d1c8c9a9	Anwar U.	NA	NA	$2a$10$kRt.wD9EzC.7Ybsxs5eNz.bvpNtdTpmWWqScBQBNfln9NEcRouxSq	\N	\N	ed8095cf-64f0-48d0-9feb-a16d4b3c85aa	\N	\N	\N	2024-12-21 17:12:07.593587+07	\N	\N	\N	\N	SPOUSE	\N
bf0d5aba-58e3-432a-ac40-8f12c6915d83	Djojo P.	NA	NA	$2a$10$0vBrrVFEyiAGTpnjO98Y2.HSIJQpGsIbsnCEp1lULlbx/BCNz91ka	\N	\N	0d213dff-aac0-4d9e-a0ad-8bfd06ae5ffc	\N	\N	\N	2024-12-21 17:12:07.59372+07	\N	\N	\N	\N	SPOUSE	\N
891963f0-b64a-4bf5-8f97-45fa2a058976	Eko P.	NA	NA	$2a$10$TGORBOVQtu1GTRDr.hjzKe4CLlNbyJpPmQxse8K4CxAeotbp6uPAG	\N	\N	d4e33548-8299-453c-a590-d33a42abc592	\N	\N	\N	2024-12-21 17:12:07.593838+07	\N	\N	\N	\N	SPOUSE	\N
7d11cabb-29b5-4e91-aafc-8a8a2ab51560	Udy H.	NA	NA	$2a$10$ZfGvCql9EdsLR.L0I0YebelYSVgWpwZgbDOZQxk/0agiMg3OXMEpe	\N	\N	00041b4a-7094-4594-8e5c-3ad01ccadd58	\N	\N	\N	2024-12-21 17:12:07.593959+07	\N	\N	\N	\N	SPOUSE	\N
9773153e-0fee-48ab-ad7d-b5ad8dfe9110	Suryadi	NA	NA	$2a$10$1pMkd1g9rpcP/ZdQ7Bmsbe8sJxCu8nh59a/V9GAtGtaG4C5U2m4..	\N	\N	40aa65d9-07bb-4610-9af6-3319e9c52374	\N	\N	\N	2024-12-21 17:12:07.594077+07	\N	\N	\N	\N	SPOUSE	\N
b3b3db9e-8cec-4e7a-a2a6-5ac52dd39430	Karian	NA	NA	$2a$10$nb0xnyILM2LJ9vXeACQBv.FA/lzRFKoZimH0CuQ9KaRqqSkM45Uja	\N	\N	f4fc92c3-f781-444e-9baa-e8b181f01672	\N	\N	\N	2024-12-21 17:12:07.594197+07	\N	\N	\N	\N	SPOUSE	\N
b0947ecc-ebe5-421b-bf16-b181fa6f88c5	Anton W.	NA	NA	$2a$10$F9gadYQg1EUXUTwYuVUMzuwff7FljFk5m5Dvz/6olHwNLGS6GcdKu	\N	\N	65a832cd-7292-4473-985e-f7765fe368ab	\N	\N	\N	2024-12-21 17:12:07.594326+07	\N	\N	\N	\N	SPOUSE	\N
480b3d45-8588-417e-a483-3749e59577a8	Son Ashari	NA	NA	$2a$10$x8nS.A/l3nYB5KKWh0du1eyTOUwAIBvq60o3fTkxNG2.br0YY3qo2	\N	\N	26ff1f4a-298a-44f0-933f-8e93791a943e	\N	\N	\N	2024-12-21 17:12:07.594445+07	\N	\N	\N	\N	SPOUSE	\N
f2d51579-2e69-4f17-8381-5a5572ed76c7	Yuswardi	NA	NA	$2a$10$teNqYyhqLae7FM3oPOONle6kqxUHgbGIa.iCz7hjZ/3X/ZeC80eZS	\N	\N	b7eb3232-3a91-456e-ad22-11978c312527	\N	\N	\N	2024-12-21 17:12:07.594555+07	\N	\N	\N	\N	SPOUSE	\N
39c706b4-9f70-4ea3-bc4a-abe68fbd750f	Iwan Riyanto	NA	NA	$2a$10$FogbyL0PSRIEB1vDpsG4V.ih2L7eToVHGZsi/Y7f67eBm5n4zbCKW	\N	\N	dfda1f27-6570-4f84-9cc5-2dc7634946be	\N	\N	\N	2024-12-21 17:12:07.59468+07	\N	\N	\N	\N	SPOUSE	\N
b97f4338-0f19-49b7-972e-79258a44bced	Dedi	NA	NA	$2a$10$dRBPqlVr.G55geOjIC8bo.vphjgdb5usmd9yKQDQAPvCmmZMZZli.	\N	\N	8bb9698e-7f24-41dc-956c-efd88fbd6ce9	\N	\N	\N	2024-12-21 17:12:07.594798+07	\N	\N	\N	\N	SPOUSE	\N
85a9dc29-c3d9-4c53-b0be-7fbbe6fcab36	Romi Arfah	NA	NA	$2a$10$fHeoHXCiP2tK1QfwCGko1udyXp8oMYA1DhLI5Nk2VIzG0LRvScUd6	\N	\N	e0dce9b6-29e4-444e-adcc-14fa348244ae	\N	\N	\N	2024-12-21 17:12:07.594912+07	\N	\N	\N	\N	SPOUSE	\N
3314733e-d8ae-483c-806e-22c6e73c5a6a	Eri Susandi	NA	NA	$2a$10$G49Wd9SFf14Sof1ZpcrRwuRlmCFJEARUjX0jM8YnML/342kv/dWBa	\N	\N	01a6644d-b2bc-446d-b944-8208dc540a54	\N	\N	\N	2024-12-21 17:12:07.595015+07	\N	\N	\N	\N	SPOUSE	\N
780f45da-63fd-4d25-ba82-0dddba3e2dc9	Jaka Kardana	NA	NA	$2a$10$haG0Axr0cCFFUHpcAWRQAeFqtauLY8jVoLadoTE/juINd8mlSbAta	\N	\N	41e2117f-1069-44bd-8d3d-0fff3c90da70	\N	\N	\N	2024-12-21 17:12:07.596594+07	\N	\N	\N	\N	SPOUSE	\N
95e21a70-f6d6-41da-8817-59fcbf1e855a	David Tuerah	NA	NA	$2a$10$YWxPZz9y21CWek4lh.qsguKUX4ZDuvgigNgFfdurlvYtvvzCOLSmW	\N	\N	0f61b244-fd70-481c-af26-fa4a1072b86c	\N	\N	\N	2024-12-21 17:12:07.596856+07	\N	\N	\N	\N	SPOUSE	\N
823eb18a-1879-4b49-9554-99222e27b96a	Yusuf Bahtiar	NA	NA	$2a$10$SumHvMSMAk2q5boF92uNqe0djRJw/HFj4qGHOyiA8asEquT4JdM/O	\N	\N	e27b3281-b0ab-4cbe-b06d-90b0defab882	\N	\N	\N	2024-12-21 17:12:07.596966+07	\N	\N	\N	\N	SPOUSE	\N
e2964c16-261f-48b7-a8bf-bb683aee5b4b	Henri Fitriadi	alvin.artanto@gmail.com	08123000595	$2a$10$3e8eph4VIlxciDJEDjfBpOpi95jCKih2Ueeh7iopMFAyNXuxUBjS2	\N	\N	6c6d33e5-463d-4988-8600-997445c27135	\N	\N	\N	2024-12-21 17:12:07.59715+07	\N	\N	\N	\N	SPOUSE	\N
91a34a56-17e6-4bde-b5c3-fcd090046e54	Timbul siregar	\N	\N	$2a$10$0BGV0JZoFib/10ySvwhd1.MFaasmNbvq205b9hUfQQrGxpNn1IIE6	\N	\N	76c83e8b-29c2-407d-b0ca-025051b36004	\N	\N	\N	2024-12-21 17:12:07.603299+07	\N	\N	\N	\N	SPOUSE	\N
534d687e-ca3d-46c0-a460-fe193ba0406e	Totok Trilaksono	\N	\N	$2a$10$ALBDDgbtIYMC8pkAyvf0Teb6CDCXO.7PzBWSULdrMxH5FiylmUSbO	\N	\N	4a0f5254-3d92-40c8-a2f7-b4878184295f	\N	\N	\N	2024-12-21 17:12:07.604262+07	\N	\N	\N	\N	SPOUSE	\N
3de402a1-884d-4b31-979e-5d35325c8be6	Wahju Teguh	\N	\N	$2a$10$5a4PYnAu81uTs6cQCBs8DeBMNzCE/sZIEEB5t8LnIlLXjVmqqakBi	\N	\N	79256de0-3c62-4948-b5e1-0eef98890a98	\N	\N	\N	2024-12-21 17:12:07.604408+07	\N	\N	\N	\N	SPOUSE	\N
818aaf38-049e-46ec-b602-d266f1496f14	Sapta Agung	\N	\N	$2a$10$qFbKQgCvsBBRitfp4SX2wuxT2mGzwP.69dBmUkybei9wlzTnKDv2i	\N	\N	3cc1d2ac-bf74-4cdc-8a87-1afd5c654749	\N	\N	\N	2024-12-21 17:12:07.604527+07	\N	\N	\N	\N	SPOUSE	\N
d0ae4aed-b334-45b3-a759-86ffa723ec3d	Suparna	\N	\N	$2a$10$JpP2rqjGcSquiuu9Pg3./ulLxoFOwrcMomsCnmOAXksLJfqBFLDii	\N	\N	ee6cb4ed-b38c-442f-b43f-97aeebee5487	\N	\N	\N	2024-12-21 17:12:07.604644+07	\N	\N	\N	\N	SPOUSE	\N
bb637a30-93aa-4211-a42b-a74963e1559a	Gouw Rico	\N	\N	$2a$10$xwsrcORNu7CLoDLCrPxFn.sLVCOV7IE/Bch.2Vu4bXz/h7h9SqkNa	\N	\N	1a1595ef-b86b-4170-b279-76961ce0a3b5	\N	\N	\N	2024-12-21 17:12:07.604764+07	\N	\N	\N	\N	SPOUSE	\N
773a3cf7-f35d-42e1-9efa-2d47fdc5c2e5	Andry Sulaiman	\N	\N	$2a$10$NhTZpbpU4tA/UCI6EKl0neB39RaetiJG9igDIMLP9QQmlZj.9aU1W	\N	\N	8ba50f60-9cc7-4a24-80ec-20c5ab015bb8	\N	\N	\N	2024-12-21 17:12:07.60488+07	\N	\N	\N	\N	SPOUSE	\N
2b2a5eaa-ebd5-4027-a4f2-18c8137ee110	Abdul Rahman	\N	\N	$2a$10$JAIbokwnChNgS08kzsFv7.lBVsQOG7hkPhglivsESkRtrmhqMe7GO	\N	\N	ae4eca24-4632-4c0b-853e-80e4264c8aa5	\N	\N	\N	2024-12-21 17:12:07.605041+07	\N	\N	\N	\N	SPOUSE	\N
43ec1d40-01b4-4359-9a36-498853bfbc83	Faozan Saptadi	\N	\N	$2a$10$kLMX7BpH3QYbsynvK2CPoOfnjp1NHXcSFPteKf2/WXdgzpYQPNZC.	\N	\N	ca0caf8f-01ea-412c-9c7b-50215f46e3e0	\N	\N	\N	2024-12-21 17:12:07.605153+07	\N	\N	\N	\N	SPOUSE	\N
36d99df4-2653-4690-b858-0855ecb8b308	Iwan Setiawan	\N	\N	$2a$10$2t0MrvxaY6NuBzMD0TdIa.ZgQ9QF1wGMxfKoYvmj5BV79NuYkMNqC	\N	\N	b8abe8d7-d4bf-4091-aaf8-8ac71a7880d8	\N	\N	\N	2024-12-21 17:12:07.60527+07	\N	\N	\N	\N	SPOUSE	\N
937c9723-c627-4d0b-9394-7326a474eeee	Agus Rohman	\N	\N	$2a$10$2nyemFgvJhUfmtkrlJ1w/OzbFaxTf7lUb18fGi9sUFAjthQkfea0y	\N	\N	74985a91-6fae-4f83-9555-63ca4b44515f	\N	\N	\N	2024-12-21 17:12:07.60539+07	\N	\N	\N	\N	SPOUSE	\N
cee390e8-ef71-4b96-a93d-a8d7f58ae998	Fauzi Lazuardi	\N	\N	$2a$10$VsPowKMBG31cpZdELghpt.n6QxljESXX2hpYktJhP.TQtgVrkuhAq	\N	\N	a0f6ba0a-710c-4e5b-9f49-45db91de7fde	\N	\N	\N	2024-12-21 17:12:07.605509+07	\N	\N	\N	\N	SPOUSE	\N
d2fd73ef-4b7e-4b1a-9624-de6c90e51c4c	Annaz Zainur	\N	\N	$2a$10$obwIsF8wwKebdwpqj.jMzOUa/hmdWgNa22WqtlD0VycnmoT96ZRku	\N	\N	8c39f703-af57-47fb-8845-b56b6969fc94	\N	\N	\N	2024-12-21 17:12:07.606001+07	\N	\N	\N	\N	SPOUSE	\N
1e07e396-eb36-48cb-aa1a-4f14c10f91c2	I wayan	\N	\N	$2a$10$rm1PUA8FeK357.vUieohm.esMcy/HLwNSDgAWQ6iOxJK8hmQWbmw.	\N	\N	d64a53b1-493d-4abe-9478-80a2b2b8e549	\N	\N	\N	2024-12-21 17:12:07.606105+07	\N	\N	\N	\N	SPOUSE	\N
cae05f5e-ea17-4ef7-81fa-441ea81bc80d	Arton	\N	\N	$2a$10$FJprT5OKPHAorDBUwSS92ekcdFc5xiJ3qa6PQUaDSQ7ZkdlSJv3yq	\N	\N	65631d2f-9fb8-487b-958a-85a28158dc1a	\N	\N	\N	2024-12-21 17:12:07.606214+07	\N	\N	\N	\N	SPOUSE	\N
038986c2-5072-4807-a541-052a4820d9a6	Puguh Soeko	\N	\N	$2a$10$92Cs0lYY3Tk/fj6qXaftKOT6SW7CCY/05CbiXUPr/o2q3HqDWykty	\N	\N	ab0ad686-74f4-499b-976d-aac812c1b6ac	\N	\N	\N	2024-12-21 17:12:07.606327+07	\N	\N	\N	\N	SPOUSE	\N
efbb84af-b9bd-4209-aa52-597669d4e4b7	Deni Andrian	\N	\N	$2a$10$bV.wtBJM/MUXmAc9rr4CyeLgJyo9wuFfMNQbaqCV1GAOoW578623m	\N	\N	f06df127-a043-4ae5-b223-6523c9a5142b	\N	\N	\N	2024-12-21 17:12:07.606476+07	\N	\N	\N	\N	SPOUSE	\N
2d7829b3-bd8b-45d1-837b-5fce8f4e1999	Budi Setiyawn	\N	\N	$2a$10$SPXn5Oo2h54XR5rfZ.KSZOiCnkFdGW1b.Io9YLfdnfeTIET6K0sJa	\N	\N	cfffd946-d86f-4015-ad63-b87f13b3b6b5	\N	\N	\N	2024-12-21 17:12:07.606592+07	\N	\N	\N	\N	SPOUSE	\N
d0c0f7e5-67a6-4646-ae1b-36f6287d338b	Jimmy H Susanto	\N	\N	$2a$10$CnZ1ghZADRs1pvyMsmN56eVURzdlFD1CMbgGqoBzYDodXVAr3P5cO	\N	\N	895a2ead-0deb-4898-9947-8846a13702f4	\N	\N	\N	2024-12-21 17:12:07.606721+07	\N	\N	\N	\N	SPOUSE	\N
e0aa9623-c376-4a9e-967c-3518fadd0df2	Adhara Edy P	\N	\N	$2a$10$9aS6KS7OJsj.GuOoRklapOm8py8Pu3xBF5Eulgi7IrUJ4MBI5s2xW	\N	\N	25ac00a5-5486-4897-b2a2-c7cceb94ba05	\N	\N	\N	2024-12-21 17:12:07.606849+07	\N	\N	\N	\N	SPOUSE	\N
60497b3d-99af-4b05-88a6-59c7c1de5e1a	Heri Andriyanto	\N	\N	$2a$10$AQrRoCIy5lQRNqsTOjX9yeVS15NYSIYByrOygWoOcSb9yMJ7XVUk2	\N	\N	13077c2a-69cb-4b69-914d-eeb3a94faf60	\N	\N	\N	2024-12-21 17:12:07.606968+07	\N	\N	\N	\N	SPOUSE	\N
2822a1a9-2672-49f7-b405-5f0e4b4aabde	Daniel Ramaun	\N	\N	$2a$10$iHY.3mPIS43EgY51KfpEMer98A2jxtX9QtxfDNWsMH1oHEhY7hQn6	\N	\N	c6b4acc8-3723-48fd-a690-29027d910cfb	\N	\N	\N	2024-12-21 17:12:07.6071+07	\N	\N	\N	\N	SPOUSE	\N
cb29c6bb-4fef-49cc-9d7c-5efdbac87d6d	Kelik Setia Adi	\N	\N	$2a$10$Q21ZSYOgta5jq1CQNGvQ.ualyhH0y8/CgZtlDXt.rQsOct0VX6z3e	\N	\N	4f5e6247-0f3f-48a9-845b-d4d51a426039	\N	\N	\N	2024-12-21 17:12:07.607232+07	\N	\N	\N	\N	SPOUSE	\N
4cd11144-f0fd-45cd-aa09-25981f0166fc	Bungkus Suprapto	\N	\N	$2a$10$zyB79rJPIO8f83Y1YXsBoeEtKUW391VspHIkTaGkuLu1f2XERA4dC	\N	\N	12fdc969-0577-4ab1-abfb-f6e1118e0971	\N	\N	\N	2024-12-21 17:12:07.607365+07	\N	\N	\N	\N	SPOUSE	\N
34a9b417-53b5-41bd-bc90-91236fb311b2	Slamet Sugiarto	\N	\N	$2a$10$qvZgXGfkc2hOSOxOuJSljOoDWLsRlgsZm4fph3ouNBsRQMsMXpY/2	\N	\N	49143f05-22b3-49ab-a04f-3c47e5935020	\N	\N	\N	2024-12-21 17:12:07.607484+07	\N	\N	\N	\N	SPOUSE	\N
4ee1ef5e-95df-4fa7-a16c-6f971a41845e	Fajar	\N	\N	$2a$10$1cTN9g0N7fxjvaysovEUje81QD55Zdn4jG9SebatEj3m3KeJuNjiu	\N	\N	c473649b-9d48-41c7-a159-db9658d232ce	\N	\N	\N	2024-12-21 17:12:07.607607+07	\N	\N	\N	\N	SPOUSE	\N
e8cbb696-b9f4-4d1f-9b97-88069eb2d7e0	Edwin Dwi Novianto	\N	\N	$2a$10$jyUkCor7FYX0MF.1P/vZxOEolmGo54phaqua3FEtbhQemtljrwZWK	\N	\N	fe5a58b8-945d-4b95-a5a5-25a0f3024974	\N	\N	\N	2024-12-21 17:12:07.607739+07	\N	\N	\N	\N	SPOUSE	\N
2c40fc57-e9cf-44f1-b674-4634c5f17051	Elvana Oiro	\N	\N	$2a$10$113KemoUQRJJlQmFQQ/kH.RvJ5AQNjYxGe3l/Ev2qANtis5z67kwO	\N	\N	8dc6191d-5fcf-4398-b4e6-f4862894c357	\N	\N	\N	2024-12-21 17:12:07.607882+07	\N	\N	\N	\N	SPOUSE	\N
181bda1c-2aa4-4ee2-89c8-b4e2afe6b058	Rudi Iman	\N	\N	$2a$10$C7OKaQf8K2jOtEpnbQmGQO9eWV0f00KzITaydoAdSSZBFwC9xmZ1G	\N	\N	53a427e6-827d-40b9-bd81-f277fe5cb3a6	\N	\N	\N	2024-12-21 17:12:07.608019+07	\N	\N	\N	\N	SPOUSE	\N
68b056f0-908e-47d0-b606-c92a8b933a3a	Johnwen	\N	\N	$2a$10$iVyaMLi10BN31rVMCHLohuqoGsgp0voOiRXRg8tkC9FUaoL/zZl/K	\N	\N	ae44d530-e898-4989-b736-0d81e34ca308	\N	\N	\N	2024-12-21 17:12:07.608145+07	\N	\N	\N	\N	SPOUSE	\N
c5f38066-66b3-4862-874b-775c18da3efa	Ariopandji	\N	\N	$2a$10$Yk18dqkM/LP/byYgxx4Q..e.pCJG/NgRRE.kMUGlG3j9LYicMqePi	\N	\N	81a68b57-1e1e-441c-9bc0-9d8155da1bc0	\N	\N	\N	2024-12-21 17:12:07.608272+07	\N	\N	\N	\N	SPOUSE	\N
44d6f13d-3956-43c7-98c5-cb740ef797c4	Hendra Leksmono	\N	\N	$2a$10$WdN45LYFuVQyo33dw2PxsurqKCoJnm21vfOkxO9xZX2QKOrFBOsRi	\N	\N	dad17cdb-8772-4ae6-8eaa-b455c2e29a2a	\N	\N	\N	2024-12-21 17:12:07.60839+07	\N	\N	\N	\N	SPOUSE	\N
56474262-9217-459a-a076-4cf38945f2b5	Wahono	\N	\N	$2a$10$ikyjYWLHMReLrJcAE6CkuuPjnPzlo7c4BT15IEWmo/oSJ38e.vOnu	\N	\N	eb4ed131-e751-4152-b123-9ddf47f4d508	\N	\N	\N	2024-12-21 17:12:07.608515+07	\N	\N	\N	\N	SPOUSE	\N
c1409e52-9a04-4f9b-86f0-50d5ada98321	Suparman	\N	\N	$2a$10$.ZmbFPctl9FbnC7PErGz0e6lDDgjHWEjmEalX2WATV4dM6kUN9xX6	\N	\N	a9edf945-e754-4034-9853-d8673497412c	\N	\N	\N	2024-12-21 17:12:07.608649+07	\N	\N	\N	\N	SPOUSE	\N
548d26d0-fcc2-4a0a-86b7-025d34f7caed	Suratman	\N	\N	$2a$10$nujXaHEE/KqlruI8R9ewvONJnDNpnD6/qTvm1F3upwQoLGHQ6vCtS	\N	\N	afb3fe61-7ab1-41d8-b76f-3ae1467a202c	\N	\N	\N	2024-12-21 17:12:07.60877+07	\N	\N	\N	\N	SPOUSE	\N
40583811-5a88-457a-aed1-690207755be8	Bambang Haryanto	\N	\N	$2a$10$aO8g07erEo0gXgZWGPS5ae/mG3UY2cXOvgN.AHKpPs3KlW.DGNXd.	\N	\N	efd911f0-f4da-4056-b65d-83cf6af6caaf	\N	\N	\N	2024-12-21 17:12:07.60889+07	\N	\N	\N	\N	SPOUSE	\N
da93ffd6-962f-47fb-9299-65502aaab715	Kurniawan H	\N	\N	$2a$10$Aoz5/oFxkaLBwZsZj2Muce7JA.WO/i7XPPHmeRLbUsfWGFzCiPbi.	\N	\N	df18c5ce-1eed-4464-bc2a-2bee5e5a8a10	\N	\N	\N	2024-12-21 17:12:07.609019+07	\N	\N	\N	\N	SPOUSE	\N
b372635b-0d57-4bb0-b41d-d47630268696	Ahmad Azkia	\N	\N	$2a$10$H2aJ6XzgN5ejzpymamn/3uKPLe6LDzKDAZ60Yf6B/pziagvTQnBie	\N	\N	a43bc6ea-726b-443d-a425-573fe9ee6f78	\N	\N	\N	2024-12-21 17:12:07.609146+07	\N	\N	\N	\N	SPOUSE	\N
d96bd2c3-e4bf-4ba9-9a41-bf3ee75bbde4	Arie Ferdiansyah	\N	\N	$2a$10$iWwNOVU9qKoLuPwSuhdlxuC5XYFB2/hPZbren59//zsGV5s4.2LxG	\N	\N	4c25d5f2-2d0b-4963-9810-bf85cbc87b4b	\N	\N	\N	2024-12-21 17:12:07.609281+07	\N	\N	\N	\N	SPOUSE	\N
e78bcdab-072a-4d0f-a7bb-930f09248877	Nicolas Toding	\N	\N	$2a$10$M14V/G7KNvvyAjCpoPIUc.Bp10L0bN4FSRgV6Mv3jlMecxXZY7mTy	\N	\N	9b159edd-651e-4c5f-8ee5-f3002eb44604	\N	\N	\N	2024-12-21 17:12:07.60941+07	\N	\N	\N	\N	SPOUSE	\N
8f8cb7c4-7f83-4e00-a1f6-3b3885be00e6	Mahmud Murad	\N	\N	$2a$10$3b4S8YjnjVgzRYkNFj6P.e21Z3S0j9f6mfs5pZXL5/9XCAQL0GELS	\N	\N	92667a27-c265-4d4c-9afb-6f61254f848a	\N	\N	\N	2024-12-21 17:12:07.609532+07	\N	\N	\N	\N	SPOUSE	\N
46c46460-7593-4fa0-8e22-986625a95fa0	Muslim Djamil	\N	\N	$2a$10$LVgEgbSGW94nGL2s9IwtUuQFCRq0JlQdAlu7b2l1f3VL7X5uo2aie	\N	\N	f6791fb6-2c9f-4b23-bac2-59344eac84d5	\N	\N	\N	2024-12-21 17:12:07.609655+07	\N	\N	\N	\N	SPOUSE	\N
3a1cab54-2b92-44c9-9b9a-4af8ca5ea295	Aji Himawan	\N	\N	$2a$10$KRQ3K.emQf1wAVxi/GrBke86j.mvo9jydz48wVmxUHQ3TjPrmQIb.	\N	\N	7fe9bb97-1594-4254-a7d1-c0d912a332f3	\N	\N	\N	2024-12-21 17:12:07.609773+07	\N	\N	\N	\N	SPOUSE	\N
336cb08a-4272-458f-a26d-5c7d4af79c17	Agung Wahyu	\N	\N	$2a$10$nxCYRnbNqQKWnPvW7BWocOBBpZfA0u6bC3XZAL2ucQlL7qyyTBx4.	\N	\N	de6f4122-8ebd-4e2c-894c-66adf3030bbb	\N	\N	\N	2024-12-21 17:12:07.609904+07	\N	\N	\N	\N	SPOUSE	\N
f4b85e92-344c-4da6-9181-f79bdc645c11	Ken Eric	\N	\N	$2a$10$P.bCOQKInUjpO3/azVrebuQLJyeAYKpsJ6UZcxdjpjIIHbADqSSti	\N	\N	7073632d-7b17-4028-af0c-b8c8601e81c6	\N	\N	\N	2024-12-21 17:12:07.610034+07	\N	\N	\N	\N	SPOUSE	\N
6c681c18-baef-4e5a-a9e7-5db48369c6e1	Cucu Nurjaman	\N	\N	$2a$10$yLXjh93p73Zor870.zdl.eLXfoxFXg9S.0qGp680kJpgvOVCylXda	\N	\N	9de9e4b9-a8b2-4a00-92c9-a989eb35a3fa	\N	\N	\N	2024-12-21 17:12:07.610168+07	\N	\N	\N	\N	SPOUSE	\N
681b76de-2b13-4f99-b7a3-e5059e56b2ea	Adi Widyanggodo	\N	\N	$2a$10$gwpEkZDJiDQ9zCwpF9.ssOzsIEmcnPzMtwXlNzFpKI86Yz4A1j87u	\N	\N	183d6e6d-92cf-4c37-88f4-31733e64d93b	\N	\N	\N	2024-12-21 17:12:07.610294+07	\N	\N	\N	\N	SPOUSE	\N
ce2f40b4-98a6-436f-9eed-e8d4cd65aea0	Bahru Hendayana	\N	\N	$2a$10$nZmMkfWKITXNciYRUPnU5uvf37C1x.J7Wyw/PdXDy0T3R.jB87LrW	\N	\N	4fe5748e-7884-4d70-9951-61c339d63dc3	\N	\N	\N	2024-12-21 17:12:07.610423+07	\N	\N	\N	\N	SPOUSE	\N
c6e0be84-7b33-497a-9f60-994b9ff7368a	Kabul Suwaskitho	\N	\N	$2a$10$RaAwxlmjhnMSvcXuhHVmxuRPPsg9xz2HrU03MaIuIEfkcry9uRPzu	\N	\N	295627c9-4ec3-4510-87e0-4388c7a1e878	\N	\N	\N	2024-12-21 17:12:07.610546+07	\N	\N	\N	\N	SPOUSE	\N
69ffb99c-8d1c-4ad3-98ed-c4ecd398424f	Joko Purwanto	\N	\N	$2a$10$BNA04m1RdqWPGr4seGB7Cu9LGXoC9NKF6ORDp3Tg1Eqx6MShq6kJ.	\N	\N	8c600cf5-b66b-4f8a-9940-d8e2eec53076	\N	\N	\N	2024-12-21 17:12:07.610658+07	\N	\N	\N	\N	SPOUSE	\N
aca0152b-58bc-4bcd-8e8a-7de9b1098869	Primaghani	\N	\N	$2a$10$i3jV8Ym2Jg2WvCOyH5U02eiRjEWDlHqgScBcZCRscxHNeaiSt06f2	\N	\N	d72a0d82-e2ce-4c66-b800-5713c42b4e8a	\N	\N	\N	2024-12-21 17:12:07.61106+07	\N	\N	\N	\N	SPOUSE	\N
b8b1c30f-8cf0-4dba-acc5-e713046c7467	M. Arnis	\N	\N	$2a$10$3y.D56GhtFhp08Nqew43De7rE7tbJG1yFrj/o3S1x4uRHVzgZuN3.	\N	\N	3f283384-fd12-4c24-bb15-8a2a57aaba06	\N	\N	\N	2024-12-21 17:12:07.611191+07	\N	\N	\N	\N	SPOUSE	\N
ff087061-1ec6-47e7-ae90-59983a95d7e9	Dani M Sidik	\N	\N	$2a$10$dMx365qInKrOoO2MXBLhA.ZVDRf8DosnsS9HmaqG2uh5uucv194e.	\N	\N	7fa95635-d3dd-437a-9140-d7532f70fe89	\N	\N	\N	2024-12-21 17:12:07.61149+07	\N	\N	\N	\N	SPOUSE	\N
b144ff2c-0d21-4b46-b409-c4a0a8da553d	Hendy Surja	\N	\N	$2a$10$0.1tX7uiDw2mi0soImv7GOdT.lEJJE5vRbQRK3vmEwNn2fzjtBBKS	\N	\N	248f98e3-92a6-43be-b2d4-7fcdb2d7017a	\N	\N	\N	2024-12-21 17:12:07.611616+07	\N	\N	\N	\N	SPOUSE	\N
a854d8c7-b152-4fd2-8f77-3ba20ecdaea6	I Ketut Sutena	\N	\N	$2a$10$pxcVTmt2O24gqnp5qKdmKe2HAAFNYpRXvXpbxOzwQigbyQYtQQIjO	\N	\N	25d9fde9-ddd8-44ed-b5d6-4a1a8d6bebe5	\N	\N	\N	2024-12-21 17:12:07.611742+07	\N	\N	\N	\N	SPOUSE	\N
65560487-6c2a-40d9-8e4f-93c4c96ccdda	Tony Kusharjono	\N	\N	$2a$10$ysaPHR/fWYIp.MFZbn6.eukwli4cO0vVQI35671zM29tU2VZSzTmG	\N	\N	873ffdc9-373c-4e2f-8638-fcf6033c6fa3	\N	\N	\N	2024-12-21 17:12:07.611871+07	\N	\N	\N	\N	SPOUSE	\N
5450c53b-c66e-493d-8ae8-85beb33e0b4f	Agus Hardiyanto	\N	\N	$2a$10$MCHjLjUX7npHfHJD4bkOTOeHyPGlEq.hp5/jziCw03nKsYsQn0moG	\N	\N	53c4683b-9847-4b6b-81b1-ae74f08381d5	\N	\N	\N	2024-12-21 17:12:07.612003+07	\N	\N	\N	\N	SPOUSE	\N
b455f80a-12be-40a6-a7cc-ebb3e6716aa4	Rosa Setioko	\N	\N	$2a$10$5K/nj4uH6KC2lBHeFxdbIOYgE9V3fbs85GvF3xH4MsNSHqZk..Mc2	\N	\N	bc54bcb1-62d0-414d-b002-c6afaee793fb	\N	\N	\N	2024-12-21 17:12:07.612128+07	\N	\N	\N	\N	SPOUSE	\N
da36027e-8ef9-42da-bb6a-9aabeeb94b2e	Lutfi K	\N	\N	$2a$10$pZ.DfVP5xWp46GL92XkjDekS4elYRdQeQ71i5bVGG2sdpnO0tM4KW	\N	\N	33124a71-d85e-4c40-8de9-05e3a1cf4915	\N	\N	\N	2024-12-21 17:12:07.612255+07	\N	\N	\N	\N	SPOUSE	\N
7f1aca1b-b8ca-47ad-a742-4404006acbbb	Brantas Manunggal	\N	\N	$2a$10$2RHxiuQsucTouYYuUq70xeBv1Bei.vh6HErs7c7mkA1HP72S3nysy	\N	\N	aecfad3a-d57b-4433-9a34-331768c37f37	\N	\N	\N	2024-12-21 17:12:07.612386+07	\N	\N	\N	\N	SPOUSE	\N
6c2d9229-b6cd-46b3-8f24-4e2f497809d0	Kristanto Yuwono	\N	\N	$2a$10$igPxk8E/DIs0h36qU.NzaeZEU8PSBU5nQaOoPyguuyVlAkoL0OEba	\N	\N	df72d8d4-5bec-4c60-84fa-a8f6e6e6d73f	\N	\N	\N	2024-12-21 17:12:07.612501+07	\N	\N	\N	\N	SPOUSE	\N
e4250137-0227-432e-9219-0c06fb9ebec9	M. Aziz	\N	\N	$2a$10$YAAWl5w.WU34AEKsd4pTs.LfTOzkSOPgZg2B1.3JPBDupexgypQ1S	\N	\N	9db0f8a6-02ad-4387-a886-9e2a885639d4	\N	\N	\N	2024-12-21 17:12:07.612638+07	\N	\N	\N	\N	SPOUSE	\N
b68e2aba-4798-4700-98a2-730bb6262617	Wawan Indrawan	\N	\N	$2a$10$AR69sGE.yBWs.1Hby.XAFeJ8qWYoHlyDNIF/bQz1YtOrCtmdhsUv2	\N	\N	de1cb67c-2181-4fe5-be17-c8553f9db10b	\N	\N	\N	2024-12-21 17:12:07.612761+07	\N	\N	\N	\N	SPOUSE	\N
639fd890-abfc-4f7d-bcd8-fe0e7720466f	Urul Rosad	\N	\N	$2a$10$cVa1PbFpN6ybzBSOZjqdjuz/YLFRdR3iwkg8rKsyNhIQBmBuir8da	\N	\N	477d1f11-eebf-4172-ae7c-5edd580a4b86	\N	\N	\N	2024-12-21 17:12:07.612884+07	\N	\N	\N	\N	SPOUSE	\N
1217fe3d-d444-4830-859e-001df3d6b652	Anggit Yuliarto	\N	\N	$2a$10$8tK0rSLFwwYbNHLrlvpCDuRcJFzRwDvpyHXNqhTDTeJnFl9axG0Li	\N	\N	def85959-53d5-44f9-ba9f-629950a7bbde	\N	\N	\N	2024-12-21 17:12:07.61302+07	\N	\N	\N	\N	SPOUSE	\N
c7a253fa-c102-4c13-bfbd-0232d2c3e8a3	M. Budi Prasetyo	\N	\N	$2a$10$jqx0XjPIG8yVtlFLLGwly.GPK0OevzuMlCn3Dd/KyDuQpgRm9jgzm	\N	\N	af4c673e-8b57-444a-b279-730a406ff2d9	\N	\N	\N	2024-12-21 17:12:07.613154+07	\N	\N	\N	\N	SPOUSE	\N
e63de7cd-6e4f-4a86-aa9a-9fc910229d3a	Irmansyah	\N	\N	$2a$10$Av67UMBm4WoRG02ejytRW.cuQ0O.rqYVXjS/399iSOmnyIlVMytwy	\N	\N	8619cf53-a5c1-4d5c-8136-cec5ce4c042e	\N	\N	\N	2024-12-21 17:12:07.613299+07	\N	\N	\N	\N	SPOUSE	\N
88943b07-4055-476c-892c-8ef9050487b6	Buddy Sukmawan	\N	\N	$2a$10$xwf.GK9O2WcXwkjh78xH3e7jYJ1Aqcn9FtdRYh9psDFyBp1JX9bPK	\N	\N	5e9e14cc-0194-49fb-9bfb-d7b40891d308	\N	\N	\N	2024-12-21 17:12:07.613428+07	\N	\N	\N	\N	SPOUSE	\N
fe282d5b-b519-42f5-afe8-e6290ad86fdb	Ahmad Ali ridloh	\N	\N	$2a$10$tnuLFHhncl16UZHYD6FR1.N53ZaMURL2lMHOhrVfG6N7lXDlTGLUW	\N	\N	da0e0139-73fb-44f5-8cf9-947c27d0a63f	\N	\N	\N	2024-12-21 17:12:07.613556+07	\N	\N	\N	\N	SPOUSE	\N
2c900ab9-b67f-4f4c-8ee6-ddced1e980e1	M Muktafi	\N	\N	$2a$10$F6zw52iI3MOeZcirWkvvru10rx5j2DHWcZDO5BUeAFhJWGAFmiTkC	\N	\N	62574dd9-0d67-4dee-9725-f2cc31c888a2	\N	\N	\N	2024-12-21 17:12:07.613678+07	\N	\N	\N	\N	SPOUSE	\N
08c75bf1-5952-49c1-91b8-c2037dc4a58d	Yohannes Luber	\N	\N	$2a$10$QYcOdmIqhYC7UdvxS1.1.ubLB16XoNDKYJNjjPlfBC/cA.vgrxliW	\N	\N	c147d46f-ec09-4ad0-a756-c72b5327ee42	\N	\N	\N	2024-12-21 17:12:07.613833+07	\N	\N	\N	\N	SPOUSE	\N
6be00aab-77a6-4e16-9efe-0fdea18a184f	Rajendra	\N	\N	$2a$10$GfsZvTF/WrNyyUs6ZsYr6OcUb.l6tnUzPNV4OTFWepkafIAk7UBDC	\N	\N	eb0b3d0f-0b4e-46da-ace6-af974e484e3e	\N	\N	\N	2024-12-21 17:12:07.613969+07	\N	\N	\N	\N	SPOUSE	\N
df9abce7-38e5-41c6-8094-e3913c273827	M. Saroni	\N	\N	$2a$10$PtLJ3Emy6XK09ZunKYTMheZOw/uicbkH/1R//y8aMJSjE.xknYKsa	\N	\N	53790c5d-f393-4640-91a0-c1ccd5fa16ce	\N	\N	\N	2024-12-21 17:12:07.614086+07	\N	\N	\N	\N	SPOUSE	\N
96488d53-a4d7-4215-9f67-469f3ac76bef	Erwin Surianto	\N	\N	$2a$10$kjXmv2ZzxxQ6l/l24eMy3ejoY6pOlPVFnWNqUb2RPJO/VY32F2ZAa	\N	\N	8e70f9ca-35ba-4662-acb8-14b864d22d1f	\N	\N	\N	2024-12-21 17:12:07.614202+07	\N	\N	\N	\N	SPOUSE	\N
c35fd5ec-f480-4eaf-a9db-1e18a3e07b8f	Nurfauzan	\N	\N	$2a$10$HW5SpADFTj/MnRIz8bdocOy1ANnmoc9Jj1TtBE8JZ4pBnacsuzxcW	\N	\N	0c8f6f30-a361-46a7-ab9d-9f1120212194	\N	\N	\N	2024-12-21 17:12:07.614319+07	\N	\N	\N	\N	SPOUSE	\N
87ef4641-aa65-419a-8e77-fe45f95fa22e	I Ketut Diana	\N	\N	$2a$10$MgopFLiY1V/y/5n80Wy.O.LAZR3DEy/FxeNoX1Ft02WqLpR7AM.4C	\N	\N	c3f58026-2523-42cb-991b-67be4ee726af	\N	\N	\N	2024-12-21 17:12:07.614442+07	\N	\N	\N	\N	SPOUSE	\N
15442061-ce92-4d43-a528-1389aea66cde	Edy Purwanto	\N	\N	$2a$10$HvMValIwC35BUC2EN9utmeFxTtPGUSp3tBiq5ERj/KimbhYrCnRoO	\N	\N	1555ebfb-7800-40b1-9924-6ee17ad27eae	\N	\N	\N	2024-12-21 17:12:07.614572+07	\N	\N	\N	\N	SPOUSE	\N
5c7bdd2a-02b8-443a-adbe-dd3c2a62b152	Andik Kurniawan	\N	\N	$2a$10$Ap5WP3ck7R5TlCU8ryhsI.Rh8Sw/qKbQ4KW6ibRhIIvZGkkOE3G2q	\N	\N	0d1ee5b1-3871-46b4-af1b-2467480d1e7d	\N	\N	\N	2024-12-21 17:12:07.614702+07	\N	\N	\N	\N	SPOUSE	\N
6a00e905-f1a5-455f-a287-a39d62a84f4a	Taufik hidayat	\N	\N	$2a$10$jDtNpdM4/AuQI/Xix18DR.8NI08KKmjOwcSrvBsJC9quM460d3aPa	\N	\N	186466e0-6f43-4998-912f-66da00c900da	\N	\N	\N	2024-12-21 17:12:07.614838+07	\N	\N	\N	\N	SPOUSE	\N
dbd83173-5440-4a11-a65a-b9cd25c6ee23	Afriandi Ferdinan	\N	\N	$2a$10$FAIrOEbx2H03lbIRyziupuHjC1HanBNjBWZC6cHO901IwFjmhO23.	\N	\N	848217f8-8eea-4538-b573-4336b64f2adc	\N	\N	\N	2024-12-21 17:12:07.614966+07	\N	\N	\N	\N	SPOUSE	\N
494c1108-4290-4d3a-a40a-345545879b4d	Sudarto	\N	\N	$2a$10$4WdlVyT88NxHYqQqNjeamePvAuXJmb/8f3ufphGh5RZCMwSs/L3bi	\N	\N	e2525a15-4eeb-4002-b00f-3c58d555ae17	\N	\N	\N	2024-12-21 17:12:07.615096+07	\N	\N	\N	\N	SPOUSE	\N
b54d5154-9051-4016-8fb8-76f171570810	Rocky Jonathan	\N	\N	$2a$10$/x/n.tFahAZ0LV/xvoZXu.acEniRWXOuccMYJB13d71CVqgg.RZla	\N	\N	29828bf7-bf51-4c9d-b50b-d177429ca23c	\N	\N	\N	2024-12-21 17:12:07.615221+07	\N	\N	\N	\N	SPOUSE	\N
42930291-6814-48b7-a8fc-2803f71816da	Teddy Ekatamto	\N	\N	$2a$10$LANhe/7YQDdIjk8pWnhrReUsC7gbpVpcJAVA6MkJH1e/0gbcRFe6m	\N	\N	b4906e4e-2610-48c3-a2d1-83749b205796	\N	\N	\N	2024-12-21 17:12:07.615372+07	\N	\N	\N	\N	SPOUSE	\N
5163299d-59c7-4e0d-ad57-8239778301cc	Zulfahmi Tanziel	\N	\N	$2a$10$uB4uV/hVIZtr9pXxls0LZOwJFPHtZyDmw/FOHNGFVKe53zby5dngu	\N	\N	76c6528f-a29a-4fc0-992a-eeadff6f87ca	\N	\N	\N	2024-12-21 17:12:07.615484+07	\N	\N	\N	\N	SPOUSE	\N
d2211a22-ec27-465c-92b6-5f5f572e3f89	Danang Pinandhito	\N	\N	$2a$10$UFy4b0yR02eaodw84l97iuT.WC0O0gdxhzprcuFPPKj.9kJNCGr36	\N	\N	17d45922-813a-49d2-b393-59e70926cf55	\N	\N	\N	2024-12-21 17:12:07.615617+07	\N	\N	\N	\N	SPOUSE	\N
3b6f9f03-4dd7-4139-94e6-ed000e780317	Heru Dirgono	\N	\N	$2a$10$6P13KaOcU1xMVIqb7qsuo.mYx6VsAVu8FhfBVGxAROQCZgufoBKHK	\N	\N	5b8b3e99-1bc6-4ec8-896f-6b0d87a6e59d	\N	\N	\N	2024-12-21 17:12:07.615735+07	\N	\N	\N	\N	SPOUSE	\N
d373e743-8fb3-4f86-ba69-cb775208f511	Gery Hardiarto	\N	\N	$2a$10$6n3DFmr49D9BF21FMBapFuXqIc0Zt2wKzn6LDmyWG34skggYlhjWS	\N	\N	d00bba07-2595-4089-b8a3-9921e360fe72	\N	\N	\N	2024-12-21 17:12:07.615863+07	\N	\N	\N	\N	SPOUSE	\N
32c55050-d450-4b8e-875b-f621aa5fd527	Nurrahman Adi Saputra	\N	\N	$2a$10$i/JxpUy6tXVDImw3.Gt.t.k5wKKcMJxxNFScrsjl30dq3Tp2Z.qOq	\N	\N	b47b36f9-d86a-4fcf-9623-dbcadb7013a1	\N	\N	\N	2024-12-21 17:12:07.615988+07	\N	\N	\N	\N	SPOUSE	\N
db9dc939-120c-4a0c-945e-852fbf9175e1	Suharno	\N	\N	$2a$10$X.FrIqVbPZjKWpCmC0kjhO2ca7VipIVbmjiqjXsnNHNjPzaz8TJLq	\N	\N	f0652316-72f0-4f48-8200-202448fe48d5	\N	\N	\N	2024-12-21 17:12:07.616107+07	\N	\N	\N	\N	SPOUSE	\N
74b4b1cf-81e3-4abf-8479-628f59995d0f	Hendri Hartono	\N	\N	$2a$10$OOX3rop62TRx2nI41lBk4.VQZ4NahgbZ48StEHKczJiua9arCWZDm	\N	\N	69b9c138-6938-4c48-a5aa-274b66e2dffb	\N	\N	\N	2024-12-21 17:12:07.616233+07	\N	\N	\N	\N	SPOUSE	\N
653ae740-2d5e-485c-9e60-27296d540153	M. Mulyadi	\N	\N	$2a$10$G.GHJ5x0fzCx2K1.9cjJG.3QjyNWm3S6rkGywbxhPuwmW6rmVJ5w6	\N	\N	5bf341bd-0181-44c9-90f0-d0f23d1f0453	\N	\N	\N	2024-12-21 17:12:07.616366+07	\N	\N	\N	\N	SPOUSE	\N
02efe801-24f3-487a-a222-ac7f6e904325	Suryadi	\N	\N	$2a$10$BnLdUX.GjtyEyvnE12Fgkun4fknF0d6ty.dYHZNGenOw3ByycH6.O	\N	\N	be1ef744-ffa7-4006-9eef-143bc0cc3f3c	\N	\N	\N	2024-12-21 17:12:07.616492+07	\N	\N	\N	\N	SPOUSE	\N
7964a7ad-db4d-4d35-b1b5-afa9f4664dc2	Samsudin	\N	\N	$2a$10$J.fwaKs32fmiTO5cQ3hOL..QFvmuBjNkMvXVxlZ8/DPJnrLK9fRoO	\N	\N	f7f48461-be6c-4c39-b558-7a51f5d0cea5	\N	\N	\N	2024-12-21 17:12:07.616614+07	\N	\N	\N	\N	SPOUSE	\N
f7d25fa9-964c-4824-b92d-01edc0947ebc	Aris Priyanto	\N	\N	$2a$10$9vliPvGmjikaF1bsIRcBMeMzofcjv5GRsIXJC5/KBTOOOcJZUdYQu	\N	\N	3a484d24-6165-4e16-a45c-e559dcc5dad1	\N	\N	\N	2024-12-21 17:12:07.616742+07	\N	\N	\N	\N	SPOUSE	\N
7bd87861-b1ee-4e55-ad03-eeafb3fdf4ad	David Sumarjono	\N	\N	$2a$10$fCLh6ZSxYdQAD9.1weOuXOPzh5nRCy7ULhCCkOQNFi3yxTyYCIX2K	\N	\N	f9c17cc4-e97f-47e3-bc87-57de01bc96fd	\N	\N	\N	2024-12-21 17:12:07.616872+07	\N	\N	\N	\N	SPOUSE	\N
29691fee-b6ea-414d-8c70-5974c83dbf3e	Ahmad Wirajaya	\N	\N	$2a$10$8IIKCgxM//7QjvSCx9C1LOu5wRsWDj4bxNv9HcczQlJZ1xWl2xc32	\N	\N	051ae649-fcf3-4cc4-a048-dca057feb074	\N	\N	\N	2024-12-21 17:12:07.617003+07	\N	\N	\N	\N	SPOUSE	\N
a9fcdd57-5cc7-48be-b749-4836de3f2163	Tommy Budi	\N	\N	$2a$10$mpXwNIwXDxq1DRO1SL3YPuD9C6Y1ORN8x1lHrs.9/rGJh/WHpOlzO	\N	\N	3084a8c9-ca3f-4427-a432-2978d24825f8	\N	\N	\N	2024-12-21 17:12:07.61712+07	\N	\N	\N	\N	SPOUSE	\N
4db22c1a-c5ed-4b0c-aec1-ca08603d8390	Agung Budi	\N	\N	$2a$10$xkZXbxLrMX9Itx1QQULmE.JkLL6n8TxV3.vHEMUUts0UB1DVZzgNW	\N	\N	cedfe680-3649-4055-b11a-673ef6bc6dac	\N	\N	\N	2024-12-21 17:12:07.61725+07	\N	\N	\N	\N	SPOUSE	\N
3387917c-ed85-408a-a97e-b019de48396c	Alfian Yogo	\N	\N	$2a$10$dUaqyIXz55Vo3UEF5zKbNeQ5MQ32eIndmBEheBUnWhcpP3zRIXzyq	\N	\N	e85dfa6a-4fc3-402c-b5db-c4ad7b487cb7	\N	\N	\N	2024-12-21 17:12:07.617378+07	\N	\N	\N	\N	SPOUSE	\N
297f52e8-f885-4891-9701-67a1f19521b4	Bahtiar Rahman	\N	\N	$2a$10$.Vs/ZJwIB0CUevE2uJ0GgOMJ0lEpX60Gz/EFLTeoATN09xTWKTpSC	\N	\N	81b511d3-6529-4109-9dd9-7e37371fda75	\N	\N	\N	2024-12-21 17:12:07.617494+07	\N	\N	\N	\N	SPOUSE	\N
0a405e39-f5c5-47f5-baee-09b4e99124ef	Subagyo	\N	\N	$2a$10$PoCeAjzUAak8.mIIzkelEO47iGs4iLrKdHF0zqZycZVfEdnE8/g72	\N	\N	9a364196-d812-4a7a-9f02-82bb4bffa64a	\N	\N	\N	2024-12-21 17:12:07.61761+07	\N	\N	\N	\N	SPOUSE	\N
26ad627a-476b-4e82-90bd-e290cc243158	Jonathan Felix	\N	\N	$2a$10$jqzI2ur9CtRFP.kSnwkqg.stiB/b0K.du4AHhDx4Vflg9mVuFbEeS	\N	\N	db8d01b0-b86a-441a-a9ca-2631dc7a1b97	\N	\N	\N	2024-12-21 17:12:07.617731+07	\N	\N	\N	\N	SPOUSE	\N
ef11f130-d9a7-49f4-b9b6-6f38570f37bd	Jaka Mulyadi	\N	\N	$2a$10$JSxhPsvrGmcSZMWcv9ijxOHylQWF2Iqyl6IWP6ZSFpkHgUgfMJCWC	\N	\N	6ab5acc6-9e59-4404-ba87-bc3aaaa98446	\N	\N	\N	2024-12-21 17:12:07.618023+07	\N	\N	\N	\N	SPOUSE	\N
bf3a5e73-90d5-4311-a607-05106d30e5c4	Nurtah Waji Ribut	\N	\N	$2a$10$OZkhxUJtSKhYraePvf8WuuHChNZM3Zg5IyyPW5gAI8Gi09n97oLEq	\N	\N	cd7f8ce8-c474-4add-b82a-804236251eb9	\N	\N	\N	2024-12-21 17:12:07.618142+07	\N	\N	\N	\N	SPOUSE	\N
8da4356b-12c9-4570-8948-f205c41409e3	Adi Suryono	\N	\N	$2a$10$BFWRGOl7NczQj7kaKcODseC02Kn5p7llL81qesiYpgck7v51kccXe	\N	\N	968439e5-68ec-47dd-a42f-3cc9a072156a	\N	\N	\N	2024-12-21 17:12:07.618454+07	\N	\N	\N	\N	SPOUSE	\N
9121ea82-d97a-472a-ab8d-e237d06f701c	Purwanto	\N	\N	$2a$10$KG40V9cYhFlj6XBGY/4EE.sZVvT6a13lHw7JfYw6W1JCPR8EMRD/a	\N	\N	e2bb140d-182f-49f0-a413-ebc10cc947f5	\N	\N	\N	2024-12-21 17:12:07.618574+07	\N	\N	\N	\N	SPOUSE	\N
1d39a6b6-0174-4cfa-8036-390843b723a0	Fajar Ari Wibowo	\N	\N	$2a$10$Z6mFXXWH9DzZwJV3L60z5ODSEWgKFOHc.4ACy1vtRegbV88/5z8oS	\N	\N	bd4577b1-5492-4b67-82df-cae65061c14e	\N	\N	\N	2024-12-21 17:12:07.618697+07	\N	\N	\N	\N	SPOUSE	\N
1a76aa7d-74e8-474a-b6b5-97ecd78f2d8c	Faozan Saptadi	\N	\N	$2a$10$JEr0dIf/RjGkliGSEC8.cOFv5V1.QGjGByZ9iK2JMnpyV1V.eY052	\N	\N	c4993797-96dc-40e6-8f02-bb9edf86e1ce	\N	\N	\N	2024-12-21 17:12:07.618817+07	\N	\N	\N	\N	SPOUSE	\N
6953c61f-e4d1-484d-b037-2e4f324c06dc	Harmanto TW	\N	\N	$2a$10$T3L29OMhT812QlArncq63ORNHmaYsig/YabJqMn87QtJDyuVBZpcm	\N	\N	7365f752-c37e-4520-a1c3-32406817f21e	\N	\N	\N	2024-12-21 17:12:07.618946+07	\N	\N	\N	\N	SPOUSE	\N
9abc5512-a06b-47c1-aa43-01f36f4e9c48	Harry Subagio	\N	\N	$2a$10$SWbatZRldpRDQwz1AorS2.qQ/EfoKXuvsYthMitXEgeaCNLkSdDQO	\N	\N	1aedb564-a280-41b7-9234-8d6bcee75bc3	\N	\N	\N	2024-12-21 17:12:07.619066+07	\N	\N	\N	\N	SPOUSE	\N
6b80e9ac-70ec-4ea5-b0bc-83cb1705e351	Erwin Tubun	\N	\N	$2a$10$vrvxJrG9Hfar8uEsgvIMAOQA43hjOdpAaRyFSgu.LD0EcxTNYEVuW	\N	\N	3055b67a-ebaa-4948-9bd9-d72a2a259c79	\N	\N	\N	2024-12-21 17:12:07.619194+07	\N	\N	\N	\N	SPOUSE	\N
6df4454c-7880-4d78-97d4-ce70534f9d1e	M. Intan Haris	\N	\N	$2a$10$NmelRwEeheCxz85zRxp01uQvkGPB3U5XTItSdGrKk002gJjQwTeAi	\N	\N	563596f8-2aae-459d-ab53-3d4c1df656ae	\N	\N	\N	2024-12-21 17:12:07.619314+07	\N	\N	\N	\N	SPOUSE	\N
7c91020c-7400-4b35-9161-c1709fc6f5e0	Antonius Irwan	\N	\N	$2a$10$h69cW8CzDUlAHg72BAfUPu25489Ys6.hSkrc5mwqDbLjmaEvPZ0AK	\N	\N	ed93dde8-5dc5-4b27-8ea4-396c1babfd77	\N	\N	\N	2024-12-21 17:12:07.61944+07	\N	\N	\N	\N	SPOUSE	\N
f998956f-512a-4603-b8ae-f8a4a7e4a528	Dharma Arindra	\N	\N	$2a$10$BZLOR1wQt9dn18BhhrouZODlt5y40jNdRO53dBpMnZbn5ijGjoATK	\N	\N	3a2f7112-de3a-40b6-89dc-bf77dd3cd495	\N	\N	\N	2024-12-21 17:12:07.619561+07	\N	\N	\N	\N	SPOUSE	\N
77de06f7-d48b-4bbb-9f43-61eabe7ffe0b	Nanang	NA	NA	$2a$10$dtthFX9GmfQ/iajSoe4iaeybajOVYb/mJ4y5pl4/Vq0mLzzHp.exW	\N	\N	629fb22e-33bc-4714-a9ef-f2fcb1260aa4	\N	\N	\N	2024-12-21 17:12:07.619737+07	\N	\N	\N	\N	SPOUSE	\N
8c9b8151-5143-494c-91e1-ff2b523600ca	Wendy Chayadi	NA	NA	$2a$10$IQIZNvEy1VYOMOdCNIitEuAdfPK15Gmok1w1sqAfFOjGR/H2Tpale	\N	\N	1a013165-bda8-4e3d-b1bd-44629bdfef60	\N	\N	\N	2024-12-21 17:12:07.620105+07	\N	\N	\N	\N	SPOUSE	\N
16dc1583-7b6b-4c1c-be5f-f86cd0482908	Syahril	NA	NA	$2a$10$L96mKrfY8PKHXAneS728ruDeZn39yuqzpBg39p3DX1VSkwmxqutt6	\N	\N	45a52491-47f0-428a-8346-de6867a735a2	\N	\N	\N	2024-12-21 17:12:07.620233+07	\N	\N	\N	\N	SPOUSE	\N
778efc54-92ba-4892-9048-dcbbb041a452	Khairul Azmi	NA	NA	$2a$10$GNguzJBdaAGRKRzPbZg1WOn8tUPxXWhuWMPjNxh8PicugF8tKawb2	\N	\N	c7d42c50-c8cb-463a-9f9f-22d53638ff1f	\N	\N	\N	2024-12-21 17:12:07.621017+07	\N	\N	\N	\N	SPOUSE	\N
6e5c317f-0b6f-47cb-90a7-4cee8ab837bb	Rizal Amri	NA	NA	$2a$10$Goonb6XotgF3z7XMIl.Eu.ZDNP6abfSsm05fCFlDfq2H/9zxrNon6	\N	\N	082461c6-aa15-4c33-9d5c-b70524202ea5	\N	\N	\N	2024-12-21 17:12:07.621139+07	\N	\N	\N	\N	SPOUSE	\N
f7fca9e4-965f-40b1-9e38-baa98607128f	Denny Lalenoh	NA	NA	$2a$10$Z3yYYyQ4auVnqgVODwh3yOxB2YNpsZ9AKQGhVhZVwkLbcN.I/I/RO	\N	\N	5516713f-12c9-4906-bb4e-a8713d1baad8	\N	\N	\N	2024-12-21 17:12:07.623642+07	\N	\N	\N	\N	SPOUSE	\N
7172e54c-9cc5-4c56-8fe9-b0a4e6b6cedb	Menlif Kowal	NA	NA	$2a$10$qaAmtRN6lncL13tolCYP3.xk/mSW5Fm7tuSWOUgb5mTLmfCk6mrk.	\N	\N	22b1acc4-d5d5-4197-a04b-a811255e0bcb	\N	\N	\N	2024-12-21 17:12:07.623754+07	\N	\N	\N	\N	SPOUSE	\N
3c25a5ba-5342-41c1-8cb3-31e3e3baa4b9	Mechen Leatemia	NA	NA	$2a$10$Yb2y1iCrars2q8.RQgdwA.O7QJ6mk2hvuzutRBVZHALqG/fiJlBcG	\N	\N	cb0f28ae-4b19-473e-af67-f6c6acc53c2c	\N	\N	\N	2024-12-21 17:12:07.623864+07	\N	\N	\N	\N	SPOUSE	\N
2852d71a-094e-4dab-87ce-946ab0b8035c	Dicky Kumambong	NA	NA	$2a$10$UJ/kepnXvWKbbxkr7SWldOTtsvOGnxGeI81sbejUjf.YUq8FREuBO	\N	\N	27082c11-ff2b-4e1b-b98b-db28b3493d9a	\N	\N	\N	2024-12-21 17:12:07.623975+07	\N	\N	\N	\N	SPOUSE	\N
0753356a-88fd-450e-8032-70b33a4378b8	Septian Yani	NA	NA	$2a$10$G.L.eXOYCH9ptfwZA0qJO.KX5KCKRuV7NMHPXzXv8siVdqAFWqmr2	\N	\N	e9ee6a9b-7e47-412b-9789-93733c63de76	\N	\N	\N	2024-12-21 17:12:07.624091+07	\N	\N	\N	\N	SPOUSE	\N
8c8ee5a2-ee0f-4d8f-94bf-ad8c62538c61	Andries Mandagi	NA	NA	$2a$10$GyOOcHreOgCt96r6m4i7C.244f7oMwFZutOHRS5VP/RWCnAnuiH3K	\N	\N	c68a5035-d120-4ef7-8775-92de661771dc	\N	\N	\N	2024-12-21 17:12:07.624193+07	\N	\N	\N	\N	SPOUSE	\N
ef94274e-65e2-4d4e-9f8e-bdff50a2d297	James Siahaya	NA	NA	$2a$10$3tIDtw90ru9AjLpi/L4Vpu0fL4vkfYzAhcJs.Zwo99G8zSuCApGrO	\N	\N	76f3110c-7bad-4b89-8007-81b624dd7521	\N	\N	\N	2024-12-21 17:12:07.624309+07	\N	\N	\N	\N	SPOUSE	\N
be5bd578-5297-4815-ba2e-cacd01dddc65	Benny Toumahuw	NA	NA	$2a$10$h6TEDJ.aGkjWWQdz0rWoYuggzmYsRrlC5.ORgE8kq8vnTHC0qx7Nq	\N	\N	66559272-7c63-49ab-98af-fe555c2173ac	\N	\N	\N	2024-12-21 17:12:07.624408+07	\N	\N	\N	\N	SPOUSE	\N
8490a48f-019e-460d-abf2-05e93f9be606	Rusmin Thaib	NA	NA	$2a$10$yH3AoExpwz4ymadogaSfPOC7f8CCJNovZh1owed3XgU4Mj7yElFti	\N	\N	bc5b858e-7475-4786-a821-3e5bd55255ad	\N	\N	\N	2024-12-21 17:12:07.62452+07	\N	\N	\N	\N	SPOUSE	\N
5603ad88-0ed3-4c54-8190-238f6ffadf46	Andrey Tahapary	NA	NA	$2a$10$km8oUBl8.BhZMgd7mZjoCONfIOuHnk1s9gVBFNXqno0kZ9P9JE1o6	\N	\N	1a7cd057-859d-47ee-98be-5be24924da7e	\N	\N	\N	2024-12-21 17:12:07.624622+07	\N	\N	\N	\N	SPOUSE	\N
fee3656b-1ab8-45c6-9d08-1a759d6e0835	Defry Mawuntu	NA	NA	$2a$10$hRwClkkNoI6f3zCzxf76JOKWhWHqQX57Ujy.nZEmpotu3IF5hHWT2	\N	\N	bd7cc76d-6530-419e-b937-04d4772a80ef	\N	\N	\N	2024-12-21 17:12:07.624736+07	\N	\N	\N	\N	SPOUSE	\N
54e64d1b-927e-415b-90ee-aafc3bda674c	Muhtar Husain	NA	NA	$2a$10$88z1gdXprBGPKZO/LacfT.A/PiajHcer0qVzxyMNYkmHZ34eh3Jla	\N	\N	bc976241-e89a-4965-bab6-7b7b145187b5	\N	\N	\N	2024-12-21 17:12:07.624846+07	\N	\N	\N	\N	SPOUSE	\N
8b57191b-2930-4b52-8696-52c5d50a40ff	Samuel David	NA	NA	$2a$10$iH8uYZK..yzLHQgpwWncNeHykyalgs9j1bipVfjF2Jpiyg12i5Ea2	\N	\N	5a9b956c-fe87-4488-8c5b-7be8ad7f9430	\N	\N	\N	2024-12-21 17:12:07.624958+07	\N	\N	\N	\N	SPOUSE	\N
27fb8b86-df75-4496-85b1-1db41d2e8281	Frids Kowombon	NA	NA	$2a$10$8E4LiQIHqA6z.Wh.9gjzEuJ1krmYd41fR6XznyF6VTOJx85hlnP5K	\N	\N	b480972f-aed9-4923-813a-a974d9db78a9	\N	\N	\N	2024-12-21 17:12:07.625056+07	\N	\N	\N	\N	SPOUSE	\N
8042afed-dd99-4892-a599-fc04f0b6872c	Demmy Korompis	NA	NA	$2a$10$hebAB5msrhGKvTsEKvkdVeK8jTATtUueMYilBPJfN9hxcPrWbxpvi	\N	\N	650c0491-7b51-48c8-8ca9-4b4aed41079e	\N	\N	\N	2024-12-21 17:12:07.625162+07	\N	\N	\N	\N	SPOUSE	\N
cec76355-18b7-4739-bc1d-371022ad4ed7	Idham Djafar	NA	NA	$2a$10$s2LUoavUoBCfGB7jP9GKwOD5XMiepDW5jFI0zIs19Cqr7/0WSi0ZO	\N	\N	0fd92e44-fb17-4f83-9ad5-50b1735da14e	\N	\N	\N	2024-12-21 17:12:07.625266+07	\N	\N	\N	\N	SPOUSE	\N
81ef9651-2bfc-4f8d-a996-011d0ad8f779	Kunthi Permatasari	NA	NA	$2a$10$rSNrYxgajx1ueQ5DCCx9vO1uMhcVuKQOJT0ySDJl.VPYocaFvt3au	\N	\N	2930c520-d831-4609-89c3-c876c8f6d6d8	\N	\N	\N	2024-12-21 17:12:07.625557+07	\N	\N	\N	\N	SPOUSE	\N
e5926e52-1539-41db-9356-fba937a6746d	Rudianto	NA	NA	$2a$10$ZN69gYT1AN3PnlRfhPyAx.ZHHKeV3eZ51YdBPeU3mfMT5fUqzyiUW	\N	\N	4d5f5c15-d224-4652-b983-473ad8b345ba	\N	\N	\N	2024-12-21 17:12:07.625657+07	\N	\N	\N	\N	SPOUSE	\N
12b72192-d0b3-4d8e-8311-19c938f9e404	BOGY FIRMAN	NA	NA	$2a$10$WwtHKRsp65rwmue1iQ8sAem2k9aPfDvsY4I6Lw3uySoTrLTcwa/3i	\N	\N	e406ba0a-c9ec-4c3d-a00b-2dd292fb672b	\N	\N	\N	2024-12-21 17:12:07.625878+07	\N	\N	\N	\N	SPOUSE	\N
fcc3682d-2102-48c9-8065-fafa41fc39db	Syamsul Bhari 	NA	NA	$2a$10$Rb9DrBsts2d9qTw8hQVZ4.HbAlEQ2lvXjEm/teGl3/NZRstQ9G9m2	\N	\N	29c3c47e-a5ef-4e46-83ad-353a08c30dfa	\N	\N	\N	2024-12-21 17:12:07.626855+07	\N	\N	\N	\N	SPOUSE	\N
d8999bc3-0989-4b06-bff6-2ea747f68ee5	Nurdiana Malik	NA	NA	$2a$10$K4C4OgT6oB33crDzm4MbTe/JUsQ.gafA1Pd/Hq7a17iIDMEGJYMv.	\N	\N	956595f0-d6f4-4b3e-a52c-39748f7ec529	\N	\N	\N	2024-12-21 17:12:07.626966+07	\N	\N	\N	\N	SPOUSE	\N
f9853108-dc51-4252-b8d4-ce89a1eeb693	Abdul Hannan	NA	NA	$2a$10$LAGe0LyjmTHkWRptVaT7nuFajNRUi6nd2/Qtji56IuaTYWf6hjIg6	\N	\N	c05a3dda-6168-4dec-92cb-d8b61c9a0a5b	\N	\N	\N	2024-12-21 17:12:07.627091+07	\N	\N	\N	\N	SPOUSE	\N
90c92cc7-2392-4146-a82a-2ca4d0dab79f	Mifta Farid S Putra	NA	NA	$2a$10$UTS6OtX55mX/Hlt64SZZ9eXleRI7D5y3EcYCE.ioyMb2oU73OO5oC	\N	\N	183e54e5-5bed-4b56-9f83-96073c363eec	\N	\N	\N	2024-12-21 17:12:07.627228+07	\N	\N	\N	\N	SPOUSE	\N
dbde3449-166b-42f4-ac1c-166a7bde658b	Haerul	NA	NA	$2a$10$THGWCIHk0EKnF3D597XtbOPeXUDUMuxFmstyFbYAo80qwMZGUFPYq	\N	\N	b338e127-e330-476e-837d-211131a34d85	\N	\N	\N	2024-12-21 17:12:07.627361+07	\N	\N	\N	\N	SPOUSE	\N
c94035ea-1fb7-4bd6-9552-b30f83148362	Taqyuddin Djabbar S.	NA	NA	$2a$10$PerwaSSk8dqoMl2hdaVWI.1SbWrI91rG97fLpIENFO3N2NDamDs9q	\N	\N	b6798d49-3ad6-4088-882b-f786d113717e	\N	\N	\N	2024-12-21 17:12:07.627514+07	\N	\N	\N	\N	SPOUSE	\N
5903910b-b214-4672-8a2c-0d0680cf3652	Muh. Ashadi Cangara	NA	NA	$2a$10$gZBMjsqMoYx0onGHY1Bwhuu8CA8CtLrqfrWMuyt5Yjvvgb6HwFmA6	\N	\N	a32ea23f-6f3d-4528-8b50-a7bba6d77bf3	\N	\N	\N	2024-12-21 17:12:07.627906+07	\N	\N	\N	\N	SPOUSE	\N
39d29d39-31ae-4f3f-a01d-66b30c96f785	Nasir Umar	NA	NA	$2a$10$gtM/0VQ4RSPiN44eNUxjGuvFM66PYHko4pILtwIub4QpAwhf.uWEm	\N	\N	fa425cdc-5803-4fca-8c4e-47c18dbaba62	\N	\N	\N	2024-12-21 17:12:07.629199+07	\N	\N	\N	\N	SPOUSE	\N
dbe3d15d-32fd-45b2-aaa2-ac1dd4d38143	Andi Kasming Wadeng	NA	NA	$2a$10$bHyPuiLi1naue3lKcLUMNu0goL5BHjciwzWgSphI4VINgwzR2ZWLi	\N	\N	8226fd35-c35c-4df9-bc82-73969401a1cb	\N	\N	\N	2024-12-21 17:12:07.629379+07	\N	\N	\N	\N	SPOUSE	\N
a34a4783-f5b3-46bd-ad86-a7be2da4b144	M. Rasyidin Basir	NA	NA	$2a$10$bOvNT.XtNCtuTbGjDJqiiOaif4QPytVGOpx9F5kmlBEtW.4vkLJOq	\N	\N	7cb0bc9d-d12d-4627-893e-686970e6f07e	\N	\N	\N	2024-12-21 17:12:07.629483+07	\N	\N	\N	\N	SPOUSE	\N
7b2185ef-14be-4e57-8ef5-74a0d8bc438d	Firman Surnawijaya	NA	NA	$2a$10$83le7H5AC19ptAvxJcVhR.tjE5c6J7RojVCmTwusk/d/HS0TIFpPS	\N	\N	9e7d4826-f241-4462-b17f-412740d52d48	\N	\N	\N	2024-12-21 17:12:07.629605+07	\N	\N	\N	\N	SPOUSE	\N
0d5046a3-4c2b-4599-b1e2-59fcd61399de	Hadi Wijaya	NA	NA	$2a$10$E8qdS0BFnW.3zi0QpAf8AuqYaBsIz2IdsE4KCefD1QWaJ8CT3w7tW	\N	\N	d0dcead7-bf5b-416a-9b7a-8b078055edfa	\N	\N	\N	2024-12-21 17:12:07.629721+07	\N	\N	\N	\N	SPOUSE	\N
f08df598-5720-43ee-b22e-76e16e22f815	Aidil Ninsar	NA	NA	$2a$10$pi3p6r.9LgYfpa/h/.YgHuYFZA1PuAHm0EcL3nyjDdbHGW9vjWiVa	\N	\N	3a438425-4e7f-4bab-b5c0-814a62a9fdaa	\N	\N	\N	2024-12-21 17:12:07.629833+07	\N	\N	\N	\N	SPOUSE	\N
269b11df-cefa-4369-9733-398811269006	Saharuddin	NA	NA	$2a$10$M1sp2Ylw77UclUv66YVobuD/8.BnFAj1kHHivLHQs0mThy9gyG65.	\N	\N	5191fbe6-2f0a-480c-b2fb-68d6e60ff319	\N	\N	\N	2024-12-21 17:12:07.629954+07	\N	\N	\N	\N	SPOUSE	\N
6d5c6497-ba32-47f9-9796-e57e815f6a44	Jaenal	NA	NA	$2a$10$2giDH1LmnjizYt2SZCEOL.R2gdpvYoD86kA.pF.ZQXIVBSUBRH93e	\N	\N	5312f354-a8c7-4e21-ab2a-c0e9cb05e9f6	\N	\N	\N	2024-12-21 17:12:07.63036+07	\N	\N	\N	\N	SPOUSE	\N
9251a83c-e8cb-42ef-8d84-2964e1288bb7	Muh. Fauzan	NA	NA	$2a$10$1dC3LgS4uURHovNDkoMYNeGxZ8RWI1lFME5/CN45xKbLKdvALC7xe	\N	\N	a0ceb6ba-44ba-4e5e-b811-572573d7500d	\N	\N	\N	2024-12-21 17:12:07.630471+07	\N	\N	\N	\N	SPOUSE	\N
c9674a48-d1e7-465c-92ee-42b360104a37	Muh. Irfan	NA	NA	$2a$10$iJ7YftSS550obmyF3Dpp2ubfQgmvyDxaolvVmgJdN1g1Sb/.xcc56	\N	\N	508e18e5-7a6b-485e-a634-b8e1aefb1826	\N	\N	\N	2024-12-21 17:12:07.630583+07	\N	\N	\N	\N	SPOUSE	\N
10075437-04f2-49b0-8e45-a8ae4b1d17a6	Riskyanto	NA	NA	$2a$10$0tkxCdok3G0QAK1SazUdqO9GAsuIokZfR4k0hpr5epVusksatno3S	\N	\N	0df5a33b-6b62-41e3-99c6-b56b680d1c1e	\N	\N	\N	2024-12-21 17:12:07.63069+07	\N	\N	\N	\N	SPOUSE	\N
286ada7c-5ce3-41e3-89ee-9c3f0ca88900	Hendra	NA	NA	$2a$10$9JsBL3E82rUIRXjKmgHwm.QX.FzL7p4kq6CylXM6yzww01/Tmarpe	\N	\N	9b894c71-b2ef-4d54-b726-c790166aa5de	\N	\N	\N	2024-12-21 17:12:07.630807+07	\N	\N	\N	\N	SPOUSE	\N
8a6dd498-65a2-4aea-857d-2ce12d30a819	Abubakar	NA	NA	$2a$10$YnuwT5zuTro/EMf7M9jHLOdo9pMJpAPCFzaUJm5ShcDFv2.U5vf6a	\N	\N	ede7b8d7-6676-4118-863a-009117cad2f5	\N	\N	\N	2024-12-21 17:12:07.630924+07	\N	\N	\N	\N	SPOUSE	\N
e26630e1-1e15-4850-ad16-79fc47eb6615	Fadli Nurdin	NA	NA	$2a$10$.lbDX9HRjznD8H.HLmnTUOxGuCYgCuAoqPc4W/KoI/pGebW/xfrMC	\N	\N	5994f45b-8739-4cdf-a9e8-5c44156add97	\N	\N	\N	2024-12-21 17:12:07.631064+07	\N	\N	\N	\N	SPOUSE	\N
be48448e-2fea-4d5a-9aec-c9956fca1f54	Firman	NA	NA	$2a$10$TUelb9jtGYPTF1HDu65.vONZI/QTVCN7EDIixtCDMeSEBJOzsxJK6	\N	\N	54e90143-9044-4c20-b1c5-34394dfd504d	\N	\N	\N	2024-12-21 17:12:07.631175+07	\N	\N	\N	\N	SPOUSE	\N
79c3bccb-48cd-493e-82fc-6c6467fa2d7e	Malindo Katbar	NA	NA	$2a$10$KqbYp4WiVBrX55aPm6EmMuqKFEotNmZ8y9ocDS0A2VK8//tA0BQyq	\N	\N	102bce0f-3fdb-4cf2-b2f3-787dd92cc8f0	\N	\N	\N	2024-12-21 17:12:07.631281+07	\N	\N	\N	\N	SPOUSE	\N
a7c9ee1b-dea6-4206-9097-6984ef0d3ebf	Jefrianto Ariangga	NA	NA	$2a$10$sBsVv3kKkBRoWhFwLVsqqOo4AuUhqQYxAxB2bzsuoGK2pl98CAssG	\N	\N	a8163a77-c5b9-4265-9028-15fa0ebd3f90	\N	\N	\N	2024-12-21 17:12:07.63139+07	\N	\N	\N	\N	SPOUSE	\N
e167a2c4-05d0-4a1f-b9e9-57a656eb40ff	Marga Adi Widodo	NA	NA	$2a$10$0pXxXRqVrMZCn2IsJZ0AL.HgcCoYI4HQxZGsI1Guv1mEsSI/654gK	\N	\N	656f267d-6aa2-46a4-988d-35728839820f	\N	\N	\N	2024-12-21 17:12:07.631504+07	\N	\N	\N	\N	SPOUSE	\N
61421e2b-b063-4e3c-a965-ffc444b3f982	Irwan	NA	NA	$2a$10$clChxsf.hRqfyH6fTGR/Ve5HrkhI72Ls33eiXsU0s5EULmZFc93gC	\N	\N	13d6ef00-bc28-4a31-8d79-2f960942bf86	\N	\N	\N	2024-12-21 17:12:07.631611+07	\N	\N	\N	\N	SPOUSE	\N
4027d90a-ba6a-4d64-a8ed-5d2fc5fcea1c	Muh. Hasdar M	NA	NA	$2a$10$YxdMj0aFPBGWEgA5oZJf2e1oiwISf2/3LiTsOZXi3YwqGdM94Dbty	\N	\N	f0a340ac-93be-4aa3-a3ea-f46639ec62e3	\N	\N	\N	2024-12-21 17:12:07.631725+07	\N	\N	\N	\N	SPOUSE	\N
0fc3c1d8-ba00-4a3b-ad56-ccb0281e0106	Fachmi Muis	NA	NA	$2a$10$aydmYIrOjnNVwxwO1PM9ie4VBd5rf8gOp2e3/H9gwsljHFPPgxlue	\N	\N	b4bf6902-7f2d-4028-9e27-1b7e9fafac0c	\N	\N	\N	2024-12-21 17:12:07.631829+07	\N	\N	\N	\N	SPOUSE	\N
39cc590a-6729-469a-b1ac-503465eb4c1a	 Alfian Mardan 	NA	NA	$2a$10$AWMM3ij0RiaGljHcX4GJpOihl0CtmF0BWWum9R5kjJFlZ6TEj6Q.O	\N	\N	cac70314-03bb-4a0c-8aa7-5bbac09054b3	\N	\N	\N	2024-12-21 17:12:07.631945+07	\N	\N	\N	\N	SPOUSE	\N
4f8c9f11-9c4c-4774-9a4d-f9b54df6246e	Zulkifli Luthfi	NA	NA	$2a$10$Si.sN166u7HWkzJM6N1y7uN0n/aPhMo4VDtL4zVzLqT/4.Mw7Akpi	\N	\N	c2c02a88-6ba2-4658-a95e-7c7adfa789e6	\N	\N	\N	2024-12-21 17:12:07.632054+07	\N	\N	\N	\N	SPOUSE	\N
cada4b88-8897-4760-803c-3014a1fde774	Sudirman	NA	NA	$2a$10$oK8sGqHqSdN7kM2gqlMoauA53FqHmplLIwKnbJyy2FOiNfU0icXpy	\N	\N	6594a630-243f-45ce-9168-62c130716c2e	\N	\N	\N	2024-12-21 17:12:07.632176+07	\N	\N	\N	\N	SPOUSE	\N
9a183b4c-fa36-4fc6-bc89-e76c3c092d0e	Deny Kristiono	NA	NA	$2a$10$HAkErR315v.Cak2aqvFxsOVE/e8bw1dmlEukACIu2YbfqXR3Xf7Wu	\N	\N	f0ea7449-a1df-4b46-8806-631d71dd0dcb	\N	\N	\N	2024-12-21 17:12:07.632509+07	\N	\N	\N	\N	SPOUSE	\N
f88fe5b8-7419-4a0d-93ff-dcd14cb97215	I MADE DWI PARAMA PUTRA 	NA	NA	$2a$10$F9jnoThnzkpNCUxkgv6/juH2drGJStKm74oYDYr7XsuFRQD4RVNuu	\N	\N	9c4be4c2-fc3e-476c-8205-ff09702940bc	\N	\N	\N	2024-12-21 17:12:07.632817+07	\N	\N	\N	\N	SPOUSE	\N
3088e675-98f0-47bb-83e1-5f48a3f6b248	I WAYAN SUDARSANA 	NA	NA	$2a$10$XyVlT7uI.2fYmJAdNChI0el0cWw/v.9C7hm2sTEk2H3qy6e9TaST2	\N	\N	2db598a5-28a1-402e-a94f-f6262154f54e	\N	\N	\N	2024-12-21 17:12:07.632927+07	\N	\N	\N	\N	SPOUSE	\N
7220699c-f7c2-4598-a624-feac17550c19	Mujiburahman	NA	NA	$2a$10$unbAS50bqG.7400JEeP/x.J2xn9T91r/iGliGQyTQOgxwPXryQ3cu	\N	\N	59f436b5-4fde-4f00-933c-a86be0edf80e	\N	\N	\N	2024-12-21 17:12:07.63329+07	\N	\N	\N	\N	SPOUSE	\N
8a64294d-8663-43c1-a5c4-57fedd55a183	toto mustopa	NA	NA	$2a$10$Ia9ql0dBBXOhq3M5DDrCXOPx6Q3NIC56aClqQwCZu00OZtrUR.cc2	\N	\N	cee58102-21a2-4238-8937-0537d3909b18	\N	\N	\N	2024-12-21 17:12:07.633589+07	\N	\N	\N	\N	SPOUSE	\N
ca87cd95-fd80-4a53-a0b2-8db459833daf	Ardian Budino	NA	NA	$2a$10$5LkgxT0h0BpexcID3g4BOu9DRRF.27PR.vC2XXiVZkATYxzut07FW	\N	\N	e8c3b29b-0cc7-4f2f-937d-fa8fa0cd54ad	\N	\N	\N	2024-12-21 17:12:07.635773+07	\N	\N	\N	\N	SPOUSE	\N
8acdc192-34c1-43f6-a7e9-cc2246a426ff	Taufik Arfianto	NA	NA	$2a$10$vcrCjBv9vLyBkzZutNB4IuC1C0J6DIeh9XIPxDmUo9g8k4Y3FEgia	\N	\N	2c087dba-457e-4121-9196-2330328e6b23	\N	\N	\N	2024-12-21 17:12:07.635885+07	\N	\N	\N	\N	SPOUSE	\N
35f0484d-009e-4e27-a807-4d8f9fb0ac6d	Suwignyo	NA	NA	$2a$10$orYSjvGsuSTl.adHPflB1O34F3XaHjvmFTrGqaHugUXy1L39rdpzC	\N	\N	cd0e5903-6a43-4887-8a2e-42d20b5ca7f6	\N	\N	\N	2024-12-21 17:12:07.635991+07	\N	\N	\N	\N	SPOUSE	\N
81399f4e-c0bd-443a-a564-d6cba2ecd4a8	Subhan Firdaus	NA	NA	$2a$10$CZLR8zi7LZVy64Wfia05YOD0865uzpXJvhKuMRHBfgjjlcGFXKXvS	\N	\N	76909d90-287f-4990-b22f-57651432b853	\N	\N	\N	2024-12-21 17:12:07.636114+07	\N	\N	\N	\N	SPOUSE	\N
9a5bc6ec-c95f-4897-a8e7-9a5166b0193d	Nyoman Candradana	NA	NA	$2a$10$SkWkNtomVu7uXvB1cXFK4uanT06XqO56Z9DaB0H4d.qjvPs3syZGm	\N	\N	680c3593-3012-44e9-8a2e-e104ac1a9761	\N	\N	\N	2024-12-21 17:12:07.636231+07	\N	\N	\N	\N	SPOUSE	\N
6c308eb8-6222-4818-bded-f099a164c919	Edy Haryanto	NA	NA	$2a$10$eeB9HENiKLs6oHust3uiPOEwmp745clFS0NixjY7okmqTl045WaNa	\N	\N	fcbe4a73-4a70-48b0-b083-80a55c25344d	\N	\N	\N	2024-12-21 17:12:07.636343+07	\N	\N	\N	\N	SPOUSE	\N
be28eb26-1a30-41c6-94fd-4c78db603a19	Arif Suiwandi	NA	NA	$2a$10$tmMsC4jbo/Xa21YOgIOHf.MzP63DXODeYNJhkgX8gMmKsPIqfqAlK	\N	\N	d4316404-4cab-46f9-b1f5-9ae2042b3d1e	\N	\N	\N	2024-12-21 17:12:07.63645+07	\N	\N	\N	\N	SPOUSE	\N
cded9fa2-5802-4c73-9e84-77821803f4bf	Suyadi	NA	NA	$2a$10$DXT1c.tkApuADXyTVTvToO5pzO71hX6c6jP5JA3D6IXMexaKdbKHq	\N	\N	a6b3c88a-4ae2-4218-9138-b353972e6b0c	\N	\N	\N	2024-12-21 17:12:07.636555+07	\N	\N	\N	\N	SPOUSE	\N
3a8451ec-28dd-4ce0-88de-ab138a1ca015	Budi Berlianto	NA	NA	$2a$10$ebYOAMsAAiEpxm9uCXyeAexTYLZSoglW0d6xQrbr9khHXSPen1Bri	\N	\N	e3532bc4-60f6-4216-adb4-f373bdc7c77e	\N	\N	\N	2024-12-21 17:12:07.636676+07	\N	\N	\N	\N	SPOUSE	\N
2c2c9085-29db-4d00-89d2-6720a2e5914a	Ardi Rimbawan	NA	NA	$2a$10$wnznMTHSR6FX/1PvXvAwb.4LvWd3NQA99xsoFrmvcqtGx9ETrGEmW	\N	\N	ed21e111-3574-4049-93ce-0de115f8bef7	\N	\N	\N	2024-12-21 17:12:07.636789+07	\N	\N	\N	\N	SPOUSE	\N
ee9e5ce8-fefd-4e30-8a80-5395e47b7eae	Aris Yusuf Setiawan	NA	NA	$2a$10$lmilabebRM6B/J.0afyPCeHgHs4VU4KdO/EtGKiXbhjlLcGTP5Bi6	\N	\N	f32d944a-4de5-4843-9b1a-8ab2169d432e	\N	\N	\N	2024-12-21 17:12:07.6369+07	\N	\N	\N	\N	SPOUSE	\N
909ee984-49a8-4f00-a17f-132a15842570	Azwar Kurniawan	NA	NA	$2a$10$kq5Twakgds1i4JN.jMoOxu0dVYJjZcJDECHRM2HgN0nEfWg02S7XG	\N	\N	ee19f59f-fd80-4b4e-b53d-a8e03628c7a1	\N	\N	\N	2024-12-21 17:12:07.636997+07	\N	\N	\N	\N	SPOUSE	\N
7e5ae956-f052-4a39-951d-d138b9931595	Febian Arief YW	NA	NA	$2a$10$.vxK0a2WgKIeaSWqyqLfo.0.hTLzkUrqIO42xiKr0ZGa/ie5hHQji	\N	\N	834fb5db-d0e3-4e5b-b821-ebf2c11d4a7e	\N	\N	\N	2024-12-21 17:12:07.637115+07	\N	\N	\N	\N	SPOUSE	\N
933e8ee0-2db0-4d17-a24f-e15036345f77	Arif Kurniawan	NA	NA	$2a$10$7w3.F/9RzM3CnWgQDsT4ROT8u1DYqur21b93xl22GmBxC9rA6AqjS	\N	\N	65d0fc99-e014-434a-9fc0-292ce2ca679b	\N	\N	\N	2024-12-21 17:12:07.637224+07	\N	\N	\N	\N	SPOUSE	\N
5b1a3cff-fecc-4a5b-8553-7176af6b2b62	Erwin Prasetyadi	NA	NA	$2a$10$EAob3Wl9PT65czT2jSiegOWP/H.tGxZFQ34c/RezeYI9TFG32BSB.	\N	\N	4d5d24d1-973d-4686-af21-a8ee07ab9a57	\N	\N	\N	2024-12-21 17:12:07.637343+07	\N	\N	\N	\N	SPOUSE	\N
29a3b8e2-d29b-4900-911d-9d0260f4c65f	Bayu Prasetya	NA	NA	$2a$10$1IJCVD6pOahYbdthbJp/i..9eoTmg2M32h2AAwiZRv3yP1Yf1.nmy	\N	\N	38c8e67b-682b-4209-945a-56839ee66497	\N	\N	\N	2024-12-21 17:12:07.637454+07	\N	\N	\N	\N	SPOUSE	\N
0fc8d889-215c-4cfb-b6f8-443ed78834bf	Saifuddin Azis Q	NA	NA	$2a$10$hvH.EQjS4DgP.YWSqLhNZ.vSEnCHYeKCYqTUL9wdDofU.sND7fci2	\N	\N	3d0748fb-7b62-4c6a-b130-ac7226a54fd7	\N	\N	\N	2024-12-21 17:12:07.637571+07	\N	\N	\N	\N	SPOUSE	\N
89912b51-a384-450e-8e13-3a609f2fea84	Bitok Kasdik Kiarto	NA	NA	$2a$10$du14kFLbtLnsmWaF6QCQUOJ.kUtESM0VW4K0XdqaMbd8HK/Tyuaha	\N	\N	e245c6b7-b606-402f-9209-83c930e67086	\N	\N	\N	2024-12-21 17:12:07.637675+07	\N	\N	\N	\N	SPOUSE	\N
64030469-6aec-493c-8430-4a0e34fb4964	Benny Martha Dinata	NA	NA	$2a$10$4ZKXZIwaobSEwptcfk9vCerSpkHjK3WPA.BW7tWpIPYI48RWk12RK	\N	\N	090a0b7d-2503-407c-88f6-e4adbefe16ea	\N	\N	\N	2024-12-21 17:12:07.637779+07	\N	\N	\N	\N	SPOUSE	\N
2054f012-2dbf-4f0b-9482-7b2b0dc9c354	Eko Sudaryanto	NA	NA	$2a$10$jXNDn4CmbKRi/eUGuMFIXeiHwWMkHd0JdXpcO8dca9/l9Y2O/JNoa	\N	\N	6015153b-83a5-4a5b-a091-423e7b1dfd8c	\N	\N	\N	2024-12-21 17:12:07.637955+07	\N	\N	\N	\N	SPOUSE	\N
87cf5c47-87d4-48f0-8879-783f2635c772	Mohammad Syafruddin M	NA	NA	$2a$10$9iMgB6JjbN8W.N.rbZxom.bLXmFihY3aWoFXLQ.yKZEEqTq5flppK	\N	\N	a251cb08-dcff-48f1-aee1-8492d39cf2b8	\N	\N	\N	2024-12-21 17:12:07.638192+07	\N	\N	\N	\N	SPOUSE	\N
a7e73159-417d-4805-8425-4f1b388b64a8	Aan Wijayanto	NA	NA	$2a$10$XuOMf.zGB76.uzyq2.lsyOkcsirzt7v5y9U2/wdcSVbM15n5FZhnK	\N	\N	b64e5503-d8d9-49fc-8d2d-a9dbfc4785f7	\N	\N	\N	2024-12-21 17:12:07.638299+07	\N	\N	\N	\N	SPOUSE	\N
cd3e09cb-fd70-4ea6-867c-0aa33f759fe6	Muhammad Ridhowan	NA	NA	$2a$10$8usIZlCwfBscnO3q/Oqqde/u6VQBqVaChF7ysgpcy8JHN2wjymUti	\N	\N	54f9d8a5-ff3b-4b5f-a6a1-2068755bea67	\N	\N	\N	2024-12-21 17:12:07.638715+07	\N	\N	\N	\N	SPOUSE	\N
4e438aa4-c661-428c-846e-27fe92b4bf1b	Amansyah	NA	NA	$2a$10$dPHYFoLylmdUsEFwIhgPpORw1F48ZeL2QHN43SZ0Z1CimxvXF.Tpy	\N	\N	cb43e4f0-7ebe-4d30-8d19-7877f7eb966e	\N	\N	\N	2024-12-21 17:12:07.639004+07	\N	\N	\N	\N	SPOUSE	\N
cdf92480-a90a-4a4e-b7da-c63d6304d5bd	Santo Wangsa	NA	NA	$2a$10$dMCGsFdgZbOcl.xuV9dk3OKJB2dmjXJMQl2pOXc484QsFtsF.kXMe	\N	\N	badb75c9-b03a-47ce-a446-d920c56fa9e2	\N	\N	\N	2024-12-21 17:12:07.639108+07	\N	\N	\N	\N	SPOUSE	\N
19a2b6f1-6393-4ad8-88e3-5a2e23f67fd7	Hardi	NA	NA	$2a$10$7h1V3MPopHfqc7jYYCdareiQOsrlVpArf8/BYaw0Yz383DBwjHR5q	\N	\N	83b81d05-f8df-4f45-aad0-65ab30aba2f8	\N	\N	\N	2024-12-21 17:12:07.639215+07	\N	\N	\N	\N	SPOUSE	\N
541c944f-4992-454f-b63b-70bc33ecad8e	Iwan Slamet Widodo	\N	\N	$2a$10$rftFKriFkxvOauDxTHUgP.a8t6WcYLCzBKjolr3Ha6xOhXiablkA.	\N	\N	77d671a0-4037-4267-b533-616ef69a967d	\N	\N	\N	2024-12-21 17:12:07.639512+07	\N	\N	\N	\N	SPOUSE	\N
31aafad2-157f-4ccc-9ae7-fbea68859dde	Thomas Aquino	NA	NA	$2a$10$mEEmpyGawRwgpzVgS/rBXuqfEXVcQu6UNOpB35/2/J.Om5nzU0d8.	\N	\N	a770cf65-f9bf-4418-8493-f107d2500d6e	\N	\N	\N	2024-12-21 17:12:07.639955+07	\N	\N	\N	\N	SPOUSE	\N
ef8869b9-8f39-4817-be22-aabf8f1d2b0a	Yoga Pratama A.	NA	NA	$2a$10$Agwy08QOxVxklvsp2b8TU.RTqRRg4xhV1sstysuN53BAuf/tgFPHK	\N	\N	7ada2880-1b7a-4a48-bcc6-0b8668d5251e	\N	\N	\N	2024-12-21 17:12:07.640068+07	\N	\N	\N	\N	SPOUSE	\N
4deaf3c0-5e6c-4a56-a939-a7f70e4d1f6f	SUPRIANA	NA	NA	$2a$10$LmY32Sl3ZmgxGjA.Q3Z9Detps1yJ.1zQaCnTJor9KGcseupnMUuCS	\N	\N	94f37ab5-4e7b-4ce9-a723-8e100400657b	\N	\N	\N	2024-12-21 17:12:07.642744+07	\N	\N	\N	\N	SPOUSE	\N
270c15d8-3b5e-46c8-bd8d-e3ee336da9e1	ENDRIAT TRI WINASIS	NA	NA	$2a$10$DnS7urdbDnNLlOrKnCz5wene/DUStWmJnNTjwXE1XUGJal48cP3Y6	\N	\N	dd4091e8-e6d3-40ab-bba8-a871f9c5a4c8	\N	\N	\N	2024-12-21 17:12:07.642931+07	\N	\N	\N	\N	SPOUSE	\N
8efa7ba8-2006-4fd0-8e75-474571b81842	ARIEF FADILLAH	NA	NA	$2a$10$0JrBwcBIfglQ4uzapsfic.VyT61hoCTxkxvT02mXGohCXmn4PvHs.	\N	\N	743e1605-f448-439d-b8b9-fe6b0ee51d51	\N	\N	\N	2024-12-21 17:12:07.643081+07	\N	\N	\N	\N	SPOUSE	\N
b182e8eb-c50c-45f1-be95-9e469fda13f7	TJASWAN	NA	NA	$2a$10$I/TQWuUP16UThA08ydU40eqInQATzv1edadD3l5TKyttRFuamIGRO	\N	\N	2403e51e-1e8a-4b65-9b37-3aa532d36d0a	\N	\N	\N	2024-12-21 17:12:07.643226+07	\N	\N	\N	\N	SPOUSE	\N
6c7d7028-ccfb-4784-b594-ef09ca1a928e	M SYAFEI	NA	NA	$2a$10$xTp5YKOg.SrvW2/jwJ51MOL28XT7DBOpKzPZ.fn7JcqKSPWtEtbMu	\N	\N	d82ff157-9e2a-44b5-9db8-9c5d27a4b6c1	\N	\N	\N	2024-12-21 17:12:07.645239+07	\N	\N	\N	\N	SPOUSE	\N
ccb49c11-bb84-47ba-8b9f-212b26d1a797	MAYZAR	NA	NA	$2a$10$ylWG6mWC8NwlphqHUccRuuMsVvSdRCW82AEWXdG6iCQ/UpS6wW9Q.	\N	\N	0127cbdc-b74d-4229-9a9d-0d3982c762ce	\N	\N	\N	2024-12-21 17:12:07.645378+07	\N	\N	\N	\N	SPOUSE	\N
54596198-1689-4002-96da-16bd44035c80	SAIFUL ANWAR	NA	NA	$2a$10$JBF4Jp1pALpNUMhnJnsigOl2J2oTnAjSY3bHlWM3IAkVgBmvmNZza	\N	\N	b058e764-c4c5-4990-9b5b-48bccbeab186	\N	\N	\N	2024-12-21 17:12:07.645475+07	\N	\N	\N	\N	SPOUSE	\N
ae8fffdd-8b89-4ea4-a407-7dcbd1c0f146	HASAN RACHMAWAN PUTRA	NA	NA	$2a$10$T9a7GnpWYQc84oj2fMKNr.66ADXripvlALNZgIIRPkJ6UPhM0WyBK	\N	\N	6f4acda6-a14e-411a-b546-7adf6895138a	\N	\N	\N	2024-12-21 17:12:07.645678+07	\N	\N	\N	\N	SPOUSE	\N
58ee103d-0938-4af0-81a4-91d8a11b5c67	NANDI	NA	NA	$2a$10$jB4u8hOchObLOzhgsUUatOJs99OThEDoSWg7YpKTMX4TOpInJ20gK	\N	\N	24963ebe-78af-4bd3-85b2-3c9f404c745f	\N	\N	\N	2024-12-21 17:12:07.646683+07	\N	\N	\N	\N	SPOUSE	\N
09c810f4-2309-40f4-b10b-8287e35153b1	RAHMAT HIDAYAT	NA	NA	$2a$10$mKVS6F8QGLS3GHCA/2Qpa.4vu1flbqaGzQ9TWXO93Xd9wCFat9Ake	\N	\N	0404bbcc-25d1-4d8f-946e-7a329ba86d56	\N	\N	\N	2024-12-21 17:12:07.646984+07	\N	\N	\N	\N	SPOUSE	\N
ed98cc9e-a713-4289-85f0-57b28a110c84	Derwin Sales	NA	NA	$2a$10$2wRg/XBCXbAAjp.NccWSSuOECUafInXB4XjWKmYxt24XGoGpw.WdO	\N	\N	cb41be16-e24b-41e6-bae6-7292013d686f	\N	\N	\N	2024-12-21 17:12:07.647255+07	\N	\N	\N	\N	SPOUSE	\N
48f2927c-7f50-4823-9b98-d621781241c6	Agus Soleh	NA	NA	$2a$10$WXQqSuIyspjTUTbdkrxz.Ood0ZhGtmbTkvc/qvddd9nXan9P5kRGW	\N	\N	89262c3d-f897-47f8-a720-1aa19b9e67bc	\N	\N	\N	2024-12-21 17:12:07.647376+07	\N	\N	\N	\N	SPOUSE	\N
fe9dceec-6fbc-4728-bfa4-11e74b6c453b	Sutarto	NA	NA	$2a$10$PskSw/33RIwZ7KmiDD.T.eXqWZ4E.rDTj0pGL7idSNZN3/EIqk/ei	\N	\N	af874ccd-33ce-4db4-a8d0-73a474ad775e	\N	\N	\N	2024-12-21 17:12:07.650926+07	\N	\N	\N	\N	SPOUSE	\N
9497903b-921f-4363-94c2-9b9df9b48a3f	Bely	NA	NA	$2a$10$nj9.hzOeTGrVm0d1ymVCfuHTFYs2FMYwBIS.HkiHHlqSr0P/okt1y	\N	\N	33354926-92e5-431f-a27b-e824215b9d18	\N	\N	\N	2024-12-21 17:12:07.651045+07	\N	\N	\N	\N	SPOUSE	\N
c1efb911-99a0-41ea-97a6-c06a5814e0a8	Sepriyadi	NA	NA	$2a$10$Kip1ECoNV5wB8NicwbMJcOn0W34OLhD.Ktywrx/Yn16/Fvz3U95B.	\N	\N	db3c2089-1a32-4fd6-9a98-ad993be7c260	\N	\N	\N	2024-12-21 17:12:07.65115+07	\N	\N	\N	\N	SPOUSE	\N
61b184ab-661d-4a73-8c04-e210f92123fc	Herman	NA	NA	$2a$10$jkY3DU3VYUiPidAcdXiJDeQUaG2ECVC.gidnGW53qwVJKUHwGSP4e	\N	\N	50be8b31-1a6b-434c-97c3-1aa4ec8f8421	\N	\N	\N	2024-12-21 17:12:07.651588+07	\N	\N	\N	\N	SPOUSE	\N
f94c16a7-0777-4151-a0cc-dd41037f2dc5	Asep	NA	NA	$2a$10$SufqGFEwl4YdzIkFqrloquYniAiY0kx3b34Sm1cGA.DuMWJ9GZD82	\N	\N	cef1d390-5e47-46ac-b30c-cec41474d6f0	\N	\N	\N	2024-12-21 17:12:07.651881+07	\N	\N	\N	\N	SPOUSE	\N
f5f4edf4-b58c-42c6-81cc-6e344410db06	Yana.	NA	NA	$2a$10$so0/fy3SNKQPrLVy.EiSZOYnqECoCe4TN73aaXKvXnLw.oTAdoqCa	\N	\N	7fee13db-ad98-4ba6-abb1-39c247262cf1	\N	\N	\N	2024-12-21 17:12:07.652043+07	\N	\N	\N	\N	SPOUSE	\N
c0fc7e53-8b94-4e00-a462-1432eb04d887	Soma kamiya	NA	NA	$2a$10$ivP8lU5vyeWLfTS9pm6FYuWZPyQpDnFknX8yboYEkmj92SJeGimei	\N	\N	ab270fb1-9a86-4340-9969-65ae6b69ac9b	\N	\N	\N	2024-12-21 17:12:07.81638+07	\N	\N	\N	\N	SPOUSE	\N
04b2f054-a57c-4bba-ae14-9c3bec329a4d	Ryo Numata	NA	NA	$2a$10$fHIDNQ8xSVEmwPnhwYPgteGzHhPRCB7krYQ4KNvFgDKdqdCBi5K06	\N	\N	cb77eae7-c628-4ec3-bb5a-3cd584346231	\N	\N	\N	2024-12-21 17:12:07.81693+07	\N	\N	\N	\N	SPOUSE	\N
33e0832c-d777-462b-a097-f35de96c6168	Safrijanto	NA	NA	$2a$10$RVzrDK5FGtpul3OZhTg8HuDVvgMA4nj.oDRUTU8/VQF0rerDnCqa.	\N	\N	840f9bc9-58d4-4db5-8e01-404770f82f9f	\N	\N	\N	2024-12-21 17:12:07.82208+07	\N	\N	\N	\N	SPOUSE	\N
7050c048-f904-43af-8200-b03864e65a5b	Aryon Douglas Sihombing	NA	NA	$2a$10$w.yCpavvvgkhvIuZETDKzOamERlOvJsBx5ACWdP8kZSev1TG458DK	\N	\N	899a1a10-4b43-43fa-a577-20b05fe632e0	\N	\N	\N	2024-12-21 17:12:07.822348+07	\N	\N	\N	\N	SPOUSE	\N
23da9b57-7920-4c78-aa02-f54544d05d46	Anton Bahtiar	NA	NA	$2a$10$gZD6GJUlt.La6oTPO2KwGuN.eTQ.6zzQaxjeClY8EX2FGjacOygei	\N	\N	2d6aa41e-3c80-4df3-a230-00f251b88a5b	\N	\N	\N	2024-12-21 17:12:07.825071+07	\N	\N	\N	\N	SPOUSE	\N
216dac3e-7f05-438c-9335-06086836be20	Warsino	NA	NA	$2a$10$r65oCBDjeoWdLGHOZcbrQe7pOfmuJuVAhDO1Z/HDc19jRM5EGFxZy	\N	\N	462bb537-4fbf-4079-9b37-0519eb55e9f2	\N	\N	\N	2024-12-21 17:12:07.825267+07	\N	\N	\N	\N	SPOUSE	\N
5b59b2aa-265e-4472-93f3-c1d99186ebc8	Asep Kurnia Permana	NA	NA	$2a$10$A/VwFBEYBi3BN.9fGXCfOOd3d4wgoM7AEJ./VZ6g4RgDR.fGgi4pC	\N	\N	d3c218b5-cb6b-4cb1-b3a3-9423f19b7676	\N	\N	\N	2024-12-21 17:12:07.825405+07	\N	\N	\N	\N	SPOUSE	\N
366706c2-18e4-4fb4-ac87-62931dd4d75e	Edwin Prihadi	NA	NA	$2a$10$pRfxGScnlsGYILqDQV/4re.ElU6NPYGAaYoI5LYfwKrjh6oMXuM.K	\N	\N	f0c9122e-51a8-4976-b263-a13109c527fc	\N	\N	\N	2024-12-21 17:12:07.825566+07	\N	\N	\N	\N	SPOUSE	\N
521985f8-7eb8-4203-89d3-9f2549dab647	Rojih	NA	NA	$2a$10$xJbqKrstqqCIbj1iGI/odOWouSDmNG0y9/dBiiJmscIAf/jg.ACJO	\N	\N	a70564bc-e642-416e-99bb-982c3e764147	\N	\N	\N	2024-12-21 17:12:07.825777+07	\N	\N	\N	\N	SPOUSE	\N
b0821654-eb6e-4736-b9b2-00194fd376cd	Indro Yuwono	NA	NA	$2a$10$XfhX1c7TPeE9h/BNKS6zD.FUMk9IyAk2IbbjRE4LUj1GcclSWGxrm	\N	\N	a356265f-0377-45e9-b09e-fa69f8b07957	\N	\N	\N	2024-12-21 17:12:07.826086+07	\N	\N	\N	\N	SPOUSE	\N
fdce2678-e267-4130-a450-f88e661c357c	Indro Yuwono	NA	NA	$2a$10$.WH6tQVsg.JOxHe/UG6W.eiOIBxqTm2hl4zg24geCdNcxBTbN9TF.	\N	\N	ea35900d-6326-49fa-869f-1ceca32c89b9	\N	\N	\N	2024-12-21 17:12:07.826597+07	\N	\N	\N	\N	SPOUSE	\N
11315003-ac3f-4756-b516-bc79d65cf9df	Amrullah	NA	NA	$2a$10$VpuldYu/hW2dUJ84rZOWpuIqFHpFOGCFBH3SJ4shMrgIfe2X4YV.G	\N	\N	d5cd83ff-07cd-483b-8a51-648820b00159	\N	\N	\N	2024-12-21 17:12:07.826788+07	\N	\N	\N	\N	SPOUSE	\N
58c65d29-99a9-46a6-8bd4-47a768d17ebc	Wilheimus Kado	NA	NA	$2a$10$iP47d56c2qk5myFX5ZqTwuqJ0Gu11SbV3EMBtJUB5.6Y7prozgjUm	\N	\N	72a504a0-e236-4bc6-a272-066761ac752d	\N	\N	\N	2024-12-21 17:12:07.826967+07	\N	\N	\N	\N	SPOUSE	\N
bb26bbc6-f477-4483-9a2b-751ed4b65aa7	Hajat Sudrajat	NA	NA	$2a$10$TIr9q.cK/G5zG0iYguQ8P.eFGhHgkJbtit5vj2SxdLAu77X81osKu	\N	\N	d12f80c0-de74-4f9f-88cf-962c9dd42595	\N	\N	\N	2024-12-21 17:12:07.827184+07	\N	\N	\N	\N	SPOUSE	\N
6ac4357f-22e6-4724-869b-20651d3aaff5	Mardiyanto	NA	NA	$2a$10$lloHKNZRE7mJLcLj3uD4JeHfo.vGEpSwEQKRHGLcSi17IyOhO.zem	\N	\N	d4af4a6a-6339-4076-b1d5-8c57767186c9	\N	\N	\N	2024-12-21 17:12:07.827445+07	\N	\N	\N	\N	SPOUSE	\N
b2edcf00-33fa-478e-b2d4-cffa984ff7b2	Toto Kartono	NA	NA	$2a$10$1T1cARabyX1crw/UY0jpKegDq021dSw.yI/4PErYqrAe81QoEug9W	\N	\N	acfb441d-91e3-4d27-853a-e4305f1a4a03	\N	\N	\N	2024-12-21 17:12:07.827649+07	\N	\N	\N	\N	SPOUSE	\N
e5943886-d80e-4b96-8db4-0a2f0d57e4b7	Sumardi	NA	NA	$2a$10$4qn4AdTFOdO4PyzgM2SU3OUBX/gyeEetewQc.BE2rUSCP1BGbHnnu	\N	\N	d54a7fc8-2a40-4634-98ce-928bf96ab427	\N	\N	\N	2024-12-21 17:12:07.827822+07	\N	\N	\N	\N	SPOUSE	\N
03315fe1-a6d9-4eb0-a7e4-955eb5ff0795	Bogy Firman Saputro	NA	NA	$2a$10$oSKBaOpajyKGHW1pp6uAXehw.MWVXKjIt481KMMkkRQ84PPaLQtLy	\N	\N	274e900e-e03e-4600-9fdb-aaae7827c1d5	\N	\N	\N	2024-12-21 17:12:07.828228+07	\N	\N	\N	\N	SPOUSE	\N
da562e83-86f8-43b2-b991-9ae064d0dbbe	Subo Kastowo	NA	NA	$2a$10$7USvN7RIRh08f/xB2d7EveHXXo5VsU2tWxzqrFs4l9GrLISXqdFMa	\N	\N	27adc29b-03fe-4084-9306-0f3ccbf8e521	\N	\N	\N	2024-12-21 17:12:07.828838+07	\N	\N	\N	\N	SPOUSE	\N
602c363d-6f89-4392-85bc-8a2957619997	Aji Prasetya Nugraha	NA	NA	$2a$10$1v8QK4I//od65310dcHlWuoui32UyXwPoN8YgYcVg2sfDjaVn58Tu	\N	\N	c39b5e73-ce7c-4848-8dbd-dc3a82d480f2	\N	\N	\N	2024-12-21 17:12:07.829423+07	\N	\N	\N	\N	SPOUSE	\N
ff83e749-a03f-4dec-a793-3d23d3108777	M.Sigit Yulianto	NA	NA	$2a$10$muPm32.EdKeYydfhiarKT.Z6piRnNxMyIzv3p83NyxFWcmDKPaCN2	\N	\N	02bae530-d4a5-4924-b048-c9dee7115256	\N	\N	\N	2024-12-21 17:12:07.830078+07	\N	\N	\N	\N	SPOUSE	\N
845d1008-5fc7-4e83-8d03-63def11dae72	Novi Feryanto	NA	NA	$2a$10$XHR7FY09AWx1OvJbOpYvq.JvmHizT7TDO.OrDrz0fd77Iq9UWRYUC	\N	\N	90ce1176-9995-4933-b401-59bbc4772b2b	\N	\N	\N	2024-12-21 17:12:07.830322+07	\N	\N	\N	\N	SPOUSE	\N
86a21f40-6da9-40f2-91b7-59ef74b5777f	Lely Prasetyo Negara	NA	NA	$2a$10$qiIHDMisnOFNNRnWfMC8CeKwmp.5.NwaCWlxHPcB/UpM2Q5DKi8F2	\N	\N	e8daf778-cc80-4eca-b2a1-434554e5e464	\N	\N	\N	2024-12-21 17:12:07.830828+07	\N	\N	\N	\N	SPOUSE	\N
68ffba24-cc96-4f83-8f36-1e0ade95d240	Reza Agung Andrian	NA	NA	$2a$10$K4n2yPaCa9KccjwAZzGTfe1ybrmiiWONrlRQILoGAKIfIpAyx5EMa	\N	\N	ac022a6e-911f-475d-9ff0-f4cedc254779	\N	\N	\N	2024-12-21 17:12:07.83172+07	\N	\N	\N	\N	SPOUSE	\N
a7c7e887-cbb3-4196-83bd-eb5e867fbe4d	Amrullah	NA	NA	$2a$10$VEMAhZVNI.ARK6nyXepUHOYEHrr.v1fJggMODsjZK2uf7.GaqQ4Um	\N	\N	5285dabf-0ae0-465a-a872-6f78dae8bdf6	\N	\N	\N	2024-12-21 17:12:07.832063+07	\N	\N	\N	\N	SPOUSE	\N
c49aa911-6955-4983-ab4d-2956a90ba872	Ahmad Fauzi	NA	NA	$2a$10$HFwFHsoGPnJGV6cvqhBe.eBxiHivZ9Ii9uqL4eX1SuOSAcSCr8EgG	\N	\N	83c548d9-bc4e-4e4b-8c3c-2ffeac6cdf98	\N	\N	\N	2024-12-21 17:12:07.83269+07	\N	\N	\N	\N	SPOUSE	\N
f008fc61-a1cc-4d33-9eea-3c49b9ae9854	Wahyu Dewanto	NA	NA	$2a$10$yXvoy1Mzm683Lr92I/iJT.JzPQo1Uzx/25daLkTppPeLV.2qaA1Ea	\N	\N	fcd37da6-c623-467a-b5e5-722cc5fe78c4	\N	\N	\N	2024-12-21 17:12:07.833048+07	\N	\N	\N	\N	SPOUSE	\N
17d720ec-ebdd-4b14-9cc1-71bc0b148c96	Sunarta Ruhiat	NA	NA	$2a$10$VIH8eI4HP0ChZBZzWD9hWO/qyKxzWDRN98TEajP6xiWkFZ.vIyM5S	\N	\N	c114b845-aaa2-4ae5-a497-2c69474106fd	\N	\N	\N	2024-12-21 17:12:07.835422+07	\N	\N	\N	\N	SPOUSE	\N
f9561043-6464-4821-9b8e-7f11c17578d7	Suhendar Ferdiana	NA	NA	$2a$10$S4tPHNnGgmX3/TsQ3EMvK.TH2pqQC8vyUNT7RF1sqNeJulLCXISlm	\N	\N	069fb314-cbc9-4c84-bb39-9faf76bfd418	\N	\N	\N	2024-12-21 17:12:07.835583+07	\N	\N	\N	\N	SPOUSE	\N
030e4151-ef44-4e7b-80bc-0399c4d0a83c	Endi Suhendi	NA	NA	$2a$10$Qkrjg39egvzVJThX9RZmTehXBEOFqpte9yhMtoaEV8swAuY3dLV/G	\N	\N	a1289265-5598-4f68-b071-21357a12f875	\N	\N	\N	2024-12-21 17:12:07.835759+07	\N	\N	\N	\N	SPOUSE	\N
b7e63d4a-cd07-4ed5-bd86-402863599307	Ahmad	NA	NA	$2a$10$RTdC0oqaLXMgy5gulmDl5.J7kwg/hFevbTqrAQn95ZAhWJiUXxdMS	\N	\N	58edbf42-43b5-457c-941d-e6d7f91e8195	\N	\N	\N	2024-12-21 17:12:07.836304+07	\N	\N	\N	\N	SPOUSE	\N
1fbe49e9-c782-4e68-8c08-5b644425ec65	Agnes Theresia Chang	nezchank@yahoo.co.uk	081250040777	$2a$10$Q7/mfg.xd/GR2It/hcDwCe4Mhd0mu10IUQArRKDDo/Gpas2udSCbK	\N	\N	7979fd16-84ea-4870-b764-5d84a9098db9	\N	\N	\N	2024-12-21 17:12:07.836654+07	\N	\N	\N	\N	SPOUSE	\N
6762266a-a4f2-41af-a3f9-3fd664e03341	Devie Anggraeni Winto	dwinto@gmail.com	08125116016	$2a$10$73I5C76qjvh/O7oZE0O6e.r79VuzlV5fYzl/yOmEh5Qh3EyEtcw.S	\N	\N	71644bbc-c1a1-4f2f-b573-b578ed1d828d	\N	\N	\N	2024-12-21 17:12:07.836765+07	\N	\N	\N	\N	SPOUSE	\N
4c5ebb3a-8f87-49ce-afba-354a71017c02	Hanaluh Candrayani	hanaluhcandrayani30@gmail.com	085319778888	$2a$10$ZPPGbc4lTkeqFNCfyadOc.e8IxDpWpQEcv2E8HgLX2InjFywI.Qr.	\N	\N	cdf2c28c-3e15-4f54-89df-7c0a74e5b672	\N	\N	\N	2024-12-21 17:12:07.836884+07	\N	\N	\N	\N	SPOUSE	\N
a41b7bb7-c748-4c83-b8c0-549513cfec5c	Suyatno	NA	NA	$2a$10$pNzz8Xz5uxvOLqTQaSXOXupwk9HF3pGWjCx70j84fzL1Q5L/nIWjW	\N	\N	cae0e5c9-60a4-458b-b4f7-5d589fa98d07	\N	\N	\N	2024-12-21 17:12:07.839515+07	\N	\N	\N	\N	SPOUSE	\N
58a297ac-b7bf-4d2b-8340-0d7da3bd551e	Cicilia	NA	NA	$2a$10$RIl77ihSYFNB1w6jqjEoi.h.guPuCJDianENV1KzU6YMM9J.yrn7m	\N	\N	56ce20d2-6e2b-4582-b548-78a6caeeeb50	\N	\N	\N	2024-12-21 17:12:07.839777+07	\N	\N	\N	\N	SPOUSE	\N
1425903d-51c4-48b2-ba47-27b885542483	Kasiono	\N	\N	$2a$10$KRHd9H31ZLurjEZ6iYn/Weo00rn8FbupuYmMZx4trwWX1vCtB/pS2	\N	\N	fd22cbf6-6ff4-4609-8c7e-6348e2be476f	\N	\N	\N	2024-12-21 17:12:07.840586+07	\N	\N	\N	\N	SPOUSE	\N
1a1e3709-a06b-435e-8736-fe3db4d25c40	Pronanda	\N	\N	$2a$10$IutAhnxgxS2WskusTgA0MOtC1SZczaKRabegkMq6TaV1/7JiQvSxK	\N	\N	d1c21ae5-333d-4a51-a940-27b9656fa370	\N	\N	\N	2024-12-21 17:12:07.840739+07	\N	\N	\N	\N	SPOUSE	\N
667eeec2-5635-462d-aa9e-c53d00452ce0	Rizal Pribadi	NA	NA	$2a$10$9/6WMRbHx4395C7u8JdiBuXFnYoMV0Jj/35uzG3TKUclHAo8fwjSi	\N	\N	de25d0cc-bbbf-45a7-af45-c61b9e3e5c57	\N	\N	\N	2024-12-21 17:12:07.84112+07	\N	\N	\N	\N	SPOUSE	\N
bdfe43f6-5e09-4623-a779-1737f070b877	MUHAMAD LUTFI ARDIANSYAH	lutfi020117@gmail.com	085782946946	$2a$10$0u0OOzaQUNfGkk23/sbON..4ozMa/ac2/w1uLI06Wx5rJKnwSSglO		\N	\N	Regular	Mr.	Real Media Lab	2024-12-23 20:11:12.914909+07	\N	\N	Real Media Lab	DIREKTUR	MAIN	t
5c0b288f-faad-496a-ac0a-d1464c4c730a	MUHAMAD LUTFI ARDIANSYAH	lutfi@123.com	085782946949	$2a$10$48VJNx7DJ4B2S0uWuAoBF.n0EU.wkNl436TCzz78o0XzkE7Hx/MYK	\N	\N	1a1e3709-a06b-435e-8736-fe3db4d25c40	Regular	Mr.	Real Media Lab	2024-12-22 22:28:41.481658+07	\N	\N	Real Media Lab	DIREKTUR	SPOUSE	t
\.


--
-- Name: session session_pkey; Type: CONSTRAINT; Schema: public; Owner: p0sgr3s
--

ALTER TABLE ONLY public.session
    ADD CONSTRAINT session_pkey PRIMARY KEY (sid);


--
-- Name: tbl_accommodation_instruction tbl_accommodation_instruction_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tbl_accommodation_instruction
    ADD CONSTRAINT tbl_accommodation_instruction_pkey PRIMARY KEY (id);


--
-- Name: tbl_accommodation tbl_accommodation_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tbl_accommodation
    ADD CONSTRAINT tbl_accommodation_pkey PRIMARY KEY (id);


--
-- Name: tbl_faq tbl_faq_pkey; Type: CONSTRAINT; Schema: public; Owner: p0sgr3s
--

ALTER TABLE ONLY public.tbl_faq
    ADD CONSTRAINT tbl_faq_pkey PRIMARY KEY (id);


--
-- Name: tbl_news_gallery_image tbl_news_gallery_image_pkey; Type: CONSTRAINT; Schema: public; Owner: p0sgr3s
--

ALTER TABLE ONLY public.tbl_news_gallery_image
    ADD CONSTRAINT tbl_news_gallery_image_pkey PRIMARY KEY (id);


--
-- Name: tbl_news_gallery tbl_news_gallery_pkey; Type: CONSTRAINT; Schema: public; Owner: p0sgr3s
--

ALTER TABLE ONLY public.tbl_news_gallery
    ADD CONSTRAINT tbl_news_gallery_pkey PRIMARY KEY (id);


--
-- Name: tbl_program_dress_code tbl_program_dress_code_pkey; Type: CONSTRAINT; Schema: public; Owner: p0sgr3s
--

ALTER TABLE ONLY public.tbl_program_dress_code
    ADD CONSTRAINT tbl_program_dress_code_pkey PRIMARY KEY (id);


--
-- Name: tbl_program_dress_code_rules tbl_program_dress_code_rules_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tbl_program_dress_code_rules
    ADD CONSTRAINT tbl_program_dress_code_rules_pkey PRIMARY KEY (id);


--
-- Name: tbl_program_rules tbl_program_rules_pkey; Type: CONSTRAINT; Schema: public; Owner: p0sgr3s
--

ALTER TABLE ONLY public.tbl_program_rules
    ADD CONSTRAINT tbl_program_rules_pkey PRIMARY KEY (id);


--
-- Name: tbl_program_rundown tbl_program_rundown_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tbl_program_rundown
    ADD CONSTRAINT tbl_program_rundown_pkey PRIMARY KEY (id);


--
-- Name: tbl_programs tbl_programs_pkey; Type: CONSTRAINT; Schema: public; Owner: p0sgr3s
--

ALTER TABLE ONLY public.tbl_programs
    ADD CONSTRAINT tbl_programs_pkey PRIMARY KEY (id);


--
-- Name: tbl_survey tbl_survey_pkey; Type: CONSTRAINT; Schema: public; Owner: p0sgr3s
--

ALTER TABLE ONLY public.tbl_survey
    ADD CONSTRAINT tbl_survey_pkey PRIMARY KEY (id);


--
-- Name: tbl_survey_question tbl_survey_question_pkey; Type: CONSTRAINT; Schema: public; Owner: p0sgr3s
--

ALTER TABLE ONLY public.tbl_survey_question
    ADD CONSTRAINT tbl_survey_question_pkey PRIMARY KEY (id);


--
-- Name: tbl_user_accommodation tbl_user_accommodation_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tbl_user_accommodation
    ADD CONSTRAINT tbl_user_accommodation_pkey PRIMARY KEY (id);


--
-- Name: tbl_user_additional_info tbl_user_additional_info_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tbl_user_additional_info
    ADD CONSTRAINT tbl_user_additional_info_pkey PRIMARY KEY (id);


--
-- Name: tbl_user_program tbl_user_program_pkey; Type: CONSTRAINT; Schema: public; Owner: p0sgr3s
--

ALTER TABLE ONLY public.tbl_user_program
    ADD CONSTRAINT tbl_user_program_pkey PRIMARY KEY (id);


--
-- Name: tbl_user_survey tbl_user_survey_pkey; Type: CONSTRAINT; Schema: public; Owner: p0sgr3s
--

ALTER TABLE ONLY public.tbl_user_survey
    ADD CONSTRAINT tbl_user_survey_pkey PRIMARY KEY (id);


--
-- Name: tbl_users tbl_users_pkey; Type: CONSTRAINT; Schema: public; Owner: p0sgr3s
--

ALTER TABLE ONLY public.tbl_users
    ADD CONSTRAINT tbl_users_pkey PRIMARY KEY (id);


--
-- Name: tbl_accommodation unique_hotel_name; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tbl_accommodation
    ADD CONSTRAINT unique_hotel_name UNIQUE (hotel_name);


--
-- Name: IDX_session_expire; Type: INDEX; Schema: public; Owner: p0sgr3s
--

CREATE INDEX "IDX_session_expire" ON public.session USING btree (expire);


--
-- PostgreSQL database dump complete
--

