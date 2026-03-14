--
-- PostgreSQL database dump
--

\restrict IjI0R08DeREYEGuljay1oI0Afz4VxjcJV2PqcNRMiGt4b4czCooZZIogFRAg9bn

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
-- Name: fruit_categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.fruit_categories (
    id integer NOT NULL,
    category_name character varying(100) NOT NULL,
    description text
);


ALTER TABLE public.fruit_categories OWNER TO postgres;

--
-- Name: fruit_categories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.fruit_categories_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.fruit_categories_id_seq OWNER TO postgres;

--
-- Name: fruit_categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.fruit_categories_id_seq OWNED BY public.fruit_categories.id;


--
-- Name: fruit_suppliers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.fruit_suppliers (
    id integer NOT NULL,
    supplier_name character varying(150) NOT NULL,
    region character varying(100)
);


ALTER TABLE public.fruit_suppliers OWNER TO postgres;

--
-- Name: fruit_suppliers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.fruit_suppliers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.fruit_suppliers_id_seq OWNER TO postgres;

--
-- Name: fruit_suppliers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.fruit_suppliers_id_seq OWNED BY public.fruit_suppliers.id;


--
-- Name: mevalar; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.mevalar (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    color character varying(50),
    weight_kg numeric(6,2),
    price_sum numeric(10,2) NOT NULL,
    season character varying(50),
    kelib_chiqishi character varying(150)
);


ALTER TABLE public.mevalar OWNER TO postgres;

--
-- Name: fruits_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.fruits_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.fruits_id_seq OWNER TO postgres;

--
-- Name: fruits_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.fruits_id_seq OWNED BY public.mevalar.id;


--
-- Name: fruit_categories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fruit_categories ALTER COLUMN id SET DEFAULT nextval('public.fruit_categories_id_seq'::regclass);


--
-- Name: fruit_suppliers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fruit_suppliers ALTER COLUMN id SET DEFAULT nextval('public.fruit_suppliers_id_seq'::regclass);


--
-- Name: mevalar id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mevalar ALTER COLUMN id SET DEFAULT nextval('public.fruits_id_seq'::regclass);


--
-- Data for Name: fruit_categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fruit_categories (id, category_name, description) FROM stdin;
1	Mahalliy	O'zbekistonda o'sadigan mevalar
2	Tropik	Issiq iqlim mevalari
3	Sitrus	Vitamin C ga boy mevalar
\.


--
-- Data for Name: fruit_suppliers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fruit_suppliers (id, supplier_name, region) FROM stdin;
1	Anvar Bozor	Toshkent
2	Samarqand Meva	Samarqand
3	Fergana Fresh	Farg'ona
\.


--
-- Data for Name: mevalar; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.mevalar (id, name, color, weight_kg, price_sum, season, kelib_chiqishi) FROM stdin;
3	Uzum	Yashil	0.30	15000.00	Yoz	O'zbekiston
4	Tarvuz	Yashil	5.00	5000.00	Yoz	O'zbekiston
5	Shaftoli	To'q sariq	0.25	10000.00	Yoz	O'zbekiston
1	Olma	Qizil	0.20	8500.00	Kuz	O'zbekiston
\.


--
-- Name: fruit_categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.fruit_categories_id_seq', 3, true);


--
-- Name: fruit_suppliers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.fruit_suppliers_id_seq', 3, true);


--
-- Name: fruits_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.fruits_id_seq', 5, true);


--
-- Name: fruit_categories fruit_categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fruit_categories
    ADD CONSTRAINT fruit_categories_pkey PRIMARY KEY (id);


--
-- Name: fruit_suppliers fruit_suppliers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fruit_suppliers
    ADD CONSTRAINT fruit_suppliers_pkey PRIMARY KEY (id);


--
-- Name: mevalar fruits_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mevalar
    ADD CONSTRAINT fruits_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

\unrestrict IjI0R08DeREYEGuljay1oI0Afz4VxjcJV2PqcNRMiGt4b4czCooZZIogFRAg9bn

