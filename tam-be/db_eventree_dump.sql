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
-- Name: tbl_faq; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tbl_faq (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    title character varying NOT NULL,
    description character varying,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone
);


ALTER TABLE public.tbl_faq OWNER TO lutfi;

--
-- Name: tbl_news_gallery; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tbl_news_gallery (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    title character varying,
    description character varying,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone
);


ALTER TABLE public.tbl_news_gallery OWNER TO lutfi;

--
-- Name: tbl_news_gallery_image; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tbl_news_gallery_image (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    image character varying,
    ng_id uuid NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone
);


ALTER TABLE public.tbl_news_gallery_image OWNER TO lutfi;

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
    deleted_at timestamp with time zone,
    access_pass character varying
);


ALTER TABLE public.tbl_programs OWNER TO lutfi;

--
-- Name: tbl_survey; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tbl_survey (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    program_id uuid,
    thank_message character varying,
    thank_desc character varying,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone
);


ALTER TABLE public.tbl_survey OWNER TO lutfi;

--
-- Name: tbl_survey_question; Type: TABLE; Schema: public; Owner: lutfi
--

CREATE TABLE public.tbl_survey_question (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    survey_id uuid NOT NULL,
    question character varying,
    type character varying,
    option_question character varying[],
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone
);


ALTER TABLE public.tbl_survey_question OWNER TO lutfi;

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
    checkin_date timestamp with time zone
);


ALTER TABLE public.tbl_user_program OWNER TO lutfi;

--
-- Name: tbl_user_survey; Type: TABLE; Schema: public; Owner: lutfi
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


ALTER TABLE public.tbl_user_survey OWNER TO lutfi;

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
Jkno31FHDhNrdztJDg7fYiL-9d4lzSyE	{"cookie":{"originalMaxAge":null,"expires":null,"secure":false,"httpOnly":true,"path":"/"},"messages":[]}	2024-12-18 15:38:13
shVHdMH2bNbMv5CFIWTKmh_-J724JvdA	{"cookie":{"originalMaxAge":null,"expires":null,"secure":false,"httpOnly":true,"path":"/"},"messages":[]}	2024-12-18 15:38:13
uHSVyOU51EwJw-cI9BvL84L8cUuCmMaf	{"cookie":{"originalMaxAge":null,"expires":null,"secure":false,"httpOnly":true,"path":"/"},"messages":[]}	2024-12-18 21:46:45
eIyg-HcbQsnm0PqIVvWmrWH2DBiq2qbF	{"cookie":{"originalMaxAge":null,"expires":null,"secure":false,"httpOnly":true,"path":"/"},"messages":[]}	2024-12-18 15:38:13
9imZiLPU5HBVRJ-Xn-FkbIGOXXLy5gbz	{"cookie":{"originalMaxAge":null,"expires":null,"secure":false,"httpOnly":true,"path":"/"},"passport":{"user":"385e5885-67d4-4b75-b826-7a32d6fb3603"},"messages":[],"flash":{}}	2024-12-19 15:00:53
EsrMhO_YOEoO18Rft-PrtwpRid6HbDwi	{"cookie":{"originalMaxAge":null,"expires":null,"secure":false,"httpOnly":true,"path":"/"},"passport":{"user":"385e5885-67d4-4b75-b826-7a32d6fb3603"},"messages":[],"flash":{}}	2024-12-18 19:08:21
\.


--
-- Data for Name: tbl_faq; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tbl_faq (id, title, description, created_at, updated_at, deleted_at) FROM stdin;
64c20cca-66ca-4a35-b1a5-442017f02f56	test	test description	2024-12-17 12:44:12.432197+07	\N	\N
0d2c97a0-76e6-43d4-8eae-221022b808ee	123123	description	2024-12-17 12:44:20.315968+07	\N	\N
061bfda2-2833-4eea-b0d9-0fb08e6cf72e	testing	testing1235	2024-12-17 12:46:25.388946+07	\N	\N
082b401f-43fc-4e87-949f-91d3baa7ad2d	testing	testing	2024-12-17 12:47:33.220881+07	\N	\N
\.


--
-- Data for Name: tbl_news_gallery; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tbl_news_gallery (id, title, description, created_at, updated_at, deleted_at) FROM stdin;
59376f1a-d14c-4935-b585-e3525b55f5a4	\N	\N	2024-12-18 09:14:15.77843+07	\N	\N
30c64ee7-4253-4d9e-be20-c07cccb3eb24	\N	\N	2024-12-18 09:14:45.683295+07	\N	\N
a2826a64-f725-4c21-a81b-bc83d25f8f5c	testing	testing	2024-12-18 09:16:22.852137+07	\N	\N
333ef314-8a30-4cd2-8291-392166556d9f	test	test	2024-12-18 09:17:47.924068+07	\N	\N
2229b8fe-3664-4306-940f-0a321ca8f16e	testing	testing	2024-12-18 09:18:51.883045+07	\N	\N
e59bdf51-d907-4ad0-8e3a-fcd225134d39	estt	test	2024-12-18 09:21:25.381355+07	\N	\N
28b9183e-6211-4a86-b6a7-fefe1a540998	testing	testing	2024-12-18 09:21:46.341015+07	\N	\N
88f11d6c-83b4-47c9-bca8-b10045c92c6f	testing	testing	2024-12-18 09:22:06.65245+07	\N	\N
1577eca5-ab10-41b8-b028-fc12ac06df0f	test	test	2024-12-18 09:24:06.821358+07	\N	\N
ad66101d-2ac7-41d6-84ba-f149f4202aee	est	test	2024-12-18 09:24:19.17409+07	\N	\N
acb7852b-3f57-4792-af4e-de603631330e	testing	testing 12345	2024-12-18 12:24:20.18598+07	\N	\N
\.


--
-- Data for Name: tbl_news_gallery_image; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tbl_news_gallery_image (id, image, ng_id, created_at, updated_at, deleted_at) FROM stdin;
7407ecfc-7806-4640-9caf-d039087afa27	20241218T021415781Z937141.jpeg	59376f1a-d14c-4935-b585-e3525b55f5a4	2024-12-18 09:14:15.782701+07	\N	\N
fb793405-f360-4cce-bc6f-c92fc9fb38c7	20241218T021415782Z770860.jpeg	59376f1a-d14c-4935-b585-e3525b55f5a4	2024-12-18 09:14:15.785459+07	\N	\N
d8988926-d606-411f-9513-a65833e6d367	20241218T021445684Z228785.jpeg	30c64ee7-4253-4d9e-be20-c07cccb3eb24	2024-12-18 09:14:45.686477+07	\N	\N
53da87cd-12d6-4adb-819d-1fff8146bb14	20241218T021445686Z476262.jpeg	30c64ee7-4253-4d9e-be20-c07cccb3eb24	2024-12-18 09:14:45.68972+07	\N	\N
46adab92-625c-43e1-aa3a-8fc8abb45afc	20241218T022206654Z076530.jpeg	88f11d6c-83b4-47c9-bca8-b10045c92c6f	2024-12-18 09:22:06.655359+07	\N	\N
94f54fee-8059-400e-b5b6-64a6f9f3e9c2	20241218T022406822Z531897.jpeg	1577eca5-ab10-41b8-b028-fc12ac06df0f	2024-12-18 09:24:06.823649+07	\N	\N
c956c917-9923-4cc5-b2fd-ec2b85326ef2	20241218T022419175Z421599.jpeg	ad66101d-2ac7-41d6-84ba-f149f4202aee	2024-12-18 09:24:19.175336+07	\N	\N
50ee4af6-2a36-4ed3-bc15-681df73c39e3	20241218T052420191Z271208.jpeg	acb7852b-3f57-4792-af4e-de603631330e	2024-12-18 12:24:20.192746+07	\N	\N
e54adc20-a8de-4ffa-a220-f610f72081e4	20241218T052420192Z615282.jpeg	acb7852b-3f57-4792-af4e-de603631330e	2024-12-18 12:24:20.194609+07	\N	\N
3622a0c5-e1f8-4ed5-8617-c1ba203e78e5	20241218T052420192Z140117.jpeg	acb7852b-3f57-4792-af4e-de603631330e	2024-12-18 12:24:20.196711+07	\N	\N
\.


--
-- Data for Name: tbl_program_dress_code; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tbl_program_dress_code (id, program_id, value, image, created_at, updated_at, deleted_at) FROM stdin;
b23a8a75-bb77-455c-ab58-3298983cc281	f18a80d4-e20f-477e-9204-f902d149a6c6	Formal	20241213T021958769Z183403.jpeg	2024-12-13 09:19:58.792226+07	\N	\N
9f585310-e3e6-4ac3-9f0d-4d838dd7cbbc	2b90afdc-1470-47c6-8c08-7157e32a9999	test dress code	20241215T071155321Z450264.png	2024-12-15 14:11:55.334235+07	\N	\N
3cdc904c-0566-4947-81f5-305fa886d199	59243c1f-8f77-45a1-b3f9-dc680ad52e73	test	20241215T081708679Z861487.png	2024-12-15 15:17:08.692123+07	\N	\N
45b02774-c0fe-40cc-a510-88fec60ae61d	d7cd6a5a-59d8-459b-a3d4-42056ccb1af9	test	20241215T081812342Z491115.jpeg	2024-12-15 15:18:12.359008+07	\N	\N
bb98b163-db2b-4558-802f-62edfd0696f3	ab3944ca-fec3-4c53-a482-c558520c1e33	test	20241215T083122795Z163079.jpeg	2024-12-15 15:31:22.801738+07	\N	\N
2b30b7c5-16ff-4821-b2c3-f6dfb3ca5b23	12ae0d4a-2313-43b8-8d7f-219c7f413066	test	20241215T095024736Z396805.jpeg	2024-12-15 16:50:24.744314+07	\N	\N
3ae062b4-bcf1-4489-98e1-46abdb85f88b	39d65a0c-6f00-4116-aa82-42553041376d	test	20241215T095144446Z582414.jpeg	2024-12-15 16:51:44.450275+07	\N	\N
2f6b64d8-75a8-4fc5-8359-6d5a80e31e2c	8983ac3a-ef65-4b58-a8b4-f71d747d5c6f	test	20241215T095958208Z797799.jpeg	2024-12-15 16:59:58.215743+07	\N	\N
76f7f8e5-ac9a-4ac3-b415-623bbf5f5680	0de404fe-9d7c-4f13-b65b-10cfa246b73b	test	20241215T100229786Z518265.jpeg	2024-12-15 17:02:29.791385+07	\N	\N
466f6dd0-2ba9-4350-80b4-818f00f35f2d	4fb89267-ce55-4b75-8024-f7ff0fd2bd9e	test	20241215T100254012Z683448.jpeg	2024-12-15 17:02:54.015187+07	\N	\N
ad838ff6-144d-4502-b6b8-a061338a34c9	17b51e9b-025a-442a-92d0-fa7d93a50ed8	testt	20241215T100534850Z670869.jpeg	2024-12-15 17:05:34.856205+07	\N	\N
4d98e475-59f8-46fa-a881-da2b51e12965	84cc1ba1-aef8-4a1a-a8e3-79a7f700f93b	testt	20241215T100555283Z453235.jpeg	2024-12-15 17:05:55.287383+07	\N	\N
3b28836e-f521-4f51-9a1d-ffb60e1dd800	06d93a6b-9403-487a-9183-ef453d6bde26	test	20241215T101504000Z725088.jpeg	2024-12-15 17:15:04.008688+07	\N	\N
77d82c19-16f7-4754-a966-99039cb75e70	1f019b83-11d8-420d-9ed8-6314baef2b98	test	20241215T102412240Z522609.jpeg	2024-12-15 17:24:12.247578+07	\N	\N
3bb03ba6-b574-4a41-860e-03bb4e386828	43e8e8ed-c147-4fcf-9f02-94cd6b0625b7	test	20241215T102620094Z518117.jpeg	2024-12-15 17:26:20.09887+07	\N	\N
ad708236-fbba-4432-891d-1a619228acc8	a4c7a66e-593d-4d0a-b066-43fd9b8b787a	test	20241215T104131459Z939460.jpeg	2024-12-15 17:41:31.465279+07	\N	\N
8f378fc2-a3cc-46b9-86a3-5f16e49cd414	ad02eef4-63ea-4b72-89c4-e7f9caa5ee66	test	20241216T044815436Z528071.jpeg	2024-12-16 11:48:15.458568+07	\N	\N
503b8fa6-a3c9-46f5-a319-46dff2efd2d1	bc1b763e-9571-4855-843b-d11ccaa1b15f	test	20241216T082619651Z551002.jpeg	2024-12-16 15:26:19.658137+07	\N	\N
1ca062c6-f550-4ee2-b780-285a3ed799f5	e923f988-0f18-4806-98bd-2cf4a6c1a3d3	test	20241216T164231469Z354768.png	2024-12-16 23:42:31.495096+07	\N	\N
36d44ddb-c06d-448e-bee8-7553405cbac9	c5e9ea17-e19c-4043-8b8a-7d2a47518c53	test	20241216T164428467Z415239.png	2024-12-16 23:44:28.474099+07	\N	\N
13be8ecd-f8a6-4345-afc4-77bde430ca36	073ad458-39f4-4cc2-a9ab-f0de5f8832c8	dress code description lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet	20241217T071309492Z763713.jpeg	2024-12-17 14:13:09.555842+07	\N	\N
\.


--
-- Data for Name: tbl_program_rules; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tbl_program_rules (id, program_id, value, created_at, updated_at, deleted_at) FROM stdin;
af75894c-477d-443b-8772-89b8fc07e313	bc1b763e-9571-4855-843b-d11ccaa1b15f	test1	2024-12-16 15:26:19.659446+07	\N	\N
8d1b5268-86bb-4418-8517-aa2e2c1ea6c8	e923f988-0f18-4806-98bd-2cf4a6c1a3d3	tidak boleh membawa senjata tajam	2024-12-16 23:42:31.497034+07	\N	\N
\.


--
-- Data for Name: tbl_programs; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tbl_programs (id, title, description, address, venue, latitude, longitude, date, start_time, end_time, setting_layout, image, created_at, updated_at, deleted_at, access_pass) FROM stdin;
e923f988-0f18-4806-98bd-2cf4a6c1a3d3	TEST	TEST	TEST	TEST	\N	\N	2024-12-27	00:00:00+07	00:00:00+07	20241216T164231469Z766295.png	20241216T164231467Z106680.png	2024-12-16 23:42:31.470083+07	\N	\N	\N
c5e9ea17-e19c-4043-8b8a-7d2a47518c53	test	test	test	test	\N	\N	2024-12-25	00:00:00+07	04:00:00+07	20241216T164428467Z926840.png	20241216T164428467Z511884.png	2024-12-16 23:44:28.468285+07	\N	\N	949D6
073ad458-39f4-4cc2-a9ab-f0de5f8832c8	TDC PEOPLE AWARDS 2025	lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet	lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet lorem ipsum dolor sit amet 	HOTEL QCS	\N	\N	2024-12-23	00:00:00+07	00:00:00+07	20241217T071309492Z322515.jpeg	20241217T071309490Z702814.jpeg	2024-12-17 14:13:09.493007+07	\N	\N	EDEBC
\.


--
-- Data for Name: tbl_survey; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tbl_survey (id, program_id, thank_message, thank_desc, created_at, updated_at, deleted_at) FROM stdin;
9ec8b66c-807f-47a3-8732-73faca656c9a	e923f988-0f18-4806-98bd-2cf4a6c1a3d3	Thank you for filling out the survey!	We’re so excited to review your feedback, so that we can make this event better next time. And as our token of gratitude, we would like to give you some souvenirs for your contributions in making this event better. Please redeem the souvenir in our counter by showing the souvenir coupon to the Usher.\r\n                    	2024-12-17 11:03:46.578019+07	\N	\N
f1feffba-d44f-42d3-b54d-c2441525ea4f	073ad458-39f4-4cc2-a9ab-f0de5f8832c8	Thank you for filling out the survey!	We’re so excited to review your feedback, so that we can make this event better next time. And as our token of gratitude, we would like to give you some souvenirs for your contributions in making this event better. Please redeem the souvenir in our counter by showing the souvenir coupon to the Usher.\r\n                    	2024-12-17 14:14:07.347426+07	\N	\N
\.


--
-- Data for Name: tbl_survey_question; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tbl_survey_question (id, survey_id, question, type, option_question, created_at, updated_at, deleted_at) FROM stdin;
1e7bc14b-3972-47e2-8bef-21932247e6d4	9ec8b66c-807f-47a3-8732-73faca656c9a	testing	free_text	{""}	2024-12-17 11:03:46.581266+07	\N	\N
87417dac-b73b-4d1d-b64c-251c11396b76	9ec8b66c-807f-47a3-8732-73faca656c9a	testingg	select_option	{"Very Satisfied",Satisfied,Dissatisfied,"Very dissatisfied"}	2024-12-17 11:03:46.582473+07	\N	\N
bb89edaf-ee93-4a13-95aa-4c8518daac14	f1feffba-d44f-42d3-b54d-c2441525ea4f	Apakah anda puas dengan hasil nya ?	free_text	{""}	2024-12-17 14:14:07.35184+07	\N	\N
7df755f9-a179-4103-af52-6ca00e6acb43	f1feffba-d44f-42d3-b54d-c2441525ea4f	Apakah anda sendang ?	select_option	{"Very Satisfied",Satisfied,Dissatisfied,"Very dissatisfied"}	2024-12-17 14:14:07.35401+07	\N	\N
\.


--
-- Data for Name: tbl_user_program; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tbl_user_program (id, user_id, program_id, venue_gate, venue_seat, created_at, updated_at, deleted_at, checkin_date) FROM stdin;
c941b308-a34b-4683-b4b9-b6575b72a329	385e5885-67d4-4b75-b826-7a32d6fb3603	f18a80d4-e20f-477e-9204-f902d149a6c6	5	D5	2024-12-13 09:43:54.52276+07	\N	\N	\N
b302b6b8-8986-4ed7-844a-82832aedc223	385e5885-67d4-4b75-b826-7a32d6fb3603	073ad458-39f4-4cc2-a9ab-f0de5f8832c8		B38	2024-12-17 14:15:08.798498+07	\N	\N	2024-12-17 14:19:43.088+07
28d3ffd2-32cd-4ef6-b964-92a219c70185	01d351cc-07f6-4f8d-a9a5-4ed7e7c385af	073ad458-39f4-4cc2-a9ab-f0de5f8832c8		B37	2024-12-17 14:15:08.993905+07	\N	\N	2024-12-17 14:19:43.088+07
f9de3cf5-bbcd-48c5-9e36-34f44da0ee6e	6a3245a0-53af-4ee6-a5af-673ed5cac677	073ad458-39f4-4cc2-a9ab-f0de5f8832c8	\N	\N	2024-12-17 17:12:22.646603+07	\N	\N	\N
9b762bc1-576e-4e54-b194-3229129573b7	80b69758-c03c-48bc-ae91-78c0f65d71ab	073ad458-39f4-4cc2-a9ab-f0de5f8832c8	\N	\N	2024-12-17 17:12:22.651513+07	\N	\N	\N
afad7966-f213-4e66-ac26-cc405cafff93	72e08af3-5193-4c92-b9f8-37bd52fc8b9a	073ad458-39f4-4cc2-a9ab-f0de5f8832c8	\N	\N	2024-12-17 17:14:10.842657+07	\N	\N	\N
e4525f81-d34d-47a0-818d-a93b5bbf5c94	2bfb74d3-f14f-4e8e-86f1-98b25ccabe00	073ad458-39f4-4cc2-a9ab-f0de5f8832c8	\N	\N	2024-12-17 17:14:10.844644+07	\N	\N	\N
67281076-74ab-441c-83d4-588ae9783f21	71fffd74-2a8d-4d92-91da-c20ee5ef15da	073ad458-39f4-4cc2-a9ab-f0de5f8832c8	\N	\N	2024-12-17 17:14:10.84575+07	\N	\N	\N
\.


--
-- Data for Name: tbl_user_survey; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tbl_user_survey (id, survey_id, user_id, status, created_at, updated_at, deleted_at) FROM stdin;
abbdd960-61db-4a1c-a6b4-746b0010a4a9	f1feffba-d44f-42d3-b54d-c2441525ea4f	385e5885-67d4-4b75-b826-7a32d6fb3603	PENDING	2024-12-17 14:19:43.090881+07	\N	\N
\.


--
-- Data for Name: tbl_users; Type: TABLE DATA; Schema: public; Owner: lutfi
--

COPY public.tbl_users (id, fullname, email, phone, password, city, meal_preferences, parent_user, category, gender, company_name, created_at, updated_at, deleted_at, company_branch, "position") FROM stdin;
2c6a7e6e-f036-42a1-a938-59aff61125fb	Bayu Prasetya	bayuprasetya1510@gmail.com	085640504046	$2a$10$C28mRN0nVNHhlmVUR9FnpOgK5vSgmPtUcyIyPx5hBWUAySt7jJlGK		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:58.353237+07	\N	\N	Nasmoco Demak	SMGR
74dfa551-af8b-46fd-a28e-87e49f1b5ab9	Arif Suwandi	arif.suwandi@gmail.com	087832357164	$2a$10$pQXD73aByG82J2XmyTroAO242Ts6iSMShXYihMaN5NlUfMGq9saqm		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:58.418207+07	\N	\N	Nasmoco Mlati	SMGR
302633b0-8b89-4627-a328-f50660b44d4c	Bambang Sri Haryanto	bambangnrm@gmail.com	08157617111	$2a$10$eLl4ORQGMxFwpVbQBQFAjO/X5GGFecvQoEuFm8ZXwqwPwn/S3wtu.		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:58.484325+07	\N	\N	Nasmoco Janti	SMGR
761270bb-ca62-4883-9d3a-56dae60cca92	Nyoman Candradana	nyoman_cdr@yahoo.com	08164888755	$2a$10$iWFjtxiCWOw0iYWXpic9vO5pGMYMuMKkDQdSfChV4zJf58RBfT2tu		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:58.549654+07	\N	\N	Nasmoco Bantul	SMGR
43250fe0-3580-4d56-b529-1f05bc7100a3	Heri Setiyawan	Jky8U2gllDOT5Y2@g.toyotadealerconvention.com	695428	$2a$10$THzqoJ3kjmmwyxcc7N5q2uclA/vnciGpKsUO.8dckvrCUJUA7akQ.		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:58.613704+07	\N	\N	Nasmoco Purbalingga	SMGR
67112c32-83a3-44dd-8110-99e56001a496	Christiawan Hardi Prasetyo	V1VGxtJOt5LYsPH@g.toyotadealerconvention.com	326595	$2a$10$5HvktOE3Vmc3.Jtm0/AAhOBEZmkiZIejhmRUk2lsXWCpp69izbs2y		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:58.677928+07	\N	\N	Nasmoco Salatiga	SMGR
a067d918-9fb9-40cb-a91b-8bd82a299781	Suwignyo	suwignyojonathan@gmail.com	081327231072	$2a$10$1JwZWTZL6VQBxlCqqsEstuajdtigoIm3ZuAaQrnAywneLcdKFtXvK		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:58.742875+07	\N	\N	Nasmoco Kaligawe	SMBP
d6467c22-2e37-4597-ba31-3779013f880f	Rizal Pribadi	pribadi.rizal@nasmoco.co.id	081326151693	$2a$10$pmB8H0vgqoSU.oQrZ95qTOVLS8jNToaGIWMZLCE9zBe9mLiPSPjQm		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:58.808512+07	\N	\N	Nasmoco Brebes	SMBP
ce6edf57-d67d-4874-b74b-2a116ff69b55	Pribadi Dian N.	anungpribadi@nasmoco.co.id	0811288118	$2a$10$vJ1TjE8KA0nt1mO5iFI8eeE0BgOx4zKEEJ4DacPRx3tVsK0vix3je		\N	\N	VIP	Mr.	NASMOCO	2024-12-16 14:27:58.873977+07	\N	\N		Owner
3a343af0-1e36-4543-9f51-3471c43204e3	Michael Darwis	michaeldarwis@gmail.com	0816807324	$2a$10$/sz223HAyW.E8aYoBiefie5lhQRIQZ0JZtd4LDmR8UgqO6O3VLEGS		\N	\N	VIP	Mr.	PERINTIS PERKASA	2024-12-16 14:27:58.944616+07	\N	\N		President Director
1cf2ab8f-417e-4746-8759-31a2216e066f	Alyssa Maharani	alyssamaharani@gmail.com	081314181877	$2a$10$Kmgoik2jqab2Q3f7nfPGvebehE7yqEjGWtCA8zdTuSXkqRakIFIEu		\N	\N	VIP	Ms.	PERINTIS PERKASA	2024-12-16 14:27:59.009723+07	\N	\N		Director
2aefb08a-a89a-4a2e-bd15-256a754682ae	Surina	6c6QePYEg1QuSqz@g.toyotadealerconvention.com	303992	$2a$10$q9E8pRezP9KDUcuBgBszdOynNoRa60waZ9IW2FitknqlT0rP.EgSG		\N	\N	VIP	Ms.	PERINTIS PERKASA	2024-12-16 14:27:59.074485+07	\N	\N		Director
d8b7010d-f767-40eb-a2c1-b8dbdf4d764b	Faisal	faisal_perintis@yahoo.co.id	08126076503	$2a$10$kI6ODgslYu1FqcuQdPJN4O.KCn1FibkADOsl0DkhH07ihCG.rgkbe		\N	\N	Regular	Mr.	PERINTIS PERKASA	2024-12-16 14:27:59.139499+07	\N	\N		Operation Manager
d47253cc-9a91-4d0b-ae2a-af2872b5eb8f	Amansyah	amansyahtaslim@gmail.com	0811659350	$2a$10$Sw/H9F.c1S9s4SP1yFHjGuo6sJ9g9QNEjf5ZLw4rsBJahhehkmFri		\N	\N	Regular	Mr.	PERINTIS PERKASA	2024-12-16 14:27:59.204403+07	\N	\N		Service Operation Manager
e7e821e7-e6dd-4f5a-945f-92f37fd483f2	Heryanto Mutiha H Simanjuntak	herry.joentac@gmail.com	085262975555	$2a$10$P3cr5xKQfjew40YIOV13TeVNkIT6Gy8pCtGI0yhAYDge5zGCCF6DW		\N	\N	Regular	Mr.	PERINTIS PERKASA	2024-12-16 14:27:59.269098+07	\N	\N	Perintis Perkasa	BM
ded6dbe2-36d8-4faf-9fb7-ea2193f52057	Erwan Sofyandi	erwansofyandi@gmail.com	0811612551	$2a$10$zMSd.UlYzUVTs5TS/mylOuKlM6lGJbSoMzm6iRvYyUqWjL0gMT94O		\N	\N	Regular	Mr.	PERINTIS PERKASA	2024-12-16 14:27:59.333837+07	\N	\N	Perintis Perkasa Gagak Hitam	BM
61559bff-0797-4ada-a7db-bb3f06682529	Benny Leonardi	8ennyleonardi@gmail.com	081360345687	$2a$10$DOM1oEY./HFTcUw3ZGgdWeVpR52qDlUGWS7lSjwME7Ca4urHNJDrG		\N	\N	Regular	Mr.	PERINTIS PERKASA	2024-12-16 14:27:59.398974+07	\N	\N	Perintis Perkasa Flamboyan	BM
3c6bce30-6538-4b5f-aa2b-6f475937e12f	Muhammad Ridhowan	m.ridhowan@yahoo.com	081262000164	$2a$10$DW0DSUjqP7GtaH27sL7.TeLa2qCdSg7bE1n18GBxt0JGaQ7SAHtLm		\N	\N	Regular	Mr.	PERINTIS PERKASA	2024-12-16 14:27:59.463846+07	\N	\N	Perintis Perkasa	SMGR
ae667ac2-fa86-4e53-9297-5003d1e89218	Hardi	hardi.perintis@yahoo.com	08126322107	$2a$10$j6./DWzGXYzokicw/LeXR.uUoeYHjuZgzL2R5sITFJtJjoKj.PtKa		\N	\N	Regular	Mr.	PERINTIS PERKASA	2024-12-16 14:27:59.528573+07	\N	\N	Perintis Perkasa Flamboyan	SMGR
436d5a5a-406b-4a2b-b257-f46f2cb13793	Santo Wangsa	santowangsa@gmail.com	082168680878	$2a$10$PR24w/o3SO4HPmCCK8eBMez71vW2PDvR5DNgaCEgNM1H7XRWkXiWS		\N	\N	Regular	Mr.	PERINTIS PERKASA	2024-12-16 14:27:59.593861+07	\N	\N	Perintis Perkasa Flamboyan	SMBP
2a9f24ff-a8d5-4067-9cef-0a8bcc671ff5	Robert Adhi Wardhana	robert@plazatoyota.co.id	0816837836	$2a$10$qwNb6rqeSFs2OrRHNNdGs.fjqZ0lPZrkVvwMm5YKnb6EGE3wTvnSe		\N	\N	VIP	Mr.	PLAZA TOYOTA	2024-12-16 14:27:59.658653+07	\N	\N		President Director
cbadfeda-42c5-4efa-ad72-8806bd66cbbf	Tibin	tibin@plazatoyota.co.id	08111851000	$2a$10$ubXaq06Z7ykFeIibS/PthepR0DGRz5Mlzm/d1R4GchEfV8jDzrq2C		\N	\N	VIP	Mr.	PLAZA TOYOTA	2024-12-16 14:27:59.723568+07	\N	\N		Operation Director
0cf4a203-5511-4938-992b-624dfdc97a20	Dwi A. Irenaningtyas	dwi.irenaningtyas@plazatoyota.co.id	081314150977	$2a$10$ndCwedv6//H9aj6nLeS6We2qTy5FmlnEyISpHDrkeKaDmUziEbw3i		\N	\N	VIP	Ms.	PLAZA TOYOTA	2024-12-16 14:27:59.789104+07	\N	\N		Corporate HRGA Director
59fec004-ddc7-40c9-85e9-3fc71beb1556	Rocky Jonathan	rocky.jonathan@tso.astra.co.id	085295073666	$2a$10$FJyUikmKt9VNvhfRXu3vJOxtF2AVbssq4DJICwUbvuApqPd7cOeiW		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-16 14:27:59.854707+07	\N	\N		Service Operation Manager
15639ff7-2e05-4174-8833-a482ed989b65	Rio Samantha	rio.samantha@plazatoyota.co.id	081280009616	$2a$10$qbmIIeBVqfULWyjFgEChU.rmde.gME5Sbk8LhYAk4w/zetIXrI/Jy		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-16 14:27:59.919606+07	\N	\N		Operation Manager
3c59f701-6062-4668-b025-16bd83f4da5c	Yoga Pratama A.	yoga.pratama@plazatoyota.co.id	085648351287	$2a$10$0uKC0PlI.VCkzQMZFBkSHO75SMLy1MJkDv9z/0xo1mE6W/3efgTfa		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-16 14:27:59.984688+07	\N	\N		Marketing Development & CR Manager
787133a6-5700-42eb-85d5-9d9837e33b24	Thomas Aquino Adhita	thomas.aquino@plazatoyota.co.id	081234575747	$2a$10$3MpZ1IBXhgqFFnt3fpVIEeIDdnHa2RRsBGYuH3LL5vDY3tdfRIBxe		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-16 14:28:00.04911+07	\N	\N		HR Development Manager
7834164c-57da-4f13-bc75-8431b63f1172	Olivia	olivia@plazatoyota.co.id	082112235331	$2a$10$Ys2Cp.V11ujmFQWF9ewvI.UJP/Amke3LtmWAnMZmorzWPoTaZzERC		\N	\N	Regular	Ms.	PLAZA TOYOTA	2024-12-16 14:28:00.112723+07	\N	\N	Plaza Toyota Serpong	BM
ccebb1b2-b973-4894-b9c7-5bcf967499af	Irmawati	irmawati@plazatoyota.co.id	082130300833	$2a$10$Ggk9GgUtu2YO8wHOMviUB.Q0Wu8wsDCKtybKZJVkLBT4brqCWuvOe		\N	\N	Regular	Ms.	PLAZA TOYOTA	2024-12-16 14:28:00.17793+07	\N	\N	Plaza Toyota Pemuda	BM
1bf0ccce-2d71-49ea-9810-4bed44d49ea1	Grady Surya	grady.surya@plazatoyota.co.id	081296995993	$2a$10$YsIaLwwSlrxIBEjkBH63SugKbvNL71VrY5PerMP1sb3dtt1TMQSt2		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-16 14:28:00.244077+07	\N	\N	Plaza Toyota Tendean	BM
89d28beb-0488-4629-9505-8bc27400cbfb	Edward	edward@plazatoyota.co.id	082125872323	$2a$10$FOXCaLrdBt9T8hVRz.TgcewtO4cOkh8pO.vfXtODLinn3RWxEyb56		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-16 14:28:00.31163+07	\N	\N	Plaza Toyota Green Garden	BM
01d351cc-07f6-4f8d-a9a5-4ed7e7c385af	Tan Chian Hok	lutfi@treeclouds.com	9112234123	$2a$10$rhGnZq3Hhf4kt0/RJqby1OMyNOOwddK4cV/4FjgN1Du9P892foTSW		\N	\N	VIP	Mr.	ACC	2024-12-12 18:30:19.73354+07	\N	\N		Chief Marketing & Sales Officer
385e5885-67d4-4b75-b826-7a32d6fb3603	Wisnu Kusumawardhana	lutfi020117@gmail.com	87412313213	$2a$10$JmbnwS/Py1eKBYdC3TdiPem9Bqxk7mEzfaoCs1foLNrxzA/npVLHW		\N	\N	VIP	Mr.	AAB	2024-12-12 18:30:19.60148+07	\N	\N		Retail Business & Digital Director
e450d3b2-bffb-4ea5-a179-f9999bcf7259	Hendry Christian Wong 	lutfiadyshh@gmail.com	8278123412	$2a$10$ISrtzcfh6XpexH1o0h.0peWd6jaiRJeIOiUSaW7z3UqevaRo/7AaO		\N	\N	VIP	Mr.	ACC	2024-12-12 18:30:19.66836+07	\N	\N		Chief Executive Officer
a3de1692-1d16-479f-80d3-a6fd34649350	Kristin Satryo	kristin.satryo@plazatoyota.co.id	08161859255	$2a$10$bbd7iIxdAaexYqN1BzLApuXIOGeoGLiimVu8bd4caxLAcpxWgUXzW		\N	\N	Regular	Ms.	PLAZA TOYOTA	2024-12-16 14:28:00.376324+07	\N	\N	Plaza Toyota Kyai Tapa	BM
365826aa-7ac9-4fdc-be1c-1019ac1b7919	Suprijanto	suprijanto@plazatoyota.co.id	0819703476	$2a$10$uTa9I1rtDrHc4pObD1l1sepgoXMcKUmkRP6T6AZPPzs2KrWz56MOy		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-16 14:28:00.441471+07	\N	\N	Plaza Toyota Citeureup	BM
329130c1-b3e1-46e9-8673-486ab686378d	Wiyudi	wiyudi@plazatoyota.co.id	087889099856	$2a$10$ihUwxn306qwFmVNRgTkkhel5X0NiO7DsdHqI1NVrtW6PjAB7sASuK		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-16 14:28:00.506589+07	\N	\N	Plaza Toyota Bandung	BM
76ecf037-6ff0-4151-b2a1-37eaf892b163	Endriat Tri Winasis	endri@plazatoyota.co.id	08170639838	$2a$10$qXtBu6Ez6f3t91QAf.bbNuO2vg7sTSDmVs7W/hNdsw/G0f4T7zIJ2		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-16 14:28:00.571443+07	\N	\N	Plaza Toyota Serpong	SMGR
62f86bb1-85d5-4d8f-90c5-1e663485e3b7	Supriana	supriana@plazatoyota.co.id	081290272724	$2a$10$4QsFP1ol4fk2dlkCwsvLXOFAb51Fk/8kww2VyadGuPv4HGFxx82T2		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-16 14:28:00.635223+07	\N	\N	Plaza Toyota Pemuda	SMGR
b87afb5b-2c71-43db-b2fd-1059b83a2532	M Syafei	m.syafei@plazatoyota.co.id	081383441716	$2a$10$wRBBcVRSyhYf5AWqAKYZ5eON4/4pMf4dDnjO1UtNP40wQJmrWbWWW		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-16 14:28:00.700031+07	\N	\N	Plaza Toyota Tendean	SMGR
17526b79-1f4d-481e-b5df-b787a1d7db59	Hasan Rachmawan Putra	hasan.rachmawan@plazatoyota.co.id	081272523410	$2a$10$y1C6NZFiqv9MwLSmsiripeqqZeLqDSdGBrWOmU/52CD3MlZtOYVRq		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-16 14:28:00.765243+07	\N	\N	Plaza Toyota Kyai Tapa	SMGR
6182bacd-59fa-45d0-9667-1a84795f3423	Arief Fadillah	arief_fadillah@plazatoyota.co.id	081282859123	$2a$10$Rt.xZeo84tDiy30GHDRvruNnyiBzqLqA/S8WaISvP3e07.F.I9aye		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-16 14:28:00.830884+07	\N	\N	Plaza Toyota Green Garden	SMGR
2c7d6f81-8d9c-4129-a405-c0308d9c7e1b	Saiful Anwar	saiful.anwar@plazatoyota.co.id	081287044469	$2a$10$W2dI58o/8ovCn5v03WHlg.2yFMXuiT2f1aE4Y90M5mbK4MfqNQVmO		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-16 14:28:00.896772+07	\N	\N	Plaza Toyota Citeureup	SMGR
f5e80a65-b98e-45b1-8148-ef5d56e3e255	Mayzar	mayzar@plazatoyota.co.id	08129558299	$2a$10$4cmI56xo5JKkWZrGWy8lo.jQT6kBFPDuSq2AH91yzIHS7ZUsVD71O		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-16 14:28:00.961155+07	\N	\N	Plaza Toyota Bandung	SMGR
c50eed78-d193-490a-b778-2451d87d4c07	Tjaswan	tjaswan@plazatoyota.co.id	085811354638	$2a$10$eaE4J95PCRjroGIezrkxI.K3zwTG2wR1doXdup6qfvDODJZXGHQry		\N	\N	Regular	Mr.	PLAZA TOYOTA	2024-12-16 14:28:01.026357+07	\N	\N	Plaza Toyota Karanggan	SMBP
ae14704a-a2c7-4ef1-93f2-27f85b0eefe8	Rudyanto Hardjanto	rudyanto@plazatoyota.co.id	0816892000	$2a$10$hmncRcGjTGTVVcHDryZbNulvyALjUA6TLF064taAjNfs1MfUp206.		\N	\N	VIP	Mr.	PLAZA TOYOTA	2024-12-16 14:28:01.091442+07	\N	\N		President Commisioner
bd7abb07-f4ef-40d0-b091-07a070a9890e	Lay Eddy Susanto	lay.eddy@yahoo.com	0811866088	$2a$10$196/VAFlOLkTzahPmukQ5uqZmST2DVXRnyw.G84gfRdhGfxEgPYVO		\N	\N	VIP	Mr.	REJEKI TOYOTA	2024-12-16 14:28:01.156789+07	\N	\N		President Director
5cf2367a-772a-4340-939c-bd4b16d23d07	Deddy Saputra		087829768066	$2a$10$9nOOK4sAJwZ96zNJb4kJOetV8Tjc4QrT1OZaElHQtWPu1XWD8F9Ey		\N	\N	Regular	Mr.	REJEKI TOYOTA	2024-12-16 14:28:01.221441+07	\N	\N		Operation Manager
f12f6a29-db87-4ac6-8a44-8057fde9b697	Untung Mudalkrina	untungmudalkirna@rejekitoyota.co.id	085727208489	$2a$10$FQC9TVYByg55UVSKQvL.Uec4X.tndb0OxtpiRzbT0E3pVCLpJ09My		\N	\N	Regular	Mr.	REJEKI TOYOTA	2024-12-16 14:28:01.286423+07	\N	\N		Service Operation Manager
922ce811-c174-4af3-a23d-85906cd8bf41	Tan Tommy Tansil	tommytansil@rejekitoyota.co.id	0817196688	$2a$10$VJXvV2YCTKJCpFECZ/SXzepTtsC5pCDrsGdRHwxmb8jzWsAGD5hBy		\N	\N	Regular	Mr.	REJEKI TOYOTA	2024-12-16 14:28:01.352116+07	\N	\N	Rejeki Toyota Cirebon	BM
6fbc3a0c-8b33-441d-aafd-60361ace24cf	Amiyanto	aEUk27gJ1r6gqYq@g.toyotadealerconvention.com	404516	$2a$10$T1VZ87SMVgxVJ8tnF7QzHeWS7dE5FyTI92qc5S.rqi7QvC9Ma/8Yq		\N	\N	Regular	Mr.	REJEKI TOYOTA	2024-12-16 14:28:01.417362+07	\N	\N	Rejeki Toyota Indramayu	BM
4a1b8be4-3e0e-45e9-9ecf-40155b961265	Dicky Kurniawan	Us2pBj1S59WdkYR@g.toyotadealerconvention.com	161249	$2a$10$znlHv16MKWNsc6sTfZqUBesmc8fpF1Uj0.YA1zRncwXG1zgf9aoAW		\N	\N	Regular	Mr.	REJEKI TOYOTA	2024-12-16 14:28:01.483058+07	\N	\N	Rejeki Toyota Sumedang	BM
f101cc45-13ff-4aa3-b156-f02a76e88bfd	Rahmat Hidayat	rahmathidayat@rejekitoyota.co.id	085222293292	$2a$10$krFSyc14f/Ow8JuSCo/dB.XppJC3qqIFumAqo2l0O4NywS3L7SjAa		\N	\N	Regular	Mr.	REJEKI TOYOTA	2024-12-16 14:28:01.548933+07	\N	\N	Rejeki Toyota Cirebon	SMGR
433e14ef-a06e-4bc9-8e98-424f8c628228	Dede Hendayana	dedehendayana@rejekitoyota.co.id	081221115878	$2a$10$Cx6k68SFLFbKL9S/Iwu05OBsgXB0aGVbKaLJip0RQV22lZTT2W6Xy		\N	\N	Regular	Mr.	REJEKI TOYOTA	2024-12-16 14:28:01.613846+07	\N	\N	Rejeki Toyota Sumedang	SMGR
e57b3238-5d5f-4e0e-85df-75c9ac25e3d2	Nandi	nandi@rejekitoyota.co.id	085220030166	$2a$10$ClUshCV1VOi87WobBI9lT.hDENKo0UjoZEKCtrkSV5iQPGsmIfXfe		\N	\N	Regular	Mr.	REJEKI TOYOTA	2024-12-16 14:28:01.679381+07	\N	\N	Rejeki Toyota Indramayu	SMGR
7c036b3a-b876-4258-8bc1-5a5054ff8f41	Sulani Indrawati	QbPfGn74KzCeEel@g.toyotadealerconvention.com	635823	$2a$10$40SZceZzkv.9l706PuWFleBXcaYES048RCnMKWvq9kYSE98lWM2x.		\N	\N	VIP	Ms.	SELAMAT TOYOTA	2024-12-16 14:28:01.743798+07	\N	\N		Director
1906f3d7-7016-4131-87f9-5fc204f40317	Setiawan Trijayanto	setiawan.trijayanto@selamat-toyota.com	08126032000	$2a$10$hx2NeWjO9zBAMbyc7nx9GOabBdd7.UYer8duhXjFMhVfsdWxDIwBC		\N	\N	Regular	Mr.	SELAMAT TOYOTA	2024-12-16 14:28:01.808415+07	\N	\N	Selamat Toyota Sukabumi	BM
ee720682-68be-4e8b-aaf7-66fdf9fa44d6	Agus Soleh	agus.soleh@selamat-toyota.com	082122559689	$2a$10$1EVQhrt/unP6Dohh3jVhEukyNUrs/RAxVc6Ah8pWZcOEUPfbgxZcG		\N	\N	Regular	Mr.	SELAMAT TOYOTA	2024-12-16 14:28:01.871997+07	\N	\N	Selamat Toyota Sukabumi	SMGR
17b4b666-d759-41cf-90bd-129a1c6ccda6	Derwin Saleh	derwin.saleh@selamat-toyota.com	082165079779	$2a$10$To1PeWvfG5hM5vpiuFdkKOmeDoZEqDfAKnb3o0qYzNNrSpp46K/.C		\N	\N	Regular	Mr.	SELAMAT TOYOTA	2024-12-16 14:28:01.936666+07	\N	\N	Selamat Toyota Sukabumi BP	SMBP
3ce6365b-a967-42f3-9192-d3275df0a90c	Abed Nego Setiawan	sony@setiajaya.co.id	0811923436	$2a$10$uiNmbyciyUeFZ1AAP7m4PeS902ywfWEfAEn6cqmjt1VsG/HSWb4e.		\N	\N	VIP	Mr.	SETIAJAYA TOYOTA	2024-12-16 14:28:02.002022+07	\N	\N		President Director
b7cef3b7-873a-4d6f-8c52-92b5e946a257	Sugeng Djimantoro	sugengjimantoro@yahoo.com	0816984642	$2a$10$ZpMCPtlGsPMRxWI9hmzIROJluwIiBisV1EyBlJC/Eh4xxjMa4wVUi		\N	\N	VIP	Mr.	SETIAJAYA TOYOTA	2024-12-16 14:28:02.067276+07	\N	\N		Operational Director
29b55d5b-6b21-41d0-8405-19adf94a7959	Lidia Setiawan	hayzel_sjm@yahoo.com	0811984988	$2a$10$nHwKQdO9iU4F1x1p8LlQKelifskweg0RLOdWRk415Yt1u/AjZcWA2		\N	\N	VIP	Ms.	SETIAJAYA TOYOTA	2024-12-16 14:28:02.133188+07	\N	\N		Marketing Director
784a4a03-7ecb-4893-930d-860d0ac4f017	Hartono Hartawan	hartono.hartawan.tan@gmail.com	081346212000	$2a$10$EqqLEj.O0uvUHr3Jf95wwuacH.lSzLPbRSkCC8zmkZfHbzGH5rG.e		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-16 14:28:02.197972+07	\N	\N		Operation Manager
db2436cf-0161-47e4-8b38-25b509b4dd22	Susy Alimwidjaya	susy.sjmho@gmail.com	081282029776	$2a$10$SYiK9H8oKEgxbJwh7JgQSOQMSdT2u8XNXJbCPRL3Q9cYee4W4ajXm		\N	\N	Regular	Ms.	SETIAJAYA TOYOTA	2024-12-16 14:28:02.263074+07	\N	\N		Deputy Marketing Director
28c30253-df61-4503-9862-66efeb427959	Novian Tjahjadi	novian.tjahjadi@setiajaya.co.id	081297001878	$2a$10$YaRIJc6dPHUOoNp7xDe2o.bwjLetj4AcAVk3DZugCq8LLk/jUh1OW		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-16 14:28:02.328131+07	\N	\N		Deputy Operation Manager
e0f513f4-39a9-4949-8fe9-c7dcdc6329c8	Sepriyadi 	sepriyadi@setiajaya.co.id	081210729133	$2a$10$h6QbN8fOzKhl82qamZL1t.WfvmfUAWcdD70TF5/z/vz2HOxQ686fm		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-16 14:28:02.393546+07	\N	\N		Marketing Manager
695f7535-4401-4851-9f5f-9a4fc9334bbd	Tubagus Ahmad Mastari	olaytb@gmail.com	081310766134	$2a$10$GC9e/zqUAxHO0n8njAMf/eBbWbcMI1ZxotUPpsFt9o8LAtu7v3H/u		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-16 14:28:02.459294+07	\N	\N	Setiajaya Toyota Pamulang	BM
8d5f424e-0e0e-4898-9185-3e7bc9836ed8	Susilo Dwipantoro	suselsjm@yahoo.com	08161930663	$2a$10$OcnozLmJIBCY8LNOt/UJtOcwRuMe3g88binA9dnzT.8NoLKPy4yHq		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-16 14:28:02.525091+07	\N	\N	Setiajaya Toyota Bogor	BM
75a4696a-449a-433b-b66c-175efaf51f2f	Welly Tan / Tan Tjeng Wei	weillytan@gmail.com	0816851051	$2a$10$PKLiZ7FlB0ib7skw1dWOEOciMC5JczgugL0xE5.npafsXTx2J8urS		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-16 14:28:02.590523+07	\N	\N	Setiajaya Toyota Cibubur	BM
75740339-fb03-48cc-b0b7-a1bee6cd18c4	Charles Setiawan	Charles.sjmtoyota@gmail.com	0811917115	$2a$10$dsHdZ3n5MaxF8Fsp28Jw1O/jsKRshMGEFuDDwltyHbmOxq3Y2iVPm		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-16 14:28:02.655535+07	\N	\N	Setiajaya Toyota Depok	BM
b5d731ed-7bdc-4623-adff-abc38ba7dd7c	Paulus Dermawan	paulusdermawan@gmail.com	08129052245	$2a$10$iWa7FAt90rKq8BzvHQNqguhWb9iiCNbA6ix1I5XCwdsTVkYhP5oYG		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-16 14:28:02.720518+07	\N	\N	Setiajaya Toyota Parung	BM
4239bf36-7b6d-40c1-b5a6-d0ea8df319d9	Didi Santoso	didier.1501@gmail.com	0811914544	$2a$10$6BkLghcgY2NfYxV/9/MbwOWlOuK3QwAOTRew3MtSEW7xuedKXnVeW		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-16 14:28:02.786039+07	\N	\N	Setiajaya Toyota Cimanggis	BM
b71ff5c4-ca1b-4f39-9d49-b044917c1d92	Asep Sonjaya	asep.sonjaya@setiajaya.co.id	081287164490	$2a$10$jpHw74/2nT/E3d47.A38wuLSvtyFZclh2arhvcP6UUT4hc8lP5pqy		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-16 14:28:02.851557+07	\N	\N	Setiajaya Toyota Pamulang	SMGR
0ae6fcde-3a19-4e18-b6ec-49b9e4a72b03	Dodo Dovalie Eendarto	dodo.dovalie@setiajaya.co.id	087782268282	$2a$10$hGXPSHE1B5y7SHbcYaKfkuxpjHGSs.sPEgr6lMsnMZBgti0pqINmS		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-16 14:28:02.916089+07	\N	\N	Setiajaya Toyota Bogor	SMGR
e9aba4df-7591-4ef1-86fd-b4abb76f0d21	Agus Muhamad Ali	agus.ma@setiajaya.co.id	085210225015	$2a$10$LPRLpwdG3BfuWkaOMjsQhOmLX6WBAHEDO2AEGr.P7xlitUrq24N0a		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-16 14:28:02.98054+07	\N	\N	Setiajaya Toyota Cibubur	SMGR
e3afaea1-796a-4c32-8e33-abe5c247f969	Yana Mulyana	yana.mulyana@setiajaya.co.id	081288166661	$2a$10$PS8ic1OWyhGmwyRbQThtLOEpYNQWTZkkWgybyLs.4Z8TD1ggz118.		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-16 14:28:03.044715+07	\N	\N	Setiajaya Toyota Depok	SMGR
75388a53-4c2b-43c2-bdb7-51ae94300408	Sutarto	Sutartosjm@gmail.com	0818102084	$2a$10$M98bFSZzYXej.i7gpSVN9.Oe0bDf/jMf3tApeS.0ZMw1VrWGWDmBG		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-16 14:28:03.110336+07	\N	\N	Setiajaya Toyota Parung	SMGR
d3e3564f-6a60-496e-8c23-3b59454807ff	Herman Suhendra	herman.suhendra@setiajaya.co.id	08179160349	$2a$10$YpWy3zePBSZ./HKOz9Q1teoPnlNhSr7TEvy44/8DADEbmvnR7at5a		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-16 14:28:03.17501+07	\N	\N	Setiajaya Toyota Cimanggis	SMGR
d0e0053e-3878-45a3-81d3-315d5fbef3a8	Belly Sudrajat	belly.sudrajat@setiajaya.co.id	0811112117	$2a$10$wPVDrXky90.Szx9Cu.86UeKCsfj7lJpN5zG/0GFIACYQNblBTragq		\N	\N	Regular	Mr.	SETIAJAYA TOYOTA	2024-12-16 14:28:03.239787+07	\N	\N	Setiajaya Toyota Depok Body & Paint	SMBP
2272d2a8-0d13-4bec-a6c6-a86dcdeea106	Frederick Chairunas	fchairun@gmail.com	081323333250	$2a$10$nCziBNs1ZilndnHVq5R0xeArqdEMuhdVetRTEoDVLVGcMOFxNO6Pi		\N	\N	VIP	Mr.	SINAR MAS	2024-12-16 14:28:03.30522+07	\N	\N		Director
4ba970f8-7db1-433d-b654-39008db244dd	Hendyawan	hendyawan_chan@yahoo.com	08122105888	$2a$10$mgDurWFV0rXtMDcuN4Je/.ilzreEsxGJI7J73iiDHmXUilEQiFyGK		\N	\N	Regular	Mr.	SINAR MAS	2024-12-16 14:28:03.370588+07	\N	\N	Sinar Mas Tasikmalaya	BM
19f8a242-f314-4b56-a61a-57070a528203	Susanti Artista	susantiarista72@gmail.com	081573001855	$2a$10$8uHu9fqV9KM2zsiAKU498O3FOCApfDn/A9.ucTncX0cUEzUBg7w3a		\N	\N	Regular	Ms.	SINAR MAS	2024-12-16 14:28:03.434619+07	\N	\N	Sinar Mas Tasikmalaya	SMGR
2d941a22-612a-445c-bb4d-630db834cb38	Philipus Winartoputra	p3pQQGNbs7dMe0E@g.toyotadealerconvention.com	443929	$2a$10$AnSC9dFXiNB0QAf87wSAh.JIyZp27eBiTyyQ6i0BIbinWIo6nnSs2		\N	\N	VIP	Mr.	SINAR SURI	2024-12-16 14:28:03.498627+07	\N	\N		Director
36a8c134-a972-4386-b057-07ee51e7be69	Cisilia Welerubun	cisilia@sinarsuri.com	082238743355	$2a$10$AGPtQ7KchbRsHFAHFjUvXeqAkkMZzLEq.4NIdTtWt..PnqDJ8Rv5q		\N	\N	Regular	Mr.	SINAR SURI	2024-12-16 14:28:03.562878+07	\N	\N	Sinar Suri Manokwari	SMGR
e6f5f46e-c850-44a9-8aa6-3c560c03ffcb	Michael Wong	michaelwong.1406@gmail.com	081218181234	$2a$10$a5esdsqe7SAXEcvCf2DDxuveJSZ5/CJx3n8uNA9rdz7MA98qJvX02		\N	\N	VIP	Mr.	SUMBER HARAPAN	2024-12-16 14:28:03.627496+07	\N	\N		Director
31506acc-5398-4469-9b20-12c07969718d	Edi Gunawan	edi_gunawan@hotmail.com	081250688737	$2a$10$oeZxneb1LUemBkrWQaPLd.NQRe6hQWlDqj2tZaMOvf6aX/Cm2zWWK		\N	\N	Regular	Mr.	SUMBER HARAPAN	2024-12-16 14:28:03.692489+07	\N	\N	Sumber Harapan Tarakan	BM
f5bd15b4-af60-4414-8c6f-1b0ac491471c	Erianto Lusandy Tan	sumberharapantoyotaws@gmail.com 	0811560551	$2a$10$5cu/3whXlMB4ceJ//8fA0OnvX3vcUhfPmdo3AKE3vDvRkTe3iUBIW		\N	\N	Regular	Mr.	SUMBER HARAPAN	2024-12-16 14:28:03.756571+07	\N	\N	Sumber Harapan Tarakan	SMGR
aa5758be-bb3f-41fd-ae87-63ea97e82d93	Jeffry Hosea	Jeffry.hosea@sunmotor.com	0811295566	$2a$10$XQJeSUfkv2kZAOIP2X.ry.HlbBFrfdWiG06XdEPHL9M7UCSBkb6Ge		\N	\N	VIP	Mr.	SURYA INDAH MOTOR	2024-12-16 14:28:03.821522+07	\N	\N		Director
2c645481-e1cc-429a-ab9b-22c86e613228	Wawan Sugiarto	wawanharimau79@gmail.com	085225193619	$2a$10$ZTSYLmyprHmG9uS76iPZIOUIT54LU877HQZf7MFVvFMZtY16V2a.a		\N	\N	Regular	Mr.	SURYA INDAH MOTOR	2024-12-16 14:28:03.885613+07	\N	\N	Surya Indah Motor Kudus	BM
b8b84ced-ee66-421f-9be7-e9e3bab7f910	Muhammad Khoirul Muna	mkmuna17@gmail.com	085640970098	$2a$10$ftQP39wVoSKoE1woDPr2N.aJyL4hCu15u5wsBCdlWlDWqU8y0zzLC		\N	\N	Regular	Mr.	SURYA INDAH MOTOR	2024-12-16 14:28:03.950011+07	\N	\N	Surya Indah Motor Jepara	BM
2d6f4063-d742-42cf-a9a2-de6554447bb5	Ahmad Yusuf	yussimjepara@gmail.com	08562667223	$2a$10$qrWJssJSMLj4L5tR0IPyz.T/uLA.Z73oQGxJ4dK5E.HJuL9wkbEyO		\N	\N	Regular	Mr.	SURYA INDAH MOTOR	2024-12-16 14:28:04.014614+07	\N	\N	Surya Indah Motor Kudus	SMGR
86c64ed4-0135-418d-9e29-f2bde75b6b6e	Muh Luluil Maknun	maknun0402@gmail.com	081217558499	$2a$10$EBRxoXbpFFcKhFaWN6RU9.WIeyUOlhYUw6wpFrBzaWkPii41wxBni		\N	\N	Regular	Mr.	SURYA INDAH MOTOR	2024-12-16 14:28:04.079528+07	\N	\N	Surya Indah Motor Jepara	SMGR
418e1303-a526-4577-adf5-f3777ece7465	Aris Febrianto	QJwejdhk7wqpO80@g.toyotadealerconvention.com	688214	$2a$10$URixfaAx9A3sig9KU4SvFe/n1INLY3ClZRoIaA8CpuGmCaAtLMJ.K		\N	\N	Regular	Mr.	SURYA INDAH MOTOR	2024-12-16 14:28:04.145037+07	\N	\N	Surya Indah Motor Kudus	SMBP
90016f3a-a854-4998-9d12-c6dac9cec773	Alexander K. Sutan	alexandersutan@yahoo.com	08126222000	$2a$10$BnnEq2p3cs5dP/2/t6f8teenjSLnmACriEHF/IRF4L5NGUXd4qYNa		\N	\N	VIP	Mr.	SUTAN INDO	2024-12-16 14:28:04.210582+07	\N	\N		Director
16c3e8c8-0e59-4d86-9586-b8e5542dd8e6	Rudy	rudy.toyotasutan@gmail.com	08126092404	$2a$10$ZnVg93z.oYJ1pDQjCTtzX.A/oRyilogA/vAcMmfDbWESUg631nF0O		\N	\N	Regular	Mr.	SUTAN INDO	2024-12-16 14:28:04.275808+07	\N	\N	Sutan Indo Aneka Mobil	BM
546cf359-c85f-41ef-bd8e-0364a0249e08	John Warisman Sinaga	johnsinaga36@gmail.com	08126434636	$2a$10$0N4OcqcM8m2PaBlLzx5UeO..NX6O0qqxk2fEHrnfZoPjH2vTVH2Ce		\N	\N	Regular	Mr.	SUTAN INDO	2024-12-16 14:28:04.34096+07	\N	\N	Sutan Indo Aneka Mobil	SMGR
7f7c35ee-e033-433d-a513-452d4eeb8fc5	Agus Prayitno Wirawan	080000000007@tdc.com	080000000007	$2a$10$P3n/KgJo9YMiTHbC0OzSFuap8zT6qjGdctAh6ZUR685YCXTmVbx8K		\N	\N	VIP	Mr.	TAFS	2024-12-16 14:28:04.4068+07	\N	\N		President Director
ceae76db-37a5-4f57-92b5-3fb9e90f18c6	Tomohei Matsushita	080000000008@tdc.com	080000000008	$2a$10$N/b4IJGeImeVe5BroIWA9uNjWh4aikKfxQjoD7VSVzEahLWzBf1By		\N	\N	VIP	Mr.	TAFS	2024-12-16 14:28:04.471868+07	\N	\N		Vice President Director
6281ab3d-c066-4bc2-942b-65874b4e56e1	Hiroyuki Ueda	080000000016@tdc.com	080000000016	$2a$10$t55IWKy6mQHh7T2rsbnpDeyZTuTD4kdcbfKymP3Py94/btnSm2nOW		\N	\N	VIP	Mr.	TAM	2024-12-16 14:28:04.536119+07	\N	\N		President Director
f2016d92-90aa-4598-8a86-5025497bced3	Henry Tanoto	080000000017@tdc.com	080000000017	$2a$10$mwFugwlR74bXiiY3EHAthefr.lvlID9xHgprfN5ogKt1MxHXUYprG		\N	\N	VIP	Mr.	TAM	2024-12-16 14:28:04.600865+07	\N	\N		Vice President Director
3e3d2b1a-6630-44f2-9065-6625e9087844	Anton Jimmi Suwandy	080000000018@tdc.com	080000000018	$2a$10$yG180EQ5wTgvMu.coEsIxufcrbMezEuB4bFxj3LwAEFCb7P4QXVA6		\N	\N	VIP	Mr.	TAM	2024-12-16 14:28:04.665019+07	\N	\N		Director
3a987ba5-9e91-4d9c-bb09-08747f11778d	Hiroyuki Oide	080000000019@tdc.com	080000000019	$2a$10$DHBwev2OjzaF25LUgm/Sre9Gd2DvfDv2UB3QP41QAsjNpQSgFw3oe		\N	\N	VIP	Mr.	TAM	2024-12-16 14:28:04.72982+07	\N	\N		Director
b20be470-56c4-4a1a-a7eb-7107155b9b26	Suranywaty Tjandrasa	080000000020@tdc.com	080000000020	$2a$10$rSXyPD/PPrssxfcmi7STRuocnAPSaNBKzIJCjsUyjgyBnuZqXddPu		\N	\N	VIP	Ms.	TAM	2024-12-16 14:28:04.795054+07	\N	\N		Director
a7401f01-1c24-4b89-b969-d2b449077983	Takeshi Yamakawa	080000000021@tdc.com	080000000021	$2a$10$uLPlnt29AxtVxOWPodHixO2szfodgYJzHdhPsSJyGA9buMBWOWJrK		\N	\N	VIP	Mr.	TAM	2024-12-16 14:28:04.860689+07	\N	\N		Director
098f4d09-ccc8-4be3-ac32-1ff9ba14a716	Andri Widiyanto	andri.mpd@toyota.astra.co.id	08121055481	$2a$10$emgLQcseiHdq4kcraKJf6OdcS7nuSZY6jtG30T6mz1Te2mPDg.pSa		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:04.926404+07	\N	\N		Division Head: Finance & Accounting
0729df80-03fd-460c-9028-82827e956fae	Johanes Pandyopranoto	jp-pranoto@toyota.astra.co.id	081808702874	$2a$10$BCuQB.hFT6J71uxwO4e0v.gU7huuDGu9kExEkTdQCDhMdi.lp/jnW		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:04.992094+07	\N	\N		Division Head: Human Resources & General Affairs
9be4b1f5-52d6-412f-8614-e2ad5b9778f0	Wilbertus Darmadi	w.darmadi@gmail.com	08119002012	$2a$10$vAEp9yuG7n/PhsW4yWWFvuO27jjHVI2th1GUWDErMLrVfBzrpRiNO		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:05.057182+07	\N	\N		Division Head: Information System & Technology
cbae17df-b843-406d-b337-65e8be9aa6c8	Nanang Susminarto	nsusminarto@toyota.astra.co.id	08121055803	$2a$10$zaxa7X/Al5WOiyTDlMoYqu5ACWILvdtsFfdtA2KFbvAyiySFIv95O		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:05.12257+07	\N	\N		Division Head: Vehicle Logistic
768bb2e0-6dcc-4c55-ae49-043e29c2956b	Novi Santosa	santosa@toyota.astra.co.id	081511800078	$2a$10$VXSP9qRlNkkxPz3ran4prOK/CEHnX.I8xwrzGX35H5E.ZTIfdniRO		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:05.188238+07	\N	\N		Division Head: Service Parts Logistic
b83763d7-27a9-4d26-b28d-c12f510581d4	Ima Nurbani Rahmah	ima.nrahmah@gmail.com	08112277604	$2a$10$uQpEZ0b3nzgZq/Kqw6wE/uWWgH.jpiqmCV6GkSplasIToxJDdqAGS		\N	\N	Regular	Ms.	TAM	2024-12-16 14:28:05.253743+07	\N	\N		Division Head: Product Planning & Development
c8f7b930-2986-47ab-af20-7c1f3556094a	Ikhsanudin Zaenuri Usman	ikhsanudin@toyota.astra.co.id	08121055692	$2a$10$rtH7k/kgQ.HGxFJdKOA53udpEe92RCNCON90rR7g9D0H/yDo8YtfO		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:05.317758+07	\N	\N		Division Head: Strategic Sales Planning
4784ccaf-4b7e-4fd4-bda3-936e23310ed1	Evelyne	Evelyne@toyota.astra.co.id	08118401463	$2a$10$Q5GUjSYXN45YE5gt1D1Etu8bT0f3vMGcWUqwMGsHDWscf5Y1mrIp6		\N	\N	Regular	Ms.	TAM	2024-12-16 14:28:05.382606+07	\N	\N		Division Head: Area Management
1f664416-3c47-4711-8ef9-45ac9aedc456	Octavianto Nugroho		085811291284	$2a$10$fVOblcdxEWby5P849vjdTuPuSOw/6IVVaGll/Yi.p9dtZcZRm3Urm		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:05.44677+07	\N	\N		PJS Division Head: Area Management
ecc4b12c-418b-4586-af64-3dc8657332d3	Agus Setiawan	agus.setiawan@toyota.astra.co.id	081574113332	$2a$10$bHHkyLZGQ8tmFxjuhA3deuDgzmz5l0D1aATUGgwJvcwDZxoGUqdGy		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:05.511609+07	\N	\N		Division Head: After Sales Business
f980b23e-edb9-486d-ad6f-cfdcf8fb983d	Sutrimono	Sutrimono@toyota.astra.co.id	081511800071	$2a$10$FyR2r4lFGW5abbTnVfp4musxM1Hbk3qUAeaNq563reO3hAxWCtdSe		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:05.57708+07	\N	\N		Division Head: Customer First Area Management
334489d4-bcf6-42ca-8c63-4433285966a6	Indra Madyana		081280983719	$2a$10$bdkf6mnxIcN9xqbB7q9ml.h5Gvl5kTR6RKhGWR8SU6SuPPcmqgoPe		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:05.641807+07	\N	\N		Division Head: Network Management
5d615fc9-3e1c-491b-b19e-393c81241737	Adrian Tirtadjaja	Adrian.tirtadjaja@toyota.astra.co.id	08121255200	$2a$10$X.QCNMkUCjFyJoR4qT9iDesrrfrJih3iOUMySNiHa3Wbo5MflvcA6		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:05.706793+07	\N	\N		Division Head: Toyota Training Center
0ad99f1c-0f1d-45c2-9c08-cc002d3e8ecc	Hideaki Nonaka	nonaka.hideaki@toyota.astra.co.id	081119599134	$2a$10$onGtSdtAzDjJSfkux0Yo3es3nGQd3A1fudY1X5s/KEp0igT/gqKmy		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:05.771939+07	\N	\N		Senior Managing Coordinator: Information System & Technology
c886e6b1-3fdc-49ce-927d-93614855bce6	Toshiaki Matsumura	tam.tax.toshiaki.matsumura@toyota.astra.co.id	NA	$2a$10$1my9CSGsr0P9/70buy8R9u0DJdl3DC1e11ekppmm9bmMuvgxcShF.		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:05.837717+07	\N	\N		Senior Executive Coordinator: Network Management
db302ab1-488a-4a4e-9cfb-dd7251e4d398	Toru Hasumi	toru.hasumi@toyota.astra.co.id	081119651159	$2a$10$KNpe9vKCHtImLztwzLqSn.JGBWevKFmevIGrnUuzs5Z5h/JWMLRYS		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:05.902256+07	\N	\N		Senior Executive Coordinator: Marketing Planning
ec3764e7-61c0-489f-a1a8-733e00c19228	Sho Nakagawa	mariska.septian@toyota.astra.co.id	081119340221	$2a$10$UjswGYBr5IzBlZuLVOJNH.5q4zaDP4Q1FWqCOH0bX0kiKo1Ru7AzW		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:05.967318+07	\N	\N		Senior Executive Coordinator: Strategic Sales Planning
dd06b3ee-695b-44cc-8575-b8c6ae451596	Hiromichi Nishiwaki	hiromichi.nishiwaki@toyota.astra.co.id	08118720743	$2a$10$Jj7mps2YYVyKMjsOISwRgenHTW1rdo.86CMSs6K9hQfpGw6ZNDfIW		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:06.031257+07	\N	\N		Senior Executive Coordinator: Customer First Area Management
35083456-cd86-477b-b7f1-c04076116f57	Koichi Kobayashi	koichi.kobayashi@toyota.astra.co.id	574873	$2a$10$Jzp6ymdLgs5JsvaWuXFc0umKOaZO2eXsePGjl31.ymGLO4xvm4t7i		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:06.096178+07	\N	\N		Executive Coordinator: After Sales Business
cdec5750-d2c1-4000-b6dc-0c60a904cc90	Miranti Hayuningtyas	miranti.hayuningtyas@toyota.astra.co.id	081213298545	$2a$10$HtmfubQEODii1F.EQnmGFeefsuE45RimsTD2hMg1bNxd..afI/g2C		\N	\N	Regular	Ms.	TAM	2024-12-16 14:28:06.161623+07	\N	\N		Department Head: DKI 1 Area
c6de5452-671c-474a-86cb-2bbdd6aa1875	Ardhisa Pramuditasari	ardhisa.pramuditasari@toyota.astra.co.id	085729643555	$2a$10$.pjlRZ1u2.etVO2RPPvE4OJCg5OUO1QUszpuofaO5g/PXMmXqAaOa		\N	\N	Regular	Ms.	TAM	2024-12-16 14:28:06.226218+07	\N	\N		Department Head: DKI 3 Area
493ed0b5-299e-49a8-ad7b-8ac94b2aaccc	Andrias Fajarudin	andrias.fajarudin@toyota.astra.co.id	081314695148	$2a$10$2boxy570fKQglw23aFiR5.GTiHCzByxdyFcjt7j6c6c.mXWK.1Kpi		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:06.290828+07	\N	\N		Department Head: West Java Area
bed55064-01b7-4f6e-b039-8cebe37913e4	Andre Tanuwijaya	andre.tanuwijaya@toyota.astra.co.id	081225075461	$2a$10$p/NbHs7wfduXhkEMvaZWrOU3iHkGnFpma0KIrlc0S/89ZRazcSipC		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:06.355981+07	\N	\N		Department Head: Northern Sumatra Area
1df9fd0a-3082-4541-8086-4e643349a827	Hari Setia Nugraha	hari.nugraha@toyota.astra.co.id	081322195344	$2a$10$MOO7IKG.sGm1u0ErQvU2pelG41CfIkx28dpTrxvPu5THcJegmypsy		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:06.421384+07	\N	\N		Department Head: SSP SUV HB & Sedan
7145a1c8-974d-41f4-90e4-76e0ebd3cff7	Leonard Johanes	leonard.johanes@toyota.astra.co.id	081808223797	$2a$10$0K6Jo6KNaOtAFixhSrnUx.Vx.Xt4rDCTC9gfCZyvAx0lLhoIuxxVS		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:06.487049+07	\N	\N		Department Head: Southern Sumatra Area
b03c4e4f-5d04-4352-81ed-514e3e43ee4b	Laz Marthino		081384509788	$2a$10$CtU605aFXvkVnvSBThdv8eJMMUw32m.kTGZOJpoND0E1mKEV9bjJ6		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:06.55261+07	\N	\N		Department Head: East Java Area
f38d4665-3d0e-4014-89d2-e60a32e0d651	Philardi Sobari	philardi.sobari@toyota.astra.co.id	08111491130	$2a$10$hPp7fnDmTyVmXOV8aymGdOjWjsqsukbiDQgJks3JcV9U/boJuA0Re		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:06.617913+07	\N	\N		Department Head: Interactive Communication
a64b043a-b091-4efd-ae6f-bb8268d7dd97	Firmansyah Hanry Tuahunse	firmansyah.tuahunse@toyota.astra.co.id	081291734323	$2a$10$sqFcf/rZoZ0yhbRSlkDzbuynEJMesYjl.DKXKSKKJ63G0nHMuvb72		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:06.682755+07	\N	\N		Department Head: National
f5325794-0390-4d51-9112-5c66fcb586d2	Kurniyaty		08121074398	$2a$10$N0dtEvLMhbBWEMN.vN3D5.S9UkIHGPWuOtnxldOuuGbgBo8ADHt9y		\N	\N	Regular	Ms.	TAM	2024-12-16 14:28:06.747914+07	\N	\N		Department Head: Fleet Management
4d73735c-687b-4c3f-aad2-56acd7585326	Heri Kusnanto	heri.kusnanto@toyota.astra.co.id	081807942130	$2a$10$2BB8knOWb.sPtLSgq2LEiOkFGVImlZYD6bf9anA1oWIB8e.8KC7zu		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:06.813053+07	\N	\N		Department Head: Product Planning
d4cdbb13-e0f7-4416-ac71-ebfc802b8d44	Elizabeth Saskia	Elizabeth.saskia@toyota.astra.co.id	081310809217	$2a$10$Rx6WWBFTgItL4G3Sur3fLeruHnOqqnNuv6rZCV8V2jAR9q49Zezy6		\N	\N	Regular	Ms.	TAM	2024-12-16 14:28:06.878628+07	\N	\N		Department Head: Communication & Digital Marketing
72a35517-d8ea-4cae-b41f-98f2a8d38a34	Cornellia Stefani	cornellia.stefani@toyota.astra.co.id	08118988268	$2a$10$34Mn9PoaqFEM0iqWKshaeeoxCZXQJLSbdZzxct77Eh2bTR3IVVypG		\N	\N	Regular	Ms.	TAM	2024-12-16 14:28:06.944372+07	\N	\N		Department Head: Pricing & C&A Business
909347eb-6bd4-43ba-bbac-ab0163fb3425	Admal Syayid	admal@toyota.astra.co.id	08121055451	$2a$10$sU2fot5ROhB6Nd/xtom6Wei.WGLQDCDv2fAB5/abgzoS6xl5sFgyS		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:07.010002+07	\N	\N		Department Head: Ushership Business
864b32ad-89d8-4342-8586-94e7636d317f	Helen Sinatraz	helen.sinatraz@toyota.astra.co.id	089613769737	$2a$10$ICR1fCUGhIVvPVFeXAWd3ucrejzpymILl56AqDYm1sFqpCenfrqKS		\N	\N	Regular	Ms.	TAM	2024-12-16 14:28:07.075575+07	\N	\N		Department Head: Central Java & DIY Area
8126d0a2-9dfd-44ca-a5f0-905cffd67bac	Maria Mayang Dian Kinasih	mayang.kinasih@toyota.astra.co.id	081214800878	$2a$10$d2hAh44MoKvKZHQRTpbAyehuzx8URypkjowaSoTW3Hn931TONm/4O		\N	\N	Regular	Ms.	TAM	2024-12-16 14:28:07.141978+07	\N	\N		Department Head: DI DX Customer
d0e8b24a-aecb-4cfe-8da3-de625a45d570	Hendra Syahputra	hendra.syahputra@toyota.astra.co.id	08176012640	$2a$10$euYlNYS1nyFE/CrKxGd9f.g4lu0nJZAbjslJ3hvF3Q8Dph.5iHJJe		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:07.207594+07	\N	\N		Department Head: Research & Data Center
a394abd3-04ae-4498-a1ab-f57d8045fca1	Andri Kristanto	andri.lim@toyota.astra.co.id	081281222287	$2a$10$kF2LiT3VJWz2/uIsiHUfoO3KWSq3mOw2p5gD6SOHQhIKzEydoV0DO		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:07.272704+07	\N	\N		Department Head: Customer Touch Point Services
d9ef38fa-931e-489c-9adc-a79d80eda277	Zakki Madawvossi	zakki.madawvossi@toyota.astra.co.id	081331319710	$2a$10$MlUcUuwxGqY8qCpWC1ia9O1wkVkBAvAfzWuqrOt/iXy.0iPHr7RdC		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:07.337536+07	\N	\N		Department Head: National Demand Supply
a71c27c5-6d59-4411-b511-9d35893cf0f1	Adrian Permana	permana.adrian@gmail.com	081392481115	$2a$10$R1H5UF0QR6j8rBZufBgwAu2dxgdK6x53eill0T/hNjYif2U0WsRl2		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:07.402494+07	\N	\N		Department Head: SSP MPV & Commercial
662cc42f-3cf8-4b61-8902-faad7aa1d96a	Ferry Indra Saputra	ferry.saputra@toyota.astra.co.id	08121320333	$2a$10$ZKP0dqco4AUUd4GBlJw8IOc39QeP.MmrY/IY8.nECz4Nku./sEk1O		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:07.467438+07	\N	\N		Department Head: Delivery Administration Control
bae53a94-a380-4d11-b10e-b8cadd1cbff5	Edwin Budianto		081388669208	$2a$10$ZajjARtXlgsSOstPZMaFt.09xZJ.k.BuOriwzXsyv8VFAFY5mMwR.		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:07.532413+07	\N	\N		Department Head: HR Management & IR
68b863a1-90f8-4ad1-8f84-5351bb20aa31	Setiadi Lodewa	setiadi.lodewa@toyota.astra.co.id	08170283736	$2a$10$aEgi5PAai5XQCLJzBaLPUeUmo8Gq0QlDi37fKVYHtEr3kVoKzrUgi		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:07.597355+07	\N	\N		Department Head: National Logistic Operation 1
76c8ee35-debe-432f-9121-42dd0506168d	Ida Bagus Made Gunawan B.	gunawan@toyota.astra.co.id	08121055690	$2a$10$c.fkVmllOWBqqfmfQ9bpsukvfULkR28811v2O4RoKoPGyEsKR0Opa		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:07.661933+07	\N	\N		Department Head: Regional Logistic Operation 2
cef8d1b6-ff91-4661-87fc-9c17711d9e43	Imam Setyawan	imam.setyawan@toyota.astra.co.id	08158358825	$2a$10$9N/kkCD0P.pkzmTYVy4GROmV9VxoxGMfTAE6Wl3Inl5EYUDIz22qm		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:07.725421+07	\N	\N		Department Head: National Logistic Operation 2
ee38c879-40e9-4998-b3c5-aa9f3b4e81ab	Cundratno Setiawan	cundratno@toyota.astra.co.id	08161424125	$2a$10$VypBsWWvNgk.BQkK.12IDOsB2FbXZR6z/w/kH1gNBMNQtKayoXjbm		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:07.790018+07	\N	\N		Department Head: Supply Management
62a9b360-62ef-47e9-bcc1-7674e6eae984	Sapta Purnomo	saptaipung@toyota.astra.co.id	081310300692	$2a$10$lQ9rxrHTNtDapTsswRu0i.FaL285apcjfe7ZNaF/CIXIJnZK2bf.2		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:07.855433+07	\N	\N		Department Head: Invetory Management
3b45c7a6-0671-4bd2-8240-cf10e752d04e	Maickel Pebriano Pandie	maickel.pandie@toyota.astra.co.id	081808334711	$2a$10$ixcQA/s5YteTUXG3fdifL.8UXLzhVaXul2hVryUWF0m/5q3Z7YTKe		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:07.920866+07	\N	\N		Department Head: System Operation
3947f11d-be61-4b42-9826-c673ddf0aa13	Mahardhika Aji Setyawan	mahardhika.setyawan@toyota.astra.co.id	085649879682	$2a$10$MVOY2AK0EO.x5lUxmpyk6ORmM3EYQ51ZgEF6FLJFRvu83J/5GSyd6		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:07.986319+07	\N	\N		Department Head: Parts Business Dept. Head
7d8163f3-bccf-44c1-b532-acd30794e3c1	Mikhael		082114092859	$2a$10$iH8jABXZdxFsYgE55oh9ie01dsMM3HATI6jXtVO4D/9386/5edJGK		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:08.0514+07	\N	\N		Department Head: Sulawesi & East Indonesia Area
2de0be2e-923b-4f0e-811d-e2e833df4f64	Tunggul Prabowo	tunggul.prabowo@toyota.astra.co.id	081380208252	$2a$10$euLL3FHnQ/q9n5gF8.v.UewQ6z.cmJFE/3CxAx/tbIh/6Rqnuzyk2		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:08.115673+07	\N	\N		Department Head: CF Area II 
efdc511e-b39a-4141-b544-bb4f12098ef1	I Ketut Widhyadnyana Parwatha	ketut.widhyadnyana@toyota.astra.co.id	081511800076	$2a$10$neyY31a9gEhXQ3LHMNDXnOv6gfc6F7Vw2EMBkWgum9TIMpq9uvDr2		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:08.180844+07	\N	\N		Department Head: CF Area III 
0ef25b2b-9d6c-4ba6-a4cc-38b3a7937bbf	Yudha Kusuma Wardana	yudha.wardhana@toyota.astra.co.id	081383550774	$2a$10$wsfj/Cd5QobpN5uKSOqHtuKhd5THAQlWzyUTeLBHoXNUzIFE7kZka		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:08.246547+07	\N	\N		Department Head: CF Area I 
3d0ae0fe-70b1-4c52-a3d7-4ae4783bec0d	Nursalim Astrid Augustina	astrid.nursalim@toyota.astra.co.id	081316019130	$2a$10$yfCFZEBPwrBcFzN61hWCWuyfZIEQ/JViulfMxiwTN3deOzltxpDnu		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:08.312306+07	\N	\N		Department Head: Customer Relation 
dda3826c-f0e2-4d42-ab12-914a1b5f5786	Eko Arip Riyanto	riyanto@toyota.astra.co.id	087878725696	$2a$10$P1m5svtrbBt17XULC7.AQO22oD0ZjKXO09qkaCSWp6Zd5IcILJrgy		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:08.377498+07	\N	\N		Department Head: Product Quality Improvement
624c89b7-44dc-4d53-a6b2-a2e07643362a	Vincentius Dwi Tjahjo	vincentius.tjahjo@toyota.astra.co.id	081219666778	$2a$10$wwMLA7L4KgjZz.XTBTbmMekXSQnqQ0RKTqatcNG5ZF0PNzHrLRNL.		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:08.443084+07	\N	\N		Department Head: Used Car
63bac23b-ee12-4218-a760-41e35c706f91	Ratna Sulistyaningsih	ratna@toyota.astra.co.id	08121091100	$2a$10$v.dEkKVGZdqarcCkEpgbMeIviVC8hxGkz4B2duVQpQWp2tTLFNQIm		\N	\N	Regular	Ms.	TAM	2024-12-16 14:28:08.508848+07	\N	\N		Department Head: Financial & Insurance
5d5991b0-96bf-46df-865f-f3247e6c1f2d	Iwan Darmawan Priambodo	iwan.priambodo@toyota.astra.co.id	0811940834	$2a$10$reoIUwPIWe0XvTOzbnKRL.TCA.frMiY0Ob8mfvWjL.oba2kdC1Ro2		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:08.575061+07	\N	\N		Department Head: Second Channel Workshop
f90b4d13-52ae-4261-9dc7-20e985c1eaf1	Muhammad Rizka Suhendar	muhammad.suhendar@toyota.astra.co.id	081284898775	$2a$10$z8KdQ2BsCZIFfpCnbrYec.s0dmoBh.VUUNVh15pHy6KW5zOfEh9zC		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:08.639954+07	\N	\N		Department Head: Retail Accessories
705394ee-c82b-4c5e-a098-f201fdadc9fe	Margaretha Wijaya	margaretha.wijaya@toyota.astra.co.id	081268000899	$2a$10$fMAfSRiMIvBY5RHWmPjVver6PFWLFhlKSVQabNSEuNJTnXzQhO.uy		\N	\N	Regular	Ms.	TAM	2024-12-16 14:28:08.704926+07	\N	\N		Department Head: Network Planning & Establishment
24695059-24cc-482d-b56f-03bfe8f56897	Anne Ramadhani	anne.ramadhani@toyota.astra.co.id	081213527359	$2a$10$CuLvLkBmOB0ZOmMlbrf2quNqC7USQw3vACW4bmp.kwNquC6JM1qPS		\N	\N	Regular	Ms.	TAM	2024-12-16 14:28:08.769553+07	\N	\N		Department Head: Dealer Process & People Improvement
59517dee-45ed-4db7-827d-61bd79d5e419	Dorkas Henry Tambun	dorkas.henry@toyota.astra.co.id	08121055591	$2a$10$DLF29xCQvXoljeFbga9Z/O9gbFLvWjwKwZOFAxnoBn/M/izGpeymG		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:08.83495+07	\N	\N		Department Head: Training
60b759ad-c75b-4714-b394-e78e2520fee7	Agustinus Fandy Yasin	agustinus.yasin@toyota.astra.co.id	08119119787	$2a$10$xWpIiyvpGAfHLAgBQRenXORkuT1Qc46OofmdmUGNwdUJBF9BqlYKC		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:08.900346+07	\N	\N		Department Head: Planning & Development
4fdcf0b9-e828-47c5-9b27-a8ed34e9c66d	Dani Rendra Riawan	dani.rendra@toyota.astra.co.id	085882023464	$2a$10$5sxHtKrDGZpaUlN/855rTemc3A6HO6tEj0HAi7xWvUy1lP0BBMTKe		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:08.964233+07	\N	\N		Department Head: Knowledge Management
aa3a5350-d19b-447d-b11a-ebc931aeffd8	Denny Pratama Solihin	denny.solihin@toyota.astra.co.id	08170227788	$2a$10$sFj7oz4w0e7eYQ5dX11C5Otdcn0fl/1ndBkJ4UExJOeK7uqvlD5FW		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:09.029291+07	\N	\N		Department Head: Finance
618c388d-af5e-4316-8ae8-f8b72dbf1e0e	Widya	widya@toyota.astra.co.id	081218656768	$2a$10$sOeaL2O/Ih2ReOdHiWMITOEkoFdoJAYqOUOTqyoMwQ7bzjvk5pLhS		\N	\N	Regular	Ms.	TAM	2024-12-16 14:28:09.094877+07	\N	\N		Department Head: Financial Planning & Control
afad864a-7a2d-4fd3-bec9-cec0eff83451	Meiria Kamili	meiria_k@yahoo.com	081807776898	$2a$10$rl9s7Ge13nFTFndPd/N6XufTuZK7UTEPN4jEAULwSU840fSWIohQO		\N	\N	Regular	Ms.	TAM	2024-12-16 14:28:09.159704+07	\N	\N		Department Head: Procurement
162d7dd2-c334-4489-af49-f09912104023	Rouli Hasintongan	rouli.sijabat@toyota.astra.co.id	081212955773	$2a$10$xBwkpDpF1OKnvwtzygnN/.rhFBfcPTcn9DTDhRSIqd3UX2ZQ1zESS		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:09.224642+07	\N	\N		Department Head: Sustainability Management
2e2b965e-0fa4-4177-951f-62ef8fe3deca	Iwan Abdurahman	iwan.abdurahman@toyota.astra.co.id	081514347731	$2a$10$Dag4tHLr56Jjzmci.IzQU.2m7nEQwn00deeH3ji2PgJ1QLDwWTugi		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:09.289804+07	\N	\N		Department Head: T-TEP Project
c008f5b3-44cc-4b8a-9609-9b92c4312c61	Ardhana Wiranata	ardhana.wiranata@toyota.astra.co.id	081314969467	$2a$10$0FHhBGjVdftC5ku5K8DlRO3RYSLVV38ELvUNhmrN0Hfw4Laex3iI6		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:09.355404+07	\N	\N		Department Head: Government Relations
9a884d58-74b7-46b1-8467-ef4d0d0a6d42	Jeffri Lianto	jeffri.lianto@toyota.astra.co.id	087774587799	$2a$10$OaoG37VSnHCZ4aBB7AJjzOfuJSxBd2njPSKyooBAi9KDib3V9NJ02		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:09.420817+07	\N	\N		Department Head: Corporate Planning
95764938-ab54-45d9-9752-61b13bc44cf8	Johanes April Candra	johanes.april@toyota.astra.co.id	08119910276	$2a$10$rtdKEtl1RARrxveCe5fRo.qV6doISXqoXlP3H.t8xm.HDT6fjL5Ei		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:09.484354+07	\N	\N		Department Head: Corporate Legal & Compliance
d1bab575-80a5-45cc-b04b-232c016e660b	Donny Adhi Yuwono		08161984626	$2a$10$7Slley5jneMTWXnH40R8teluForm/kL4Qf2HIl6Xzbz2usz4rihMC		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:09.549383+07	\N	\N		Department Head: C&A Planning & Development
caf97ab5-25c7-4df5-b408-0bcf56a345ea	Takahiro Matsuo	takahiro.matsuo@toyota.astra.co.id	081119592487	$2a$10$icipcAe4DqxDZ4Nb4moJhesk16iQBO1RmRt.cNTOUt6BHc8FMdJfu		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:09.614944+07	\N	\N		Executive Coordinator: Vehicle Logistic
977ded2e-eec4-48c4-a2b2-642b1c151a24	Takao Matsumoto	takao.matsumoto@toyota.astra.co.id	081119592486	$2a$10$hL1OCsiL.wn3qbpNZhXPvuB5oDnrb1qBVXARMTy9MxM18CstmogP2		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:09.679616+07	\N	\N		Executive Coordinator: Product Planning & Development
7199e6ec-e9fd-4606-91d4-8af9f451262b	Ryo Numata	ryo.numata@toyota.astra.co.id	081119592489	$2a$10$As6NtK0Gj9N6xZOPfl6tKeRoGxvzKEqlb9ruQCc8kr2QKUudkAlfi		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:09.744433+07	\N	\N		Assistant Advisor: Technical Service
1d4dc9c6-1d11-4da9-a70b-78a0e84c0627	Soma kamiya	soma.kamiya@toyota.astra.co.id	081119592488	$2a$10$.ilU7LRsltkum1RWt1oFDuSxfIn/vKTvRts/BJBKj1GkYTp9GS1jW		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:09.809532+07	\N	\N		Assistant Advisor: Strategic Sales Planning
abd4c0bd-f566-4b19-af1b-e80d819a9cac	Ary Hutomo	LoTt6WC14nLKlgS@g.toyotadealerconvention.com	435906	$2a$10$MpVUy6NDojuyUmfAcVABJezkg4fKjGOcZIvhyJaHcGw02i8k1iXCa		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:09.87482+07	\N	\N		Department Head: Bali, Nusa Tenggara, Kalimantan Area
64b39b17-7f81-4ba3-bf71-0d187e57bd33	Didi Ahadi	vu3F1aRVTtq35Pf@g.toyotadealerconvention.com	642158	$2a$10$ecqX3mjT3XPtjyzGc81OVu75i/TpHlzITYP4Sd1lzMBi9bwU9QiS.		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:09.941059+07	\N	\N		Department Head: Dealer Technical Support
6d2f6c7f-29f2-4367-a160-6400061b1523	Shita Kurniawati	9PU3n2YtGobWkzn@g.toyotadealerconvention.com	988486	$2a$10$CFQ0m3WS6Y23qkSXDYYs5eb2biT.NDw9dvTCq59BEZd93pH9QLIKK		\N	\N	Regular	Ms.	TAM	2024-12-16 14:28:10.006876+07	\N	\N		Department Head: DKI 2 Area
1e7b329d-27d5-40a6-a5eb-191ef45eda43	Fauzan Azmi	NbLioyCLgJD8695@g.toyotadealerconvention.com	393245	$2a$10$6d.udQ4pWGwURwvug2UmuOQJzElNJBEZDOSNSZAlmYZFmrc/bjzC2		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:10.072621+07	\N	\N		Department Head: Regional Logistic Operation 1
097e0791-10e1-41b5-906c-004fb705a7a4	Stevanus Setyo Nugroho	2DkhUK8FzvZUbaY@g.toyotadealerconvention.com	320846	$2a$10$DJts1moGDls2co6HasBH.eL.IAEyUDMfz1hgnb1jN.46.4YE4O2Ly		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:10.138376+07	\N	\N		Department Head: System & Infrastructure Development
19288b81-c23d-4916-a9b0-cf864cd71b75	Yuliana Wijaya	wt4iJNxSIJ9eumd@g.toyotadealerconvention.com	739743	$2a$10$2tnyBWIN5vPwNGEJ3E8spudOY6X.cwuvNG/CcfvwJW7uUXkw4gk3u		\N	\N	Regular	Ms.	TAM	2024-12-16 14:28:10.203898+07	\N	\N		Division Head: Mobility Solution
29826166-f83c-4c7e-8a01-70af6611208b	Resha Kusuma Atmaja	hTLEhjy4X9XME98@g.toyotadealerconvention.com	236751	$2a$10$NYSB8sYkY4cZbcj8gI/gb.qm0ADIeHjPDCL8p9C0FJQIePTAD4wsm		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:10.269379+07	\N	\N		PJS Division Head: Marketing Planning
51e7b964-ec4f-4ba8-b540-f9b14a64812c	No Name	VMBbO3OrPZ2y0yr@g.toyotadealerconvention.com	771764	$2a$10$00yRBYLwa1SOQuZP8o9RkOzFZT3oNYGak2RrsNzgG7j/ZoiQMuXgW		\N	\N	Regular	Mr.	TAM	2024-12-16 14:28:10.335146+07	\N	\N		Department Head: xEV
332fc180-85ae-499d-bf6f-49d134466685	Yudhi Kristianto		08121056027	$2a$10$l6aKt5KsWFBpLoz3upnoYurxlFTVENpRKwYQ85A010Q8JCbNwMTf.		\N	\N	VIP	Mr.	TASTI	2024-12-16 14:28:10.399963+07	\N	\N		President Director
f6e4ab3a-58d9-49f8-a6c8-5d8bb6f02e4d	Dharmawan Harlim		0817322000	$2a$10$HBLhIRN77/SA5SsHlgDzouKcUuxIfm3O3ZWYcQl.35Yn4QLz1i5YW		\N	\N	Regular	Mr.	TASTI	2024-12-16 14:28:10.46514+07	\N	\N		General Manager
656b6ac7-a3fe-4f3b-aa12-074d077275f7	Hengki Haryanto		081513577509	$2a$10$E16bfDFkkn33cCFL0eeiReyzzERJtyzCUUQ2aZhWgmJ1Mc9fNpboO		\N	\N	Regular	Mr.	TASTI	2024-12-16 14:28:10.530877+07	\N	\N		General Manager
2989fa43-22cb-4b56-aa83-24cd0ce1d21f	Isa Yahya		087883693960	$2a$10$yo/IsuexCez43sXfhVs9Wu0kB6gX2bKFKyDpDcjJrcR9GerZGssO.		\N	\N	Regular	Mr.	TASTI	2024-12-16 14:28:10.596117+07	\N	\N		Deputy General Manager
eff33307-0444-45dd-8ab6-7f149b3c9da0	Danny Yudhistira		081322809919	$2a$10$Gpu3M1gA.OwxEqzezJ0PT.veWPBfg7aakwefxvjbQJEL4e0joVGN6		\N	\N	Regular	Mr.	TASTI	2024-12-16 14:28:10.660924+07	\N	\N		Operation Manager
b0e391b7-e9c9-447a-827e-071e5bb42f8e	Agus Riyanto		08121452000	$2a$10$hkl47HU5FbyDFry0oU3BaeDtjObr8eKlnDmczAmkbwuhrVAWRTyQ2		\N	\N	Regular	Mr.	TASTI	2024-12-16 14:28:10.725048+07	\N	\N		Operation Manager
f5c46b73-d5ac-4725-b05c-1814676003c4	Dimas Ibrahim Saleh Aska	dimas.aska@toyota.astra.co.id	08122039803	$2a$10$bpMG3dHCdRciT4NADlcdGeVUrtaHlt53uI1ngrqz2RC8pM2HFvlrO		\N	\N	Regular	Mr.	TASTI	2024-12-16 14:28:10.789577+07	\N	\N		Department Head
1ba223c4-0197-40e9-b520-c6e40e50cac7	Shinya Kotera	WSlvFBVR3CR6YhO@g.toyotadealerconvention.com	402085	$2a$10$qt0y/truPEw/Yc38QFjuEOYZeICmkkTPmE8DukkX3dyJhO0AckiYO		\N	\N	VIP	Mr.	TFS	2024-12-16 14:28:10.855001+07	\N	\N		GDCEO
e99294e4-c31d-4bd4-9aee-3dce0e189b86	Higuchi	zj0Ys6MmJ7FZk0Z@g.toyotadealerconvention.com	902232	$2a$10$KejDFWwgH2O8o7xnjH/mEuGTCRFR5rxqNi73ItSg3vjPBapDrMj62		\N	\N	VIP	Mr.	TFS	2024-12-16 14:28:10.92071+07	\N	\N		DCEO
3ead0e7a-7c5d-47a1-bd67-7b75dc1d3e6a	Hao Tien	wAW6g2ZLFaA9TJx@g.toyotadealerconvention.com	319010	$2a$10$unBmUcLrngM2YRoBdyszDOnCOwlRIEwa2EefVOR0xa3kkkw4dgtea		\N	\N	VIP	Mr.	TMA	2024-12-16 14:28:10.985397+07	\N	\N		Asian Region Deputy CEO
37f14ade-6dd4-4f92-9e7a-2060b042d4ac	Iguchi	MaKXMppYcuMAGiC@g.toyotadealerconvention.com	423807	$2a$10$.PS8/JuNBUsb6nvPEx0sTOU0wSJhnAhTcuTjl0oSogjp/AeE567Um		\N	\N	VIP	Mr.	TMA	2024-12-16 14:28:11.050063+07	\N	\N		EVP of TMA
e06a740f-9103-4c77-9b11-e356a307fc4d	Sendo	JNAsmaaorUbgXIE@g.toyotadealerconvention.com	806728	$2a$10$GgsezM4/mMlSmVEiI2EgJ.Chj5ASXYyeI7c2O4S6fXZiKHqeKWuMi		\N	\N	VIP	Mr.	TMA	2024-12-16 14:28:11.115687+07	\N	\N		EVP of TMA
6e2bac62-2667-416b-bf95-cbcda983ae06	Yoichi Miyazaki	1n8pMrYRpTyoO3m@g.toyotadealerconvention.com	557843	$2a$10$XqZDR6EHgt.tpvNrUYS1Puk7s3LlrVkDpPxEj75h2kQB7Q2EsyH5m		\N	\N	VIP	Mr.	TMC	2024-12-16 14:28:11.181276+07	\N	\N		EVP
b4752e5f-430f-45c4-9277-3b9fc14e3ed6	Masahiko Maeda	4lF1WtgHShhjAtE@g.toyotadealerconvention.com	720569	$2a$10$ZFWCVtmZf/RRnSWtQ9pa7.FX0DFHrLpvTyPNCm8HYj6MUHhmRv0tK		\N	\N	VIP	Mr.	TMC	2024-12-16 14:28:11.246425+07	\N	\N		Asian Region CEO
c0ec2e73-06a1-4d34-920e-90962d4c00c0	Nandi Julyanto	080000000014@tdc.com	080000000014	$2a$10$jx4IAlR/ctVxztPX.y88YeYqwOky6X.hjUqucRIRVGtfX9129SZgq		\N	\N	VIP	Mr.	TMMIN	2024-12-16 14:28:11.311857+07	\N	\N		President Director
5da3d86f-e2e5-4375-b504-78719c9ba408	Bob Azam	080000000015@tdc.com	080000000015	$2a$10$6ozoIP1uGMV9PW4GDtCiSOnVstUnhcjSGok9ct806jSrW3pkA2hxy		\N	\N	VIP	Mr.	TMMIN	2024-12-16 14:28:11.376736+07	\N	\N		Vice President Director
53c7aa33-9612-46d3-8549-7dcae512590d	Setiawan Hartono	VFKlzH6x1v12oFu@g.toyotadealerconvention.com	909544	$2a$10$HRFgvxnJC1U1DrOJTf2jhuuwc/1kxcDXVBtUBENyX2mtQ5zCTNpLe		\N	\N	VIP	Mr.	TUNAS AUTO GRAHA	2024-12-16 14:28:11.441642+07	\N	\N		President Director
f6d3c76f-62bc-49fc-8304-be3fffe73ef1	Richie Setiawan	setrich@gmail.com	08117108129	$2a$10$nyKHebqh4e6Dp50fTpC6sOyTEpoQlPBW9RX5apF7CS7vt1aaXxh8S		\N	\N	VIP	Mr.	TUNAS AUTO GRAHA	2024-12-16 14:28:11.508314+07	\N	\N		Director
8096ea00-c5d3-4dd1-9150-db6d663bef57	Dian Saputra	diansaputra.plg@gmail.com	08117800029	$2a$10$JjqJP2x1Wz4qBjIu/nItXu3sLauy7uTBvlmVUwvNMy49lZE8C5/L2		\N	\N	Regular	Mr.	TUNAS AUTO GRAHA	2024-12-16 14:28:11.573308+07	\N	\N		Operation Manager
ebdb13ba-dffd-4591-8d67-702fdab9352f	Hadi Maryanto	hadi.maryanto79@gmail.com	0821-76673377	$2a$10$nDFT2RydboZs.DniepC25OWA6kcqB588kIZk3hroWt95yq3Ka6DZy		\N	\N	Regular	Mr.	TUNAS AUTO GRAHA	2024-12-16 14:28:11.638478+07	\N	\N	Tunas Auto Graha Palembang	BM
aa44b63b-9e8a-4110-9e34-48e542d3d00c	Zatra Ryan Ramadhan	Zatra_ramadhan@yahoo.com	0821-80944100	$2a$10$Kq2ezXglU4XEha3xi0x3p.pXyrHhR922zbpd0BApnQRkfxB0DUBTG		\N	\N	Regular	Mr.	TUNAS AUTO GRAHA	2024-12-16 14:28:11.702857+07	\N	\N	Tunas Auto Graha Prabumulih	BM
38be3441-f94f-424f-ad98-102f6088efa5	Muhammad Topan Darmawan	Muhammadtopandarmawan@gmail.com	0852-73409000	$2a$10$BdvML5yp2L0tSI7P7F7n6OjjO1xu6OK0Hsn7jLHqAtuEQUuYKBVsO		\N	\N	Regular	Mr.	TUNAS AUTO GRAHA	2024-12-16 14:28:11.769527+07	\N	\N	Tunas Auto Graha Lubuk Linggau	BM
a20b4e1c-b8f9-462f-a63e-2dfc40c23881	Ricky	ricky.tagplg@gmail.com	0898-4223-023	$2a$10$vYmObESZWms1HARv1N9ix.PI4EHynNq3KOO1FuC1njd94yfXDcWfy		\N	\N	Regular	Mr.	TUNAS AUTO GRAHA	2024-12-16 14:28:11.83464+07	\N	\N	Tunas Auto Graha Palembang	SMGR
51b7a259-fcd6-4407-b133-e86acfcc8a07	Dwi Putranto	dwiputranto.tag@gmail.com	0852-73559890	$2a$10$tnYdaQBYFFGiWW2xxUME.OkLukE2FBawU5aqaVVu0VCokAxE4f9XG		\N	\N	Regular	Mr.	TUNAS AUTO GRAHA	2024-12-16 14:28:11.900117+07	\N	\N	Tunas Auto Graha Prabumulih	SMGR
f3ece120-5ceb-4a65-bfac-be897769a3de	Rudi Pitrajaya	 rudipitrajaya@yahoo.co.id	0821-33013399	$2a$10$nROGACDfWCN7n5qktZX8l.5r4dmZzRxcmTFW.mOmMOu9NmYIyKfbm		\N	\N	Regular	Mr.	TUNAS AUTO GRAHA	2024-12-16 14:28:11.965769+07	\N	\N	Tunas Auto Graha Lubuk Linggau	SMGR
d1d3b481-1886-4a34-a333-398f993c0bb5	Rico Setiawan	rico.setiawan@tunasgroup.com	081808988080	$2a$10$wTtTPLhn4gtwoy5hDx9qnuvic23jH.lFLvMjjSeXoicTtgOLAHFRq		\N	\N	VIP	Mr.	TUNAS TOYOTA	2024-12-16 14:28:12.030738+07	\N	\N		President Director
a8b7d89b-637e-4804-b82a-52e6658bd0f4	N.I. Permadi	permadi@tunasgroup.com	081808610079	$2a$10$aHlDpXM31NLJBi/eVU4x1O/EeJVpkl4L5gwnfFQkGMTBnUgCNXdFK		\N	\N	VIP	Mr.	TUNAS TOYOTA	2024-12-16 14:28:12.096326+07	\N	\N		Director
e7925f2b-4a2b-473a-8de4-d095400a96df	Ayak Christian	ayak.christian@tunasgroup.com	081808750008	$2a$10$08fICaTl8DqtfE50axilSenoUDnsfbJWtF16XeK6mN1OvHrcusBLq		\N	\N	VIP	Mr.	TUNAS TOYOTA	2024-12-16 14:28:12.161405+07	\N	\N		Chief Operation Officer
304765b2-3076-4384-b41c-6a1ea9494677	Andi Setiawan 	andi.setiawan@tunasgroup.com	081310353192	$2a$10$stObZIy91BYwEHI4f1jDvOPpesRTJQVgPlJTq9pOQqarnjLLeHr86		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:12.229221+07	\N	\N		Marketing & Business Development DH
eb0a905d-fad9-47b7-a24b-47195964874b	Riyadi	riyadi@tunasgroup.com	08170112080	$2a$10$SMsSeWDA3JO2SQzqR5nJH.0Ko6mHFxy53y0Ow0Al1eQ9owqAyvUmu		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:12.293073+07	\N	\N		Service Operation Manager
bc7ffee2-b37e-4ab3-8e7e-dbeac8c86f7d	A. Rheza Pratama	aditya.rheza.arp@gmail.com	082122306892	$2a$10$x6jTVcxs5za67WFoNVWQ0.2mYl6oCryHsmHiFP1FzdGfNPqQVs.DS		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:12.358178+07	\N	\N		Kaizen & Part DpH
d25a35a0-8d6a-4b5e-89d8-6ab905cee197	Winda Gustianda	winda.gustiananda@tunasgroup.com	081918198899	$2a$10$bE/o1rjDow1T1AxgQUpZ9uzuVRQYR1LTvt2xC7jpUkBnIqdgLD8uS		\N	\N	Regular	Ms.	TUNAS TOYOTA	2024-12-16 14:28:12.423547+07	\N	\N		Customer Relation Manager
a907b523-6b7a-4633-aadf-6981535c4a18	Rizki Gibran	BDbmdVHd34XKekt@g.toyotadealerconvention.com	594042	$2a$10$EXQfvvI1tyeR0P8U5vFpzuuC0U9wdpF.xVtqSsVpZDA/oQr7tFSC2		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:12.489127+07	\N	\N		HRBP Manager
c8a04e55-6d32-40f3-a7fc-90ecdc0a6e91	Edi Gunawan	uEVq7Cd0IYbSIdn@g.toyotadealerconvention.com	698664	$2a$10$2UOk0MKuvfMclQxoEMSnI.se1mvQHnMAx045gYuw7sZgXAqH5vsB6		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:12.554655+07	\N	\N		Operation Manager
29fe75e7-fd2e-4379-adee-1423a698c165	Ana Sudarna	dana46gs@gmail.com	082111153887	$2a$10$Rb8HRBHhNExZLgr0CnPTYOnMdfHsKScqOXEOLjSmpr44cP4971Yuy		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:12.62029+07	\N	\N	Tunas Toyota Serang	BM
83b7d12e-ae25-44dd-b808-a7859b18afee	Dody Priyanto	tyt.sr.cilegon@tunasgroup.com	087871888188	$2a$10$U.ARKzUkWZ.toZ2CVOy8sOkeYLMYIEmbmQrX5EdS2Qrrr.AG8x3Hy		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:12.685131+07	\N	\N	Tunas Toyota Cilegon	BM
1dc295c5-2286-46aa-8b8b-a93d1a7f5ab6	Triswanto	tyt.sr.tangerang@tunasgroup.com	081808756786	$2a$10$RqtlMRg4h1ao9bsb/8Frf.wP9tPtgURsuLMXWaBJQgB1prwMg9uzy		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:12.75096+07	\N	\N	Tunas Toyota Tangerang	BM
1c2521dd-430c-425d-8923-b0af2e56f297	Ronald Poerwonegoro	ronald.poerwonegoro79@gmail.com	08128663191	$2a$10$l6VloXrj0CBn0OOXHb1jeunO2lMrZbYqLxZVk.6XI6SpTg3YXahDe		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:12.81495+07	\N	\N	Tunas Toyota Ciputat	BM
3a3d84c3-a5c4-4d6e-abd9-b5c0318938fc	Agus Wijaya	tyt.sr.cipondoh@tunasgroup.com	087877619898	$2a$10$dIK5vqEDc0KC5G9bcDXOCepTOQYwElCcKaH8uUCb3yVWHV4hIJ56u		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:12.879579+07	\N	\N	Tunas Toyota Cipondoh	BM
5e335244-f3eb-470a-bb40-0279cd39f7ed	Jupri	tyt.sr.balaraja@tunasgroup.com	08118205929	$2a$10$Q6XgBLvzXtPw28ABVLVHcO9SKhCY/fGUfcURRs7ZeKIByEU2B29H2		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:12.94528+07	\N	\N	Tunas Toyota Balaraja	BM
98ddac9b-2166-42a4-a7a7-111d36f48336	Syaiful Azwar	tyt.sr.dewisartika@tunasgroup.com	081808618800	$2a$10$FOixLIwx4xnOUW4NvbweOeHyduiPQT1zbJ7YRDg6p1UAEX1GoXlEO		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:13.009625+07	\N	\N	Tunas Toyota Dewi Sartika	BM
64a4599e-e536-4761-9a7d-cff470124157	Budhiono Santoso	tyt.sr.jatinegara@tunasgroup.com	087880900335	$2a$10$xdodhIe8EzRhsOrAm.VhDuLgpwwGAY5KZmB8qlJMqByBoUFTnxTH.		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:13.074821+07	\N	\N	Tunas Toyota Jatinegara	BM
4b284f9d-102b-4f35-b492-0d9d353cfef4	Daniel Daim	daniel.daim@yahoo.com	0818703077	$2a$10$4BmH3l5t/s4rcTImzAnsH.sA0hokFDzXeFBVLfENiYpdmGUwAgSz2		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:13.140221+07	\N	\N	Tunas Toyota Radin Inten	BM
1b1c7baf-b25a-4bb9-96ba-1855ed8dd6a9	Henni Hamidah	tyt.sr.bintaro@tunasgroup.com	08161422030	$2a$10$3fd9jJqJEfdpR1XZUXiCIePJgnXTm15ekWbt80c8mWF9TPTFRyWzS		\N	\N	Regular	Ms.	TUNAS TOYOTA	2024-12-16 14:28:13.204947+07	\N	\N	Tunas Toyota Bintaro	BM
d10e6f85-bc17-4644-a797-feff080f7c5c	Darmawan	darmawan.toyota@gmail.com	0818814473	$2a$10$3OYO2kMgIARH1PETkYZ/4ejO2cdr91J8a4dLWahiK5T5Gag9FYi86		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:13.270591+07	\N	\N	Tunas Toyota Kebayoran Lama	BM
7c4cf506-6ff5-4846-919f-63e3ca6f8517	Ibnu Cahyadi	tyt.sr.mampang@tunasgroup.com	0818685121	$2a$10$lD5Z32dZhXhc5unXUc4TLeX38Usakyq4pHjmFdv7IwyX6E23NSTde		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:13.336172+07	\N	\N	Tunas Toyota Pecenongan	BM
22aae981-96bc-43d2-b6fb-3be3298d5c87	Dina Artika	tyt.sr.pasarminggu@tunasgroup.com	081386532222	$2a$10$g/jObqhXwN6YXMK7e86pyezNOfbl.h3aVqn3AdinIGLSd0hQYXGeK		\N	\N	Regular	Ms.	TUNAS TOYOTA	2024-12-16 14:28:13.402034+07	\N	\N	Tunas Toyota Pasar Minggu	BM
55bd2238-5231-4132-846b-cf831b6df6b6	Marcellus Suryanegara		081281215812	$2a$10$LkPY/MRWxNpSlLCJobTdZuSNoF555PBmWGY.tRltN3VBzloZMCXii		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:13.46752+07	\N	\N	Tunas Toyota Hayam Wuruk	BM
25383927-0021-405d-be22-81c9a4360f43	Bambang Hartoyo	tyt.sr.latumenten@tunasgroup.com	0817777287	$2a$10$QFflKxhI/h4uS0eYPKb3Pe7aB9ktdleMPscBpqegCAOZLk515Yrm2		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:13.532975+07	\N	\N	Tunas Toyota Latumenten	BM
b57ded24-a038-46a2-b9cb-949ad16a3eb2	Handhie Tjahyono	tyt.sr.jatiwaringin@tunasgroup.com	08170923996	$2a$10$SqwUe8vOwkj/Y47bfvzolO6w0cKXa6ZMY9Pg/Nk2LHZ7V37Ub4Wtu		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:13.598531+07	\N	\N	Tunas Toyota Jatiwaringin	BM
45b863ed-8007-4b79-b64a-847180a96f03	Arioaji Gandhik	tyt.sr.bekasi@tunasgroup.com	081905163676	$2a$10$Z7.2IhcNgfIdqlXbAtDxE.HEMWD7wDXVKZWRymgQE65Of.81930zG		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:13.663566+07	\N	\N	Tunas Toyota Bekasi	BM
1dd76538-ac50-452c-b14a-c0df1a8ab291	Andrias	apola16@gmail.com	081808756899	$2a$10$ZxqPnT.UW7.Vqs2Uog5oVOrkVUMnMncHC3/qfxlPmUt/HrB2ovIZi		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:13.728393+07	\N	\N	Tunas Toyota Cinere	BM
1ffb21e9-f156-4845-9fda-3b4b0338bd88	Oktavianus	tyt.sr.gatotsubroto@tunasgroup.com	081806768080	$2a$10$FfjGJVv4xJ/LNWfcJv/EzecmVckLrK5vrebQX0Qyql6wTRfJP5Fhy		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:13.792675+07	\N	\N	Tunas Toyota Gatot Subroto	BM
f51ed76b-8d92-4869-b217-f277b80a2c29	M.Fajar Noor Syaban	tyt.sr.cimindi@tunasgroup.com	0811235973	$2a$10$CS0iHlUMCpfAd2BhoIXeRuU5naNc3gxrKfxz73uqB0yg9/EiuRx62		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:13.856551+07	\N	\N	Tunas Toyota Cimindi	BM
0c7d3117-8b1c-42a3-b9cf-80e0d0c145ac	Ali Khomsin	ali.khomsin83@gmail.com	081389886517	$2a$10$iFA2kdBaZQNMBwhrpIirdeQW/R7O9RHYcDjIifvuF.n0BJAt6rGX6		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:13.920957+07	\N	\N	Tunas Toyota Bandar Jaya Lampung	BM
b0ea79ea-f0c9-4042-bea2-c684e3df14f9	Dendi Holius	lOK5yznQDvUGqkw@g.toyotadealerconvention.com	476106	$2a$10$C/JQdNWRBrc658DzSwpgyOFRHnbGUzsWJBTBajGf1ab4UgoJ45jWS		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:13.984593+07	\N	\N	Tunas Toyota Kiara Condong	BM
4281c651-3784-4636-a3bc-a6d04c3e6d8e	Risman Budiman	3jr2pwA8C5PsOoY@g.toyotadealerconvention.com	985052	$2a$10$z/cx8keZ7TJk43Sx.h25Q.l.lGe69MA8SyTurphODXAyoq6WCsBSi		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:14.049249+07	\N	\N	Tunas Toyota Mampang	BM
63bac949-3458-4f77-88ff-c095e77f510b	Indro Yuwono	yuwono.j26@gmail.com	0811437826	$2a$10$lPYh3l4k/UaEtV31b13/I.LoY.PcDQSRix7c3AE1Glm0o2eQrDzVy		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:14.115345+07	\N	\N	Tunas Toyota Serang	SMGR
fb5009ca-6887-4e67-bab0-118215f90302	Sugiharto	tyt.ws.cilegon@intra.tunasgroup.com	087884349066	$2a$10$3l/tbiYNd4KA2Xh1/GL32ueEUNYgUdAzbNynD8xgGXTPoOsJAOnPq		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:14.179428+07	\N	\N	Tunas Toyota Cilegon	SMGR
18c0881e-263e-4f75-86a6-3a29f237a8a8	Subo Kastowo	tyt.ws.tangerang@intra.tunasgroup.com	085647331654	$2a$10$NLMiOr6frS00eTgOO/crgOfQ.lkq6FFuf.eVamWI3NW5cX2plun76		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:14.244139+07	\N	\N	Tunas Toyota Tangerang	SMGR
ba4ff21c-b7d5-42af-b14c-7a56d22e44fd	Novi Feryanto	tyt.ws.ciputat@intra.tunasgroup.com	081212341179	$2a$10$2895HF6wzrNxEYTcU3ZOyOvGbmCHszwDAVGb9kmhaJngjVkgJ98zu		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:14.310064+07	\N	\N	Tunas Toyota Ciputat	SMGR
5f47bf1f-3742-4462-9490-608d90b4d4ea	Andi Priyatno	tyt.ws.cipondoh@intra.tunasgroup.com	08569006169	$2a$10$xIOareJSmXZy7CqsyrXWgOyiPm594GmSKTAgv388Tnm2aVE88wCx2		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:14.38319+07	\N	\N	Tunas Toyota Cipondoh	SMGR
976e977c-f2f5-4da6-9e66-a0cce196321e	Anton Bahtiar	Bahtiar.anton02@gmail.com	081906307592	$2a$10$B7HYobbYfs0NAwtHbd68W.OonzWl7De9AYaBdTxjmjGzSqW0vlu4y		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:14.448383+07	\N	\N	Tunas Toyota Balaraja	SMGR
b37785d7-1944-4150-a0e4-5b5ed0ee31e6	Warsino	tyt.ws.cawang@intra.tunasgroup.com	087887939777	$2a$10$uwFTj1pViXcFht.Pert8Oe1PwVohCbEMqc52aBp1NKNOYDgC71qK.		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:14.512622+07	\N	\N	Tunas Toyota Dewi Sartika	SMGR
3caa4568-34e1-4150-bd44-93d6f88da398	Hajat Sudrajat	tyt.ws.jatinegara@intra.tunasgroup.com	081284952935	$2a$10$DJQYJWL1AG9NONC/eMWSJuI1ct13T9yOXVRuo1/EO3zGcgJPy.KaK		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:14.577466+07	\N	\N	Tunas Toyota Jatinegara	SMGR
55f9a228-507d-4c6a-b160-8e609e8162e2	Mardiyanto	tyt.ws.radininten@intra.tunasgroup.com	0818403997	$2a$10$XT/qATtY4nl2cgLKh7XQDeMl6Dr/ujAz/rVQYoW3dSh0Lmoq4tYVW		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:14.642242+07	\N	\N	Tunas Toyota Radin Inten	SMGR
bf13fe2b-2949-4341-8cca-a89bfc13b935	Achmad Faisal	tyt.ws.bintaro@intra.tunasgroup.com	081212125393	$2a$10$S58yfjRc5ECnuyjgY72hoOkLpPF2vYIx.yM8PlNVtxwL1FN3t0Tzq		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:14.706655+07	\N	\N	Tunas Toyota Bintaro	SMGR
705d89ba-00a2-4c0c-9f01-a2a1bd929638	Wilheimus Kado	tyt.ws.kebayoranlama@intra.tunasgroup.com	087832612253	$2a$10$c7IFKdgL0/znhvO5OdNRbuVV2E.RhQBt9xdzbZ9y6MiKsHxVeqZ2m		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:14.771012+07	\N	\N	Tunas Toyota Kebayoran Lama	SMGR
8ae290eb-6c93-4f9e-82c8-c1d7906b2796	Aji Prasetya Nugraha	tyt.ws.mampang@intra.tunasgroup.com	081333152182	$2a$10$EZUvl5mqx0wNmi9Sv3wwh.AwAoFvpfU7H8nSVcXDlRG8TFGl0rWVy		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:14.835956+07	\N	\N	Tunas Toyota Mampang	SMGR
ea481fe3-21ce-490f-b0d1-6b4d1d37a751	M.Sigit Yulianto	tyt.ws.pasarminggu@intra.tunasgroup.com	087789008141	$2a$10$bOyu5Rqfe06INZ5sprrzCOK7BGv.35iZsHbNDcwbfQHhAngqmmDJK		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:14.900577+07	\N	\N	Tunas Toyota Pasar Minggu	SMGR
904b1f11-5740-4a5f-b3e7-363305a0e375	Amrullah	tyt.ws.batutulis@intra.tunasgroup.com	081703892208	$2a$10$J4m8mh.ZfXWUM15yyNwFpewwVmmItNar2vXMJkys.fazkX1YS6PX6		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:14.988785+07	\N	\N	Tunas Toyota Pecenongan	SMGR
6d207031-f444-4e02-b63a-22350589efa8	Asep Kurnia Permana	tyt.ws.latumenten@intra.tunasgroup.com	081299227671	$2a$10$HoAmDmIJ5sORHUp9Yg6mDOsm6WTHdWFLwUqdeKPFWvDG0tdkhpjG.		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:15.061681+07	\N	\N	Tunas Toyota Latumenten	SMGR
376d76ac-a28c-4070-98aa-16d0d5b0afa2	Toto Kartono	tyt.ws.jatiwaringin@intra.tunasgroup.com	085771292382	$2a$10$UCf8N3H5EGrWw7pQOwudqeYZK7LWeRSZImQLgf1dibev.AnafeA2W		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:15.127117+07	\N	\N	Tunas Toyota Jatiwaringin	SMGR
52631948-1df7-412c-b5d8-d1dd37a5221e	Sumardi	tyt.ws.bekasi@intra.tunasgroup.com	081289012560	$2a$10$i7567VQuZlxhihtUEMQmlOiQ1/AuBJv44b00MmrwwPcd8U7oY/yc.		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:15.194035+07	\N	\N	Tunas Toyota Bekasi	SMGR
83ab4b13-4860-43ae-b396-7d0a79a52db6	Edwin Prihadi	tyt.ws.cinere@intra.tunasgroup.com	081289012560	$2a$10$nQmSLNVN0z4iHM.EPvMhb.x.KSB0WMFT0eOBXRQ/BNGDjnwIgaJc2		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:15.257924+07	\N	\N	Tunas Toyota Cinere	SMGR
c7aba6a9-3888-4d4e-8381-142010118cc9	Reza Agung Andrian	tyt.ws.gatotsubroto@intra.tunasgroup.com	085692913126	$2a$10$LElfPgJWP4xLI3TbqmCfkud3aRBLPjWhMO3l6Q1FOi1uYKR63qPPW		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:15.323354+07	\N	\N	Tunas Toyota Gatot Subroto	SMGR
1adb0726-b8ce-4d76-839d-64f09720befe	Lely Prasetyo Negara	tyt.ws.cimindi@intra.tunasgroup.com	082129296868	$2a$10$7esR12nHxPY0x7GTA/TZG.N1B4mUg1wtzPsdNJEODyNfEBpUO1RZq		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:15.387402+07	\N	\N	Tunas Toyota Cimindi	SMGR
0a2cc7bc-be1c-4ffd-9048-0509558cde2f	Bogy Firman Saputro	bogyfirman@gmail.com	081330035332	$2a$10$yL30S9SztO7j97IKJ8NyteYOcNdlEUiso8sQzZtd/Lggk9R.AO3fG		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:15.452296+07	\N	\N	Tunas Toyota Kiara Condong	SMGR
79cf4e21-4383-44b2-a250-06e21fe5a2bb	Riyan Eko Prasetiyo	riyanekoprasetiyo94@gmail.com	08127343346	$2a$10$6Kf0PLLLlc5aXksyg8WZ7u7QGQ46wDK6Zkd86JrpFhPUNufC1hvzm		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:15.517478+07	\N	\N	Tunas Toyota Bandar Jaya Lampung	SMGR
90064b25-2eae-4fa6-8a13-d36e7f44da30	Wahyu Dewanto	tyt.ws.cilegonbp@intra.tunasgroup.com	087884349066	$2a$10$UXSo8Ws.aPBkIBhBvWdqhOz59mcS/RFjaoKFHfV.YNRarBwpZS9hm		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:15.582634+07	\N	\N	Tunas Toyota Cilegon	SMBP
7cade582-a691-4095-b091-8281e55ec40b	Ahmad Fauzi	tyt.ws.bintarobp@intra.tunasgroup.com	081212125393	$2a$10$0FQ7lPm4jdvdyDhjZIzoA.38nWgkcrnU/Jn0WBDMSUe1B6kSIyrC.		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:15.647685+07	\N	\N	Tunas Toyota Bintaro	SMBP
64ed152f-0d10-4f88-9b53-57321ae7c1b0	M. Pirli	aHeTTvOkAzZUd2L@g.toyotadealerconvention.com	926077	$2a$10$ULyF60q7CKA0S55BGbJkxODeOv3NS.YhMiMMQsBjmHjsrvf.NN2PW		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:15.715138+07	\N	\N	Tunas Toyota Cakung BP	SMBP
c0174e18-946c-4629-ba86-d0071d729e1a	Budi Kurniawan	hg0QC0m2HVbmWJT@g.toyotadealerconvention.com	662597	$2a$10$RNnfBDeHUHC3t1Je2UCKFu/SeVd6oug9lhYUbnm2fKGonfSUGw7vy		\N	\N	Regular	Mr.	TUNAS TOYOTA	2024-12-16 14:28:15.787296+07	\N	\N	Tunas Toyota Radin Inten	SMBP
aa67e2fd-c43e-4f1b-bfec-a3d2a57b1ea6	Anton Setiawan	anton.setiawan@tunasgroup.com	0818988080	$2a$10$./YfDsWRC8.Pcam7P2pIW.lZjcUkmMhOfUIUO9drvXHibiAHOGWvm		\N	\N	VIP	Mr.	TUNAS TOYOTA	2024-12-16 14:28:15.851259+07	\N	\N		Commisioner
f81cd844-3ab5-4b85-a100-db1e02a5b323	Teddy Haryadi	haryaditeddy@yahoo.com	0811222299	$2a$10$fh4ZcTXA6Ks0qzIGMfhRjOntK.HAjK9oOfSdwk3W4wxRWimiggQMm		\N	\N	VIP	Mr.	WIJAYA TOYOTA	2024-12-16 14:28:15.915639+07	\N	\N		Director
43144fc1-e1fc-4454-ba6a-631a5075b01f	Sonny Hithardi	sonnytoyota@yahoo.com	0811222221	$2a$10$WPSFk.TqOGi7/XCJts/yKuyVnzmC6BO4OnpykaQyKHI3NOCtX9lha		\N	\N	VIP	Mr.	WIJAYA TOYOTA	2024-12-16 14:28:15.980456+07	\N	\N		Director
0e000797-76ee-47e2-9f55-3206e8341afb	Lili M Kurnia	lili.wijayatoyota@gmail.com	081220001111	$2a$10$vTNx4FRY9Gu8dC7nxwoBRONk9LF6EIbCigJfGF4XrDYOBnNcpHDn.		\N	\N	Regular	Mr.	WIJAYA TOYOTA	2024-12-16 14:28:16.045074+07	\N	\N		Operational Manager
64d54fee-03f3-40c3-9b1f-f0742e89d44e	Dendy Wardhana	dendyw.wijayatoyota@gmail.com	08157100878	$2a$10$x1M3hbdsjYFgVa1cJ.PmJOCyZoo1JbDsaF/uypSDeekC.kgQN3Lj2		\N	\N	Regular	Mr.	WIJAYA TOYOTA	2024-12-16 14:28:16.109696+07	\N	\N		Service Operation Manager
ed91b4d9-b7e5-499a-b00e-c0f6abfe0cb2	Rudianto	rudianto.toyota@yahoo.com	0811208722	$2a$10$W7zVEHR/kCtAkIdb2hsXReuXk4VelrfHjzpommKRdMRcC.oxS2dNi		\N	\N	Regular	Mr.	WIJAYA TOYOTA	2024-12-16 14:28:16.177487+07	\N	\N	Wijaya Toyota A. Yani	BM
80b69758-c03c-48bc-ae91-78c0f65d71ab	Jody Bestaman Hitardijaya	jodywijayatoyota@gmail.com	08112297888	$2a$10$3YYMHS4Hygwvd6CEZE/8Y./ghvM0IN34rE//NkDH0W.Eg6qiXnFJC		\N	\N	Regular	Mr.	WIJAYA TOYOTA	2024-12-16 14:28:16.241921+07	\N	\N	Wijaya Toyota Dago	BM
49b3dbe4-7e9f-4177-8c19-b5ceb6ab82f2	Wiwik Widianarko	wiwiktoyota@gmail.com	08122384945	$2a$10$H4eLZAKR7ocBjN46stKEAu6IhpudNPqMVXIsguHDT0JrViJMWia8O		\N	\N	Regular	Mr.	WIJAYA TOYOTA	2024-12-16 14:28:16.305985+07	\N	\N	Wijaya Toyota Padalarang	BM
dac33330-3084-46b9-a2c9-7fe6de160c38	M. Fahmi Basri	fahmibasri66@gmail.com	081214615999	$2a$10$2z36gnQQ3qeOmfXoFBkK5eshCUmcQI0lyrEKf1IkqlyclqEHjkzAO		\N	\N	Regular	Mr.	WIJAYA TOYOTA	2024-12-16 14:28:16.370598+07	\N	\N	Wijaya Toyota Subang	BM
a9038dfd-46db-40fb-8f3a-3f4d4416ba69	Ahmad	ahmad.wijayamotor@gmail.com	08121495972	$2a$10$4V5HFAqDj8tJlU5MtL99IesuLS4p0zZTmpsKhuYgRbmJljDnQkAZK		\N	\N	Regular	Mr.	WIJAYA TOYOTA	2024-12-16 14:28:16.435313+07	\N	\N	Wijaya Toyota A. Yani	SMGR
b72733dd-50d6-48e7-86fe-fe343df70ced	Endi Suhendi	suhendy.endytea@gmail.com	085840035270	$2a$10$ELqhkJqOpmePGcUp1ismZOObW0P4SHU8Ju/lkxDukSiq611B4Tdf6		\N	\N	Regular	Mr.	WIJAYA TOYOTA	2024-12-16 14:28:16.500614+07	\N	\N	Wijaya Toyota Dago	SMGR
d1e6fd77-da41-402d-877d-3814f1ed719e	Suhendar Ferdiana	ferdianasuhendar@gmail.com	082120888222	$2a$10$13xWhv3eAyg5oyxuRfs93OehiLBmAzcXc26uKY5zzt8yXxMj1oMAa		\N	\N	Regular	Mr.	WIJAYA TOYOTA	2024-12-16 14:28:16.589106+07	\N	\N	Wijaya Toyota Padalarang	SMGR
52607aef-1d90-4421-bac9-a9091a1eeb87	Sunarta Ruhiat	sunartaruhiat.wijayatoyota@gmail.com	085321660123	$2a$10$f9hBA708hHKDUtKJISH52.FPgvyIPjOeyqOrCWFxKFJJH599AsEze		\N	\N	Regular	Mr.	WIJAYA TOYOTA	2024-12-16 14:28:16.653807+07	\N	\N	Wijaya Toyota Subang	SMGR
f31e2ea1-0ef7-41b5-b7af-f2940ca41d04	Stephen Halim	stephenhalim@hotmail.com	08119300917	$2a$10$9v9Z6s7N6CMEvGrhG0RCyuP5GyITuOYk8n2n01AsLcVTwpVVRKeVO		\N	\N	VIP	Mr.	WIRA MEGAH	2024-12-16 14:28:16.718383+07	\N	\N		President Director
7a1d1a72-73a5-4e29-94b9-d5cefbf330dd	Feilina Tanzil	feilina.tanzil@gmail.com	0811510027	$2a$10$C1TCnQqjgMtHhkSLbEKVZeTpikK1M20BJ2cfltuliGdxY2.ys9F3y		\N	\N	VIP	Ms.	WIRA MEGAH	2024-12-16 14:28:16.783233+07	\N	\N		Director
5f76019f-90c7-422d-9c38-2c1a7dcb7ac6	Hasbullah	hasbullah.ir@gmail.com	0811500323	$2a$10$HT8bxDf3a5Bz.8Z8euEmiO/fsKrhU5em6S2VTt/RkERtE1WPl1PH.		\N	\N	Regular	Mr.	WIRA MEGAH	2024-12-16 14:28:16.84837+07	\N	\N		Service Operation Manager
6cacea50-7977-4bb5-bcb6-28e27310c0af	Haris Chandra	chandrawiratoyota@gmail.com	081348727888	$2a$10$g./9DCoACAFdAoRcC9VyXupU2fJTQsjw.MfWxmMGBAV71hyTgJJIe		\N	\N	Regular	Mr.	WIRA MEGAH	2024-12-16 14:28:16.914209+07	\N	\N	Wira Megah Palangkaraya	BM
194266e0-5625-4038-97e8-3d4fbe2c3129	Stephanus Tjuatjadinata	stefanus2423@gmail.com	08125113888	$2a$10$DQwd/Bgk9PmfSXelMpKI5eNCa9hjmVQ62eojhdyK7rZq1CwYahmxW		\N	\N	Regular	Mr.	WIRA MEGAH	2024-12-16 14:28:16.979977+07	\N	\N	Wira Megah Banjarmasin	BM
5ea322c5-abaf-44e0-9641-377d461dfd85	Hansye Eduard Pantow	hansyepantow@gmail.com	0811520011	$2a$10$h9La6hQ2icsbTxFLCcHC0uDvTQkDLoZN5q75TT6Mqj2DRTFGojTVK		\N	\N	Regular	Mr.	WIRA MEGAH	2024-12-16 14:28:17.045658+07	\N	\N	Wira Megah Banjarbaru	BM
4800b483-9746-41f4-bf0a-3b407a196995	Jumadi Seman	jumadi.flash@gmail.com	085781780111	$2a$10$SpNcBf5Joj/6dYSaex/S2eIISAF5SCBNNbNYVqXEesFXyUO0koMcG		\N	\N	Regular	Mr.	WIRA MEGAH	2024-12-16 14:28:17.110653+07	\N	\N	Wira Megah Palangkaraya	SMGR
71fffd74-2a8d-4d92-91da-c20ee5ef15da	Hendri Setiawan	hendrisetiawan706@gmail.com	08115195100	$2a$10$M/W0LZLoej9.YZBkz4KkOeVTrAmbnPaVxiuJ0A.KbdHjdc2tFqZpe		\N	\N	Regular	Mr.	WIRA MEGAH	2024-12-16 14:28:17.175143+07	\N	\N	Wira Megah Banjarmasin	SMGR
2bfb74d3-f14f-4e8e-86f1-98b25ccabe00	Muhsinin	muhsinin.tyt@gmail.com	08115000878	$2a$10$fTF9Xxw/UcMRap46qSEqhOOhL869jZ/78Bwfyc0H177EITcyYDqXO		\N	\N	Regular	Mr.	WIRA MEGAH	2024-12-16 14:28:17.239931+07	\N	\N	Wira Megah Banjarbaru	SMGR
72e08af3-5193-4c92-b9f8-37bd52fc8b9a	M. Sugiannor	sugi.wmpbjm@gmail.com	085101769485	$2a$10$yQ/BsWjyxMXAcpo6xi8sL.jhxffbfe3zovKu5zBFxrd70xRl.5oxq		\N	\N	Regular	Mr.	WIRA MEGAH	2024-12-16 14:28:17.304996+07	\N	\N	Wira Megah Banjarmasin	SMBP
6a3245a0-53af-4ee6-a5af-673ed5cac677	Lutfi Ardiansyah	lutfiadmin@gmail.com	08111133	$2a$10$9.X82SD5I0CkEW.Tof7Leu2EqVU7vTEiFuIuizhhtmbkzFJ7uwfk6	\N	Jakarta Tyt	\N	SUPERADMIN	Mr. 	\N	2024-12-16 14:59:02.570695+07	\N	\N	\N	SUPERADMIN
dfa982ff-2900-4898-b4e6-64d0783a6fa4	Christoper Pangestu	080000000001@tdc.com	080000000001	$2a$10$HvV3tqyFJ/PTBDIKO0R0GuIEE.fyJl55ajknCa.Ah.4Wg7Z35KNri		\N	\N	VIP	Mr.	AAB	2024-12-16 14:27:16.036984+07	\N	\N		President Director
6a109d80-06dc-4a75-a84a-ceadc55b30bd	Wisnu Kusumawardhana	080000000002@tdc.com	080000000002	$2a$10$cvFEp//J3l3knFekabAol.QGHQe3QTFMjGLhAH5FaReqfNAEjMvyO		\N	\N	VIP	Mr.	AAB	2024-12-16 14:27:16.104994+07	\N	\N		Retail Business & Digital Director
968df4f2-ecf3-4793-ad19-975897c831e9	Hendry Christian Wong 	CwYX8Klf5VUGsC0@g.toyotadealerconvention.com	189455	$2a$10$TT5bpFbljptPGzS.AtWaj.tM7eSSpS5IoY6BiSBrHiFdpKqcvVz0K		\N	\N	VIP	Mr.	ACC	2024-12-16 14:27:16.170561+07	\N	\N		Chief Executive Officer
1adf87c1-614e-4f31-81aa-de09cd45ae0a	Tan Chian Hok	080000000004@tdc.com	080000000004	$2a$10$71sWmiOVyg4eXjpoInN3T.5TuXOmR7wGscb6asxMZNmZyRc9GnCfa		\N	\N	VIP	Mr.	ACC	2024-12-16 14:27:16.237252+07	\N	\N		Chief Marketing & Sales Officer
ae3d3378-3060-47df-8c13-0c4efd5ff9c2	M. Ilham Pandjaitan	ilhampandjaitan@gmail.com	0811101956	$2a$10$cXLXJoqlQV8n1cXzyvJmLelyjvbDNZKryd/bG2BlsmkAA4TDGb2PW		\N	\N	VIP	Mr.	AGUNG TOYOTA	2024-12-16 14:27:16.300556+07	\N	\N		CEO
b2ecf9c2-c91d-434f-8a43-397a91ff2a87	Himawan Wahyu W	w.himawan@yahoo.com	08127419009	$2a$10$7p52StDYkzzDWTllj9dKEeTj0sQsbngAB3kemq4hYaFNzPJmsVcKO		\N	\N	VIP	Mr.	AGUNG TOYOTA	2024-12-16 14:27:16.365187+07	\N	\N		COO
a3c21063-fb78-456d-98d4-0f8bd56174d7	Moshe Darron P.	moshe.panjaitan@agungtoyota.co.id	08119522572	$2a$10$ZmO36lY/LzZc6dR5tZlidOFWB4KGbBXXR.lmbGnOx9Qdw0JNVA4Ci		\N	\N	VIP	Mr.	AGUNG TOYOTA	2024-12-16 14:27:16.428882+07	\N	\N		Vice COO
e69df463-1667-4e47-a293-67ce2cd1e182	Nurjaya Andy	kwFCTToohy72pRR@g.toyotadealerconvention.com	589512	$2a$10$TzNnP4AR5fik1SyR2.9MTeVeeaqE21IfkJZ05Q2igxvbdo6mRa3Hu		\N	\N	VIP	Mr.	AGUNG TOYOTA	2024-12-16 14:27:16.49334+07	\N	\N		CAO
ead13f0f-5966-417b-a21d-1ac7bf8ba3f0	Daning Nursilasari	daningn_santoso@yahoo.com	0817219080	$2a$10$n23nvbM0OQAN4dZ8i.Vyb.JJTUCG401ty1Eg2gIbEar7fwmHy1ACW		\N	\N	Regular	Ms.	AGUNG TOYOTA	2024-12-16 14:27:16.557227+07	\N	\N		Marketing GM
63aef951-07e7-491b-88f3-f7b31bc16e1b	Mahmud Fauzi	mahmud.fauzi@yahoo.co.id	08127551788	$2a$10$qpdOKC6yd3fqyujOJKmbNe9ycE6pzxpxx9gzEL3sXkXwA2FHIejO6		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:16.621586+07	\N	\N		Operation Manager
a767a765-f13d-4afe-a4bc-fb9ad760c22c	Yunus Arif Prabowo	yaptoyota@gmail.com	0811748055	$2a$10$Z.1CzNH/Rb2SnBof/..j6.oQuHfjXwRL5cfuJNZIKOrygA/5iiiHS		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:16.685673+07	\N	\N		Operation Manager
509ae0c8-35c8-44e1-9355-856ec5727cc5	Galuh Kusumastuties	kusumastutie.galuh@gmail.com	08128428971	$2a$10$oBjiBXll6iqJcz.RwfvsIuzZ7xXWhnsOpjCCtGA7WTxvPjBI.FJy6		\N	\N	Regular	Ms.	AGUNG TOYOTA	2024-12-16 14:27:16.749031+07	\N	\N		Human Capital DH
de10cf3a-b5ff-40b1-a9fc-f16b671c4ae1	Danar Hasmoro	danarhasmoro@gmail.com	082260344434	$2a$10$DCYINJqHia4CT.nwHj9BQeJcQy35.Sn1VoBdSOTTJ1XQH301qNtnm		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:16.813192+07	\N	\N		Sales Manager
7548ed6b-849c-4f16-8342-872ad9b054cf	Suyatno	papafarell@gmail.com	081366767731	$2a$10$ZgCMm68Rgj1PLby5Xl2R7OtghStS4enNUQLO4Y.Lq4oaUEo4VKuO.		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:16.877588+07	\N	\N		After Sales Service Manager
ee866273-3bc6-4ffd-a410-886405b2deec	Yenni Rotua Aruan	yenni.aruan@gmail.com	08996020390	$2a$10$oXZf3MViFXzbv7je7U3Waexd8qpHTMQQhk116ceAz3UbqlVq85qia		\N	\N	Regular	Ms.	AGUNG TOYOTA	2024-12-16 14:27:16.942612+07	\N	\N		Customer Loyalty & Operation Excellence Manager
784e160f-4463-4596-8440-5c7d81beedcc	Ranggih Wukiranuttama		087785358167	$2a$10$4dy4/ZXyx./K5.U8ZSve0uvpUiFfk9E0DFJ3IyUIsQ8fWlkQ5wX1O		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:17.010206+07	\N	\N		Human Resources Manager
d350de74-0d3a-4529-8c5c-bb1894a59bdd	Ketut M.	YWaXhV1NGJhTC9b@g.toyotadealerconvention.com	129079	$2a$10$q8XULU51Mh1i2KnaeBb8..ijX/7mZ1AmzX386awpPpPXNTNQajgpC		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:17.079627+07	\N	\N		Used Car DpH
c49fdd03-e032-432e-b61d-c6c0b5fe87fc	Andrei Gramico Hamonangan	andrewgromico@yahoo.com	08115447810	$2a$10$V9kSabxOihO9yTpvmKapVOa1PXoCBSTHGFdC1P1jYpk9kiFIIReiO		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:17.148096+07	\N	\N	Agung Toyota Denpasar	BM
d9ff9a60-9a9f-44f5-826f-40b3cd9a2bec	Gullit Ngantung	gullit_toyota@yahoo.co.id	081270288000	$2a$10$9U7t6PYK/uKHPRzJ7YXUhejxczXBxe4WWXzdyMzm7pFWBEkavjaSC		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:17.216595+07	\N	\N	Agung Toyota Kuta	BM
1cc82999-fbb3-4a2b-a181-66b3882a1023	Suryadana Manuaba, Ib Gede	surya.toyota@gmail.com	081338650123	$2a$10$aLmTp0/S66Qd2chyopwpLe6hNLxGgJ8Em25LlooOhNbGGJ8dbS6O2		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:17.284609+07	\N	\N	Agung Toyota Singaraja	BM
db6c3515-acec-4d97-869b-1ad39a48f75b	Syamsul Arifin	syamsularifin197604@gmail.com	081230101010	$2a$10$wP95pIDJvcaCPDE8ZRChDuS/8Vs2Zb.14qSXRspTwmg7cW7KJNLci		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:17.349364+07	\N	\N	Agung Toyota Gianyar	BM
f4995a2a-f907-439d-89be-8c001ee28c16	Panca Utama, I Nyoman	panca_toyota@yahoo.com	08113803878	$2a$10$Nrs.1hPEkmGzXgIw/nz6t.UOJFRlfddcwUc3jhpJqjMOZgv4PJUYC		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:17.413674+07	\N	\N	Agung Toyota Tabanan	BM
2973f97a-8573-4946-beee-9a8e61c0c8ca	Neill Nixon Manalu	nixonmanalu.toyota@gmail.com	08117681251	$2a$10$f.7si2XMyPUgZYqFzonZa.gWVSgtNAa4fIMYhIbskYke6YdaMyAMm		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:17.476727+07	\N	\N	Agung Toyota Pekanbaru I (Sutomo)	BM
1fc11b52-21f0-41ca-9a4b-3735103e63c4	Vera Farnila	verafarnila@gmail.com	08127546353	$2a$10$PrQXFHaDlTyGCskKMLe7duy6AZg920oMguwAo6ea23tT2RN5KZZM.		\N	\N	Regular	Ms.	AGUNG TOYOTA	2024-12-16 14:27:17.540183+07	\N	\N	Agung Toyota Pekanbaru II (Soekarno Hatta)	BM
f31c8af6-dc70-4331-bd09-848898b4503e	Nelyta Hasrimar	nellyta_agung@yahoo.com	0811757911	$2a$10$xdffF/OQRpu7Hyly93BD/ezpHWEzMUcTm2CrMOoZkro/sp8YsvnPe		\N	\N	Regular	Ms.	AGUNG TOYOTA	2024-12-16 14:27:17.603864+07	\N	\N	Agung Toyota Pekanbaru III (S.M. Amin)	BM
725e9ac0-d076-4636-924e-2dee878e3ce5	Budi Wahyuni	budiwahyuni08@yahoo.com	081365647195	$2a$10$MVXOXfmPQ6ZUbSznkRElwuVne71TOb/2x02CPkQteyb7eX6ywbot2		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:17.666826+07	\N	\N	Agung Toyota Pekanbaru IV (Harapan Raya)	BM
15ca25b9-18be-448c-9d58-c259d417f66b	Budi Gunawan	gunawan.boedi@yahoo.com	08117697898	$2a$10$EgDD8mPbatOUBNcd9MA9c.vQs32kuM47UoOwkqkmQbNMDWTskGEBu		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:17.729507+07	\N	\N	Agung Toyota Duri	BM
8e8367b6-542e-47be-906b-487a61a47e9f	Hendy Bestari	hendy.bestari71@gmail.com	0811661524	$2a$10$/a3QblPAaL2wZV40uz7S.eWtFSfmAD2ky273S3o7vs.h19HtOmnUa		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:17.793167+07	\N	\N	Agung Toyota Pangkalan Kerinci	BM
70201b81-41ee-438a-a62c-4fa641bcf833	Andara Yuda, I Gede	andarayuda@yahoo.com	081999886777	$2a$10$5sQ66ybRrpdpg3KUGeDwNO.2z1rEXQADA767Nw1BfdcnQJDhtjRsK		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:17.856962+07	\N	\N	Agung Toyota Bagan Batu	BM
d9d15595-d16e-434e-b680-e8d3d7e914d0	Oka Widiastuti	oxa_luvomo@yahoo.com	081376928125	$2a$10$.fRTAIkYwHOibCbcfM9Jle3g6oDSfbKP4XMXO8GrTlopJyCiPS/e2		\N	\N	Regular	Ms.	AGUNG TOYOTA	2024-12-16 14:27:17.920949+07	\N	\N	Agung Toyota Ujung Batu	BM
06c25a27-0b5a-4d77-94c2-eb67b43b1129	Yassir Suhari Abbas Nasution	yassirsuhariabbas@gmail.com	081378831788	$2a$10$BwZ1jqdAv2f0506tYJMK4.e5Uq4L55gY58UmJKynjbUgeIk5QouV.		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:17.984818+07	\N	\N	Agung Toyota Teluk Kuantan	BM
2a03a5a0-7503-4159-9242-7516b4589a39	Butet Nurman	uthe_818@yahoo.com	085271281271	$2a$10$aVvDA2qtMdpVkJymkb4AuOazMOaKt7wcPqTSHqxeAgozcBcW/.OVi		\N	\N	Regular	Ms.	AGUNG TOYOTA	2024-12-16 14:27:18.048318+07	\N	\N	Agung Toyota Dumai	BM
c71a5864-27a2-4ee1-bcf4-5b30b65d892b	Trio Desmadyaono	triodesma70@gmail.com	0817454088	$2a$10$7KRblkcn.eEg3QHIi0qMKeM0ub2pe6BWPNYHFDh888dbnsvS9nFs.		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:18.112571+07	\N	\N	Agung Toyota Jambi	BM
0d422271-c07a-49fc-99ad-f9e92b0dfeb3	Ihsan Hafirudin		08129599284	$2a$10$rgrHQNa3BCFu4khbiS3kaejKwE6hjOXYztKBp1pzTE2VWqWYivA2G		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:18.175926+07	\N	\N	Agung Toyota Jambi II (Pal-10)	BM
a3c1526f-4a66-45af-a397-e34a1c33692d	Rahmat Putra	rahmat_aam@yahoo.com	082172382997	$2a$10$G9l1XM3HmODLPuvT7GWlW.bAwuFBg04o7uMT4vyqs0FhBN//19iWi		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:18.239698+07	\N	\N	Agung Toyota Muara Bungo	BM
173ce835-597f-4b5e-96e9-f54a5cfa44a4	Jeremia Sundayono Sitompul	white.estilo@yahoo.com	081275763033	$2a$10$DVTglBeDtX.tyNWhjnbkSuoVRceah6047LxhF3QO0pZWT6ZL52xjC		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:18.303718+07	\N	\N	Agung Toyota Tanjung Pinang	BM
6cc01705-ad6b-4b0f-98d8-8b4e84872263	Muhammad Dhany Akbar	dann_wsh@yahoo.co.id	0811740217	$2a$10$pqusZAvdGkssMY1OGc4g8u0DYBHoxd38pgQRxm4skrGJbZEySENQO		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:18.36776+07	\N	\N	Agung Toyota Batam	BM
93146b59-4afa-4e9c-97bc-b100eff59f04	Aulia Muhammad	aul.aax@gmail.com	08127023477	$2a$10$QtasoOZ20AxmdFMWigU4.OLMc2PdS943rZfKtFDFkY9i2G4m35xx.		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:18.431287+07	\N	\N	Agung Toyota Batam Center	BM
8ae5e75d-6c93-4bc7-9ca8-c35220a9d703	Sudung Lumban Gaol	slg_pku@yahoo.co.id	08127551112	$2a$10$s5FpvTbs/PBVVIss1Z5UhutiKzO2yCqNaYv2DVHL/3M9M6MVjdY9a		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:18.494808+07	\N	\N	Agung Toyota Sekupang	BM
b451eccc-20f0-4164-ac53-7cb7f0cd8b31	Meriani	qjU83BXdZDZqVNc@g.toyotadealerconvention.com	674848	$2a$10$GTxZ6zMM821lbCuP7AyT6uSfA.y.SYMKFHO0cUU/lfcHVSDXbxzki		\N	\N	Regular	Ms.	AGUNG TOYOTA	2024-12-16 14:27:18.558326+07	\N	\N	Agung Toyota Bengkulu	BM
109e7c5c-7bab-4b09-b67d-8d551f08773d	Winarno	winarnotoyota13@gmail.com	08127660049	$2a$10$lBu4AS/wbtdJufkbfnydu.bXebiuXXOdcIJlYeNnwDVI3H8dc6nVe		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:18.622291+07	\N	\N	Agung Toyota Denpasar	SMGR
f87733dd-ba78-4fe1-b022-b308ce58edac	Antara, Dewa Nyoman	purwaantara07@gmail.com	08123885547	$2a$10$3uV2Xdo7G54rmiRc4mEGg.nf2REjJDCOLaScrcZ9aVELI27Ii2eMy		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:18.686631+07	\N	\N	Agung Toyota Kuta	SMGR
3c72c72f-d607-4829-a945-d447af532499	Tena, I Wayan	anthena72@gmail.com	081558025552	$2a$10$XQTZ1m0jmy7nCy8K0Opa.uZpFXmBzr1S3IpWxl.l7GlTDUBVTunoq		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:18.750809+07	\N	\N	Agung Toyota Singaraja	SMGR
7170cd05-f7c0-4a06-bdb9-5327f525dc95	Budayasa, I Wayan	wyn.penol@yahoo.com	081337615499	$2a$10$90aDKzSeniiuq226pfZpUeLOQcAUMY6sXvkQAWEQQDo2ZJyANa9nm		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:18.81549+07	\N	\N	Agung Toyota Gianyar	SMGR
cf5cc312-85b1-419b-a0e3-199b8ba46004	Leo Doniartha, I Made	doni33artha@yahoo.co.id	081353334003	$2a$10$JQWhzS9UYO2g/T05tTvRpuG6Qb42A6mVWhi2lnGNaDWHmR6627MAe		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:18.884459+07	\N	\N	Agung Toyota Tabanan	SMGR
241e7308-b364-472d-9fb3-9e05eb754377	Eka Irwandi	irwandi_eka@yahoo.co.id	08127581435	$2a$10$cmXc1vmoLpIYv1.wX5h/s.ouwHBDC5VTH3QvYRHcEs8yeeFEYGFU.		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:18.963827+07	\N	\N	Agung Toyota Pekanbaru I (Sutomo)	SMGR
164088cf-aa20-44ee-8f2b-67b8a3b7a9b0	Tri Heriyanto	 tri.heriyanto2020@gmail.com	082171218788	$2a$10$2S0X5GCiGEHGneyMB3JdD.oIEX/EJzdg4XJV6TNgg0uFCF2GLSXKe		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:19.030096+07	\N	\N	Agung Toyota Pekanbaru III (S.M. Amin)	SMGR
7c925932-0efb-4953-8224-76f2b5b3915b	Yanto Suardi	 yantosuardi@gmail.com	081268278010	$2a$10$2ycu7GUcBbCcsV9CiFFPQ.GAF5YPitXxfmMlp6Jzzk6LwJOuty4mC		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:19.095674+07	\N	\N	Agung Toyota Pekanbaru IV (Harapan Raya)	SMGR
97a35f34-c5b2-4523-9a1f-cdbb1466110b	Erman	e.dani0202@gmail.com	081365739902	$2a$10$KeDCqgWL6GRzgETcQQZZNuajaG57HB90xVXISgofkqgvO.TnXrjBG		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:19.163143+07	\N	\N	Agung Toyota Duri	SMGR
b7265a47-c9e6-429d-b7f7-41ba1eb277cc	Agus Sukoco	sukocotoyota13@gmail.com	08126844822	$2a$10$xtX4NjnF8ie2N2sK2EfNGe.8u5.mVnJTSnUXZ.xWED/nHmmvCYE.S		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:19.231922+07	\N	\N	Agung Toyota Pangkalan Kerinci	SMGR
806add8c-2ba3-4efa-a33a-81b7efefcfef	Elfindra Edyson	 elfindra.edyson@gmail.com	081365705655	$2a$10$VFqyhaA4KZdvAiHtsJSjw.pF7AB8dIVTROiXUkVDGPKi5oeCgC11i		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:19.296084+07	\N	\N	Agung Toyota Bagan Batu	SMGR
2fd5b5af-962d-46c1-a66c-6d9be7450593	Fuad Dianto	 fuaddianto@gmail.com	081268024376	$2a$10$Qbhs5Aj4H4B1723k3iykmuU/bXxJtOb3944Ol1zngGFoaYMQ4prCK		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:19.360473+07	\N	\N	Agung Toyota Ujung Batu	SMGR
44fd637a-115f-4279-99c9-aaf1ba25251a	Hendra Simamora	heztik.2001@gmail.com	08127403942	$2a$10$H4RsFZ.oWHFS9tV2bX3MKOX33IIJ7Wf7EdyPfCP8WfBeR.RTqWzrG		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:19.47736+07	\N	\N	Agung Toyota Teluk Kuantan	SMGR
e40487a0-2d23-4d83-839d-5efa14cd9c6b	Nixxon Parasian Siregar	nixon.p2013@yahoo.com	08126811648	$2a$10$Mwrn1N3WFBtjGJNi6mZYcOUZx98ycQHuG5TYOwN84meDMuMkjnYwy		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:19.562811+07	\N	\N	Agung Toyota Dumai	SMGR
5c9455d1-a39b-4d81-a6d1-9f4cc38e0c64	Sutikna	stn_aamjbi@yahoo.co.id	08117411161	$2a$10$eaTe1IG22MsE.BcSpahBt.EqqvTrpZRWFK8flibFezsZeoKKhYuH6		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:19.632548+07	\N	\N	Agung Toyota Jambi	SMGR
23591ee6-d222-4d36-a1f8-f0ef32a165c1	Freddy Yunand Situmorang	yunandfrd@yahoo.co.id	081365373781	$2a$10$4seHbYK1hvIajuaoyatxHe5aGqs8Bx190uQC.bvekXgVrTwRo8AaG		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:19.699359+07	\N	\N	Agung Toyota Jambi II (Pal-10)	SMGR
0e14e03b-a38a-4713-8810-ec8f70f71ad6	Hendra Efendi	hendraefendi9@gmail.com	081365673702	$2a$10$EH70wiFZNqJleijI8KxCHuaOW0pJmkGb78xdJj0Dit3jutXw7Hbka		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:19.763444+07	\N	\N	Agung Toyota Muara Bungo	SMGR
58a687cb-291f-48a2-837c-3ba81d9f29ab	Herwantono	tonoherwan@gmail.com	085268112585	$2a$10$hE2pmyqOOLqrWJhFfODcpeGSHR6Jd6QPxb7JYtFbyBnWQdcc.DTfG		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:19.827781+07	\N	\N	Agung Toyota Bengkulu	SMGR
8a936abf-c07d-49ec-9729-fa13615414b6	Tabrizon	tabrizondj@yahoo.com	081266030201	$2a$10$ttPlZU6JhZ15ymioBB5yAOiBAnoVvDVe66t3jaspLGlekNTWsXWJu		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:19.892926+07	\N	\N	Agung Toyota Tanjung Pinang	SMGR
32049116-b4d3-4ccf-9cae-f34a30a86cb3	Denny Fadhel Akbar	dennyfadhelbp@gmail.com	081298276831	$2a$10$/e6V0LjtX4.EVv0jnuJ3sOhGacmxMBsl2a8oJ8JYj7SCXBP5zFwY6		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:19.957592+07	\N	\N	Agung Toyota Batam	SMGR
31c49818-693e-4a80-be8b-60c5a2b75880	Erwin	erwin.btca@gmail.com	081378019910	$2a$10$uTSSk4ApfySQkkxl7dJ6zO5JQBVrsyluMIswruximBMfDH0udv/A6		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:20.077751+07	\N	\N	Agung Toyota Batam Center	SMGR
65940c2f-8bcd-4d04-a52c-40d0a907d8c8	Dasep	dasep.aambtm@yahoo.com	081261019990	$2a$10$oDxq72ua.0yeIB0QRRmpg.b4eKD/LnVvnx/5qFVSM6mTp7003Ee6S		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:20.148197+07	\N	\N	Agung Toyota Sekupang	SMGR
0aaa2d79-5840-4934-b59c-93902d656b0e	Andika, I Nengah	andicka.nengah@gmail.com	081805411412	$2a$10$ammgrGhV7CQOCica3d0dmu8rM6cowuEy0pL7Pu/IqsZpNBT5ri1yO		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:20.213578+07	\N	\N	Agung Toyota Tabanan BP	SMBP
6d02f8f5-9837-4941-b2f5-a0d331efa0b3	Syamsuardi	syam_aam@yahoo.com	081233984893	$2a$10$FjrIFhBpUpsc5akOFZJtv.U3wlvHLprWc7QyLeFZ/SlMPWslb2uty		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:20.27824+07	\N	\N	Agung Toyota Pekanbaru III (S.M. Amin)	SMBP
a9509ddc-4572-4190-90e3-73338048b4a8	Katmo	katmo.atbtm@gmail.com	0811700449	$2a$10$2hdK/7Va42j0Wue.UZgfOeZs9I9ca6zMvfozXzaZ2YUMW.6SHKgEG		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:20.342458+07	\N	\N	Agung Toyota Jambi II (Pal-10)	SMBP
af1449dc-a7b4-42bd-a7c2-8c3d7dd27bf6	Amsar Rusdi Nasution	amsar_aambkl@yahoo.com	0811739487	$2a$10$p4uIIcQFOCZAKNI4g9CCsOEDSrlWFLQxzvVs.UJIw55CAJunSVOqe		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:20.432581+07	\N	\N	Agung Toyota Bengkulu BP	SMBP
a6456370-611e-4220-83c8-ebc998ad4b85	Denny Yossanda		081382756345	$2a$10$I0M57if6DgPrHnHFOgwFL.EUEM/bI3xaiJgStW5V67bfSElFEUTte		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:20.515178+07	\N	\N	Agung Toyota Batam Center	SMBP
92c84c9c-897c-4265-9ecb-3edd88b80907	Rosali Sinarta		087861931873	$2a$10$EhgUcA3am4gDM9aa0o/2cO115n/Os/T07lnRWRRjaLViFSM8E0AbK		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:20.580061+07	\N	\N		Automotive Business Support OM
3ab28a35-38a6-4ee2-a834-04957ebc9fc7	Moch Taufiq	mtaufiq414@gmail.com	0818828240	$2a$10$FPAB0V1fLTdq7Ans3ldpvO2Elb4N9uS/GETpNCjVYDmsgq4qsmtZC		\N	\N	Regular	Mr.	AGUNG TOYOTA	2024-12-16 14:27:20.644691+07	\N	\N		Second Channel Workshop DpH
4c63340e-54d2-4223-81df-7be7e4745441	Dennis P.	ChZDuMUMJdisj0I@g.toyotadealerconvention.com	993587	$2a$10$FPn8DHI/YG4N0tVByLPYH.HPehisTgZ0dBr8YF8/LZAYMoFl0dF9O		\N	\N	VIP	Mr.	AGUNG TOYOTA	2024-12-16 14:27:20.709712+07	\N	\N		Commisioner
d3381780-7904-4df6-af50-b979e9e26a62	H.M. Bukti Panjaitan	iin.husni@gmail.com	081519000920	$2a$10$ZRSe01uKAvdHd58ey/G5luPi6mw5nLnjCa6kUJSmm2m64d6rhk6Fy		\N	\N	VIP	Mr.	AGUNG TOYOTA	2024-12-16 14:27:20.774582+07	\N	\N		Chairman
5d950bcf-edf4-4df6-88b1-277640482e05	Djony Bunarto Tjondro	vTMu6PZuaRgk40L@g.toyotadealerconvention.com	474520	$2a$10$ejGt0b2LXJuab3aZgfpeFuxIqdnHR6maI3sRBBIIV2wTGnWQ82TZK		\N	\N	VIP	Mr.	AI	2024-12-16 14:27:20.843373+07	\N	\N		President Director
22f0f38e-2b29-4c9b-af22-de6a4a00d521	Gita Tiffani Boer	080000000005@tdc.com	080000000005	$2a$10$SVe/Bkh3u3DfWr3EKYxep.6zV1KEiCJLHb3tPwxRXpkZj73K/ifz.		\N	\N	VIP	Ms.	AI	2024-12-16 14:27:20.939209+07	\N	\N		Director
9c02444b-f1db-4247-b777-4dd649a8a17d	Akmar Affandi D	Vg7bzeuXDuIfzX4@g.toyotadealerconvention.com	916244	$2a$10$07vGYabw.3suE/v31gv5a.XZJhFozR11eFEOqzPveCq3MZFqR3Mm6		\N	\N	VIP	Mr.	AKASTRA	2024-12-16 14:27:21.003409+07	\N	\N		Director
cb06dd67-73a3-4df2-b482-c9b55c5bf8eb	Avid Ramadhan	avidramdhan3@gmail.com	085288190188	$2a$10$hcixoaCveNQSOfvGMw5.m.wn26V9cb.vbj.Yyce6kMonb.18NUuU.		\N	\N	Regular	Mr.	AKASTRA	2024-12-16 14:27:21.067623+07	\N	\N	Akastra Motor	SMBP
51ff7b4b-465c-4248-b90f-ac61f1656a2c	Miko Prasetyo	prasetyomiko12@gmail.com	087736955906	$2a$10$UJYZSgYG8dge0vDpK5sRtuSq8Ct.dsg5Bm6mw2HK5p3YWBMk5Kz6C		\N	\N	Regular	Mr.	AKASTRA	2024-12-16 14:27:21.132858+07	\N	\N	Akastra Motor	SMGR
e805fa49-b4cb-4cf7-bb5c-4c393f53e36e	L.T. Susanto	kgsusanto@yahoo.com	0811561299	$2a$10$hFjARGC1uPS1JploVmr72O7xF5jR7pxVEGhyhMsww0rmeBPCfO53S		\N	\N	VIP	Mr.	ANZON TOYOTA	2024-12-16 14:27:21.197104+07	\N	\N		President Director
b3002858-c20e-4469-a2ea-0d6ad52e322b	Lisa Susanto	lsusanto2789@gmail.com	0818407634	$2a$10$PArlP4fX9oBWxqAvw38JKeRBQqsTDV7QjvPom22zlmOY83Fnf2k3u		\N	\N	VIP	Ms.	ANZON TOYOTA	2024-12-16 14:27:21.26123+07	\N	\N		Managing Director
377940ec-7135-403a-bea7-b3bb309d1d17	Herman Sutrisna	herman.sutrisna.18@gmail.com	08161405076	$2a$10$7pOEvXgDHLOEq/fcz3tKo.3AlJwbuTIMT7RQfR8PnemD2bU98gia2		\N	\N	VIP	Mr.	ANZON TOYOTA	2024-12-16 14:27:21.3259+07	\N	\N		Marketing Director
3ebbd1ca-7fe1-44e5-a88a-c27acaf936ca	Daniel Liong	9UUpfuDrUYf36Wm@g.toyotadealerconvention.com	602218	$2a$10$cSkuIZ78WpyDvuRR2atRWutn5/JFlULVaKbXYchjFRzvGRJrRUDlO		\N	\N	VIP	Mr.	ANZON TOYOTA	2024-12-16 14:27:21.390019+07	\N	\N		Deputy Managing Director
8984d249-5c86-4eea-9fd7-558f047f86de	Aswin Sutrisna	aswin.ls1910@gmail.com	081226487777	$2a$10$FTw4xtbmd/cXAm3jZsaq0.tGiW2u/xBf4.O/Omy8gqSXSri7htsUq		\N	\N	Regular	Mr.	ANZON TOYOTA	2024-12-16 14:27:21.454066+07	\N	\N		Marketing Deputy Director
43908081-f997-4ea1-abc7-0394db0212a9	Eric Christanto	erix78@gmail.com	08129004141	$2a$10$Ql0xwZnHRSZIcW0I8qiXO.FdkjUiaDUiHl3ghO7oIuvuFsp/K2Gqy		\N	\N	Regular	Mr.	ANZON TOYOTA	2024-12-16 14:27:21.518229+07	\N	\N		Operation Manager
d18c12e9-ee11-4436-ab06-a5f24bdec48b	Zulkifli	zulkifli.anzon@gmail.com	085750381892	$2a$10$vsBXKUmkJdZWPovodQ0GnusSgO2m34w4wXG0jDDOUK0BoACmarPV6		\N	\N	Regular	Mr.	ANZON TOYOTA	2024-12-16 14:27:21.582718+07	\N	\N		Learning Center Manager
1994547f-b0bf-4884-ba59-e55aca676869	Hanny Margaretha	68Fu6jE8iwc4xjz@g.toyotadealerconvention.com	213499	$2a$10$nTAM1kD8LwIJHlYalnf5Y.KqfpNtz.1jQT1AfenGfUVjfYlqfIufK		\N	\N	Regular	Ms.	ANZON TOYOTA	2024-12-16 14:27:21.647395+07	\N	\N		Service Operation Manager
757bfa8a-e454-47e9-aeb1-350c387bdd99	Hardian Djuniardi	hdj12982@gmail.com	08557842000	$2a$10$dCcYV6auc97b8K8XRCUT2uKuFxpFKSYixX82kWFe/WMPBFCK0dd06		\N	\N	Regular	Mr.	ANZON TOYOTA	2024-12-16 14:27:21.714284+07	\N	\N	Anzon Toyota Tambun	BM
1f373331-f2bc-4a21-b8b1-94a508b015f8	Fahmi Yusuf	fahmi40@gmail.com	08129449321	$2a$10$rkqGSvwh0Kl.550Txq7olOmickf7pwC0MIj2wjgkh9ViXpsbRrW1m		\N	\N	Regular	Mr.	ANZON TOYOTA	2024-12-16 14:27:21.781722+07	\N	\N	Anzon Toyota Sampit	BM
ec181f4d-9abd-4b69-bf38-37ed7523b9ac	Deny Saptariadi	deny.saptariadi@fastservice.com	081350158767	$2a$10$FqZL0Kv3A6g78hyUXE5tgePypwxk.B1BXH/lAZuSmgsQi2h0JsWsa		\N	\N	Regular	Mr.	ANZON TOYOTA	2024-12-16 14:27:21.845563+07	\N	\N	Anzon Toyota Singkawang	BM
4a7abbb4-a5c3-4548-b53f-8b27b0539668	Agung Tri Wibowo, Se	agungtriwibowo.anzon@gmail.com	081240203544	$2a$10$pEfJlJZT3W.eU04WynP1ROyVIz5te8wUJFbeoso3VJCYm/FjEXLp2		\N	\N	Regular	Mr.	ANZON TOYOTA	2024-12-16 14:27:21.910464+07	\N	\N	Anzon Toyota Sintang	BM
49fdcb17-3807-418f-86ca-435f7ab28709	Hengky Rubiantoro	Hengky.Rubi@gmail.com	087887815111	$2a$10$6GT1FYfL2PJ6RPD0/Ampp.bFhSgl8YnmQym/6He.BMn3yU0hvyRtm		\N	\N	Regular	Mr.	ANZON TOYOTA	2024-12-16 14:27:21.975116+07	\N	\N	Anzon Toyota Tambun	SMGR
bdac45fd-6dfa-432c-9736-e7aa286bf989	Ronny Marfira	ronny.marfira@gmail.com	081345922217	$2a$10$3SCQcvP3QRdftkG8a9auV.p2/fmxNDbKWDLG3Ev.m0N9TVAEjGDm.		\N	\N	Regular	Mr.	ANZON TOYOTA	2024-12-16 14:27:22.03965+07	\N	\N	Anzon Toyota Pontianak	SMGR
829a49cc-9885-4680-bbe9-38fed556235c	Sutiyansyah	sutiyansah.anzon@yahoo.co.id	081345694715	$2a$10$1mSPmsWrqWdvjHxEVl3odOev3CpghtuHKdmDXARxLMId0s4meiTiC		\N	\N	Regular	Mr.	ANZON TOYOTA	2024-12-16 14:27:22.10624+07	\N	\N	Anzon Toyota Singkawang	SMGR
7a22ab78-8be2-4d38-a25d-36c2f10cd50c	Muksin	muksin.akhy@yahoo.com	081257514295	$2a$10$TSEofNOARDT.5yyO0HAR.OL584QBFhKEgytHZWpFo.snky1KU5PCi		\N	\N	Regular	Mr.	ANZON TOYOTA	2024-12-16 14:27:22.171286+07	\N	\N	Anzon Toyota Sintang	SMGR
80b9a895-906b-4364-ab13-b294494b1aaa	Andi	admzzmvM7bVaVRt@g.toyotadealerconvention.com	525637	$2a$10$VSDWXOoHjpjUVKeGQclaWeawvqxSley/n7y7oxX.C0IXistqg6djy		\N	\N	Regular	Mr.	ANZON TOYOTA	2024-12-16 14:27:22.234866+07	\N	\N	Anzon Toyota Sampit	SMGR
8d2acd54-a8c3-4d29-8681-0dc3c8736026	Antoni	oMxVRJ354Xon6HX@g.toyotadealerconvention.com	192061	$2a$10$RXBm0WY0FekeeQF0icbEIOH0Zqb3yCHCMRFrvP50eK8d72RlBrIrC		\N	\N	Regular	Mr.	ANZON TOYOTA	2024-12-16 14:27:22.3051+07	\N	\N	Anzon Toyota Pontianak BP	SMBP
d52613d3-1a14-4d38-82b9-7671dcfa7faa	Lily Soebroto	lilysoebroto@yahoo.com	0818575757	$2a$10$YLWSnmNnn1Mgi4JNQ8KHV.N8Za6fUPbxA/rcARW3P2LcxRF/XGCuC		\N	\N	VIP	Ms.	ARINA MOTOR	2024-12-16 14:27:22.370951+07	\N	\N		Director
042adf7c-bb1d-486d-b666-2e7bbfcc7703	Steven P Gunarto	stevenpgunarto@gmail.com	081331313131	$2a$10$u7K1enzodzks81GABC3Gs.N6Z0SEb9P1O7dFyj7JDqwagIjU9Jlh6		\N	\N	Regular	Mr.	ARINA MOTOR	2024-12-16 14:27:22.434169+07	\N	\N	Arina Parama Jaya	BM
49304887-efb5-4e43-82dd-6a248e50b388	Anny M Sumampouw	anny.m.sumampouw@gmail.com	081322775757	$2a$10$DIzHojFwKQud5Q6LTSY09uGLJHir0YBZCsO2FzVD/DOkUfPNK.902		\N	\N	Regular	Ms.	ARINA MOTOR	2024-12-16 14:27:22.497975+07	\N	\N	Arina Parama Jaya	SMBP
02fa784b-7b3f-41b7-b7ef-93974e225d11	Erman	erman.arinatoyota@gmail.com	085393939196	$2a$10$yvm3OIk9SQzK70VuPuWIbOTVY7yJUuLioe.M5ABvwgIeQMtXnFGLO		\N	\N	Regular	Mr.	ARINA MOTOR	2024-12-16 14:27:22.568661+07	\N	\N	Arina Parama Jaya	SMGR
3364c381-68a0-4f4b-b0a5-56ab8afe517c	Aman Rasgiono	susanawati.tedjo@gmail.com	0811341337	$2a$10$CP4VmjVRwygfGB75wjUqK.8Uw4db0CHy5fwRGn/A4Ft/3B8D482PW		\N	\N	VIP	Mr.	ASRI MOTOR	2024-12-16 14:27:22.632636+07	\N	\N		President Director
24968a0b-1396-459e-824d-1f4bbeb66eb1	Segaryanto Tejo		08123023298	$2a$10$8bVTBTxEn2o/P6PB7ntXsObW3iIzTVnmT4LiasGrl8vvHJJXakdUm		\N	\N	VIP	Mr.	ASRI MOTOR	2024-12-16 14:27:22.696442+07	\N	\N		Director
4ba8c870-6a04-4164-9361-86ff5f5237ac	Nendra Sulaksana	nendra.sulaksana@asrimotor.com	082158586068	$2a$10$3n4JCQehTNS6aVAkj5LraO3vcYqiu.U.d4X7pSDWJ5Dw3xlC6iVJu		\N	\N	Regular	Mr.	ASRI MOTOR	2024-12-16 14:27:22.762732+07	\N	\N	Asri Motor	BM
108378c3-8215-4a73-bbec-1106d9f05274	Rudy Kristanto	tYopx6Vs8aPcSvx@g.toyotadealerconvention.com	654885	$2a$10$BMfKksxzHZnk./uEg4EDL.FL21l05rQu/FVLqq3nPhL.otDGGNpKS		\N	\N	Regular	Mr.	ASRI MOTOR	2024-12-16 14:27:22.82696+07	\N	\N	Asri Motor Taman	BM
487ebd67-1af9-4685-964a-22823c086bf9	R. Dwi Kuncoro	dwi.kuncoro@asrimotor.com	081230920928	$2a$10$gkcKk3CvVnLbkIR8NXGBU.8pEnoCIdo0Uhe3IVya97Z6G/1Rv4Gn6		\N	\N	Regular	Mr.	ASRI MOTOR	2024-12-16 14:27:22.891393+07	\N	\N	Asri Motor BP	SMBP
ef55877b-3752-466b-b43a-e6c530d920c1	Rizky Tovany		082232160799	$2a$10$62.EaHhh0/4kOIUugz.6v.p862uo.xGz3aL8mToYAEiY4xGdLtLKK		\N	\N	Regular	Mr.	ASRI MOTOR	2024-12-16 14:27:22.955816+07	\N	\N	Asri Motor	SMGR
e0067fbd-e5e7-48d1-b954-59a0799ebe5a	Edy Supriadi	edy.supriadi@asrimotor.com	0811378161	$2a$10$zWlBuqzqZrbdio9nXx3qg.Lme21OYpKGZE8Sphz0v3ov/a1WL7C.q		\N	\N	Regular	Mr.	ASRI MOTOR	2024-12-16 14:27:23.02067+07	\N	\N	Asri Motor Taman	SMGR
14b24d39-dcfa-4ca7-b903-bcab9c2cb5e0	Fernando Gunawan	ferry.guna1@astridogroup.com	081299996848	$2a$10$WrSqlFQH7Zvsy7sAu8Ah0e6T.ve9bGHLbtwJSD7V/mFIFuhUagCXO		\N	\N	VIP	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:23.085141+07	\N	\N		President Director
61401555-3714-44bb-8008-3d8fa91ecaf8	Tony H. Supatra	tony.supatra@astridogroup.com	08121055975	$2a$10$mlrZnh6fIKA432qtBDapu.QYw29gbPZ/P5SjTyNWNwYmpoQe5gg5G		\N	\N	VIP	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:23.167221+07	\N	\N		Marketing Director
f825ef51-0f2d-4a88-8d31-a8a706ff167f	Francis N. Ferrari	francis.nf@astridogroup.com	081287777779	$2a$10$ZuocqwEvT8KarDcnQ.FpG.fw1Nyys.S7bD.OnLD708TdPnxIg7veK		\N	\N	VIP	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:23.231521+07	\N	\N		Operational Director
3aa4fb77-f65a-4027-a022-41053264b528	Budi Antony	budi.antoni@astridogroup.com	0811941739	$2a$10$/5w1SKC8F/2fmXu/4800deyAzpm4/2/XLcz/a9LorKsVIGRnpuE3G		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:23.297044+07	\N	\N		Operation Manager
9301d4a5-fa55-4fb5-b69b-eff3f16297ea	Cynthia Fellicianne	cynthia@astridogroup.com	0818187706	$2a$10$eEyTTItULir9o.jAOpzCTu22bCTBwWtbgkHMhnSs4Nhbe0vWWVjXe		\N	\N	Regular	Ms.	ASTRIDO TOYOTA	2024-12-16 14:27:23.3639+07	\N	\N		HRD GM
7140b517-e121-4b5f-aaef-5573358af776	Jan Albetta G.	jan.albet@astridogroup.com	081585574286	$2a$10$aPZNEmd5esfQ6u9HxozBYee3GuUUTzo4psgMrzp2suSvZRQBQQa5m		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:23.42793+07	\N	\N		Service OM 
01e11393-209b-4566-86d0-ec66ed356aeb	Eko Susanto	eko.susanto@astridogroup.com	082113331175	$2a$10$7kAd033UTFuISVhAPBSmE.uqzJjrqXZTrNLHLukxEEBGF8WxAAVQy		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:23.493738+07	\N	\N		Kaizen DpH
ae9eecda-4b98-4b08-9842-b0ab2fb6b362	Priska Natalia	scgznVF9VNpK56C@g.toyotadealerconvention.com	685328	$2a$10$S06cXmISUOGV7FbBBapvcu1qJL1X6SIvVYLQtN51kVc6pxbFHXgdu		\N	\N	Regular	Ms.	ASTRIDO TOYOTA	2024-12-16 14:27:23.558033+07	\N	\N		Talent & Performance Management
afe0965d-f258-4970-a577-cc3a16c24d19	Jo Yudi	jo.yudi@astridogroup.com	0811833130	$2a$10$dZRfpjbRbkM9Vmpa2ykXROAofPigxBggV3DdBvISJtYQFtH7xC3du		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:23.622523+07	\N	\N	Astrido Toyota Tangerang	BM
f4c25f76-d482-4a60-8813-67a0f2e2fe27	Lukas	lukas@astridogroup.com	08159130057	$2a$10$WdXIr2YdMk103z/JKp/I9uGcUjWgkM33LkX5gsPYoVWyamMr8gQVu		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:23.687032+07	\N	\N	Astrido Toyota Karawaci	BM
274bd880-161e-4e0c-a314-84e46c252910	Steven Yulius	steven.yulius@astridogroup.com	081808992000	$2a$10$hMIkX3y4fUH8ZMxdDoHyFeQxyYu0ywtua4us/chPb5rxImmY9EymK		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:23.751393+07	\N	\N	Astrido Toyota Pondok Cabe	BM
c862b524-c1d5-480b-ba33-6809232d65c3	Andy Njoo	andy.njoo@astridogroup.com	08172342000	$2a$10$Kvqj5J/SBD1jK5plDxVik.HOfSVplermNOGCt2FlkqGXzXPinCZB.		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:23.815731+07	\N	\N	Astrido Toyota Bandengan	BM
457361a9-e878-4ac2-b69b-d73b5b8ce6a5	Handa Lestari	handa.lestari@astridogroup.com	081297972177	$2a$10$9lhlz2AxlE..Mvvhqv3ksO8M6xxNZQjBcma/Mgpiyrkudd2lx4km6		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:23.879954+07	\N	\N	Astrido Toyota Pondok Indah	BM
539617d6-731a-4a60-959c-95d9d60d5ff7	Wengianto Wenti H	lauwrencius@astridogroup.com	081310120445	$2a$10$USqq4fTxhKheioBP7YcpienpyJ3nk5KTaZVcV3TEhSUlmTPLA1ZTG		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:23.944197+07	\N	\N	Astrido Toyota Yos Sudarso	BM
8548064a-33f6-4893-bda4-0920763ca495	Indra Adi Wijaya	indra.aw@astridogroup.com	081806444306	$2a$10$AowXYIeRaldIqfEfgGf1cOgj0WnZ.6h99N3kMS1RKgYUsCXIu2M7S		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:24.008519+07	\N	\N	Astrido Toyota Klender	BM
7395f989-ef91-44f3-a861-e50a73ff51a4	Henda Lizar	henda.lizar@astridogroup.com	08161657450	$2a$10$Slite7gPsoYqaEfSUI4KGOy8nc0kRe8f/BaVedJmTtHRg.BxGzD1a		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:24.072732+07	\N	\N	Astrido Toyota Bitung	BM
a7e34d41-0aa6-4fb9-b2f3-bdb34b44c481	Septenarius	septenarius@astridogroup.com	081932543590	$2a$10$jG2X6tkk4JGo9.6DqbZC5uQjMl7/Q/x.NUp5dAt43iHxWP6LRT0CW		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:24.136892+07	\N	\N	Astrido Toyota Kelapa Gading II	BM
5df7797b-7955-43c4-8482-54ffd43ec769	Pujianto	pujianto@astridogroup.com	085319986669	$2a$10$REV816r8pBCw4.a.fzCj3uroLrEE3uFpGMAj85TQMTxPsAhr0tfqW		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:24.200905+07	\N	\N	Astrido Toyota Fatmawati	BM
c8186651-486f-42a1-9e63-695242262436	Ronny Irawan	ronny.irawan@astridogroup.com	08119529200	$2a$10$e0Guk70Ktc6Xq86fN.1zyODoEIImJ7ScSTDk8ITx8jsjYlulHHPpe		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:24.265301+07	\N	\N	Astrido Toyota Pondok Gede	BM
d7ce58a5-8def-4f39-8df6-fcae0cbcb53e	Iwi Wijaya	iwi.wijaya@astridogroup.com	08129595529	$2a$10$vvZMIr7ysC6WQlN8xtnGDu08ROTBR3rXXANNJtF9grZyeOKQSWlbq		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:24.330747+07	\N	\N	Astrido Toyota Batu Tulis	BM
2bf80e59-24a7-4a5b-9cbd-84ddaa07132a	Christina Young	christina.young@astridogroup.com	082110041898	$2a$10$i216vKUEfpvfe0UZHMaKW.5Hkp9aBsjcydrn2RJpmjyrNWcCz8BAy		\N	\N	Regular	Ms.	ASTRIDO TOYOTA	2024-12-16 14:27:24.395198+07	\N	\N	Astrido Toyota Harmoni	BM
ba870f64-9357-45cd-a5a9-4f55bb532805	Hendro	hendro@astridogroup.com	08159935555	$2a$10$oXrU6LyKXkl6E1ERofX9Bu4apk45zpncYeNBAzDqaufDP8.SojkG.		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:24.464577+07	\N	\N	Astrido Toyota Kebon Jeruk	BM
bfa0eac0-ac95-4667-acee-339163de519a	Hendra Herkata	hendra.herkata@astridogroup.com	081295364688	$2a$10$QJu/nWdbIOoC4vD8FmuQ3uo3q.tYLiM2HHgUGU2GGbW5s2d9ReiYe		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:24.53062+07	\N	\N	Astrido Toyota Cileungsi	BM
6977cfeb-39fb-4a86-a937-ac22a9d72038	Sugianto Djan	sugianto.djan@astridogroup.com	08161377898	$2a$10$wSrk2NqcHQrgZTFcxDAKIOrbLYnFjSOM4UikpVANoW9NBaZ7x.f36		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:24.594591+07	\N	\N	Astrido Toyota Bekasi	BM
1910eef0-de76-41bf-9c64-75fd99c03ab8	Chandra Sie	chandra.sie@astridogroup.com	081585579973	$2a$10$QJQ1PU9lSEAqcgU7DV56ZOdLBo.jJvNrwckNssDvk4fptSMoisFc6		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:24.658819+07	\N	\N	Astrido Toyota Kelapa Gading I	BM
add71fc5-501c-4e95-b880-04711a1d29de	Andhityawan, SE	andhityawan@astridogroup.com	0818887314	$2a$10$SOshi1BWZA5xCvYOKURZcurd/vBmxcn9h4.VGogJE1urcGCxURgJi		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:24.722805+07	\N	\N	Astrido Toyota Karawang Barat	BM
3be6bcfe-a4bd-4b26-b032-5b0ac5ae64aa	Sahrudin	sahrudin@astridogroup.com	081315890885	$2a$10$NdaxWTwg5lGbgy2THQ7om.8.UhhKWiYKbbAD0UtVxz3AiWt6G9rxy		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:24.786804+07	\N	\N	Astrido Toyota Klender	SMGR
27701d1e-f062-4bb6-9881-d9103502d38c	Noki Kusya Putra	noki@astridogroup.com	08111550309	$2a$10$ouXMGeY6EW48Pu9LpY3Co.JdWxw.3IIqjU2PpoGx5Zp4pgUWNEdNS		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:24.851043+07	\N	\N	Astrido Toyota Karawaci	SMGR
7b8ec399-7c01-4cc6-a89d-eba6f3671c4f	Tomy Tri Purwanto	tomi.purwanto@astridogroup.com	081808795987	$2a$10$oSAVKa2ODS8pQ1q/dPZNoOAhyjZUaqG8ggzxef1ul90WPgoM3CQye		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:24.915248+07	\N	\N	Astrido Toyota Bitung	SMGR
627d3b2f-9575-4850-bd5b-89f5670ac5a6	Karian Chandra	karian.chandra@astridogroup.com	081367420004	$2a$10$3l6oeEaUo52wM.CSXKBxjO8j1ie8FSji1ts5QjUPUG9nJULOdbjIi		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:24.979048+07	\N	\N	Astrido Toyota Tangerang	SMGR
19a7d1c3-c28b-475d-be64-dbfbd4e54c36	Hary Daniel Sianipar	hary.ds@astridogroup.com	0818911443	$2a$10$gsXZ9i9N2GoJ0REqxMqUL.RwpdfdcAijuhE7zzLPStQk3us4l7npa		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:25.043347+07	\N	\N	Astrido Toyota Yos Sudarso	SMGR
bb316259-e4cd-488c-83f0-2f4a7d03fc88	Iwan Riyanto	iwan.riyanto@astridogroup.com	081317136813	$2a$10$eEfZg0PXqxOStd207YD0WOQbUuTMbqsWzbpXLoUeFe3Z9/zcYY2EK		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:25.108118+07	\N	\N	Astrido Toyota Bandengan	SMGR
bf4e16ce-b19a-463b-9e4d-4c990079f368	Yuswardi	yuswardi@astridogroup.com	085921623173	$2a$10$x/3eGp7w1LqJr2OcOBUFX.VxPT9l9N0eQTXkTDF/1dj.Y/UsjL0v2		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:25.175152+07	\N	\N	Astrido Toyota Kelapa Gading II	SMGR
e2922301-ab66-4bea-a050-6cb2f23ef122	Son Ashari	son.ashari@astridogroup.com	0817565888	$2a$10$EtcJrzLu8wwDLgkeXi21z.enGEIdZn.oOzza9XDw4RwxcTLWtP/QW		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:25.239555+07	\N	\N	Astrido Toyota Fatmawati	SMGR
83514d96-65a0-4ac5-aed4-498efa3f3240	Suryadi	suryadi@astridogroup.com	081310914545	$2a$10$7zL7fOeNIOfxdydfTW//9e1NnwrUGG65oWiC7qL4ApxT8tRJD6eZe		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:25.303586+07	\N	\N	Astrido Toyota Pondok Indah	SMGR
6ee919a9-9a6c-4d2d-9614-d8b352d5c154	Udy Harpaz	udy.harpaz@astridogroup.com	085714577699	$2a$10$bJ5jg1qNBnq3Xn9KT0zy/ODVFsKhUisjQdmptnesQyr67Dui52h0q		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:25.367792+07	\N	\N	Astrido Toyota Kebon Jeruk	SMGR
0374a37d-3327-4d77-be5d-96398eae66bf	Siswanto	siswanto@astridogroup.com	085714990579	$2a$10$I/mwmeK3HY2UIDgvloaYceR/OPPhAmY5OmsrrjlNXis7IktqTRNiS		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:25.431788+07	\N	\N	Astrido Toyota Bekasi	SMGR
00a23a51-db18-4709-9c18-76a3d9cb990c	Dedi Hendriyana	dedi.hendriyana@astridogroup.com	08129478387	$2a$10$nXcbCmy3wZkISRXEQc0s9.lDY1kN8H0.hI8gkyoTEWVLX5FmEvun.		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:25.495723+07	\N	\N	Astrido Toyota Pondok Gede	SMGR
8ea859b5-d927-451c-8f56-15b231c96a67	Eko Prasetyo	eko.prasetyo@astridogroup.com	081993457888	$2a$10$rYkuArBija9hM/Sd7.RUDuPxMQjabamrrkbiY/L1ahUa0Cim1QRlC		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:25.560141+07	\N	\N	Astrido Toyota Cileungsi	SMGR
5f323e9d-b6a3-4793-a8d0-a4eeb9e5bf98	Djojo Poernomo	djojo@astridogroup.com	08156135131	$2a$10$IGPrcZXrr8ZVys0mhzihOuKMlRUcfOdCxf/mrFppl4M5YyZ3ZBnMm		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:25.624505+07	\N	\N	Astrido Toyota Karawang Barat	SMGR
974302b1-0407-459c-b703-6bd8748d6b25	Anwar Ujang Setiawan	anwar.ujang@astridogroup.com	08118687636	$2a$10$FHE7TMP.gzT9M.69T.1igumBb7O7nJpRtscx1hIH1P/2lgSdFK8..		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:25.688768+07	\N	\N	Astrido Toyota Pondok Cabe	SMGR
89a3c74d-03ae-4ccf-a1cb-21f720a85a65	Anton Wijanarko	anton.wijanarko@astridogroup.com	081585574354	$2a$10$obxAZslHYWfX3J3zY1z3WOtcT5ee3G8sHXj.D7oqUC71EOZWEhNm6		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:25.752621+07	\N	\N	Astrido Toyota Tangerang	SMBP
efb944c5-be8b-4557-a091-e49e5511aae0	Eri Susandi	eri.susandi@astridogroup.com	08122000614	$2a$10$ZBBtDKvmRuOCRmm5HrZ1iu8GjUgFBKpJ0Hh2Js2ieFVKtgA4z1hiG		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:25.816706+07	\N	\N	Astrido Toyota Yos Sudarso	SMBP
5d795b01-e014-4a45-8c6e-2eb909d92065	Romi Arfah	romi.arfah@astridogroup.com	081380463946	$2a$10$Fr//y1s94K.xXAJb8Q/G.e.QnMYtHAJ9X1pfjbSPG3SAwt4k15n1C		\N	\N	Regular	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:25.88083+07	\N	\N	Astrido Toyota Pondok Gede	SMBP
23a31207-11df-4078-ba9d-33fd0bc79aff	Daniel Gunawan	daniel.guna1@astridogroup.com	0812 86853888	$2a$10$UT8y80DeePs.ti5ulYMIm.xBifz2drXWCFf1dBrqFbdju6shrg9fC		\N	\N	VIP	Mr.	ASTRIDO TOYOTA	2024-12-16 14:27:25.944991+07	\N	\N		President Commisioner
966f292f-21c2-4828-86f7-180d3667726c	Rian Prawira Sufani	ryan.qishan@gmail.com	081360626767	$2a$10$gxPwPIPYB.ltJhnuF4a22e1i5wHG6JQrDJIcpbWADtTIp5Eekqfna		\N	\N	Regular	Mr.	AUTO NUSA ABADI	2024-12-16 14:27:26.009416+07	\N	\N		Opertaion Manager
8e08fd4a-1307-44f5-90fb-371231423437	Supriadi	supriadi@nusatoyota.co.id	081236939991	$2a$10$FWbk2R5RMDBBj7VaZsR/y.fimqN.p6dqgYcDx2sU8fHVh69H7N9mS		\N	\N	Regular	Mr.	AUTO NUSA ABADI	2024-12-16 14:27:26.073487+07	\N	\N	Auto Nusa Abadi	BM
1fc22f05-5ef2-4da6-b5f8-f84119939d5e	Ricky Pramanta Tambunan	ricky.tambunan@nusatoyota.co.id	085210517981	$2a$10$nlRzJ42kKLZGPzot/V84uOFefUxcjJ9jpfrNO3FmY4RGKJEzVuTKu		\N	\N	Regular	Mr.	AUTO NUSA ABADI	2024-12-16 14:27:26.137749+07	\N	\N	Auto Nusa Abadi	SMGR
138969e3-1bd7-45af-80a9-24058bca307a	Jap Ernando Demily	ernando.demily@tso.astra.co.id	08121205545	$2a$10$k/2hAccrL5CBCp0hM3sbF.fTRW1JN5aH7ySjeu3tfFm.1VAvj7Ei6		\N	\N	VIP	Mr.	AUTO2000	2024-12-16 14:27:26.201961+07	\N	\N		CEO
ecaddbac-2d0f-4737-8923-38cd2b56ed69	Yagimin	yagimin@tso.astra.co.id	0811640117	$2a$10$c7BiE0j2sg0XAGXdhZONtOZO2I7fc66ul385N4Ipt14jLKNz638.K		\N	\N	VIP	Mr.	AUTO2000	2024-12-16 14:27:26.266008+07	\N	\N		CMO
c5a5f103-1f26-4630-933d-5757caa3a5d0	Nur Imansyah Tara	nurimansyah.tara@tso.astra.co.id	08159912000	$2a$10$LtEGcNeuMdlu.TmkmaCXqO24Eq.wMnLWFfZCcAsaPuIgF4yKDC2ju		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:26.330384+07	\N	\N		Marketing  DH
108d652d-39c4-42f6-97d0-11646ca55377	Biyouzmal	biyouzmal@tso.astra.co.id	08161854876	$2a$10$1DIIViKXwoxbz6KEmM8yleZOIQlFNHO9fBDhfbC0.ptYLhFzy600u		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:26.39473+07	\N	\N		Regional Business DH
40ca5c8c-aac9-4a1b-849e-2583227caced	Gondo Handoko	gondo.handoko@tso.astra.co.id	08111112200	$2a$10$ircFvwlU0bl78BV43u9W8.aUhUg5w3OInOFJWh4Ail7wo6ZBrtDqe		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:26.45837+07	\N	\N		Regional Business DH
2cb063c4-784b-4790-9a67-f5dc12f366e5	Royen Bonggal	royen.bonggal@tso.astra.co.id	08121003012	$2a$10$oeVwWf.mFQDxixvEZEmywONi1XlUjOCTrcZKFE1jUFQ1p6Ii94GK.		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:26.52264+07	\N	\N		Regional Business DH
90158734-0854-4fd8-96e6-b0f311bf8363	Riyanto	riyanto@tso.astra.co.id	08158986716	$2a$10$4qpAdWwDSbfO4XueWdWVAuhFhN0xoAuOTw3RcW5uaYKfPRs/9sHKO		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:26.586602+07	\N	\N		Customer Experience DH
67c7d7a0-6d5d-4735-8bc1-b27839752518	Kemas Henry Kurniawan	kemas.henry@tso.astra.co.id	08121055739	$2a$10$JsP1K51ktbTe2x.fn32wzu6GTdHlAc0z2bGo0BhjhM/Syyl7SzA66		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:26.650701+07	\N	\N		Business Unit Division
0a9922d1-f947-4ff8-af68-ea4c613bcaaf	Zuriaty	FtgRwBljQe1Bh2R@g.toyotadealerconvention.com	925897	$2a$10$VJzq5.7sbjJiL/5X8P0QS.UiROATL4zOKui5.GJHq21QybCQD3w2q		\N	\N	Regular	Ms.	AUTO2000	2024-12-16 14:27:26.714359+07	\N	\N		Human Capital & General Service DH
a127dc24-5626-47ce-a09f-9c0f08951e54	Lim Steven	lim.steven@tso.astra.co.id	08129095541	$2a$10$uWHqqL8dWAsWEyVPougAjOGd2WF5fYIBmXgzULeH0ySdjJFc9aD8e		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:26.778829+07	\N	\N		Senior Area Business Manager/ BM
f1b165bc-27d3-42de-8b9c-615cbc4a6cd5	Suprayogi	suprayogi1@tso.astra.co.id	08123388892	$2a$10$HEmRGgAIdv8Vndcy9k3mSOlc0zU/l824SuU7S8PEsQCotnPGqrk9a		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:26.842982+07	\N	\N		Senior Area Business Manager/ BM
01bc1ada-d679-4c79-88a6-beb8adabcb3d	Wuryanto	wuryanto@tso.astra.co.id	08158812000	$2a$10$ImZWjq.0Yn2fjNA7BtYB4.K593AzHTOgEL51GnLHcbWxrm6OGhS1u		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:26.909312+07	\N	\N		Senior Area Business Manager/ BM
cec2e43a-9776-4943-b6f4-01ecd38a021e	Herry Deswanto Tedjo	herry.deswanto@tso.astra.co.id	0811165655	$2a$10$HlMMDnC2LWZsQN4Pj/z5nOy2A0amtJhkT3XBh533S3ubSsMmy0pR.		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:27.002258+07	\N	\N		Senior Area Business Manager/ BM
fc5cd5d3-9c7a-4032-8e76-af95db2ce792	Riki Rusdiono	riki.rusdiono@tso.astra.co.id	0811871711	$2a$10$741kyfkcXEkTv2eGx/aK8O5F8seBeVNeXN7TaS8.rgMICXciksuje		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:27.067352+07	\N	\N		Senior Area Business Manager
04568ca8-21e5-478c-a139-702aa62bcc79	Herry Liu	herry.liu@tso.astra.co.id	08116187799	$2a$10$UhYi2pDQYuDcEZRii4UV3OIaA1DxGQE7r0ZAvK9qZATOC3zq6bSB6		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:27.131329+07	\N	\N		Senior Area Business Manager
661105ae-7a44-42c0-bdb3-e2c36b4b00c7	Haris Prasetya	haris.prasetya@tso.astra.co.id	08161317828	$2a$10$kpdAuL38z7kPc.WIAdekiefylZUElDoGIows9RIY2Ac9QQxY5BxIm		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:27.195422+07	\N	\N		Senior Area Business Manager
3e2eb9af-cff3-40c7-b7f9-9cc7a7acb6a0	Faris Hengky Irawan	faris.henky@tso.astra.co.id	081335820000	$2a$10$W2rwWzjIXS.iNGeHii2dO.TMTYppB5H/zRf9JsBxMgmnauTXPzdmu		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:27.259671+07	\N	\N		Senior Area Business Manager
ce473a46-56a7-4a4d-8f9d-a30f8e6665cd	Rudy Andre		081806703857	$2a$10$WIhT3EfgJW18Y8xv7TbpTu4dg0fFWo0ARUn7ch3VHYKsBnH6SCvVu		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:27.323981+07	\N	\N		Senior Area Business Manager
d62d7397-1525-4d89-88a9-04410efb7d25	Arkan Nur Robby	hzrJlReSh1t73gV@g.toyotadealerconvention.com	942872	$2a$10$yhZmNaKP97/38n8bMhSK5ObFbkiryUMEaQn8GzuCpaZFzXUeDHU1W		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:27.388162+07	\N	\N		Digital Product DpH
a8725596-df64-4c0f-a502-52135f0c3ec8	Edwin Suryahendarta	ipMrlJJloZnxhHO@g.toyotadealerconvention.com	680470	$2a$10$/FfzemA8DWeLJAOAfM/cbela6j5ei3DcGaun7816FGmHkajTEoF4m		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:27.452156+07	\N	\N		Human Capital Development DpH
fcc78a21-aa60-4be1-a7f7-9d9349af49fc	Bayu Dwi Prakosa	WxkwxfoVJrz1ogu@g.toyotadealerconvention.com	808642	$2a$10$KFY8.J768Yxv2Pn3wNLqWOCRoGS2NMQZ1M.j2/5uLd5f5SbuuWVY6		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:27.516207+07	\N	\N		Outlet Development Dept. Head
e2feb764-a5e3-4bf5-97eb-b281e6db8c93	Rio Cahyoadi	rio.tjahjoadi@tso.astra.co.id	08128964018	$2a$10$XcEd2E0hmbkCnzfL4CkZJu0r44o1a1zxnKGJsnXHtoej8ThfUTiZu		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:27.580493+07	\N	\N		Sales Support & Demand Supply DpH
fdef5cce-d47f-40ec-bbea-4c45408d799a	Jaka Kardana	jaka.kardana@tso.astra.co.id	08176768476	$2a$10$4.PcAV6WV0wckVm8EhkhwusxZvne6HlQEbz5eO7C1RDy1rlbQAC8W		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:27.644495+07	\N	\N		Sales Program & Marketing Communication DpH
d38b8087-b764-4153-afcd-1496ead954bb	Yusuf Bahtiar	yusuf.bahtiar@tso.astra.co.id 	081806278873	$2a$10$fY7s0.vFS0WbrhazRytx6.DvJUCJ7Jz6gb5oJ8SD989svgbODsrVi		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:27.708947+07	\N	\N		After Sales DpH
73154af7-e60c-4112-92a5-e9305fe27302	Henri Fitriadi	henri.fitriadi@tso.astra.co.id	08121055665	$2a$10$Os83DOLSMKNZtnkTw5R/HOl23wQ2gvWU8t.zmd.eNV2p8mSBd8Sba		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:27.773122+07	\N	\N		Business Strategy & Operation Otoxpert
4e885870-8e03-48f7-b264-4b0f3f6b0308	Raja Nami Siregar	raja.nami@tso.astra.co.id	08562930372	$2a$10$T2CnxF0JcZezMjqQaxOo.u9mkjUB4NqIekIrRV.hFztZHiekB4Tri		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:27.837212+07	\N	\N		Customer Relationship Management & Data Intelligence DpH
e4e10840-a5d1-415e-b0a4-300a7686c45d	Yoke Kurniasih	yoke.kurniasih@tso.astra.co.id	0818733684	$2a$10$.XJw/sjfAkn3MurTQjNKhOGqxobDhPku2GIqYFuOABZ4Cpv8lGMu.		\N	\N	Regular	Ms.	AUTO2000	2024-12-16 14:27:27.901681+07	\N	\N		Network Development & Customer Relation DpH
8c38735d-f9b3-44ac-9a07-7ad02b6fdf2e	David Tuerah 	david.tuerah@tso.astra.co.id	08126052000	$2a$10$DbPZUE80ngpzc5jn1N/CW.OTPbUhkqBWRwA2b4ECJZLHpxd77nr2q		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:27.966522+07	\N	\N		TRUST DpH
d2c8938c-2de9-403f-88eb-0fc23f86ef2e	Henny Gunawan	henny.ten@tso.astra.co.id	08123031818	$2a$10$QRk1A7k8A0RN8QBY7kA4g.UbAh2JR.idmNhzmhNQCj/cl5VSQSHHW		\N	\N	Regular	Ms.	AUTO2000	2024-12-16 14:27:28.034248+07	\N	\N	AUTO2000 Bintaro Jaya	BM
ed92fbd0-de14-4527-a024-e03c29e969ce	Gerardus Felix Widyapranata	gerardus.felix@tso.astra.co.id	08159295339	$2a$10$9rdGDLFJSLXOLTy2hETLfeu75SPx.p9Rjqzmd4ME8C7kW9P46Piy2		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:28.099839+07	\N	\N	AUTO2000 Bumi Serpong Damai	BM
558d7d02-60ca-4040-b007-009e87b2fb59	Mardi	mardi.raman@tso.astra.co.id	08161171910	$2a$10$jJgxLGIDDJtgqPNU946pguZ9p9KRHYQT4jycIETFxnuf6er3RxRta		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:28.164013+07	\N	\N	AUTO2000 Alam Sutera	BM
8533a911-becd-4fcb-9f3a-616de152e45f	Hendry	hendry@tso.astra.co.id	08129023951	$2a$10$zbryMYRPwagrjyJa1pA97eXmotlURDYsQ9kJlmvhD6fJ1g/fFRmqu		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:28.228006+07	\N	\N	AUTO2000 Tangerang	BM
1f4bc679-5d92-42d2-a193-0f38a308a399	Achmad Willy Arifani	achmad.arifani@tso.astra.co.id	081315050800	$2a$10$WF/V6.XZ2M6tsnte9mVP1eolHGHAdiZqbW4yF11S2nAhGovRg0/hy		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:28.292709+07	\N	\N	AUTO2000 BSD City	BM
f1ca769f-5695-43bb-8496-29402ba74040	Ronny Kristiono	ronny.kristiono@tso.astra.co.id	08161807205	$2a$10$Gst3vfptMTkWbaRyqcBtl.ytGf8picqs4cgs/yWKFt3JfkiWE.Y8e		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:28.356749+07	\N	\N	AUTO2000 Pasar Kemis	BM
b4f6c42d-0443-4d71-86bc-23598e6e7f5f	Edy Susanto	edy.susanto@tso.astra.co.id	08192682000	$2a$10$c7XuSxg0yYSB3zJ0fDEu8.sZtwKyva63TJgpVtzUgMcpMwrHOz9jS		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:28.421216+07	\N	\N	AUTO2000 Serang	BM
997d137d-cd00-4d65-8eba-7bbd2461d318	Michael Loman	michael.loman@tso.astra.co.id	08176736159	$2a$10$eCVwzETtr86w/qLYvXvJ/uZSUXgP.HPL4LsuYnu5toEmXiwlQUGWG		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:28.485062+07	\N	\N	AUTO2000 Cikupa	BM
38b94d69-c361-4646-b707-a73ae77a1bc4	Cevano	cevano.nodas@tso.astra.co.id	08122487710	$2a$10$VUOLO/BAFB/i8EBHlZ83NehelGt7pXa0dPVmHONbo60vpJzxjSGP6		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:28.548787+07	\N	\N	AUTO2000 Kramat Jati	BM
5a81ee0f-7ee3-457b-801e-38f0675e73c1	Gavin Abdipranoto	gavin@tso.astra.co.id	081320322000	$2a$10$oqRfdOYoJAMp2aee4NgRauQuOlQEqEdW3ue/R/ZosnAeMSFJip3zm		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:28.620283+07	\N	\N	AUTO2000 Pluit	BM
4e157b7a-d267-4540-a638-745190315072	Martin	martin.djakasaputra@tso.astra.co.id	08121055744	$2a$10$782EP9Gfb2UWyuOAlrnerO.XTXo6f5MPJc9Lxf9R1Ae/XLTBUdgTi		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:28.685703+07	\N	\N	AUTO2000 Yos Sudarso	BM
4baa9aec-bc88-4661-ab72-c9c4151b7551	Meikel Wijaya K.	meikel.wijaya@tso.astra.co.id	0811892198	$2a$10$5eEsba8GlyzFdsJYoJiuOeERUMuUSXc30QCz0kR0nIV05xJig0f8S		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:28.750703+07	\N	\N	AUTO2000 Muara Karang	BM
72a747a7-50a4-47ed-9285-265bdf703e82	Ricky	ricky@tso.astra.co.id	081389332000	$2a$10$7tPMEggbApVMBiB/X4rSb.f.Y08rZAfUtbJBrmNNcS8ZE5QQP/QkW		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:28.81378+07	\N	\N	AUTO2000 Kelapa Gading	BM
cf0b2d75-1e11-479b-81f8-849d2eda9253	Indra Maulana	indra.maulana@tso.astra.co.id	08121333722	$2a$10$dyHurzfavUAyYEoB0T7GPOFAJ/RwmgdlgQhNH50TLLvftKUh3Jj6a		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:28.876656+07	\N	\N	AUTO2000 Cilandak	BM
22b4c334-eefa-42fa-81ce-c586406fdebc	Anton Harsoyo Sapoetro	anton.harsoyo@tso.astra.co.id	087816682000	$2a$10$vArKiNJ.Ly7140g8rLwhX.13r2/fZIzPma/9DeA4n2Tt8C8pEeWfe		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:28.942275+07	\N	\N	AUTO2000 Radio Dalam	BM
145ea90e-949d-4ea2-a5da-1537b2697a0a	Joanes Toni	joanes.toni@tso.astra.co.id	0816799917	$2a$10$1qN1Bpl1N8CxvE06pEGosOVe3fBi/Zn5q9WnIfsJv/A.NyiGuT6d2		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:29.022055+07	\N	\N	AUTO2000 Tebet Supomo	BM
bd9bf6a4-699e-4218-97de-ec4eb88908c2	Rionaldy Mayer	rionaldy.mayer@tso.astra.co.id	08562311348	$2a$10$CgbnSYvC6HJcPEiYDlE9Gej0W7.4KYKsUG4XQErLipE5k/fzGCPlG		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:29.086782+07	\N	\N	AUTO2000 Tebet Saharjo	BM
74e33ca0-99df-4544-a529-5c0b71d25ab5	Eddy Yanto	eddy.yanto@tso.astra.co.id	08174832000	$2a$10$U3GToAzGgYlSbxNwZPIWW.57dCg6jywDmkMe6z4kNVleeAjfZmMpK		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:29.151754+07	\N	\N	AUTO2000 Krida Cilandak	BM
864a0646-7315-4007-a395-8778986ead5d	Syaifuddin, S.Sos	syaifuddin@tso.astra.co.id	082257612000	$2a$10$akaF77hL0f83S6cZMTQGjuxf.2NwD4kNbMe3nwAaDHKb7aIPtGq8G		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:29.215305+07	\N	\N	AUTO2000 Lenteng Agung	BM
6ecf6785-5cd6-4850-b3c5-4563acc1fe67	Dhody Trihananto	dhody.trihananto@tso.astra.co.id	0811981980	$2a$10$MoS89h5pzHG9Lrk1PNAMhuzpK.pIHlUmVrVfRv0ZjX9l56Er7W.ou		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:29.279148+07	\N	\N	AUTO2000 Wahid Hasyim	BM
19e7d130-0539-41d8-aa28-a1fc37c304b3	Chitra Dewi	chitra.dewi@tso.astra.co.id	0818825034	$2a$10$rPiU2nlT3ThKQJtE/oIlrOHmmj8GxEnsaE/SLl0rWgJameCCBK9je		\N	\N	Regular	Ms.	AUTO2000	2024-12-16 14:27:29.343568+07	\N	\N	AUTO2000 Juanda	BM
cdde1176-787c-440e-9a07-5723d5683727	Yanchie	yanchie@tso.astra.co.id	081806356009	$2a$10$6TZvrN4ho5FIcOSD6gali.QjXg5Xgrqq4nxRITCOsR8ZGIcdN1nY.		\N	\N	Regular	Ms.	AUTO2000	2024-12-16 14:27:29.407628+07	\N	\N	AUTO2000 Bekasi Barat	BM
8716e2c4-70e4-42ef-9f4b-08f988e147ae	Johon Laurens	johon.laurens@tso.astra.co.id	081805444838	$2a$10$MsJT2LDd5Ih2RHNavnOgJ.Gko.r3T34pCpOIW6Um4nmcoHvZwa6BW		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:29.472252+07	\N	\N	AUTO2000 Pramuka	BM
9c2d8530-9e5e-466c-8219-9902b84f2564	Agustinus Miranda W.	agustinus@tso.astra.co.id	08122022402	$2a$10$SVOFA4GuWNY5H6l4mRNgfeiVPrSs6Dl8j8ZXMKnq50h8OxyquIDEC		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:29.535408+07	\N	\N	AUTO2000 Salemba	BM
52b8795c-25a9-40bf-80a0-c284101d7ba4	Agus Salim	agus.salim@tso.astra.co.id	0816819072	$2a$10$5CgaAYzymSk5gW92vZyOaOV.a0wz2EvJlENNkFcQlpwEHvNNThn/S		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:29.599658+07	\N	\N	AUTO2000 Cempaka Putih	BM
150ed215-827f-446f-a03b-a1e96e839c5b	Vicky Fernando	vicky.fernando@tso.astra.co.id	081314762000	$2a$10$uk9vcMZhA3VkzQcN3C53quKW840F7JS5uQ9qvQrehpyk37YwKZgvO		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:29.663359+07	\N	\N	AUTO2000 Sudirman Menara Astra	BM
e2fd8a53-1420-4fb9-9086-6e637e8fda1a	Andre Iryanto	andre.iryanto@tso.astra.co.id	081809008539	$2a$10$bL8N5dR3pEWhR48iKHDLEuqqZ4GPwUfjaRFSduzkmJoOqE9WZxCqq		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:29.726661+07	\N	\N	AUTO2000 Angkasa	BM
44815675-2f9c-4f12-9c96-9304a1d85eb0	Rudy Yohannes	rudy.yohannes@tso.astra.co.id	087881352000	$2a$10$RR33SFEQhMODipOvIywQJ.R2FB2dCxPm1k5jI1p9NWTThX2OwC08e		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:29.790652+07	\N	\N	AUTO2000 P. Jayakarta	BM
dfc7ca43-03cd-478d-87d0-f3dd1c954384	Ridwan Tirta Prawiro	ridwan.tirta@tso.astra.co.id	081224923300	$2a$10$khpK/JNHP/eI5efEhwGicOxlOD7rNyxtD.z994QaVOgahnHhdOovm		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:29.865855+07	\N	\N	AUTO2000 Daan Mogot	BM
b7921294-93c3-45f2-921b-7fe90ce02b34	Junaidi	junaidi@tso.astra.co.id	0816936793	$2a$10$./eCcRLBy0d.yHdSRgRd5.Q.e/bYKEQKiYNduCU5xaeux/JLGuFnK		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:29.931012+07	\N	\N	AUTO2000 Puri Kembangan	BM
379bd730-4a61-4cf7-9fdd-df938b6eee10	Evi Soviasari	evi.sovia@tso.astra.co.id	087882502000	$2a$10$YtLoj24PC6zgruVivx8aNeQSviXVx7p.nIRwGcIXJF56VLZlETwqO		\N	\N	Regular	Ms.	AUTO2000	2024-12-16 14:27:29.993807+07	\N	\N	AUTO2000 Kapuk	BM
8197125d-b96a-478b-b12d-01e21a8930ad	Teddy Winanto	teddy.winanto@tso.astra.co.id	085231113232	$2a$10$c/GLK2Md46WayEpiNdo/9OxJY7yXdRc8IW4UFrAOyOp.MeMzlWPci		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:30.057186+07	\N	\N	AUTO2000 Slipi	BM
fce0604b-79c8-4d52-a83e-fe21b42888ea	Lie David	david2@tso.astra.co.id	081807233299	$2a$10$9I92rYovGq22X9xqhbq5Iu5ZyZfhqEUaA0.N9PAbgfb7A/WrDnqoi		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:30.120805+07	\N	\N	AUTO2000 Mangga Dua	BM
539bec35-6d60-4f07-b30f-f53ce45b14ac	Yayus Sutrisnanto	yayus.sutrisnanto@tso.astra.co.id	0811111438	$2a$10$REPI0MVc/Mu8AdTlAZ.XxOAx6S4H.YTvVzfZi4WvuL2Jxy4YVWBWW		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:30.184804+07	\N	\N	AUTO2000 Cikarang	BM
7ee2b9dd-1ca3-40ec-b04a-b57bdaec7986	Budi Sahputra	budi.sahputra@tso.astra.co.id	0818876687	$2a$10$bcUP.4/a1mPZon6v8cB4tet3qjjg3edep7H8rxuWZp0V0ThB5Qa8C		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:30.249312+07	\N	\N	AUTO2000 Bekasi Timur	BM
f60e9fb5-5d87-4ec6-b39d-12b9e9d88cc4	Iwan Tediyanto	iwan.tediyanto@tso.astra.co.id	082123236125	$2a$10$NRchsOH0iquA4vzmCDGRE.Dys1/f0wu10pz.B21sIG7iKe.B.I7Im		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:30.312602+07	\N	\N	AUTO2000 Cirebon	BM
e52a821c-d6b5-43bc-a495-f883c4e90fc8	Heri Hermawan	heri.hermawan@tso.astra.co.id	0818902000	$2a$10$Z/HHQ/FMQI89eKmiLT0fZueMRDxzEMXlj1P8PRfxmbY4RtmaMNZXu		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:30.376033+07	\N	\N	AUTO2000 Bogor Siliwangi	BM
5e15a347-7613-4fa3-b1a5-33d473e64fec	Andi Chandra	andi.chandra@tso.astra.co.id	081573070002	$2a$10$aEyw49UTaLsrjouDmbh4GuCfr9NYTM9BssHdwG7/4FfQ8iXZrvTKS		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:30.474504+07	\N	\N	AUTO2000 Cibinong	BM
8b562eb5-6575-44f2-8771-82deb8fa94cf	Suriyawano	suriyawano@tso.astra.co.id	08126089053	$2a$10$RoapojTSaLQ4VLfIRmHELeJXOcQP.SyFfgSdvyAMwyY5v3oKeVDqW		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:30.540163+07	\N	\N	AUTO2000 Bogor Yasmin	BM
66414885-eae5-4a70-8a3d-ce25af86defa	Aloysius Socrates	aloysius.socrates@tso.astra.co.id	081218594580	$2a$10$bNiT/D8.puemUzoaWn0Ffuu41SH1frwhUkqP45xIhOgEjjqWaLAum		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:30.60513+07	\N	\N	AUTO2000 Dramaga Bogor	BM
b5e23900-e453-4441-93ee-d3ded455dd49	Ronald Aloysius Pasman	ronald.aloysius@tso.astra.co.id	08122020698	$2a$10$/zUc5Kka/8mBEVUygSC46ubFOhLdSUAvsTGCht7ZwX3oQgmLmN2KW		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:30.668612+07	\N	\N	AUTO2000 Karawang	BM
3d0b642c-5e0c-4dfb-bd67-f63f433e006d	Rahmad	rahmad@tso.astra.co.id	085291040001	$2a$10$GXoVWFCZHfRWNc6BUYtwketJy3McCTJdAs8s8.qpyjFFdLW1YwWey		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:30.737189+07	\N	\N	AUTO2000 Cikampek	BM
a739aa83-7d45-4095-8368-da496428da32	Tony Susanto	tony.susanto@tso.astra.co.id	081320387557	$2a$10$a46Q/kWyReNqhpVnkf1hQe7o96YdUUr6LyHRmrIekqoAXnijwKzda		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:30.802811+07	\N	\N	AUTO2000 Purwakarta	BM
a05048b7-c487-470b-b2f5-da1defc48e69	Allen Hadikusumo	allen.hadikusumo@tso.astra.co.id	08129928978	$2a$10$pG2dyVdjjBJGiDcoI1Vke.RuGZDyw2UVEHMe8Sl1f.rA6mXtD8ziK		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:30.867699+07	\N	\N	AUTO2000 Pasteur	BM
febd7ac1-d43d-4485-96d4-78d66a457710	Rusman	rusman.halim@tso.astra.co.id	081321392000	$2a$10$lTC6EZ79TfVVQEN9GIEMIeMksPzMEXuTG3k4Dj3ffA9dGcAfAdIm.		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:30.932569+07	\N	\N	AUTO2000 Asia Afrika	BM
6421ddf9-4ff6-453b-abd2-8dc23eef2da1	Antonius Fajar S.	fajar.sutrisno@tso.astra.co.id	0811229315	$2a$10$03vvI.PZPSBcKwQhs1AVkeRh5QwW.2x8AUpmA4zPIfo.lreGvYm2a		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:30.997905+07	\N	\N	AUTO2000 Soekarno Hatta	BM
6a70a55a-b0f0-4733-adaa-dee13a93b816	Jony Alexandra	jony.alexandra@tso.astra.co.id	0811223324	$2a$10$tiunGOc3LaA8j3ej7/hPY.p/L/F/XlC7yBIN5Ag5HYipHh0BVN7su		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:31.062149+07	\N	\N	AUTO2000 Garuda	BM
48bd851f-acdc-407c-940d-ce6cf03a8840	Romy Syaputra	romy.syaputra@tso.astra.co.id	081324635874	$2a$10$7sryaA8ClQ/KGMnKuoo4f.Isf.k/ahEE3rmQfmcZVUVw7T9eKuYwq		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:31.125659+07	\N	\N	AUTO2000 Cibiru	BM
bb583069-e84e-4856-bca1-11ac260fd40f	Buddy Setia	buddy.setia@tso.astra.co.id	0818134473	$2a$10$WwuBhXhFU7KUK01nRgjWOuW1rCiyZHHMHAsqs39E4B3paszJPMwO.		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:31.189589+07	\N	\N	AUTO2000 Bandung Suci	BM
e95a01b8-926c-4bf8-bdf2-959bf6a9ec24	Pius Wiranata	pius.wiranata@tso.astra.co.id	087726062000	$2a$10$DTg92a6ybKPtVuRUa6d8xemUiSPMmYqe8tFniKLNen6S48jI29WCe		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:31.254192+07	\N	\N	AUTO2000 Setiabudi	BM
43904ffb-f663-4841-8f96-2757d98047b5	Luqman Hakim	luqman.hakim@tso.astra.co.id	081233937888	$2a$10$OzxPeqs9KyJHTp70xZ5gJeyDhunPeEQNtFmCjF3DpszUrtkRTzFE.		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:31.320347+07	\N	\N	AUTO2000 Madiun	BM
71e2c15f-9913-405c-80b0-2c55c04c9a06	Wahyu Adhie D	wahyu.adhie@tso.astra.co.id	0818201812	$2a$10$hc9wLXT613qwEmpwJDUZ2eOcZMVlUU8V5x3VeF8Nj3nUuDXUWz/kS		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:31.384732+07	\N	\N	AUTO2000 Sukabumi	BM
a91b2244-6445-41f1-ba60-c78c9b069c4c	Riki Efendi	riki.efendi@tso.astra.co.id 	081806712000	$2a$10$9H0/nP2/6/uco9hKoapwTOOV7vVvRxtlkDD6Gpb6OWofEVtBbcOYO		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:31.449406+07	\N	\N	AUTO2000 Indramayu	BM
d47d32b6-55f9-4562-be4f-ce175e566306	Bernadus Dodie Apriliyanto	bernadus.dodie@tso.astra.co.id	081227032000	$2a$10$E868q5OLVHGi2WnJM4BpSu57XAbMiifjHUwK..Nh.WlLPRk/Dyjvu		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:31.512916+07	\N	\N	AUTO2000 Kuningan	BM
9dd7e965-b339-4d67-a74c-a641901f911f	Andriana	andriana@tso.astra.co.id	081319068309	$2a$10$ChFp/gV1ybrk2fj5qHoOnuVw00HFV8MEo7hLhIlsZqGoxRDq1XxGm		\N	\N	Regular	Ms.	AUTO2000	2024-12-16 14:27:31.576648+07	\N	\N	AUTO2000 Grand Depok City	BM
6b646948-0ee0-45f2-b74b-1b40f7e4a988	Soen Lay Alias Djoko Soeprapto	djoko.soeprapto@tso.astra.co.id	08123481115	$2a$10$OfoZ0.E7EhDYwOkW/DcTIeAojGw4MbQ1tkqGkC0Ul.36zi6wfO8c.		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:31.640307+07	\N	\N	AUTO2000 A. Yani	BM
e5588069-1a02-45ee-bde6-e0d30953bd24	William Harianto	william.harianto@tso.astra.co.id	0818122000	$2a$10$02vzsDgxYkTg6VuUWs7OieCU6J7QeOuqQ9B2mJbSHmCl1uNjw4gCi		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:31.703929+07	\N	\N	AUTO2000 Pecindilan	BM
817f641f-1c08-4521-a9d8-f07f73076c80	Andreas Awan Nugroho	andreas.awan@tso.astra.co.id	082159592000	$2a$10$Q8K9jcNX3vNGirSTjms3qeUXmYobnI4eXC59QzHaknTCVTsc8UZ7y		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:31.768383+07	\N	\N	AUTO2000 HR Mohammad	BM
519e3bba-6064-4e9e-83f1-af0c64922838	Jogi Hartomo	jogi.hartomo@tso.astra.co.id	082231676588	$2a$10$VRXPGQtRhLLVgmcrPQ.3Xe4h8yhd1mjNWXXQKJQhbpw.AJhlCrjli		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:31.834939+07	\N	\N	AUTO2000 Jemur sari	BM
2f95f4ff-f2d9-4a46-b253-cd98eec42fe6	Michaelwen Kurniawan	michaelwen.kurniawan@tso.astra.co.id	081332242373	$2a$10$povgV6slB3GzmZgV7YofEOZiXkTEt9tnnRiZhlZuRuQsO.BYgETJi		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:31.9037+07	\N	\N	AUTO2000 Basuki Rachmat	BM
922acdd0-4761-4a1a-9b58-0deed942f102	Jimmy Irawan	jimmy.irawan@tso.astra.co.id	081321377000	$2a$10$JqeBkqbiSInmk8TcNsU3oeXXTrd5B8AAPfnGInNmv0Uwf91s8bQEW		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:31.968574+07	\N	\N	AUTO2000 Kenjeran	BM
28701aaa-28f7-46fa-aaa3-2047a932f30e	Steve Virgino Tanasaleh	steve.virgino@tso.astra.co.id	08123566730	$2a$10$CNmPVlj9nsa6GQzbdhbTwe5oqNSgwybrT4CWM5DXVvYvv6QfEyM.6		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:32.034826+07	\N	\N	AUTO2000 Kertajaya	BM
cae5b125-09ef-4eb4-8cce-f1517e784895	Radityo Wicaksono	radityo.wicaksono@tso.astra.co.id	082141202000	$2a$10$XtIY.Z1nKW2YPeubaz7eYOYY65m3ssT71wsfXV.wnsVNx7K5F42Ru		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:32.100179+07	\N	\N	AUTO2000 Pasuruan	BM
3004668f-5964-4e1e-8c8c-2054ba4b30e2	Iqbal Husen	iqbal.husen@tso.astra.co.id	081315863218	$2a$10$tx7lvYa5QDooOre1D4xfReAhR/UbyCJeyQELykOSRDxMn2EQ5TUyi		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:32.163401+07	\N	\N	AUTO2000 Malang Supriadi	BM
dce131e9-d2fd-4b1e-ba09-97c0bb3db4a4	Jun Felik	jun.felik@tso.astra.co.id	08113725888	$2a$10$z1Ibv97/4Y5BJ0pnOCTQn.MjIVUJUrbHH//vDRDIgoyZMaKWwlRMi		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:32.232074+07	\N	\N	AUTO2000 Tulungagung	BM
e415cb8a-3a3b-496a-aed6-4333475d3ae5	D. Bachtiar Adjie	d.bachtiar.adjie@tso.astra.co.id	082177551971	$2a$10$mirtPN22qO4DAHgBcCGfIeSe6CmUcmQ141OLrcREbFU.hOHjb4tme		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:32.296922+07	\N	\N	AUTO2000 Wiyung	BM
b92a79d8-d70c-4c37-a199-4c4c002254c3	Rusli Ardi	rusli.ardi@tso.astra.co.id	081380800694	$2a$10$KiF3B.1LXet3wPHBHZt3MuDSe8ZnMR4u./689yUaNxuu7zWI45OCm		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:32.361944+07	\N	\N	AUTO2000 Jember	BM
541bffd4-8860-4855-a61a-e456a543f12c	Sutomo Gautama	sutomo.gautama@tso.astra.co.id	081808291429	$2a$10$4uPhpr1Iy7VT3jZ8foKUKOzi0CH1HRdGHrrKoGk6Jok1oLWNRxlsq		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:32.42535+07	\N	\N	AUTO2000 Malang Soetoyo	BM
33f6f78e-beda-4eb0-b29c-f6838619268c	Albert Yonathans	albert.yonathans@tso.astra.co.id	081381888229	$2a$10$mBXVCitPK5iTU/kNGEL.EOT/vmFzHxPrDQaaSJYaAfdrlk0L6qA.y		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:32.489054+07	\N	\N	AUTO2000 Waru (Dyna Outlet)	BM
d123592a-b0b4-474f-9488-7c0564fb9b52	Edi Budi Cahyana	edi.budicahyana@tso.astra.co.id	085105111880	$2a$10$vD2AFwVXuAR4R4diKI8wMemwF0mBnzU1lyAraAVDtaaNNv1BszW7y		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:32.552585+07	\N	\N	AUTO2000 Tuban	BM
0f5faa96-4037-4a40-af2e-671cf0262da7	Dwi Bayu Nugroho	dwi.bayu@tso.astra.co.id	081335672000	$2a$10$YSH/4l5jAvne1la1MK3quuzZDYg4OdWoVNal6zHM39m3PlF2ouD7G		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:32.616238+07	\N	\N	AUTO2000 Kediri	BM
0d48e07f-03f1-405a-b329-5bf349012a4f	Djojo Purwono	djojo.purwono@tso.astra.co.id	0816530949	$2a$10$qzcX5ZYvYoVxc4i/Ge3c3eaR2kdwJEWjAorlYcxu.2Z.TZ5nOMVKW		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:32.68037+07	\N	\N	AUTO2000 Manyar Gresik	BM
bff4bbf2-c9e8-43a3-a270-cd0c520cc02c	Peter Kurniawan	peter.kurniawan@tso.astra.co.id	0818396233	$2a$10$PtsfJD4I0WVvEFSEySI2Iutpw5Th9Xyd0LjWcB5dHyTo2UybWC2Oa		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:32.744321+07	\N	\N	AUTO2000 Jombang	BM
42001396-d890-4c12-80cc-99b412e4b5ed	Nyoman Gde Tresna Triyana Anom	triyana.anom@tso.astra.co.id	0811385232	$2a$10$n9nO17ADyt3FQ2jHJCEuKuxRxP3SLIOIRTdt.b./.AOD7kYZBspbO		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:32.808547+07	\N	\N	AUTO2000 Gianyar	BM
b7341e83-2f1c-49c5-9128-b0a4531a6681	Arie Soerjono	arie.soerjono@tso.astra.co.id	081231649279	$2a$10$ZC8Fblsq4b.pIF7SlqdZF.QY5t5GtpvessnyNa7J8LukK48F1Z6w.		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:32.872061+07	\N	\N	AUTO2000 Banyuwangi	BM
4c1276e0-a97c-4b03-875d-0c5eb48be04a	Tonggi Silalahi	tonggi.silalahi@tso.astra.co.id	081353330004	$2a$10$GHaVPzm3hJ/lbUczUvvwLeSUFfKrbWOYH8ErTdHPkmpJ0rsGEOHUW		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:32.935448+07	\N	\N	AUTO2000 Singaraja	BM
489bafd6-1aaa-41f2-aaf3-d9bf9d14701e	Indra Burhan Chan	indra.burhanchan@tso.astra.co.id	081517042000	$2a$10$Q8YpM7QfjDRN8.uzUbSdXuc3o5Ukc2xo4R7KoRwwUZc8qA25f8ObK		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:33.000194+07	\N	\N	AUTO2000 Tabanan	BM
6359cf30-41b8-41fd-b451-0c9d0b554f03	Aryo Bagus Ardianto	aryo.ardianto@tso.astra.co.id	08111732000	$2a$10$X4LFj/iDnKSa2nyROFvAce4iKHTYYig6KnZdOX7kcO1fmEN.CvXde		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:33.064509+07	\N	\N	AUTO2000 Gatot Subroto	BM
0435079f-83d7-4b0f-8ef8-9edf0ee1e5b5	David Tju	david.tju@tso.astra.co.id	08116202000	$2a$10$iAQseMwv8AVtdzaTiwfKbOrU6xzlG8R2SWmiwz7lc4PWkiAAJVtDu		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:33.131472+07	\N	\N	AUTO2000 Amplas	BM
6f5b0ded-04c8-4ee4-b5cb-67e86eabbcd2	Dodi Herwindo	dodi.herwindo@tso.astra.co.id	08126010804	$2a$10$Xjm9WG10i.rhupOh7u1dJuv2Mk1kxsapa8zfEhWIWIMe8evjVTxMG		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:33.19558+07	\N	\N	AUTO2000 Pancing	BM
6b030ece-32b9-45fc-ab29-ed2b346af582	Dede Julianto S.	dede.julianto@tso.astra.co.id	0811330796	$2a$10$PdFRrKan9uvXSo.TCYr5YuI6LoZooIW7DNo/Dh.Bn0cjP8lB2/ppS		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:33.259625+07	\N	\N	AUTO2000 Medan Marelan	BM
3a4a58ca-9204-42d5-9293-0b7710cee783	Yudi Francoice Tango	yudi.tango@tso.astra.co.id	08129535895	$2a$10$PSkGxTWze7DmfXS8m455iO3lwR5TibKymOm2OcXCR2N9yDkGVFSBG		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:33.324699+07	\N	\N	AUTO2000 Binjai	BM
71534a8c-26cb-4d5b-a2b3-581c9b1a0f40	Yuta Obed Panjaitan	yuta.obed@tso.astra.co.id	08126666610	$2a$10$1VqOwlr66SJqojN9vPmlLe5q2rw2nowVxlnEGB9VrOPXIwFuEmdUG		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:33.388595+07	\N	\N	AUTO2000 Tanjung Morawa	BM
b7ce66e3-41f0-43be-b392-2951a11882b9	Andy Indra Jaya	andy.indrajaya@tso.astra.co.id	081273238809	$2a$10$jtoHrJ6K3PT9TVqe.nSqVeF/xa2d28TZ30T3F5TkP3kWI.3A9Nrkq		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:33.452492+07	\N	\N	AUTO2000 Rantauprapat	BM
11172577-f872-4b13-ac7f-0d37ece96c82	George Hendrik Tuegeh	george.hendrick@tso.astra.co.id	081351700825	$2a$10$lK2v3x52Ofs9Kkp9qjx3jOfeG8QNr1kyvy7dUuick8bb2rb6ndtae		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:33.516165+07	\N	\N	AUTO2000 Kisaran	BM
df0abad0-1483-426e-881d-a080e679d14f	Teddy Marisya	teddy.marisya@tso.astra.co.id	085297486228	$2a$10$nhWzlrYGLvWiZMlKOzCYa.SrGc6IVsONup8W.kIGdmphwkNJjNvFG		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:33.579963+07	\N	\N	AUTO2000 Padang	BM
6bd675bf-15c9-4f3e-a68a-6e164e37345c	Tony Susanto	tony.susanto1@tso.astra.co.id	08188636867	$2a$10$h/OPoTK0t97YZRuQI.Pn1.EoFWLo63bk/t0apLBAoPZlOlo9.dh0G		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:33.644167+07	\N	\N	AUTO2000 By Pass Padang	BM
210a7182-b298-4f8f-accf-fe55b296e267	Lim Beny Gunawan	lim.benygunawan@tso.astra.co.id	081380880869	$2a$10$mkK.oNTKkzK4fZGB4XFBI.CsYkjX7OsmP0Ha5A.A.NPyDo4FP3etu		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:33.707665+07	\N	\N	AUTO2000 Bukit Tinggi	BM
e7369bab-a15e-4d97-b750-d828a3a3e6bb	Imron	imron@tso.astra.co.id	08127309468	$2a$10$q0kmW8yCAmv59jKnzF9q2eJYaqPnU7Gee92Yk9EDpvsq3rXJfhABm		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:33.77085+07	\N	\N	AUTO2000 Tulang Bawang	BM
be20bc68-8991-45ee-890f-c3865fb6543f	Royke Tanralili	royke.tanralili@tso.astra.co.id	081366221117	$2a$10$LhxnfLndua9p.3T7DS47luwXx1hKDWo3aLYsPcGDyU21SjqXnApMC		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:33.834584+07	\N	\N	AUTO2000 Raden Intan	BM
a3c8544d-6e55-4999-9252-8b60b47726b9	David	david1@tso.astra.co.id	081377744582	$2a$10$ZW4KYAIs6k7FwqkOLQSVDOLhp4ln9WDOsF/KyRypLaw9UvLMy3lKu		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:33.900084+07	\N	\N	AUTO2000 Way Halim	BM
a3ab4399-fda8-454e-9744-578abbf135b7	Rocki Wijaya Hutama	rocki.wijaya@tso.astra.co.id	081347862812	$2a$10$qMJp/n/x65WB/732hbIOieB60gSTmXzlan1nq0IpHQZaqqlJIA63C		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:33.963779+07	\N	\N	AUTO2000 Kalianda	BM
60abbea9-6cff-46be-9fde-70fac53f5764	Julian	julian@tso.astra.co.id	082267100822	$2a$10$Ch0t1F0MxOLLjaJeFanVqepj/4/5kLWKtpQmblVKYOQKoe7FxrGFS		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:34.0277+07	\N	\N	AUTO2000 Veteran	BM
9685bcc2-99c0-4ab0-a844-fbe15e8d799b	Helmi Yansah	helmi.yansah@tso.astra.co.id	08127111576	$2a$10$BC8.X.wabi0LrhYNijDEd.9gosoW54H/0Kwn/v3dX3X5PSUtrf9/y		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:34.09128+07	\N	\N	AUTO2000 Plaju	BM
e58f2017-af41-4637-b3ae-ce3af732715c	Fris Elyansah	fris.elyansah@tso.astra.co.id	08127882000	$2a$10$QDTqB0YVsayzO5C1K/qm8.a.e7iAB3vYez..pgLOb.gXk/CZmfEwG		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:34.15543+07	\N	\N	AUTO2000 Baturaja	BM
11d08b82-bc8a-451d-890c-7ab0cbc4e87f	Denny Kurniaji	denny.kurniaji@tso.astra.co.id	08121405500	$2a$10$snTSGHBq8zWrQERBKWGLsuCWV9MjqTXfuRNUZl9e.H0JQjfsuq3za		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:34.219528+07	\N	\N	AUTO2000 Balikpapan MT Haryono	BM
f5c0cca7-5450-4941-bedf-332a1fc5a6a2	Wahyudi Romadhon	wahyudi.romadhon@tso.astra.co.id  	081334612000	$2a$10$cA1lN2zlGHfYiZZgrEL2BOI9JxBfAaMtmyEQ72yPqttpitt2Q5j6i		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:34.286286+07	\N	\N	AUTO2000 Bontang	BM
aea8c3ed-32c2-4f17-9c21-f448603946aa	Andiq Firmansyah	andiq.firmansyah@tso.astra.co.id	08123482545	$2a$10$rxw4ou8yY7JO92fl2MSzouCSm5YEMzx8p2BIyQuhKKOG8tK3/ly7e		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:34.350174+07	\N	\N	AUTO2000 Sangatta	BM
b0f8bece-47c2-4b90-b6f5-d6a0a8e16d6c	Ismail Marzuki	ismail.marzuki@tso.astra.co.id	082148785233	$2a$10$j132WQQZL.dwTBfdWtB02O3DUEdSDlsVsnlz83z6WE/bYellfbPda		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:34.413492+07	\N	\N	AUTO2000 Tenggarong	BM
9de589c4-b07d-4b76-a241-6c006adb2b39	Muhammad Jainuri	muhamad.zainuri@tso.astra.co.id	08123828669	$2a$10$VrCGKyIJlhUpl/ZkMrqG5uJFtwvLk1Ev8jfSjfcGBGm2LnXtTl036		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:34.477552+07	\N	\N	AUTO2000 Ahmad Yani Banjarmasin	BM
d42a0c20-6fb8-4f00-877f-b27ad75d4f11	Dede Alexandra Boen	dede.alexandra@tso.astra.co.id	08161120618	$2a$10$8uD1GEVwI3t0.GB9F2W/b.qot8L4fHIO7TIEGAq6N9SthBgnX10IO		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:34.541031+07	\N	\N	AUTO2000 Supadio Pontianak	BM
179c336a-2655-40f3-84e2-1b61940f5a53	Afriandi Ferdinan	afriandi.ferdinan@tso.astra.co.id	08567762491	$2a$10$C5E6rIgGKq5IwI0a9ir8xehsJBr78aZo5Ro70kmCPx9jP9S7PXRc.		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:34.604856+07	\N	\N	AUTO2000 Jatiasih	BM
0733168f-570e-476a-861f-d2beb73f7270	Herry Darmasaputra	herry.darmasaputra@tso.astra.co.id	087802032000	$2a$10$f.d3UhEoJhoWTMZFcte6i.mPiq2PQ15VqvXUiWSPKS1m0pgYhFGaG		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:34.669605+07	\N	\N	AUTO2000 Kalimalang	BM
82b8d1d7-657f-4575-ad6d-a28d3dcee882	Cito Kurnia	cito.kurnia@tso.astra.co.id	081573079971	$2a$10$N1p69b7rYJ4bwj9wAqs3n.j/vbZIEGbbNcvKvnm/OY/h9LQVAJXwS		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:34.733886+07	\N	\N	AUTO2000 Samarinda	BM
0ff4269e-d72d-49fc-b3fb-a209bd27e99d	Tjai Fong	tjai.fong@tso.astra.co.id	0816766565	$2a$10$OLu4.Bg1GGmzjOOkSNUrceKIDDp8DZtlfthlVu4vslNHLlRXvJHPW		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:34.797667+07	\N	\N	AUTO2000 Ambassador	BM
bb0d8577-a248-4486-9974-b0159e43916e	Wahyu	wahyu@tso.astra.co.id	081221032000	$2a$10$3trnMeqeYPqEzpkSly7XeOsvocuANisZ3CGF8CI2B/xTk70Rpd/1u		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:34.863808+07	\N	\N	AUTO2000 Cikarang Utara	BM
3a63f902-6b75-44db-ac74-b061d8133595	Andrian	andrian@tso.astra.co.id	082182112000	$2a$10$6P1CPdD.yYj2493Y7wP7Nu..9Clg6D9kpvAAwBbAlB/jGMJ0OrlQK		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:34.928399+07	\N	\N	AUTO2000 Krakatau	BM
06250ec6-4e77-45b3-aab0-456709481b39	Gunawan Wijaya	gunawan.wijaya@tso.astra.co.id	082177888138	$2a$10$d01/uu9Nii45SMn9bC2obOnZmt0TapYnOCCpN5dtKi2yXvYb75hnm		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:34.992793+07	\N	\N	AUTO2000 Sekayu	BM
03b0aa46-d633-4def-b577-6c1b6dc637df	Rio Tjahjoadi	xyskGttzG2Fn33P@g.toyotadealerconvention.com	119173	$2a$10$/96PQqNQjBVjz3SIL87ys.dBwsjU/JJogdb4BJ/7asAWBfpAzBeCC		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:35.056927+07	\N	\N	AUTO2000 HO Duty Free	BM
fd698ca8-305b-471c-851b-b65811de85b4	Irvan Budiman	SpV8pnBXnonsPYZ@g.toyotadealerconvention.com	315645	$2a$10$Mfb2YF8MPtZXpdvNFltwLeL.vpqObvff6pn99hUrm32HTNub0MHGG		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:35.121285+07	\N	\N	AUTO2000 Jatiwangi Majalengka	BM
88f29800-2e21-4318-a0cf-9fe1231a3e8d	M. Nur Hadiwijaya Kesuma	RCFDcyigac6eN0X@g.toyotadealerconvention.com	925225	$2a$10$hnbaC72xWGfwLVvSv24gAuKxltAZnXHbyy6QqSPN22g.WBfc/JRe2		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:35.186491+07	\N	\N	AUTO2000 Kotabumi	BM
2ca4078c-989d-4e22-913d-1a0915cd976f	Angga Frayuda	6ICwJREAb2LxwW6@g.toyotadealerconvention.com	954998	$2a$10$JTWLgCK85hKLImoQskQuMe3DjRGNY0.brQREV0s2c2YoMwXBS3192		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:35.251307+07	\N	\N	AUTO2000 Pandeglang	BM
31555514-c346-4edc-b09e-27dad29ac8ac	Wahyudi	PlxMvz849XiMltU@g.toyotadealerconvention.com	866164	$2a$10$cDo6fta.kiqW9n5.FkIr6eFtioBLK6Lc2daSYYtQTEJTRKeBpgCkC		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:35.316711+07	\N	\N	AUTO2000 Permata Hijau	BM
3e28436c-21fd-4484-97a3-a5bddd88d707	Manda Galih Putra	AzHPeu2alE6u1XE@g.toyotadealerconvention.com	163309	$2a$10$dD3S.ajt8FmjxOfOMnZYrOMMuMxTECqfOHuEDabUhYpX93m5aSAAK		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:35.380434+07	\N	\N	AUTO2000 Rancaekek	BM
5dedd30f-36da-4290-969d-f3ce89a3fa4e	Deccario Sagita	DUvPWUdaPJsHRDJ@g.toyotadealerconvention.com	551389	$2a$10$F.cBNDfClCEa4cLuD1iaFu2FnJc7lADUk4qsW25IGc8vMHNgWBhae		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:35.444622+07	\N	\N	AUTO2000 Samanhudi	BM
8ff65cb6-5c68-4a5f-88c1-afea38eb338a	Halim Budisutrisno	rKZWzZDcqjdAYoN@g.toyotadealerconvention.com	993634	$2a$10$PDX3z1TgAUoNj.rRxHkNP.MfyHos0.fNU.efIVpL3YnO9bhZmRKea		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:35.508322+07	\N	\N	AUTO2000 Singosari	BM
f80c3eb6-dae4-4af9-8fa3-89b2cee2e975	Harry Subagio	harry.subagio@tso.astra.co.id	087802094948	$2a$10$QZlXomNakvX3rSjfKojm7ee.PwFMw6WBH8CzGA6gKWPE3eS42E7CG		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:35.572296+07	\N	\N	AUTO2000 Padang	SMGR
1bb5c9e6-cfe8-4ba7-a159-8ab7ea514967	Muhammad Intan Haris	muhammad.intanharis@tso.astra.co.id	082183647474	$2a$10$jjuw.pIwNTSBhOtzAZLvouZgCqCMgDt76DbDY2WXyUoOhAETHmrEG		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:35.636528+07	\N	\N	AUTO2000 Pancing	SMGR
5e053a6c-c3c1-4289-8f25-e127bbda50b1	Puguh Soeko Wibowo	puguh.soeko.wibowo@tso.astra.co.id	08158712000	$2a$10$.cBFiw7OUJf4ha7yLhBNNeLLgVf7T7/4oeGuOv8LlHGVCOtji7pWm		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:35.700761+07	\N	\N	AUTO2000 Bintaro Jaya	SMGR
0a1590eb-2714-4cdd-ae93-e7a7416e7e92	Kelik Setia Adi	kelik.setia.adi@tso.astra.co.id	08159977229	$2a$10$Bv6JAOa338tQBJcc2zrQte7hoT4F2h8ysgD7kJM5GSxXPIVfMz43G		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:35.766453+07	\N	\N	AUTO2000 Bumi Serpong Damai	SMGR
35c8e6d5-3087-4f9b-8f83-0d85dbc48060	Andry Sulaiman	andry.sulaiman@tso.astra.co.id	08179903858	$2a$10$FyRTVuGLWkMC8kBLdXUh5.788oPtoyHlxYjC7t/jzyGUGXlKMAkjS		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:35.830541+07	\N	\N	AUTO2000 Alam Sutera	SMGR
34e3e7b7-e232-44b3-a65b-335158bfd2fe	Gouw Rico Kurniawan	gouw.rico.kurniawan@tso.astra.co.id	08161471930	$2a$10$AQG1Fpah7EI9CVQQogzFCe8qijnIWvPxh9Au36UVoMWdKUXLDc7C2		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:35.89755+07	\N	\N	AUTO2000 Tangerang	SMGR
13c06391-b522-4c02-bff7-575f8ae099bf	Antonius Irwan	antonius.irwan@tso.astra.co.id	085211081108	$2a$10$b7EEeRDTg9DqXbg8iKYtv.qcOrLlfazGjc5PTSMjtIubWMqXMla6q		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:35.966788+07	\N	\N	AUTO2000 BSD City	SMGR
4a15237f-cf67-4a54-a484-826f9c5ddac2	Grasiadi Hersanto	grasiadi.hersanto@tso.astra.co.id	081322197052	$2a$10$J0G0XqSIaiNOTYw0vmhKSOBB/bFo.33sxZrXVFB0wMB6sB1FQeyuW		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:36.030746+07	\N	\N	AUTO2000 Pasar Kemis	SMGR
00e7f926-8d76-40e8-83ab-303ffdc723aa	Faozan Saptadi	faozan.saptadi@tso.astra.co.id	081317722248	$2a$10$pZ66kvLMPnUurAh7fQYKm.wd2BlNmYLJui0Ql18ZOUSq2IzWl9Z1m		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:36.095922+07	\N	\N	AUTO2000 Serang	SMGR
6d5d69c0-189e-4a76-866b-6177f4d9d98e	Annas Zainur Ridlo	annas.zainur.ridlo@tso.astra.co.id	08179152000	$2a$10$okfu/GlCArEZ0ysVq80MQeH2SXVosqTpM7lzYalCJwXa6BNOYKJVi		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:36.160806+07	\N	\N	AUTO2000 Kramat Jati	SMGR
0fb71be8-1172-4b8e-bcc9-139a4af4902e	Deni Andrian	deni.andrean@tso.astra.co.id	08129987770	$2a$10$4PrmFN0dOgd.lcO56IoA1OWLuKR29BJXbp3L9Hzo4MOVh3thuhNYy		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:36.224746+07	\N	\N	AUTO2000 Kalimalang	SMGR
c5ecf9a4-2859-4bd9-b50a-dada9e9ccdcf	Agus Rohman	agus.rohman@tso.astra.co.id	08116431555	$2a$10$hRPuaeeuzEZ7fw3ZVfjMouCnwxCRpd6tKJCsYcxhghN/jJIWF6eGK		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:36.288541+07	\N	\N	AUTO2000 Pluit	SMGR
9e873967-b8c2-4653-857f-bd01d1894606	Yuly Kridiawan	yuly.kridiawan@tso.astra.co.id	081385552500	$2a$10$ZPwNf5/GfCM9vIunGsEyE.JcvH4glafJNwOL8quzOjH.XN09vivMu		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:36.352371+07	\N	\N	AUTO2000 Yos Sudarso	SMGR
8f2af041-5a87-4d40-9a28-f839adf074d1	Budi Setiyawan	budi.setiyawan@tso.astra.co.id	081394718394	$2a$10$PAdOHdwL/aIxN6T2uaFlb.E.1vzSZJ/wqr0qqZax6eMnWPgfMdH7.		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:36.415559+07	\N	\N	AUTO2000 Kelapa Gading	SMGR
800d52fb-a532-48ac-af5d-dbaa8cc7c959	Sapta Agung Nugraha	sapta.agung.nugroho@tso.astra.co.id	08159102000	$2a$10$sIgLy57j7gmkdlFUKwf.BuCbC7pq7ezNVdqDqktNv/wJXP0aYCcnq		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:36.479798+07	\N	\N	AUTO2000 Cilandak	SMGR
2943a6b8-14d4-424a-ad92-1fb73ec76f94	Fauzi Lazuardi	fauzi.lazuardi@tso.astra.co.id	08158872016	$2a$10$Q/LNfhVcFinXQMt2o.dXJuVxWCAb5GektPfElELvnQaHKvKC146Ia		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:36.54364+07	\N	\N	AUTO2000 Ciledug	SMGR
0e835171-42a0-4c4f-a7ca-709d63e5fc33	Arton Muhamadi	arton.muhamadi@tso.astra.co.id	08158218604	$2a$10$iXoI3sws51pfm2g6G5UC/O640HFxutkP/mbWUIDaFCD7qtQWS3G8G		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:36.607666+07	\N	\N	AUTO2000 Tebet Supomo	SMGR
77eaad62-67b8-4a0c-b202-9e25739311e9	Daniel Christian	daniel.ramaun@tso.astra.co.id	081514174304	$2a$10$OkWJd.dAjd48a.cm/ZOiT.av9Hc0K/ukg5KzwHC5JMEgAJiNkcLkG		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:36.672221+07	\N	\N	AUTO2000 Tebet Saharjo	SMGR
ecdffd33-f0e2-4941-b5af-e2f8502376f7	Heri Andriyanto	heri.andriyanto@tso.astra.co.id	085263671471	$2a$10$nmCXxRCbL5tA4aukJAGtIej7xD41OG/rbLwMfysw78j12ddbwxALa		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:36.737491+07	\N	\N	AUTO2000 Cikupa	SMGR
d9b8efdc-0f81-4778-a03f-496d3f7cf541	Adhara Edy Prabowo	adhara.edyprabowo@tso.astra.co.id	081279383337	$2a$10$so3S/R0dcbhTAnEz5XqSQuDLgSqhBnALpO6Buq94D8pJ6cbuwl3cq		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:36.802299+07	\N	\N	AUTO2000 Raja Basa	SMGR
1fe72333-7c37-4031-b1f6-b280585b03a1	Jimmy Hadiarto S.	jimmy.h.susanto@tso.astra.co.id	08121304760	$2a$10$s36NlwepJSX/7IV.se7xru6inyNxLO741BoVl1ArBG6eGtyzqUHv2		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:36.867458+07	\N	\N	AUTO2000 Garuda	SMGR
7c9f9514-9915-43fb-9929-dc5d2cd0efe0	Suparna	suparna@tso.astra.co.id	08123422000	$2a$10$QYnjSGfPThEUWLlYd1c8U.uPwSxrIYjTqWZLVtr.7hJ5qdZjIJca.		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:36.932717+07	\N	\N	AUTO2000 Pramuka	SMGR
ec3a4ef1-ca58-4218-a890-a44435b7b7d4	Slamet Sugiarto	slamet.sugiarto@tso.astra.co.id	081280189167	$2a$10$zwCELFFyODzJ6uVVTnpSxet.8RCLVcyYD.al4RCPOo3UNf5wf3OBi		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:36.996278+07	\N	\N	AUTO2000 Salemba	SMGR
4c4b4b78-31a4-4b44-93fa-065f81fe455f	Bungkus Suprapto	bungkus.suprapto@tso.astra.co.id	081646012000	$2a$10$YTw5Ba8VWPrflign.GmWWu44qn9ZV0OiDLY0gdGrWGUawWHwJE69y		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:37.06172+07	\N	\N	AUTO2000 Cempaka Putih	SMGR
f33492f6-d313-4c29-bfef-8375dcb72e7a	Elvana Oiro	elvana.oiro@tso.astra.co.id	0811100043	$2a$10$ZHH7WZuZNoLC9ovdZH73Vu8l6v76m1UOXfgyr732Dj13eNGHKzQe6		\N	\N	Regular	Ms.	AUTO2000	2024-12-16 14:27:37.127353+07	\N	\N	AUTO2000 P. Jayakarta	SMGR
7efad63d-2701-4071-be9e-d94c5f1d6f2a	Johnwen	johnwen@tso.astra.co.id	08161815457	$2a$10$jcNeb4WYaLbZjH2B/wYWSObtNZSJiPs1cTS6NmLLbTevVv.zcC9fu		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:37.19142+07	\N	\N	AUTO2000 Daan Mogot	SMGR
b3845bf7-2cc0-44ac-88cb-69b574899d0f	Fajar	fajar.bustomi@tso.astra.co.id	08161430589	$2a$10$Aqm93rOwMdEgKIDofKRo/uUCAFJ/cXiykMX8BfBkuRiw3N6BdRfjK		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:37.255841+07	\N	\N	AUTO2000 Puri Kembangan	SMGR
80e677fc-675d-4b1f-bb88-038602089c45	Hendra Leksmono	hendra.leksmono@tso.astra.co.id	0811814496	$2a$10$N.8.w21MJEepOH/yB7q3fu/1c4yeeLpQRX8OSUSY9Yt5IldmUFsQO		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:37.322397+07	\N	\N	AUTO2000 Kapuk	SMGR
8930cf7f-0f5d-4a1e-bd85-d605615e4b2a	Edwin Dwi Novianto	edwin.dwinovianto@tso.astra.co.id	082117386982	$2a$10$vq66zkZaY4xnPTnEUMRYQe.rh/e8QZ4G4n3GhUOEHv5dNiVQb8pPy		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:37.387105+07	\N	\N	AUTO2000 Permata Hijau	SMGR
7157c5d5-d522-4fd6-acca-cf5ffcb4d678	Suparman	suparman@tso.astra.co.id	0811618544	$2a$10$pUSmVqPNujEKLwAI0ZUYgOrHkdYAywe.Q2lUCC2vYvP93WI7kCL5m		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:37.45133+07	\N	\N	AUTO2000 Cikarang	SMGR
6f25ecec-3b12-415f-9b61-a0a177505be1	Rudy Iman Santoso	rudy.imans@tso.astra.co.id	089601902000	$2a$10$jRFaZHnHWCEKcRL8fso7g.Wb1bMBzPIoKumFo7GF8nu7g8fTrnKhG		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:37.514977+07	\N	\N	AUTO2000 Cikarang Utara	SMGR
76add587-e497-4637-ad36-25abadb717c1	Suratman	suratman.ths@tso.astra.co.id	081291462121	$2a$10$BSOSMAjqrnatt3f6qAegNOCHB8ue4m.EaSuPXtyrBa38jjeoMylXy		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:37.578594+07	\N	\N	AUTO2000 Bekasi Timur	SMGR
bec8b029-2ec2-4db8-b1e3-7225b63f5ca0	Ariopandji Mintardjo	ariopandji.mintardjo@tso.astra.co.id	087879219044	$2a$10$O.v26vcTVjYgFAJVsYE0kuEwIWyFbJnM1ejXHtCjOVx5DDz5G3Y3i		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:37.642294+07	\N	\N	AUTO2000 Bekasi Barat	SMGR
89824e16-69c6-4c01-b0cd-272c39bf3240	Wahono	wahono@tso.astra.co.id	08128032544	$2a$10$3Li1lruvFjDv0dQUdXLLPelpWPts7H5JbPUXHrHayQzd8FFawYOmm		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:37.705801+07	\N	\N	AUTO2000 Jatiasih	SMGR
57404ef1-b6fd-4956-86ef-c417e3c7be1d	Ahmad Azkia Romas	ahmad.azkia@tso.astra.co.id	08158958175	$2a$10$ovseeJ7vZGBRAhROprJjgOGYTRMdYE.q1erUOoABpBeREzQCTlHEO		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:37.770087+07	\N	\N	AUTO2000 Bogor Yasmin	SMGR
9c3ca4c1-e99e-4fa0-8f51-0c454dd0252a	Nicolas Toding	nicolas.toding@tso.astra.co.id	081384006557	$2a$10$GCP.S/EfFUEX059AcAOZf.d4cS3PNo7uv27RbT92QF6guOywrUQ9K		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:37.835152+07	\N	\N	AUTO2000 Cibinong	SMGR
7f70050e-bbb7-49c6-b7b0-531e5a86816b	Bambang Haryanto	bambang.haryanto@tso.astra.co.id	081802982000	$2a$10$DTbAMbvk77LCU7om9BnWW.o.pM8Ns7yVU.NjqNqPalFcBfMKKXyoS		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:37.900074+07	\N	\N	AUTO2000 Plaju	SMGR
9c3a14e8-9d6b-4f99-9d94-c4c91950733f	Mahmud Murad	m.murad@tso.astra.co.id	08117204649	$2a$10$5fSACogdLlGRUEKojWbdZOGkXpt3WgmtIQbFZNeL7pllhHSw8hfCC		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:37.965108+07	\N	\N	AUTO2000 Karawang	SMGR
cf9c8759-0582-4739-bbc5-0204795bccab	Kurniawan Herdiantoro	kurniawan.herdiantoro@tso.astra.co.id	082216243901	$2a$10$52Bj0VautlRnKJmkyiiQreHeRO.JRkQqSg4WKR6TXyEA45hUh1v9S		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:38.030423+07	\N	\N	AUTO2000 Cikampek	SMGR
cc8f52c4-43e1-4c46-96b5-3b3547ecfb63	Arie Ferdiansyah	arie.ferdiansyah@tso.astra.co.id	081617612000	$2a$10$n.H.Y67u/kRfbPQ4lRmhcOYytsoZSnY57zzXroV8EwM7gvWr5W4De		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:38.100632+07	\N	\N	AUTO2000 Purwakarta	SMGR
b354b9c7-3d98-41bc-b43d-c17dc96ec0f6	Cucu Nurjaman	cucu.nurjaman@tso.astra.co.id	081320795276	$2a$10$2hK4dZrOrTej8RtjMiu57eIUenWjA1qelCN8O2trlwvEbdItAG/LC		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:38.163589+07	\N	\N	AUTO2000 Pasteur	SMGR
024c6ac8-cd39-4d07-b954-33bc067b7150	Ken Eric	ken.eric@tso.astra.co.id	081281380094	$2a$10$aEavQnWZYaiJIDB6oyL3JOKGnfQkgXsOphwnKApPmN9GUgNYbMumK		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:38.230139+07	\N	\N	AUTO2000 Asia Afrika	SMGR
def10a61-cca5-412c-b06c-94640b0d5ee8	Adi Widiyanggodo	adi.widiyanggodo@tso.astra.co.id	082119984409	$2a$10$o24vtKNnLM7AY4yzhOtnJOSVsLhjDCnSjIYvNtCKSXYBYzdVUsgdK		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:38.294711+07	\N	\N	AUTO2000 Soekarno Hatta	SMGR
8f61ae1e-fb97-479e-9ce1-c888042b34bf	Aji Himawan	aji.himawan@tso.astra.co.id	085710414567	$2a$10$uv90FGdOjXHm6McLaFbf2ePtp/p1lmgZP7Pnylb.M9.kUbPIlRkLC		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:38.359333+07	\N	\N	AUTO2000 Grand Depok City	SMGR
5b257a1d-f5cf-4a2f-93c0-85d51067cf23	Muslim Djamil	muslim.djamil@tso.astra.co.id	08122146919	$2a$10$HXF5P0GjljP0wQLO0E3eH.tIpQuhj4ipADEtcRlaTsWIKu4.Jm.9C		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:38.423646+07	\N	\N	AUTO2000 Cibiru	SMGR
6109ed6d-2ce5-4f61-bd8f-649787d8ab2a	Agung Wahyu Rahmanto	agung.wahyurahmanto@tso.astra.co.id	081380804946	$2a$10$1XP/IB/L6qsV.0.ydiorOOBF3x9/BdBieubLAwiOBuGUSRNTeHYHi		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:38.487335+07	\N	\N	AUTO2000 Bandung Suci	SMGR
a6f13f12-8248-4a2e-ba37-1cb2cf08ee66	Joko Purwanto	joko.purwanto@tso.astra.co.id	08159914370	$2a$10$aLt8.gQNQFb4nlHp.soSye8YdLjdVZkM24NlWnMo8PIK0bxVlB22u		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:38.551473+07	\N	\N	AUTO2000 Cirebon	SMGR
a6a5db0f-7ff1-406d-9cbd-113d1270a5ea	Mochamad Arnis	mochamad.arnis@tso.astra.co.id	08121001766	$2a$10$A9wn8cyVT7srdIAsZTC9xuH6f/62s7gfPYD3HSKcnHKt3F.X6ICQO		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:38.619286+07	\N	\N	AUTO2000 Jatiwangi Majalengka	SMGR
5f391413-4850-44c7-ac04-62e5382356c4	Bahru Hendaya	bahru.hendaya@tso.astra.co.id	081284239000	$2a$10$U0vI6YESisa82QTNaiNIfuqGuOoBZSpo4JZMO.YiZMI1Rhn24LdFW		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:38.690181+07	\N	\N	AUTO2000 Sukabumi	SMGR
531c649c-85c5-4adf-8e18-746e8d0b5440	Dani Muhammad Sidik	dani.muhammadsidik@tso.astra.co.id	081394127357	$2a$10$YoMK9MKk8A6fJgXJkGDz4e70q4FbQGrD0ZvS1aKYZRGGQArxXhJgm		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:38.755737+07	\N	\N	AUTO2000 Indramayu	SMGR
eeed525f-3c17-4740-946c-db3cd33a25e2	Kabul Suwaskitho	kabul.suwaskitho@tso.astra.co.id	087855512000	$2a$10$iWSG3V1XM1Wh/g2MmhDKyuikIT9.aI51mVhHRlzLnGy9QWTIbd5iC		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:38.821761+07	\N	\N	AUTO2000 Kuningan	SMGR
f89739f8-f2c8-4bf1-b296-c2f162a8e6e8	Primaghany	primaghany@tso.astra.co.id	081291428023	$2a$10$Emkz4fnhPtAp7d3kfv6ynOLEMx8Gp3Mo9Az/eLMDYQOOHSWYSfQES		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:38.88729+07	\N	\N	AUTO2000 Radio Dalam	SMGR
57165409-fc21-45d9-9a6c-ea9ace7abc0d	I Ketut Sutena	ketut.sutena@tso.astra.co.id	08113445772	$2a$10$OVXLJm8rD3RDBjk9KgGoSOjqfVw34oT9QAOqGbvcFO1ukY2hiB1UG		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:38.950648+07	\N	\N	AUTO2000 Basuki Rachmat	SMGR
2f51d0e2-d924-4a9d-81c9-afa2375aab56	Hendy Surja S.	hendy.surja.setijawan@tso.astra.co.id	082112861863	$2a$10$AZ7fmGtKuJNyBhs.fZN7z.gyNE5/k5Pcud4pJZo/oaj7Cbu2fqD3y		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:39.013841+07	\N	\N	AUTO2000 A. Yani	SMGR
23b32f72-457e-4926-8dd7-80dc5699ae51	Kasiono	kasiono@tso.astra.co.id	081615178199	$2a$10$2/4lk6V1n1zttRofr3w6EemWiAUM82gPy40YKFoGvoA0apvkq3jke		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:39.077559+07	\N	\N	AUTO2000 Pecindilan	SMGR
32234978-238f-45ef-a149-cbe4d22230b1	Tony Kusharjono	tony.kusharjono@tso.astra.co.id	08155905080	$2a$10$r6/DGnvAr/QJ1qTr2RRhhu0eTzPSwYmrMHeeK.hlfeSoOcTNgYhZ2		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:39.141862+07	\N	\N	AUTO2000 Waru (Dyna Outlet)	SMGR
e88ff6ed-9801-4e02-b772-4d11c93f6b79	Rosa Setioko	rosa.setioko@tso.astra.co.id	081330770005	$2a$10$Hjubj/61hncR59MULN7.X.pJQZT5g3vLa5GMyjZ/BGz9sY6flbzKi		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:39.206233+07	\N	\N	AUTO2000 HR Mohammad	SMGR
2eb8205b-bbec-4e5b-a6b4-c11d8be8f7f5	Agus Hadiyarto	agus.hadiyarto@tso.astra.co.id	081336816875	$2a$10$gkM5j0VGPfwxiogXv0JFqOuz9Rbbn4rIJ4mFftMHl3q8U65PztsTW		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:39.270474+07	\N	\N	AUTO2000 Jemur sari	SMGR
95ca9707-54d5-47dd-b5f7-b94c9312a449	Brantas Manunggal W.	brantas.manunggal@tso.astra.co.id	08977777272	$2a$10$3Iu6fSAnkDwyjNWtuSUhJO3EwFX5ydShxSfIJ5MyX7aO8dvvae4sy		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:39.335341+07	\N	\N	AUTO2000 Kertajaya	SMGR
a7dc446f-0e47-4cd3-84c9-4392a578d902	Lutfi Kurniawan	lutfi.kurniawan@tso.astra.co.id	081219185758	$2a$10$ZA2kSjZxD.ozGvC/IY8va.rNT8U8kITK9nnpG3C3AwSOHV/iUT51K		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:39.399695+07	\N	\N	AUTO2000 Kenjeran	SMGR
87a30325-d5ff-489e-8dfc-b095d7baaf39	Muhammad Aziz	muhammad.aziz@tso.astra.co.id	081556633555	$2a$10$E2fIAJSMnM7H6HfC2dfEgOFPyv23jDC7RUhZEhrSVejdDA85II/vG		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:39.464178+07	\N	\N	AUTO2000 Wiyung	SMGR
6b25082e-d628-4af9-8e24-02b086ec5fc0	Kristanto Yuwono	kristanto.yuwono@tso.astra.co.id	08121740924	$2a$10$lr.zaaDhZrYT.sHnIMqQIuDrppHP070D3zZs6TNr/vDVCXJiNbmJm		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:39.529707+07	\N	\N	AUTO2000 Lenteng Agung	SMGR
ff00f879-b4f7-429d-8bb8-2185b6ca4733	Mohammad Muktafi	muhammad.muktafi@tso.astra.co.id	08179427734	$2a$10$b1zDxP.JGvgzHP.RFI/TEeUZPLfL8V0g3xreLUSueRM/Kqe6CJ8z6		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:39.597532+07	\N	\N	AUTO2000 Kediri	SMGR
e98ce821-65d3-4d48-b230-23df216c7c7b	Moch. Budi Prasetyo	moch.budi@tso.astra.co.id	08121745080	$2a$10$zmrk92KvwLHjBP3W9doI/eKP.b5qw1y9rcgkzVPrFke.oPADjhFuy		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:39.663715+07	\N	\N	AUTO2000 Kediri Suharmadji	SMGR
7e3ed866-4f12-47f6-b38a-fdb6b43b60cc	Yohannes Wilhelmus Luber Linthin	yohannes.linthin@tso.astra.co.id	085743573982	$2a$10$KxGXOzup6LVfMMTZQXQGd.KpYFCVo4Uyje7Gy76ifuXUA4Ww3eqSC		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:39.736097+07	\N	\N	AUTO2000 Banyuwangi	SMGR
b4b4a158-506b-4c7c-a244-f47f2a206ec7	Urul Rosad	urul.rosad@tso.astra.co.id	082140686540	$2a$10$artZkgpWB4PHNCvfh109DuGgq8qRBN2b/e1dokR25mlmH2Re7PaYO		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:39.799734+07	\N	\N	AUTO2000 Jember	SMGR
0e53feb6-1d8f-4fb1-b157-9de99a81c5a0	Dharma Arindra Dangkua	dharma.arindradangkua@tso.astra.co.id	085655229559	$2a$10$dE0hU7t78NrhOQezBYIbc.SM1n6Qu9Py4Y6xGTaGTR.A6u.tW.Kpa		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:39.86378+07	\N	\N	AUTO2000 Malang Soetoyo	SMGR
db2aa890-e8e4-4f6b-8e8d-3ad898ebed95	Ahmad Ali Ridloh	ahmad.aliridloh@tso.astra.co.id	085260058552	$2a$10$2FPKjFgmQtN43TmWbwl6Qessqpwhn05pfTToiOFEuKnY7wIvPFoNS		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:39.929342+07	\N	\N	AUTO2000 Malang Supriadi	SMGR
68a1233b-7714-4c4a-a5fb-4b724703faac	Buddy Sukmawan	buddy.sukmawan@tso.astra.co.id	083822238368	$2a$10$CT2Xall5J5r8UA.d.NQ1POPihiMbcIGvko4Tx3JBrpgU60nNbCPJu		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:39.993062+07	\N	\N	AUTO2000 Setiabudi	SMGR
a0eb24d5-7599-420a-8c02-b6cd09f4e986	Wawan Indrawan	wawan.indrawan@tso.astra.co.id	087815012000	$2a$10$I7kDLk.3h27WXSXOJtOXL.I83frk1hRaUP4kL/h0hNj0djYptwTW6		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:40.057499+07	\N	\N	AUTO2000 Manyar Gresik	SMGR
9c42e1f8-3bf4-43c6-a5a8-ccd3e9eb7a3a	Anggit Yuliartono Marsudi	anggit.yuliartonomarsudi@tso.astra.co.id	08122237823	$2a$10$8TMumpRAT0AxEu5fB6IT4udl60Rv0YR261gHYkDvZsqzodNicWque		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:40.12248+07	\N	\N	AUTO2000 Madiun	SMGR
af46d397-555d-477a-8a9d-acf0e231dd3e	Mokhamad Saroni	mokhamad.saroni@tso.astra.co.id	081333252000	$2a$10$x9aetzF4LOH.XIiPxsYljeoHJ/ikit8pQePiAS2qOxcDcdCtqltrK		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:40.188034+07	\N	\N	AUTO2000 Tulungagung	SMGR
27aca1d5-8772-4a37-841d-2bc3697131a2	Rajendra	rajendra@tso.astra.co.id 	081294045399	$2a$10$mmGQzaxVqZJkDYT0F1YdxeiM2Y5UzpulxuKe6iCWjbjiATMV7uLv2		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:40.253195+07	\N	\N	AUTO2000 Pasuruan	SMGR
8959d0d0-456c-4d0d-bc6e-2df002d1e6df	Nurfauzan	nurfauzan@tso.astra.co.id	085722344480	$2a$10$M7kfoX9bQitCXw4nd2kjS.hZGjJivHDqPGBhq48vE8j7wAasvkC5S		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:40.320376+07	\N	\N	AUTO2000 Jombang	SMGR
e48ea2e7-97f8-4dde-ad46-2a831f3c498c	Erwin Surianto	erwin.surianto@tso.astra.co.id	08562223325	$2a$10$6sFxcf/1qxS5n5NFuXpg1en9ZCEA3AiAYfjSENfEaCE.mI029B7B2		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:40.385187+07	\N	\N	AUTO2000 Denpasar	SMGR
f7c7ab1a-4eac-4c81-9710-b5202328c1e1	Eko Cahyohadi Marhaendoko	eko.cahyohadi@tso.astra.co.id	081317828519	$2a$10$O3vbYjyIPL8aGVU9S.eXYO85ii6HD9w7yAVAuBtvY9wH7aTk0SuTe		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:40.449533+07	\N	\N	AUTO2000 Sanur	SMGR
051785e3-ce08-4df4-b8af-f9856dd0c739	Andik Kurniawan	andik.kurniawan@tso.astra.co.id	085103475242	$2a$10$bSom7cemRrv665NyvebRLeTA37fPmpwCMtRsW5DIUKjVq/rIDP67e		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:40.514588+07	\N	\N	AUTO2000 Probolinggo	SMGR
122c7c63-b2c9-45ed-9f23-db76e553a406	Edy Purwanto	edy.purwanto@tso.astra.co.id	081330579202	$2a$10$fQqgH6n8vwu7XmBsH9ikW.zGbtNkUonUDInXELENXN6mO7r4IPdrW		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:40.578609+07	\N	\N	AUTO2000 Tabanan	SMGR
0d81839a-3922-4075-9ba6-c69c1b1bf6ea	Sudarto	sudarto@tso.astra.co.id	081361776628	$2a$10$rPyRugw/Bt/7aXt3XkCGq.Td7ckM.ncSoNwl80Jh2l2.POUKdySbW		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:40.641976+07	\N	\N	AUTO2000 Gatot Subroto	SMGR
4ae16c30-91a6-4843-83c0-44ddb49b4787	Timbul Siregar	timbul.siregar@tso.astra.co.id	081932458807	$2a$10$glIJwj6RNdYlK4DKHTnAaO8ggBW4mjkCxr5c3JgDXR6huHIp73hhm		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:40.706296+07	\N	\N	AUTO2000 Amplas	SMGR
cd425c63-00f1-484a-b0dc-b669429277a3	Taufik Hidayat	taufik.hidayat@tso.astra.co.id	08121898200	$2a$10$AFlULFg/hNzjzB82Fuuz6OE5UEwvr0zpoizu7i93Deh3VRQ0ns88e		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:40.770449+07	\N	\N	AUTO2000 Medan Marelan	SMGR
6ef764a3-1c41-486a-b68a-b66eeb2d6b42	Iwan Slamet Widodo	iwan.slamet@tso.astra.co.id	081219458674	$2a$10$ReFd6wsPUNsTAQa/ojLNO.HT69kAyA16LnlmMBNb/GbsQ10WmE0nK		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:40.835475+07	\N	\N	AUTO2000 Binjai	SMGR
a5b5c6d5-f66a-430a-99d6-4a4639cfa363	Zulfahmi Tanziel	zulfahmi.tanziel@tso.astra.co.id	081360982000	$2a$10$/CCzPKNq4RBcMusuzKXJl.O1u0Gv49TV3p2GMQDR8ee9QRgncscM.		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:40.900072+07	\N	\N	AUTO2000 Tanjung Morawa	SMGR
9e30c60f-0ecc-4434-9110-053d5cbf592f	Teddy Ekatamto	teddy.ekatamto@tso.astra.co.id	081382621562	$2a$10$sXnByi93xajyVR8TZ0m1OuDKdMY8LVrLxNU5hVhWfut9s3HVTjDFC		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:40.964475+07	\N	\N	AUTO2000 Rantauprapat	SMGR
1cfd7052-e196-400e-92f8-0a28c2255bc6	Heru Dirgono	heru.dirgono@tso.astra.co.id	08128073808	$2a$10$5EA276/jEeZuj5tmPnu4M.rHkFTWBNSC/iEkdgPQbz5fFK2i92DyO		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:41.03245+07	\N	\N	AUTO2000 Kisaran	SMGR
7b89f981-7f4d-4fe3-9939-5aaf2fd52f54	Danang Pinandhitio	danang.pinandhitio@tso.astra.co.id	085771746000	$2a$10$uNr12PKeTwyDQLIT5MVcmena7xic42jHTox5Aw9sd9W9PEcV9gCGi		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:41.096661+07	\N	\N	AUTO2000 By Pass Padang	SMGR
7de600d0-bfef-4b53-94c1-69923d09fb79	Apri Yosnaldi	apri.yosnaldi@tso.astra.co.id	085280150192	$2a$10$kiroi2NKbCu.KY4j2gLGVuB82ZAA.jaBxMRkQluQ5YOPiGEX9RhSu		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:41.163773+07	\N	\N	AUTO2000 Bukit Tinggi	SMGR
3e82f6b0-ca73-447f-8142-2bbe9135293a	Suharno	suharno@tso.astra.co.id	08128142576	$2a$10$tZQPJFBhZLGtb6NyD/xD2ev4LqrkUpFyIgGT6xHfolUfb6.EVzxzC		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:41.230475+07	\N	\N	AUTO2000 Raden Intan	SMGR
21c34cf1-3c59-4dc4-b081-90ddc928150d	Nurrahman Adi Saputra	nurrahman.adi@tso.astra.co.id	087867262685	$2a$10$IrgbSMN9e9/9h70mZSdAceZpgiFAWnPh0MuKYQChIc6ppOkPVo8Q.		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:41.299158+07	\N	\N	AUTO2000 Sisingamangaraja	SMGR
6af25ad1-a02e-467d-baa4-753df558499e	Muhamad Mulyadi	muhamad.mulyadi@tso.astra.co.id	085778491954	$2a$10$7382Tw4CWpQEfvE4cGYjMek53YgSmP9qPr7CmpT.d9LmoqID5IeFq		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:41.363393+07	\N	\N	AUTO2000 Tulang Bawang	SMGR
286aca98-59ed-4ae6-b2ce-170271288b2d	Hendri Hartono	hendry.hartono@tso.astra.co.id	08127866314	$2a$10$AtBNTeUGvRNNUA86P9CE..Yue4Ieohk8LvtOHPL5mbYHBqKr4gCOy		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:41.428265+07	\N	\N	AUTO2000 Way Halim	SMGR
a31dab19-fa1c-4b70-9f08-c32e4d9b6122	Samsudin	samsudin@tso.astra.co.id	081298084224	$2a$10$mFGZAIhGNheIrVm4aJT03e6/8ygB4.uOPyH18XZlqXV9lTwcIQN5i		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:41.493279+07	\N	\N	AUTO2000 Kotabumi	SMGR
af3f6647-6058-47b8-8c9f-9654d7a80dd8	Suryadi	suryadi1@tso.astra.co.id	081379909179	$2a$10$o.BegIWng3ima4gxlKaptu5AbEoYnfrQ5bUss5VyYfrLW71QyJywG		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:41.557628+07	\N	\N	AUTO2000 Kalianda	SMGR
9497466d-a6a2-484d-a9bc-2f41ea225f57	Ahmad Wirajaya	ahmad.wirajaya@tso.astra.co.id	081297672000	$2a$10$/TbDGPyD.WSj.8rUrX4ADeARwhQCTQATdQSoe//reIACQOT2bkxve		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:41.621103+07	\N	\N	AUTO2000 Tanjung Api-Api	SMGR
365fa913-eefa-4359-8fba-b6f5423976c1	Tigor Prima Sitompul	tigor.primasitompul@tso.astra.co.id	081296025055	$2a$10$cdJuY4GZnjHn1fE8tigqKeMlN2TdtWsxrcv1TDrvGrgujTuwC4Vn6		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:41.685845+07	\N	\N	AUTO2000 Baturaja	SMGR
16f6cce4-cb12-46f8-838c-1c0ea719f497	Aris Priyanto	aris.priyanto@tso.astra.co.id	083856162000	$2a$10$lWmNVc66IGxL4FC7B9LFr.6BY/riAqhZ13IHroGl/cLdDGYXbW9Ge		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:41.748796+07	\N	\N	AUTO2000 Singosari	SMGR
31a7a139-e007-4668-95f5-39ff46fdf6c8	Agung Budiwicaksana Arya Pradana	agung.budiwicaksanaarya@tso.astra.co.id	081280670046	$2a$10$5lxujlWOi8adZLVRU6VowO7p7Gj7W3JidZTImloAdNqb.2zR5eiWu		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:41.812271+07	\N	\N	AUTO2000 Balikpapan Sudirman	SMGR
5951c80c-ce0b-4b51-b588-efe915e179bd	Tommy Budi Utama	tommy.budi@tso.astra.co.id	081585220122	$2a$10$yIAhInIOzZB2TnUkWsThAesJCH1e5QoZl7DcYt93xilfa9ImQWrRG		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:41.87768+07	\N	\N	AUTO2000 Balikpapan MT Haryono	SMGR
65cdfe8b-c170-46d8-bf55-c6acc5636e1b	Bachtiar Rachman	bachtiar.rachman@tso.astra.co.id	085646256636	$2a$10$LJJ3nJFbx32OOM1.C/xa9eqF0sZ8zEW5qDXp5z1l0VsxGDqk2AhP6		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:41.942036+07	\N	\N	AUTO2000 Samarinda	SMGR
f1e24b77-b5d6-4a39-8266-10ad00f71d5a	Alfian Yogo Pambudi	alfian.yogopambudi@tso.astra.co.id	081328789252	$2a$10$D4rFbCRTp9jXsDtM/27cpeHXg1u.GBqQSeSWwI0wGp4yLFNcBVsrO		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:42.0062+07	\N	\N	AUTO2000 Bontang	SMGR
8a1db11b-6011-4b9b-9875-c8cab72c2b9b	Jaka Mulyadi	jaka.mulyadi@tso.astra.co.id	082120158348	$2a$10$mlDLx9jtJeDuW5C91KTMve.tR3EvjCWGIPdtiJUwiT9zU.oryh9vK		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:42.071612+07	\N	\N	AUTO2000 Sangatta	SMGR
4e2ad2d4-b99d-48db-a169-9991c4417924	Nurtah Waji Ribut A.	nurtah.waji@tso.astra.co.id	081233771121	$2a$10$4mWR73kY51ZP9Ax1wgjVtunMPkIJgYHVOG43xY7Yx6gMr9LLsuG1u		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:42.1356+07	\N	\N	AUTO2000 Tenggarong	SMGR
92e9f265-bdd2-4e37-bbff-47edf1ae8cf5	Subagyo	subagyo@tso.astra.co.id	0812 9439 439	$2a$10$fvaKBtMFCCH.0U1./iAL9usl4kHXVzX7ZCgdraUPNfW/by4uX4r1W		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:42.200482+07	\N	\N	AUTO2000 Ahmad Yani Banjarmasin	SMGR
e8a62547-34dc-4e2b-9948-5348c0c8b2bc	Jonathan Felix Pratama	jonathan.pratama@tso.astra.co.id	085720083915	$2a$10$zBEvEwFJIf4sMuoEGswS9uFO8RLHo2VLEHe5frUtGFtUDarpTucfm		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:42.264643+07	\N	\N	AUTO2000 Supadio Pontianak	SMGR
fb69cc9e-c2d5-4a87-a2e9-fcc9bc576124	Pandu Kurniawan	ac5P2eVZdhxZy9T@g.toyotadealerconvention.com	351245	$2a$10$OQDxZ9wTKjScZgur5EQFIuCD1xbIb/NSJJLkNp.Q8.nRHpQ4Llve6		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:42.329845+07	\N	\N	AUTO2000 Bogor Siliwangi	SMGR
1592625f-242f-406f-8cfb-f89a9b9bf6b9	Sm Veteran	4gPDEaJANmVzJ6R@g.toyotadealerconvention.com	581764	$2a$10$DVHFWnbzcQ8LMreTdWLl2.AkhBLYF/HLWe/6zPOPAxTPdCVecZ1Da		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:42.39742+07	\N	\N	AUTO2000 Veteran	SMGR
86c75642-a0c0-4ce3-8fec-528f640f01c7	Mochammad Firmansyah	xteaGI1NZndY71n@g.toyotadealerconvention.com	889183	$2a$10$978KQMaUTslMkhqHPytfjOrsnkOLxo6xtxE.ggu.V7GdEH2Ag0S2e		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:42.463836+07	\N	\N	AUTO2000 Wahid Hasyim	SMGR
4e2281c4-120a-4e5f-b0f5-d178440853f5	Bambang Sulistiyanto	bambang.sulistiyanto@tso.astra.co.id	087772494909	$2a$10$lysr3hLJvbaYUSftQs0Cg.jFHl2Qq/J7v5OuOQVj6Qra0/FR9Ytqe		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:42.529759+07	\N	\N	AUTO2000 Ciledug (BP)	SMBP
41ecd501-57dd-4bee-9b6e-b6009b1e3ccd	Erwin Tubun H	erwin.tubun@tso.astra.co.id	08161373856	$2a$10$IX.31nqpOuFyZgWEcNUFbevf02bmhViJcqDU7LqQZe8EWF26t1rnm		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:42.593897+07	\N	\N	AUTO2000 Sunter	SMBP
36b2c2f2-6de6-44e0-acf5-8b03dc891220	Harmanto Tri Wibowo	hermanto.tri.wibowo@tso.astra.co.id	081933252000	$2a$10$i/jmSdqOGZTHon/6kaxyPe5paXsDzwwaRZzXfDCmjNJ58RB5.ZN7S		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:42.658983+07	\N	\N	AUTO2000 Bekasi Timur	SMBP
446f02d0-22b2-43d4-a00b-57dd6d8b297e	Yanto Rudianto	yanto.rudianto@tso.astra.co.id	081316907372	$2a$10$GlpVP7b81551IDmZNxvHIeihzcyRcSz1TSpx5cBtsZnea7ettPmhC		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:42.723876+07	\N	\N	AUTO2000 Bogor Yasmin	SMBP
723009bf-7a1f-4afb-a541-4d5647bf0f2c	Iwan Setiawan	iwan.setiawan1@tso.astra.co.id	081319436223	$2a$10$e0nq1wFq3Rfp95zuDAaequZp5Mih9BL2XcdAe0ycLHhyqzMIBJCz6		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:42.788817+07	\N	\N	AUTO2000 Karawang	SMBP
d05c9c87-3edf-48bc-ae4e-e874d559751c	Purwanto	purwanto9063@tso.astra.co.id	081332820555	$2a$10$DzhfWhYrQGtJgWp4cmiKVu14xV8xn6DQJvlsWP4RyAzpRRokCkuN2		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:42.854212+07	\N	\N	AUTO2000 Cibiru	SMBP
aedd768e-80aa-445d-8c95-c48a7bb17737	Totok Trilaksono	totok.trilaksono@tso.astra.co.id	08155008675	$2a$10$hF2gjt1dYy1CesxzkDivj.j9Qmbc6JpGGIKCWSoMN5BVWKAxI5ZCK		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:42.920489+07	\N	\N	AUTO2000 Kenjeran	SMBP
5ba3b793-0dc8-49d0-809a-6e5e4337f580	Pronanda Sultan	pronanda.sultan@tso.astra.co.id	085228750048	$2a$10$I4S.Q53ilkHeRe81n910ue5Z7eEqNbAaf3/buxmPretCgDu9fLpla		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:42.984729+07	\N	\N	AUTO2000 Amplas	SMBP
7dd8a4e4-f736-4a37-a024-6d7db789c49a	Wahju Teguh Prajitno	wahju.teguh@tso.astra.co.id	08151814079	$2a$10$2MpXZy0G4DjUKgYMdBEyn.1zoh1FOmLp1naNurVPna9xldtn6zlJi		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:43.04915+07	\N	\N	AUTO2000 Balikpapan BP	SMBP
94e89add-f32b-4bd3-a4b7-4f9706c014f5	Abdul Rahman	abdul.rahman@tso.astra.co.id	08128323050	$2a$10$cBaGCMmW3FuJ6B6VCRL/.epCX4FlbKCwUdRJ/1GiNlcuHmrY9Jcxu		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:43.11357+07	\N	\N	AUTO2000 Pondok Jagung	SMBP
b867b704-e5b4-44d7-9276-aa22b0c5be38	Irmansyah	irmansyah@tso.astra.co.id	08129234384	$2a$10$45Uv7uOAbh/q29kGzrO6e.Khd0SOg8fbkhJGVt6jaEp56/.jt9YZi		\N	\N	Regular	Mr.	AUTO2000	2024-12-16 14:27:43.179897+07	\N	\N	AUTO2000 Tuban	SMBP
b518d705-b08d-4784-979e-78ddc0d00b11	Antoni Hardja	kacab@budijaya-toyota.com	08122147615	$2a$10$xNTaA5EqMD8aA3.z8.phuOE5jDJeknk2MD6hv52GdPggqI5rW0ODC		\N	\N	Regular	Mr.	BUDI JAYA	2024-12-16 14:27:43.245323+07	\N	\N	Budi Jaya Mobilindo	BM
64e8a1f8-809d-4ff7-b369-774501f25d25	Ujang Suryana	kabeng@budijaya-toyota.com	085862750104	$2a$10$2FooWlqflAbmCrfi1wqsA./Pd9EgBfBnuQ4wN93TeZ.iMP9VwfAGS		\N	\N	Regular	Mr.	BUDI JAYA	2024-12-16 14:27:43.310194+07	\N	\N	Budi Jaya Mobilindo	SMGR
bbaca30a-7dfe-4c49-b08b-e9a40463092e	Iwan Hardjanto	gapur263@yahoo.co.id	081224786003	$2a$10$UVJbJBjqi9D8xm8MgguZqeYZTdiZsJgPpJZBFyuFo9G504rNs2D6O		\N	\N	VIP	Mr.	BUDI JAYA 	2024-12-16 14:27:43.374782+07	\N	\N		Director
4c17aeea-0eb9-42ab-ad34-ce877c0df8f1	Afriano Nadianto	peiwDmf0HM5mvB7@g.toyotadealerconvention.com	382791	$2a$10$qQQgekT0cOYiJpYgfY0hzew.n8VFY0tmcU6DlsANy4RFV.tHi0b1q		\N	\N	VIP	Mr.	DAYA TOYOTA	2024-12-16 14:27:43.439294+07	\N	\N		Director
a51ee099-37ed-499b-a01d-84a6eb8c9d1e	Intan Khairul Rizal	khairulrizal.toyota@gmail.com	081213133666	$2a$10$aw91vHNIw9Ri5s69DclJ4uKBGMCBBkG.NmR379L0ZBkevNVsTQf9O		\N	\N	Regular	Mr.	DAYA TOYOTA	2024-12-16 14:27:43.504073+07	\N	\N	Daya Toyota Cakung	BM
77e41a0a-486c-4df9-b0d4-f91b6c99bc00	Teguh Andriyanto	datakontakteguh@gmail.com	08129660137	$2a$10$1PjsZAaMgfkmuXKIi54xROTCHiQoE3qrVOpgsWwqU4qTY/U8bAOTe		\N	\N	Regular	Mr.	DAYA TOYOTA	2024-12-16 14:27:43.56893+07	\N	\N	Daya Toyota Bekasi	BM
1c78eacf-ff04-4eb3-b123-4bebb47ae19b	Syahril	syahril08871@gmail.com	081280953703	$2a$10$./qgcpKve90KneB8.WacAu1j3wxT6RJOlPiNsbFJisMtVYSTZnqLG		\N	\N	Regular	Mr.	DAYA TOYOTA	2024-12-16 14:27:43.632294+07	\N	\N	Daya Toyota Cakung	SMGR
63378771-653d-4eb1-bb5a-5e35f67c5f68	Wendy Chayadi	wendy.chayadi@gmail.com	085285465256	$2a$10$Agm7O1hO5gI9XQ9M0Qslpu.aM7kuJOytz6KXJMqTuFFz6OSmIV5/S		\N	\N	Regular	Mr.	DAYA TOYOTA	2024-12-16 14:27:43.695938+07	\N	\N	Daya Toyota Bekasi	SMGR
559aa14a-8e6e-4756-80f0-57a83bb4b89d	Leman Boediman		0811606228	$2a$10$JFAXiznfTtiJsw8qmPy9MOD4XOFpgzSE/j.eVhnISb83ke25pnhyq		\N	\N	VIP	Mr.	DELTAMAS	2024-12-16 14:27:43.761027+07	\N	\N		Director
2f2c7198-7fb7-44fd-a56d-e1e3012bcedf	Nicholas Boediman	nicholas.boediman@hotmail.com	082163138523	$2a$10$WOhSM25RCDfXBPA7bsOJdOan4rnk805IOqLpGwdaan9y1jck.FGy2		\N	\N	Regular	Mr.	DELTAMAS	2024-12-16 14:27:43.826307+07	\N	\N	Deltamas Surya Indah Mulia	BM
32ec05f3-032f-47d2-9ea6-39c02cd57787	Poniman	ponimanman11@yahoo.co.id	085297768116	$2a$10$YQthL0bb3CzXzbGXNLmwXuc07ZIhDC4MEOplRtrp70YcUJLXflEyK		\N	\N	Regular	Mr.	DELTAMAS	2024-12-16 14:27:43.891124+07	\N	\N	Deltamas Surya Indah Mulia	SMGR
9107510f-8fce-4663-ab7d-f23850643ce2	Syahrul	pxOvsXxuuq6LAkR@g.toyotadealerconvention.com	839299	$2a$10$PmNw38cOEAVNxx9sy6e46edwxy0DgclAQd25co2UOb007.j7GBhQq		\N	\N	Regular	Mr.	DELTAMAS	2024-12-16 14:27:43.95599+07	\N	\N	Deltamas SM Raja	SMGR
b7b0aff4-34fb-46c5-a24c-5cd82e7851ba	Alamin Rosa	wQ6J0Bke2t64VIm@g.toyotadealerconvention.com	245731	$2a$10$tVpIRT8QYDoqhrktrfKqfepE/DiaR2UhsseloK6JF7RAedXrla0US		\N	\N	Regular	Mr.	DELTAMAS	2024-12-16 14:27:44.021056+07	\N	\N	Deltamas SM Raja	SMBP
42654c33-ebde-483c-8c64-ec42f0080465	Faozi Muhammad	fouzi@duniabarusa.co.id	0811610279	$2a$10$Dhjhcjq0mQ4Zfc5GACjs6.LSnxwklO.3hpmwlxPrgXaIBmo6d.Kk.		\N	\N	VIP	Mr.	DUNIA BARUSA	2024-12-16 14:27:44.085908+07	\N	\N		President Director
8d95192f-661a-4919-b614-a370a8fc90b5	Afriady Muhammad	afriady@duniabarusa.co.id	08116800800	$2a$10$95SlgskIZqdohgoDz4TTguXEiLwEkCq8b0KggkWsi/C6h1ZTzwDAO		\N	\N	VIP	Mr.	DUNIA BARUSA	2024-12-16 14:27:44.150601+07	\N	\N		Operational Director
2ff2f526-6f84-45a2-b2ba-374d61aa3a82	Jufri Muhammad	Rr3iQRHt0VcECJw@g.toyotadealerconvention.com	245810	$2a$10$1xRcNYPjz4bTk/6I1DaYI.59Q/434CMEzjy9ih2BV.sweTbwLUQPy		\N	\N	VIP	Mr.	DUNIA BARUSA	2024-12-16 14:27:44.214154+07	\N	\N		Marketing Director
7624c5c4-cbd9-42cc-bbb9-281e82c95875	Azhar	azhar@duniabarusa.co.id	08126998986	$2a$10$PKDbUisu6Som3bF/UUcGw.JE290QY0Q.zY3gfZn3VvEIk5Mff79ii		\N	\N	Regular	Mr.	DUNIA BARUSA	2024-12-16 14:27:44.278849+07	\N	\N		Operation Manager
fa906e66-73d9-4cc3-bc64-33489f53cfa7	Agus Purnawan	agus.purnawan@duniabarusa.co.id	08116869191	$2a$10$teUFwcZ1gxgmN/h.kIeB/ui.aHynOFqcCYZh2jJMnIOvW0SRCOxKC		\N	\N	Regular	Mr.	DUNIA BARUSA	2024-12-16 14:27:44.343589+07	\N	\N		Service Operation Manager
b7f60617-38bc-47a9-827d-056917daec8c	Fakrul Razi	fakrulrazi@duniabarusa.co.id	085217505311	$2a$10$JyZ7RUlyOW4tz7CTmRG6yu2bLzfTwhxFMv8KDCx9RtFj54AlrSjQe		\N	\N	Regular	Mr.	DUNIA BARUSA	2024-12-16 14:27:44.408816+07	\N	\N	Dunia Barusa Lhokseumawe	BM
fd12d29a-7fcf-4cbc-ae63-802ad80fabb6	Abdul Rasyid S	abdul.rasyid@duniabarusa.co.id	082223344453	$2a$10$7XCvtBVJxoRZHu41hs0cL.R2lWMdmc8ItITvA9pXi9d.2nKBhd.I.		\N	\N	Regular	Mr.	DUNIA BARUSA	2024-12-16 14:27:44.473987+07	\N	\N	Dunia Barusa Meulaboh	BM
17bbffc5-0c26-4a97-ac85-4ec083ad0b9c	Sahnan Safri Siregar	kabeng.btj@duniabarusa.co.id	081360685961	$2a$10$9YyorxHIVKXYrMdsIiSyNuhncrfiBW8prckded7PXPD11V2OQmLmK		\N	\N	Regular	Mr.	DUNIA BARUSA	2024-12-16 14:27:44.53892+07	\N	\N	Dunia Barusa Banda Aceh	SMGR
950b96fe-6dd4-472b-b08e-62132eafb90b	Saiful Anwar	kabeng.lsw@duniabarusa.co.id	08116789070	$2a$10$D5dpVFuqAHGcuYww5j3zDOwjlQwJYUlN0g8WPIO2Ri368DdUKYo96		\N	\N	Regular	Mr.	DUNIA BARUSA	2024-12-16 14:27:44.604427+07	\N	\N	Dunia Barusa Lhokseumawe	SMGR
487094db-6f7c-4653-836f-e066d77d4b23	Rizal Amri	kabeng.mbo@duniabarusa.co.id	082236588012	$2a$10$QamQJ3GpwDLOUnCJ95lGIejLTCCEUOL3WZfLeR4NunhLBD5c4sWKi		\N	\N	Regular	Mr.	DUNIA BARUSA	2024-12-16 14:27:44.669243+07	\N	\N	Dunia Barusa Meulaboh	SMGR
9eb02fa2-96c6-4bf1-8f6e-f007bfd15ac4	Khairul Azmi	bp.btj@duniabarusa.co.id	081362388203	$2a$10$xEhD2ohOPmfA96wRZjCvEOgMlxjX7uxehW8q9u34DSKhAvG5KvPRq		\N	\N	Regular	Mr.	DUNIA BARUSA	2024-12-16 14:27:44.734392+07	\N	\N	Dunia Barusa Banda Aceh	SMBP
d349fee7-c7f8-482f-ba8f-5e3cc26c09ce	Unang Suryanto	bm@toyotadutacendana.com	08129771928	$2a$10$h8yefjAk2BpP/g1ZPNtiAuSaG.7h4SMcM5YBOpb6IZlJ9qOV5Qlt2		\N	\N	Regular	Mr.	DUTA CENDANA	2024-12-16 14:27:44.799833+07	\N	\N	Duta Cendana Mobilindo	BM
064bdc55-eb9d-482b-b780-285ac8fd2ed7	Nanang Murdjono	sm@toyotadutacendana.com	085717155729	$2a$10$7CMvMaDmQE0LUOlNoxH9veWv5pKsKXMN9csWdUo4SG3qhUMx0oIga		\N	\N	Regular	Mr.	DUTA CENDANA	2024-12-16 14:27:44.863961+07	\N	\N	Duta Cendana Mobilindo	SMGR
e73cd544-f702-4b66-bfeb-6bf0395579e0	Johny Sopandi	9NjLNFfF01VICej@g.toyotadealerconvention.com	857574	$2a$10$MTCpNJqD6nQK6tMKTQfp5.a83SaBDieKEJbrkeEVF9EHU5X8SK7WW		\N	\N	VIP	Mr.	DUTA CENDANA 	2024-12-16 14:27:44.931907+07	\N	\N		Director
0131056e-685e-4956-b294-eecb44576a4e	S.A. Lunarso	lunarso@serbamulia.co.id	081347887888	$2a$10$qDdqzusbGFDMg4NfmvgK6ePbYbtEZlPfnlMlIyJzNGL7SMbrPpYh2		\N	\N	VIP	Mr.	GRAHA TOYOTA	2024-12-16 14:27:44.996824+07	\N	\N		Director
4f57e30a-0513-42a3-baa7-37a9b799155b	Tatuk Hendrasmono	thendrasmono@grahatoyota.co.id	081354694516	$2a$10$NVzIhnP/VHZykgbCXRjkBOESDfgTTFXNt3KwjdQc29czyDR4R5kki		\N	\N	Regular	Mr.	GRAHA TOYOTA	2024-12-16 14:27:45.064195+07	\N	\N	Graha Toyota Samarinda	BM
184749eb-db57-495f-baae-c0e558d39686	Dimas Sandi Saputra	gCPhZyzGs3Wimse@g.toyotadealerconvention.com	256740	$2a$10$maStR3fQuGk9r7SB9iJBu.rpgClQtsoRp7avcGLKv0va3q2x7Q/le		\N	\N	Regular	Mr.	GRAHA TOYOTA	2024-12-16 14:27:45.130414+07	\N	\N	Graha Toyota Samarinda	SMGR
2f4726dc-b497-483e-abb3-4720c2a08fdb	Edward D Lontoh	edward@hasjrat.co.id	081310614080	$2a$10$FQHHEvCtUNXWURy9rd9L3OFxjHvflbX.B2jEbkf1uuWxgncxFdJzC		\N	\N	VIP	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:45.195489+07	\N	\N		President Director
bb92788b-8314-4547-b34e-ffb889d4e1ac	Roy Tandaju	roy@hasjrat.co.id	081290930503	$2a$10$nn5ufxnZ10DOzBdApyAtse8TQmfOQausnVQCVRTmmo3vl9JpK6cxi		\N	\N	VIP	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:45.260447+07	\N	\N		Vice President Director
33631fee-5d25-49a6-ac0d-c37a397e68f7	Melanie L. Lontoh	melanie.lontoh@hasjrat.co.id	081318134942	$2a$10$GiTIyFZMD7jY4ou9CJshVu2dBfq.m3Si2q4/zCtoLJeJsGA3VdETO		\N	\N	VIP	Ms.	HASJRAT TOYOTA	2024-12-16 14:27:45.324429+07	\N	\N		Operation Director
96c3474b-6d08-40b9-82c3-bdd3c21932b6	Hulman Sitorus	hulman@hasjrat.co.id	08128886110	$2a$10$CMevnVuWyXE/5aWIPWxEyuk/UQqMVd.N./7C/cRh.CMpTp4rffZ.G		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:45.388751+07	\N	\N		Marketing DH
54b92b2f-26e9-4a09-b2dd-90d6783a3469	Benny Karundeng	bennyk@hasjrat.co.id	081286281578	$2a$10$B3WQDsDggpjS8wB3C8LVa.9xUFub2eylM6ZpOYsZx5d6iZ.80uRIe		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:45.453823+07	\N	\N		After Sales DH
93e14346-c5de-4022-8469-ea0932f58204	Benny Be	benny.be@hasjrat.co.id	08119888089	$2a$10$Yo.BgQlc.hVw4gR.muDQLOfcr/dfgxxHmorVUapEpvtGpH.mSVYii		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:45.518114+07	\N	\N		Operation Manager
6fc71982-623c-4489-922d-5d600e155c1b	Agustinus Sirait	agustinus.sirait@hasjrat.co.id	08138038941	$2a$10$Yf1cUC9mhoBvCybNNeix.e5e4b2/lX/7fR1O/fog6NEp63XY4.Nzm		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:45.58162+07	\N	\N		Fleet & Sales Operation DpH
fb033c14-231e-4db0-904f-72b909d2856c	B. Ellia Perangin Angin	bena.elia@hasjrat.co.id	082125888734	$2a$10$FX5IevdFEcHL/fpe66zXqunJdKDSMYsFeA7tLsgqFUaYC/uDk/nlO		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:45.645761+07	\N	\N		Parts DpH
1a5f4cb4-4d7b-41eb-813a-eaa4395ab99b	Dharma Tamuntuan	dharma@hasjrat.co.id	08114500333	$2a$10$QRBpZz4o/bpH0a2Ah6db7uhNWvn9//uRu1Rk0rOjBw9sh4s0BVf7e		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:45.709159+07	\N	\N		Service Operation DpH
5019e153-2b59-4a22-bf65-ff70b2c63ed3	Juliadri	juliadri@hasjrat.co.id	085339731991	$2a$10$6Aow7YYjvY23SNO/DMwzv.oYoihfs5ojwbDkZyLMT3kjGob29xfAW		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:45.772821+07	\N	\N		Customer Relations & Network Development DpH
e581b43b-6e07-4dd4-beea-e790b1d11f93	Jones Tairas	jones.tairas@hasjrat.co.id	08124200203	$2a$10$dfL7xhRWaqSZ25OTShbrOutH4gZOMHADfKY.aY.N3rYhPr2o69tNy		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:45.837551+07	\N	\N		Kaizen DpH
e158ad84-193a-4d62-a7ad-d58ccaaaaceb	Kemas Ody	fFezZgfbKkjN6aZ@g.toyotadealerconvention.com	910284	$2a$10$Y2c2CWehCv.xG11uhiuMt..rEK8lC1oSQ4NA4maKZnvb53B2aUS8m		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:45.902614+07	\N	\N		Communication & Digital Marketing DpH
056445ac-be16-41c2-a78c-2e6f31a70ecf	Abdul Dhaman	5mdMJgGfSLO5HQC@g.toyotadealerconvention.com	972634	$2a$10$FCcr2D/Y7KuOIE1M1fNdbOmp7dpNC9BCHG/6F3v6G.c018Fhj/3qm		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:45.967702+07	\N	\N		Sales Area 
3a12c101-004b-4f6f-bb61-f04b408a1422	John Making	Vdf3V8jnouut9Tv@g.toyotadealerconvention.com	731475	$2a$10$/BerGGpdWexa5smvwWugVOHQr94i4i/a4S5Ip6yz/7dSejCZcxcIe		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:46.035524+07	\N	\N		TTC Head
1d8f3507-a013-4eb6-bb7c-8cb51a288ebb	Reidy Muhammad	DQYsx7p2NykEFfa@g.toyotadealerconvention.com	370401	$2a$10$nk1.0KOjnHQkqSkybkUUD.sSfaXYfLKiEZit7UgFztjec1QGT0Kty		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:46.100707+07	\N	\N		Used Car
db036aff-7f4f-47e9-91c3-5017a9547e9e	Adil Abdul Azis	HzYUjX9rXD6WKIF@g.toyotadealerconvention.com	613297	$2a$10$XSe8O6p9TjlJtCpYNX79jur6.MsdP8n00vIfaahI4Hdif8NkwIqra		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:46.165304+07	\N	\N		Vehicle Sales DpH
3fd9716a-aaeb-4828-bda0-0f392ef2d4f3	Anita Kartika	hU8cOI0eNWO5x5H@g.toyotadealerconvention.com	158002	$2a$10$GKbYvvAdRt4dSYZOEpRY7uLeM8O9y6rNOXiSTKPd7wKe8DoeNQ5v.		\N	\N	Regular	Ms.	HASJRAT TOYOTA	2024-12-16 14:27:46.230506+07	\N	\N		Pricing & GSO DpH
317e273e-e77a-4537-b9ba-a4a0dcd1a429	Nikolas Harold Kansil	harold@hasjrat.co.id	08124309172	$2a$10$vBUwX3wAfctQCXX1Iqzq/uX190VhPafRllFeQ649.s4FzFAZjfWJW		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:46.296432+07	\N	\N	Hasjrat Toyota Manado Sudirman	BM
00438452-13dd-4660-8afd-6d0a3f445543	Hemsy Tendean	hemsy.tendean@hasjrat.co.id	081340145806	$2a$10$PeJmpcGZOZEHNH0wXVyxlO5hcJYs8YcYQNAbHy9at6UU2oA9n8qim		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:46.363293+07	\N	\N	Hasjrat Toyota Manado Tendean	BM
de261871-30ee-4a1c-81fa-14d99cdc1477	Lilis Matali	lilis@hasjrat.co.id	085240118131	$2a$10$OHCL8r/SwPZdde3RLIlPLetloMNf0m/to1MiKNgxBAIC9iQGuUCl2		\N	\N	Regular	Ms.	HASJRAT TOYOTA	2024-12-16 14:27:46.430733+07	\N	\N	Hasjrat Toyota Kotamobagu	BM
8bc775f0-14e3-4489-bd07-9d98cb6e8313	Rolandy F. Kamea	rolandy.kamea@hasjrat.co.id	081356608096	$2a$10$MFC/RhqXcGeFV6PKntfHgurTsXWSTMvSUDnWQjDvWSLxpj3J/XOA2		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:46.498108+07	\N	\N	Hasjrat Toyota Bitung	BM
94051610-da13-4388-9d27-28654395b244	Firman Kulap	firman.kulap@hasjrat.co.id	082194206337	$2a$10$NEu6oLx70o.r2I5T0eeJG.FRMYKBZbsFKODOYfztzX7HBi6xxvJyi		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:46.566874+07	\N	\N	Hasjrat Toyota Luwuk	BM
29af9f8f-2d77-4fb3-b7b4-35c5872f7fcb	Patrick R. Raintama	patrick@hasjrat.co.id	0811450907	$2a$10$f4FMjDWfMmomd3OOtua/G.mwgEwFXS3h2YiFtdV5JEg2H8DNpJtOO		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:46.630425+07	\N	\N	Hasjrat Toyota Palu Diponegoro	BM
1a108fe6-eed8-4a62-a5f2-a1d8fbc99aef	Syenny Kairupan	syenny.kairupan@hasjrat.co.id	08114511572	$2a$10$DZwdV0GB8tz0GizygwenDesoW9GG2OL1/OVIKQjp4nhvzvD0DGoa6		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:46.695981+07	\N	\N	Hasjrat Toyota Ambon	BM
b2b02c0b-fe05-4e04-9e33-1ce8b8f1a902	Erfin Anribali	erfin.anribali@hasjrat.co.id	085255050238	$2a$10$Y4gGTJ12TbWY2edf/.VQou.Y5lnj8vH1Tl4yKx9JDV1l4Ax8HE6mi		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:46.761444+07	\N	\N	Hasjrat Toyota Ternate	BM
b10a4336-f862-4a6a-8556-4353b7b36507	Badrun Munir	munir@hasjrat.co.id	0811481592	$2a$10$PtqbSEa0FjHfXOXC1d7PHu0zg4jiFjm.i564v6w2L4dDWJ8oA06wm		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:46.826602+07	\N	\N	Hasjrat Toyota Abepura	BM
5aa5822f-ac74-40ed-95d3-09e361a8d46f	Tommy Sikung	tommy.sikung@hasjrat.co.id	085244488930	$2a$10$J1eD86zzxc.q7xvdSnRJJObk1OAQaaqDP/eELMMWIH3LYom138Sn2		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:46.891591+07	\N	\N	Hasjrat Toyota Timika	BM
20fe8514-2242-4904-b647-43f66bfc3a73	Garry B.S. De Winter	garry@hasjrat.co.id	085243313773	$2a$10$egjRlED1LrxXHaDCG9O/huguU80cdCFDG.UWYUfw7ckXhXf/K3MxK		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:46.956846+07	\N	\N	Hasjrat Toyota Biak	BM
fd6286ea-2ef3-482f-b2b1-f285539ea661	Yacolina Payung Allo	yacolina.payung@hasjrat.co.id	085394074447	$2a$10$/tsKrZH2h5NJ3cArlyWjhOXW/b3a4trNgIIG7OF8x7Il/3g6f0e7K		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:47.0228+07	\N	\N	Hasjrat Toyota Jayapura	BM
7fc95259-1c51-4eeb-b399-0532ebbef56d	Muh. Amin	muh.amin@hasjrat.co.id	081355643979	$2a$10$st8Ebp175yPCtbr9CgZCzOwnLg6jRdj4BrflI3EpdbgbuYwsGjE.W		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:47.088562+07	\N	\N	Hasjrat Toyota Merauke	BM
ef7d0b75-79ac-43f4-9d67-d84757557dbe	Maxi Jufri Sonith	maxi.sonith@hasjrat.co.id	082399498614	$2a$10$FCX9.0VV0CLXcExmSSXKsuHjzbf.6dgBU69y0FRUu5I2yJuD/8hGm		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:47.153278+07	\N	\N	Hasjrat Toyota Sorong	BM
9569f31f-0a9a-4a28-93e4-45dfb781d801	W. Yunilandra	LRhtkntUKSJb2DG@g.toyotadealerconvention.com	835485	$2a$10$Pk98L/E/.tBtxoEKAiXafu.XismxsPQJ006Rwb8L3hllfqydYgAwq		\N	\N	Regular	Ms.	HASJRAT TOYOTA	2024-12-16 14:27:47.218238+07	\N	\N	Hasjrat Toyota Gorontalo	BM
f3a88eb2-c480-4270-9ea9-ada63f681454	Suprapti	FCZsUdyU8pj92mD@g.toyotadealerconvention.com	290451	$2a$10$D/lc5xdm171blsSdwqDVXeQW/zHSaCc5CbkETYwXZmH.o8c0Wo03a		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:47.283583+07	\N	\N	Hasjrat Toyota Nabire	BM
86d801cc-983e-4319-878f-5c2ca7d9eec1	Mechen A. Leatemania	mechen.leatemia@hasjrat.co.id	08114854638	$2a$10$23Ym3Drxohnef7gDW5yzOONQ0CLwwFTnRkzjYwJJo70SB53F40bbm		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:47.349247+07	\N	\N	Hasjrat Toyota Sorong	SMGR
aa2043e5-942d-41f5-b522-808c380fece8	Demmy S. Korompis	demmy.korompis@hasjrat.co.id	081287112221	$2a$10$cupzOG4hYvwSKr0l2OmmLepLKr8ROvYwPhvPrDh4K37m2YxBf6b7O		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:47.412779+07	\N	\N	Hasjrat Toyota Manado Sudirman	SMGR
754b4f07-02fd-44b0-aef6-b19362f42167	Denny Lalenoh	denny.lalenoh@hasjrat.co.id	08980535832	$2a$10$vtNeR8Zy3UdwVGvvuIEzleK/gYaAs/rWPn5hE63KEZDjy2yY6D2Ba		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:47.482417+07	\N	\N	Hasjrat Toyota Manado Tendean	SMGR
fab91393-e583-444e-92fb-8338aee143a5	Boyke Tulengkey Spd	boyke.t@hasjrat.co.id	085398107775	$2a$10$GYIs4ZS7weJO.A.BemKRVui.uAfGb.b6I.nhfHMh.ylD/MyN6gZYW		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:47.546523+07	\N	\N	Hasjrat Toyota Kotamobagu	SMGR
4d6af25e-4c52-4ec7-8068-ebcfa5465ac6	Andrias Mandagi	andries.mandagi@hasjrat.co.id	082225942658	$2a$10$g55SuQcBZ.SZt4PbTTRcguj/UMYKUXqZHMoD4XfjCA7.si8fzQxUy		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:47.61148+07	\N	\N	Hasjrat Toyota Bitung	SMGR
ba522167-95f5-4e3c-8361-9f6e0e4112ff	Septian Achmad Yani	septian.yani@hasjrat.co.id	085283952000	$2a$10$oK1rYdaAb3md9k/JXBsHtu.uJ.oN3xtv0T4Oe2bBqlsXhz393HCpq		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:47.675297+07	\N	\N	Hasjrat Toyota Gorontalo	SMGR
ee7fb459-3415-470e-ae39-f4937d28e968	Samuel David	sambabydavid@gmail.com	085240375744	$2a$10$pKBkR.nepUiYceaSSZeH7uXthLJvaxV1bTGPQsHkp32PHqCuWDa8C		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:47.739488+07	\N	\N	Hasjrat Toyota Limboto	SMGR
2b5795f0-66ec-4c26-b1ec-226ecf8e0c7b	Defry Mawuntu	defry.mawuntu@hasjrat.co.id	081340254291	$2a$10$bAReJ6CiFFkMnvG/2DQYhOZo.VRK4RIy0j6JMlGCftF33rnAWVUVe		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:47.803907+07	\N	\N	Hasjrat Toyota Luwuk	SMGR
497a1d12-dc7f-4bbb-bb62-ebd75c9f2d80	Muhtar Husain	muhtar.husain@hasjrat.co.id	085241480090	$2a$10$q5LQXhCWqwWIQQ.HFHPChuGpdWnTEXhrpvMPMDY/OOMKicTFRnHBi		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:47.868621+07	\N	\N	Hasjrat Toyota Palu Diponegoro	SMGR
1b70db4c-de80-4d89-a039-0af42b6ea71b	Idham Jafar	idham.jafar@hasjrat.co.id	081341016476	$2a$10$GH4eYi2/rOxtlLR7snEuGeAI57jZb5.MOc1SqLgqoFkH/ZLFVGtFK		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:47.934187+07	\N	\N	Hasjrat Toyota Palu Mutiara	SMGR
6d11a263-3ba6-4234-b124-a1307e36f3d1	Benny M. Toumahuw	benny.toumahuw@hasjrat.co.id	081343009363	$2a$10$g34h82Du40/7L.cQX6CS3uZwe5kjfmP9XpAs6z8EqvoIo0zVTedCG		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:48.025795+07	\N	\N	Hasjrat Toyota Ambon	SMGR
707b7e51-fa1d-4d3d-897b-73b5b0614663	Rusmin Thaib	rusmin.thaib@hasjrat.co.id	082195632248	$2a$10$conLYYU.k.CA.xnYT5L.oe/MUc2UDOd4pIl11AcMkUkYTYSWUTLna		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:48.147426+07	\N	\N	Hasjrat Toyota Ternate	SMGR
a83fbb11-3cdd-4381-9f7e-7ff0240e5bce	James R. Siahaya	james.siahaya@hasjrat.co.id	081344168625	$2a$10$JahYxoEoPgQr7MTJXfoLL.tQzhVw4CJYnwHLELiPF0KKmHEQhweLK		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:48.217402+07	\N	\N	Hasjrat Toyota Jayapura	SMGR
5f04a62f-e3f7-4eb3-9cc1-952af31ebdc8	Rudianto, St	rudianto@hasjrat.co.id	08114875037	$2a$10$ymO/MTYYgy4Tgtg49W/BLOyPw5KyJUaF43ecAq7GO7B9DTgnsIywy		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:48.284539+07	\N	\N	Hasjrat Toyota Abepura	SMGR
f98f2f27-8ba2-49dc-a561-5a9498bf8b0f	Menlif Kowal	menlif.kowal@hasjrat.co.id	085240866844	$2a$10$04tsTPFcnKBR3Rrb.vfwY.3Xnq6xgrF0cIWaxjPikOVbsHpQBGcdy		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:48.356036+07	\N	\N	Hasjrat Toyota Timika	SMGR
f34b591e-c4ef-426b-99a1-10db5fb9d4f8	Andrey Tahapary	andrey.tahapary@hasjrat.co.id	082199293236	$2a$10$N4IzJhvhBFUk3sn3Vq3oS.3rMkHNoY4BPFtQpnCjf7QstusaEj7TS		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:48.420499+07	\N	\N	Hasjrat Toyota Nabire	SMGR
2ce5ada7-122a-4396-90d2-8a8266882d0b	Nixzon D. Paisey	3DVrJCTLzmr7rNM@g.toyotadealerconvention.com	611074	$2a$10$DRu3KEpmgW.EvyBCazOPruSGhRe3zHYan/f4bQmG7MCKgFTIEe4vC		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:48.485405+07	\N	\N	Hasjrat Toyota Biak	SMGR
834886c7-192d-4a08-ac66-9338e445bdcc	Ronny D. Paais	yjw9Yivbt5wEQLk@g.toyotadealerconvention.com	449114	$2a$10$nnoNMY.zrN.WmqVD/t5A7eikpqp0O1yfehCBtxKq7O11fQDnoUrga		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:48.549737+07	\N	\N	Hasjrat Toyota Merauke	SMGR
f3f12813-1ea4-4be4-adc2-7c9ef5d8acb5	Jumbran Wohon	ngoMQWrEua1zffG@g.toyotadealerconvention.com	545730	$2a$10$Vsq6lK/XfOEF3gHUUplDsOhP2mzhTUUyWBsKkJe7ki6QTDsdyI942		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:48.61438+07	\N	\N	Hasjrat Toyota Manado Kombos	SMGR
5b8d77df-e1bd-4ef3-8736-6a623041904e	Dea Novelia Kunusa,Sh	dea.kunusa@hasjrat.co.id	082298379514	$2a$10$L27.9eBqzfFsSEkET2cALeyhduMS53j/n4CiZ1ImQw5WAMgLPbigO		\N	\N	Regular	Ms.	HASJRAT TOYOTA	2024-12-16 14:27:48.679883+07	\N	\N	Hasjrat Toyota Gorontalo Kasuari	SMBP
e2a79c32-2826-4a5e-897f-6e5fb969df07	Frids Kowombon	frids.kowombon@hasjrat.co.id	082197005058	$2a$10$u5iN76cwHOtKHXmOShgrXOGrNdEvu6RLyvl04Aj5c2HQLoAbciV8O		\N	\N	Regular	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:48.754559+07	\N	\N	Hasjrat Toyota Palu Durian	SMBP
ad51f71d-b883-430b-a775-4705454dc385	Willy Lontoh	I5ufCcVl1wiD5M1@g.toyotadealerconvention.com	424975	$2a$10$q/rhbldFnkR8eXrB7WOdXuKe73YxVVRSian84fe0jkZIg7gcpQl4a		\N	\N	VIP	Mr.	HASJRAT TOYOTA	2024-12-16 14:27:48.821079+07	\N	\N		Chairman
a215939b-e290-4865-a73d-b46027c50036	Hendra Widjaja	eMScS9xmWmwnIBg@g.toyotadealerconvention.com	591659	$2a$10$iwvrWFyz7qCN/0w6LMvcWOH5vxB9BZcHSEc0a/MrJTqKNjbemLtj6		\N	\N	VIP	Mr.	INTERCOM	2024-12-16 14:27:48.886364+07	\N	\N		Director
acde9ba8-4c35-40ea-a4b3-e28a40b747ca	Tjen Imanuel Chandra	tjen.imanuel@gmail.com	08116665656	$2a$10$4mHhIGUFRFOaCewaie3iouukGki0b5/m8wSvBAX5VC6dR.NgAUm3S		\N	\N	Regular	Mr.	INTERCOM	2024-12-16 14:27:48.950048+07	\N	\N	Intercom	BM
0754112e-1dd3-47b9-afbc-1e05da4fa77a	Arief Neiriza	kbg.grintercom@gmail.com	085711519206	$2a$10$7vnJ9ACGgUup645DxdaQN.kKZIlxJ0XbcDZOonCo/GB/qWOe2P7mi		\N	\N	Regular	Mr.	INTERCOM	2024-12-16 14:27:49.014102+07	\N	\N	Intercom	SMGR
8acf7586-d303-41df-b8dc-8cbe99cfb094	Doddy Angryawan	KLmUtYaMh7KudXg@g.toyotadealerconvention.com	390556	$2a$10$m1FtFaoTp1u5q0Z1zcVqqOV837JEhKkJkj/oX9a2h8OTXpG7Mi/Qu		\N	\N	Regular	Mr.	INTERCOM	2024-12-16 14:27:49.077276+07	\N	\N	Intercom BP	SMBP
41c2add5-463b-4cef-8c7f-289d5f842ad9	Juandy Lie		0811717088	$2a$10$Q9qEnAqwu7d1PVYpc/Y2aOvtppoqfQJUsneSw907WiZZ77lCUgbA6		\N	\N	VIP	Mr.	ISTANA AGUNG	2024-12-16 14:27:49.141727+07	\N	\N		Director
350d78bd-208e-47a2-8a4a-e1ef2253cc9c	Syahrial		0811717798	$2a$10$H2nrLufTDN9SaAk1lFWiweqdmvJNpycIjn9o6HK39UTRqr3D3THhS		\N	\N	Regular	Mr.	ISTANA AGUNG	2024-12-16 14:27:49.21018+07	\N	\N	Istana Agung	BM
90f0a645-7a6e-439f-9883-ff7ad7eb838f	Mardinata	mardinata.toyota@gmail.com	081321150804	$2a$10$rTH.4BRDMQmxX8o.fjGF/.JncCxuOHiZHd9l25xksGWjnBBGLctKC		\N	\N	Regular	Mr.	ISTANA AGUNG	2024-12-16 14:27:49.27497+07	\N	\N	Istana Agung	SMGR
e8dd715f-4cd4-489e-856d-9ba17ebbbb70	Michael Suhardianto	michael.suhardianto@jdtoyota.co.id	0816772180	$2a$10$e/6BrlGzVnPf/qxsh2FP9.KH5eWhbt4DnJ2Gvnv7Vd/mIFik2nl6W		\N	\N	VIP	Mr.	JD TOYOTA	2024-12-16 14:27:49.339932+07	\N	\N		Director
8baed34b-695f-4941-a4fd-5da744e84d8f	Endo Agus Setiawan R	endo.ritonga@jdtoyota.co.id	08568899968	$2a$10$D2xPXdgWkjracLajbMCdGuC05IusItI4SDgtTMISEvOLFMPlnz9Nq		\N	\N	Regular	Mr.	JD TOYOTA	2024-12-16 14:27:49.403525+07	\N	\N	JD Toyota Jababeka Cikarang	BM
cf110016-e2c8-4c20-b57a-4659e4e2882f	Ragil Kuncoro	Ragil.kuncoro@jdtoyota.co.id	081319350222	$2a$10$pAg9WAkib3AfvVRCVdbPKOkas1Px/OZvHmzfCb/BEj1WvK3jsoCS6		\N	\N	Regular	Mr.	JD TOYOTA	2024-12-16 14:27:49.467797+07	\N	\N	JD Toyota Jababeka Cikarang	SMGR
4b80909c-6b9d-4e65-8521-f7f703725095	Solihin Kalla	sjkalla@kalla.co.id	08111335599	$2a$10$VY7b1Xv8zm1PWQPhOAfeH.mNBJGn1cAs94w5sxhTtsW42toHA.FE6		\N	\N	VIP	Mr.	KALLA TOYOTA	2024-12-16 14:27:49.532492+07	\N	\N		CEO
5287a693-b674-4e1a-b899-becf1d54abc5	Robby Wijaya	robby.wijaya@kalla.co.id	08114119898	$2a$10$QKERIyzo1VZHTNmF0p5jcexy9mfouklGQlx6HgdNiyQvhFdmIKTiu		\N	\N	VIP	Mr.	KALLA TOYOTA	2024-12-16 14:27:49.596621+07	\N	\N		COO
b12d1ab4-3906-4880-890b-1f71574a01fd	Suliadin	suliadin@kalla.co.id	082196295020	$2a$10$jq4gqKmSPF2bm0a4jD8vD.mgq48XmYuN2vFiv4cdC03YNwqvk79Fy		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:49.660664+07	\N	\N		Marketing DH
82607c0d-b81d-48b9-9f57-c68764e09d7b	M. Noor Iqbal Yafie	m.noor.iqbal.yafie@kalla.co.id	081294933607	$2a$10$Mx/k1qnhRW.PT7GLjJ4GROGF4AZs/ME5wX3mvFz1VrZenzaWp99c6		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:49.72507+07	\N	\N		After Sales & CX DH
731143d3-6452-47fc-b20d-e80f66844d56	Andyka Susanto	andyka.susanto@kalla.co.id	08119005749	$2a$10$Iqa9GJk1iWB.JVbXXMnrFe1sZQ8Mahm6Gab36jKx1DB1qP2SFdfXK		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:49.78927+07	\N	\N		Region DH
a49899e8-43da-49fb-bec6-5dc8c1deb27a	Arfan Anwar	arfan.anwar@kalla.co.id	082244444467	$2a$10$UPmXEgF.RxJelHm2UjE.YOuqxlF5UdGqUVGBzOcjA/AgOysytCDiq		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:49.854299+07	\N	\N		Region DH
3f45a756-4153-45e2-94d2-98e16fe785a5	Muhammad Syauki	FBkfmvKn2L6XpU4@g.toyotadealerconvention.com	970861	$2a$10$Csjy7p.WzenwLqWrD70tOOyHIp9C7RJvew/xvzNsIuVI9GJZb7KVO		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:49.919443+07	\N	\N		People DH
7f69dcc5-447e-40bd-8090-6e6e9e673486	Nurdiana Malik	nurdiana.malik@kalla.co.id 	085255872040	$2a$10$kN/k/r/ewgC86eYSNTlOC.2c/Iy7bRFrl.X3XbCfxmTYi/.IV4QCG		\N	\N	Regular	Ms.	KALLA TOYOTA	2024-12-16 14:27:49.984793+07	\N	\N		Sales Area
b16d0e56-13f9-4fe0-98d2-8660d37ff65b	Syamsul Bahri T.	syamsul.bahri.t@kalla.co.id	085242460099	$2a$10$30cZYbDUV5cpDWVTJcSkNuow71wNHF9e6Ts3ZUpafHN/yIT6oyb/m		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:50.050248+07	\N	\N		Sales Area
3b9d4d86-d7c3-455a-97ce-8a8afd8cdffa	Mifta Farid S Putra	mifta.putra@kalla.co.id	08112292211	$2a$10$klACASaFEYVcazkXaELBXue5Cxj88OEtcj3g65oLfQcQnJaMObxhK		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:50.114147+07	\N	\N		Customer First DpH
1484b3e0-bbc8-411d-9bec-d5292197f914	Abdul Hannan	abdul.hannan@kalla.co.id	085236512277	$2a$10$U/96Oj3Z1eBGIelC2p31OuQ51SuN4EY6yUZE1XybtAUy.z2jFGOGe		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:50.178023+07	\N	\N		Aftersales Operation DpH
1ce4d3f8-d6b6-4804-ac39-5660444d5a85	Nur Salam Dallle	nursalam.dalle@kalla.co.id	0811418671	$2a$10$wkbqMsImP9i2Cw7aaGWKvuT9O7F6ZWHBPvPMPXVEIhsS9K9k/INAS		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:50.242343+07	\N	\N		Network Management DpH
15fce222-64f3-4d36-81b7-89b6e655cc62	Idham Multazam	idham.multazam@kalla.co.id	0811414505	$2a$10$8xtXIu2cI13sVW4L0sfC4uu9lOl9BbaMEWTZd9fMfphaT6FuWTjFi		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:50.307001+07	\N	\N		Used Car DpH
6427eb59-c59d-4cb6-b7a2-a13fca4bb05f	Hamka	hamka.baharuddin@kalla.co.id	0811419399	$2a$10$9D5K2lsLTUnfZFcAxy54Xu6AgL83PoZhJdpJZDzGSb7SDSVesnfnG		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:50.37251+07	\N	\N		Fleet Management DpH
67f1dfa8-6979-433c-9615-32e3054e13bb	Azandy Abdullah Buloto	2JO91dq0XuLOQ0C@g.toyotadealerconvention.com	398218	$2a$10$rrI9xefMg1triLmwMI1lIeSsXj3i2aLggel2wsS4koxY6JfEtbCNK		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:50.437625+07	\N	\N		HC Development & Culture DpH
ae9b1c8e-996f-4425-8a74-a150950cf637	Amelia Amin	svfUyLo8T8hc8yY@g.toyotadealerconvention.com	857107	$2a$10$g0bdvv1oI7CWZ9b9JufJLeCPRkbfRBzuxLUkWvtq5uApZ3S5kARJS		\N	\N	Regular	Ms.	KALLA TOYOTA	2024-12-16 14:27:50.503354+07	\N	\N		Marketing DpH
6f7cfd8b-8ed8-4700-bbff-876b148bd6ac	Arman Usman	gr5yPrZPcNWeHGi@g.toyotadealerconvention.com	852751	$2a$10$0mByswBXvvar4dQdcoBpaeyc0GgIONOaxilDPpRncyKmgikAg5F3O		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:50.567968+07	\N	\N		Sales Operation DpH
8c8b3606-5623-4eee-af77-fb59ed80a268	Teguh Riyanto	teguh.riyanto@kalla.co.id	08114485959	$2a$10$RTw2sJPUUmrk11R16QFGSecUOe.mgxBv33J5eEFh7PbdTP/k8saRe		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:50.63247+07	\N	\N	Kalla Toyota Soppeng	BM
04e5701d-8d35-433a-88f7-6945143e22a4	Awaluddin Mustafa	awaluddin.mustafa@kalla.co.id	081242326878	$2a$10$yQWckkRG16gPxNXhdYDnEuI2ab0qq49.VsFZ2G5Z6CjYI/u7TVBDy		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:50.697425+07	\N	\N	Kalla Toyota HOS Cokroaminoto	BM
953d1fb5-eeea-4ff9-9de0-276a39bdae35	Ruly Adinatha	ruly.adinatha@kalla.co.id	081334307777	$2a$10$xLeNHnH5vfzDrvhsviEPmus47D1bqXHTQ8ZKg2d0JnKkyl6hMnsIa		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:50.762415+07	\N	\N	Kalla Toyota Urip Sumoharjo	BM
bb25bc18-a52d-40d6-99c9-06e9a3301333	Andi Baso Herdi	andi.baso.herdi@kalla.co.id	0811428200	$2a$10$BrqlEFk5lxHoEix16xEdqeMuVcd6gnd6bYvxyyBLJrQe4vDg2rMcK		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:50.827331+07	\N	\N	Kalla Toyota Alauddin	BM
3d904139-ebc5-4f67-92b1-f92f1e204b39	Sulaiman Muhammading	sulaiman.muhammading@kalla.co.id	08124282494	$2a$10$zjYS5xdhrpSR7Qy5zm/o0.Y25e9wEzWzARdPWb3qSL13U3FuuFADW		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:50.893423+07	\N	\N	Kalla Toyota Maros	BM
8b94214a-3412-4861-a6d6-b3002050d3f1	Saydiman Hasanuddin	saydiman.hasanuddin@kalla.co.id	08124190079	$2a$10$9/D1O5MugFYCD1Coz9k9mukwmL1Hj3sfon.x0nt.fEVbgN32kyjUG		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:50.958546+07	\N	\N	Kalla Toyota Bulukumba	BM
a9cae355-6ff8-4000-98b3-1cdcd0b186fa	Wahyudi	wahyudi.adelia@kalla.co.id	08114168382	$2a$10$KWFxMZ9c/a5kieTUsl/xAuxirPNQZorZg0/MmyibhIKm4urvNncai		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:51.023906+07	\N	\N	Kalla Toyota Bone	BM
e7fa7bd7-6275-43a9-b25f-17b84984e15d	Irfandi	irfandi.sapada@kalla.co.id	085396166667	$2a$10$453NTW2680c3Awytt3CnJ.sIhTPGWIAJpq4BfSASDIcBEhjLQ5mHi		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:51.089312+07	\N	\N	Kalla Toyota Sengkang	BM
e819b34a-7160-4c6e-b2d0-392ce7cb41a8	Gunawan Syuphian	gunawan.syuphian@kalla.co.id	08114695000	$2a$10$RvpYWLWznIXlFUEj5603VOvaf2vzapU1La8pOOWkz.bBzubutY/3y		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:51.154922+07	\N	\N	Kalla Toyota Kendari	BM
ddc7a663-ca4c-4e15-b47a-d335916f1f7b	Taufik Raharjo	JCXyHrpH9DJ5AZH@g.toyotadealerconvention.com	974291	$2a$10$LXFhV7mLnIlLmjjoGQN97uPt/EO5/zEe6Y4FOC/z0rCM0jX.edOL.		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:55.735382+07	\N	\N		Used Car
cf0a3fe1-669e-462f-b4f4-667bf955660f	Suharman	suharman.caddigau@kalla.co.id	08114610679	$2a$10$bUx80gQGjjRY/LbjsbR6Sud9EvSZR53Zx.YIkXwkORFmVPpAaYEqq		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:51.219794+07	\N	\N	Kalla Toyota Tanatoraja	BM
09dd77c2-48bd-4a5e-b310-2ffdb5de5ce2	Anny Widyastuty	anny.widyastuty@kalla.co.id	08114131549	$2a$10$IzzOhv4aOB1GcZXj1O0pDuoXb1qTvifWJ.NONHZbS2YWAouoMx9qy		\N	\N	Regular	Ms.	KALLA TOYOTA	2024-12-16 14:27:51.284699+07	\N	\N	Kalla Toyota Pinrang	BM
da28669c-3d1f-4d89-bd1f-2b765e09f3a8	Ariefyanto	ariefyanto.arsjad@kalla.co.id	08124251219	$2a$10$/v6HGSKY1lvejTWmc0NM/uO.DGgVeLSH/hI9iBd.5u5tyR6SwfVA6		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:51.349906+07	\N	\N	Kalla Toyota Gowa	BM
58e9a331-f261-409f-8d80-15fb0faa8c8e	Idham Khalid Masno	idham.khalid.masno@kalla.co.id	085343630040	$2a$10$OYC6au3ggFBfP/bQqsfV7.u80FcaCBsM/YWh4P81SEBaQy65lcEZ.		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:51.415567+07	\N	\N	Kalla Toyota Sidrap	BM
dfc23f50-1102-4136-b8d4-b0abf8cdb4cf	Rizal Nurdin	rizal.nurdin@kalla.co.id	081342630117	$2a$10$S2cZEDmNKqtYWV.gemUjbehnXMWm0/Yk7yGUtAQTiSqys6Mk2bgve		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:51.480211+07	\N	\N	Kalla Toyota Juanda	BM
f71c8c58-f420-422d-9132-703b00082922	Hendrayansyah	hendrayansyah.masdin@kalla.co.id	08114137500	$2a$10$Kly8RTN0heg7D//7w0r2q.A7DcDjHnHKHivqOJ8o6VGhn7NBz7Mi.		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:51.54488+07	\N	\N	Kalla Toyota Palopo	BM
618a8b63-2e38-48a1-9216-631d0a78c432	Dwi Heriyandi	dwi.heriyandi@kalla.co.id	085396789955	$2a$10$um6qBC31USOHDLj8pCtqC.yjkGsuWuEUpAAnCa2rwnxB3TrqBd5VO		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:51.609457+07	\N	\N	Kalla Toyota Poso	BM
a1e53c61-50e0-431f-b2ac-60b4114e4a24	Achmad Alimuddin	achmad.alimuddin@kalla.co.id	081355241041	$2a$10$hla0o4Ui01b2X6JN9e2xLeJNRYJQD1rRi6GBgcuY0bDF5CdpnskVu		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:51.674275+07	\N	\N	Kalla Toyota Polmas	BM
6a0fa774-828f-4de2-82fb-858a8523d5a7	Idham Haryadi	idham.haryadi@kalla.co.id	08114458980	$2a$10$z/9DcebuJmtQdNiljLen1ONLVNS0NvoBtvnNQ.Geoub6O3rVkObcq		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:51.739339+07	\N	\N	Kalla Toyota Mamuju	BM
7051d6c9-ab7a-461b-a0ca-90432beecffa	Abd. Wahab Ramli	abd.wahab.ramli@kalla.co.id	08124249851	$2a$10$EcF0BcYNjrhbRHsOwEzu9u92cGNpGfiCc4C2zl47zUiavFs3Hznp.		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:51.803949+07	\N	\N	Kalla Toyota Martadinata	BM
9745bf26-59c9-49e2-9290-4abfbef4e892	Bachtiar	bachtiar.lamide@kalla.co.id	08114005789	$2a$10$6p5jRtPqTu0aMXKghYSS3eORHid6DaQwYwO.ypNBGnjERvX2ajeCq		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:51.869268+07	\N	\N	Kalla Toyota Kolaka	BM
442995a7-a891-4c9f-8f9e-398402a37409	Taqyuddin Djabbar S.	cGq62buxAWcHWUD@g.toyotadealerconvention.com	783204	$2a$10$PB129TvM18AzQ56gJwM4H.k3g.HJwzgJD01f9iPFieibI4wxInlvi		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:51.934542+07	\N	\N	Kalla Toyota Pare-pare	BM
ad42316b-517e-40e0-bd6f-b384ef64a404	M. Rasyidin Basir	rasyidin.basir@kalla.co.id	081241668954	$2a$10$aQKj9b5KgT.nalXg12RNmOSXfmlww/B3hTTF1.T0ZaA8U8..cdLUe		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:52.000428+07	\N	\N	Kalla Toyota Serui	SMGR
074ee588-b5e4-41f9-b354-f5f526f6e1a1	Ranu Setiawan	ranu.setiawan@kalla.co.id	0811405443	$2a$10$cSgHq9.d3yo8DM6By4wZnuysHllyEcvo3Z7f1ueiKWzz4CqBp2eiK		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:52.065344+07	\N	\N	Kalla Toyota Urip Sumoharjo	SMGR
bf98a67a-d251-4656-a532-91dba9d2db55	Alfian Mardan	alfian.mardan@kalla.co.id	08114603287	$2a$10$LSV6WU/KQ4Np2aeaVrCnsuWf7vqYfVavoAeUKbkcNZVedGQZMqQ5.		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:52.130553+07	\N	\N	Kalla Toyota Alauddin	SMGR
cfed80a3-40ab-455b-8480-33c31886e0d4	Nasir Umar	nasir.umar@kalla.co.id	0811425907	$2a$10$KjSDDnbnsh7YZ51uDdG7GegfZ4SEqc0Gp3XQGAYNkZaNzyzxY0g1G		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:52.195568+07	\N	\N	Kalla Toyota Maros	SMGR
f9d79e5f-b073-4985-83b8-34455f1e26a0	Hadi Wijaya	hadi.wijaya@kalla.co.id	082216807045	$2a$10$6uptHZVU9iFoQFenZKa2/uRtyFyfi0tWbLioHfW3aVNbLqFb.68vS		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:52.259804+07	\N	\N	Kalla Toyota Pare-pare	SMGR
df41444d-c145-4bdb-b7e9-4d5db04eaa4e	Firman Surnawijaya	firman.surnawijaya@kalla.co.id	082187660074	$2a$10$eb9FOavZKdPsNSBK2tzF4ueMyojlRBQvbaHCfD4ZXso8R0TxdXVhm		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:52.324897+07	\N	\N	Kalla Toyota Bulukumba	SMGR
749eeb3e-b9bf-46c3-b8ac-9aa0a4eb31a8	Saharuddin	saharuddin.saleh@kalla.co.id	0811418515	$2a$10$RAiIAgvdbfU2OEpqEViSye90TbwBShfRZAbNKYgolcazR4W4NixZq		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:52.390444+07	\N	\N	Kalla Toyota Bone	SMGR
3c9e61b4-3c30-4ec9-8f5a-60acfa989fb0	Aidil Ninsar	aidil.ninsar@kalla.co.id	085299299954	$2a$10$7rrjtC9CDkMlYuu3dJ5w4elqkalC7L3xU8WxpfgC0hTzczfV.H1SO		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:52.45612+07	\N	\N	Kalla Toyota Soppeng	SMGR
3b008845-6a5a-46c9-afc5-f6acb0231b65	Muh. Fauzan	muh.fauzan.sabran@kalla.co.id	081355094374	$2a$10$TuP80dYMwxU50Dn4e82tGe8Ocevqs95NSRENKoJPNRsc49K0LTM3O		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:52.520605+07	\N	\N	Kalla Toyota Sengkang	SMGR
8def705f-0a33-4671-b83e-e59b4619b4bf	Jaenal	jaenal.maulana@kalla.co.id	085341167960	$2a$10$fuWdiDkX7kyglqpL1EQ/OuVs1kp5xWDVrdWyKrPwzbLnmLM/xsMju		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:52.584577+07	\N	\N	Kalla Toyota Palopo	SMGR
108e10ce-14ba-4a4a-891b-55778c69c715	Riskyanto	riskyanto.amiruddin@kalla.co.id	082394793801	$2a$10$TjjsfmcEWuvyG/reIcCuWu3RU4RVA6MnQ70gZ5XHiRRYJkpium2Eq		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:52.649534+07	\N	\N	Kalla Toyota Tanatoraja	SMGR
b790d39a-c8c5-408a-819f-950823a62b1b	Muh. Irfan	muh.irfan.baharuddin@kalla.co.id	085241657088	$2a$10$znuSRkyacnnBrRyzj6QxKO.NuwWNATLXoVW2Be4arwaio4EwPd7B6		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:52.714533+07	\N	\N	Kalla Toyota Gowa	SMGR
297d468a-9e2e-4e2d-8b13-ba3befba656a	Abubakar	abubakar.hafid@kalla.co.id	082310002501	$2a$10$VM8TbvBKijf4k/.opn6LYeTxQ0HKNxySWNcJwjxONPybHJ8ZuWWoS		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:52.780346+07	\N	\N	Kalla Toyota Sidrap	SMGR
590f5c52-5ae4-4d95-9bef-e3bd534439ec	Hendra	hendra.baharuddin@kalla.co.id	081355633827	$2a$10$DB1xPVBHRjBuV80nfmBMIOetDKo1FEmHpzdU1xIGM.kkNkGIrAZFa		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:52.845231+07	\N	\N	Kalla Toyota Juanda	SMGR
a0f527ef-939b-4ead-bd48-8c3cd6ea716b	Malindo Katbar	malindo.katbar@kalla.co.id	08114508707	$2a$10$mjLMXoMaxgI0eurAw4yhW.pGM4qNALppompWoLSF0kkcyGANeaZzC		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:52.910003+07	\N	\N	Kalla Toyota Martadinata	SMGR
a3d52900-27e0-4d30-bb60-561899845743	Jefrianto Ariangga	jefrianto.ariangga@kalla.co.id	081242001552	$2a$10$vWPhGnohkh2fR94s3.zlqe/AwYT4RV1C1DMaVE72.VA/sQ3A1JPY2		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:52.97539+07	\N	\N	Kalla Toyota Poso	SMGR
5b214a0d-9ad0-44be-8d37-2b7dd7143981	Fadli Nurdin	fadli.nurdin@kalla.co.id	085756935837	$2a$10$EqnStpg3aaGLvhK46bzDceHKhRFH7dHaXIbqGr7MDD9kXW4yQjEAa		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:53.067171+07	\N	\N	Kalla Toyota Polmas	SMGR
ec842d99-d901-44dd-b09f-6652adf20b26	Firman	firman.dangkang@kalla.co.id	085399402778	$2a$10$5NH.47eJu9wC7yNWUXu/Bec2KJU/CrsMZBmBGyJ9Cgl4CHXLeRu72		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:53.131522+07	\N	\N	Kalla Toyota Mamuju	SMGR
e59e4881-6392-485d-b9f7-737e14dcfefb	Zulkifli Luthfi	zulkifli.luthfi@kalla.co.id	085395497929	$2a$10$.f2AcPOXK6Wkwom617dkR.pc7BsUdhh63e1tj3pq5DiBPdl0mrrZ2		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:53.196069+07	\N	\N	Kalla Toyota Kendari	SMGR
1865f4fc-7160-4b3f-8477-869d947a1540	Sudirman	sudirman.soltan@kalla.co.id	081342295643	$2a$10$XlHUCDQkksj5LauEX6Cw0ulRv/cCBnIFhOHakKButof0Y6U56Z.Du		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:53.259486+07	\N	\N	Kalla Toyota Kolaka	SMGR
ea361b84-4899-460c-bc68-7b411eccafe9	Fachmi Muis	fachmi.muis@kalla.co.id	085242671811	$2a$10$S3COEVP9j5FPa6bApSQRpuIdCDj0kZtDYPHASKSQUaEXQguXwi9qC		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:53.324124+07	\N	\N	Kalla Toyota Alauddin	SMBP
e463483a-e76a-418d-a568-a658751f1e85	Muh. Hasdar M	muh.hasdar@kalla.co.id	085237240004	$2a$10$vihzSzyTGlvfsbETEhivbONNqZ6tk.tcukjm5o0VQhKM9IcJpm0.G		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:53.389164+07	\N	\N	Kalla Toyota Pare-pare	SMBP
e9aee08a-fbb0-49dd-bd72-4d6638bea89d	Guntur Setyo Utomo ,St	guntur@nasmoco.co.id	081325292288	$2a$10$5If71a4pY6Q9/0LkTPCva.1cuIhzCyrDzE22WpSfhsEtCSCNwy2Jy		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:55.80016+07	\N	\N	Nasmoco Wonosobo	BM
a50bd758-6501-47e1-93a9-208c65833721	Andi Kasming Wadeng	andi.kasming.wadeng@kalla.co.id	082394166939	$2a$10$4yuQnm2mBDUTbe.wsHZ0D.c.3ItWQsGnYcsa0XPnMc85Ba50eKa3q		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:53.453723+07	\N	\N	Kalla Toyota Martadinata	SMBP
3b94dcf1-a3eb-442d-b617-274c93e25ec0	Marga Adi Widodo	marga.adi.widodo@kalla.co.id	081342030732	$2a$10$DT/7GOrKhOiklEvs99MUYef6SynQSsMVtwlLIejiO4VsM23LJzpYq		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:53.518994+07	\N	\N	Kalla Toyota Kendari	SMBP
6f34af5d-5928-43f4-95ce-56dc9271bb51	Irwan	irwan.najamuddin@kalla.co.id	085255499982	$2a$10$R/tS.mjulXmmis/cKv/nsOsgvzEoKVxE4FOYsD7HlWaYnnizmVsHq		\N	\N	Regular	Mr.	KALLA TOYOTA	2024-12-16 14:27:53.58394+07	\N	\N	Kalla Toyota Kolaka	SMBP
95030c89-4269-478b-aa03-881d882aa41c	Fatimah Kalla	imakalla@kalla.co.id	0811442535	$2a$10$XaUI0Ef7IvgL0BJYLYSbEeya3zhbQ2/qSdJAsXFiFB9PxWPTyHVne		\N	\N	VIP	Ms.	KALLA TOYOTA	2024-12-16 14:27:53.652736+07	\N	\N		Founder
a5756039-2f2b-4d5e-9695-fe80229e535f	Hariyanto Iskandar	hariyantoiskandar@yahoo.com	08113038668	$2a$10$56.t8NsDLcrDAERIEtxo9eOjCI.SZ.w.zx1QKzRApB84daInrOLC.		\N	\N	VIP	Mr.	KARTIKA SARI	2024-12-16 14:27:53.719846+07	\N	\N		Director
7e89fb93-df7e-419e-811b-6a6cf5cd8b55	No Name 7	OaG1wlgiD7yLLgJ@g.toyotadealerconvention.com	305592	$2a$10$EmtgCUKB0XO784sq2VG15u2JnLHBcuSKZENzS223yv/1usUvZnnm2		\N	\N	Regular	Mr.	KARTIKA SARI	2024-12-16 14:27:53.785511+07	\N	\N	IMM Toyota Mojokerto	BM
1bbb716d-043a-44ae-8abc-756c6fc34b19	No Name 8	iWSA2NMZBale2De@g.toyotadealerconvention.com	127446	$2a$10$cAVkgO9doUUjPMwRRbhoUetQoZTkGptRK9XNo4v5Puzg0oKUmAJXS		\N	\N	Regular	Mr.	KARTIKA SARI	2024-12-16 14:27:53.849579+07	\N	\N	Kartika Sari Motor	BM
4bb22504-80ae-481d-ba3f-8406b85fee69	Mujiburrahman	mujiburrahman@imm-toyota.co.id	081351166991	$2a$10$2Pfveaft1zwQuB2sM9a8He/PPtK2924n4AJo65tvjp8JTyuXgdxFe		\N	\N	Regular	Mr.	KARTIKA SARI	2024-12-16 14:27:53.914684+07	\N	\N	IMM Toyota Mojokerto	SMGR
bde96f3d-e469-4321-a1b8-1f0d52d75bda	Syams Ramadhan	ctqAnVSgL8F0WpK@g.toyotadealerconvention.com	774305	$2a$10$lmQale/GyXIjy.MUnbZAP.pQ27kEDekiyOfz4Gyv2MNpOuQr/hD6G		\N	\N	Regular	Mr.	KARTIKA SARI	2024-12-16 14:27:53.979995+07	\N	\N	Kartika Sari Motor	SMGR
75516548-6f16-4ca9-8e96-e9644c1e33d5	Koesnadi	koesnadi@krida-toyota.co.id	0811391250	$2a$10$C0jQh5FjunIIlS4Uqz8Mn.tJqRCMKVPDElR4t924eV.9XL8lxW.QC		\N	\N	VIP	Mr.	KRIDA TOYOTA	2024-12-16 14:27:54.045164+07	\N	\N		Director
f18c9498-9756-4964-a963-d8ff50e769cb	Benny Hendra	6mdSlMv1JRnQvdR@g.toyotadealerconvention.com	240095	$2a$10$w.wbAGpNu7INDnV8ZmU3QOUt7XDAxWDX4HdYrEwelBhgJC86uisb.		\N	\N	Regular	Mr.	KRIDA TOYOTA	2024-12-16 14:27:54.111219+07	\N	\N	Krida Toyota	BM
56bd4628-9ee4-47ee-aba3-497dd77dc263	I Wayan Sudarsana		081807802199	$2a$10$gsG4Gw6cwGDnzRMkTOs/0e7DY2JSa9kMt41EnssbyRUp7bD/X41g6		\N	\N	Regular	Mr.	KRIDA TOYOTA	2024-12-16 14:27:54.176274+07	\N	\N	Krida Toyota	SMGR
c62ecb3d-e9d2-4f86-bd94-f8aa58fc4eba	I Made Dwi Parama Putra, Se.	adekparama@krida-toyota.co.id	08174700006	$2a$10$LNN4z4JpYmOUrlIseM5XE.F/PgJmvrPJgD8fuABDkOFGzXOL6kpYG		\N	\N	Regular	Mr.	KRIDA TOYOTA	2024-12-16 14:27:54.241327+07	\N	\N	Krida Toyota	SMBP
3a6e23e9-7878-42af-bd25-c312d0b5e158	Liek Mulyanto	liekmulyanto@gmail.com	0818320696	$2a$10$q9hfpY/rpFEmw9gEtYbiFu8tOZfhr59qlDsyOxT5nsiYh72nD2MbG		\N	\N	VIP	Mr.	LIEK MOTOR	2024-12-16 14:27:54.306924+07	\N	\N		President Director
320fcd26-b81f-4190-91dd-c77d9d0c2b20	Chusnan	chusnan07@gmail.com	0818339527	$2a$10$pNDuP798yMRpy7mac6AEDuQTNZOPNoopHN2exFyDf5Hkq2YsGTrBG		\N	\N	Regular	Mr.	LIEK MOTOR	2024-12-16 14:27:54.372795+07	\N	\N		Operation Manager
aaaef0a1-4d71-43fa-9de3-76615292572f	Sinta Retnosari	sintatoyota91@gmail.com	082144456611	$2a$10$/UMQrCixvBTyWOWupaP.cO1vV84qEEpuUEJTdRwrWhYMCDnhhkKvW		\N	\N	Regular	Ms.	LIEK MOTOR	2024-12-16 14:27:54.437143+07	\N	\N	Liek Motor Walikota	BM
54483bc8-966a-483a-bf6d-ff4dd8553095	Suliatin	didien.azzaro@gmail.com	085100181161	$2a$10$RTTxQYkCp4g9Urpoire42eC4LMe8I6qpA19d5Y6GsBExBocObwPMi		\N	\N	Regular	Mr.	LIEK MOTOR	2024-12-16 14:27:54.501961+07	\N	\N	Liek Motor Indrapura	BM
9d71329b-3221-416d-ab0b-9e3408292cb8	Sentot	sentot.idr@gmail.com	087852361371	$2a$10$oZ1CaLQbQiPAmktrpvvcG.g9r6cQxWlG7qeVitCe8dwdQWtyi4Rh.		\N	\N	Regular	Mr.	LIEK MOTOR	2024-12-16 14:27:54.566066+07	\N	\N	Liek Motor Indrapura	SMGR
43346bce-54fe-4ccf-a64d-53d1f79b3e8b	Nurdiyanto	lezpDbkZy89BMU6@g.toyotadealerconvention.com	398587	$2a$10$mJoO6DAPYy658xxGf9fIheJqWkdVBo5o8FckUFBQ.gntTujdGMYcS		\N	\N	Regular	Mr.	LIEK MOTOR	2024-12-16 14:27:54.630489+07	\N	\N	Liek Motor Dupak BP	SMBP
a275a864-a9e4-4a0c-a8d7-691b4195d310	Sadikin Kurniawan	sadikin@merdekamotor.com	08122039101	$2a$10$JG2HUUvVerqNzR4hKkY9.eiVRLCF2vYzscjiQeTmGdPUEfC7AX9Pe		\N	\N	VIP	Mr.	MERDEKA MOTOR	2024-12-16 14:27:54.69523+07	\N	\N		Director
58a563b6-23d2-4947-8a10-4aead1488efe	Sana Edi Mulyono		082136841108	$2a$10$CTiiM1.o8AN6mrmrAjaH.u7.XDQpYflEDIfQE7ReAsb4xg3Ll7Vy.		\N	\N	Regular	Mr.	MERDEKA MOTOR	2024-12-16 14:27:54.761053+07	\N	\N	Merdeka Motor Soreang	BM
74d48b3f-226c-44f9-bc97-01cd0c712dad	Agus Salim	agus@merdekamotor.com	082125803459	$2a$10$tO.x/L5P1MaA8T4SXUzPbuC0ck7j75LMvNYqIXoqN0NGLKFGFveJy		\N	\N	Regular	Mr.	MERDEKA MOTOR	2024-12-16 14:27:54.826548+07	\N	\N	Merdeka Motor Soreang	SMGR
fcd56f06-d3ca-4564-b0d9-553c72248f60	Shikato Takeuchi	26upo5BevHS9WAa@g.toyotadealerconvention.com	934526	$2a$10$XmBRD36o0o7WiFX54o5ApeEvWriPezls1v6IbHyQPpIy5icVxsawC		\N	\N	VIP	Mr.	MSIG	2024-12-16 14:27:54.891889+07	\N	\N		President Director
c41cea9b-d419-48f0-8430-05006d5cd48c	Kardika Risdyanto	dBXeN2wHeCwWWOY@g.toyotadealerconvention.com	994253	$2a$10$omeosm8wqAA6KxoRruYmVee217W9rNvJNGrxb2Ah8kJsV5eLD7GAG		\N	\N	Regular	Mr.	MSIG	2024-12-16 14:27:54.957024+07	\N	\N		Leasing & Dealer Head
068e5c1c-788b-4f5b-97dd-70121ff192c5	Benny Redjo Setyono	benny.rs@nasmoco.co.id	08121069888	$2a$10$5pOSdjTbiBbprHfl0D9YXOYa2zYvnJi021zmDilBJ9h1J30W0sJgm		\N	\N	VIP	Mr.	NASMOCO	2024-12-16 14:27:55.02297+07	\N	\N		President Director
6714a845-5792-479a-a794-818e695bc768	Hartono Dinata	hartonodinata.hd@gmail.com	08122965566	$2a$10$gUhtNThy1fA18pcWAUVq2.CbdPz.9XN/LLgY3.OeMA9NRgMDdjsYe		\N	\N	VIP	Mr.	NASMOCO	2024-12-16 14:27:55.088019+07	\N	\N		Marketing Director
38d8c812-a64f-421d-8100-324403d2e1d7	Idwan Wiatmojo	idwan.wiatmojo@nasmoco.co.id	081904475151	$2a$10$vtSucd5qN/c9tiDtWrvQQuRfz2UNDP4D.QQK3xgF91KlrDzJI64GK		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:55.151772+07	\N	\N		Regional Business DH
5f81ec28-288f-42ea-87dc-e86288928c90	Herybertus Budi Siswanto	herybertus@nasmoco.co.id	08122815017	$2a$10$zMACKcyo8lnywa8EFTkUM.l0pWkFKNu2JdjTKVeAHlOQJEHG1fUZa		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:55.216594+07	\N	\N		Marketing DH
e11b9313-83a9-4556-b020-7857557d5004	Setiadji Darmosoemarto	n9uzAHjxUWrmT1i@g.toyotadealerconvention.com	179213	$2a$10$9/Jk5GGDoAcJD7aNGHpehurkSP3ijqU/inWAs8mwrux.PsoUrcmbi		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:55.282389+07	\N	\N		Human Capital DH
b0aa6637-248d-43e4-82a4-a519f0ffeaa6	A. Dian Hartanto	alluisius@gmail.com	081227514134	$2a$10$QlT4sRILfpBj3WpvmefdPeov9l7aOurSU3r31CcFFJQ.qoyXFjFFe		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:55.34677+07	\N	\N		Vehicle Sales DpH
33c44d8c-bf4a-4afb-8cf1-ce44c69c962d	Meidy Pieter R. Sumual	pieter8@yahoo.com	08552778888	$2a$10$gnQCf6H.cU8h07xWwkfTAeLfu1xhjZmwen1Wd5xAYGIZUa.Ei1ElK		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:55.411392+07	\N	\N		Regional Business Support DpH
43a2d36f-db44-4944-8719-08f3ab366bf0	Deni Sofiyanto	deni_sofiyanto@yahoo.co.id	081325334337	$2a$10$XCSxVhJHFtLIFZ6WQ.p4feJjBb02pnbP8sWCF2FVef91SkEDcE6M6		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:55.476246+07	\N	\N		After Sales DpH
845ba44b-d3f1-4c8f-90a6-e6d4b9bcb66a	Dinda Riski Permana	riski_dinper@yahoo.com	085640688444	$2a$10$t2ZZKP/HGsF5kksOit/n6eHpVAdarHFVYC9tgCzOqV8uuwzGUBq5y		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:55.541342+07	\N	\N		Marketing Planning & CR DpH
9f17e6f3-072b-4d36-b478-91b462741c41	Budhi Pramono	budhipramono@nasmoco.co.id	08156508554	$2a$10$NqGVWKMQXPL8dT.LuHTLcOINAhROPaE6VOgH9jfvneTfZhSuhNiey		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:55.606359+07	\N	\N		Learning & Kaizen DpH
30795e93-7479-4dc2-8294-5b9140633e6f	Djendro Mardjiono	djendro_mse@yahoo.co.id	0816684908	$2a$10$6oXrglPQOLDs7CFd73DIguFsnbN.YC2Jzt6rfDrE8Hnowq5g501rS		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:55.671276+07	\N	\N		Fleet Management & GSO DpH
ecdbb6a6-41bc-4652-8733-41aee7089a65	Ign. Wisnu Ananta Praja	wisnumobile79@gmail.com	08122527979	$2a$10$3R5GXCyHKXMpwXCtXRz6E.vC9XfK0FHNN0AOG967SHB1/1i6ApdOi		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:55.864921+07	\N	\N	Nasmoco Kaligawe	BM
cee0c2f0-a3c1-4402-86b2-46269a6a1060	Ferdian Hendrawan	ferdian.hendrawan@nasmoco.co.id	081328784339	$2a$10$lRa7Xne/wXTiaMotwolyleqs2mI9vkQeL2WiWHV/bs6fQH6PcNRo6		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:55.933244+07	\N	\N	Nasmoco Pemuda	BM
9a2ba429-0193-416c-bde4-fb4bcb51298f	Sujaka	ad474ka@yahoo.com	08122978098	$2a$10$.R1X/6u.NRD9EiSCOsSiJ.HJdXf13I9nSWHD/V3apaQBgeMblgKQ6		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:55.998186+07	\N	\N	Nasmoco Majapahit	BM
9248277f-6b62-42b8-8d6c-c1175d5dce9e	R.Fx. Rachmat Dwi Asnanto	fx_rahmat@yahoo.com	081326244420	$2a$10$Pv10Plaa4TXzhAMR8i8Xbusc.Xe45EUhlAJL6zcb2ZUCoXbwyzZNO		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:56.063484+07	\N	\N	Nasmoco Gombel	BM
25ed85fd-9a8b-4306-abcf-1a28bd54aca2	Rasmin	rasminaja81@gmail.com	087832357141	$2a$10$dEJTDvlMKLaPB06PLm8OZOVBG23D2Bhst/.ffPVp74vIomT2nhQOC		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:56.129688+07	\N	\N	Nasmoco Salatiga	BM
2fc4fc52-020e-41b1-a5db-99a4a0208395	Muhammad Rais Satar Se	mrais_s@yahoo.com	08164241441	$2a$10$bk0tKui2ulgs2ptT9UC3c.y4kyFfQ7Hjf5WRDu29jGsV.MpTyfcTm		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:56.194724+07	\N	\N	Nasmoco Slamet Riyadi	BM
47fc4bdc-8c20-47be-a012-09eab7ed4c9a	Hariyanto	hariyantonasmocotgl@gmail.com	081325329888	$2a$10$EC/OA8kbYGbEIjU55AQih.BgcdeXPPFsqO5KoMs2CTrS5Fvpcqdu6		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:56.259781+07	\N	\N	Nasmoco Ring Road	BM
0c93a447-1890-4a7f-84a6-48a36cc5d5bf	Budi Riyanto, Se	b.riyanto_pwt@yahoo.co.id	081325798899	$2a$10$KHKM.5xWGAjBwNJ3rpBSWudM0wl1yqnYqWP9qdXY4UvfHKyqan/um		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:56.325011+07	\N	\N	Nasmoco Solo Baru	BM
a0b22917-155d-41c9-ab5b-80e6d564c59b	Subekti Jamaludin	jamal@nasmoco.co.id	081313171755	$2a$10$6aoelSISNgrxo53dRhKiheWz.hjXw4Adhc9alpxoAx5gF3N3E0rvu		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:56.390445+07	\N	\N	Nasmoco Karangjati	BM
b72af54f-43b7-45e9-b6f9-63c2c0c0b0e7	Buyung Ama Unky Raharjo	b.a.unky.r@gmail.com	0811266341	$2a$10$./4X8tr/CJwE8dYAjFkxOuDxUAoDiZUwpcjfYkEUarzBHRDhP5zrK		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:56.455897+07	\N	\N	Nasmoco Purwokerto	BM
a1731623-79f2-4dc6-bdea-b4faa00e17e5	Agus Riyadi		081393700277	$2a$10$JKaDJnsz3DOX/8AljE7axezAMLYmCyl2D3JFKyn.6s8IsIENMgITW		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:56.521769+07	\N	\N	Nasmoco Tegal	BM
706e4a5b-ceb9-4dce-ae2f-f6615eeac212	Edi Pramono	eddypramono@ymail.com	081227567888	$2a$10$EYhrR.VrAwjkQe9UbYljnuImCXOVkfYp9AHrY6lv5E2vgL4LcLECO		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:56.586708+07	\N	\N	Nasmoco Magelang	BM
ac6ad100-1794-4893-bf78-01cda4458ecb	Hendra Tjandrawan	hendra.tjandrawan@nasmoco.co.id	08122755522	$2a$10$xriTkd0RbMSj5XtuDFYIK.4YHRz1OBnBT1YcBONnEF.sqNNvttbJm		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:56.651731+07	\N	\N	Nasmoco Pekalongan	BM
2e0b019f-bbbc-4c54-a9af-8cb03a9e0d7b	Pamungkas Agung Suryono	toyopams@gmail.com	081390255665	$2a$10$8AcgBcMkShUVAA72jZxAfOkjvqI/MUyMnF58tRo0DQ5LZt1F2onUS		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:56.716602+07	\N	\N	Nasmoco Siliwangi	BM
5ebd6b9d-683b-4b27-b896-9033e278463a	Tan Haryanto Wibowo	romoharyanto@yahoo.com	08122866015	$2a$10$zhHu6y9pSzGUhff2i.0RYeqqIcrPoFm0oLOY9l4Pko1kFCZxCrfUi		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:56.782093+07	\N	\N	Nasmoco Pati	BM
e5ad41f6-ed62-4360-8ca0-2cadee3cd4e8	Heru Dwijo Prismiawan	kapulogo_joe@yahoo.co.id	0818465747	$2a$10$V49IFa1vOLZisJ5hbh6rX.Ho7saBtmdmJeleL.1nXo7eR4g8PspN6		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:56.847531+07	\N	\N	Nasmoco Klaten	BM
10958cb4-2b35-4c21-8ba6-0ed1b80f1af3	Dedy Agung Putra Jaya	dedy.agung@nasmoco.co.id	081226464658	$2a$10$ttUu.p/e5MBLmG/tv3q2zO1xfbyb3RQBdq5JiyNT3uhXdYQCu21BG		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:56.9131+07	\N	\N	Nasmoco Demak	BM
c3fa6c4b-7616-4db6-bf01-32a156ec9c91	M. Afi Prabowo	afi.prabowo@nasmoco.co.id	082225253617	$2a$10$MzFY6AIlKBl4AeiTgbjf3edoguQwmhglbGeu62JkhyVH1UTDO7Foe		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:56.977004+07	\N	\N	Nasmoco Mlati	BM
e32eb727-279a-4812-a9d6-5315234ffaa9	H Sigit Priyambodo	sigit_68@yahoo.com	0811282506	$2a$10$sFUDKpIM/rOkIm1fLovi/.9dTFSiVLLBiYLQ40/I4dh.1dhRPxgD6		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:57.04197+07	\N	\N	Nasmoco Janti	BM
efdfbe87-ed47-4b81-bad4-352588e19aae	Wiyono	wiyono_spv@yahoo.co.id	087838486545	$2a$10$EakgYe77wOePJtpaZ571huM9tbHBW4gMg/xwgiWsf5RFNJy3fB8f6		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:57.109939+07	\N	\N	Nasmoco Bantul	BM
288f5317-7a31-4749-992e-e314043f1e2b	Suyadi	sy_adhi@yahoo.co.id	08112818272	$2a$10$ut9yn77iOAU.9jENZrgxGuxmNOFIIZb3h.gPES9wbaAO5PFFkRPXy		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:57.178341+07	\N	\N	Nasmoco Cilacap	BM
a5cd07ad-c671-4867-bbaf-96d03ed0552e	Wahyu Prasetya	wahyu.prasetya@hotmail.com	08157672463	$2a$10$kWeSj5B29mhjy0M.pOn9eO3C6Fp9ZPnv3BVHpuw6DX3sJHF6FBLBW		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:57.246475+07	\N	\N	Nasmoco Wonosobo	SMGR
e22d66d1-876d-4562-972b-7d9291ca1cb2	Mohammad Syafruddin Ma Ruf	syaf46ruddin@yahoo.co.id	081997729000	$2a$10$7XNElM7LmPD8daXUyvPLLOfehnSUpmyMCBr6jPGJhXnkEiYEj81be		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:57.31516+07	\N	\N	Nasmoco Kaligawe	SMGR
b7849a0e-4c7b-4a60-babf-aee0e0d76260	Arif Kurniawan	arif.kurniawan46@ymail.com	087832361074	$2a$10$XJ7.s1wV.Z5SN7do5Xw4gOUjzofzJDwBNv0VaJ2F.8o1p5JaVTis2		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:57.380365+07	\N	\N	Nasmoco Pemuda	SMGR
47cbce85-cba3-4b00-8e9b-f350e5666977	Eko Sudaryanto	ekosudar@yahoo.co.id	087832361067	$2a$10$CLOqa2OIXkcsg4RyRyPgWOPkGuzrgcGgPrcv/RSH8RyJQ6l6eS7CO		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:57.445334+07	\N	\N	Nasmoco Majapahit	SMGR
28a2b77e-43ee-475c-9db7-73cf4cbac67f	Ardi Rimbawan	ardi.rimbawan@gmail.com	085643176282	$2a$10$KissGveXOZHkbpbg8iffG.LEju5KJC.TH8aK/v/Juo3yK3iAit1Tu		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:57.510916+07	\N	\N	Nasmoco Gombel	SMGR
13243e0e-7495-4423-b805-c75b01013da1	Benny Martha Dinata	bangbni@yahoo.com	08156524648	$2a$10$RbA9ZSHcA4fnxE/IUYJNE..tdhYk.AjILd1DclKbInRyXv9vJ8jVq		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:57.575678+07	\N	\N	Nasmoco Klaten	SMGR
e146d876-9240-40ad-99b4-68362ad59ed4	Ardian Budiono	ardian@nasmoco.co.id	08156924086	$2a$10$ezJYX/KBRp29OQ9q5tdvROJgtxVpknvfZnqZGI0ahGN0GvpEIAlsq		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:57.639858+07	\N	\N	Nasmoco Slamet Riyadi	SMGR
79fc7402-274a-4c36-8e9f-e8f2f23a409b	Erwin Prasetyadi	erwinmgl@yahoo.com	08122623308	$2a$10$jHdDkOGxnO5FshDNCm3JjuQCACK8IAHcn/LUELUZjScG1HCYfcCeq		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:57.705044+07	\N	\N	Nasmoco Solo Baru	SMGR
14bfe80a-8459-4e35-8ecc-75d81eb288c6	Aan Wijayanto	aan.jogja83@gmail.com	081802462617	$2a$10$wAjBQqhyvn1O6T/x/HHDneVM4/6FplZYJzjvnYlO2u7NciVmYpg02		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:57.768677+07	\N	\N	Nasmoco Karangjati	SMGR
90c5f9c8-1672-4438-9b29-2ed203def877	Edy Haryanto	edy.haryanto@nasmoco.co.id	085642484809	$2a$10$bOqtdorwcEizhhrdQMnigOO.TtTtej1lO58/1AyzHp.genq3u3wbC		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:57.832817+07	\N	\N	Nasmoco Siliwangi	SMGR
41ea1f5a-00fa-4469-995c-0e6de3a5f897	Febian Arief Yudianto Wibowo	febian_arief@yahoo.com	081328934342	$2a$10$u3IfoE6gn6zPcbkFn1/AjewYmvtCbdjDBfPLAH4cBcvGL7GeZDNwy		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:57.897919+07	\N	\N	Nasmoco Purwokerto	SMGR
24ccd3b4-8096-48b1-bd57-c9a6be2d5ae8	Saifuddiin Azis Qurthubiy	saifuddin_azis@yahoo.com	085229283040	$2a$10$O1px0JBlpfFi/qiTMS76gOjfuRuAKGPKJGYl0zvNdJ.tHMy5IGnp.		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:57.962932+07	\N	\N	Nasmoco Cilacap	SMGR
c77d0ad4-d126-4084-8768-d358907d9f5d	Aris Yusuf Setyawan	aries_yoesoef@yahoo.com	081807728331	$2a$10$y5/UFEsS10wAc1nGC9XLe.Oarie4TzcYqUsDCKiIYluRCe/ie1c.W		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:58.028739+07	\N	\N	Nasmoco Magelang	SMGR
bb2b37e2-fcb3-41e8-9abb-9c8a4243de15	Subhan Firdaus	firdaus17.fd66@gmail.com	081901395204	$2a$10$zgXgWmw96D4Xkf4AROI8Z.42FqcSdez607cvcrge3MUCMFq7IPaaK		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:58.094152+07	\N	\N	Nasmoco Pekalongan	SMGR
f2d2dec5-b34d-4668-8f80-4b2d3af3e76a	Budi Berlianto	budi_berlianto@hotmail.co.id	08122804793	$2a$10$w6yn7YsPjiZZXlR/eZu1beDzoUrgZsVA/vcLdWiCd6ucQzzBphWWu		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:58.157777+07	\N	\N	Nasmoco Tegal	SMGR
20f20731-1bec-484a-ad98-78efd75c27f6	Bitok Kasdik Kiarto	bitok.mech@gmail.com	081225500447	$2a$10$W9F7jhRIeTYDV9uEe5LBz.MYJES8kc4po5CCLvUB.FTw0T.q.3UHi		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:58.222044+07	\N	\N	Nasmoco Pati	SMGR
0e0d0fdd-1231-4c47-b213-b723dc40a02a	Azwar Kurniawan	azwar.kurniawan@gmail.com	081328856882	$2a$10$zUaqTXfYceBzWKn4ne.63ejyfnPUJI1ZnprffA9YAKSD6jqx3aMWm		\N	\N	Regular	Mr.	NASMOCO	2024-12-16 14:27:58.28784+07	\N	\N	Nasmoco Ring Road	SMGR
\.


--
-- Name: session session_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.session
    ADD CONSTRAINT session_pkey PRIMARY KEY (sid);


--
-- Name: tbl_faq tbl_faq_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tbl_faq
    ADD CONSTRAINT tbl_faq_pkey PRIMARY KEY (id);


--
-- Name: tbl_news_gallery_image tbl_news_gallery_image_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tbl_news_gallery_image
    ADD CONSTRAINT tbl_news_gallery_image_pkey PRIMARY KEY (id);


--
-- Name: tbl_news_gallery tbl_news_gallery_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tbl_news_gallery
    ADD CONSTRAINT tbl_news_gallery_pkey PRIMARY KEY (id);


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
-- Name: tbl_survey tbl_survey_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tbl_survey
    ADD CONSTRAINT tbl_survey_pkey PRIMARY KEY (id);


--
-- Name: tbl_survey_question tbl_survey_question_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tbl_survey_question
    ADD CONSTRAINT tbl_survey_question_pkey PRIMARY KEY (id);


--
-- Name: tbl_user_program tbl_user_program_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tbl_user_program
    ADD CONSTRAINT tbl_user_program_pkey PRIMARY KEY (id);


--
-- Name: tbl_user_survey tbl_user_survey_pkey; Type: CONSTRAINT; Schema: public; Owner: lutfi
--

ALTER TABLE ONLY public.tbl_user_survey
    ADD CONSTRAINT tbl_user_survey_pkey PRIMARY KEY (id);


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

