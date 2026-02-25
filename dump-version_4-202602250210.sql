--
-- PostgreSQL database cluster dump
--

-- Started on 2026-02-25 09:10:36

\restrict OtxFzLCuaJROgwxOqkY9o1y8dYBoE9f7V8C0JwG4Po5Odd4hmxsDzXy81QFRlEf

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

--
-- Roles
--

CREATE ROLE root;
ALTER ROLE root WITH SUPERUSER INHERIT CREATEROLE CREATEDB LOGIN REPLICATION BYPASSRLS;

--
-- User Configurations
--








\unrestrict OtxFzLCuaJROgwxOqkY9o1y8dYBoE9f7V8C0JwG4Po5Odd4hmxsDzXy81QFRlEf

--
-- Databases
--

--
-- Database "template1" dump
--

\connect template1

--
-- PostgreSQL database dump
--

\restrict JaOzLaHyWZ2276SZlrY97nMCyhOqIBK159Noxq2n9QdmFlaSnOFgZkKLXkwqIaH

-- Dumped from database version 18.1 (Debian 18.1-1.pgdg13+2)
-- Dumped by pg_dump version 18.1

-- Started on 2026-02-25 09:10:36

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

-- Completed on 2026-02-25 09:10:36

--
-- PostgreSQL database dump complete
--

\unrestrict JaOzLaHyWZ2276SZlrY97nMCyhOqIBK159Noxq2n9QdmFlaSnOFgZkKLXkwqIaH

--
-- Database "postgres" dump
--

\connect postgres

--
-- PostgreSQL database dump
--

\restrict Zg7zczQTufiu8fCmXx9vQnKXmbl4EI7aniV6RImMOf6L1CvNdIQlsrcfdIOd5ET

-- Dumped from database version 18.1 (Debian 18.1-1.pgdg13+2)
-- Dumped by pg_dump version 18.1

-- Started on 2026-02-25 09:10:36

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

-- Completed on 2026-02-25 09:10:36

--
-- PostgreSQL database dump complete
--

\unrestrict Zg7zczQTufiu8fCmXx9vQnKXmbl4EI7aniV6RImMOf6L1CvNdIQlsrcfdIOd5ET

--
-- Database "version_4" dump
--

--
-- PostgreSQL database dump
--

\restrict GuALePmRcHfzLs80Ry8ctptbvX8zYfdExuokpkUJmSJRdCXLs4VZPcFqN4Gx34b

-- Dumped from database version 18.1 (Debian 18.1-1.pgdg13+2)
-- Dumped by pg_dump version 18.1

-- Started on 2026-02-25 09:10:36

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 3580 (class 1262 OID 16384)
-- Name: version_4; Type: DATABASE; Schema: -; Owner: root
--

CREATE DATABASE version_4 WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'en_US.utf8';


ALTER DATABASE version_4 OWNER TO root;

\unrestrict GuALePmRcHfzLs80Ry8ctptbvX8zYfdExuokpkUJmSJRdCXLs4VZPcFqN4Gx34b
\connect version_4
\restrict GuALePmRcHfzLs80Ry8ctptbvX8zYfdExuokpkUJmSJRdCXLs4VZPcFqN4Gx34b

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 6 (class 2615 OID 24577)
-- Name: core; Type: SCHEMA; Schema: -; Owner: root
--

CREATE SCHEMA core;


ALTER SCHEMA core OWNER TO root;

--
-- TOC entry 7 (class 2615 OID 24578)
-- Name: operation; Type: SCHEMA; Schema: -; Owner: root
--

CREATE SCHEMA operation;


ALTER SCHEMA operation OWNER TO root;

--
-- TOC entry 8 (class 2615 OID 24579)
-- Name: security; Type: SCHEMA; Schema: -; Owner: root
--

CREATE SCHEMA security;


ALTER SCHEMA security OWNER TO root;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 223 (class 1259 OID 24581)
-- Name: branch; Type: TABLE; Schema: core; Owner: root
--

CREATE TABLE core.branch (
    branch_id bigint NOT NULL,
    address character varying(255) NOT NULL,
    branch_name character varying(100) NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    hotline character varying(20),
    opened_date date NOT NULL,
    status character varying(20) NOT NULL,
    updated_at timestamp(6) without time zone,
    CONSTRAINT branch_status_check CHECK (((status)::text = ANY ((ARRAY['OPERATING'::character varying, 'CLOSED'::character varying, 'MAINTENANCE'::character varying])::text[])))
);


ALTER TABLE core.branch OWNER TO root;

--
-- TOC entry 222 (class 1259 OID 24580)
-- Name: branch_branch_id_seq; Type: SEQUENCE; Schema: core; Owner: root
--

ALTER TABLE core.branch ALTER COLUMN branch_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME core.branch_branch_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 229 (class 1259 OID 25017)
-- Name: class_schedule; Type: TABLE; Schema: core; Owner: root
--

CREATE TABLE core.class_schedule (
    schedule_id character varying(5) NOT NULL,
    end_time time without time zone NOT NULL,
    level character varying(20) NOT NULL,
    location character varying(50) NOT NULL,
    shift character varying(20) NOT NULL,
    start_time time without time zone NOT NULL,
    weekday integer NOT NULL,
    branch_id bigint NOT NULL,
    schedule_status character varying(20) NOT NULL,
    CONSTRAINT class_schedule_level_check CHECK (((level)::text = ANY ((ARRAY['BASIC'::character varying, 'KID'::character varying, 'ADULT'::character varying, 'ASSISTANT'::character varying, 'PERFORMANCE'::character varying, 'DAN'::character varying, 'SPARRING_TEAM_TIER_1'::character varying, 'SPARRING_TEAM_TIER_2'::character varying, 'SPARRING_TEAM_TIER_3'::character varying, 'FORMS_TEAM_TIER_1'::character varying, 'FORMS_TEAM_TIER_2'::character varying, 'FORMS_TEAM_TIER_3'::character varying])::text[]))),
    CONSTRAINT class_schedule_location_check CHECK (((location)::text = ANY ((ARRAY['INDOOR'::character varying, 'OUTDOOR'::character varying, 'ONLINE'::character varying])::text[]))),
    CONSTRAINT class_schedule_schedule_status_check CHECK (((schedule_status)::text = ANY ((ARRAY['ACTIVE'::character varying, 'INACTIVE'::character varying])::text[]))),
    CONSTRAINT class_schedule_shift_check CHECK (((shift)::text = ANY ((ARRAY['CA_1'::character varying, 'CA_2'::character varying])::text[]))),
    CONSTRAINT class_schedule_weekday_check CHECK ((weekday = ANY (ARRAY[1, 2, 3, 4, 5, 6, 7])))
);


ALTER TABLE core.class_schedule OWNER TO root;

--
-- TOC entry 232 (class 1259 OID 57838)
-- Name: coach; Type: TABLE; Schema: core; Owner: root
--

CREATE TABLE core.coach (
    coach_status character varying(20) NOT NULL,
    staff_code character varying(20) NOT NULL,
    user_id uuid NOT NULL,
    CONSTRAINT coach_coach_status_check CHECK (((coach_status)::text = ANY ((ARRAY['ACTIVE'::character varying, 'INACTIVE'::character varying, 'SUSPENDED'::character varying, 'RETIRED'::character varying])::text[])))
);


ALTER TABLE core.coach OWNER TO root;

--
-- TOC entry 228 (class 1259 OID 24915)
-- Name: student; Type: TABLE; Schema: core; Owner: root
--

CREATE TABLE core.student (
    start_date date NOT NULL,
    student_code character varying(50) NOT NULL,
    student_status character varying(20) NOT NULL,
    user_id uuid NOT NULL,
    branch_id bigint NOT NULL,
    CONSTRAINT student_student_status_check CHECK (((student_status)::text = ANY ((ARRAY['ACTIVE'::character varying, 'RESERVED'::character varying, 'DROPPED'::character varying])::text[])))
);


ALTER TABLE core.student OWNER TO root;

--
-- TOC entry 224 (class 1259 OID 24624)
-- Name: belt_promotion; Type: TABLE; Schema: operation; Owner: root
--

CREATE TABLE operation.belt_promotion (
    promotion_id uuid NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    current_belt character varying(20) NOT NULL,
    exam_date date NOT NULL,
    note character varying(500),
    result character varying(20) NOT NULL,
    target_belt character varying(20) NOT NULL,
    updated_at timestamp(6) with time zone,
    student_id uuid NOT NULL,
    CONSTRAINT belt_promotion_current_belt_check CHECK (((current_belt)::text = ANY ((ARRAY['C10'::character varying, 'C9'::character varying, 'C8'::character varying, 'C7'::character varying, 'C6'::character varying, 'C5'::character varying, 'C4'::character varying, 'C3'::character varying, 'C2'::character varying, 'C1'::character varying, 'D1'::character varying, 'D2'::character varying, 'D3'::character varying, 'D4'::character varying, 'D5'::character varying, 'D6'::character varying, 'D7'::character varying, 'D8'::character varying, 'D9'::character varying, 'D10'::character varying])::text[]))),
    CONSTRAINT belt_promotion_result_check CHECK (((result)::text = ANY ((ARRAY['PASSED'::character varying, 'FAILED'::character varying, 'PENDING'::character varying])::text[]))),
    CONSTRAINT belt_promotion_target_belt_check CHECK (((target_belt)::text = ANY ((ARRAY['C10'::character varying, 'C9'::character varying, 'C8'::character varying, 'C7'::character varying, 'C6'::character varying, 'C5'::character varying, 'C4'::character varying, 'C3'::character varying, 'C2'::character varying, 'C1'::character varying, 'D1'::character varying, 'D2'::character varying, 'D3'::character varying, 'D4'::character varying, 'D5'::character varying, 'D6'::character varying, 'D7'::character varying, 'D8'::character varying, 'D9'::character varying, 'D10'::character varying])::text[])))
);


ALTER TABLE operation.belt_promotion OWNER TO root;

--
-- TOC entry 231 (class 1259 OID 41454)
-- Name: coach_assignment; Type: TABLE; Schema: operation; Owner: root
--

CREATE TABLE operation.coach_assignment (
    assignment_id uuid NOT NULL,
    assigned_date date NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    end_date date,
    note character varying(255),
    assignment_status character varying(255) NOT NULL,
    updated_at timestamp(6) with time zone,
    schedule_id character varying(5) NOT NULL,
    coach_user_id uuid NOT NULL,
    CONSTRAINT coach_assignment_assignment_status_check CHECK (((assignment_status)::text = ANY ((ARRAY['ACTIVE'::character varying, 'SUSPENDED'::character varying, 'COMPLETED'::character varying, 'TERMINATED'::character varying, 'PENDING'::character varying])::text[])))
);


ALTER TABLE operation.coach_assignment OWNER TO root;

--
-- TOC entry 225 (class 1259 OID 24641)
-- Name: coach_timesheet; Type: TABLE; Schema: operation; Owner: root
--

CREATE TABLE operation.coach_timesheet (
    timesheet_id uuid NOT NULL,
    check_in_time timestamp(6) with time zone,
    created_at timestamp(6) with time zone NOT NULL,
    note character varying(500),
    status character varying(20) NOT NULL,
    updated_at timestamp(6) with time zone,
    working_date date NOT NULL,
    schedule_id character varying(5) NOT NULL,
    coach_user_id uuid NOT NULL,
    CONSTRAINT coach_timesheet_status_check CHECK (((status)::text = ANY ((ARRAY['PENDING'::character varying, 'APPROVED'::character varying, 'REJECTED'::character varying])::text[])))
);


ALTER TABLE operation.coach_timesheet OWNER TO root;

--
-- TOC entry 234 (class 1259 OID 74287)
-- Name: student_attendance; Type: TABLE; Schema: operation; Owner: root
--

CREATE TABLE operation.student_attendance (
    attendance_id uuid NOT NULL,
    attendance_status character varying(20) NOT NULL,
    check_in_time timestamp(6) with time zone,
    created_at timestamp(6) with time zone NOT NULL,
    evaluation_status character varying(20),
    note character varying(500),
    session_date date NOT NULL,
    updated_at timestamp(6) with time zone,
    evaluation_coach_id uuid,
    attendance_coach_id uuid,
    student_enrollment_id uuid,
    CONSTRAINT student_attendance_attendance_status_check CHECK (((attendance_status)::text = ANY ((ARRAY['PRESENT'::character varying, 'ABSENT'::character varying, 'EXCUSED'::character varying, 'MAKEUP'::character varying, 'LATE'::character varying])::text[]))),
    CONSTRAINT student_attendance_evaluation_status_check CHECK (((evaluation_status)::text = ANY ((ARRAY['PENDING'::character varying, 'GOOD'::character varying, 'AVERAGE'::character varying, 'WEAK'::character varying])::text[])))
);


ALTER TABLE operation.student_attendance OWNER TO root;

--
-- TOC entry 230 (class 1259 OID 25099)
-- Name: student_enrollment; Type: TABLE; Schema: operation; Owner: root
--

CREATE TABLE operation.student_enrollment (
    enrollment_id uuid NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    join_date date NOT NULL,
    note character varying(500),
    enrollment_status character varying(20) NOT NULL,
    updated_at timestamp(6) with time zone,
    schedule_id character varying(5) NOT NULL,
    student_user_id uuid NOT NULL,
    end_date date,
    CONSTRAINT student_enrollment_enrollment_status_check CHECK (((enrollment_status)::text = ANY ((ARRAY['ACTIVE'::character varying, 'RESERVED'::character varying, 'TRANSFERRED'::character varying, 'DROPPED'::character varying])::text[])))
);


ALTER TABLE operation.student_enrollment OWNER TO root;

--
-- TOC entry 226 (class 1259 OID 24677)
-- Name: auth_tokens; Type: TABLE; Schema: security; Owner: root
--

CREATE TABLE security.auth_tokens (
    token_id uuid NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    device_info character varying(255),
    expires_at timestamp(6) with time zone NOT NULL,
    refresh_token character varying(1024) NOT NULL,
    revoked boolean NOT NULL,
    user_id uuid NOT NULL,
    fcm_token character varying(500)
);


ALTER TABLE security.auth_tokens OWNER TO root;

--
-- TOC entry 233 (class 1259 OID 57876)
-- Name: role; Type: TABLE; Schema: security; Owner: root
--

CREATE TABLE security.role (
    role_code character varying(50) NOT NULL,
    description character varying(255),
    role_name character varying(100) NOT NULL
);


ALTER TABLE security.role OWNER TO root;

--
-- TOC entry 227 (class 1259 OID 24698)
-- Name: user; Type: TABLE; Schema: security; Owner: root
--

CREATE TABLE security."user" (
    user_id uuid NOT NULL,
    belt character varying(20) NOT NULL,
    birth_date date NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    last_login_at timestamp(6) with time zone,
    password_hash character varying(255) NOT NULL,
    phone_number character varying(10) NOT NULL,
    status character varying(20) NOT NULL,
    updated_at timestamp(6) with time zone,
    national_code character varying(50),
    role_code character varying(50),
    full_name character varying(100) NOT NULL,
    CONSTRAINT user_belt_check CHECK (((belt)::text = ANY ((ARRAY['C10'::character varying, 'C9'::character varying, 'C8'::character varying, 'C7'::character varying, 'C6'::character varying, 'C5'::character varying, 'C4'::character varying, 'C3'::character varying, 'C2'::character varying, 'C1'::character varying, 'D1'::character varying, 'D2'::character varying, 'D3'::character varying, 'D4'::character varying, 'D5'::character varying, 'D6'::character varying, 'D7'::character varying, 'D8'::character varying, 'D9'::character varying, 'D10'::character varying])::text[]))),
    CONSTRAINT user_status_check CHECK (((status)::text = ANY ((ARRAY['ACTIVE'::character varying, 'BANNED'::character varying, 'PENDING'::character varying, 'DEACTIVATED'::character varying])::text[])))
);


ALTER TABLE security."user" OWNER TO root;

--
-- TOC entry 3563 (class 0 OID 24581)
-- Dependencies: 223
-- Data for Name: branch; Type: TABLE DATA; Schema: core; Owner: root
--

COPY core.branch (branch_id, address, branch_name, created_at, hotline, opened_date, status, updated_at) FROM stdin;
1		Cơ sở 1	2026-01-19 00:22:51		2025-01-01	OPERATING	\N
2		Cơ sở 2	2026-01-19 00:22:51		2025-01-01	OPERATING	\N
3		Cơ sở 3	2026-01-19 00:22:51		2025-01-01	OPERATING	\N
4		Cơ sở 4	2026-01-19 00:22:51		2025-01-01	OPERATING	\N
5		Cơ sở 5	2026-01-19 00:22:51		2025-01-01	OPERATING	\N
6		Cơ sở 6	2026-01-19 00:22:51		2025-01-01	OPERATING	\N
\.


--
-- TOC entry 3569 (class 0 OID 25017)
-- Dependencies: 229
-- Data for Name: class_schedule; Type: TABLE DATA; Schema: core; Owner: root
--

COPY core.class_schedule (schedule_id, end_time, level, location, shift, start_time, weekday, branch_id, schedule_status) FROM stdin;
P14C1	19:00:00	BASIC	INDOOR	CA_1	17:30:00	4	1	ACTIVE
P17C1	19:00:00	BASIC	INDOOR	CA_1	17:30:00	7	1	ACTIVE
P22C1	19:00:00	BASIC	OUTDOOR	CA_1	17:30:00	2	2	ACTIVE
P23C1	19:00:00	BASIC	OUTDOOR	CA_1	17:30:00	3	2	ACTIVE
P25C1	19:00:00	BASIC	OUTDOOR	CA_1	17:30:00	5	2	ACTIVE
P26C1	19:00:00	BASIC	OUTDOOR	CA_1	17:30:00	6	2	ACTIVE
P32C1	19:00:00	BASIC	OUTDOOR	CA_1	17:30:00	2	3	ACTIVE
P34C1	19:00:00	BASIC	OUTDOOR	CA_1	17:30:00	4	3	ACTIVE
P36C1	19:00:00	BASIC	OUTDOOR	CA_1	17:30:00	6	3	ACTIVE
P37C1	19:00:00	BASIC	OUTDOOR	CA_1	17:30:00	7	3	ACTIVE
P43C1	19:00:00	BASIC	INDOOR	CA_1	17:30:00	3	4	ACTIVE
P45C1	19:00:00	BASIC	INDOOR	CA_1	17:30:00	5	4	ACTIVE
P53C1	19:00:00	BASIC	INDOOR	CA_1	17:30:00	3	5	ACTIVE
P56C1	19:00:00	BASIC	INDOOR	CA_1	17:30:00	6	5	ACTIVE
P64C1	19:00:00	BASIC	INDOOR	CA_1	17:30:00	4	6	ACTIVE
P67C1	19:00:00	BASIC	INDOOR	CA_1	17:30:00	7	6	ACTIVE
P23C2	21:00:00	ADULT	INDOOR	CA_2	19:30:00	3	2	ACTIVE
P26C2	21:00:00	ADULT	INDOOR	CA_2	19:30:00	6	2	ACTIVE
P24C2	21:00:00	DAN	INDOOR	CA_2	19:30:00	4	2	ACTIVE
A21C1	11:00:00	FORMS_TEAM_TIER_1	INDOOR	CA_1	09:00:00	1	2	ACTIVE
P21C1	19:00:00	SPARRING_TEAM_TIER_1	INDOOR	CA_1	17:00:00	1	2	ACTIVE
\.


--
-- TOC entry 3572 (class 0 OID 57838)
-- Dependencies: 232
-- Data for Name: coach; Type: TABLE DATA; Schema: core; Owner: root
--

COPY core.coach (coach_status, staff_code, user_id) FROM stdin;
ACTIVE	VQ_datnt_311005	05824b7a-d636-48e2-8825-9342f4b94b93
\.


--
-- TOC entry 3568 (class 0 OID 24915)
-- Dependencies: 228
-- Data for Name: student; Type: TABLE DATA; Schema: core; Owner: root
--

COPY core.student (start_date, student_code, student_status, user_id, branch_id) FROM stdin;
1905-07-07	VQ_nguyennk_290709	RESERVED	0e4574d4-c90b-4d5f-98a9-f6c261e51d74	1
2018-06-01	VQ_anhvn_290710	RESERVED	2655fbb4-aa36-463b-8bd8-a0c68280ab41	1
2017-10-01	VQ_phucvh_111209	RESERVED	3d709dd8-1f0f-46ba-b934-8ef93bc60f9e	1
2015-05-01	VQ_phuongdx_201111	RESERVED	9699ec0a-51f5-4ef7-a42b-a0afd4c8afd9	1
2018-06-01	VQ_ducvh_050906	RESERVED	bffdca98-b6cb-4bc0-ae64-33dd4cfc4b86	1
2019-06-01	VQ_nambb_181008	ACTIVE	7fc3acfa-9508-435f-9566-05841490cfa2	1
2016-10-01	VQ_quangnm_010911	RESERVED	46c9c1a3-7cbf-4265-a3ed-e37dca5387ec	1
2016-05-01	VQ_anhtv_111108	RESERVED	75c81a0b-eec3-4b1b-acef-00c302ab5a35	1
1905-07-07	VQ_minhnt_110214	RESERVED	934f1c68-f99a-43a5-9156-f4440315f99e	1
1905-03-05	VQ_quanva_271214	RESERVED	9472c5ff-8724-4b13-b0a8-4109f0683a57	1
1905-07-10	VQ_anhtp_110814	ACTIVE	92fe921e-6bae-414c-a563-79a6fe3bf371	1
2020-06-01	VQ_vynh_171211	RESERVED	8b040a11-bd59-4d2b-8883-a82ff9aa1cc9	4
2020-06-01	VQ_huyhq_060115	ACTIVE	dab84f92-83bd-4132-bffc-341ffaf0119e	1
1905-07-11	VQ_sonnt_180613	ACTIVE	6b232962-cad6-4bcc-907a-689af72b2599	1
1905-07-11	VQ_hoangvt_191112	RESERVED	525c6226-9a9f-43b3-84e8-6bb4572df8a0	1
1905-03-05	VQ_khanhdg_100711	RESERVED	e93a81a7-3da2-4acf-8307-a2ed10d734bd	1
2018-04-01	VQ_chitq_170612	ACTIVE	42a8300b-bd95-4713-b2a6-6e721f81a1d6	1
2022-05-01	VQ_khangnm_271214	RESERVED	8a93cc46-1cc3-4df5-8028-e3dea461bc40	1
1905-03-05	VQ_lamnt_281212	RESERVED	71d702cc-cf34-4ed6-bfdd-de9ca32d399a	1
2021-06-01	VQ_bachng_070915	RESERVED	a3ca70e3-75ec-453f-9f3e-bfded87d26bd	1
2018-06-01	VQ_anhdn_060514	ACTIVE	8dbb9ffc-334e-4516-8ed6-8683d83b8cc0	1
2018-06-01	VQ_anhdh_081011	RESERVED	0869e59c-d7d3-4124-b9e6-40cbb159c9eb	1
2021-06-01	VQ_uyennn_050712	RESERVED	cc48f30c-0c48-4411-897f-0a352345054c	1
2021-06-01	VQ_khoanv_311209	RESERVED	e2ce21d5-d8de-4bb5-b43f-e7e1cf526fec	1
1905-03-05	VQ_giapbd_260711	RESERVED	6dbfc7ae-f8a8-4851-b1a8-898736ed394a	1
1905-03-05	VQ_binhnd_140115	RESERVED	599c1efe-3dfa-4075-b2e7-ac9f2cec697e	1
2022-06-01	VQ_hungnd_220816	ACTIVE	a5f790f4-7fec-46ec-a00a-1721375f0680	1
2022-08-01	VQ_baonng_140615	ACTIVE	6e6869bb-a1d9-4ace-b12a-9f64359135c0	1
2023-07-01	VQ_huyvn_281113	ACTIVE	6478458b-f5e1-487e-91e7-d3911e4d423b	1
2021-05-01	VQ_trucnnt_150711	RESERVED	df61c3f3-a0e9-429b-81e7-acd86aa7b682	1
1905-03-05	VQ_chauphm_101012	RESERVED	7d5b47e7-8c08-47b3-bff9-7d86843df449	1
2019-06-01	VQ_khangnd_040112	ACTIVE	cc15d6b0-8ab7-4f82-b3b0-6d8580f2f631	1
1905-03-05	VQ_dungtd_230409	RESERVED	d7295ec7-90ce-4a3d-8a9e-62c8742626e0	1
2023-08-01	VQ_giangnth_050606	RESERVED	6ba5f279-6da0-4e68-94d8-f32e6c5c7cc5	1
2022-06-01	VQ_lamlk_150716	RESERVED	7c2bc1ad-7c9d-4c56-8e18-cf7fc69c422c	1
1905-07-10	VQ_yennth_251006	RESERVED	4901e1f7-fdf2-486a-ae15-23b0349036c3	1
1905-03-05	VQ_nguyendmk_010216	RESERVED	bfe62ea7-650d-41f6-aee6-63dfb226fae4	1
1905-03-05	VQ_nguyendt_020914	RESERVED	37fecaa8-5dea-4080-ba77-679aa90fe8a4	1
2022-06-01	VQ_anhnvc_260213	RESERVED	13b016ac-beb3-452c-a13a-1a57c66ecf52	1
2022-06-01	VQ_anhnvd_190615	RESERVED	8c601ee7-282e-4400-a98d-40be1fa43639	1
2022-06-01	VQ_anhphc_221014	RESERVED	a7a2d5fd-fe64-46f7-97a9-42ce685815fd	1
1905-03-05	VQ_nhidy_210706	RESERVED	0a289f09-52b3-42d8-948f-c3575451366d	1
2022-08-01	VQ_linhnnk_120106	RESERVED	8f52fd5d-aadf-4f65-a43b-498b1d4b984a	1
2022-07-01	VQ_ducnt_080215	ACTIVE	8cc96b05-8c26-4e93-8191-eaa046349a4e	1
2022-07-01	VQ_hannb_061011	RESERVED	d40aac7c-c83a-4a97-ac1b-cad88433c3d6	1
2022-03-01	VQ_baolt_280409	RESERVED	8105242c-9a4d-4abf-97a1-57eb88f36233	1
1905-03-05	VQ_hunglm_270715	RESERVED	a87afa64-367a-4ac0-9925-3686c2f464f0	1
1905-03-05	VQ_hungng_090407	RESERVED	039d1e38-fbfd-468e-8509-398df69d2279	1
2023-05-15	VQ_quannhm_230412	ACTIVE	d41a701d-a53f-4af8-b5b7-20c96f62f505	2
2023-03-01	VQ_hoangds_150214	ACTIVE	c51ea13e-a590-4617-8cb4-dd39fa2ad964	1
1905-03-05	VQ_baopd_141111	RESERVED	66a69113-1e6f-4c4b-9629-502c93057976	1
1905-03-05	VQ_lienbmk_131112	RESERVED	b9663a6a-1af7-41cf-b9fa-cfa8ceff551d	1
1905-03-05	VQ_chaulb_071112	ACTIVE	d67e7509-e231-4d27-a067-a283591dee66	1
1905-03-05	VQ_dungnq_120714	RESERVED	17af1ee7-6ee2-4475-9a14-618b0e0f2889	1
1905-03-05	VQ_minhng_170816	ACTIVE	d6cc7256-5ebc-4bcd-a534-05233ec84686	1
1905-03-05	VQ_longdm_100418	ACTIVE	46449bfe-ca8c-42be-907d-f83db596319e	1
1905-03-05	VQ_anhdd_110109	RESERVED	74b4d5f8-76c5-4e40-97b1-f6c73d30f833	1
2023-04-01	VQ_uyenltt_240709	RESERVED	fb2b98f6-1625-4cd7-a7b4-b6ad8480adb4	1
2023-04-01	VQ_sanglt_260313	ACTIVE	64ffadb2-0987-4d90-bed8-5be05e2a1949	4
2023-07-01	VQ_bachdx_010916	RESERVED	215a2903-25ef-4fc8-a1bf-c97206eddf54	1
1905-03-05	VQ_thangbn_100711	RESERVED	ddf3a282-c7b7-4f4d-8195-d8477ba50f60	1
1905-03-05	VQ_trongnp_180210	RESERVED	f0532cf4-7486-4496-83fc-f7040d72459c	1
1905-03-05	VQ_bachnc_250316	RESERVED	e357e0f7-d0e2-4e42-a957-637b92d6caef	1
1905-03-05	VQ_ducvm_071214	RESERVED	1a3c0323-eee7-43fd-a7cd-03867cff5e77	1
1905-03-05	VQ_dungnc_270513	RESERVED	8cd31284-5cfd-438e-a7e8-66f9140c95b5	1
1905-03-05	VQ_anhntd_230113	RESERVED	02c24aff-ab2d-405a-bdbe-fdab7196fe45	1
2025-12-12	VQ_linhdt_160803	ACTIVE	08774921-e134-4342-a2a0-65568ffa22bf	2
1905-03-05	VQ_sonhm_091115	ACTIVE	891d6825-d631-4a8b-947c-6844f077706d	1
1905-03-05	VQ_chiennm_061008	RESERVED	9767b4e6-8f19-4379-aae3-a88d9230361e	1
2023-06-01	VQ_chitht_260209	RESERVED	f2bbb2ab-3f1f-4cd4-b0e8-0ab1d7740038	1
1905-03-05	VQ_chind_150516	RESERVED	a009e4f1-efdb-4ba1-b817-ec933073c659	1
1905-03-05	VQ_diepnn_021014	RESERVED	75398d13-9231-4022-9b15-171c1d150bae	1
1905-03-05	VQ_hoangqm_290912	RESERVED	34bc639f-10b3-4248-b10c-87b463362707	1
1905-03-05	VQ_bachtx_050116	RESERVED	c418966a-eeae-45ac-97c3-31fb23f688a4	1
1905-03-05	VQ_nganvhp_240414	RESERVED	744a9f4a-1a60-47ac-8cf4-1badb6d51bf7	1
2023-07-01	VQ_dongds_221013	RESERVED	7eeab8ed-e8a3-49f3-a2c3-fa96dc9f3a78	1
2023-08-01	VQ_longtt_191214	RESERVED	9cf7feba-b174-4075-8cc3-370a52ded9a6	1
1905-03-05	VQ_lamnl_271210	RESERVED	d04d870e-28e4-4cfb-a5e4-783dfcf6ddbf	1
2023-06-01	VQ_anhtm_181113	RESERVED	475400c5-b5fe-4661-a307-0c0c90a8bd34	1
2023-06-01	VQ_toantdk_280610	RESERVED	5fbca1fe-baa2-4d1f-a2e4-fcd7fa96e6f6	1
1905-03-05	VQ_phongth_060914	RESERVED	b9387024-f325-41f7-b764-36c9f2bb8e93	4
2023-06-01	VQ_ducbb_181008	RESERVED	907134d6-ec6a-4ac8-bdab-fe1a92fbd0b7	4
2018-06-01	VQ_bachnh_040112	RESERVED	1547a2b7-99ab-49ef-abdf-3a19393b5934	1
2019-05-01	VQ_diepdt_060211	RESERVED	81c47d72-8a90-407c-ab54-d93ec4dcf786	4
1905-03-05	VQ_linhdvb_040213	ACTIVE	9180cc2b-4c6a-4d2f-b41f-3928f3b0cef5	1
1905-03-05	VQ_hungcd_120411	RESERVED	d7cb65a1-713b-49d9-9764-ff198e3108c8	4
2020-05-01	VQ_nganht_110611	RESERVED	ddc05fb2-4a3c-45c8-8eec-e9c16cda3ef7	4
1905-03-05	VQ_andp_291013	RESERVED	fd212e36-04b6-4c3d-93ca-a8cd8aa4ff0c	4
2019-06-01	VQ_ducpm_061011	RESERVED	79428096-dcfb-4e96-883a-c9aa216a1b55	4
1905-03-05	VQ_hungvds_251110	RESERVED	511725f1-06ae-45df-a13a-ef95ae8bb094	4
1905-03-05	VQ_khanhnv_221011	RESERVED	e47d852f-a96a-41bc-9629-47a71ed90de1	4
1905-03-05	VQ_tungna_120915	ACTIVE	8fbf75ef-7f7c-4386-8c8d-f455d28bec22	4
2022-09-01	VQ_datnt_231214	RESERVED	62ea865a-c845-4464-a55b-cef8abb19dee	4
1905-03-05	VQ_tubt_171014	RESERVED	b388f848-0aaa-41d1-82df-adea94932725	4
1905-03-05	VQ_datdt_150408	RESERVED	5e9202e3-b4c9-43ce-8136-7a6676fb6585	4
2018-10-01	VQ_andnm_140910	ACTIVE	9a622456-c64e-4d88-993c-f76e3ad2ba30	4
1905-03-05	VQ_minhtt_300914	ACTIVE	75729029-196a-48cb-b296-a23e40abd82e	1
1905-03-05	VQ_thanhnn_040814	RESERVED	da9905a4-6cf3-4e39-95aa-91ebc5cdaf5f	4
1905-03-05	VQ_hiepnh_051015	RESERVED	c7179b16-5797-4987-b391-7ec5794295fe	4
1905-03-05	VQ_hadt_250212	RESERVED	6dee475e-c21b-47dd-8e7d-ff2836bd202b	4
1905-03-05	VQ_hadd_230509	RESERVED	3ef63aec-53a8-4583-b109-b704baf753b1	4
1905-03-05	VQ_ducvh_240308	RESERVED	2b914d10-71a2-4b11-b1f8-65973fd1217d	4
2023-03-01	VQ_hatk_271011	RESERVED	56661186-9275-4d65-82bf-e9fc3b1f4ed9	4
1905-03-05	VQ_anhnq_260815	RESERVED	73fb5bb7-d281-4fdc-bb36-0f861c1441ef	2
1905-03-05	VQ_ducdm_011016	RESERVED	1f4c3dd0-121e-4f50-88c3-0e9966b0533a	1
1905-03-05	VQ_dungdq_191117	RESERVED	f3dfd3b9-a5c2-44ef-827e-921a2cf79868	1
1905-03-05	VQ_vynnv_210811	RESERVED	56ce5cc9-7c04-4923-b91e-ecfbc90750ac	4
1905-03-05	VQ_dungnt_140113	RESERVED	fda77b0b-ea9c-4485-b628-3abf33cd5f47	4
1905-03-05	VQ_baopq_160515	RESERVED	c5a39ac8-5a02-4c32-9aab-f1f2205880d8	4
1905-03-05	VQ_nhidl_231015	RESERVED	ab2cd57a-390e-4125-9e51-0c0a8db82483	4
1905-03-05	VQ_tuongdg_270411	RESERVED	51d9d59d-dd62-4983-b21b-33b11f6f1c02	4
1905-03-05	VQ_linhdpn_081112	RESERVED	c3af8ea0-c471-46be-989e-553dc0d484f8	4
1905-03-05	VQ_myth_180416	RESERVED	dc24cd53-8228-4afa-843a-ad1fd0a29f66	4
2020-06-09	VQ_tunda_210414	ACTIVE	4434f3d2-2fd0-408a-ba73-c9ebe9a37a4e	5
2020-06-09	VQ_phuongnm_201213	RESERVED	510d66f8-6d92-4c4c-8496-7b58da27a1de	5
1905-03-05	VQ_hieuht_040614	RESERVED	62cb7d59-be07-4198-befc-f1652ffb3a4e	5
2020-06-09	VQ_anhpnq_281113	RESERVED	3c96fbc2-d304-46de-91b9-472f082239de	5
1905-03-05	VQ_duytq_080612	RESERVED	f7676746-1fef-449d-938e-cff85b04a20e	5
2020-06-09	VQ_thinhhq_050911	RESERVED	ad30bda2-eebd-4531-8030-fac97d1ff2cd	5
2020-08-01	VQ_namdn_110114	ACTIVE	5f4e5c65-3320-483b-b7dd-ce20e40b34d3	5
2021-05-01	VQ_manhvd_090215	ACTIVE	49092636-41f8-45d4-abc5-71acbddf5324	5
2021-05-02	VQ_anhpb_111213	ACTIVE	32482e3c-6c10-46ac-80ad-1c318825a8ce	5
2021-05-03	VQ_ngochm_170913	RESERVED	2719794d-b065-4a42-9237-f7d0798af0f4	5
2022-10-01	VQ_minhtqt_220216	RESERVED	7b0a9f71-6691-4b37-9a96-232b50fd050e	5
2022-06-01	VQ_thuymp_060112	ACTIVE	437f5730-eb1b-4457-9ce7-2a8f73ce1718	5
1905-03-05	VQ_huyentn_080707	RESERVED	96963ccc-2fef-44ba-afac-fda85d384f02	5
2022-07-01	VQ_anhmx_030514	ACTIVE	44fa5bdd-396f-4caf-b70c-24855268fcf7	5
2022-07-02	VQ_huongpt_290713	RESERVED	687a47d6-4e48-4ae6-8dc2-76265952c823	5
2020-10-01	VQ_loikt_291213	ACTIVE	bfa3d344-2c52-4545-9be6-cbb9442a8968	5
2022-08-01	VQ_quangdm_181012	RESERVED	3435ae4c-50c9-4bc8-9c24-a21699e2ba80	5
2021-10-01	VQ_thanhptp_130113	ACTIVE	2f3678e9-1d1a-4675-aca5-9fa88375a97d	5
2022-05-01	VQ_quynhkt_200513	ACTIVE	262b15ac-d4ee-4088-96bb-e36f2096d77e	1
1905-03-05	VQ_namph_080712	ACTIVE	897c49e9-84df-408a-97ae-82f89ab835a8	3
2023-03-01	VQ_quanht_310116	ACTIVE	68ddf397-64f9-4b35-a18b-e4b68570246a	5
2022-07-01	VQ_hoangnd_110413	RESERVED	87b8668d-3dd5-49af-aafc-b3050d7967ca	5
1905-03-05	VQ_khanhpg_050917	RESERVED	8d6eb760-6431-4bd9-9a9a-05b7c5fe788b	5
2022-05-01	VQ_vynn_150114	RESERVED	9c230429-9c43-4f49-917a-6d829ce5e07b	5
2022-05-01	VQ_dangnh_150217	ACTIVE	108c0424-65ae-40ef-9952-a95d5ca58aba	5
2023-03-01	VQ_tungpa_070917	ACTIVE	f6cd6db2-00fd-4245-b728-aad7caff3ae1	5
2023-06-01	VQ_anhhh_180510	RESERVED	df4ef95b-caae-46c1-8999-e764ba308d8a	5
2023-06-01	VQ_nhitva_220713	RESERVED	038415b3-1391-4834-a20a-d20683d535b3	5
2023-06-02	VQ_datnt_160916	RESERVED	f1b88d8e-5dcc-420f-85ba-4edd4c3a5f54	5
2020-06-09	VQ_nhint_040908	RESERVED	6884b849-367a-4e92-b5dd-6133f06e653f	5
2023-07-01	VQ_lamtbs_021010	RESERVED	5ac5f674-d085-44d0-bd8f-a8b2a3304495	5
1905-03-05	VQ_lamnth_120314	RESERVED	c41e8c3a-041a-42b9-96a0-342d6b467a98	5
2023-06-01	VQ_khoidm_091113	RESERVED	90522382-88f0-47ab-9a20-03a80af53870	2
2022-10-01	VQ_anhtn_250315	ACTIVE	359283fb-b742-47ca-b219-58735a88197d	2
2022-10-01	VQ_namdt_130815	RESERVED	273a4753-0d8d-4849-a440-c596016bc7d3	2
2022-10-01	VQ_baopg_040508	RESERVED	23c99f92-4e89-4bc0-a286-3cb158683c16	2
2022-10-01	VQ_trungnh_070114	RESERVED	d27b7058-9593-4b74-8187-07ba666c80ab	2
2022-10-01	VQ_dungnh_290612	RESERVED	b2b74f2b-fdc6-46bf-9cb5-7fa78e492a91	2
2022-10-01	VQ_anha_050716	RESERVED	1e3f336b-d429-4a4b-9e48-267008eeee05	2
2022-10-01	VQ_hoangdbl_020509	ACTIVE	ee7de281-1d5a-4aa5-b1df-b0ec7b8aff29	2
2022-10-01	VQ_phucnd_070316	ACTIVE	220d646e-fd5a-43e6-9413-26c1556b26ec	2
2022-10-01	VQ_anhnnh_140715	ACTIVE	e1ab0bef-3b36-45b5-99a0-fc0e8d2fbc1a	2
2023-06-01	VQ_khuenm_240914	RESERVED	3f98e011-43cb-47e8-8b63-667061b9ea08	2
2022-10-01	VQ_lamnlt_111115	RESERVED	92227157-3db4-491e-ba7e-f4f3efb8f123	2
1905-03-05	VQ_datcvt_150217	RESERVED	f5dd6619-a67d-43ab-bc49-f59162f94dcc	2
2023-06-01	VQ_nguyentht_131212	RESERVED	3e8c4db7-acb8-4408-bf87-928be0e4f14f	2
1905-03-05	VQ_chaupn_100209	RESERVED	da84816b-d60f-49c7-8cc5-facfc23bfb29	2
2023-06-01	VQ_annnk_010512	ACTIVE	2c5e22fa-31b3-44bb-b78b-d32b7b319801	2
2023-06-01	VQ_ducht_170116	ACTIVE	edc7827b-4162-43e7-9cba-9dda8508fcc8	2
2023-06-01	VQ_ngochm_201214	RESERVED	e4d37a6a-3378-4437-bea2-8c23814a9e9b	2
2023-06-01	VQ_hoangnd_210312	RESERVED	b74488e6-f984-4003-9656-25c196f21c6c	3
2023-07-01	VQ_linhnh_280715	RESERVED	e56cb7ff-1f04-44b6-8ca8-846e13c981d2	3
2023-07-01	VQ_ductt_251012	RESERVED	ec7c9c62-154d-451d-96f3-4319b1c6cf99	2
2023-06-01	VQ_giangnt_161012	RESERVED	86c9fa13-729e-411f-b36a-308277ecf7a0	2
1905-03-05	VQ_vytk_201115	RESERVED	cbf0d709-8d11-4003-b77b-e0342a29b5d7	2
1905-03-05	VQ_thaita_191109	RESERVED	32f80c1e-fcf7-42bd-9d6a-33ac2a2df47c	2
1905-03-05	VQ_phuclm_140715	RESERVED	da149da3-2f41-465d-a45d-4bdbc68ea5c7	2
2023-09-14	VQ_huyng_141117	ACTIVE	f2856746-f62f-4b02-b9fc-317a63d8408b	2
1905-03-05	VQ_phucdtm_080705	RESERVED	478aea7b-4f03-45e9-9447-2546fee74b3a	2
1905-03-05	VQ_nguyendk_141113	RESERVED	ddf544d6-a4e8-496a-b5d3-7813ff0c9e46	2
2023-05-01	VQ_vydp_081109	RESERVED	fa64a57a-25f8-4666-81dd-1a3a9384534c	2
2023-03-01	VQ_chaubd_251212	RESERVED	1f66beed-25c7-4119-a6de-a29140d27e8e	2
1905-03-05	VQ_anhnh_140406	RESERVED	fe560f6b-92c1-4f57-97b3-4a9251f12c67	2
2023-04-01	VQ_anhpnm_310511	RESERVED	e686020d-a810-4f10-b09a-80b7851f469c	2
2023-04-02	VQ_quangplv_240915	RESERVED	021939b5-e60a-4677-bee7-fea21ed050a3	2
1905-03-05	VQ_anhndp_250511	RESERVED	ff1d8f55-063f-4054-99f6-578c14f925d9	2
1905-03-05	VQ_annb_271213	RESERVED	82739116-d01a-4934-b7c1-502cf3fe25f7	2
1905-03-05	VQ_minhtq_160115	RESERVED	a0dd8db3-0dc1-47a4-97f6-ecc6931b7bbf	2
2023-07-01	VQ_linhtp_240812	RESERVED	559476a2-3933-4a72-90d2-6fd972806a01	2
2023-06-01	VQ_longdd_250312	RESERVED	8d2f2a3d-0d38-4402-b060-c50167c2cbf4	2
1905-03-05	VQ_thanhdm_080714	RESERVED	73c2e92b-df45-4e1c-b428-5373f008309d	2
2023-06-01	VQ_locnd_121112	RESERVED	a62a0b92-5cf7-4c4e-8db8-8b37688644cc	2
2023-06-01	VQ_minhnh_151012	ACTIVE	1c903ea1-fbbd-460e-9b19-d34c880c7041	2
1905-03-05	VQ_vynn_030914	RESERVED	d801d2a1-8981-4910-a9f7-bdeca564d5bb	2
2023-06-03	VQ_anlt_201013	RESERVED	d205ee43-f477-4738-8866-8f98b0c32120	2
2023-05-01	VQ_hungnh_130212	RESERVED	7481ab2e-945b-4b79-976b-7d05c86bd21f	2
2023-06-01	VQ_cuongnh_011213	RESERVED	15846a2a-330f-4ab9-ad60-609c247ee8c6	2
2023-07-01	VQ_nhitd_201115	ACTIVE	fe6bee71-636a-4882-a740-a948d19d2902	2
2023-07-01	VQ_phongln_270516	ACTIVE	5c490738-ae28-4520-99e2-96f7983758cc	2
2022-10-30	VQ_halt_271115	RESERVED	d8d3d488-f3a6-47f1-bb41-74e72cfb2a60	2
2022-10-01	VQ_lh_260912	RESERVED	53d0f814-785f-4de5-87f0-eb77b841bc5c	2
1905-03-05	VQ_huongndm_170809	RESERVED	5cc73581-37f6-41f0-b47f-0aab2cdfdbfe	2
2023-12-01	VQ_anng_251114	RESERVED	488f56f4-c8f9-4a7f-baed-b02b3c80750a	2
1905-03-05	VQ_phuongvh_021013	RESERVED	7dde5b34-b961-41d7-aa7e-0f90d705de62	2
1905-03-05	VQ_antk_070616	RESERVED	53ac3d84-6a8c-4377-8764-9eae958ee89c	2
1905-03-05	VQ_vuln_300415	ACTIVE	6487e237-11f5-4293-a6b8-78ecaee8e3db	3
2023-04-01	VQ_dungnt_100816	ACTIVE	dec2f031-4c35-462c-ab58-81e3bcafff69	3
1905-03-05	VQ_quangtm_101114	ACTIVE	3b26abcf-3814-480c-863c-7f74bc63b5ba	3
2023-07-01	VQ_chaupnk_020112	ACTIVE	0ed51635-1a12-4bec-a859-f38f10852f93	4
1905-03-05	VQ_dungdc_050416	ACTIVE	d957e043-43fe-49be-9f57-5dc079b1c7f6	3
1905-03-05	VQ_chidk_090411	RESERVED	c1e9034a-4209-4e58-8f63-788ae0d41d54	3
1905-03-05	VQ_cuongvm_060110	ACTIVE	fef6fed1-e5d1-44c7-9b2b-070c983a60e4	1
2023-06-15	VQ_quantt_190614	RESERVED	fd091323-a230-4a07-a3d4-70885be0c6c5	3
1905-03-05	VQ_thaott_120617	RESERVED	6eb5ff6e-264f-4f43-9b41-196ba7cb4dc9	3
1905-03-05	VQ_kiennt_271017	ACTIVE	f29a0f4e-4e49-429c-a5c8-90a0f82241df	3
1905-03-05	VQ_longpku_271115	RESERVED	6e5f852b-4927-4c10-8120-fca4a02928ec	3
1905-03-05	VQ_nganhb_130913	ACTIVE	2b3eac67-6225-479d-b51d-fa0c3558092e	5
2023-05-01	VQ_chidy_260214	RESERVED	01191fac-bb91-44a1-820d-6569191b2d65	3
1905-03-05	VQ_anhnd_090112	RESERVED	d5be10d1-b6ee-4e77-95a0-70e5a845da94	3
1905-03-05	VQ_duynd_060515	RESERVED	963b9b5b-e676-46bb-9b29-52a9a1589e5b	3
1905-03-05	VQ_tuyentq_301207	ACTIVE	d4a37023-899c-4540-a9d5-c0b8b49c247f	2
1905-03-05	VQ_vinhnv_00	RESERVED	e59764b3-7f7e-4d88-ba27-112220fdbcd4	3
1905-03-05	VQ_sonhb_270315	RESERVED	ca8cb375-b129-4a07-bcd9-ff4220d30243	3
1905-03-05	VQ_anhtpm_081116	ACTIVE	483af7ae-90ab-48a9-84f3-df7d886e4afd	3
1905-03-05	VQ_nguyenhb_240112	RESERVED	285e32ff-eb31-446a-ad0b-17bfcffdcbc8	3
1905-03-05	VQ_bachnh_131217	ACTIVE	0b116383-e26f-407a-96a1-739a38cba3fc	3
1905-03-05	VQ_nganhnk_300710	ACTIVE	1ad18027-0622-4aa0-b80f-db7965dd3057	1
2023-07-01	VQ_nhidp_110111	RESERVED	feeeda94-c05b-44f1-8a2b-dfcb97645f9f	4
1905-03-05	VQ_khangdnm_200914	RESERVED	27153ef4-4825-4feb-8dff-bea069b5e64a	4
2018-03-01	VQ_datdv_030806	RESERVED	e7e15420-34cc-4428-8361-2d3019c389e2	1
1905-03-05	VQ_trietvm_260508	RESERVED	50740edd-625a-48f0-ac77-6a93a4b1e79a	1
1905-03-05	VQ_hieunm_070705	RESERVED	63db3e8c-d448-46a5-94b7-6e69cc456673	1
2019-05-01	VQ_nhintt_160211	RESERVED	c3388532-882b-4a33-936a-6914f8d23f2b	4
2018-06-01	VQ_annv_110412	RESERVED	6f0e4078-055d-424e-a484-1458e157c6d6	4
1905-07-11	VQ_linhnn_120206	RESERVED	3b4435e0-e2ac-4669-aca5-5e1bc5b76713	1
1905-03-05	VQ_hungvn_251010	RESERVED	d28c096d-5e42-48e4-8e6a-ecae3bcbf129	4
2016-07-01	VQ_baovq_121108	RESERVED	8803345b-3583-4ca9-ada4-685e22e012c4	1
2023-05-01	VQ_minhth_271115	ACTIVE	320a392a-b1f8-4f93-a0ee-e213ae6f5b36	1
2023-05-01	VQ_trieuth_271115	ACTIVE	73ae39be-df77-4ce9-830d-965d62e649fa	1
1905-03-05	VQ_khanhpg_100612	RESERVED	838ce3b1-ac79-4bd0-9ca4-d857ca9f6e15	2
1905-03-05	VQ_thaodp_300411	RESERVED	c3ca6e99-4656-44c6-85c6-a52909af364b	1
2023-08-01	VQ_vynd_291122	RESERVED	59dafb3d-ca70-4d06-ac1f-dcb8e69d8af6	5
2020-06-01	VQ_chaunm_130912	ACTIVE	cb2d193b-971b-40c7-9f67-bc09b21e231d	1
2017-08-01	VQ_tungnt_040112	RESERVED	2ae1cc72-bcd4-4783-9e1e-951392de7ffc	4
2017-08-01	VQ_mainht_311009	RESERVED	4acc8fdb-a19e-4b58-9cb8-9306ee8cb987	4
2023-09-13	VQ_giangdh_180912	RESERVED	feb02c8a-2d87-48b4-954c-eb0093928b22	3
2023-09-11	VQ_longnnh_060212	ACTIVE	d4536bcf-467c-4d7e-ba17-5f01d5e447c9	4
1905-03-05	VQ_lamnt_131216	RESERVED	b9daf152-9d0c-43b1-a935-38fe9ef3a7b4	2
2023-09-01	VQ_anhbh_280316	ACTIVE	3e13ca9d-e1c1-4fba-a68f-6d74039295bb	2
1905-03-05	VQ_linhtp_040711	RESERVED	48447c78-258a-412b-8f80-04e2fc9a6be1	4
2023-08-01	VQ_hant_310112	ACTIVE	06f09f51-0d78-471e-a2f0-29bd7ec04a88	2
1905-03-05	VQ_huyng_040508	RESERVED	22fd52e1-7561-4096-a3d5-b9982d5f75f9	2
2023-09-01	VQ_anhnh_110515	RESERVED	0713147f-5b81-4c5d-8213-3bf7f96ee375	2
1905-03-05	VQ_khangtm_081212	ACTIVE	d633c80e-63d0-488e-87fc-f45e0b8f69af	1
1905-03-05	VQ_minhth_071215	RESERVED	e081fcad-c256-4da6-85a3-ffd3ac6436f3	5
1905-03-05	VQ_linhhp_081114	RESERVED	6e68b712-ea72-4e80-aed7-33ec73777f00	3
2023-10-01	VQ_dunglt_080817	ACTIVE	50f154be-6cac-40ca-9ed4-b7e9c1098c76	2
2023-10-01	VQ_anhnt_151116	ACTIVE	0e5f4b1a-0ea2-40f2-b3d3-0a4f7c909dff	5
1905-03-05	VQ_linhkt_041212	RESERVED	cc5fd590-6804-4155-bc6c-a06fbea44031	3
2023-11-01	VQ_minhlt_011111	RESERVED	617dda74-5e02-4cbb-a594-5c5c9bcf0c61	1
2023-11-01	VQ_khangvd_251115	RESERVED	a65894da-52ac-4de0-87a7-5a59cc8df9d8	2
1905-03-05	VQ_minhtd_240515	RESERVED	2895cec8-11b1-4bc2-a5a2-bbfaafdcad09	2
1905-03-05	VQ_tramnnb_111211	RESERVED	85eeb735-a5b9-4107-bf8d-164dcf5271ef	3
1905-03-05	VQ_truonglm_060816	RESERVED	c1489fef-b3f0-4be3-afee-84b9f843cb12	2
2023-12-01	VQ_khanhlq_091113	RESERVED	eec9312e-8bfb-4d10-864c-6ce572d8c5d9	1
1905-03-05	VQ_lamtt_210616	RESERVED	427fdb9d-4442-45e5-841f-146650d078ce	2
1905-03-05	VQ_minhdn_260411	RESERVED	4fd4988f-62fa-4d77-ae56-f03817fe6015	1
2023-12-01	VQ_thuccx_121013	ACTIVE	9aae40a1-4e4c-4f4f-8795-4399baae7cd1	1
1905-03-05	VQ_anhtp_121015	RESERVED	4671074e-0777-4f3a-a4fd-389a58496aab	1
2023-12-01	VQ_minhntb_230111	RESERVED	06cfe763-37f4-4e5f-8a3c-24734509cf2d	1
2023-12-01	VQ_baonn_061214	ACTIVE	9b320b38-eb04-4fe2-be66-7d0d6698d704	3
2024-01-01	VQ_khangdm_141212	ACTIVE	3b5f7bd8-3393-4d43-a13c-07f6c737a75b	2
2024-01-01	VQ_kienhd_090614	ACTIVE	eb86a815-a4a3-43da-a2a6-addcfff7f248	1
2024-01-01	VQ_gianght_071212	ACTIVE	b2b686ea-c32d-4903-89ae-dcbe96ae19bf	4
2024-01-01	VQ_hainc_140412	ACTIVE	f9df6a09-3a99-46ec-ae0b-8646e3fb8b3f	2
2024-01-01	VQ_nguyendt_150211	RESERVED	c68ec79e-920c-419c-ba99-24087350446e	3
2024-01-01	VQ_longnm_080912	RESERVED	3c288620-c7c3-4d3e-be88-204de84ea753	2
2024-02-01	VQ_khanhna_240415	ACTIVE	849a9cff-9a2a-42fe-b87e-fc3d4cd50e6a	3
2024-02-01	VQ_huytg_050215	RESERVED	76ae0bb8-5b33-4059-a658-43fdaf54c93a	2
2024-02-01	VQ_vivt_030718	ACTIVE	906a7f38-134b-4aa5-9dc8-1a73444e7293	3
2023-10-01	VQ_anht_080614	ACTIVE	ffc02670-04e0-4a73-8fff-f1bbd607c4df	1
1905-03-05	VQ_dungdm_170315	RESERVED	df1589d7-89b4-42e2-a285-fea965175f8b	2
2024-03-01	VQ_kientg_181111	ACTIVE	aead6f9b-ee9b-4a4b-89ce-858311772605	3
2024-03-01	VQ_chitdl_090211	ACTIVE	ab5b14f7-b2d9-4bbf-baf8-38a400ae240c	2
2024-03-01	VQ_sontm_151115	RESERVED	76e94fdc-24b1-438b-af3b-4713308f2582	2
1905-03-05	VQ_anhkh_041112	RESERVED	ab335d83-267a-41df-a76e-35a861416c40	2
2024-04-01	VQ_mypvt_230816	ACTIVE	4674702d-4ddd-4acd-bc4d-49704b0d2eea	1
2024-04-01	VQ_tienth_080415	RESERVED	52054111-0afe-4597-890b-c987a6f5cfcb	5
1905-03-05	VQ_truongpk_061215	RESERVED	ecdd3bee-0667-4905-8396-225192c7f53c	2
1905-03-05	VQ_ducpt_170516	RESERVED	c4f7057d-040c-4fdd-be23-77b91c29ef1a	5
2024-04-01	VQ_hainlm_230318	ACTIVE	966e7203-deab-4037-810a-403c40b11961	1
1905-03-05	VQ_nhutt_280814	RESERVED	191032bf-4aae-4795-adec-6b711d3f20e2	1
1905-03-05	VQ_thunt_261018	RESERVED	c561c66a-215a-4af0-9c5e-7c80f3365ee1	1
1905-03-05	VQ_minhpd_051110	RESERVED	7d227cff-c67c-4827-8644-0fe8d8acaf4e	1
2024-04-01	VQ_hg_200616	ACTIVE	a92c93f2-8220-4141-9b54-f45587e872ca	1
1905-03-05	VQ_huydd_070909	RESERVED	13afbe37-479e-422b-bf64-5455ac63a67a	2
1905-03-05	VQ_phatdd_201014	RESERVED	423c9d7e-a9a0-4083-88c1-3ab2068d3ec4	2
2024-05-27	VQ_hungnk_070517	RESERVED	7b42fe5e-a1a4-4055-807f-d944bdc93065	2
2024-06-01	VQ_tramnb_141113	RESERVED	e6badef9-3fdd-4752-aedb-92c49803d171	2
2024-05-28	VQ_quangnd_020916	ACTIVE	55f28eb3-5f7b-45c4-bd22-8f4199cd83e3	1
2024-06-01	VQ_ngocnq_280212	ACTIVE	7b2a70be-9a81-4ce1-b3a5-1904bf9fd125	3
2024-06-06	VQ_huyddm_261212	ACTIVE	8b0131ba-190c-4f24-9683-b11832e56198	3
1905-03-05	VQ_chiddd_121114	RESERVED	07f97642-909e-41d7-ac46-8f5021e28365	3
2024-06-01	VQ_phongdd_311209	RESERVED	7fd4555c-1b41-4dfc-b4c1-7e1272ec2163	1
2024-06-10	VQ_hiennm_180115	RESERVED	435a22cf-29d9-41a4-9827-e6a00fb76181	2
2024-06-04	VQ_bachpv_130916	ACTIVE	1fb55d55-137b-4cf8-ab45-aaeccf344f6a	4
2024-06-04	VQ_phongnh_240911	RESERVED	2cf9c7c4-eb20-453e-a6d0-9f20d19a3f13	4
2024-05-07	VQ_huyhpd_151117	ACTIVE	3c13fa7b-c7bf-4cc9-9083-2a7ddd4cda74	5
1905-03-05	VQ_anhhq_091212	RESERVED	f76bf8b2-674f-43fb-b385-adcc4a4cfd6e	3
1905-03-05	VQ_khanghm_291014	RESERVED	993f960c-9523-43a2-bc5f-b143cf40d162	3
1905-03-05	VQ_truongnq_170515	RESERVED	315fbadd-7673-4c53-bfad-c4eafd02d308	2
1905-03-05	VQ_hunglg_150815	RESERVED	ddcdcb72-7636-4d50-a18b-314bfe57af82	2
1905-03-05	VQ_vudt_051014	RESERVED	6ef4c881-0a80-4cf0-a930-a2efcf2720f6	3
1905-03-05	VQ_vydb_241114	RESERVED	9523ef58-b378-472a-ad52-7e25439c3c12	3
1905-03-05	VQ_baodg_220116	RESERVED	99c6e1a9-04b5-46a9-a3f6-69a40225d6e9	5
1905-03-05	VQ_anhtvt_110718	RESERVED	87d9ac1f-181e-4a18-8646-52e7cdaff57b	1
2024-06-14	VQ_quangntm_130508	RESERVED	8c852cb6-b303-419a-9dc8-f5acdddb698c	2
1905-03-05	VQ_baodq_110216	RESERVED	d6eaa9f5-95a9-4551-a552-16666bb11022	5
2024-06-17	VQ_bachvh_110617	ACTIVE	b52ba8b8-b926-42b9-a9e7-bcb3589258de	2
1905-03-05	VQ_lamnt_180114	RESERVED	88ed476e-a918-463c-9dd8-f428e539044c	2
1905-03-05	VQ_kiendt_220411	RESERVED	2734af53-1d55-43df-9dbe-deedb5b44453	2
1905-03-05	VQ_minhnhn_231114	RESERVED	92c4650b-94bd-4d69-b876-32b9efb9aab5	3
2024-06-22	VQ_thaonht_160909	ACTIVE	cd588616-fca9-4675-aa18-d6a498949134	2
2024-06-24	VQ_minhnt_280916	ACTIVE	d7823d8d-99f4-4d58-8939-1a63a1bee9d0	3
1905-03-05	VQ_khanhncg_190518	RESERVED	48b0ff3b-0faa-407c-b463-870364fa9f51	3
1905-03-05	VQ_phulpt_151116	RESERVED	25724f30-ce50-4640-a4fc-417becdaf480	3
2024-06-25	VQ_truonglh_110713	ACTIVE	81572b1d-a3a4-4cf1-818d-5966fb518f3f	4
1905-03-05	VQ_phongvt_040917	RESERVED	d8805596-efea-41e2-8ad4-adbaa74316f1	5
2024-06-28	VQ_duynm_280116	ACTIVE	fad11b73-01a1-4302-a81f-9ec3eaa397d8	4
2024-06-28	VQ_khuenm_290216	RESERVED	847253dd-bcfd-4bd1-bd6b-ec5106631348	1
2024-06-28	VQ_tuna_261118	ACTIVE	a4e5b268-6846-43df-b946-890e16c6eae0	1
2024-06-29	VQ_nhiendba_020617	ACTIVE	dbabaca5-caee-4598-a553-0cbb1bed10ca	4
1905-03-05	VQ_minhtbh_211214	RESERVED	1fac8665-c1d8-4c74-a08e-c6a38d622c0d	2
1905-03-05	VQ_tridm_091213	RESERVED	f16f4d05-a964-425e-a844-4c7bef2c18b9	2
2024-07-02	VQ_linhnh_050608	ACTIVE	3fefd18d-1c32-4781-a01b-1813d8ae74aa	4
2024-07-08	VQ_datnt_170814	RESERVED	f8d6e5f1-4629-4bb9-aa72-3c382c9f21fc	1
1905-03-05	VQ_sangvt_031116	RESERVED	0f367497-9c6e-4d40-8b48-1ee38b1cea5d	2
1905-03-05	VQ_manhnd_160915	RESERVED	bbf533ff-06d6-40ac-ae19-38f81e22b22d	5
2024-07-11	VQ_hienpnl_121113	ACTIVE	890c07ef-348b-4fc9-b39e-221b0345e49a	1
1905-03-05	VQ_minhct_141012	RESERVED	38d95b0c-e59d-48af-ba7e-3e67ae2f07e4	4
1905-03-05	VQ_minhnch_301114	ACTIVE	f55cfcfa-c55a-4731-a416-9bb483c7a14b	4
2024-07-17	VQ_dungkm_120416	ACTIVE	1c694ee3-0ea8-4713-9eb0-5964a0f0da04	5
2024-07-17	VQ_chidt_071118	ACTIVE	f5fccf59-9367-4557-84cf-1042aefa8bbd	4
2024-07-17	VQ_huonglq_031116	RESERVED	35494bc0-03e1-46eb-8558-5c49ee42a4f2	3
2024-07-17	VQ_dangtnh_041217	ACTIVE	2bac47f4-09b9-4024-9546-f86742a1100b	2
2024-07-17	VQ_quantm_130414	ACTIVE	73466299-2d23-4d0a-a60e-e8a33fcc872c	1
2024-07-17	VQ_quandh_120113	ACTIVE	bd35cbc3-b1a3-4903-954c-61ee93f902e2	2
2024-07-25	VQ_longphn_021012	ACTIVE	99fa0e82-f30f-4c93-ada7-6c5106d0af8b	2
2024-07-25	VQ_yennth_200909	RESERVED	0975c09e-0aed-4211-b4f5-649dc8d49503	1
2024-08-02	VQ_tungnhs_240311	ACTIVE	779ce2a8-1324-42e6-ba08-5244656a5b64	2
1905-03-05	VQ_quanlcm_060218	RESERVED	6364fbfe-8c1f-4c9f-b9d5-951b1ea0db0e	1
2024-08-14	VQ_thanhtt_081005	RESERVED	333e3fa4-c3c8-41bb-bf0d-614d47456284	1
2024-08-14	VQ_phattg_110612	RESERVED	e57b4539-86ae-4939-b3f4-467bbc7fe032	1
2024-08-14	VQ_hunglg_230611	RESERVED	1fd7205f-7f53-4976-9940-15b67e145648	4
2024-08-17	VQ_linhtk_110717	RESERVED	2fffe7e5-f759-4fad-9ed4-a93c91dc4de9	5
2024-08-17	VQ_nguyentb_190516	ACTIVE	73edf14c-e565-4ad3-b80a-ac9c864b2d7b	1
2024-08-17	VQ_namtb_011216	RESERVED	441e5483-6ef6-4507-a325-ace69f1ca08c	1
2024-08-17	VQ_khanhnn_130815	ACTIVE	4fc17b80-1204-4534-a42e-9a38c0e482b5	4
1905-03-05	VQ_phucdt_211216	RESERVED	a3d4d26b-3c72-46ab-9bab-f78bba5bed48	2
2024-08-20	VQ_vunnh_140414	RESERVED	9e30dcc4-124c-4f01-b865-3e9d6f37628d	1
2024-09-19	VQ_khoilm_210118	ACTIVE	6d1340f2-d4d8-4474-83f2-4cc06e4e3695	2
2024-10-01	VQ_dungmt_120616	ACTIVE	96d6922d-bebe-46b0-a908-de8c9623a7c9	1
2024-10-08	VQ_ngocnt_261017	RESERVED	4c9fe8ee-2290-47ac-9194-5bf2f5b652dd	5
2024-10-15	VQ_anhnd_070214	ACTIVE	fa0c910e-3b65-4614-b4c0-306a1e1ae9c6	4
2024-10-31	VQ_minhdq_120111	ACTIVE	e3985e75-e935-4a8a-a8ba-2425921361bc	2
2024-10-31	VQ_db_080215	ACTIVE	89cf70a9-ae65-45f4-8b40-2f770dcbf9a7	2
2024-11-01	VQ_huypg_080315	RESERVED	90a4725d-c7ab-4aef-a2c2-e969906bd0e2	4
2024-11-01	VQ_vydt_060711	ACTIVE	c4b6a35c-65b3-4db8-a030-61d49d76ef62	1
1905-03-05	VQ_hoangcv_281106	RESERVED	7c3133a4-965b-4bb5-b9db-1eb53b5bf293	3
1905-03-05	VQ_tungnd_060606	RESERVED	8277c135-a500-427d-bf5f-4ffa192fc81b	3
2024-11-11	VQ_baonhg_260709	RESERVED	4d4a00bb-ebb8-4223-9e8d-a4debdce220d	4
1905-03-05	VQ_sonhm_020609	RESERVED	c3aadf4a-ad15-49a9-8c8b-96a2189592ec	4
1905-03-05	VQ_thangnd_110609	RESERVED	0ae5a8ca-757e-48a2-8431-55dc9602798f	4
1905-03-05	VQ_linhntp_290715	RESERVED	d0c5fc4e-3e32-4d90-a3f4-be567ac42ef9	3
2024-11-13	VQ_ducna_020817	RESERVED	63bd9f18-913c-4d05-8f69-01a0accc18a1	3
2024-11-18	VQ_khanhns_040816	ACTIVE	a6857715-df28-4690-9228-de17d5869865	2
2024-11-19	VQ_tungns_040809	ACTIVE	e505399c-2326-4f4d-85b6-c81c7129f7c8	2
2024-11-26	VQ_hungng_240319	ACTIVE	a83799b4-9348-4885-905e-00d59f0fc69e	2
2024-11-26	VQ_hieund_130217	RESERVED	8e97043b-1643-4609-a765-1a4e7ca15038	5
2024-11-27	VQ_anndt_300712	ACTIVE	a2a1324a-614e-4b30-9fe6-4fb649c018e1	2
2024-12-01	VQ_anhhh_150609	ACTIVE	b16e2273-356c-4ef5-bd0c-a26340ff8e7b	3
2024-12-06	VQ_hungnx_240112	ACTIVE	54713dcf-1df6-44ca-8233-254fd1bd541d	2
2024-12-06	VQ_minhvt_060309	ACTIVE	1b81bff6-28b6-45c7-97f1-e14e1469db36	2
2024-12-06	VQ_vanth_260911	RESERVED	f3799fc5-54d7-47a3-a41d-6856dc6330f1	4
2024-12-10	VQ_quanpm_130617	ACTIVE	425892ee-572f-4fa1-90b3-765e9ce02e43	2
2024-12-10	VQ_anhhv_190609	RESERVED	8022ecca-eab1-4742-a1f9-de7c81d27814	4
2024-12-12	VQ_anhtb_201017	RESERVED	63ea6d32-391c-4fc9-b1b0-c3bd2099f5b3	2
2024-12-12	VQ_phongnt_240916	RESERVED	2ad143e8-2c53-4649-8f52-92692924b118	3
2024-12-16	VQ_hoangtt_030518	ACTIVE	73a5dcf7-4b1a-41f0-b2a4-f8d19ce24946	2
2024-12-16	VQ_nhitd_040316	ACTIVE	99303815-6db3-44b5-a7fc-ea06880a5f9e	2
2024-12-16	VQ_thientt_170414	ACTIVE	1fafe01c-4ebc-4f7b-b911-79f1b959b2db	2
2024-12-20	VQ_minhpb_040215	RESERVED	7b9bc9b2-2500-4626-8162-a497d6d9cf49	1
2024-12-28	VQ_dungnh_300614	RESERVED	48b3a46a-d9a2-4fd2-b519-22f4b9c3813f	1
2024-12-28	VQ_hungnq_071114	RESERVED	9d1c6f86-8d9c-40ff-b9fe-aa5ba2547439	1
2025-01-04	VQ_kotelenkodv_080612	RESERVED	ecd85857-601f-4fed-ac72-007474c4af3a	2
2025-01-11	VQ_namnt_061208	RESERVED	6aac318a-5765-4a52-81e3-619454a8d4c9	3
2025-01-24	VQ_anhvt_240416	ACTIVE	c4b30f07-ecd6-4af6-953d-d1d9123a580c	3
2025-01-24	VQ_lamvt_191117	ACTIVE	d8bad19c-b6bb-4eb6-aa7b-1f4e97770b6d	3
2025-01-06	VQ_ngocdm_040214	RESERVED	a74aaf3d-92fd-4d04-888c-f48ae80dbe55	3
2025-02-11	VQ_chinhq_281106	RESERVED	902703c1-520c-4e38-b47e-443a10ddcf9d	4
2025-02-11	VQ_duydm_260418	RESERVED	3883f5c5-5d1e-497b-9081-3ecb38abe02c	1
2025-02-17	VQ_minhtg_101014	RESERVED	6622ba9b-09fe-40e4-9250-a86fb5d6173a	3
2025-02-26	VQ_hoant_191215	ACTIVE	6b8b87f4-068a-40e5-a7e7-cf34da869d1b	1
2025-03-05	VQ_vylt_050719	ACTIVE	54b87db8-715e-4243-8a0b-22eefc634134	2
2025-03-06	VQ_danpnt_180816	ACTIVE	01141304-31da-45ad-a95f-ebbbec456c0e	4
2025-03-08	VQ_phucbc_081113	RESERVED	73e7d505-fa7f-449f-8d6d-3c32a05dd572	1
2025-03-11	VQ_lecn_020711	RESERVED	5f7e8046-0b28-4431-aa18-b9c2ad8ba07a	2
2025-03-13	VQ_nguyenkhh_020711	RESERVED	d58ec2e7-67a9-48bd-bf16-753e6dded014	2
2025-03-14	VQ_anhpm_301008	RESERVED	f14233ef-58e6-497b-9047-deac607a3ef4	3
2025-04-11	VQ_anhlm_170719	ACTIVE	a0964a93-ecbc-4c15-b36b-fed29c9180de	5
2025-04-15	VQ_vyck_301210	RESERVED	9c2b6098-ea79-4bd5-9f88-f6dabc536485	2
2025-04-16	VQ_longnn_120512	RESERVED	5a180da8-a842-4e85-88ac-46d0b771f722	2
2025-04-19	VQ_lamdt_300111	RESERVED	e2456755-1800-4249-b56c-4722f5e53b65	1
2025-04-20	VQ_tungns_020114	RESERVED	f572f21c-aa6d-48d4-b4b7-63fad4be0004	4
2025-04-21	VQ_thiendv_040412	ACTIVE	d3874ad6-a2e0-4313-8682-1b12b6a27f4d	5
2025-04-28	VQ_vienvt_190718	ACTIVE	0684de09-a8d6-4f46-a01a-2288021eb4ad	2
2025-05-06	VQ_dungdht_160413	ACTIVE	25982f2b-bb16-4dd7-9845-e89e878e94db	1
2025-05-06	VQ_giapdh_281214	ACTIVE	4b7f80da-be00-46e4-9518-463a415095c1	1
2025-05-16	VQ_doanhbd_100609	RESERVED	8d41ebcc-3957-4474-b64f-900439632df9	4
2025-05-22	VQ_hiendn_040904	ACTIVE	b60e2b1d-2bd6-48ef-ae64-80fc41d03ba7	2
2025-05-24	VQ_phucnh_100116	ACTIVE	d367ae73-4277-44f6-b970-e50daf957f01	1
2025-05-25	VQ_phongdt_100813	RESERVED	25c2baab-08bf-4e81-8c4a-9f2f2c519167	4
2025-05-26	VQ_nhattq_051017	ACTIVE	1596aa23-84b6-4862-a514-1ce9282105eb	1
2025-05-29	VQ_tronglx_120419	ACTIVE	27ff919c-0705-460d-a837-85285507a3a0	4
2025-06-01	VQ_minhnt_220718	RESERVED	3086db42-13e0-4ca1-a3c2-c250a63dddd5	3
2025-06-03	VQ_khangnm_231216	RESERVED	4bd4a191-268e-4609-a573-cb848202fdc8	4
2025-06-05	VQ_khuend_111018	RESERVED	7921d71e-9557-43fd-853f-6fb98a68a55b	2
2025-06-05	VQ_hoangth_030316	RESERVED	ea858487-1937-4ac1-bb17-1264a32c97d2	4
2025-06-05	VQ_lamtm_070715	ACTIVE	a6e5ae0b-f17d-4a4b-913c-c5b59e61f516	2
2025-06-05	VQ_anhnhh_200815	ACTIVE	afaea63e-7257-41e0-8639-85a361a35328	5
2025-06-05	VQ_quyentn_291113	ACTIVE	28b9dda7-1c1d-46fd-873a-e1cef00b62cb	3
2025-06-05	VQ_khoitn_101118	ACTIVE	ae3f7d6e-6226-43fd-bc7f-86a1cc82085e	3
2025-06-06	VQ_minhlv_191213	ACTIVE	0b8c5107-b9bb-4bf6-80ad-007fc248193c	4
2025-06-06	VQ_khoipm_060818	RESERVED	69bfd67e-be19-43f6-9624-0239a154252a	1
2025-06-11	VQ_chuanvl_120613	RESERVED	204c73ac-73e8-4b31-9c28-f30d9f46fc24	4
2025-06-12	VQ_minhplt_140319	ACTIVE	ed962bb0-6f72-4cba-9bc2-a3ed3ebed937	3
2025-06-13	VQ_annpb_151113	ACTIVE	2d1a514b-b311-48d0-a0b9-a87133dc5ec8	2
2025-06-14	VQ_hieudt_050516	RESERVED	d6450f38-1192-4093-8f20-d9763824d3cc	4
2025-06-16	VQ_anhnnq_140914	ACTIVE	abbfc8bb-305f-4c6a-a669-368d0fd14847	5
2025-05-26	VQ_quantm_010116	RESERVED	12d5a4f9-91c4-40d1-a75c-742fc14a9207	2
2025-06-17	VQ_bachvh_141017	RESERVED	e5c9cd31-669b-430a-850f-9759b34e4ab7	2
2025-06-17	VQ_khoinva_100319	ACTIVE	1ee52bb6-029b-4232-8fdc-a813c1413bad	2
2025-06-18	VQ_namth_170914	ACTIVE	24d7b6c3-552d-4365-94ac-abca75c7e678	5
2025-06-18	VQ_linhtk_300819	ACTIVE	880b95e9-8d15-4938-8685-32394c1e1011	5
2025-06-20	VQ_namvh_150212	RESERVED	2bf6a5ce-4cab-478d-aa80-0ca0cf1281ce	2
2025-06-20	VQ_minhbn_020518	ACTIVE	bb91348c-7a1c-4a03-98b9-931c8b446554	2
2025-06-22	VQ_lamgh_210416	ACTIVE	451ef2bc-9895-4276-b442-bf575f83ed47	5
2025-06-22	VQ_mydh_280709	ACTIVE	5ba9705b-b718-4139-97b8-830bbc4833c8	4
2025-06-17	VQ_uyendt_160117	ACTIVE	dc29af41-ce2a-4c47-9ec4-0be4c04879fb	1
2025-06-23	VQ_vuld_221218	RESERVED	b5a8922c-f8aa-4ecb-ac16-1981e6af35ba	5
2025-06-23	VQ_handg_210818	ACTIVE	e6d43a04-5472-46a4-9785-6e13a9519cd6	3
2025-06-24	VQ_dulpk_010113	RESERVED	64ea9d45-b6c9-486d-b4f2-8a6939169247	3
2025-06-25	VQ_lamvt_220813	ACTIVE	37a7dead-5df1-41b6-b0aa-f38c568427cc	2
2025-06-25	VQ_huydd_020718	ACTIVE	b8613959-adca-4fde-9abc-de65a6831dd3	5
2025-06-25	VQ_bachng_271219	ACTIVE	4fdb869a-089a-43d7-bcfa-45e94a0c0ca6	2
2025-06-25	VQ_ngocnb_231019	RESERVED	12feab53-5820-4917-ae6e-a5af5ce224f0	5
2025-06-26	VQ_hungvt_080519	ACTIVE	52857c08-acf8-4075-9d6c-266795fbb251	4
2025-06-30	VQ_giangnt_030213	ACTIVE	3973defe-f4d0-45cf-9513-57340600cb21	1
2025-07-03	VQ_linhnn_230413	ACTIVE	61b33ad9-91a1-46df-b40b-3f0bbb9cdc36	2
2025-07-03	VQ_phongnt_231116	ACTIVE	51f77fd3-26e7-4ea0-9c98-d7e6747ff8cf	2
2025-07-02	VQ_linhnd_060210	RESERVED	ec3d51b2-3c6e-4f5a-bfed-e34feb191eab	1
2025-07-03	VQ_vytnt_160614	ACTIVE	450c2460-0a6f-4e99-aa00-8880668ad766	2
2025-07-03	VQ_namth_290512	ACTIVE	496d5438-7706-4be9-8bfe-a8b6025fe401	2
2025-07-04	VQ_namndn_150116	ACTIVE	307b85ee-c3b5-4bcc-b9f7-32246855dfde	2
2025-06-27	VQ_namnb_131016	RESERVED	6dcbdbee-d0b7-42fa-96a3-a5cc167003a2	2
2025-07-08	VQ_anhg_270515	ACTIVE	b7fccaa0-0dde-46df-ac13-3c9c98ac787b	1
2025-07-08	VQ_kietdt_261008	RESERVED	8aac9a2c-f3bb-4c2d-a9fb-a47b966ae4fb	1
2025-07-08	VQ_anhhv_041216	ACTIVE	313bdf2f-260d-447e-85d5-c32722132064	1
2025-07-09	VQ_quannkm_211112	RESERVED	084e7972-8848-4b27-84e9-aabd341737a9	3
2025-07-10	VQ_minhpqa_080615	ACTIVE	f337e01c-a0af-4607-85d3-5f02a344302a	5
2025-07-11	VQ_vutm_051119	ACTIVE	80a5ceae-9c1e-4972-b2da-eb09b1b93703	5
2025-07-03	VQ_hant_030112	ACTIVE	732e93ae-3ea1-428d-8058-d93e820d2475	5
2025-07-12	VQ_tungbd_101216	ACTIVE	2f269ae3-996e-4725-8478-74088166814f	6
2025-07-12	VQ_bachbd_101216	ACTIVE	538af249-b841-46cc-95dc-67763bd27d3a	6
2025-07-12	VQ_diepnn_240618	ACTIVE	b024dd78-c44a-421c-8578-d57ac63b7b8d	6
2025-07-12	VQ_nhungnh_150213	ACTIVE	1b8cc141-acb6-4181-a0de-a17237402a6a	6
2025-07-13	VQ_congddc_061014	ACTIVE	e8a0f3c3-f9f5-4d43-8bc7-6647c418481d	5
2025-07-15	VQ_tuemh_231115	ACTIVE	f89f3bf9-73da-4a02-bb9d-ffef62ec8a23	2
2025-07-15	VQ_nhamtm_140913	ACTIVE	85960d1d-09d0-4c7f-925b-e62a1ecb4b8e	2
2025-07-17	VQ_trinm_190816	ACTIVE	ac94cca5-79b3-40d0-b74b-6eec0cf3f52c	4
2025-07-20	VQ_tramntu_260502	ACTIVE	b020a98d-73b1-468a-be1e-db8075cf4312	1
2025-07-22	VQ_nhint_301213	RESERVED	a63dd6b9-0a5f-4543-8d6d-504ad7d2dd8f	4
2013-07-25	VQ_minhvd_010613	ACTIVE	5a132e17-a3d9-4c12-ad55-4c0eee02e8d2	1
2025-07-27	VQ_linhnnb_200217	ACTIVE	34109023-0dcc-405b-b912-35aa81047bde	6
2025-07-27	VQ_linhlch_080310	RESERVED	e4ce83e0-e8f1-432c-8a06-45e017002a3f	2
2025-07-28	VQ_halt_050811	RESERVED	cad7ea67-22bc-431d-80b9-9aba562c0b5f	2
2025-07-28	VQ_quantt_020812	RESERVED	da74cb6e-5ca4-4749-85f9-1b8b4df8ecb0	4
2025-07-28	VQ_khaitb_060914	RESERVED	7c9f8c8d-d0d9-4ec8-8ab5-0374b5ce9952	4
2025-07-28	VQ_huyng_300514	ACTIVE	ffcc1c59-cbd1-406f-aae8-3d714c3f64a9	3
2025-08-29	VQ_tungdn_021207	RESERVED	f652dc86-29e4-4e90-9d05-13fbd0e3620c	4
2025-07-29	VQ_namnd_251213	ACTIVE	2b6759a3-576c-48b9-8397-37d8f3dff951	2
2025-07-29	VQ_hiennd_291115	ACTIVE	acc5192c-2a45-4580-a684-820f12c0bdb3	5
2025-07-31	VQ_myth_250213	RESERVED	0ceb0fa0-0b74-4cb0-9296-93e6a8f2bad8	4
2025-07-31	VQ_hungtn_071014	RESERVED	4c188215-797a-476f-a294-22501d2b9dc2	4
2025-08-02	VQ_phuongnhh_060714	RESERVED	6584685a-05b4-4a30-917b-27e39a8a68af	6
2025-08-07	VQ_thangvd_141107	RESERVED	feba9351-d332-41ed-914c-cdc0268f9c7c	2
2025-08-08	VQ_bachht_131017	ACTIVE	20e82b98-fa1c-4a48-8f78-c9544a670548	3
2025-08-10	VQ_binhnh_080617	ACTIVE	bb6b4d05-621f-4169-9d58-6e42c0a59692	1
2025-08-12	VQ_vyny_230715	RESERVED	446fd120-eef2-4c87-b83e-51b666d1fd60	4
2025-08-12	VQ_nhiny_090710	RESERVED	7c058ea1-adb2-4fb3-9dc8-2b069e0edd3c	4
2025-08-12	VQ_lamtt_050117	RESERVED	c82aa168-ef2c-45ec-942a-7d06a649dc45	4
2025-08-12	VQ_luongth_130520	RESERVED	08fe7e7e-6c61-4363-ad0b-701dd5aaf017	4
2025-08-12	VQ_chaudbb_160218	ACTIVE	23f8e79d-2da3-42c1-b0da-5760c8e3921c	6
2025-08-13	VQ_thanhgd_151118	ACTIVE	e7d204d3-9428-4b95-8f86-66a362adcce5	5
2025-08-14	VQ_hungdb_071016	RESERVED	a907336f-a80a-4944-9539-b5442f8748d5	4
2025-08-14	VQ_linhdnb_171112	RESERVED	f4d254ed-6353-40cc-9b14-653d38bccb39	4
2025-08-15	VQ_vuna_091119	ACTIVE	a63fa9f2-c4be-4b47-ae47-90699d6eca11	2
2025-08-21	VQ_ngocnt_140915	ACTIVE	4310861a-d3d7-4aab-be04-eae033980b43	2
2025-08-19	VQ_huyennt_160715	ACTIVE	d4876763-aaea-4667-81d1-1925b48b7414	1
2025-08-22	VQ_anhtd_300118	ACTIVE	07543de3-fbc1-4aa7-a70b-d81172167409	5
2025-08-22	VQ_anhtm_141219	ACTIVE	9dddf074-3092-45cf-aa68-dac391b9bfc3	5
2025-08-27	VQ_nguyenda_280619	ACTIVE	955868e3-4582-45a5-a8ca-d51c4c7a3e35	3
2025-08-13	VQ_chitl_300119	RESERVED	80b4b45e-2e77-4ce9-ac10-776599e856f3	1
2025-09-07	VQ_dungdt_170118	ACTIVE	d0c304a5-2b12-49f1-8298-25f00e6413ce	3
2025-09-08	VQ_mylhk_011117	ACTIVE	17149d9c-d5fd-48be-92f6-3e3f0d98b7a7	3
2025-09-08	VQ_samnhl_161219	ACTIVE	e58df9b4-3743-4bc6-bd3a-969ceceabdb1	2
2025-09-09	VQ_tambt_010217	ACTIVE	2767b43a-4963-4d31-85c7-3540545f6b79	4
2025-08-14	VQ_khoinl_301119	ACTIVE	a5d70358-80c2-491c-8567-ada5599d5f98	4
2025-09-12	VQ_thaoltb_030217	ACTIVE	9afcce0c-3314-4c9c-833a-1d8b2649cc63	1
2025-09-14	VQ_baopd_050715	ACTIVE	8d4cab33-9a7b-4544-9eda-eb9fd376473f	6
2025-09-14	VQ_trangntq_291002	ACTIVE	449b5299-6cda-42c0-a659-804ac54f5ac8	1
2025-09-15	VQ_kiendt_220906	ACTIVE	24ae5186-158d-4644-b1f6-91ccaf044885	2
2025-09-25	VQ_khointm_060120	ACTIVE	07bd0952-f428-485a-8754-efb35d34a2bd	2
2025-10-03	VQ_khoand_060811	ACTIVE	521546c9-28e7-40c7-92d8-33b4ff50ac9d	5
2025-10-04	VQ_mydth_140616	ACTIVE	2f43fdd9-6cdd-421b-9e90-5e585c85afe1	6
2025-10-07	VQ_trucat_110812	ACTIVE	0cfcf5bf-e336-4bdc-b3fd-39e5d147acc1	5
2025-10-11	VQ_duynt_280219	ACTIVE	98c27074-502a-4d11-b5c4-bd1d2d8e1600	4
2025-10-11	VQ_duypb_060518	ACTIVE	ef401bc0-73db-4ba7-bf82-76594ba9835b	5
2025-10-11	VQ_chipm_220416	ACTIVE	c7aad6b2-9979-4b10-af13-f65b2274849d	5
2025-10-11	VQ_minhth_290503	ACTIVE	36811402-97f1-4175-912f-fd37fdca0600	2
2025-10-15	VQ_tungdm_211016	ACTIVE	f9fdee87-4f80-43f1-bbfe-db18abdfebc1	6
2025-10-15	VQ_bachdm_211016	ACTIVE	fbb32ff7-10a5-48ad-8082-9edbb7a4d5af	6
2025-10-16	VQ_longnb_120914	ACTIVE	f64cdf27-abe9-43f8-8648-ad550dcc3357	2
2025-10-19	VQ_thanhqtt_010310	ACTIVE	b0bb1f8b-3876-4a57-9511-a270ae0c1a1e	2
2025-10-20	VQ_khoabvd_281017	ACTIVE	812569fe-e031-4507-8ac8-a0e3ba747ff7	6
2025-10-20	VQ_duongbvd_050819	ACTIVE	565c6eb1-550a-4cf0-a085-ba786df7d146	6
2025-10-20	VQ_anvd_140116	ACTIVE	363e2c99-8a9d-46b0-ba5d-f23a4779077a	1
2025-10-21	VQ_phucvm_011012	ACTIVE	56ea0948-23b5-4b9a-90b0-9f0e3a3bab88	2
2025-10-29	VQ_anhbt_260312	ACTIVE	e7f8f298-da7f-4194-9f23-113d95a6779e	2
2025-10-24	VQ_anhpb_240314	ACTIVE	846fda1f-56ef-4e95-9926-43cadf2979a9	5
2025-11-01	VQ_phuclh_201118	ACTIVE	a6111611-271a-4bf6-843d-d3ec4004eb89	4
2025-11-05	VQ_namlb_070917	ACTIVE	634b7041-4b32-4771-96ea-4185cfe62973	5
2025-11-05	VQ_nhatpn_270404	ACTIVE	228bf2ae-58de-409f-b477-b378bb14703d	2
2025-11-07	VQ_sondt_220617	ACTIVE	ac69bb2d-2225-4513-89ca-c67081775494	2
2025-11-07	VQ_linhbk_131105	ACTIVE	5a416529-f8ce-45dc-9029-bc29b95d1b1a	2
2025-11-14	VQ_khoatdm_190914	ACTIVE	cc9fd20b-b2f9-4f55-ae11-31306fcf5de6	2
2025-10-22	VQ_namnh_091000	ACTIVE	2c925eb5-0652-406f-bccd-17126eb8aef8	2
2025-11-27	VQ_quanghk_250115	ACTIVE	18d4cffb-5756-4eab-a641-6600095e1dc2	3
2025-11-27	VQ_ngochk_130920	ACTIVE	ec23854d-d7b9-4dfd-88c1-ea8827fbd1a1	3
2025-11-27	VQ_anhpl_110816	ACTIVE	78f2ba79-8c4a-42be-bfae-ef03e5ec2080	6
2025-12-01	VQ_phucvm_270813	ACTIVE	e8b1e58f-4631-43a9-8bd3-bccd60e4d18f	1
2025-12-01	VQ_linhdth_241003	ACTIVE	6dd47d6f-a718-42d2-adcc-133e2dc67427	2
2025-12-05	VQ_nguyenltt_220807	ACTIVE	8057b459-3a04-4026-9130-8a720e75fb10	2
2025-12-06	VQ_nhatlm_011018	ACTIVE	90a6f301-7dd4-441c-9f11-4200ee8104e2	5
2025-12-11	VQ_anhtd_150513	ACTIVE	6cd7205d-584b-44b4-b165-605138217e1b	3
2025-12-11	VQ_phuongnh_170713	ACTIVE	fc72feef-dc24-4d2a-8b73-7a8e4ad58b71	2
2025-12-12	VQ_duyld_130717	ACTIVE	bfc132ed-1779-4e26-b343-7f2a366ce3bf	2
2025-12-15	VQ_binhnd_130217	ACTIVE	7cc6b4dc-eca3-41c6-8f84-ba72fb650a35	2
2025-12-17	VQ_linhvp_280517	ACTIVE	568ec215-dc6e-4e1e-905f-dd4d01f212d2	5
2025-12-17	VQ_thiendc_040416	ACTIVE	deb39546-67b0-40c8-9043-f6b67661db00	5
2025-12-18	VQ_lampt_111016	ACTIVE	7e0172e6-f5df-4d71-9629-40cbe9e3e716	6
2025-12-18	VQ_huyenlt_190707	ACTIVE	5b97d58b-58ad-4481-82d3-b6eb4c684ca6	2
2025-12-18	VQ_hoinm_170512	ACTIVE	0262c8a0-585a-4aa6-8e7b-2b20cd7c55f8	2
2025-12-18	VQ_nghinm_170512	ACTIVE	c768b8ac-a2f1-4773-884b-12d8d90bcf7c	2
2025-12-22	VQ_bachbt_280717	ACTIVE	f673fa22-1ffe-495d-98ec-96084ddeb3ed	2
2025-12-23	VQ_chaudm_250213	ACTIVE	c13babaf-a30f-43a9-89f8-2a04f314262d	2
2026-01-05	VQ_tamvm_061007	ACTIVE	b0ce4695-38b6-4485-bb15-66be5efa7852	2
2025-12-24	VQ_anhhn_061217	ACTIVE	58c21cab-52db-47fe-8940-b0bd500822c2	1
2025-12-24	VQ_namdh_040118	ACTIVE	83e4c5d2-3b93-4092-b95d-fff3704ea4cb	5
2026-01-09	VQ_phongbn_241005	ACTIVE	66c58d2f-5882-489d-91c7-3cbccbab2a97	2
2026-01-13	VQ_anhtb_050111	ACTIVE	d4e7b34f-6a38-472e-b852-d85d133c3abd	2
2026-01-14	VQ_chidk_110412	ACTIVE	a5c91655-4a99-4e6a-afbd-c6f49e2194e7	4
2019-06-01	VQ_tamvm_120112	RESERVED	af0fcd0f-9064-4d41-bbf2-904620c635e2	4
\.


--
-- TOC entry 3564 (class 0 OID 24624)
-- Dependencies: 224
-- Data for Name: belt_promotion; Type: TABLE DATA; Schema: operation; Owner: root
--

COPY operation.belt_promotion (promotion_id, created_at, current_belt, exam_date, note, result, target_belt, updated_at, student_id) FROM stdin;
\.


--
-- TOC entry 3571 (class 0 OID 41454)
-- Dependencies: 231
-- Data for Name: coach_assignment; Type: TABLE DATA; Schema: operation; Owner: root
--

COPY operation.coach_assignment (assignment_id, assigned_date, created_at, end_date, note, assignment_status, updated_at, schedule_id, coach_user_id) FROM stdin;
a5e42e6e-e500-4cd8-96d5-d3cf36098c77	2026-01-01	2026-01-24 16:34:24.4672+00	2026-03-31	\N	ACTIVE	2026-01-24 16:34:24.4672+00	P14C1	05824b7a-d636-48e2-8825-9342f4b94b93
b4140219-5b51-49f3-9974-590aa4241d40	2026-01-01	2026-01-24 16:34:24.471603+00	2026-03-31	\N	ACTIVE	2026-01-24 16:34:24.471603+00	P17C1	05824b7a-d636-48e2-8825-9342f4b94b93
adb7e813-9b32-4051-ac00-6c24ed64ec01	2026-01-01	2026-01-24 16:41:15.29871+00	2026-03-31	\N	ACTIVE	2026-01-24 16:41:15.29871+00	P43C1	05824b7a-d636-48e2-8825-9342f4b94b93
34c6bc86-af4a-4599-8b14-c75e213f613f	2026-01-01	2026-01-24 16:41:15.321061+00	2026-03-31	\N	ACTIVE	2026-01-24 16:41:15.321061+00	P45C1	05824b7a-d636-48e2-8825-9342f4b94b93
d11b122c-b0a9-4cd4-b218-5d45e5597c06	2026-01-01	2026-02-02 08:20:23.883762+00	2026-03-31	\N	ACTIVE	2026-02-02 08:20:23.883762+00	P22C1	05824b7a-d636-48e2-8825-9342f4b94b93
\.


--
-- TOC entry 3565 (class 0 OID 24641)
-- Dependencies: 225
-- Data for Name: coach_timesheet; Type: TABLE DATA; Schema: operation; Owner: root
--

COPY operation.coach_timesheet (timesheet_id, check_in_time, created_at, note, status, updated_at, working_date, schedule_id, coach_user_id) FROM stdin;
\.


--
-- TOC entry 3574 (class 0 OID 74287)
-- Dependencies: 234
-- Data for Name: student_attendance; Type: TABLE DATA; Schema: operation; Owner: root
--

COPY operation.student_attendance (attendance_id, attendance_status, check_in_time, created_at, evaluation_status, note, session_date, updated_at, evaluation_coach_id, attendance_coach_id, student_enrollment_id) FROM stdin;
316bc938-3b69-4e4c-a4fc-de976f3dc228	ABSENT	\N	2026-01-29 18:50:54.055481+00	\N	\N	2026-01-30	2026-01-29 18:50:54.055481+00	\N	\N	6bddbcbe-7fbd-40ed-a275-3a8ebc3a07ec
33be1c12-e17c-4fd9-8834-012dbdff941d	ABSENT	\N	2026-01-29 18:51:00.424978+00	\N	\N	2026-01-30	2026-01-29 18:51:00.424978+00	\N	\N	6c5ac482-851e-4644-a8f1-98aa79183a97
2f283fe5-b5fd-4cef-a8d2-870236686653	ABSENT	\N	2026-01-29 18:51:00.425522+00	\N	\N	2026-01-30	2026-01-29 18:51:00.425522+00	\N	\N	d33c86ea-337b-445a-bf97-706a2b683bdd
68baf27b-f940-475e-9e81-65487b3a0c50	LATE	2026-02-02 18:08:32.543+00	2026-02-02 18:07:33.822843+00	AVERAGE	\N	2026-02-02	2026-02-02 18:08:43.537794+00	05824b7a-d636-48e2-8825-9342f4b94b93	05824b7a-d636-48e2-8825-9342f4b94b93	67461985-94d2-4e51-9e61-349a966bbb35
5a9d62d2-68b6-454a-850c-1aaf05d9e7e1	PRESENT	2026-02-02 18:08:27.293+00	2026-02-02 18:07:33.804437+00	GOOD	\N	2026-02-02	2026-02-02 18:08:31.332281+00	05824b7a-d636-48e2-8825-9342f4b94b93	05824b7a-d636-48e2-8825-9342f4b94b93	60eb4e95-1855-4687-adc4-5158f228485b
c7b2a660-048d-4680-86fb-eb99729f5e8c	PRESENT	2026-02-02 18:08:33.076+00	2026-02-02 18:07:33.822843+00	WEAK	\N	2026-02-02	2026-02-02 18:08:44.010582+00	05824b7a-d636-48e2-8825-9342f4b94b93	05824b7a-d636-48e2-8825-9342f4b94b93	a55f1837-a4bc-4dc5-9579-038d9b2f6e38
bbd177b8-cc24-48c1-a2bf-7252f7e81cc9	LATE	2026-02-02 18:08:34.81+00	2026-02-02 18:07:33.823846+00	GOOD	\N	2026-02-02	2026-02-02 18:08:44.505078+00	05824b7a-d636-48e2-8825-9342f4b94b93	05824b7a-d636-48e2-8825-9342f4b94b93	2bf2ff0c-566b-489d-aa8f-3117e59073da
f265ce82-8d9a-49ef-91ea-1938fde9a602	LATE	2026-02-02 18:08:35.361+00	2026-02-02 18:07:33.823846+00	AVERAGE	\N	2026-02-02	2026-02-02 18:08:45.475581+00	05824b7a-d636-48e2-8825-9342f4b94b93	05824b7a-d636-48e2-8825-9342f4b94b93	01d229e5-e4f0-4865-b0dc-fd242d820df0
ae008499-1ecb-45e2-b447-31d5a2d0b257	PRESENT	2026-01-29 19:58:38.012+00	2026-01-29 18:58:38.012153+00	\N	\N	2026-01-31	2026-01-29 18:58:38.012153+00	\N	05824b7a-d636-48e2-8825-9342f4b94b93	422d165e-77a8-4bec-aec0-26862907da6c
f0de5f3a-88da-4f8e-9e43-dbe8d4b9b7e0	PRESENT	2026-01-29 19:58:38.012+00	2026-01-29 18:58:38.028428+00	\N	\N	2026-01-31	2026-01-29 18:58:38.028428+00	\N	05824b7a-d636-48e2-8825-9342f4b94b93	572e45da-6da0-48b5-a55e-fbe5efc572e8
16355381-b171-489b-8d97-390a93d2fe0b	PRESENT	2026-01-29 19:58:38.012+00	2026-01-29 18:58:38.029679+00	\N	\N	2026-01-31	2026-01-29 18:58:38.029679+00	\N	05824b7a-d636-48e2-8825-9342f4b94b93	a4fec854-1601-41db-a62b-ff03a3bdec8f
012a2df2-6a08-4ce7-bf18-8a1898e12c2f	PRESENT	2026-01-29 19:58:38.012+00	2026-01-29 18:58:38.029679+00	\N	\N	2026-01-31	2026-01-29 18:58:38.029679+00	\N	05824b7a-d636-48e2-8825-9342f4b94b93	051f2084-b553-4917-88d5-990290456b73
32149b79-f5b9-4090-b9c5-b4d380f3fce3	PRESENT	2026-01-29 19:58:38.012+00	2026-01-29 18:58:38.029679+00	\N	\N	2026-01-31	2026-01-29 18:58:38.029679+00	\N	05824b7a-d636-48e2-8825-9342f4b94b93	f094605e-6ab0-47c7-b35b-004e9e0c7352
392102f5-22ea-476b-ab92-6b5343a76202	ABSENT	\N	2026-01-29 06:34:58.999805+00	\N	\N	2026-01-29	2026-01-29 06:34:58.999805+00	\N	\N	62175ab7-f807-400b-b66a-dc8dd8bbcc5d
d8500165-d038-47a0-99ad-dd6a2e267267	PRESENT	2026-01-29 19:58:38.012+00	2026-01-29 18:58:38.029679+00	\N	\N	2026-01-31	2026-01-29 18:58:38.029679+00	\N	05824b7a-d636-48e2-8825-9342f4b94b93	2a8ce739-e95f-45a4-b6b1-2d92d345979c
bc3b45d6-5f3e-4d6c-94cb-75a02a272bde	PRESENT	2026-01-29 19:58:38.012+00	2026-01-29 18:58:38.029679+00	\N	\N	2026-01-31	2026-01-29 18:58:38.029679+00	\N	05824b7a-d636-48e2-8825-9342f4b94b93	f44eabc8-f640-4060-a230-ce4e8fba5bee
6959520e-47de-45fc-83c8-67c381d4c994	LATE	2026-01-29 20:58:38.012+00	2026-01-29 18:58:38.029679+00	\N	\N	2026-01-31	2026-01-29 18:58:38.029679+00	\N	05824b7a-d636-48e2-8825-9342f4b94b93	4334de50-617e-4eaa-aab2-76d7be5784e8
77251270-8343-4f07-922e-88b231df189f	LATE	2026-01-29 20:58:38.012+00	2026-01-29 18:58:38.029679+00	\N	\N	2026-01-31	2026-01-29 18:58:38.029679+00	\N	05824b7a-d636-48e2-8825-9342f4b94b93	c91329bb-2e91-4563-b897-702a6f88ffff
0fb9775c-5410-47be-b01a-7b7a478754f6	PRESENT	2026-01-29 07:34:58.984+00	2026-01-29 06:34:58.984371+00	\N	\N	2026-01-29	2026-01-29 06:34:58.984371+00	\N	05824b7a-d636-48e2-8825-9342f4b94b93	1ea5d082-eaf6-4028-a32c-1bcf4f1ced6b
4f89b939-cae9-46dc-9311-7ca564ceca52	PRESENT	2026-01-29 07:34:58.984+00	2026-01-29 06:34:58.999805+00	\N	\N	2026-01-29	2026-01-29 06:34:58.999805+00	\N	05824b7a-d636-48e2-8825-9342f4b94b93	3e7f1f33-3f28-411a-bd93-e729a9512b89
e06a132d-525d-44e0-a623-11fba386c6b9	PRESENT	2026-01-29 07:34:58.984+00	2026-01-29 06:34:58.999805+00	\N	\N	2026-01-29	2026-01-29 06:34:58.999805+00	\N	05824b7a-d636-48e2-8825-9342f4b94b93	665c6fcf-1951-4986-8e2d-bce7bcdf369f
6c1c56cf-2893-40bc-b9b4-0fea1f929c6a	PRESENT	2026-01-29 19:50:48.837+00	2026-01-29 18:50:48.837757+00	\N	\N	2026-01-30	2026-01-29 18:50:48.837757+00	\N	05824b7a-d636-48e2-8825-9342f4b94b93	fc768260-ab28-45d0-9a05-ff767820eb09
d45d90ba-e0a4-437f-9dac-69d23dea9bfd	PRESENT	2026-01-29 19:50:48.837+00	2026-01-29 18:50:54.055481+00	\N	\N	2026-01-30	2026-01-29 18:50:54.055481+00	\N	05824b7a-d636-48e2-8825-9342f4b94b93	fb5d31ce-7880-4bc8-b774-63d3107e17ff
0d280c4d-f2d3-4d52-a1c4-d10ee0185b61	PRESENT	2026-01-29 19:50:48.837+00	2026-01-29 18:50:54.056013+00	\N	\N	2026-01-30	2026-01-29 18:50:54.056013+00	\N	05824b7a-d636-48e2-8825-9342f4b94b93	cb517b86-b9cc-473e-9b51-b4f43162987c
e67822f0-9827-4adf-9d11-056be89174ee	PRESENT	2026-01-29 19:50:48.837+00	2026-01-29 18:50:54.056549+00	\N	\N	2026-01-30	2026-01-29 18:50:54.056549+00	\N	05824b7a-d636-48e2-8825-9342f4b94b93	88023cbd-ffc7-4d3b-b046-27cadd81721d
a8d505b0-da94-47a3-9a06-f4b2311b5a57	PRESENT	2026-01-29 18:55:00.424+00	2026-01-29 18:51:00.424433+00	\N	\N	2026-01-30	2026-01-29 18:51:00.424433+00	\N	05824b7a-d636-48e2-8825-9342f4b94b93	2a2724af-22ea-4dce-91ad-64c42bd9147e
822297e6-c3ab-4e48-a1a6-c2b6c4ca32cf	PRESENT	2026-01-29 18:55:00.424+00	2026-01-29 18:51:00.424978+00	\N	\N	2026-01-30	2026-01-29 18:51:00.424978+00	\N	05824b7a-d636-48e2-8825-9342f4b94b93	6e372e39-563c-4a30-a3d7-e48cc5e4d369
39bcce44-76f9-4219-9cb7-9195ab749f69	PRESENT	2026-01-29 18:55:00.424+00	2026-01-29 18:51:00.425522+00	\N	\N	2026-01-30	2026-01-29 18:51:00.425522+00	\N	05824b7a-d636-48e2-8825-9342f4b94b93	387b8dd3-6408-4bbf-abd2-69d60eee24eb
b9118699-134d-4696-8699-9a266d206c89	LATE	2026-02-02 18:08:29.026+00	2026-02-02 18:07:33.821844+00	GOOD	\N	2026-02-02	2026-02-02 18:08:40.840039+00	05824b7a-d636-48e2-8825-9342f4b94b93	05824b7a-d636-48e2-8825-9342f4b94b93	93db2e3e-9779-4c70-b155-fb0ac086ae6f
5c99a6b8-3187-4d7d-842e-c6edbfe48740	LATE	2026-02-02 18:08:29.626+00	2026-02-02 18:07:33.821844+00	WEAK	\N	2026-02-02	2026-02-02 18:08:41.603835+00	05824b7a-d636-48e2-8825-9342f4b94b93	05824b7a-d636-48e2-8825-9342f4b94b93	715d472c-ca42-4f1d-b219-a21fdc42ec87
b32f135c-552d-4597-b1a0-b818a871d94f	LATE	2026-02-02 18:08:30.093+00	2026-02-02 18:07:33.821844+00	WEAK	\N	2026-02-02	2026-02-02 18:08:42.031577+00	05824b7a-d636-48e2-8825-9342f4b94b93	05824b7a-d636-48e2-8825-9342f4b94b93	8f10405d-79cd-4287-b3b0-d51767fd211f
cac96842-a523-4cd9-af87-ede46653e4fe	LATE	2026-02-02 18:08:32.061+00	2026-02-02 18:07:33.822843+00	AVERAGE	\N	2026-02-02	2026-02-02 18:08:42.64011+00	05824b7a-d636-48e2-8825-9342f4b94b93	05824b7a-d636-48e2-8825-9342f4b94b93	37dd1c6d-8ca6-4eeb-b55f-2bd4054205a2
52881544-3e13-46d4-a3f6-4c3d89e6fe3d	ABSENT	\N	2026-02-02 06:29:14.840606+00	\N	\N	2026-02-02	2026-02-02 11:23:48.897155+00	\N	\N	31faedcb-e0ac-4514-8f34-7461824d35c7
04391c3a-1051-4a3b-a8e6-14bdc39c925e	LATE	2026-02-02 18:08:31.527+00	2026-02-02 18:07:33.822843+00	GOOD	\N	2026-02-02	2026-02-02 18:08:43.070955+00	05824b7a-d636-48e2-8825-9342f4b94b93	05824b7a-d636-48e2-8825-9342f4b94b93	e36167b7-d03a-497b-a234-05afdf09eca7
9d05a237-4f56-42ae-8d8a-7ce36e8730e8	PRESENT	2026-01-29 19:00:38.029+00	2026-01-29 18:58:38.029679+00	\N	\N	2026-01-31	2026-01-29 18:58:38.029679+00	\N	05824b7a-d636-48e2-8825-9342f4b94b93	ad76f1d6-8e5c-4752-8605-9190240fa428
89975ac9-db90-47de-b238-da3d28486f4e	LATE	2026-01-29 19:30:38.029+00	2026-01-29 18:58:38.031187+00	\N	\N	2026-01-31	2026-01-29 18:58:38.031187+00	\N	05824b7a-d636-48e2-8825-9342f4b94b93	822fc1c7-3bff-4521-b5e2-4893df43b73c
57299626-3c9d-4c4a-a6bd-dc21d1b2c2eb	PRESENT	2026-01-29 19:00:38.029+00	2026-01-29 18:58:38.031187+00	\N	\N	2026-01-31	2026-01-29 18:58:38.031187+00	\N	05824b7a-d636-48e2-8825-9342f4b94b93	f9c2c11f-a3ae-43fb-a7d9-ce3cb9463749
f039184c-a42d-4d64-ab14-7439ed0e1eae	PRESENT	2026-01-29 19:00:38.029+00	2026-02-02 06:29:14.840606+00	AVERAGE	\N	2026-02-02	2026-02-02 11:36:14.607279+00	05824b7a-d636-48e2-8825-9342f4b94b93	05824b7a-d636-48e2-8825-9342f4b94b93	9ac2af1e-ea19-48fb-b5b3-dec217fdfe43
af139a24-8f76-496e-a905-7de9181a7aa7	ABSENT	\N	2026-02-02 06:29:14.821745+00	\N	\N	2026-02-02	2026-02-02 11:36:15.644468+00	\N	\N	c432cad7-c06e-45fc-ba52-9f9cd38574eb
9c3bb042-532b-4b6a-8ed8-a5ef5e485f36	LATE	2026-01-29 19:30:38.029+00	2026-02-02 06:29:14.842618+00	GOOD	Tốc độ xuất phát tốt	2026-02-02	2026-02-02 06:29:14.842618+00	05824b7a-d636-48e2-8825-9342f4b94b93	05824b7a-d636-48e2-8825-9342f4b94b93	d4545c24-52cb-491a-90e3-9c81346fa152
456649fe-a437-479f-bba1-2ec80c64ad76	PRESENT	2026-01-29 19:00:38.029+00	2026-02-02 06:29:14.842618+00	WEAK	Mất tập trung	2026-02-02	2026-02-02 06:29:14.842618+00	05824b7a-d636-48e2-8825-9342f4b94b93	05824b7a-d636-48e2-8825-9342f4b94b93	cb65d461-8249-41a7-a013-743462587b8a
1715acb9-bf1c-4f3a-8427-ad759c35a158	ABSENT	\N	2026-02-02 18:07:33.824353+00	\N	\N	2026-02-02	2026-02-02 18:07:33.824353+00	\N	\N	ae35c6f1-2594-4416-bc37-b19db9b2ec0e
145ac6ed-be9f-4f11-912f-9ff301e94a00	ABSENT	\N	2026-02-02 18:07:33.824353+00	\N	\N	2026-02-02	2026-02-02 18:07:33.824353+00	\N	\N	45d1713e-98c6-491a-8a0c-f5a6ae39db64
\.


--
-- TOC entry 3570 (class 0 OID 25099)
-- Dependencies: 230
-- Data for Name: student_enrollment; Type: TABLE DATA; Schema: operation; Owner: root
--

COPY operation.student_enrollment (enrollment_id, created_at, join_date, note, enrollment_status, updated_at, schedule_id, student_user_id, end_date) FROM stdin;
2a8ce739-e95f-45a4-b6b1-2d92d345979c	2026-01-23 08:47:16.791611+00	2026-01-23	\N	ACTIVE	2026-01-23 08:47:16.791611+00	P17C1	0e4574d4-c90b-4d5f-98a9-f6c261e51d74	\N
ef4dc0b1-e37b-4ee1-975d-f5ee158cc0fe	2026-01-23 08:47:16.791611+00	2026-01-23	\N	ACTIVE	2026-01-23 08:47:16.791611+00	P24C2	0e4574d4-c90b-4d5f-98a9-f6c261e51d74	\N
e36167b7-d03a-497b-a234-05afdf09eca7	2026-01-23 08:47:16.77727+00	2026-01-23	\N	ACTIVE	2026-01-23 08:47:16.77727+00	P43C1	0e4574d4-c90b-4d5f-98a9-f6c261e51d74	\N
14de84a1-c3a0-4193-812f-3c4b9938df01	2026-01-26 18:21:14.337452+00	2026-01-27	\N	ACTIVE	2026-01-26 18:21:14.337452+00	P14C1	7fc3acfa-9508-435f-9566-05841490cfa2	\N
422d165e-77a8-4bec-aec0-26862907da6c	2026-01-26 18:21:14.340078+00	2026-01-27	\N	ACTIVE	2026-01-26 18:21:14.340078+00	P17C1	7fc3acfa-9508-435f-9566-05841490cfa2	\N
60eb4e95-1855-4687-adc4-5158f228485b	2026-01-26 18:21:14.340604+00	2026-01-27	\N	ACTIVE	2026-01-26 18:21:14.340604+00	P43C1	7fc3acfa-9508-435f-9566-05841490cfa2	\N
1ea5d082-eaf6-4028-a32c-1bcf4f1ced6b	2026-01-26 18:21:14.340604+00	2026-01-27	\N	ACTIVE	2026-01-26 18:21:14.340604+00	P45C1	7fc3acfa-9508-435f-9566-05841490cfa2	\N
aabcd159-a3c6-44a4-8eae-115896650fa9	2026-01-26 18:21:57.719268+00	2026-01-27	\N	ACTIVE	2026-01-26 18:21:57.719268+00	P14C1	92fe921e-6bae-414c-a563-79a6fe3bf371	\N
ad76f1d6-8e5c-4752-8605-9190240fa428	2026-01-26 18:21:57.719808+00	2026-01-27	\N	ACTIVE	2026-01-26 18:21:57.719808+00	P17C1	92fe921e-6bae-414c-a563-79a6fe3bf371	\N
01d229e5-e4f0-4865-b0dc-fd242d820df0	2026-01-26 18:21:57.720343+00	2026-01-27	\N	ACTIVE	2026-01-26 18:21:57.720343+00	P43C1	92fe921e-6bae-414c-a563-79a6fe3bf371	\N
665c6fcf-1951-4986-8e2d-bce7bcdf369f	2026-01-26 18:21:57.720343+00	2026-01-27	\N	ACTIVE	2026-01-26 18:21:57.720343+00	P45C1	92fe921e-6bae-414c-a563-79a6fe3bf371	\N
39167c62-e6ee-4bfd-a039-82ddca8c67bd	2026-01-26 18:22:10.634146+00	2026-01-27	\N	ACTIVE	2026-01-26 18:22:10.634146+00	P14C1	dab84f92-83bd-4132-bffc-341ffaf0119e	\N
051f2084-b553-4917-88d5-990290456b73	2026-01-26 18:22:10.634684+00	2026-01-27	\N	ACTIVE	2026-01-26 18:22:10.634684+00	P17C1	dab84f92-83bd-4132-bffc-341ffaf0119e	\N
8f10405d-79cd-4287-b3b0-d51767fd211f	2026-01-26 18:22:10.634684+00	2026-01-27	\N	ACTIVE	2026-01-26 18:22:10.634684+00	P43C1	dab84f92-83bd-4132-bffc-341ffaf0119e	\N
3e7f1f33-3f28-411a-bd93-e729a9512b89	2026-01-26 18:22:10.635224+00	2026-01-27	\N	ACTIVE	2026-01-26 18:22:10.635224+00	P45C1	dab84f92-83bd-4132-bffc-341ffaf0119e	\N
64556ba7-e342-4360-a07a-950b023104e5	2026-01-26 18:22:17.792088+00	2026-01-27	\N	ACTIVE	2026-01-26 18:22:17.792088+00	P14C1	8dbb9ffc-334e-4516-8ed6-8683d83b8cc0	\N
572e45da-6da0-48b5-a55e-fbe5efc572e8	2026-01-26 18:22:17.792088+00	2026-01-27	\N	ACTIVE	2026-01-26 18:22:17.792088+00	P17C1	8dbb9ffc-334e-4516-8ed6-8683d83b8cc0	\N
93db2e3e-9779-4c70-b155-fb0ac086ae6f	2026-01-26 18:22:17.792611+00	2026-01-27	\N	ACTIVE	2026-01-26 18:22:17.792611+00	P43C1	8dbb9ffc-334e-4516-8ed6-8683d83b8cc0	\N
62175ab7-f807-400b-b66a-dc8dd8bbcc5d	2026-01-26 18:22:17.792611+00	2026-01-27	\N	ACTIVE	2026-01-26 18:22:17.792611+00	P45C1	8dbb9ffc-334e-4516-8ed6-8683d83b8cc0	\N
1447c95e-5ce0-4297-acf1-46ba36ddb61a	2026-01-29 18:44:41.349602+00	2026-01-30	\N	ACTIVE	2026-01-29 18:44:41.349602+00	P14C1	0b8c5107-b9bb-4bf6-80ad-007fc248193c	\N
f094605e-6ab0-47c7-b35b-004e9e0c7352	2026-01-29 18:44:41.367802+00	2026-01-30	\N	ACTIVE	2026-01-29 18:44:41.367802+00	P17C1	0b8c5107-b9bb-4bf6-80ad-007fc248193c	\N
37dd1c6d-8ca6-4eeb-b55f-2bd4054205a2	2026-01-29 18:44:41.367802+00	2026-01-30	\N	ACTIVE	2026-01-29 18:44:41.367802+00	P43C1	0b8c5107-b9bb-4bf6-80ad-007fc248193c	\N
bf146193-49c4-456a-8588-a6b94a35a0f2	2026-01-29 18:44:41.367802+00	2026-01-30	\N	ACTIVE	2026-01-29 18:44:41.367802+00	P45C1	0b8c5107-b9bb-4bf6-80ad-007fc248193c	\N
f9689831-2fec-4415-832c-d63df3ce55a7	2026-01-29 18:45:02.735854+00	2026-01-30	\N	ACTIVE	2026-01-29 18:45:02.735854+00	P14C1	a83799b4-9348-4885-905e-00d59f0fc69e	\N
4334de50-617e-4eaa-aab2-76d7be5784e8	2026-01-29 18:45:02.735854+00	2026-01-30	\N	ACTIVE	2026-01-29 18:45:02.735854+00	P17C1	a83799b4-9348-4885-905e-00d59f0fc69e	\N
a55f1837-a4bc-4dc5-9579-038d9b2f6e38	2026-01-29 18:45:02.736587+00	2026-01-30	\N	ACTIVE	2026-01-29 18:45:02.736587+00	P43C1	a83799b4-9348-4885-905e-00d59f0fc69e	\N
328afd65-3451-4cab-a9cf-338e50b2e286	2026-01-29 18:45:02.736587+00	2026-01-30	\N	ACTIVE	2026-01-29 18:45:02.736587+00	P45C1	a83799b4-9348-4885-905e-00d59f0fc69e	\N
3d91e486-2a29-4195-8b90-d6f44f321c14	2026-01-29 18:45:22.431386+00	2026-01-30	\N	ACTIVE	2026-01-29 18:45:22.431386+00	P14C1	fef6fed1-e5d1-44c7-9b2b-070c983a60e4	\N
822fc1c7-3bff-4521-b5e2-4893df43b73c	2026-01-29 18:45:22.431907+00	2026-01-30	\N	ACTIVE	2026-01-29 18:45:22.431907+00	P17C1	fef6fed1-e5d1-44c7-9b2b-070c983a60e4	\N
ae35c6f1-2594-4416-bc37-b19db9b2ec0e	2026-01-29 18:45:22.431907+00	2026-01-30	\N	ACTIVE	2026-01-29 18:45:22.431907+00	P43C1	fef6fed1-e5d1-44c7-9b2b-070c983a60e4	\N
7b0149eb-f965-482b-8b40-361ed3a0fd5f	2026-01-29 18:45:22.432439+00	2026-01-30	\N	ACTIVE	2026-01-29 18:45:22.432439+00	P45C1	fef6fed1-e5d1-44c7-9b2b-070c983a60e4	\N
b38c1123-3ec3-4545-8488-643948cebb95	2026-01-29 18:45:33.156163+00	2026-01-30	\N	ACTIVE	2026-01-29 18:45:33.156163+00	P14C1	3b5f7bd8-3393-4d43-a13c-07f6c737a75b	\N
a4fec854-1601-41db-a62b-ff03a3bdec8f	2026-01-29 18:45:33.156779+00	2026-01-30	\N	ACTIVE	2026-01-29 18:45:33.156779+00	P17C1	3b5f7bd8-3393-4d43-a13c-07f6c737a75b	\N
715d472c-ca42-4f1d-b219-a21fdc42ec87	2026-01-29 18:45:33.157315+00	2026-01-30	\N	ACTIVE	2026-01-29 18:45:33.157315+00	P43C1	3b5f7bd8-3393-4d43-a13c-07f6c737a75b	\N
47045960-e9b4-46a2-bb1a-139c28e866ca	2026-01-29 18:45:33.157315+00	2026-01-30	\N	ACTIVE	2026-01-29 18:45:33.157315+00	P45C1	3b5f7bd8-3393-4d43-a13c-07f6c737a75b	\N
069595a1-bc61-4b0e-9f6d-bda5012ad57c	2026-01-29 18:46:16.491253+00	2026-01-30	\N	ACTIVE	2026-01-29 18:46:16.491253+00	P14C1	a5f790f4-7fec-46ec-a00a-1721375f0680	\N
f44eabc8-f640-4060-a230-ce4e8fba5bee	2026-01-29 18:46:16.491253+00	2026-01-30	\N	ACTIVE	2026-01-29 18:46:16.491253+00	P17C1	a5f790f4-7fec-46ec-a00a-1721375f0680	\N
67461985-94d2-4e51-9e61-349a966bbb35	2026-01-29 18:46:16.49179+00	2026-01-30	\N	ACTIVE	2026-01-29 18:46:16.49179+00	P43C1	a5f790f4-7fec-46ec-a00a-1721375f0680	\N
52060258-1a42-46f8-a51a-f30751df6030	2026-01-29 18:46:16.49179+00	2026-01-30	\N	ACTIVE	2026-01-29 18:46:16.49179+00	P45C1	a5f790f4-7fec-46ec-a00a-1721375f0680	\N
07d3de2e-85f3-452b-9397-0b0e68b803c1	2026-01-29 18:46:22.956566+00	2026-01-30	\N	ACTIVE	2026-01-29 18:46:22.956566+00	P14C1	6e6869bb-a1d9-4ace-b12a-9f64359135c0	\N
c91329bb-2e91-4563-b897-702a6f88ffff	2026-01-29 18:46:22.957102+00	2026-01-30	\N	ACTIVE	2026-01-29 18:46:22.957102+00	P17C1	6e6869bb-a1d9-4ace-b12a-9f64359135c0	\N
2bf2ff0c-566b-489d-aa8f-3117e59073da	2026-01-29 18:46:22.957637+00	2026-01-30	\N	ACTIVE	2026-01-29 18:46:22.957637+00	P43C1	6e6869bb-a1d9-4ace-b12a-9f64359135c0	\N
ffcc5664-5644-4008-b3ce-474613599140	2026-01-29 18:46:22.957637+00	2026-01-30	\N	ACTIVE	2026-01-29 18:46:22.957637+00	P45C1	6e6869bb-a1d9-4ace-b12a-9f64359135c0	\N
50fda87e-6e4d-49de-8a70-4befbf0bdb69	2026-01-29 18:46:28.32305+00	2026-01-30	\N	ACTIVE	2026-01-29 18:46:28.32305+00	P14C1	6478458b-f5e1-487e-91e7-d3911e4d423b	\N
f9c2c11f-a3ae-43fb-a7d9-ce3cb9463749	2026-01-29 18:46:28.323578+00	2026-01-30	\N	ACTIVE	2026-01-29 18:46:28.323578+00	P17C1	6478458b-f5e1-487e-91e7-d3911e4d423b	\N
45d1713e-98c6-491a-8a0c-f5a6ae39db64	2026-01-29 18:46:28.323578+00	2026-01-30	\N	ACTIVE	2026-01-29 18:46:28.323578+00	P43C1	6478458b-f5e1-487e-91e7-d3911e4d423b	\N
b2ee688d-67bc-4b30-9ed6-3349f832e566	2026-01-29 18:46:28.324091+00	2026-01-30	\N	ACTIVE	2026-01-29 18:46:28.324091+00	P45C1	6478458b-f5e1-487e-91e7-d3911e4d423b	\N
9ac2af1e-ea19-48fb-b5b3-dec217fdfe43	2026-01-29 18:46:46.213989+00	2026-01-30	\N	ACTIVE	2026-01-29 18:46:46.213989+00	P22C1	cc15d6b0-8ab7-4f82-b3b0-6d8580f2f631	\N
2a038e5d-c8a1-4164-8b88-16ca7f2e5e6b	2026-01-29 18:46:46.214508+00	2026-01-30	\N	ACTIVE	2026-01-29 18:46:46.214508+00	P23C1	cc15d6b0-8ab7-4f82-b3b0-6d8580f2f631	\N
216d91b5-c1a1-4237-817c-00025c60022f	2026-01-29 18:46:46.214508+00	2026-01-30	\N	ACTIVE	2026-01-29 18:46:46.214508+00	P25C1	cc15d6b0-8ab7-4f82-b3b0-6d8580f2f631	\N
fc768260-ab28-45d0-9a05-ff767820eb09	2026-01-29 18:46:46.214508+00	2026-01-30	\N	ACTIVE	2026-01-29 18:46:46.214508+00	P26C1	cc15d6b0-8ab7-4f82-b3b0-6d8580f2f631	\N
d4545c24-52cb-491a-90e3-9c81346fa152	2026-01-29 18:47:00.124269+00	2026-01-30	\N	ACTIVE	2026-01-29 18:47:00.124269+00	P22C1	8cc96b05-8c26-4e93-8191-eaa046349a4e	\N
e2c5e468-2a20-4112-815e-220d202e7861	2026-01-29 18:47:00.124874+00	2026-01-30	\N	ACTIVE	2026-01-29 18:47:00.124874+00	P25C1	8cc96b05-8c26-4e93-8191-eaa046349a4e	\N
cb65d461-8249-41a7-a013-743462587b8a	2026-01-29 18:47:06.048917+00	2026-01-30	\N	ACTIVE	2026-01-29 18:47:06.048917+00	P22C1	d41a701d-a53f-4af8-b5b7-20c96f62f505	\N
061952f4-b7b6-481c-ba3f-857436e53cc2	2026-01-29 18:47:06.048917+00	2026-01-30	\N	ACTIVE	2026-01-29 18:47:06.048917+00	P25C1	d41a701d-a53f-4af8-b5b7-20c96f62f505	\N
c432cad7-c06e-45fc-ba52-9f9cd38574eb	2026-01-29 18:47:11.48574+00	2026-01-30	\N	ACTIVE	2026-01-29 18:47:11.48574+00	P22C1	c51ea13e-a590-4617-8cb4-dd39fa2ad964	\N
3fb8a7e6-ea4f-43bd-a1a9-79ff68e904c0	2026-01-29 18:47:11.486261+00	2026-01-30	\N	ACTIVE	2026-01-29 18:47:11.486261+00	P25C1	c51ea13e-a590-4617-8cb4-dd39fa2ad964	\N
31faedcb-e0ac-4514-8f34-7461824d35c7	2026-01-29 18:47:16.802724+00	2026-01-30	\N	ACTIVE	2026-01-29 18:47:16.802724+00	P22C1	d6cc7256-5ebc-4bcd-a534-05233ec84686	\N
d6d472d9-056c-48e6-8d7e-2cdf2a2344de	2026-01-29 18:47:16.803251+00	2026-01-30	\N	ACTIVE	2026-01-29 18:47:16.803251+00	P25C1	d6cc7256-5ebc-4bcd-a534-05233ec84686	\N
064971b9-aa10-4ceb-bb8d-f4662deb834d	2026-01-29 18:47:45.840717+00	2026-01-30	\N	ACTIVE	2026-01-29 18:47:45.840717+00	P32C1	46449bfe-ca8c-42be-907d-f83db596319e	\N
6c5ac482-851e-4644-a8f1-98aa79183a97	2026-01-29 18:47:45.840717+00	2026-01-30	\N	ACTIVE	2026-01-29 18:47:45.840717+00	P36C1	46449bfe-ca8c-42be-907d-f83db596319e	\N
cae09c9e-c743-4edf-b69f-d203412c289b	2026-01-29 18:47:51.754176+00	2026-01-30	\N	ACTIVE	2026-01-29 18:47:51.754176+00	P32C1	64ffadb2-0987-4d90-bed8-5be05e2a1949	\N
387b8dd3-6408-4bbf-abd2-69d60eee24eb	2026-01-29 18:47:51.754718+00	2026-01-30	\N	ACTIVE	2026-01-29 18:47:51.754718+00	P36C1	64ffadb2-0987-4d90-bed8-5be05e2a1949	\N
05e846be-b09d-4edd-8626-d8b8bf220281	2026-01-29 18:47:56.469587+00	2026-01-30	\N	ACTIVE	2026-01-29 18:47:56.469587+00	P32C1	08774921-e134-4342-a2a0-65568ffa22bf	\N
6e372e39-563c-4a30-a3d7-e48cc5e4d369	2026-01-29 18:47:56.470116+00	2026-01-30	\N	ACTIVE	2026-01-29 18:47:56.470116+00	P36C1	08774921-e134-4342-a2a0-65568ffa22bf	\N
b0839128-5ada-46cb-9fb9-d1f719890fbc	2026-01-29 18:48:03.243268+00	2026-01-30	\N	ACTIVE	2026-01-29 18:48:03.243268+00	P32C1	891d6825-d631-4a8b-947c-6844f077706d	\N
d33c86ea-337b-445a-bf97-706a2b683bdd	2026-01-29 18:48:03.244268+00	2026-01-30	\N	ACTIVE	2026-01-29 18:48:03.244268+00	P36C1	891d6825-d631-4a8b-947c-6844f077706d	\N
2514d880-44d9-4897-aa09-9612c2b2d7df	2026-01-29 18:48:10.593584+00	2026-01-30	\N	ACTIVE	2026-01-29 18:48:10.593584+00	P32C1	9180cc2b-4c6a-4d2f-b41f-3928f3b0cef5	\N
2a2724af-22ea-4dce-91ad-64c42bd9147e	2026-01-29 18:48:10.593584+00	2026-01-30	\N	ACTIVE	2026-01-29 18:48:10.593584+00	P36C1	9180cc2b-4c6a-4d2f-b41f-3928f3b0cef5	\N
43fca35d-5fbc-4620-b132-266ff232df15	2026-01-29 18:48:23.95489+00	2026-01-30	\N	ACTIVE	2026-01-29 18:48:23.95489+00	P53C1	9a622456-c64e-4d88-993c-f76e3ad2ba30	\N
fb5d31ce-7880-4bc8-b774-63d3107e17ff	2026-01-29 18:48:23.955395+00	2026-01-30	\N	ACTIVE	2026-01-29 18:48:23.955395+00	P56C1	9a622456-c64e-4d88-993c-f76e3ad2ba30	\N
92909d0f-f02f-4800-a964-d75545a09d72	2026-01-29 18:48:29.324868+00	2026-01-30	\N	ACTIVE	2026-01-29 18:48:29.324868+00	P53C1	75729029-196a-48cb-b296-a23e40abd82e	\N
88023cbd-ffc7-4d3b-b046-27cadd81721d	2026-01-29 18:48:29.324868+00	2026-01-30	\N	ACTIVE	2026-01-29 18:48:29.324868+00	P56C1	75729029-196a-48cb-b296-a23e40abd82e	\N
c6da0058-d418-49c8-976a-1447e3b0621f	2026-01-29 18:48:34.515718+00	2026-01-30	\N	ACTIVE	2026-01-29 18:48:34.515718+00	P53C1	4434f3d2-2fd0-408a-ba73-c9ebe9a37a4e	\N
cb517b86-b9cc-473e-9b51-b4f43162987c	2026-01-29 18:48:34.515718+00	2026-01-30	\N	ACTIVE	2026-01-29 18:48:34.515718+00	P56C1	4434f3d2-2fd0-408a-ba73-c9ebe9a37a4e	\N
1ef24a34-fdcd-487d-90b1-114398b5f9a6	2026-01-29 18:48:42.276758+00	2026-01-30	\N	ACTIVE	2026-01-29 18:48:42.276758+00	P53C1	5f4e5c65-3320-483b-b7dd-ce20e40b34d3	\N
6bddbcbe-7fbd-40ed-a275-3a8ebc3a07ec	2026-01-29 18:48:42.276758+00	2026-01-30	\N	ACTIVE	2026-01-29 18:48:42.276758+00	P56C1	5f4e5c65-3320-483b-b7dd-ce20e40b34d3	\N
\.


--
-- TOC entry 3566 (class 0 OID 24677)
-- Dependencies: 226
-- Data for Name: auth_tokens; Type: TABLE DATA; Schema: security; Owner: root
--

COPY security.auth_tokens (token_id, created_at, device_info, expires_at, refresh_token, revoked, user_id, fcm_token) FROM stdin;
2e10d082-a199-4357-a33e-9c9c17e43478	2026-01-27 06:19:08.38007+00	4CC8E0C2-3B29-4901-8B04-9ACB2A27262D	2026-05-13 17:41:37.920507+00	eyJhbGciOiJIUzUxMiJ9.eyJpZF9kZXZpY2UiOiI0Q0M4RTBDMi0zQjI5LTQ5MDEtOEIwNC05QUNCMkEyNzI2MkQiLCJzdWIiOiIwNTgyNGI3YS1kNjM2LTQ4ZTItODgyNS05MzQyZjRiOTRiOTMiLCJyb2xlIjoiQ09BQ0hfVFJBSU5FRSIsImV4cCI6MTc3ODY5NDA5NywiaWF0IjoxNzcwMDU0MDk3LCJ1c2VyIjp7InVzZXJJZCI6IjA1ODI0YjdhLWQ2MzYtNDhlMi04ODI1LTkzNDJmNGI5NGI5MyIsInN0YXR1cyI6IkFDVElWRSIsInJvbGUiOiJDT0FDSF9UUkFJTkVFIiwic3RhcnREYXRlIjoiMjAyNi0wMS0yNFQxNjozMjoyOC42NTYxNTBaIn19.rBJCWCewXJUEjF1HYYidIumoTF7nT9w2idzd66VOXPy3EYb7vIBdMibqPAoX9kUGwT8wbeQ0lIM9MP8o4BkHeg	f	05824b7a-d636-48e2-8825-9342f4b94b93	\N
e9d1e401-983d-44a5-a623-be2d93bbaa3d	2026-01-26 04:15:09.823159+00	iphone 17	2026-05-06 04:15:09.823159+00	eyJhbGciOiJIUzUxMiJ9.eyJpZF9kZXZpY2UiOiJpcGhvbmUgMTciLCJzdWIiOiI5YWFlNDBhMS00ZTRjLTRmNGYtODc5NS00Mzk5YmFhZTdjZDEiLCJyb2xlIjoiU1RVREVOVCIsImV4cCI6MTc3ODA0MDkwOSwiaWF0IjoxNzY5NDAwOTA5LCJ1c2VyIjp7ImlkQWNjb3VudCI6IjA5MDc4MTY5NjkiLCJzdGF0dXMiOiJBQ1RJVkUiLCJyb2xlIjoiU1RVREVOVCIsInN0YXJ0RGF0ZSI6IjIwMjYtMDEtMTlUMDE6MTY6MjNaIn19.i3Yz_o9pQhxnpjEfYNpI-oQDe-8_DUTlLgMSq8CNVPA2g-uenrIF3KrV265KAUZWOZAIN6aSF4TlYpye5rnG6Q	t	9aae40a1-4e4c-4f4f-8795-4399baae7cd1	\N
6f4dddc1-51c3-471d-bf2e-9cecc85e3bfe	2026-01-26 04:15:18.164886+00	iphone 17	2026-05-06 04:15:18.164282+00	eyJhbGciOiJIUzUxMiJ9.eyJpZF9kZXZpY2UiOiJpcGhvbmUgMTciLCJzdWIiOiIwNTgyNGI3YS1kNjM2LTQ4ZTItODgyNS05MzQyZjRiOTRiOTMiLCJyb2xlIjoiQ09BQ0hfVFJBSU5FRSIsImV4cCI6MTc3ODA0MDkxOCwiaWF0IjoxNzY5NDAwOTE4LCJ1c2VyIjp7ImlkQWNjb3VudCI6IjAzNTIyMzIwOTIiLCJzdGF0dXMiOiJBQ1RJVkUiLCJyb2xlIjoiQ09BQ0hfVFJBSU5FRSIsInN0YXJ0RGF0ZSI6IjIwMjYtMDEtMjRUMTY6MzI6MjguNjU2MTUwWiJ9fQ.0aF2m3KFPb5jf_sFS83NGRwRktVd13xxaoiRiMqCfD0eVDCPMkCjdp8fItWq5GbmZ4lc2zZMdkJvMCH6qpXvdw	t	05824b7a-d636-48e2-8825-9342f4b94b93	\N
a83c6407-27cf-451c-9fb4-fdee3e968185	2026-01-27 05:58:12.615219+00	test	2026-05-07 05:58:31.021765+00	eyJhbGciOiJIUzUxMiJ9.eyJpZF9kZXZpY2UiOiJ0ZXN0Iiwic3ViIjoiMDU4MjRiN2EtZDYzNi00OGUyLTg4MjUtOTM0MmY0Yjk0YjkzIiwicm9sZSI6IkNPQUNIX1RSQUlORUUiLCJleHAiOjE3NzgxMzM1MTEsImlhdCI6MTc2OTQ5MzUxMSwidXNlciI6eyJpZEFjY291bnQiOiIwMzUyMjMyMDkyIiwic3RhdHVzIjoiQUNUSVZFIiwicm9sZSI6IkNPQUNIX1RSQUlORUUiLCJzdGFydERhdGUiOiIyMDI2LTAxLTI0VDE2OjMyOjI4LjY1NjE1MFoifX0.pEahfIJrLSIJIE30wF8aV5jAcszYbghhj09VIozrCS7KszNjpNcKKigFN_t_qL1qvm15vTs4x7oEmdyq44YboQ	t	05824b7a-d636-48e2-8825-9342f4b94b93	\N
83daa903-c130-46e5-94ab-4a988471b897	2026-01-26 04:14:49.225247+00	iphone 16	2026-05-13 07:33:41.823808+00	eyJhbGciOiJIUzUxMiJ9.eyJpZF9kZXZpY2UiOiJpcGhvbmUgMTYiLCJzdWIiOiIwNTgyNGI3YS1kNjM2LTQ4ZTItODgyNS05MzQyZjRiOTRiOTMiLCJyb2xlIjoiQ09BQ0hfVFJBSU5FRSIsImV4cCI6MTc3ODY1NzYyMSwiaWF0IjoxNzcwMDE3NjIxLCJ1c2VyIjp7InVzZXJJZCI6IjA1ODI0YjdhLWQ2MzYtNDhlMi04ODI1LTkzNDJmNGI5NGI5MyIsInN0YXR1cyI6IkFDVElWRSIsInJvbGUiOiJDT0FDSF9UUkFJTkVFIiwic3RhcnREYXRlIjoiMjAyNi0wMS0yNFQxNjozMjoyOC42NTYxNTBaIn19.czFek9dMUXBB18sQFAPsAuJb93h6_iyNED1VoPSIFP8y1sdEY_E81z0ItAA4LgP32AqVWVX5MnEvawMntsa0gw	f	05824b7a-d636-48e2-8825-9342f4b94b93	\N
\.


--
-- TOC entry 3573 (class 0 OID 57876)
-- Dependencies: 233
-- Data for Name: role; Type: TABLE DATA; Schema: security; Owner: root
--

COPY security.role (role_code, description, role_name) FROM stdin;
STUDENT	\N	Học viên
ASSISTANT_1	\N	Trợ giảng 1
ASSISTANT_2	\N	Trợ giảng 2
ASSISTANT_3	\N	Trợ giảng 3
COACH_TRAINEE	\N	Huấn luyện viên Thực tập
COACH_JUNIOR	\N	Huấn luyện viên Cấp trung
COACH_SENIOR	\N	Huấn luyện viên Cấp cao
MANAGER_TRAINEE	\N	Quản lý thực tập
MANAGER_MIDDLE	\N	Quản lý cấp trung
MANAGER_SENIOR	\N	Quản lý cấp cao
HEAD_COACH	\N	Huấn luyện viên trưởng
\.


--
-- TOC entry 3567 (class 0 OID 24698)
-- Dependencies: 227
-- Data for Name: user; Type: TABLE DATA; Schema: security; Owner: root
--

COPY security."user" (user_id, belt, birth_date, created_at, last_login_at, password_hash, phone_number, status, updated_at, national_code, role_code, full_name) FROM stdin;
34bc639f-10b3-4248-b10c-87b463362707	C8	2012-09-29	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Quách Minh Hoàng
3d709dd8-1f0f-46ba-b934-8ef93bc60f9e	C3	2009-12-11	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_phucvh_111209	STUDENT	Vũ Hoàng Phúc
4901e1f7-fdf2-486a-ae15-23b0349036c3	D1	2006-10-25	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_yennth_251006	STUDENT	Nguyễn Trần Hải Yến
599c1efe-3dfa-4075-b2e7-ac9f2cec697e	C8	2015-01-14	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_binhnd_140115	STUDENT	Nguyễn Đức Bình
5fbca1fe-baa2-4d1f-a2e4-fcd7fa96e6f6	C8	2010-06-28	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Trần Doãn Khánh Toàn
6b232962-cad6-4bcc-907a-689af72b2599	C1	2013-06-18	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_sonnt_180613	STUDENT	Nguyễn Trường Sơn
6dbfc7ae-f8a8-4851-b1a8-898736ed394a	C4	2011-07-26	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_giapbd_260711	STUDENT	Bạch Đăng Giáp
6e6869bb-a1d9-4ace-b12a-9f64359135c0	D1	2015-06-14	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_baonng_140615	STUDENT	Nguyễn Ngọc Gia Bảo
744a9f4a-1a60-47ac-8cf4-1badb6d51bf7	C8	2014-04-24	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Vương Hoàng Phương Ngân
74b4d5f8-76c5-4e40-97b1-f6c73d30f833	C6	2009-01-11	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_anhdd_110109	STUDENT	Đặng Đức Anh
75c81a0b-eec3-4b1b-acef-00c302ab5a35	C1	2008-11-11	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_anhtv_111108	STUDENT	Trần Vân Anh
7c2bc1ad-7c9d-4c56-8e18-cf7fc69c422c	C8	2016-07-15	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_lamlk_150716	STUDENT	Lê Khánh Lâm
7d5b47e7-8c08-47b3-bff9-7d86843df449	C8	2012-10-10	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_chauphm_101012	STUDENT	Phan Hà Minh Châu
7fc3acfa-9508-435f-9566-05841490cfa2	D1	2008-10-18	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_nambb_181008	STUDENT	Bùi Bảo Nam
02c24aff-ab2d-405a-bdbe-fdab7196fe45	C8	2013-01-23	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Nguyễn Thế Đức Anh
8a93cc46-1cc3-4df5-8028-e3dea461bc40	C2	2014-12-27	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_khangnm_271214	STUDENT	Nguyễn Minh Khang
8c601ee7-282e-4400-a98d-40be1fa43639	C6	2015-06-19	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_anhnvd_190615	STUDENT	Nguyễn Vũ Duy Anh
8cd31284-5cfd-438e-a7e8-66f9140c95b5	C6	2013-05-27	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_dungnc_270513	STUDENT	Nguyễn Chí Dũng
8dbb9ffc-334e-4516-8ed6-8683d83b8cc0	C2	2014-05-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_anhdn_060514	STUDENT	Đào Ngọc Anh
8f52fd5d-aadf-4f65-a43b-498b1d4b984a	C6	2006-01-12	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_linhnnk_120106	STUDENT	Nguyễn Ngọc Khánh Linh
92fe921e-6bae-414c-a563-79a6fe3bf371	D1	2014-08-11	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_anhtp_110814	STUDENT	Trần Phúc Anh
9767b4e6-8f19-4379-aae3-a88d9230361e	C8	2008-10-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Nguyễn Mạnh Chiến
a009e4f1-efdb-4ba1-b817-ec933073c659	C8	2016-05-15	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Nguyễn Diệp Chi
a3ca70e3-75ec-453f-9f3e-bfded87d26bd	C5	2015-09-07	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_bachng_070915	STUDENT	Nguyễn Gia Bách
a87afa64-367a-4ac0-9925-3686c2f464f0	C8	2015-07-27	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Lê Mạnh Hùng
b9387024-f325-41f7-b764-36c9f2bb8e93	C8	2014-09-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Trần Hải Phong
b9663a6a-1af7-41cf-b9fa-cfa8ceff551d	C4	2012-11-13	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_lienbmk_131112	STUDENT	Bùi Mai Kiều Liên
c51ea13e-a590-4617-8cb4-dd39fa2ad964	D1	2014-02-15	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_hoangds_150214	STUDENT	Đặng Sỹ Hoàng
cc48f30c-0c48-4411-897f-0a352345054c	C6	2012-07-05	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_uyennn_050712	STUDENT	Nguyễn Nhã Uyên
d04d870e-28e4-4cfb-a5e4-783dfcf6ddbf	C8	2010-12-27	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Nguyễn Lâm Lâm
d67e7509-e231-4d27-a067-a283591dee66	C3	2012-11-07	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_chaulb_071112	STUDENT	Lê Bảo Châu
d6cc7256-5ebc-4bcd-a534-05233ec84686	D1	2016-08-17	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_minhng_170816	STUDENT	Ngô Gia Minh
d7295ec7-90ce-4a3d-8a9e-62c8742626e0	C7	2009-04-23	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_dungtd_230409	STUDENT	Trần Đức Dũng
dab84f92-83bd-4132-bffc-341ffaf0119e	C2	2015-01-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_huyhq_060115	STUDENT	Hoàng Quốc Huy
df61c3f3-a0e9-429b-81e7-acd86aa7b682	C2	2011-07-15	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_trucnnt_150711	STUDENT	Nguyễn Ngọc Thanh Trúc
e357e0f7-d0e2-4e42-a957-637b92d6caef	C5	2016-03-25	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0353548515	DEACTIVATED	\N	HV_bachnc_250316	STUDENT	Nguyễn Cao Bách
e93a81a7-3da2-4acf-8307-a2ed10d734bd	C4	2011-07-10	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_khanhdg_100711	STUDENT	Đặng Gia Khánh
f0532cf4-7486-4496-83fc-f7040d72459c	C4	2010-02-18	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_trongnp_180210	STUDENT	Nguyễn Phú Trọng
891d6825-d631-4a8b-947c-6844f077706d	C1	2015-11-09	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_sonhm_091112	STUDENT	Hoàng Minh Sơn
0a289f09-52b3-42d8-948f-c3575451366d	C6	2006-07-21	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_nhidy_210706	STUDENT	Đặng Yến Nhi
215a2903-25ef-4fc8-a1bf-c97206eddf54	C8	2016-09-01	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Đồng Xuân Bách
262b15ac-d4ee-4088-96bb-e36f2096d77e	C1	2013-05-20	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0963226241	ACTIVE	\N	HV_quynhkt_200513	STUDENT	Khổng Tú Quỳnh
2b914d10-71a2-4b11-b1f8-65973fd1217d	C1	2008-03-24	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_ducvh_240308	STUDENT	Vũ Hữu Đức
32482e3c-6c10-46ac-80ad-1c318825a8ce	D1	2013-12-11	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_anhpb_111213	STUDENT	Hoàng Phạm Bình An
3435ae4c-50c9-4bc8-9c24-a21699e2ba80	C2	2012-10-18	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_quangdm_181012	STUDENT	Đỗ Minh Quang
359283fb-b742-47ca-b219-58735a88197d	D1	2015-03-25	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0945828787	ACTIVE	\N	HV_anhtn_250315	STUDENT	Trần Nam Anh
3c96fbc2-d304-46de-91b9-472f082239de	D1	2013-11-28	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_anhpnq_281113	STUDENT	Phạm Nguyễn Quỳnh Anh
437f5730-eb1b-4457-9ce7-2a8f73ce1718	D1	2012-01-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_thuy(1)mp_060112	STUDENT	Mai Phương Thúy
4434f3d2-2fd0-408a-ba73-c9ebe9a37a4e	C1	2014-04-21	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_tunda_210413	STUDENT	Nguyễn Đức Anh Tú
44fa5bdd-396f-4caf-b70c-24855268fcf7	D1	2014-05-03	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_anhmx_030514	STUDENT	Mai Xuân Anh
511725f1-06ae-45df-a13a-ef95ae8bb094	C4	2010-11-25	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_hungvds_251110	STUDENT	Vũ Dương Sỹ Hưng
56661186-9275-4d65-82bf-e9fc3b1f4ed9	C4	2011-10-27	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_hatk_271011	STUDENT	Trần Khánh Hà
56ce5cc9-7c04-4923-b91e-ecfbc90750ac	C8	2011-08-21	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Nguyễn Ngọc Viên Vỹ
5ac5f674-d085-44d0-bd8f-a8b2a3304495	C7	2010-10-02	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_lamtbs_021010	STUDENT	Trịnh Bá Sơn Lâm
5e9202e3-b4c9-43ce-8136-7a6676fb6585	C8	2008-04-15	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_datdt_150408	STUDENT	Đỗ Tiến Đạt
5f4e5c65-3320-483b-b7dd-ce20e40b34d3	D1	2014-01-11	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_namdn_110114	STUDENT	Đàm Nhật Nam
62ea865a-c845-4464-a55b-cef8abb19dee	C6	2014-12-23	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_datnt_231214	STUDENT	Nguyễn Thành Đạt
6dee475e-c21b-47dd-8e7d-ff2836bd202b	C7	2012-02-25	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_hadt_250212	STUDENT	Đỗ Thu Hà
75729029-196a-48cb-b296-a23e40abd82e	C1	2014-09-30	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0977810111	ACTIVE	\N	HV_minhtt_300914	STUDENT	Trương Tuệ Minh
7b0a9f71-6691-4b37-9a96-232b50fd050e	C5	2016-02-22	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_minhtqt_220216	STUDENT	Trần Quang Tuệ Minh
87b8668d-3dd5-49af-aafc-b3050d7967ca	C3	2013-04-11	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_hoangnd_110413	STUDENT	Nguyễn Đức Hoàng
897c49e9-84df-408a-97ae-82f89ab835a8	D1	2012-07-08	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_namph_080712	STUDENT	Phạm Hoàng Nam
9180cc2b-4c6a-4d2f-b41f-3928f3b0cef5	C1	2013-02-04	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_linhdvb_040213	STUDENT	Đặng Vũ Bảo Linh
92227157-3db4-491e-ba7e-f4f3efb8f123	C7	2015-11-11	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_lamnlt_111115	STUDENT	Nguyễn Lê Tùng Lâm
9c230429-9c43-4f49-917a-6d829ce5e07b	C3	2014-01-15	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_vynn_150114	STUDENT	Nguyễn Nhật Vy
ab2cd57a-390e-4125-9e51-0c0a8db82483	C4	2015-10-23	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_nhidl_251015	STUDENT	Đỗ Linh Nhi
bfa3d344-2c52-4545-9be6-cbb9442a8968	C1	2013-12-29	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0986720468	ACTIVE	\N	HV_loikt_291213	STUDENT	Kiều Thắng Lợi
c3af8ea0-c471-46be-989e-553dc0d484f8	C8	2012-11-08	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Đỗ Phùng Ngọc Linh
c41e8c3a-041a-42b9-96a0-342d6b467a98	C7	2014-03-12	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Nguyễn Thái Hoàng Lâm
c5a39ac8-5a02-4c32-9aab-f1f2205880d8	C8	2015-05-16	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Phan Quốc Bảo
d27b7058-9593-4b74-8187-07ba666c80ab	C7	2014-01-07	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0915252117	DEACTIVATED	\N	HV_trungnh_070114	STUDENT	Nguyễn Hà Trung
d7cb65a1-713b-49d9-9764-ff198e3108c8	D2	2011-04-12	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_hungcd_120411	STUDENT	Chu Đình Hùng
da84816b-d60f-49c7-8cc5-facfc23bfb29	C8	2009-02-10	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Phạm Ngọc Châu
da9905a4-6cf3-4e39-95aa-91ebc5cdaf5f	C4	2014-08-04	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_thanhnn_040814	STUDENT	Nguyễn Ngọc Thanh
edc7827b-4162-43e7-9cba-9dda8508fcc8	C1	2016-01-17	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0986935909	ACTIVE	\N	HV_ducht_170116	STUDENT	Hoàng Thế Đức
1f4c3dd0-121e-4f50-88c3-0e9966b0533a	C8	2016-10-01	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Đỗ Minh Đức
ee7de281-1d5a-4aa5-b1df-b0ec7b8aff29	D1	2009-05-02	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0902052009	ACTIVE	\N	HV_hoangdbl_020509	STUDENT	Đinh Bá Lê Hoàng
f1b88d8e-5dcc-420f-85ba-4edd4c3a5f54	C8	2016-09-16	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Nghiêm Tuấn Đạt
f5dd6619-a67d-43ab-bc49-f59162f94dcc	C6	2017-02-15	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0904328998	DEACTIVATED	\N	HV_datcvt_010817	STUDENT	Cao Văn Thành Đạt
fd212e36-04b6-4c3d-93ca-a8cd8aa4ff0c	D1	2013-10-29	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_andp_291013	STUDENT	Đoàn Phúc An
01141304-31da-45ad-a95f-ebbbec456c0e	C9	2016-08-18	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0962784566	ACTIVE	\N	HV_danpnt_180816	STUDENT	Phạm Ngọc Tâm Đan
23c99f92-4e89-4bc0-a286-3cb158683c16	C7	2008-05-04	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Phan Gia Bảo
1ad18027-0622-4aa0-b80f-db7965dd3057	C3	2010-07-30	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_nganhnk_300710	STUDENT	Hoàng Ngọc Kim Ngân
285e32ff-eb31-446a-ad0b-17bfcffdcbc8	C8	2012-01-24	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0978986509	DEACTIVATED	\N		STUDENT	Hoàng Bảo Nguyên
2ae1cc72-bcd4-4783-9e1e-951392de7ffc	C6	2012-01-04	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_tungnt_040112	STUDENT	Nguyễn Thanh Tùng
2b3eac67-6225-479d-b51d-fa0c3558092e	D1	2013-09-13	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_nganhb_130913	STUDENT	Hoàng Bảo Ngân
320a392a-b1f8-4f93-a0ee-e213ae6f5b36	C3	2015-11-27	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_minh1th_271115	STUDENT	Tống Hải Minh
3b4435e0-e2ac-4669-aca5-5e1bc5b76713	D1	2006-02-12	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_linhnn_120206	STUDENT	Nguyễn Ngọc Linh
478aea7b-4f03-45e9-9447-2546fee74b3a	C8	2005-07-08	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Đỗ Thị Minh Phúc
483af7ae-90ab-48a9-84f3-df7d886e4afd	C3	2016-11-08	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_anhtpm_081116	STUDENT	Trần Phạm Mai Anh
53ac3d84-6a8c-4377-8764-9eae958ee89c	C5	2016-06-07	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0904310589	DEACTIVATED	\N	HV_antk_070616	STUDENT	Trần Khánh An
559476a2-3933-4a72-90d2-6fd972806a01	C4	2012-08-24	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0904324419	DEACTIVATED	\N	HV_linhtp_240812	STUDENT	Tống Phương Linh
5c490738-ae28-4520-99e2-96f7983758cc	C3	2016-05-27	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0912755175	ACTIVE	\N	HV_phongln_270516	STUDENT	Lê Như Phong
5cc73581-37f6-41f0-b47f-0aab2cdfdbfe	C4	2009-08-17	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0977348969	DEACTIVATED	\N	HV_huongndm_170809	STUDENT	Nguyễn Đỗ Minh Hương
63db3e8c-d448-46a5-94b7-6e69cc456673	C4	2005-07-07	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_hieunm_070705	STUDENT	Nguyễn Minh Hiếu
6eb5ff6e-264f-4f43-9b41-196ba7cb4dc9	C8	2017-06-12	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Trần Thu Thảo
73ae39be-df77-4ce9-830d-965d62e649fa	C1	2015-11-27	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_trieuth_271115	STUDENT	Tống Hải Triều
73c2e92b-df45-4e1c-b428-5373f008309d	C8	2014-07-08	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Dương Minh Thành
7481ab2e-945b-4b79-976b-7d05c86bd21f	C6	2012-02-13	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0912268204	DEACTIVATED	\N	HV_hungnh_130212	STUDENT	Nguyễn Hữu Hùng
7dde5b34-b961-41d7-aa7e-0f90d705de62	C6	2013-10-02	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0972971286	DEACTIVATED	\N	HV_phuongvh_021013	STUDENT	Vũ Hà Phương
82739116-d01a-4934-b7c1-502cf3fe25f7	C5	2013-12-27	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0936286686	DEACTIVATED	\N	HV_annb_271213	STUDENT	Nguyễn Bảo An
86c9fa13-729e-411f-b36a-308277ecf7a0	C6	2012-10-16	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0988393588	DEACTIVATED	\N	HV_giangnt_161012	STUDENT	Nguyễn Tuệ Giang
963b9b5b-e676-46bb-9b29-52a9a1589e5b	C8	2015-05-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Nguyễn Đức Duy
a62a0b92-5cf7-4c4e-8db8-8b37688644cc	C7	2012-11-12	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0912716741	DEACTIVATED	\N		STUDENT	Nguyễn Đức Lộc
c3ca6e99-4656-44c6-85c6-a52909af364b	C2	2011-04-30	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_thaodp_300411	STUDENT	Đỗ Phương Thảo
cb2d193b-971b-40c7-9f67-bc09b21e231d	D1	2012-09-13	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_chaunm_130912	STUDENT	Nguyễn Minh Châu
cbf0d709-8d11-4003-b77b-e0342a29b5d7	C8	2015-11-20	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Trần Khánh Vy
d801d2a1-8981-4910-a9f7-bdeca564d5bb	C8	2014-09-03	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Nguyễn Nhã Vy
d8d3d488-f3a6-47f1-bb41-74e72cfb2a60	C8	2015-11-27	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Lê Thanh Hà
d957e043-43fe-49be-9f57-5dc079b1c7f6	C1	2016-04-05	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_dungdc_040516	STUDENT	Đinh Chí Dũng
da149da3-2f41-465d-a45d-4bdbc68ea5c7	C8	2015-07-14	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Lê Minh Phúc
dec2f031-4c35-462c-ab58-81e3bcafff69	D1	2016-08-10	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_dungnt_100816	STUDENT	Ngô Trí Dũng
e59764b3-7f7e-4d88-ba27-112220fdbcd4	C3	1905-07-07	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Nguyễn Văn Vĩnh
e7e15420-34cc-4428-8361-2d3019c389e2	C3	2006-08-03	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_datdv_030806	STUDENT	Đỗ Việt Đạt
f29a0f4e-4e49-429c-a5c8-90a0f82241df	C4	2017-10-27	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0947106188	ACTIVE	\N	HV_kiennt_271017	STUDENT	Nguyễn Trung Kiên
fa64a57a-25f8-4666-81dd-1a3a9384534c	C3	2009-11-08	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0946398998	DEACTIVATED	\N	HV_vydp_081109	STUDENT	Đào Phương Vy
feb02c8a-2d87-48b4-954c-eb0093928b22	C4	2012-09-18	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0974386326	DEACTIVATED	\N	HV_giangdh_180912	STUDENT	Đỗ Hương Giang
feeeda94-c05b-44f1-8a2b-dfcb97645f9f	C3	2011-01-11	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_nhidp_110111	STUDENT	Đỗ Phương Nhi
fef6fed1-e5d1-44c7-9b2b-070c983a60e4	C4	2010-01-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0979708387	ACTIVE	\N	HV_cuongvm_010610	STUDENT	Vũ Minh Cường
ff1d8f55-063f-4054-99f6-578c14f925d9	C5	2011-05-25	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0936286686	DEACTIVATED	\N	HV_anhndp_250511	STUDENT	Nguyễn Đặng Phương Anh
0ed51635-1a12-4bec-a859-f38f10852f93	C1	2012-01-02	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0977029090	ACTIVE	\N	HV_chaupnk_010212	STUDENT	Phạm Ngọc Khánh Châu
01191fac-bb91-44a1-820d-6569191b2d65	C7	2014-02-26	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_chidy_260214	STUDENT	Đỗ Yến Chi
15846a2a-330f-4ab9-ad60-609c247ee8c6	C6	2013-12-01	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0983169258	DEACTIVATED	\N	HV_cuongnh_011213	STUDENT	Nguyễn Hữu Cường
0e5f4b1a-0ea2-40f2-b3d3-0a4f7c909dff	C4	2016-11-15	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_anhnt_151116	STUDENT	Nguyễn Tuấn Anh
191032bf-4aae-4795-adec-6b711d3f20e2	C8	2014-08-28	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0987286987	DEACTIVATED	\N		STUDENT	Trần Tuệ Như
2cf9c7c4-eb20-453e-a6d0-9f20d19a3f13	C6	2011-09-24	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_phong(1)nh_240911	STUDENT	Nguyễn Hải Phong
3b5f7bd8-3393-4d43-a13c-07f6c737a75b	C3	2012-12-14	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0986990907	ACTIVE	\N	HV_khangdm_141212	STUDENT	Đỗ Minh Khang
3c13fa7b-c7bf-4cc9-9083-2a7ddd4cda74	C10	2017-11-15	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N		STUDENT	Hoàng Phạm Đức Huy
3c288620-c7c3-4d3e-be88-204de84ea753	C4	2012-09-08	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_longnm_090812	STUDENT	Nguyễn Minh Long
3e13ca9d-e1c1-4fba-a68f-6d74039295bb	C3	2016-03-28	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0901242111	ACTIVE	\N	HV_anhbh_280316	STUDENT	Bùi Hùng Anh
423c9d7e-a9a0-4083-88c1-3ab2068d3ec4	C8	2014-10-20	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0917733883	DEACTIVATED	\N		STUDENT	Đinh Đức Phát
427fdb9d-4442-45e5-841f-146650d078ce	C8	2016-06-21	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Trần Tuệ Lâm
435a22cf-29d9-41a4-9827-e6a00fb76181	C6	2015-01-18	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_hiennm_180115	STUDENT	Nguyễn Minh Hiển
4674702d-4ddd-4acd-bc4d-49704b0d2eea	C3	2016-08-23	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0948141686	ACTIVE	\N	HV_mypvt_230816	STUDENT	Phạm Vũ Trà My
48b0ff3b-0faa-407c-b463-870364fa9f51	C8	2018-05-19	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Nguyễn Công Gia Khánh
55f28eb3-5f7b-45c4-bd22-8f4199cd83e3	C4	2016-09-02	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_quangnd_020916	STUDENT	Nguyễn Đức Quang
6e68b712-ea72-4e80-aed7-33ec73777f00	C5	2014-11-08	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_linhhp_110814	STUDENT	Hoàng Phương Linh
6ef4c881-0a80-4cf0-a930-a2efcf2720f6	C8	2014-10-05	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Đỗ Tường Vũ
76ae0bb8-5b33-4059-a658-43fdaf54c93a	C5	2015-02-05	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_huytg_050215	STUDENT	Tưởng Gia Huy
76e94fdc-24b1-438b-af3b-4713308f2582	C7	2015-11-15	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_sontm_151115	STUDENT	Trần Minh Sơn
7d227cff-c67c-4827-8644-0fe8d8acaf4e	C8	2010-11-05	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0977599129	DEACTIVATED	\N		STUDENT	Phạm Đức Minh
85eeb735-a5b9-4107-bf8d-164dcf5271ef	C8	2011-12-11	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Nguyễn Ngọc Bảo Trâm
88ed476e-a918-463c-9dd8-f428e539044c	C8	2014-01-18	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0945000485	DEACTIVATED	\N		STUDENT	Nguyễn Tuệ Lâm
8b0131ba-190c-4f24-9683-b11832e56198	C3	2012-12-26	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0989488610	ACTIVE	\N	HV_huyddm_261212	STUDENT	Đỗ Đoàn Minh Huy
92c4650b-94bd-4d69-b876-32b9efb9aab5	C7	2014-11-23	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0936359997	DEACTIVATED	\N	HV_minhnhn_231114	STUDENT	Nguyễn Hoàng Nhật Minh
993f960c-9523-43a2-bc5f-b143cf40d162	C8	2014-10-29	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0375958668	DEACTIVATED	\N		STUDENT	Hoàng Minh Khang
99c6e1a9-04b5-46a9-a3f6-69a40225d6e9	C8	2016-01-22	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_baodg_221116	STUDENT	Đỗ Gia Bảo
9aae40a1-4e4c-4f4f-8795-4399baae7cd1	C5	2013-10-12	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0907816969	ACTIVE	\N	HV_thuccx_121013	STUDENT	Cù Xuân Thực
9b320b38-eb04-4fe2-be66-7d0d6698d704	C1	2014-12-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_baonn_061214	STUDENT	Nguyễn Nguyên Bảo
a92c93f2-8220-4141-9b54-f45587e872ca	C5	2016-06-20	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0976737625	ACTIVE	\N	HV_giangh_200616	STUDENT	Hoàng Giang
ab5b14f7-b2d9-4bbf-baf8-38a400ae240c	C3	2011-02-09	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_chitdl_090211	STUDENT	Trần Đỗ Linh Chi
b2b686ea-c32d-4903-89ae-dcbe96ae19bf	C3	2012-12-07	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0976737625	ACTIVE	\N	HV_gianght_071212	STUDENT	Hoàng Trường Giang
b52ba8b8-b926-42b9-a9e7-bcb3589258de	C5	2017-06-11	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_bachvh_110617	STUDENT	Vũ Hải Bách
c1489fef-b3f0-4be3-afee-84b9f843cb12	C8	2016-08-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Lê Mạnh Trường
c68ec79e-920c-419c-ba99-24087350446e	C5	2011-02-15	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_nguyendt_150211	STUDENT	Dương Thảo Nguyên
cc5fd590-6804-4155-bc6c-a06fbea44031	C7	2012-12-04	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Kiều Trúc Linh
df1589d7-89b4-42e2-a285-fea965175f8b	C8	2015-03-17	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Đặng Minh Dũng
cd588616-fca9-4675-aa18-d6a498949134	C3	2009-09-16	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0975112308	ACTIVE	\N	HV_thaonht_160909	STUDENT	Nguyễn Hữu Thu Thảo
d633c80e-63d0-488e-87fc-f45e0b8f69af	C7	2012-12-08	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0352047896	ACTIVE	\N	HV_khangtm_081212	STUDENT	Trần Minh Khang
ddcdcb72-7636-4d50-a18b-314bfe57af82	C8	2015-08-15	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Lê Gia Hưng
e6badef9-3fdd-4752-aedb-92c49803d171	C7	2013-11-14	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_tramnb_141113	STUDENT	Nguyễn Bảo Trâm
ecdd3bee-0667-4905-8396-225192c7f53c	C8	2015-12-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Phan Khải Trường
0713147f-5b81-4c5d-8213-3bf7f96ee375	C5	2015-05-11	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_anhnh_110515	STUDENT	Ngô Hoàng Anh
07f97642-909e-41d7-ac46-8f5021e28365	C8	2014-11-12	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0989488610	DEACTIVATED	\N		STUDENT	Đỗ Đoàn Diệu Chi
1fd7205f-7f53-4976-9940-15b67e145648	C8	2011-06-23	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0978349433	DEACTIVATED	\N		STUDENT	Lê Gia Hưng
2ad143e8-2c53-4649-8f52-92692924b118	C8	2016-09-24	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0978124799	DEACTIVATED	\N		STUDENT	Nguyễn Thành Phong
35494bc0-03e1-46eb-8558-5c49ee42a4f2	C7	2016-11-03	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0985501363	DEACTIVATED	\N	HV_huonglq_031116	STUDENT	Lê Quỳnh Hương
3883f5c5-5d1e-497b-9081-3ecb38abe02c	C8	2018-04-26	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0366302468	DEACTIVATED	\N		STUDENT	Dương Minh Duy
425892ee-572f-4fa1-90b3-765e9ce02e43	C8	2017-06-13	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0989179143	ACTIVE	\N	HV_quanpm_130617	STUDENT	Phạm Minh Quân
441e5483-6ef6-4507-a325-ace69f1ca08c	C8	2016-12-01	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0968711792	DEACTIVATED	\N		STUDENT	Tạ Bảo Nam
48b3a46a-d9a2-4fd2-b519-22f4b9c3813f	C8	2014-06-30	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0983536868	DEACTIVATED	\N		STUDENT	Nguyễn Hoàng Dũng
54713dcf-1df6-44ca-8233-254fd1bd541d	C5	2012-01-24	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0973318629	ACTIVE	\N	HV_hungnx_240112	STUDENT	Nguyễn Xuân Hùng
6364fbfe-8c1f-4c9f-b9d5-951b1ea0db0e	C8	2018-02-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0947600035	DEACTIVATED	\N		STUDENT	Lương Cao Minh Quân
63bd9f18-913c-4d05-8f69-01a0accc18a1	C8	2017-08-02	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0964068181	DEACTIVATED	\N		STUDENT	Nguyễn Anh Đức
63ea6d32-391c-4fc9-b1b0-c3bd2099f5b3	C8	2017-10-20	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0879852555	DEACTIVATED	\N		STUDENT	Trần Bảo Anh
6d1340f2-d4d8-4474-83f2-4cc06e4e3695	C8	2018-01-21	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0904729827	ACTIVE	\N	HV_khoilm_210118	STUDENT	Lê Minh Khôi
73466299-2d23-4d0a-a60e-e8a33fcc872c	C5	2014-04-13	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0979721150	ACTIVE	\N	HV_quantm_130414	STUDENT	Trần Minh Quân
73edf14c-e565-4ad3-b80a-ac9c864b2d7b	C5	2016-05-19	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0973110587	ACTIVE	\N	HV_nguyentb_190516	STUDENT	Trần Bá Nguyên
7b9bc9b2-2500-4626-8162-a497d6d9cf49	C10	2015-02-04	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Phạm Bình Minh
7c3133a4-965b-4bb5-b9db-1eb53b5bf293	C8	2006-11-28	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Chu Việt Hoàng
8277c135-a500-427d-bf5f-4ffa192fc81b	C8	2006-06-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0977625691	DEACTIVATED	\N		STUDENT	Nguyễn Đắc Tùng
890c07ef-348b-4fc9-b39e-221b0345e49a	C6	2013-11-12	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0962784566	ACTIVE	\N	HV_hienpnl_121113	STUDENT	Phạm Ngọc Linh Hiền
8e97043b-1643-4609-a765-1a4e7ca15038	C8	2017-02-13	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Nguyễn Đình Hiếu
90a4725d-c7ab-4aef-a2c2-e969906bd0e2	C8	2015-03-08	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Phạm Gia Huy
96d6922d-bebe-46b0-a908-de8c9623a7c9	C5	2016-06-12	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_dungmt_120616	STUDENT	Mai Trí Dũng
99303815-6db3-44b5-a7fc-ea06880a5f9e	C8	2016-03-04	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0915246981	ACTIVE	\N	HV_nhitd_040316	STUDENT	Trần Diệp Nhi
a2a1324a-614e-4b30-9fe6-4fb649c018e1	C8	2012-07-30	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0968763993	ACTIVE	\N	HV_anndt_300712	STUDENT	Nguyễn Đức Thái An
a4e5b268-6846-43df-b946-890e16c6eae0	C8	2018-11-26	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0904581284	ACTIVE	\N	HV_tuna_261118	STUDENT	Nguyễn Anh Tú
bbf533ff-06d6-40ac-ae19-38f81e22b22d	C10	2015-09-16	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Nguyễn Đức Mạnh
bd35cbc3-b1a3-4903-954c-61ee93f902e2	C5	2013-01-12	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_quandh_120113	STUDENT	Đinh Hoàng Quân
c3aadf4a-ad15-49a9-8c8b-96a2189592ec	C8	2009-06-02	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0985888326	DEACTIVATED	\N		STUDENT	Hà Minh Sơn
c4b30f07-ecd6-4af6-953d-d1d9123a580c	C8	2016-04-24	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0947266627	ACTIVE	\N	HV_anhvt_240416	STUDENT	Vũ Tùng Anh
d8805596-efea-41e2-8ad4-adbaa74316f1	C8	2017-09-04	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0389915015	DEACTIVATED	\N		STUDENT	Vũ Tuấn Phong
e3985e75-e935-4a8a-a8ba-2425921361bc	C5	2011-01-12	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_minhdq_120111	STUDENT	Đỗ Quang Minh
d8bad19c-b6bb-4eb6-aa7b-1f4e97770b6d	C8	2017-11-19	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0947266627	ACTIVE	\N	HV_lamvt_191117	STUDENT	Vũ Tùng Lâm
1b81bff6-28b6-45c7-97f1-e14e1469db36	C8	2009-03-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0903213740	ACTIVE	\N	HV_minhvt_060309	STUDENT	Vũ Tuấn Minh
e505399c-2326-4f4d-85b6-c81c7129f7c8	C8	2009-08-04	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_tungns_040809	STUDENT	Nguyễn Sơn Tùng
f5fccf59-9367-4557-84cf-1042aefa8bbd	C8	2018-11-07	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_chidt_071118	STUDENT	Đoàn Thùy Chi
fad11b73-01a1-4302-a81f-9ec3eaa397d8	C5	2016-01-28	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_duynm_280116	STUDENT	Nguyễn Minh Duy
ecd85857-601f-4fed-ac72-007474c4af3a	C8	2012-06-08	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0972486583	DEACTIVATED	\N		STUDENT	Daniil Vũ Kotelenko
f16f4d05-a964-425e-a844-4c7bef2c18b9	C8	2013-12-09	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Đỗ Minh Trí
fa0c910e-3b65-4614-b4c0-306a1e1ae9c6	C5	2014-02-07	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0388666525	ACTIVE	\N	HV_anhnd_070214	STUDENT	Nguyễn Duy Anh
f55cfcfa-c55a-4731-a416-9bb483c7a14b	C10	2014-11-30	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N		STUDENT	Nguyễn Công Huy Minh
021939b5-e60a-4677-bee7-fea21ed050a3	C1	2015-09-24	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0977244669	DEACTIVATED	\N	HV_quangplv_240915	STUDENT	Phạm Lê Vinh Quang
1fac8665-c1d8-4c74-a08e-c6a38d622c0d	C8	2014-12-21	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0987911557	DEACTIVATED	\N		STUDENT	Trần Bá Hoàng Minh
1ee52bb6-029b-4232-8fdc-a813c1413bad	C9	2019-03-10	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0961166555	ACTIVE	\N	HV_khoinva_100319	STUDENT	Nguyễn Việt Anh Khôi
204c73ac-73e8-4b31-9c28-f30d9f46fc24	C10	2013-06-12	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0988001790	DEACTIVATED	\N		STUDENT	Vũ Long Chuẩn
25c2baab-08bf-4e81-8c4a-9f2f2c519167	C9	2013-08-10	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0982683696	DEACTIVATED	\N		STUDENT	Đỗ Trung Phong
27ff919c-0705-460d-a837-85285507a3a0	C10	2019-04-12	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0339459994	ACTIVE	\N		STUDENT	Lê Xuân Trọng
28b9dda7-1c1d-46fd-873a-e1cef00b62cb	C8	2013-11-29	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0904316407	ACTIVE	\N	HV_nguyentn_291113	STUDENT	Trương Ngọc Nguyên
2bf6a5ce-4cab-478d-aa80-0ca0cf1281ce	C10	2012-02-15	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Vũ Hải Nam
2d1a514b-b311-48d0-a0b9-a87133dc5ec8	C10	2013-11-15	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N		STUDENT	Nguyễn Phúc Bình An
2f269ae3-996e-4725-8478-74088166814f	C9	2016-12-10	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0973471988	ACTIVE	\N	HV_tungbd_101216	STUDENT	Bùi Đăng Tùng
313bdf2f-260d-447e-85d5-c32722132064	C8	2016-12-04	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0916505456	ACTIVE	\N	HV_anhhv_041216	STUDENT	Hoàng Vân Anh
37a7dead-5df1-41b6-b0aa-f38c568427cc	C8	2013-08-22	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_lamvt_220813	STUDENT	Vũ Trúc Lâm
3973defe-f4d0-45cf-9513-57340600cb21	C8	2013-02-03	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0983183225	ACTIVE	\N	HV_giangnt_030213	STUDENT	Nguyễn Trường Giang
451ef2bc-9895-4276-b442-bf575f83ed47	C9	2016-04-21	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0972037460	ACTIVE	\N	HV_lamgh_210414	STUDENT	Giang Hoàng Lâm
496d5438-7706-4be9-8bfe-a8b6025fe401	C8	2012-05-29	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_namth_290512	STUDENT	Trần Hoàng Nam
4b7f80da-be00-46e4-9518-463a415095c1	C9	2014-12-28	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0912995833	ACTIVE	\N	HV_giapdh_281214	STUDENT	Đinh Hoàng Giáp
4bd4a191-268e-4609-a573-cb848202fdc8	C10	2016-12-23	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0963252509	DEACTIVATED	\N		STUDENT	Nguyễn Minh Khang
4fdb869a-089a-43d7-bcfa-45e94a0c0ca6	C10	2019-12-27	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0904968086	ACTIVE	\N		STUDENT	Nguyễn Gia Bách
51f77fd3-26e7-4ea0-9c98-d7e6747ff8cf	C10	2016-11-23	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0904707671	ACTIVE	\N	HV_phongnt_231116	STUDENT	Nguyễn Thành Phong
538af249-b841-46cc-95dc-67763bd27d3a	C9	2016-12-10	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0973471988	ACTIVE	\N	HV_bachbd_101216	STUDENT	Bùi Đăng Bách
54b87db8-715e-4243-8a0b-22eefc634134	C9	2019-07-05	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0977499772	ACTIVE	\N	HV_vylt_050719	STUDENT	Lê Tường Vy
5ba9705b-b718-4139-97b8-830bbc4833c8	C9	2009-07-28	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0326244289	ACTIVE	\N	HV_mydh_280709	STUDENT	Đặng Hà My
64ea9d45-b6c9-486d-b4f2-8a6939169247	C10	2013-01-01	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0912073497	DEACTIVATED	\N		STUDENT	Lê Phạm Khánh Dư
69bfd67e-be19-43f6-9624-0239a154252a	C10	2018-08-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0914080115	DEACTIVATED	\N		STUDENT	Phạm Minh Khôi
6dcbdbee-d0b7-42fa-96a3-a5cc167003a2	C10	2016-10-13	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Nguyễn Bảo Nam
73e7d505-fa7f-449f-8d6d-3c32a05dd572	C8	2013-11-08	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0964339480	DEACTIVATED	\N		STUDENT	Bùi Chí Phúc
7921d71e-9557-43fd-853f-6fb98a68a55b	C10	2018-10-11	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0938220022	DEACTIVATED	\N		STUDENT	Nguyễn Đăng Khuê
80a5ceae-9c1e-4972-b2da-eb09b1b93703	C10	2019-11-05	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0898980511	ACTIVE	\N		STUDENT	Trần Minh Vũ
880b95e9-8d15-4938-8685-32394c1e1011	C10	2019-08-30	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0989696659	ACTIVE	\N		STUDENT	Tạ Khánh Linh
8d41ebcc-3957-4474-b64f-900439632df9	C9	2009-06-10	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0946706468	DEACTIVATED	\N	HV_doanhbd_100609	STUDENT	Bùi Doanh Doanh
9c2b6098-ea79-4bd5-9f88-f6dabc536485	C8	2010-12-30	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0941710483	DEACTIVATED	\N		STUDENT	Chu Khánh Vy
abbfc8bb-305f-4c6a-a669-368d0fd14847	C9	2014-09-14	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0983461517	ACTIVE	\N	HV_anhnnq_140914	STUDENT	Nguyễn Nhật Quang Anh
ec3d51b2-3c6e-4f5a-bfed-e34feb191eab	C10	2010-02-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0989343445	DEACTIVATED	\N		STUDENT	Nguyễn Diệu Linh
f572f21c-aa6d-48d4-b4b7-63fad4be0004	C8	2014-01-02	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0988712035	DEACTIVATED	\N		STUDENT	Nguyễn Sơn Tùng
ae3f7d6e-6226-43fd-bc7f-86a1cc82085e	C9	2018-11-10	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0904316907	ACTIVE	\N	HV_khoitn_101118	STUDENT	Trương Ngọc Khôi
f337e01c-a0af-4607-85d3-5f02a344302a	C9	2015-06-08	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0973249206	ACTIVE	\N	HV_minhpqa_080615	STUDENT	Phạm Quang Anh Minh
b5a8922c-f8aa-4ecb-ac16-1981e6af35ba	C10	2018-12-22	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0364751268	DEACTIVATED	\N		STUDENT	Lê Đình Vũ
1b8cc141-acb6-4181-a0de-a17237402a6a	C9	2013-02-15	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0366199584	ACTIVE	\N	HV_nhungnh_150213	STUDENT	Nguyễn Hồng Nhung
b7fccaa0-0dde-46df-ac13-3c9c98ac787b	C8	2015-05-27	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0932229366	ACTIVE	\N	HV_anhg_270515	STUDENT	Hoàng Gia An
d367ae73-4277-44f6-b970-e50daf957f01	C9	2016-01-10	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0975178689	ACTIVE	\N	HV_phucnh_100116	STUDENT	Nguyễn Hồng Phúc
e2456755-1800-4249-b56c-4722f5e53b65	C8	2011-01-30	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0949182462	DEACTIVATED	\N		STUDENT	Đỗ Thanh Lâm
d58ec2e7-67a9-48bd-bf16-753e6dded014	C8	2011-07-02	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0963610277	DEACTIVATED	\N		STUDENT	Kim Hồ Hạnh Nguyên
12d5a4f9-91c4-40d1-a75c-742fc14a9207	C10	2016-01-01	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Trần Minh Quân
0cfcf5bf-e336-4bdc-b3fd-39e5d147acc1	C10	2012-08-11	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N		STUDENT	An Thanh Trúc
17149d9c-d5fd-48be-92f6-3e3f0d98b7a7	C9	2017-11-01	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0834833959	ACTIVE	\N	HV_mylhk_011117	STUDENT	Lã Hoàng Khánh My
18d4cffb-5756-4eab-a641-6600095e1dc2	C10	2015-01-25	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0963624646	ACTIVE	\N		STUDENT	Hoàng Khánh Quang
20e82b98-fa1c-4a48-8f78-c9544a670548	C9	2017-10-13	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_bachht_131017	STUDENT	Hà Trọng Bách
228bf2ae-58de-409f-b477-b378bb14703d	C9	2004-04-27	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0835649586	ACTIVE	\N	HV_nhatpn_270404	STUDENT	Phạm Ngọc Nhất
23f8e79d-2da3-42c1-b0da-5760c8e3921c	C9	2018-02-16	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_chaudbb_160218	STUDENT	Đào Bùi Bảo Châu
2c925eb5-0652-406f-bccd-17126eb8aef8	D1	2000-10-09	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_namnh_091000	STUDENT	Nguyễn Hưng Nam
34109023-0dcc-405b-b912-35aa81047bde	C9	2017-02-20	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0979206285	ACTIVE	\N	HV_linhnnb_200217	STUDENT	Nguyễn Nhật Bảo Linh
363e2c99-8a9d-46b0-ba5d-f23a4779077a	C10	2016-01-14	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0914071983	ACTIVE	\N		STUDENT	Vũ Đức An
4310861a-d3d7-4aab-be04-eae033980b43	C10	2015-09-14	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0949062369	ACTIVE	\N		STUDENT	Nguyễn Thuý Ngọc
449b5299-6cda-42c0-a659-804ac54f5ac8	C9	2002-10-29	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_trangntq_291002	STUDENT	Nguyễn Thị Quỳnh Trang
4c188215-797a-476f-a294-22501d2b9dc2	C10	2014-10-07	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0982206981	DEACTIVATED	\N		STUDENT	Trần Nam Hùng
521546c9-28e7-40c7-92d8-33b4ff50ac9d	C9	2011-08-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0329751893	ACTIVE	\N	HV_khoand_060811	STUDENT	Nguyễn Đăng Khoa
5a416529-f8ce-45dc-9029-bc29b95d1b1a	C10	2005-11-13	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0866674311	ACTIVE	\N	HV_linhbk_131105	STUDENT	Bùi Khánh Linh
634b7041-4b32-4771-96ea-4185cfe62973	C10	2017-09-07	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0367158907	ACTIVE	\N		STUDENT	Lê Bảo Nam
6584685a-05b4-4a30-917b-27e39a8a68af	C10	2014-07-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0934494660	DEACTIVATED	\N		STUDENT	Nguyễn Hà Hoài Phương
78f2ba79-8c4a-42be-bfae-ef03e5ec2080	C10	2016-08-11	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0934516486	ACTIVE	\N		STUDENT	Phan Lâm Anh
7c058ea1-adb2-4fb3-9dc8-2b069e0edd3c	C10	2010-07-09	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0986594499	DEACTIVATED	\N		STUDENT	Nguyễn Yến Nhi
8057b459-3a04-4026-9130-8a720e75fb10	C10	2007-08-22	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N		STUDENT	Lê Thu Thảo Nguyên
80b4b45e-2e77-4ce9-ac10-776599e856f3	C10	2019-01-30	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Trần Linh Chi
812569fe-e031-4507-8ac8-a0e3ba747ff7	C9	2017-10-28	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_khoabvd_281017	STUDENT	Bùi Vũ Đăng Khoa
846fda1f-56ef-4e95-9926-43cadf2979a9	C10	2014-03-24	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N		STUDENT	Phan Bảo Anh
90a6f301-7dd4-441c-9f11-4200ee8104e2	C10	2018-10-01	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N		STUDENT	Lâm Minh Nhật
9afcce0c-3314-4c9c-833a-1d8b2649cc63	C9	2017-02-03	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_thaoltb_030217	STUDENT	Lê Thị Bích Thảo
9dddf074-3092-45cf-aa68-dac391b9bfc3	C10	2019-12-14	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0328226228	ACTIVE	\N		STUDENT	Trần Minh Anh
a63dd6b9-0a5f-4543-8d6d-504ad7d2dd8f	C10	2013-12-30	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0982206981	DEACTIVATED	\N		STUDENT	Nguyễn Thảo Nhi
a63fa9f2-c4be-4b47-ae47-90699d6eca11	C10	2019-11-09	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N		STUDENT	Nguyễn Anh Vũ
a907336f-a80a-4944-9539-b5442f8748d5	C10	2016-10-07	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0988012322	DEACTIVATED	\N		STUDENT	Đoàn Bảo Hưng
c7aad6b2-9979-4b10-af13-f65b2274849d	C10	2016-04-22	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N		STUDENT	Phan Mai Chi
acc5192c-2a45-4580-a684-820f12c0bdb3	C10	2015-11-29	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N		STUDENT	Nguyễn Đức Hiền
b020a98d-73b1-468a-be1e-db8075cf4312	C8	2002-05-26	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0972295490	ACTIVE	\N	HV_tramntu_260502	STUDENT	Nguyễn Thị Út Trâm
e7f8f298-da7f-4194-9f23-113d95a6779e	C9	2012-03-26	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0904403300	ACTIVE	\N	HV_anhbt_260312	STUDENT	Bùi Tường Anh
e58df9b4-3743-4bc6-bd3a-969ceceabdb1	C10	2019-12-16	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0967088468	ACTIVE	\N	HV_samnhl_161219	STUDENT	Nguyễn Hà Linh Sam
ffcc1c59-cbd1-406f-aae8-3d714c3f64a9	C9	2014-05-30	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0983471756	ACTIVE	\N	HV_huyng_300514	STUDENT	Nguyễn Gia Huy
08fe7e7e-6c61-4363-ad0b-701dd5aaf017	C10	2020-05-13	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0986594499	DEACTIVATED	\N		STUDENT	Trần Hạo Lương
bb6b4d05-621f-4169-9d58-6e42c0a59692	C9	2017-06-08	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_binhnh_080617	STUDENT	Nguyễn Hải Bình
e4ce83e0-e8f1-432c-8a06-45e017002a3f	C10	2010-03-08	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0947600035	DEACTIVATED	\N		STUDENT	Lương Cao Hạnh Linh
e8b1e58f-4631-43a9-8bd3-bccd60e4d18f	C10	2013-08-27	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0979708387	ACTIVE	\N		STUDENT	Vũ Minh Phúc
ef401bc0-73db-4ba7-bf82-76594ba9835b	C10	2018-05-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N		STUDENT	Phan Bá Duy
f652dc86-29e4-4e90-9d05-13fbd0e3620c	C10	2007-12-02	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0988438881	DEACTIVATED	\N		STUDENT	Đào Ngọc Tùng
f9fdee87-4f80-43f1-bbfe-db18abdfebc1	C10	2016-10-21	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0983611459	ACTIVE	\N		STUDENT	Đỗ Minh Tùng
07bd0952-f428-485a-8754-efb35d34a2bd	C10	2020-01-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0903462780	ACTIVE	\N		STUDENT	Nguyễn Tất Minh Khôi
0e4574d4-c90b-4d5f-98a9-f6c261e51d74	D1	2009-07-29	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_nguyennk_290709	STUDENT	Ngô Khải Nguyên
13b016ac-beb3-452c-a13a-1a57c66ecf52	C8	2013-02-26	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_anhnvc_260213	STUDENT	Nguyễn Vũ Châu Anh
1547a2b7-99ab-49ef-abdf-3a19393b5934	C6	2012-01-04	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_bachnh_040112	STUDENT	Nguyễn Hoàng Bách
17af1ee7-6ee2-4475-9a14-618b0e0f2889	C7	2014-07-12	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_dungnq_120714	STUDENT	Nguyễn Quang Dũng
1a3c0323-eee7-43fd-a7cd-03867cff5e77	C8	2014-12-07	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Vũ Minh Đức
2655fbb4-aa36-463b-8bd8-a0c68280ab41	D1	2010-07-29	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_anhvn_290710	STUDENT	Vũ Ngọc Ánh
c418966a-eeae-45ac-97c3-31fb23f688a4	C8	2016-01-05	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Trịnh Xuân Bách
6478458b-f5e1-487e-91e7-d3911e4d423b	C1	2013-11-28	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_huyvn_281113	STUDENT	Vũ Nhật Huy
f2bbb2ab-3f1f-4cd4-b0e8-0ab1d7740038	C6	2009-02-26	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_chitht_260209	STUDENT	Trần Hoàng Tuệ Chi
64ffadb2-0987-4d90-bed8-5be05e2a1949	C3	2013-03-26	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0339459994	ACTIVE	\N	HV_sanglt_260313	STUDENT	Lê Tấn Sang
ddc05fb2-4a3c-45c8-8eec-e9c16cda3ef7	C2	2011-06-11	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_nganht_110611	STUDENT	Hà Thanh Ngân
42a8300b-bd95-4713-b2a6-6e721f81a1d6	D2	2012-06-17	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_chitq_170612	STUDENT	Trương Quỳnh Chi
c768b8ac-a2f1-4773-884b-12d8d90bcf7c	C10	2012-05-17	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0989885680	ACTIVE	\N		STUDENT	Nguyễn Minh Nghị
c13babaf-a30f-43a9-89f8-2a04f314262d	C10	2013-02-25	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0906266680	ACTIVE	\N		STUDENT	Đàm Minh Châu
8cc96b05-8c26-4e93-8191-eaa046349a4e	C1	2015-02-08	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_ducnt_080215	STUDENT	Nguyễn Trung Đức
75398d13-9231-4022-9b15-171c1d150bae	C8	2014-10-02	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Nguyễn Ngọc Diệp
a7a2d5fd-fe64-46f7-97a9-42ce685815fd	C4	2014-10-22	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_anhphc_221014	STUDENT	Phan Hà Châu Anh
46449bfe-ca8c-42be-907d-f83db596319e	C5	2018-04-10	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_longdm_100418	STUDENT	Đào Minh Long
475400c5-b5fe-4661-a307-0c0c90a8bd34	C8	2013-11-18	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Trần Minh Anh
525c6226-9a9f-43b3-84e8-6bb4572df8a0	C6	2012-11-19	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_hoangvt_191112	STUDENT	Vũ Trọng Hoàng
568ec215-dc6e-4e1e-905f-dd4d01f212d2	C10	2017-05-28	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0966835158	ACTIVE	\N		STUDENT	Vũ Phương Linh
5b97d58b-58ad-4481-82d3-b6eb4c684ca6	C10	2007-07-19	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N		STUDENT	Lê Thanh Huyền
66a69113-1e6f-4c4b-9629-502c93057976	C8	2011-11-14	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_baopd_141111	STUDENT	Phan Duy Bảo
66c58d2f-5882-489d-91c7-3cbccbab2a97	C10	2005-10-24	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N		STUDENT	Bàng Nguyên Phong
6ba5f279-6da0-4e68-94d8-f32e6c5c7cc5	C5	2006-06-05	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_giangnth_050606	STUDENT	Nguyễn Thị Hoàng Giang
79428096-dcfb-4e96-883a-c9aa216a1b55	C2	2011-10-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_ducpm_061011	STUDENT	Phạm Minh Đức
81c47d72-8a90-407c-ab54-d93ec4dcf786	D1	2011-02-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_diepdt_060211	STUDENT	Đoàn Thanh Diệp
83e4c5d2-3b93-4092-b95d-fff3704ea4cb	C10	2018-01-04	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N		STUDENT	Đoàn Hải Nam
8b040a11-bd59-4d2b-8883-a82ff9aa1cc9	C3	2011-12-17	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_vynh_171211	STUDENT	Nguyễn Hà Vy
907134d6-ec6a-4ac8-bdab-fe1a92fbd0b7	C6	2008-10-18	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_ducbb_181008	STUDENT	Bùi Bảo Đức
934f1c68-f99a-43a5-9156-f4440315f99e	C1	2014-02-11	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_minhnt_110214	STUDENT	Ngô Tuấn Minh
9699ec0a-51f5-4ef7-a42b-a0afd4c8afd9	D1	2011-11-20	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_phuongdx_201111	STUDENT	Đồng Xuân Phương
9cf7feba-b174-4075-8cc3-370a52ded9a6	C8	2014-12-19	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Trần Tuấn Long
a5c91655-4a99-4e6a-afbd-c6f49e2194e7	C10	2012-04-11	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N		STUDENT	Đỗ Khánh Chi
b0ce4695-38b6-4485-bb15-66be5efa7852	C10	2007-10-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0914862890	ACTIVE	\N		STUDENT	Vũ Minh Tâm
bfc132ed-1779-4e26-b343-7f2a366ce3bf	C10	2017-07-13	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0961587492	ACTIVE	\N		STUDENT	Lý Đức Duy
cc15d6b0-8ab7-4f82-b3b0-6d8580f2f631	D1	2012-01-04	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0912112997	ACTIVE	\N	HV_khangnd_040112	STUDENT	Nguyễn Duy Khang
ddf3a282-c7b7-4f4d-8195-d8477ba50f60	C1	2011-07-10	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_thangbn_100711	STUDENT	Bạch Ngọc Thắng
deb39546-67b0-40c8-9043-f6b67661db00	C10	2016-04-04	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0981050229	ACTIVE	\N		STUDENT	Đào Chí Thiện
e2ce21d5-d8de-4bb5-b43f-e7e1cf526fec	C7	2009-12-31	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_khoanv_311209	STUDENT	Nguyễn Vũ Khoa
0869e59c-d7d3-4124-b9e6-40cbb159c9eb	C2	2011-10-08	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_anhdh_081011	STUDENT	Đào Hương Anh
08774921-e134-4342-a2a0-65568ffa22bf	C10	2003-08-16	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0345685778	ACTIVE	\N		STUDENT	Đinh Thuỳ Linh
220d646e-fd5a-43e6-9413-26c1556b26ec	C2	2016-03-07	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0967088468	ACTIVE	\N	HV_phucnd_070316	STUDENT	Nguyễn Đàm Phúc
2719794d-b065-4a42-9237-f7d0798af0f4	C4	2013-09-17	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_ngochm_170913	STUDENT	Hoàng Minh Ngọc
2c5e22fa-31b3-44bb-b78b-d32b7b319801	D1	2012-05-01	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0983054880	ACTIVE	\N	HV_annnk_010512	STUDENT	Nguyễn Ngọc Khánh An
2f3678e9-1d1a-4675-aca5-9fa88375a97d	D1	2013-01-13	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_thanhptp_130113	STUDENT	Phạm Thị Phương Thanh
32f80c1e-fcf7-42bd-9d6a-33ac2a2df47c	C8	2009-11-19	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Trần Anh Thái
3b26abcf-3814-480c-863c-7f74bc63b5ba	C1	2014-11-10	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_quangtm_111014	STUDENT	Trần Minh Quang
3e8c4db7-acb8-4408-bf87-928be0e4f14f	C3	2012-12-13	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0989398695	DEACTIVATED	\N	HV_nguyentht_131212	STUDENT	Trần Hạ Thảo Nguyên
3ef63aec-53a8-4583-b109-b704baf753b1	C7	2009-05-23	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_hadd_230509	STUDENT	Đỗ Đình Hà
3f98e011-43cb-47e8-8b63-667061b9ea08	C5	2014-09-24	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0979797888	DEACTIVATED	\N	HV_khuenm_240914	STUDENT	Nguyễn Minh Khuê
488f56f4-c8f9-4a7f-baed-b02b3c80750a	C5	2014-11-25	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0932320209	DEACTIVATED	\N	HV_anng_251114	STUDENT	Ngọc Gia An
49092636-41f8-45d4-abc5-71acbddf5324	D1	2015-02-09	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_manhvd_090215	STUDENT	Vũ Đình Mạnh
53d0f814-785f-4de5-87f0-eb77b841bc5c	C8	2012-09-26	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Lê Hoàng
62cb7d59-be07-4198-befc-f1652ffb3a4e	C6	2014-06-04	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_hieuht_040614	STUDENT	Hoa Trung Hiếu
6487e237-11f5-4293-a6b8-78ecaee8e3db	C1	2015-04-30	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_vuln_300415	STUDENT	Lê Nhật Vũ
6884b849-367a-4e92-b5dd-6133f06e653f	C3	2008-09-04	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_nhint_040908	STUDENT	Ninh Thùy Nhi
68ddf397-64f9-4b35-a18b-e4b68570246a	C1	2016-01-31	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0963914280	ACTIVE	\N	HV_quanht_310116	STUDENT	Hoàng Trung Quân
6e5f852b-4927-4c10-8120-fca4a02928ec	C3	2015-11-27	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_longpku_271115	STUDENT	Phạm Khả Uy Long
73fb5bb7-d281-4fdc-bb36-0f861c1441ef	C6	2015-08-26	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_anhnq_260815	STUDENT	Nguyễn Quốc Anh
8d6eb760-6431-4bd9-9a9a-05b7c5fe788b	C7	2017-09-05	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Phạm Gia Khánh
90522382-88f0-47ab-9a20-03a80af53870	C6	2013-11-09	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0983100902	DEACTIVATED	\N	HV_khoidm_091113	STUDENT	Đỗ Mạnh Khôi
96963ccc-2fef-44ba-afac-fda85d384f02	C8	2007-07-08	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_huyentn_080707	STUDENT	Trung Ngọc Huyền
9a622456-c64e-4d88-993c-f76e3ad2ba30	D1	2010-09-14	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_andnm_140910	STUDENT	Đào Ngọc Minh An
a0dd8db3-0dc1-47a4-97f6-ecc6931b7bbf	C8	2015-01-16	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Trịnh Quang Minh
b388f848-0aaa-41d1-82df-adea94932725	C2	2014-10-17	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_tubt_171014	STUDENT	Bùi Tuấn Tú
b74488e6-f984-4003-9656-25c196f21c6c	C4	2012-03-21	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_hoang(1)nd_210312	STUDENT	Nguyễn Đức Hoàng
c1e9034a-4209-4e58-8f63-788ae0d41d54	C8	2011-04-09	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0906011106	DEACTIVATED	\N		STUDENT	Đỗ Khánh Chi
c7179b16-5797-4987-b391-7ec5794295fe	C5	2015-10-05	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_hiepnh_051015	STUDENT	Nguyễn Hoàng Hiệp
d205ee43-f477-4738-8866-8f98b0c32120	C5	2013-10-20	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0936447112	DEACTIVATED	\N	HV_anlt_201013	STUDENT	Lão Thái An
dc24cd53-8228-4afa-843a-ad1fd0a29f66	C8	2016-04-18	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Trần Hà My
e47d852f-a96a-41bc-9629-47a71ed90de1	C1	2011-10-22	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_khanhnv_221011	STUDENT	Nguyễn Vân Khánh
e4d37a6a-3378-4437-bea2-8c23814a9e9b	C6	2014-12-20	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0984651618	DEACTIVATED	\N	HV_ngochm_201214	STUDENT	Hoàng Minh Ngọc
ec7c9c62-154d-451d-96f3-4319b1c6cf99	C8	2012-10-25	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Trần Thành Đức
f2856746-f62f-4b02-b9fc-317a63d8408b	C2	2017-11-14	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0973591771	ACTIVE	\N	HV_huyng_141117	STUDENT	Nguyễn Gia Huy
f3dfd3b9-a5c2-44ef-827e-921a2cf79868	C8	2017-11-19	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Đỗ Quang Dũng
f7676746-1fef-449d-938e-cff85b04a20e	C7	2012-06-08	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_duytq_080612	STUDENT	Trần Quang Duy
fd091323-a230-4a07-a3d4-70885be0c6c5	C1	2014-06-19	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_quantt_190614	STUDENT	Trần Trung Quân
fda77b0b-ea9c-4485-b628-3abf33cd5f47	C8	2013-01-14	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Nguyễn Trí Dũng
fe560f6b-92c1-4f57-97b3-4a9251f12c67	C4	2006-04-14	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0866710640	DEACTIVATED	\N	HV_anhnh_140406	STUDENT	Nguyễn Hoàng Anh
fe6bee71-636a-4882-a740-a948d19d2902	C1	2015-11-20	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0932354353	ACTIVE	\N	HV_nhitd_201115	STUDENT	Tạ Diệp Nhi
038415b3-1391-4834-a20a-d20683d535b3	C4	2013-07-22	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_nhitva_220713	STUDENT	Trần Vũ An Nhi
1c903ea1-fbbd-460e-9b19-d34c880c7041	D1	2012-10-15	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0902055777	ACTIVE	\N	HV_minhnh_151012	STUDENT	Nguyễn Hoàng Minh
1fb55d55-137b-4cf8-ab45-aaeccf344f6a	C3	2016-09-13	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_bachpv_130916	STUDENT	Phạm Việt Bách
22fd52e1-7561-4096-a3d5-b9982d5f75f9	C8	2008-05-04	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0936248899	DEACTIVATED	\N		STUDENT	Nguyễn Gia Huy
25724f30-ce50-4640-a4fc-417becdaf480	C10	2016-11-15	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Lê Phạm Thiên Phú
27153ef4-4825-4feb-8dff-bea069b5e64a	C2	2014-09-20	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_khangdnm_200914	STUDENT	Đào Ngọc Minh Khang
2734af53-1d55-43df-9dbe-deedb5b44453	C8	2011-04-22	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0975142216	DEACTIVATED	\N		STUDENT	Đỗ Tuấn Kiên
2895cec8-11b1-4bc2-a5a2-bbfaafdcad09	C8	2015-05-24	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Trần Đức Minh
315fbadd-7673-4c53-bfad-c4eafd02d308	C8	2015-05-17	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Nguyễn Quang Trường
3fefd18d-1c32-4781-a01b-1813d8ae74aa	C6	2008-06-05	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_linhnh_050608	STUDENT	Nguyễn Hương Linh
4acc8fdb-a19e-4b58-9cb8-9306ee8cb987	C7	2009-10-31	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_mainht_311009	STUDENT	Nguyễn Hà Thanh Mai
4fd4988f-62fa-4d77-ae56-f03817fe6015	C6	2011-04-26	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_minhdn_260411	STUDENT	Đỗ Nhật Minh
50740edd-625a-48f0-ac77-6a93a4b1e79a	C1	2008-05-26	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_trietvm_260508	STUDENT	Vũ Minh Triết
50f154be-6cac-40ca-9ed4-b7e9c1098c76	C3	2017-08-08	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0977499772	ACTIVE	\N	HV_dunglt_080817	STUDENT	Lê Trí Dũng
52054111-0afe-4597-890b-c987a6f5cfcb	C6	2015-04-08	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_tienth_080415	STUDENT	Trần Hữu Tiến
59dafb3d-ca70-4d06-ac1f-dcb8e69d8af6	C7	2022-11-29	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_vynd_291112	STUDENT	Ninh Diệu Vy
617dda74-5e02-4cbb-a594-5c5c9bcf0c61	C4	2011-11-01	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_minhlt_011111	STUDENT	Lại Tuấn Minh
7b42fe5e-a1a4-4055-807f-d944bdc93065	C8	2017-05-07	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0947553682	DEACTIVATED	\N		STUDENT	Nguyễn Khánh Hưng
7fd4555c-1b41-4dfc-b4c1-7e1272ec2163	C5	2009-12-31	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0906568333	DEACTIVATED	\N	HV_phongdd_311209	STUDENT	Đỗ Đức Phong
81572b1d-a3a4-4cf1-818d-5966fb518f3f	C4	2013-07-11	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_truonglh_110713	STUDENT	Lê Hồng Trường
838ce3b1-ac79-4bd0-9ca4-d857ca9f6e15	C4	2012-06-10	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_khanhpg_100612	STUDENT	Phạm Gia Khánh
849a9cff-9a2a-42fe-b87e-fc3d4cd50e6a	C4	2015-04-24	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0946113220	ACTIVE	\N	HV_khanh(1)na_240415	STUDENT	Nguyễn An Khánh
87d9ac1f-181e-4a18-8646-52e7cdaff57b	C8	2018-07-11	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Trần Vũ Trâm Anh
8803345b-3583-4ca9-ada4-685e22e012c4	D1	2008-11-12	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_baovq_121108	STUDENT	Vũ Quốc Bảo
906a7f38-134b-4aa5-9dc8-1a73444e7293	C4	2018-07-03	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0766386978	ACTIVE	\N	HV_vivt_030718	STUDENT	Võ Trí Vĩ
9523ef58-b378-472a-ad52-7e25439c3c12	C8	2014-11-24	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Đinh Bảo Vy
ab335d83-267a-41df-a76e-35a861416c40	C8	2012-11-04	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0985539070	DEACTIVATED	\N		STUDENT	Kiều Hà Anh
aead6f9b-ee9b-4a4b-89ce-858311772605	C3	2011-11-18	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_kientg_181111	STUDENT	Trần Gia Kiên
b9daf152-9d0c-43b1-a935-38fe9ef3a7b4	C8	2016-12-13	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0969430371	DEACTIVATED	\N		STUDENT	Nguyễn Trọng Lâm
c3388532-882b-4a33-936a-6914f8d23f2b	D1	2011-02-16	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_nhintt_160211	STUDENT	Nguyễn Thị Thảo Nhi
c561c66a-215a-4af0-9c5e-7c80f3365ee1	C8	2018-10-26	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0912923913	DEACTIVATED	\N		STUDENT	Nguyễn Thanh Thư
ca8cb375-b129-4a07-bcd9-ff4220d30243	C8	2015-03-27	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0978986509	DEACTIVATED	\N		STUDENT	Hoàng Bảo Sơn
d4536bcf-467c-4d7e-ba17-5f01d5e447c9	C3	2012-02-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_longnnh_060212	STUDENT	Nguyễn Ngọc Hoàng Long
d4a37023-899c-4540-a9d5-c0b8b49c247f	C3	2007-12-30	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_tuyentq_301207	STUDENT	Trịnh Quang Tuyến
d5be10d1-b6ee-4e77-95a0-70e5a845da94	C8	2012-01-09	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Nguyễn Duy Anh
d6eaa9f5-95a9-4551-a552-16666bb11022	C8	2016-02-11	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_baodq_110216	STUDENT	Đỗ Quang Bảo
d7823d8d-99f4-4d58-8939-1a63a1bee9d0	C4	2016-09-28	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_minhnt_280916	STUDENT	Nguyễn Tiến Minh
dbabaca5-caee-4598-a553-0cbb1bed10ca	C8	2017-06-02	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_nhiendba_020617	STUDENT	Đoàn Bảo An Nhiên
eb86a815-a4a3-43da-a2a6-addcfff7f248	C3	2014-06-09	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0985739419	ACTIVE	\N	HV_kienhd_090614	STUDENT	Hoàng Đức Kiên
f76bf8b2-674f-43fb-b385-adcc4a4cfd6e	C8	2012-12-09	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0375958668	DEACTIVATED	\N		STUDENT	Hoàng Quỳnh Anh
f9df6a09-3a99-46ec-ae0b-8646e3fb8b3f	C3	2012-04-14	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0833738155	ACTIVE	\N	HV_hainc_140812	STUDENT	Nguyễn Chí Hải
0b116383-e26f-407a-96a1-739a38cba3fc	C3	2017-12-13	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0982022989	ACTIVE	\N	HV_bachnh_131217	STUDENT	Ngô Hoàng Bách
13afbe37-479e-422b-bf64-5455ac63a67a	C8	2009-09-07	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0917733883	DEACTIVATED	\N		STUDENT	Đinh Đức Huy
0f367497-9c6e-4d40-8b48-1ee38b1cea5d	C8	2016-11-03	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Vũ Thanh Sang
12feab53-5820-4917-ae6e-a5af5ce224f0	C10	2019-10-23	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0393348604	DEACTIVATED	\N		STUDENT	Nguyễn Bảo Ngọc
1596aa23-84b6-4862-a514-1ce9282105eb	C9	2017-10-05	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0904622882	ACTIVE	\N	HV_nhattq_051017	STUDENT	Trần Quang Nhật
1c694ee3-0ea8-4713-9eb0-5964a0f0da04	C3	2016-04-12	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0963226241	ACTIVE	\N	HV_dungkm_120416	STUDENT	Khổng Minh Dũng
24d7b6c3-552d-4365-94ac-abca75c7e678	C9	2014-09-17	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0989696659	ACTIVE	\N	HV_namth_170914	STUDENT	Tạ Hoàng Nam
25982f2b-bb16-4dd7-9845-e89e878e94db	C9	2013-04-16	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0912995833	ACTIVE	\N	HV_dungdht_160413	STUDENT	Đinh Hoàng Trí Dũng
2bac47f4-09b9-4024-9546-f86742a1100b	C7	2017-12-04	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0914650509	ACTIVE	\N	HV_dangtnh_041217	STUDENT	Trần Ngọc Hải Đăng
2fffe7e5-f759-4fad-9ed4-a93c91dc4de9	C7	2017-07-11	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0973107607	DEACTIVATED	\N	HV_linhtk_110717	STUDENT	Trần Khánh Linh
3086db42-13e0-4ca1-a3c2-c250a63dddd5	C10	2018-07-22	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0966296588	DEACTIVATED	\N		STUDENT	Nguyễn Tuấn Minh
38d95b0c-e59d-48af-ba7e-3e67ae2f07e4	C8	2012-10-14	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0984599104	DEACTIVATED	\N		STUDENT	Cao Tuấn Minh
4c9fe8ee-2290-47ac-9194-5bf2f5b652dd	C8	2017-10-26	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0979895603	DEACTIVATED	\N		STUDENT	Nguyễn Thái Ngọc
4d4a00bb-ebb8-4223-9e8d-a4debdce220d	C8	2009-07-26	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0936630366	DEACTIVATED	\N		STUDENT	Nguyễn Hoàng Gia Bảo
4fc17b80-1204-4534-a42e-9a38c0e482b5	C5	2015-08-13	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_khanhnn_130815	STUDENT	Nguyễn Nam Khánh
5a180da8-a842-4e85-88ac-46d0b771f722	C8	2012-05-12	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Nguyễn Nhất Long
5f7e8046-0b28-4431-aa18-b9c2ad8ba07a	C8	2011-07-02	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0986566822	DEACTIVATED	\N		STUDENT	Cao Nguyên Lê
61b33ad9-91a1-46df-b40b-3f0bbb9cdc36	C8	2013-04-23	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0904707671	ACTIVE	\N	HV_linhnn_230413	STUDENT	Nguyễn Ngân Linh
6aac318a-5765-4a52-81e3-619454a8d4c9	C3	2008-12-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0979703682	DEACTIVATED	\N	HV_namnt_061208	STUDENT	Nguyễn Trung Nam
6b8b87f4-068a-40e5-a7e7-cf34da869d1b	C8	2015-12-19	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0987977689	ACTIVE	\N	HV_hoant_191215	STUDENT	Nguyễn Thái Hòa
779ce2a8-1324-42e6-ba08-5244656a5b64	C9	2011-03-24	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0978052722	ACTIVE	\N	HV_tungnhs_240311	STUDENT	Nguyễn Huy Sơn Tùng
8022ecca-eab1-4742-a1f9-de7c81d27814	C8	2009-06-19	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0967190609	DEACTIVATED	\N		STUDENT	Hoàng Việt Anh
89cf70a9-ae65-45f4-8b40-2f770dcbf9a7	C5	2015-02-08	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_baod_080215	STUDENT	Đỗ Bảo
99fa0e82-f30f-4c93-ada7-6c5106d0af8b	C4	2012-10-02	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0984365049	ACTIVE	\N	HV_longphn_021012	STUDENT	Phan Hoàng Ngọc Long
9d1c6f86-8d9c-40ff-b9fe-aa5ba2547439	C10	2014-11-07	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0983608470	DEACTIVATED	\N		STUDENT	Nguyễn Quốc Hưng
9e30dcc4-124c-4f01-b865-3e9d6f37628d	C8	2014-04-14	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Nguyễn Ngọc Huy Vũ
a6857715-df28-4690-9228-de17d5869865	C10	2016-08-04	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0989294585	ACTIVE	\N	HV_khanhns_040816	STUDENT	Nguyễn Song Khanh
a74aaf3d-92fd-4d04-888c-f48ae80dbe55	C8	2014-02-04	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0924780988	DEACTIVATED	\N		STUDENT	Đỗ Minh Ngọc
a83799b4-9348-4885-905e-00d59f0fc69e	C8	2019-03-24	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_hungng_240319	STUDENT	Nguyễn Gia Hưng
b16e2273-356c-4ef5-bd0c-a26340ff8e7b	C5	2009-06-15	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0966656366	ACTIVE	\N	HV_anhhh_150609	STUDENT	Hoàng Hà Anh
b60e2b1d-2bd6-48ef-ae64-80fc41d03ba7	C8	2004-09-04	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_hiendn_040904	STUDENT	Đỗ Ngọc Hiền
b8613959-adca-4fde-9abc-de65a6831dd3	C10	2018-07-02	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N		STUDENT	Đỗ Đức Huy
bb91348c-7a1c-4a03-98b9-931c8b446554	C10	2018-05-02	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0965556984	ACTIVE	\N		STUDENT	Bùi Nhật Minh
c4b6a35c-65b3-4db8-a030-61d49d76ef62	C5	2011-07-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_vydt_060711	STUDENT	Đào Tường Vy
d3874ad6-a2e0-4313-8682-1b12b6a27f4d	C9	2012-04-04	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0528147777	ACTIVE	\N	HV_thiendv_040412	STUDENT	Dương Văn Thiện
d6450f38-1192-4093-8f20-d9763824d3cc	C10	2016-05-05	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Đỗ Trung Hiếu
e57b4539-86ae-4939-b3f4-467bbc7fe032	C6	2012-06-11	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0978349433	DEACTIVATED	\N	HV_phattg_110612	STUDENT	Trịnh Gia Phát
e5c9cd31-669b-430a-850f-9759b34e4ab7	C10	2017-10-14	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0912199696	DEACTIVATED	\N		STUDENT	Vũ Hoàng Bách
e6d43a04-5472-46a4-9785-6e13a9519cd6	C9	2018-08-21	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_handg_210818	STUDENT	Đinh Gia Hân
ea858487-1937-4ac1-bb17-1264a32c97d2	C10	2016-03-03	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0396466987	DEACTIVATED	\N		STUDENT	Trần Huy Hoàng
f3799fc5-54d7-47a3-a41d-6856dc6330f1	C10	2011-09-26	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Trịnh Hữu Văn
0ae5a8ca-757e-48a2-8431-55dc9602798f	C8	2009-06-11	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0989451998	DEACTIVATED	\N		STUDENT	Nguyễn Đức Thắng
0b8c5107-b9bb-4bf6-80ad-007fc248193c	C8	2013-12-19	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0912094125	ACTIVE	\N	HV_minhlv_191213	STUDENT	Lê Văn Minh
2767b43a-4963-4d31-85c7-3540545f6b79	C9	2017-02-01	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_tambt_010217	STUDENT	Bùi Thanh Tâm
2b6759a3-576c-48b9-8397-37d8f3dff951	C9	2013-12-25	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0977796359	ACTIVE	\N	HV_namnd_251213	STUDENT	Nguyễn Đình Nam
2f43fdd9-6cdd-421b-9e90-5e585c85afe1	C10	2016-06-14	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N		STUDENT	Đinh Thị Hà My
307b85ee-c3b5-4bcc-b9f7-32246855dfde	C9	2016-01-15	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0868141233	ACTIVE	\N	HV_namndn_150116	STUDENT	Nguyễn Đỗ Nhật Nam
36811402-97f1-4175-912f-fd37fdca0600	C9	2003-05-29	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0963483216	ACTIVE	\N	HV_minhth_290503	STUDENT	Trần Hà Minh
446fd120-eef2-4c87-b83e-51b666d1fd60	C10	2015-07-23	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0986594499	DEACTIVATED	\N		STUDENT	Nguyễn Yến Vy
450c2460-0a6f-4e99-aa00-8880668ad766	C10	2014-06-16	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N		STUDENT	Trần Ngọc Tường Vy
565c6eb1-550a-4cf0-a085-ba786df7d146	C9	2019-08-05	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_duongbvd_050819	STUDENT	Bùi Vũ Đăng Dương
56ea0948-23b5-4b9a-90b0-9f0e3a3bab88	C9	2012-10-01	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0978024291	ACTIVE	\N	HV_phucvm_011012	STUDENT	Vũ Minh Phúc
58c21cab-52db-47fe-8940-b0bd500822c2	C10	2017-12-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N		STUDENT	Hoàng Nhật Anh
5a132e17-a3d9-4c12-ad55-4c0eee02e8d2	C8	2013-06-01	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0989788971	ACTIVE	\N	HV_minhvd_010613	STUDENT	Vũ Đức Minh
6cd7205d-584b-44b4-b165-605138217e1b	C10	2013-05-15	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N		STUDENT	Trần Diệu Anh
6dd47d6f-a718-42d2-adcc-133e2dc67427	C10	2003-10-24	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0326213828	ACTIVE	\N		STUDENT	Đinh Thân Hà Linh
732e93ae-3ea1-428d-8058-d93e820d2475	C9	2012-01-03	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0983996760	ACTIVE	\N	HV_hant_030112	STUDENT	Nguyễn Thu Hà
7c9f8c8d-d0d9-4ec8-8ab5-0374b5ce9952	C10	2014-09-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0986594499	DEACTIVATED	\N		STUDENT	Trần Bình Khải
7cc6b4dc-eca3-41c6-8f84-ba72fb650a35	C10	2017-02-13	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0986500909	ACTIVE	\N		STUDENT	Nguyễn Đức Bình
85960d1d-09d0-4c7f-925b-e62a1ecb4b8e	C1	2013-09-14	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0829008338	ACTIVE	\N	HV_nhamtm_140913	STUDENT	Mai Thanh Miên Nhã
8d4cab33-9a7b-4544-9eda-eb9fd376473f	C9	2015-07-05	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_baopd_050715	STUDENT	Phạm Đức Bảo
955868e3-4582-45a5-a8ca-d51c4c7a3e35	C10	2019-06-28	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N		STUDENT	Đặng An Nguyên
98c27074-502a-4d11-b5c4-bd1d2d8e1600	C10	2019-02-28	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0931711818	ACTIVE	\N		STUDENT	Nguyễn Tiến Duy
a6111611-271a-4bf6-843d-d3ec4004eb89	C10	2018-11-20	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0977258636	ACTIVE	\N		STUDENT	Lê Hồng Phúc
ac69bb2d-2225-4513-89ca-c67081775494	C10	2017-06-22	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0378563713	ACTIVE	\N		STUDENT	Đỗ Thái Sơn
ac94cca5-79b3-40d0-b74b-6eec0cf3f52c	C10	2016-08-19	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0388666525	ACTIVE	\N		STUDENT	Nguyễn Minh Trí
c82aa168-ef2c-45ec-942a-7d06a649dc45	C10	2017-01-05	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0986594499	DEACTIVATED	\N		STUDENT	Trần Thanh Lam
cad7ea67-22bc-431d-80b9-9aba562c0b5f	C10	2011-08-05	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0947600035	DEACTIVATED	\N		STUDENT	Lương Thanh Hà
cc9fd20b-b2f9-4f55-ae11-31306fcf5de6	C10	2014-09-19	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0912787371	ACTIVE	\N		STUDENT	Trần Đào Minh Khoa
d0c304a5-2b12-49f1-8298-25f00e6413ce	C9	2018-01-17	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0977308404	ACTIVE	\N	HV_dungdt_170118	STUDENT	Đào Trí Dũng
d4876763-aaea-4667-81d1-1925b48b7414	C9	2015-07-16	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_huyennt_160715	STUDENT	Nguyễn Thanh Huyền
d4e7b34f-6a38-472e-b852-d85d133c3abd	C10	2011-01-05	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0903181986	ACTIVE	\N		STUDENT	Trần Bảo Anh
e7d204d3-9428-4b95-8f86-66a362adcce5	C9	2018-11-15	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0972037460	ACTIVE	\N	HV_thanhgd_151118	STUDENT	Giang Diệu Thanh
ec23854d-d7b9-4dfd-88c1-ea8827fbd1a1	C10	2020-09-13	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0963624646	ACTIVE	\N		STUDENT	Hoàng Khánh Ngọc
f64cdf27-abe9-43f8-8648-ad550dcc3357	C10	2014-09-12	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0931711818	ACTIVE	\N	HV_longnb_120914	STUDENT	Nguyễn Bảo Long
f673fa22-1ffe-495d-98ec-96084ddeb3ed	C10	2017-07-28	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0976386928	ACTIVE	\N		STUDENT	Bùi Tùng Bách
fc72feef-dc24-4d2a-8b73-7a8e4ad58b71	C10	2013-07-17	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0988191722	ACTIVE	\N		STUDENT	Nguyễn Hà Phương
feba9351-d332-41ed-914c-cdc0268f9c7c	C10	2007-11-14	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0034586999	DEACTIVATED	\N		STUDENT	Vũ Duy Thăng
0262c8a0-585a-4aa6-8e7b-2b20cd7c55f8	C10	2012-05-17	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0989885680	ACTIVE	\N		STUDENT	Nguyễn Minh Hội
039d1e38-fbfd-468e-8509-398df69d2279	C8	2007-04-09	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N		STUDENT	Nguyễn Gia Hưng
0684de09-a8d6-4f46-a01a-2288021eb4ad	C9	2018-07-19	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0343325001	ACTIVE	\N	HV_vienvt_190718	STUDENT	Vương Tuệ Viên
06cfe763-37f4-4e5f-8a3c-24734509cf2d	C5	2011-01-23	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0983851321	DEACTIVATED	\N	HV_minhntb_021111	STUDENT	Nguyễn Thế Bảo Minh
06f09f51-0d78-471e-a2f0-29bd7ec04a88	C3	2012-01-31	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0949062369	ACTIVE	\N	HV_hant_310112	STUDENT	Nguyễn Thúy Hà
0ceb0fa0-0b74-4cb0-9296-93e6a8f2bad8	C10	2013-02-25	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0982206981	DEACTIVATED	\N		STUDENT	Trần Hoàng My
24ae5186-158d-4644-b1f6-91ccaf044885	C9	2006-09-22	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_kiendt_220906	STUDENT	Đỗ Trung Kiên
108c0424-65ae-40ef-9952-a95d5ca58aba	C1	2017-02-15	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_dangnh_150217	STUDENT	Nguyễn Hải Đăng
1e3f336b-d429-4a4b-9e48-267008eeee05	C7	2016-07-05	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_anha_050716	STUDENT	Hoàng An An
1f66beed-25c7-4119-a6de-a29140d27e8e	C1	2012-12-25	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0978098606	DEACTIVATED	\N	HV_chaubd_251212	STUDENT	Bùi Diệu Châu
1fafe01c-4ebc-4f7b-b911-79f1b959b2db	C8	2014-04-17	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0915246981	ACTIVE	\N	HV_thientt_170414	STUDENT	Trần Tuấn Thiện
273a4753-0d8d-4849-a440-c596016bc7d3	C6	2015-08-13	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0972648828	DEACTIVATED	\N	HV_namdt_130815	STUDENT	Đinh Tú Nam
333e3fa4-c3c8-41bb-bf0d-614d47456284	C7	2005-10-08	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0978349433	DEACTIVATED	\N	HV_thanhtt_081005	STUDENT	Trịnh Tiến Thành
37fecaa8-5dea-4080-ba77-679aa90fe8a4	C4	2014-09-02	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_nguyendt_020914	STUDENT	Đoàn Thảo Nguyên
4671074e-0777-4f3a-a4fd-389a58496aab	C7	2015-10-12	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0984380498	DEACTIVATED	\N	HV_anhtp_121015	STUDENT	Trần Phương Anh
46c9c1a3-7cbf-4265-a3ed-e37dca5387ec	C2	2011-09-01	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_quangnm_010911	STUDENT	Nguyễn Minh Quang
48447c78-258a-412b-8f80-04e2fc9a6be1	C3	2011-07-04	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_linhtp_040711	STUDENT	Trịnh Phương Linh
510d66f8-6d92-4c4c-8496-7b58da27a1de	C1	2013-12-20	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_phuongnm_201214	STUDENT	Nguyễn Mai Phương
51d9d59d-dd62-4983-b21b-33b11f6f1c02	C1	2011-04-27	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_tuongdg_270411	STUDENT	Đinh Gia Tường
52857c08-acf8-4075-9d6c-266795fbb251	C9	2019-05-08	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0866628823	ACTIVE	\N	HV_hungvt_080519	STUDENT	Vũ Trọng Hùng
6622ba9b-09fe-40e4-9250-a86fb5d6173a	C8	2014-10-10	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0904777728	DEACTIVATED	\N		STUDENT	Tạ Gia Minh
687a47d6-4e48-4ae6-8dc2-76265952c823	C4	2013-07-29	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_huongpt_290713	STUDENT	Phạm Thảo Hương
6f0e4078-055d-424e-a484-1458e157c6d6	D1	2012-04-11	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_annv_110412	STUDENT	Nguyễn Văn An
71d702cc-cf34-4ed6-bfdd-de9ca32d399a	C6	2012-12-28	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_lamnt_281212	STUDENT	Nguyễn Tùng Lâm
7b2a70be-9a81-4ce1-b3a5-1904bf9fd125	C4	2012-02-28	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0915209325	ACTIVE	\N	HV_ngocnq_280212	STUDENT	Nguyễn Quân Ngọc
7eeab8ed-e8a3-49f3-a2c3-fa96dc9f3a78	C7	2013-10-22	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_dongds_221013	STUDENT	Đào Sơn Đông
8105242c-9a4d-4abf-97a1-57eb88f36233	D1	2009-04-28	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_baolt_280409	STUDENT	Lưu Tiến Bảo
8aac9a2c-f3bb-4c2d-a9fb-a47b966ae4fb	C9	2008-10-26	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0932229366	DEACTIVATED	\N		STUDENT	Đặng Tuấn Kiệt
8d2f2a3d-0d38-4402-b060-c50167c2cbf4	C4	2012-03-25	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0983971183	DEACTIVATED	\N	HV_longdd_250312	STUDENT	Đỗ Đình Long
8fbf75ef-7f7c-4386-8c8d-f455d28bec22	C3	2015-09-12	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_tungna_120915	STUDENT	Nguyễn Anh Tùng
966e7203-deab-4037-810a-403c40b11961	C5	2018-03-23	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0946106479	ACTIVE	\N	HV_hainlm_230318	STUDENT	Nguyễn Lê Minh Hải
a0964a93-ecbc-4c15-b36b-fed29c9180de	C9	2019-07-17	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0984379791	ACTIVE	\N	HV_anhlm_170719	STUDENT	Lê Mỹ Anh
a65894da-52ac-4de0-87a7-5a59cc8df9d8	C4	2015-11-25	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_khangvd_251115	STUDENT	Vũ Dương Khang
b0bb1f8b-3876-4a57-9511-a270ae0c1a1e	C9	2010-03-01	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	4983475269	ACTIVE	\N	HV_thanhqtt_010310	STUDENT	Quản Thị Thanh Thanh
bfe62ea7-650d-41f6-aee6-63dfb226fae4	C2	2016-02-01	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_nguyendmk_010216	STUDENT	Đỗ Minh Khôi Nguyên
bffdca98-b6cb-4bc0-ae64-33dd4cfc4b86	C4	2006-09-05	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_ducvh_050906	STUDENT	Vũ Hoàng Đức
dc29af41-ce2a-4c47-9ec4-0be4c04879fb	C8	2017-01-16	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_uyendt_160117	STUDENT	Đinh Tú Uyên
ddf544d6-a4e8-496a-b5d3-7813ff0c9e46	C5	2013-11-14	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0983993366	DEACTIVATED	\N	HV_nguyendk_141113	STUDENT	Đàm Khôi Nguyên
df4ef95b-caae-46c1-8999-e764ba308d8a	C6	2010-05-18	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_anhhh_180510	STUDENT	Hoàng Hồng Anh
e081fcad-c256-4da6-85a3-ffd3ac6436f3	C6	2015-12-07	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_minhth_071215	STUDENT	Tạ Hải Minh
e8a0f3c3-f9f5-4d43-8bc7-6647c418481d	C9	2014-10-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0979619731	ACTIVE	\N	HV_congddc_061014	STUDENT	Đặng Đình Chí Công
f89f3bf9-73da-4a02-bb9d-ffef62ec8a23	C1	2015-11-23	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0829008338	ACTIVE	\N	HV_tuemh_231115	STUDENT	Mai Hữu Tuệ
05824b7a-d636-48e2-8825-9342f4b94b93	D2	2005-10-31	2026-01-24 16:32:28.65615+00	\N	$2a$10$QYZ2DGC2aDznMUUfseTMI.E0R2frjYSJBHQQ.M7yygleF0crkw7qu	0352232092	ACTIVE	2026-01-24 16:32:28.65615+00	\N	COACH_TRAINEE	Nguyễn Trung Đạt
07543de3-fbc1-4aa7-a70b-d81172167409	C9	2018-01-30	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0328226228	ACTIVE	\N	HV_anhtd_300118	STUDENT	Trần Duy Anh
084e7972-8848-4b27-84e9-aabd341737a9	C10	2012-11-21	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0915911688	DEACTIVATED	\N		STUDENT	Nguyễn Khắc Minh Quân
0975c09e-0aed-4211-b4f5-649dc8d49503	C6	2009-09-20	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0904968155	DEACTIVATED	\N	HV_yennth_200909	STUDENT	Nguyễn Thị Hoàng Yến
73a5dcf7-4b1a-41f0-b2a4-f8d19ce24946	C8	2018-05-03	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0915246981	ACTIVE	\N	HV_hoangtt_030518	STUDENT	Trần Tuấn Hoàng
7e0172e6-f5df-4d71-9629-40cbe9e3e716	C10	2016-10-11	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0981050229	ACTIVE	\N		STUDENT	Phạm Thanh Lâm
847253dd-bcfd-4bd1-bd6b-ec5106631348	C7	2016-02-29	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0904581284	DEACTIVATED	\N	HV_khuenm_290216	STUDENT	Nguyễn Minh Khuê
8c852cb6-b303-419a-9dc8-f5acdddb698c	C4	2008-05-13	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_quangntm_130508	STUDENT	Nguyễn Thụ Minh Quang
902703c1-520c-4e38-b47e-443a10ddcf9d	C10	2006-11-28	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0849285578	DEACTIVATED	\N	HV_chinhq_281106	STUDENT	Nguyễn Hoàng Quỳnh Chi
9472c5ff-8724-4b13-b0a8-4109f0683a57	C6	2014-12-27	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_quanva_271214	STUDENT	Vương Anh Quân
a3d4d26b-3c72-46ab-9bab-f78bba5bed48	C8	2016-12-21	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0912498896	DEACTIVATED	\N		STUDENT	Đặng Tuấn Phúc
a5d70358-80c2-491c-8567-ada5599d5f98	C10	2019-11-30	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N		STUDENT	Nguyễn Lê Khôi
a5f790f4-7fec-46ec-a00a-1721375f0680	D1	2016-08-22	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_hungnd_220816	STUDENT	Nguyễn Duy Hưng
a6e5ae0b-f17d-4a4b-913c-c5b59e61f516	C9	2015-07-07	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0987868883	ACTIVE	\N	HV_lamtm_070715	STUDENT	Trần Minh Lâm
ad30bda2-eebd-4531-8030-fac97d1ff2cd	C4	2011-09-05	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_thinhhq_050911	STUDENT	Hoàng Quốc Thịnh
af0fcd0f-9064-4d41-bbf2-904620c635e2	D1	2012-01-12	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_tamvm_120112	STUDENT	Vũ Minh Tâm
afaea63e-7257-41e0-8639-85a361a35328	C9	2015-08-20	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0985728048	ACTIVE	\N	HV_anhnhh_200815	STUDENT	Nguyễn Hồ Hoàng Anh
b024dd78-c44a-421c-8578-d57ac63b7b8d	C9	2018-06-24	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0366199584	ACTIVE	\N	HV_diepnn_240618	STUDENT	Nguyễn Ngọc Diệp
b2b74f2b-fdc6-46bf-9cb5-7fa78e492a91	D1	2012-06-29	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0915252117	DEACTIVATED	\N	HV_dungnh_290612	STUDENT	Nguyễn Hà Dũng
c4f7057d-040c-4fdd-be23-77b91c29ef1a	C8	2016-05-17	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0986269798	DEACTIVATED	\N		STUDENT	Phạm Trần Đức
d0c5fc4e-3e32-4d90-a3f4-be567ac42ef9	C8	2015-07-29	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0964068181	DEACTIVATED	\N		STUDENT	Nguyễn Trần Phương Linh
d28c096d-5e42-48e4-8e6a-ecae3bcbf129	D1	2010-10-25	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_hungvn_251010	STUDENT	Vũ Ngọc Hùng
d40aac7c-c83a-4a97-ac1b-cad88433c3d6	C3	2011-10-06	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		DEACTIVATED	\N	HV_hannb_061011	STUDENT	Nguyễn Bảo Hân
d41a701d-a53f-4af8-b5b7-20c96f62f505	C4	2012-04-23	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_quannhm_230412	STUDENT	Nguyễn Hoàng Minh Quân
da74cb6e-5ca4-4749-85f9-1b8b4df8ecb0	C10	2012-08-02	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0986594499	DEACTIVATED	\N		STUDENT	Trần Thái Quân
e1ab0bef-3b36-45b5-99a0-fc0e8d2fbc1a	D1	2015-07-14	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0935132892	ACTIVE	\N	HV_anhnnh_140715	STUDENT	Nguyễn Như Hà Anh
e56cb7ff-1f04-44b6-8ca8-846e13c981d2	C4	2015-07-28	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0988365936	DEACTIVATED	\N	HV_linhnh_280715	STUDENT	Nguyễn Hà Linh
e686020d-a810-4f10-b09a-80b7851f469c	C2	2011-05-31	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0977244669	DEACTIVATED	\N	HV_anhpnm_310511	STUDENT	Phạm Ngọc Minh Anh
ed962bb0-6f72-4cba-9bc2-a3ed3ebed937	C10	2019-03-14	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N		STUDENT	Phạm Lê Thái Minh
eec9312e-8bfb-4d10-864c-6ce572d8c5d9	C5	2013-11-09	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0909010808	DEACTIVATED	\N	HV_khanhlq_091112	STUDENT	Lê Quốc Khánh
f14233ef-58e6-497b-9047-deac607a3ef4	C8	2008-10-30	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0867950946	DEACTIVATED	\N		STUDENT	Phạm Minh Anh
f4d254ed-6353-40cc-9b14-653d38bccb39	C10	2012-11-17	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0988012322	DEACTIVATED	\N		STUDENT	Đoàn Ngọc Bảo Linh
f6cd6db2-00fd-4245-b728-aad7caff3ae1	C2	2017-09-07	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_tungpa_070917	STUDENT	Phạm Anh Tùng
f8d6e5f1-4629-4bb9-aa72-3c382c9f21fc	C5	2014-08-17	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0348748264	DEACTIVATED	\N	HV_datnt_170814	STUDENT	Nguyễn Tiến Đạt
fb2b98f6-1625-4cd7-a7b4-b6ad8480adb4	D1	2009-07-24	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0339459994	DEACTIVATED	\N	HV_uyenltt_240709	STUDENT	Lê Thị Thu Uyên
fbb32ff7-10a5-48ad-8082-9edbb7a4d5af	C10	2016-10-21	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy	0983611459	ACTIVE	\N		STUDENT	Đỗ Minh Bách
ffc02670-04e0-4a73-8fff-f1bbd607c4df	C3	2014-06-08	2026-01-19 01:16:23+00	\N	$2a$10$KwrstP7uv1g2M4Bn1/Nlo.LKQGS7JM1qQkVX4QudfLFSamvvFxiRy		ACTIVE	\N	HV_anht_080614	STUDENT	Hoàng Thái An
\.


--
-- TOC entry 3581 (class 0 OID 0)
-- Dependencies: 222
-- Name: branch_branch_id_seq; Type: SEQUENCE SET; Schema: core; Owner: root
--

SELECT pg_catalog.setval('core.branch_branch_id_seq', 1, false);


--
-- TOC entry 3355 (class 2606 OID 24592)
-- Name: branch branch_pkey; Type: CONSTRAINT; Schema: core; Owner: root
--

ALTER TABLE ONLY core.branch
    ADD CONSTRAINT branch_pkey PRIMARY KEY (branch_id);


--
-- TOC entry 3376 (class 2606 OID 25033)
-- Name: class_schedule class_schedule_pkey; Type: CONSTRAINT; Schema: core; Owner: root
--

ALTER TABLE ONLY core.class_schedule
    ADD CONSTRAINT class_schedule_pkey PRIMARY KEY (schedule_id);


--
-- TOC entry 3387 (class 2606 OID 57847)
-- Name: coach coach_pkey; Type: CONSTRAINT; Schema: core; Owner: root
--

ALTER TABLE ONLY core.coach
    ADD CONSTRAINT coach_pkey PRIMARY KEY (user_id);


--
-- TOC entry 3372 (class 2606 OID 24926)
-- Name: student student_pkey; Type: CONSTRAINT; Schema: core; Owner: root
--

ALTER TABLE ONLY core.student
    ADD CONSTRAINT student_pkey PRIMARY KEY (user_id);


--
-- TOC entry 3389 (class 2606 OID 57849)
-- Name: coach ukmnxjfgkacicqkrn97qb5dt33l; Type: CONSTRAINT; Schema: core; Owner: root
--

ALTER TABLE ONLY core.coach
    ADD CONSTRAINT ukmnxjfgkacicqkrn97qb5dt33l UNIQUE (staff_code);


--
-- TOC entry 3374 (class 2606 OID 24930)
-- Name: student ukpilb3uo1cimnf1sp86nqcrjsv; Type: CONSTRAINT; Schema: core; Owner: root
--

ALTER TABLE ONLY core.student
    ADD CONSTRAINT ukpilb3uo1cimnf1sp86nqcrjsv UNIQUE (student_code);


--
-- TOC entry 3357 (class 2606 OID 24640)
-- Name: belt_promotion belt_promotion_pkey; Type: CONSTRAINT; Schema: operation; Owner: root
--

ALTER TABLE ONLY operation.belt_promotion
    ADD CONSTRAINT belt_promotion_pkey PRIMARY KEY (promotion_id);


--
-- TOC entry 3383 (class 2606 OID 41467)
-- Name: coach_assignment coach_assignment_pkey; Type: CONSTRAINT; Schema: operation; Owner: root
--

ALTER TABLE ONLY operation.coach_assignment
    ADD CONSTRAINT coach_assignment_pkey PRIMARY KEY (assignment_id);


--
-- TOC entry 3361 (class 2606 OID 24654)
-- Name: coach_timesheet coach_timesheet_pkey; Type: CONSTRAINT; Schema: operation; Owner: root
--

ALTER TABLE ONLY operation.coach_timesheet
    ADD CONSTRAINT coach_timesheet_pkey PRIMARY KEY (timesheet_id);


--
-- TOC entry 3396 (class 2606 OID 74299)
-- Name: student_attendance student_attendance_pkey; Type: CONSTRAINT; Schema: operation; Owner: root
--

ALTER TABLE ONLY operation.student_attendance
    ADD CONSTRAINT student_attendance_pkey PRIMARY KEY (attendance_id);


--
-- TOC entry 3381 (class 2606 OID 25112)
-- Name: student_enrollment student_enrollment_pkey; Type: CONSTRAINT; Schema: operation; Owner: root
--

ALTER TABLE ONLY operation.student_enrollment
    ADD CONSTRAINT student_enrollment_pkey PRIMARY KEY (enrollment_id);


--
-- TOC entry 3363 (class 2606 OID 25035)
-- Name: coach_timesheet uk_coach_schedule_date; Type: CONSTRAINT; Schema: operation; Owner: root
--

ALTER TABLE ONLY operation.coach_timesheet
    ADD CONSTRAINT uk_coach_schedule_date UNIQUE (coach_user_id, schedule_id, working_date);


--
-- TOC entry 3398 (class 2606 OID 74302)
-- Name: student_attendance uk_student_enrollment_date; Type: CONSTRAINT; Schema: operation; Owner: root
--

ALTER TABLE ONLY operation.student_attendance
    ADD CONSTRAINT uk_student_enrollment_date UNIQUE (student_enrollment_id, session_date);


--
-- TOC entry 3365 (class 2606 OID 24689)
-- Name: auth_tokens auth_tokens_pkey; Type: CONSTRAINT; Schema: security; Owner: root
--

ALTER TABLE ONLY security.auth_tokens
    ADD CONSTRAINT auth_tokens_pkey PRIMARY KEY (token_id);


--
-- TOC entry 3391 (class 2606 OID 57882)
-- Name: role role_pkey; Type: CONSTRAINT; Schema: security; Owner: root
--

ALTER TABLE ONLY security.role
    ADD CONSTRAINT role_pkey PRIMARY KEY (role_code);


--
-- TOC entry 3393 (class 2606 OID 57885)
-- Name: role ukiubw515ff0ugtm28p8g3myt0h; Type: CONSTRAINT; Schema: security; Owner: root
--

ALTER TABLE ONLY security.role
    ADD CONSTRAINT ukiubw515ff0ugtm28p8g3myt0h UNIQUE (role_name);


--
-- TOC entry 3368 (class 2606 OID 24716)
-- Name: auth_tokens ukq00w3xi8uhnorhc3gfrr0llcd; Type: CONSTRAINT; Schema: security; Owner: root
--

ALTER TABLE ONLY security.auth_tokens
    ADD CONSTRAINT ukq00w3xi8uhnorhc3gfrr0llcd UNIQUE (refresh_token);


--
-- TOC entry 3370 (class 2606 OID 24713)
-- Name: user user_pkey; Type: CONSTRAINT; Schema: security; Owner: root
--

ALTER TABLE ONLY security."user"
    ADD CONSTRAINT user_pkey PRIMARY KEY (user_id);


--
-- TOC entry 3384 (class 1259 OID 41468)
-- Name: idx_assignment_coach; Type: INDEX; Schema: operation; Owner: root
--

CREATE INDEX idx_assignment_coach ON operation.coach_assignment USING btree (coach_user_id);


--
-- TOC entry 3385 (class 1259 OID 41469)
-- Name: idx_assignment_schedule; Type: INDEX; Schema: operation; Owner: root
--

CREATE INDEX idx_assignment_schedule ON operation.coach_assignment USING btree (schedule_id);


--
-- TOC entry 3377 (class 1259 OID 25114)
-- Name: idx_enrollment_schedule; Type: INDEX; Schema: operation; Owner: root
--

CREATE INDEX idx_enrollment_schedule ON operation.student_enrollment USING btree (schedule_id);


--
-- TOC entry 3378 (class 1259 OID 25115)
-- Name: idx_enrollment_status; Type: INDEX; Schema: operation; Owner: root
--

CREATE INDEX idx_enrollment_status ON operation.student_enrollment USING btree (enrollment_status);


--
-- TOC entry 3379 (class 1259 OID 25113)
-- Name: idx_enrollment_student; Type: INDEX; Schema: operation; Owner: root
--

CREATE INDEX idx_enrollment_student ON operation.student_enrollment USING btree (student_user_id);


--
-- TOC entry 3358 (class 1259 OID 24671)
-- Name: idx_promotion_exam_date; Type: INDEX; Schema: operation; Owner: root
--

CREATE INDEX idx_promotion_exam_date ON operation.belt_promotion USING btree (exam_date);


--
-- TOC entry 3359 (class 1259 OID 24670)
-- Name: idx_promotion_student; Type: INDEX; Schema: operation; Owner: root
--

CREATE INDEX idx_promotion_student ON operation.belt_promotion USING btree (student_id);


--
-- TOC entry 3394 (class 1259 OID 74300)
-- Name: idx_student_enrollment; Type: INDEX; Schema: operation; Owner: root
--

CREATE INDEX idx_student_enrollment ON operation.student_attendance USING btree (student_enrollment_id);


--
-- TOC entry 3366 (class 1259 OID 24714)
-- Name: idx_refresh_token; Type: INDEX; Schema: security; Owner: root
--

CREATE INDEX idx_refresh_token ON security.auth_tokens USING btree (refresh_token);


--
-- TOC entry 3404 (class 2606 OID 24931)
-- Name: student fk1c2wse5ythrh0ip3hjmeelt7b; Type: FK CONSTRAINT; Schema: core; Owner: root
--

ALTER TABLE ONLY core.student
    ADD CONSTRAINT fk1c2wse5ythrh0ip3hjmeelt7b FOREIGN KEY (branch_id) REFERENCES core.branch(branch_id);


--
-- TOC entry 3411 (class 2606 OID 57850)
-- Name: coach fkhqmhbftifijvxtv3ibspvqm9c; Type: FK CONSTRAINT; Schema: core; Owner: root
--

ALTER TABLE ONLY core.coach
    ADD CONSTRAINT fkhqmhbftifijvxtv3ibspvqm9c FOREIGN KEY (user_id) REFERENCES security."user"(user_id);


--
-- TOC entry 3406 (class 2606 OID 25055)
-- Name: class_schedule fki6eobdk9l6m074pcxs8efcutq; Type: FK CONSTRAINT; Schema: core; Owner: root
--

ALTER TABLE ONLY core.class_schedule
    ADD CONSTRAINT fki6eobdk9l6m074pcxs8efcutq FOREIGN KEY (branch_id) REFERENCES core.branch(branch_id);


--
-- TOC entry 3405 (class 2606 OID 24936)
-- Name: student fkk5m148xqefonqw7bgnpm0snwj; Type: FK CONSTRAINT; Schema: core; Owner: root
--

ALTER TABLE ONLY core.student
    ADD CONSTRAINT fkk5m148xqefonqw7bgnpm0snwj FOREIGN KEY (user_id) REFERENCES security."user"(user_id);


--
-- TOC entry 3412 (class 2606 OID 74303)
-- Name: student_attendance fk3p87cf6i2fh9m45xp6sojstkx; Type: FK CONSTRAINT; Schema: operation; Owner: root
--

ALTER TABLE ONLY operation.student_attendance
    ADD CONSTRAINT fk3p87cf6i2fh9m45xp6sojstkx FOREIGN KEY (evaluation_coach_id) REFERENCES core.coach(user_id);


--
-- TOC entry 3407 (class 2606 OID 25121)
-- Name: student_enrollment fkeu2tba4gl8gbbb6s88fgerwid; Type: FK CONSTRAINT; Schema: operation; Owner: root
--

ALTER TABLE ONLY operation.student_enrollment
    ADD CONSTRAINT fkeu2tba4gl8gbbb6s88fgerwid FOREIGN KEY (student_user_id) REFERENCES core.student(user_id);


--
-- TOC entry 3409 (class 2606 OID 41470)
-- Name: coach_assignment fkgxohio6syo03kikn80gypidpi; Type: FK CONSTRAINT; Schema: operation; Owner: root
--

ALTER TABLE ONLY operation.coach_assignment
    ADD CONSTRAINT fkgxohio6syo03kikn80gypidpi FOREIGN KEY (schedule_id) REFERENCES core.class_schedule(schedule_id);


--
-- TOC entry 3413 (class 2606 OID 74308)
-- Name: student_attendance fkj87t5jkvi7dhh3xbl4redkrob; Type: FK CONSTRAINT; Schema: operation; Owner: root
--

ALTER TABLE ONLY operation.student_attendance
    ADD CONSTRAINT fkj87t5jkvi7dhh3xbl4redkrob FOREIGN KEY (attendance_coach_id) REFERENCES core.coach(user_id);


--
-- TOC entry 3399 (class 2606 OID 24941)
-- Name: belt_promotion fkjkmx8vrvxujl7q7jpb9vndrg7; Type: FK CONSTRAINT; Schema: operation; Owner: root
--

ALTER TABLE ONLY operation.belt_promotion
    ADD CONSTRAINT fkjkmx8vrvxujl7q7jpb9vndrg7 FOREIGN KEY (student_id) REFERENCES core.student(user_id);


--
-- TOC entry 3400 (class 2606 OID 57860)
-- Name: coach_timesheet fkn7tujc9tawf229tv71vtryexh; Type: FK CONSTRAINT; Schema: operation; Owner: root
--

ALTER TABLE ONLY operation.coach_timesheet
    ADD CONSTRAINT fkn7tujc9tawf229tv71vtryexh FOREIGN KEY (coach_user_id) REFERENCES core.coach(user_id);


--
-- TOC entry 3414 (class 2606 OID 74313)
-- Name: student_attendance fko21fsxf6b73y3us1rpco5pfif; Type: FK CONSTRAINT; Schema: operation; Owner: root
--

ALTER TABLE ONLY operation.student_attendance
    ADD CONSTRAINT fko21fsxf6b73y3us1rpco5pfif FOREIGN KEY (student_enrollment_id) REFERENCES operation.student_enrollment(enrollment_id);


--
-- TOC entry 3401 (class 2606 OID 25060)
-- Name: coach_timesheet fkpfxi3x6wldxhquk1sxjpb34jj; Type: FK CONSTRAINT; Schema: operation; Owner: root
--

ALTER TABLE ONLY operation.coach_timesheet
    ADD CONSTRAINT fkpfxi3x6wldxhquk1sxjpb34jj FOREIGN KEY (schedule_id) REFERENCES core.class_schedule(schedule_id);


--
-- TOC entry 3410 (class 2606 OID 57855)
-- Name: coach_assignment fkrd5gdd4c9lsi6y2b51y1lwb9b; Type: FK CONSTRAINT; Schema: operation; Owner: root
--

ALTER TABLE ONLY operation.coach_assignment
    ADD CONSTRAINT fkrd5gdd4c9lsi6y2b51y1lwb9b FOREIGN KEY (coach_user_id) REFERENCES core.coach(user_id);


--
-- TOC entry 3408 (class 2606 OID 25116)
-- Name: student_enrollment fkskm8as66gxr3spbrv62m3bgy1; Type: FK CONSTRAINT; Schema: operation; Owner: root
--

ALTER TABLE ONLY operation.student_enrollment
    ADD CONSTRAINT fkskm8as66gxr3spbrv62m3bgy1 FOREIGN KEY (schedule_id) REFERENCES core.class_schedule(schedule_id);


--
-- TOC entry 3403 (class 2606 OID 57889)
-- Name: user fk5lv7c3wigi276kuiwxs7cs3fi; Type: FK CONSTRAINT; Schema: security; Owner: root
--

ALTER TABLE ONLY security."user"
    ADD CONSTRAINT fk5lv7c3wigi276kuiwxs7cs3fi FOREIGN KEY (role_code) REFERENCES security.role(role_code);


--
-- TOC entry 3402 (class 2606 OID 24763)
-- Name: auth_tokens fkgkmc75cgdk8rovpj70wvm6kmd; Type: FK CONSTRAINT; Schema: security; Owner: root
--

ALTER TABLE ONLY security.auth_tokens
    ADD CONSTRAINT fkgkmc75cgdk8rovpj70wvm6kmd FOREIGN KEY (user_id) REFERENCES security."user"(user_id);


-- Completed on 2026-02-25 09:10:37

--
-- PostgreSQL database dump complete
--

\unrestrict GuALePmRcHfzLs80Ry8ctptbvX8zYfdExuokpkUJmSJRdCXLs4VZPcFqN4Gx34b

-- Completed on 2026-02-25 09:10:37

--
-- PostgreSQL database cluster dump complete
--

