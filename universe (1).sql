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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    diameter_km integer NOT NULL,
    is_potentially_hazardous boolean DEFAULT false NOT NULL,
    is_spherical boolean DEFAULT false NOT NULL
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_type character varying(50) NOT NULL,
    description text,
    age_in_millions_of_years numeric,
    has_life boolean DEFAULT false NOT NULL,
    is_spherical boolean DEFAULT false NOT NULL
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
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    moon_type character varying(50) NOT NULL,
    radius_km integer NOT NULL,
    distance_from_planet_km numeric,
    is_spherical boolean DEFAULT true NOT NULL,
    has_atmosphere boolean DEFAULT false NOT NULL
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
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    planet_type character varying(50) NOT NULL,
    description text,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth numeric,
    has_life boolean DEFAULT false NOT NULL,
    is_spherical boolean DEFAULT true NOT NULL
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
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    star_type character varying(50) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth numeric,
    is_spherical boolean DEFAULT true NOT NULL,
    has_life boolean DEFAULT false NOT NULL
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
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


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
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', 1, 939, false, true);
INSERT INTO public.asteroid VALUES (2, 'Vesta', 1, 525, false, false);
INSERT INTO public.asteroid VALUES (3, 'Apophis', 1, 1, true, false);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 'Notre galaxie', 13600, true, false);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 'Galaxie spirale la plus proche', 10000, false, false);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 'Membre du Groupe local', 12000, false, false);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Lenticular', 'Noyau lumineux et disque de poussière', 13250, false, false);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Spiral', 'Galaxie en interaction', 400, false, false);
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 'Elliptical', 'Galaxie elliptique supergéante', 13240, false, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 'Natural satellite', 1737, 384400, true, false);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 'Captured asteroid', 11, 9376, false, false);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 'Captured asteroid', 6, 23463, false, false);
INSERT INTO public.moon VALUES (4, 'Io', 5, 'Volcanic', 1821, 421700, true, true);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 'Icy ocean', 1560, 671034, true, true);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 'Icy', 2634, 1070412, true, true);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 'Icy', 2410, 1882709, true, false);
INSERT INTO public.moon VALUES (8, 'Amalthea', 5, 'Irregular', 83, 181366, false, false);
INSERT INTO public.moon VALUES (9, 'Titan', 6, 'Icy', 2575, 1221870, true, true);
INSERT INTO public.moon VALUES (10, 'Enceladus', 6, 'Icy cryovolcanic', 252, 237948, true, true);
INSERT INTO public.moon VALUES (11, 'Mimas', 6, 'Icy', 198, 185539, true, false);
INSERT INTO public.moon VALUES (12, 'Rhea', 6, 'Icy', 763, 527108, true, false);
INSERT INTO public.moon VALUES (13, 'Iapetus', 6, 'Icy', 734, 3560820, true, false);
INSERT INTO public.moon VALUES (14, 'Dione', 6, 'Icy', 561, 377396, true, false);
INSERT INTO public.moon VALUES (15, 'Tethys', 6, 'Icy', 531, 294619, true, false);
INSERT INTO public.moon VALUES (16, 'Miranda', 7, 'Icy', 235, 129390, true, false);
INSERT INTO public.moon VALUES (17, 'Ariel', 7, 'Icy', 578, 190900, true, false);
INSERT INTO public.moon VALUES (18, 'Umbriel', 7, 'Icy', 584, 266000, true, false);
INSERT INTO public.moon VALUES (19, 'Titania', 7, 'Icy', 788, 435910, true, false);
INSERT INTO public.moon VALUES (20, 'Triton', 8, 'Captured Kuiper', 1353, 354759, true, true);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'Terrestrial', 'Plus proche du Soleil', 4500, 0.00001, false, true);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Terrestrial', 'Atmosphère dense et chaude', 4500, 0.000004, false, true);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Terrestrial', 'Notre planète', 4540, 0, true, true);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'Terrestrial', 'Planète rouge', 4500, 0.00002, false, true);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 'Gas giant', 'Plus grande planète du système', 4500, 0.00008, false, true);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'Gas giant', 'Connue pour ses anneaux', 4500, 0.00015, false, true);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 'Ice giant', 'Rotation très inclinée', 4500, 0.0003, false, true);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 'Ice giant', 'Vents très rapides', 4500, 0.00045, false, true);
INSERT INTO public.planet VALUES (9, 'Sirius b-1', 2, 'Exoplanet', 'Exoplanète candidate autour de Sirius', 200, 8.6, false, true);
INSERT INTO public.planet VALUES (10, 'Alpheratz-1', 3, 'Gas giant', 'Exoplanète dans Andromède', 55, 97, false, true);
INSERT INTO public.planet VALUES (11, 'Trianguli-1', 4, 'Terrestrial', 'Exoplanète rocheuse', 900, 64, false, true);
INSERT INTO public.planet VALUES (12, 'M87-Prime', 5, 'Super-Earth', 'Monde massif autour de M87 Core Star A', 11000, 53500000, false, true);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'G-type main-sequence', 4600, 0.0000158, true, false);
INSERT INTO public.star VALUES (2, 'Sirius', 1, 'Main-sequence', 242, 8.6, true, false);
INSERT INTO public.star VALUES (3, 'Alpheratz', 2, 'Binary star', 60, 97, true, false);
INSERT INTO public.star VALUES (4, 'Alpha Trianguli', 3, 'F-type subgiant', 1000, 64, true, false);
INSERT INTO public.star VALUES (5, 'Messier 87 Core Star A', 6, 'Supergiant', 12000, 53500000, true, false);
INSERT INTO public.star VALUES (6, 'Sombrero Giant', 4, 'Red giant', 9500, 29300000, true, false);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 3, true);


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

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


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
-- Name: asteroid asteroid_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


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

