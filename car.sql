--
-- PostgreSQL database dump
--

\restrict IS25z4YDGeveXCOnKut9mV7fMkzfj1BdcL2NsOi7Jo6vDA3TvxK8tLbfiaxi3Mh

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
-- Name: avtomobillar; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.avtomobillar (
    id integer NOT NULL,
    brand character varying(100) NOT NULL,
    model character varying(100) NOT NULL,
    year integer,
    price integer,
    color character varying(50),
    yoqilgi_turi character varying(100)
);


ALTER TABLE public.avtomobillar OWNER TO postgres;

--
-- Name: car; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.car (
    id integer NOT NULL,
    model character varying(100) NOT NULL,
    price integer,
    year integer
);


ALTER TABLE public.car OWNER TO postgres;

--
-- Name: car_brands; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.car_brands (
    id integer NOT NULL,
    brand_name character varying(100) NOT NULL,
    country character varying(100),
    founded integer
);


ALTER TABLE public.car_brands OWNER TO postgres;

--
-- Name: car_brands_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.car_brands_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.car_brands_id_seq OWNER TO postgres;

--
-- Name: car_brands_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.car_brands_id_seq OWNED BY public.car_brands.id;


--
-- Name: car_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.car_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.car_id_seq OWNER TO postgres;

--
-- Name: car_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.car_id_seq OWNED BY public.car.id;


--
-- Name: cars_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cars_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.cars_id_seq OWNER TO postgres;

--
-- Name: cars_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cars_id_seq OWNED BY public.avtomobillar.id;


--
-- Name: avtomobillar id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.avtomobillar ALTER COLUMN id SET DEFAULT nextval('public.cars_id_seq'::regclass);


--
-- Name: car id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.car ALTER COLUMN id SET DEFAULT nextval('public.car_id_seq'::regclass);


--
-- Name: car_brands id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.car_brands ALTER COLUMN id SET DEFAULT nextval('public.car_brands_id_seq'::regclass);


--
-- Data for Name: avtomobillar; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.avtomobillar (id, brand, model, year, price, color, yoqilgi_turi) FROM stdin;
2	Chevrolet	Tracker	2022	22000	Qora	Benzin
3	Toyota	Camry	2020	30000	Kumush	Gibrid
4	Hyundai	Tucson	2023	35000	Ko'k	Dizel
1	Chevrolet	Malibu	2021	26000	Oq	Benzin
\.


--
-- Data for Name: car; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.car (id, model, price, year) FROM stdin;
1	Malibu	25000	2021
2	Tracker	22000	2022
3	Camry	30000	2020
\.


--
-- Data for Name: car_brands; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.car_brands (id, brand_name, country, founded) FROM stdin;
1	Chevrolet	AQSh	1911
2	Toyota	Yaponiya	1937
3	Hyundai	Janubiy Koreya	1967
4	Kia	Janubiy Koreya	1944
\.


--
-- Name: car_brands_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.car_brands_id_seq', 4, true);


--
-- Name: car_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.car_id_seq', 3, true);


--
-- Name: cars_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cars_id_seq', 5, true);


--
-- Name: car_brands car_brands_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.car_brands
    ADD CONSTRAINT car_brands_pkey PRIMARY KEY (id);


--
-- Name: car car_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.car
    ADD CONSTRAINT car_pkey PRIMARY KEY (id);


--
-- Name: avtomobillar cars_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.avtomobillar
    ADD CONSTRAINT cars_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

\unrestrict IS25z4YDGeveXCOnKut9mV7fMkzfj1BdcL2NsOi7Jo6vDA3TvxK8tLbfiaxi3Mh

