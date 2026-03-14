--
-- PostgreSQL database dump
--

\restrict Jixb9kOB2KvNEYbks2j6PXVeI9pHVnuN7ZNUfL4pTlPacOPMWKp9K2yaBQ5KOCx

-- Dumped from database version 17.9
-- Dumped by pg_dump version 17.9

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: animal_owners; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.animal_owners (
    id integer NOT NULL,
    owner_name character varying(150) NOT NULL,
    address character varying(200)
);


ALTER TABLE public.animal_owners OWNER TO postgres;

--
-- Name: animal_owners_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.animal_owners_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.animal_owners_id_seq OWNER TO postgres;

--
-- Name: animal_owners_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.animal_owners_id_seq OWNED BY public.animal_owners.id;


--
-- Name: animal_types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.animal_types (
    id integer NOT NULL,
    type_name character varying(100) NOT NULL,
    habitat character varying(100),
    diet character varying(100)
);


ALTER TABLE public.animal_types OWNER TO postgres;

--
-- Name: animal_types_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.animal_types_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.animal_types_id_seq OWNER TO postgres;

--
-- Name: animal_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.animal_types_id_seq OWNED BY public.animal_types.id;


--
-- Name: hayvonlar; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.hayvonlar (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    species character varying(100) NOT NULL,
    age integer,
    weight_kg numeric(8,2),
    gender character varying(20) DEFAULT 'nomalum'::character varying,
    is_domestic boolean DEFAULT true,
    rang character varying(120)
);


ALTER TABLE public.hayvonlar OWNER TO postgres;

--
-- Name: animals_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.animals_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.animals_id_seq OWNER TO postgres;

--
-- Name: animals_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.animals_id_seq OWNED BY public.hayvonlar.id;


--
-- Name: animal_owners id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.animal_owners ALTER COLUMN id SET DEFAULT nextval('public.animal_owners_id_seq'::regclass);


--
-- Name: animal_types id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.animal_types ALTER COLUMN id SET DEFAULT nextval('public.animal_types_id_seq'::regclass);


--
-- Name: hayvonlar id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.hayvonlar ALTER COLUMN id SET DEFAULT nextval('public.animals_id_seq'::regclass);


--
-- Data for Name: animal_owners; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.animal_owners (id, owner_name, address) FROM stdin;
1	Jasur Toshmatov	Toshkent, Yunusobod
2	Nilufar Ergasheva	Samarqand, Registon
3	Otabek Mirzayev	Farg'ona, Markaziy
\.


--
-- Data for Name: animal_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.animal_types (id, type_name, habitat, diet) FROM stdin;
1	Uy hayvoni	Uy	Aralash
2	Yovvoyi	O'rmon	Go'sht
3	Qishloq xo'jaligi	Qishloq	O't-o'lan
\.


--
-- Data for Name: hayvonlar; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.hayvonlar (id, name, species, age, weight_kg, gender, is_domestic, rang) FROM stdin;
2	Sheroz	Mushuk	2	4.50	erkak	t	Oq
3	Zafar	Ot	5	450.00	erkak	t	Qora
4	Malika	Qo'y	4	65.00	urgochi	t	Oq
1	Barno	It	3	26.00	urgochi	t	Jigarrang
\.


--
-- Name: animal_owners_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.animal_owners_id_seq', 3, true);


--
-- Name: animal_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.animal_types_id_seq', 3, true);


--
-- Name: animals_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.animals_id_seq', 5, true);


--
-- Name: animal_owners animal_owners_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.animal_owners
    ADD CONSTRAINT animal_owners_pkey PRIMARY KEY (id);


--
-- Name: animal_types animal_types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.animal_types
    ADD CONSTRAINT animal_types_pkey PRIMARY KEY (id);


--
-- Name: hayvonlar animals_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.hayvonlar
    ADD CONSTRAINT animals_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

\unrestrict Jixb9kOB2KvNEYbks2j6PXVeI9pHVnuN7ZNUfL4pTlPacOPMWKp9K2yaBQ5KOCx

