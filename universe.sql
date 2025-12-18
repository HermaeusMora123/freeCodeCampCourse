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
-- Name: comet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.comet (
    comet_id integer NOT NULL,
    name character varying(255) NOT NULL,
    distance_from_earth integer NOT NULL,
    age_in_millions_of_years integer,
    is_periodic boolean NOT NULL,
    mass numeric(12,6),
    notes text
);


ALTER TABLE public.comet OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.comet_comet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comet_comet_id_seq OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.comet_comet_id_seq OWNED BY public.comet.comet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(255) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    galaxy_type character varying(100) NOT NULL,
    distance_from_earth integer NOT NULL,
    has_active_black_hole boolean DEFAULT false NOT NULL,
    description text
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
    name character varying(255) NOT NULL,
    planet_id integer NOT NULL,
    distance_from_earth integer NOT NULL,
    mass numeric(12,6),
    is_major boolean DEFAULT false NOT NULL,
    notes text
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
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(255) NOT NULL,
    star_id integer NOT NULL,
    distance_from_earth integer NOT NULL,
    planet_type character varying(50) NOT NULL,
    mass numeric(12,6),
    has_life boolean DEFAULT false NOT NULL,
    radius_km integer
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
    name character varying(255) NOT NULL,
    galaxy_id integer NOT NULL,
    distance_from_earth integer NOT NULL,
    age_in_millions_of_years integer,
    mass numeric(12,4),
    spectral_type character varying(10) NOT NULL,
    is_variable boolean DEFAULT false NOT NULL,
    notes text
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
-- Name: comet comet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet ALTER COLUMN comet_id SET DEFAULT nextval('public.comet_comet_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comet VALUES (1, 'Halley', 0, 2533, true, 0.000000, 'Cometa periódico');
INSERT INTO public.comet VALUES (2, 'Hyakutake', 0, 5000, false, 0.000000, 'Cometa notável');
INSERT INTO public.comet VALUES (3, 'Encke', 0, 2300, true, 0.000000, 'Cometa periódico de curto período');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 13600, 'Spiral', 0, true, 'Nossa galáxia');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 10100, 'Spiral', 2537000, true, 'Galáxia vizinha');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 13000, 'Spiral', 3000000, false, 'Galáxia pequena do Grupo Local');
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 9000, 'Elliptical', 29000000, true, 'Galáxia com grande bulbo');
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 9000, 'Spiral', 23000000, false, 'M51');
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 13000, 'Elliptical', 53000000, true, 'Galáxia gigante com jato');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'The Moon', 3, 0, 0.073460, true, 'Satélite natural da Terra');
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 225, 0.000010, false, 'Lua de Marte');
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 225, 0.000002, false, 'Lua de Marte');
INSERT INTO public.moon VALUES (4, 'Io', 5, 628, 0.089300, true, 'Lua de Júpiter');
INSERT INTO public.moon VALUES (5, 'Europa', 5, 628, 0.048000, true, 'Possui oceano subterrâneo');
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 628, 0.148000, true, 'Maior lua do Sistema Solar');
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 628, 0.107000, true, 'Lua de Júpiter');
INSERT INTO public.moon VALUES (8, 'Titan', 6, 1275, 0.134500, true, 'Maior lua de Saturno');
INSERT INTO public.moon VALUES (9, 'Enceladus', 6, 1275, 0.000070, false, 'Atividade geológica');
INSERT INTO public.moon VALUES (10, 'Rhea', 6, 1275, 0.000230, false, 'Lua de Saturno');
INSERT INTO public.moon VALUES (11, 'Proxima b I', 7, 4, 0.001000, false, 'Exomoon hipotética');
INSERT INTO public.moon VALUES (12, 'Proxima c I', 8, 5, 0.002000, false, 'Exomoon hipotética');
INSERT INTO public.moon VALUES (13, 'Sirius-b1 I', 9, 9, 0.003000, false, 'Lua de Sirius-b1');
INSERT INTO public.moon VALUES (14, 'Sirius-b1 II', 9, 9, 0.002500, false, 'Lua de Sirius-b1');
INSERT INTO public.moon VALUES (15, 'Andromeda-1b I', 11, 2537000, 0.050000, false, 'Lua de Andromeda-1b');
INSERT INTO public.moon VALUES (16, 'Andromeda-1b II', 11, 2537000, 0.030000, false, 'Lua de Andromeda-1b');
INSERT INTO public.moon VALUES (17, 'Andromeda-2b I', 12, 2537000, 0.020000, false, 'Lua de Andromeda-2b');
INSERT INTO public.moon VALUES (18, 'Andromeda-2b II', 12, 2537000, 0.015000, false, 'Lua de Andromeda-2b');
INSERT INTO public.moon VALUES (19, 'Kepler-22b I', 10, 600, 0.090000, false, 'Lua do Kepler-22b');
INSERT INTO public.moon VALUES (20, 'Kepler-22b II', 10, 600, 0.080000, false, 'Lua do Kepler-22b');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 58, 'Terrestrial', 0.330000, false, 2439);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 108, 'Terrestrial', 4.870000, false, 6051);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 0, 'Terrestrial', 5.972000, true, 6371);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 78, 'Terrestrial', 0.641000, false, 3389);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 628, 'Gas Giant', 1898.000000, false, 69911);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 1275, 'Gas Giant', 568.000000, false, 58232);
INSERT INTO public.planet VALUES (7, 'Proxima b', 2, 4, 'Terrestrial', 1.270000, false, 7000);
INSERT INTO public.planet VALUES (8, 'Proxima c', 2, 5, 'Super-Earth', 7.000000, false, 12000);
INSERT INTO public.planet VALUES (9, 'Sirius-b1', 3, 9, 'Terrestrial', 0.800000, false, 2000);
INSERT INTO public.planet VALUES (10, 'Sirius-b2', 3, 9, 'Ice Giant', 15.000000, false, 25000);
INSERT INTO public.planet VALUES (11, 'Andromeda-1b', 5, 2537000, 'Gas Giant', 300.000000, false, 60000);
INSERT INTO public.planet VALUES (12, 'Andromeda-2b', 6, 2537000, 'Terrestrial', 2.500000, false, 8000);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 0, 4600, 1.0000, 'G2V', false, 'Estrela do Sistema Solar');
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 4, 4850, 0.1221, 'M5.5V', true, 'Anã vermelha mais próxima');
INSERT INTO public.star VALUES (3, 'Sirius', 1, 9, 242, 2.0630, 'A1V', false, 'Estrela brilhante');
INSERT INTO public.star VALUES (4, 'Alpha Centauri A', 1, 4, 5000, 1.1000, 'G2V', false, 'Par próximo');
INSERT INTO public.star VALUES (5, 'Andromeda A-1', 2, 2537000, 5000, 0.9500, 'G-type', false, 'Estrela em Andromeda');
INSERT INTO public.star VALUES (6, 'Andromeda B-1', 2, 2537000, 4000, 0.8000, 'K-type', false, 'Outra estrela em Andromeda');
INSERT INTO public.star VALUES (7, 'Triangulum-1', 3, 3000000, 6000, 1.2000, 'F-type', false, 'Estrela em Triangulum');
INSERT INTO public.star VALUES (8, 'M87-1', 6, 53000000, 10000, 5.0000, 'G-type', false, 'Estrela em M87');


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 8, true);


--
-- Name: comet comet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_key UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

