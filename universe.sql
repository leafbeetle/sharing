--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    galaxy_name character varying(50) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth numeric,
    description text,
    name character varying(30)
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    moon_name character varying(50) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth numeric,
    description text,
    planet_name character varying(50),
    name character varying(30)
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: other; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.other (
    other_id integer NOT NULL,
    other_name character varying(50) NOT NULL,
    description text,
    name character varying(30)
);


ALTER TABLE public.other OWNER TO freecodecamp;

--
-- Name: other_other_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.other_other_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.other_other_id_seq OWNER TO freecodecamp;

--
-- Name: other_other_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.other_other_id_seq OWNED BY public.other.other_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    planet_name character varying(50) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth numeric,
    description text,
    has_life boolean,
    is_spherical boolean,
    star_name character varying(50),
    name character varying(30)
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    star_name character varying(50) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth numeric,
    description text,
    galaxy_name character varying(50),
    name character varying(30)
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: other other_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.other ALTER COLUMN other_id SET DEFAULT nextval('public.other_other_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milk way', 13000, 26000, 'our galaxy', NULL);
INSERT INTO public.galaxy VALUES (2, 'DD12FG', 1000, 260000, 'not mine', NULL);
INSERT INTO public.galaxy VALUES (3, 'F4RGu', 5000, 6800000, 'maybe yours?', NULL);
INSERT INTO public.galaxy VALUES (4, 'B00B5', 69, 6699, 'exhiting', NULL);
INSERT INTO public.galaxy VALUES (5, 'F4gg0T', 100, 2000, 'ass rich', NULL);
INSERT INTO public.galaxy VALUES (6, 'B4dA55', 104400, 2600, 'dangerous', NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 4, 'our moon', 'Earth', NULL);
INSERT INTO public.moon VALUES (2, 'Moon1', 3, 4, 'a moon', 'La', NULL);
INSERT INTO public.moon VALUES (3, 'Moon2', 3, 4, 'a moon', 'La', NULL);
INSERT INTO public.moon VALUES (4, 'Moon3', 3, 4, 'a moon', 'La', NULL);
INSERT INTO public.moon VALUES (5, 'Moon4', 3, 4, 'a moon', 'La', NULL);
INSERT INTO public.moon VALUES (6, 'Moon5', 3, 4, 'a moon', 'La', NULL);
INSERT INTO public.moon VALUES (7, 'Moon6', 3, 4, 'a moon', 'La', NULL);
INSERT INTO public.moon VALUES (8, 'Moon7', 3, 4, 'a moon', 'La', NULL);
INSERT INTO public.moon VALUES (9, 'Moon8', 3, 4, 'a moon', 'La', NULL);
INSERT INTO public.moon VALUES (10, 'Moon9', 3, 4, 'a moon', 'La', NULL);
INSERT INTO public.moon VALUES (11, 'Moon10', 3, 4, 'a moon', 'La', NULL);
INSERT INTO public.moon VALUES (12, 'Moon11', 3, 4, 'a moon', 'La', NULL);
INSERT INTO public.moon VALUES (13, 'Moon12', 3, 4, 'a moon', 'La', NULL);
INSERT INTO public.moon VALUES (14, 'Moon13', 3, 4, 'a moon', 'La', NULL);
INSERT INTO public.moon VALUES (15, 'Moon14', 3, 4, 'a moon', 'La', NULL);
INSERT INTO public.moon VALUES (16, 'Moon15', 3, 4, 'a moon', 'La', NULL);
INSERT INTO public.moon VALUES (17, 'Moon16', 3, 4, 'a moon', 'La', NULL);
INSERT INTO public.moon VALUES (18, 'Moon17', 3, 4, 'a moon', 'La', NULL);
INSERT INTO public.moon VALUES (19, 'Moon18', 3, 4, 'a moon', 'La', NULL);
INSERT INTO public.moon VALUES (20, 'Moon19', 3, 4, 'a moon', 'La', NULL);
INSERT INTO public.moon VALUES (21, 'Moon20', 3, 4, 'a moon', 'La', NULL);


--
-- Data for Name: other; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.other VALUES (1, 'o1', 'what a boring ex', NULL);
INSERT INTO public.other VALUES (2, 'o2', 'what a boring ex', NULL);
INSERT INTO public.other VALUES (3, 'o3', 'what a boring ex', NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (13, 'Earth', 5, 0, 'our planet', true, true, 'Sun', NULL);
INSERT INTO public.planet VALUES (14, 'CF', 10, 36005, '...', true, true, 'Scrubs', NULL);
INSERT INTO public.planet VALUES (15, 'La', 550, 680000, 'gooood', true, true, 'Latin', NULL);
INSERT INTO public.planet VALUES (16, 'S455', 6492, 665699, 'sxx', true, true, 'Latin', NULL);
INSERT INTO public.planet VALUES (17, 'ssvvdd', 14404, 2566000, 'fufu', true, true, 'ss', NULL);
INSERT INTO public.planet VALUES (18, 'shithole', 10, 0, 'dangerous shithole place', true, true, 'Trump', NULL);
INSERT INTO public.planet VALUES (19, 'shithole2', 10, 0, 'dangerous shithole place', true, true, 'Trump', NULL);
INSERT INTO public.planet VALUES (20, 'shithole3', 10, 0, 'dangerous shithole place', true, true, 'Trump', NULL);
INSERT INTO public.planet VALUES (21, 'shithole4', 10, 0, 'dangerous shithole place', true, true, 'Trump', NULL);
INSERT INTO public.planet VALUES (22, 'shithole5', 10, 0, 'dangerous shithole place', true, true, 'Trump', NULL);
INSERT INTO public.planet VALUES (23, 'shithole6', 10, 0, 'dangerous shithole place', true, true, 'Trump', NULL);
INSERT INTO public.planet VALUES (24, 'shithole7', 10, 0, 'dangerous shithole place', true, true, 'Trump', NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 4, 0.00001, 'our star', 'Milk way', NULL);
INSERT INTO public.star VALUES (2, 'Scrubs', 100, 3600, 'shit', 'F4RGu', NULL);
INSERT INTO public.star VALUES (3, 'Latin', 5500, 6780000, 'good', 'B00B5', NULL);
INSERT INTO public.star VALUES (4, 'Sis', 692, 65699, 'ssxxssxx', 'F4gg0T', NULL);
INSERT INTO public.star VALUES (5, 'ss', 1404, 256000, 'fullAss', 'F4gg0T', NULL);
INSERT INTO public.star VALUES (6, 'Trump', 10, 0, 'dangerous shithole', 'B4dA55', NULL);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: other_other_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.other_other_id_seq', 3, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 24, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy galaxy_galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_name_key UNIQUE (galaxy_name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_moon_name_key UNIQUE (moon_name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: other other_other_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.other
    ADD CONSTRAINT other_other_name_key UNIQUE (other_name);


--
-- Name: other other_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.other
    ADD CONSTRAINT other_pkey PRIMARY KEY (other_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet planet_planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_name_key UNIQUE (planet_name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_name_key UNIQUE (star_name);


--
-- Name: moon moon_planet_name_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_name_fkey FOREIGN KEY (planet_name) REFERENCES public.planet(planet_name);


--
-- Name: planet planet_star_name_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_name_fkey FOREIGN KEY (star_name) REFERENCES public.star(star_name);


--
-- Name: star star_galaxy_name_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_name_fkey FOREIGN KEY (galaxy_name) REFERENCES public.galaxy(galaxy_name);


--
-- PostgreSQL database dump complete
--
