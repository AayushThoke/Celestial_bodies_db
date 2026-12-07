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
    number_of_star integer,
    galaxy_id integer NOT NULL,
    galaxy_shape text,
    name character varying(100) NOT NULL,
    distance_of_galaxy_in_light_years numeric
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
    name character varying(100) NOT NULL,
    moon_id integer NOT NULL,
    distance_from_planet numeric NOT NULL,
    planet_id integer NOT NULL,
    size_of_moon_in_km numeric NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    number_of_moon integer,
    distance_from_earth numeric NOT NULL,
    belongs_to_solar_system boolean,
    star_id integer NOT NULL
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
-- Name: solar_system; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.solar_system (
    planet_id integer NOT NULL,
    solar_system_id integer NOT NULL,
    name character varying(100) NOT NULL,
    orbital_order integer NOT NULL,
    has_rings boolean DEFAULT false NOT NULL
);


ALTER TABLE public.solar_system OWNER TO freecodecamp;

--
-- Name: solar_system_solar_system_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.solar_system_solar_system_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.solar_system_solar_system_id_seq OWNER TO freecodecamp;

--
-- Name: solar_system_solar_system_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.solar_system_solar_system_id_seq OWNED BY public.solar_system.solar_system_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    belongs_to_milkyway boolean,
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    distance_of_star_from_earth_in_light_years numeric
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: solar_system solar_system_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.solar_system ALTER COLUMN solar_system_id SET DEFAULT nextval('public.solar_system_solar_system_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1000000, 2, 'Spiral', 'Andromeda', 2537000);
INSERT INTO public.galaxy VALUES (40000, 3, 'Spiral', 'Triangulum', 2730000);
INSERT INTO public.galaxy VALUES (1000000, 4, 'Elliptical', 'Messier 87', 53490000);
INSERT INTO public.galaxy VALUES (100000, 5, 'Spiral', 'Sombrero', 29350000);
INSERT INTO public.galaxy VALUES (100000, 6, 'Spiral', 'Whirlpool', 23160000);
INSERT INTO public.galaxy VALUES (1000000, 7, 'Spiral', 'Pinwheel', 20870000);
INSERT INTO public.galaxy VALUES (100000, 8, 'Elliptical', 'Centaurus A', 13050000);
INSERT INTO public.galaxy VALUES (30000, 9, 'Irregular', 'Large Magellanic Cloud', 158200);
INSERT INTO public.galaxy VALUES (3000, 10, 'Irregular', 'Small Magellanic Cloud', 199000);
INSERT INTO public.galaxy VALUES (100000, 1, 'Barred Spiral', 'Milky Way', 1);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES ('Moon', 1, 384400, 3, 3474.8);
INSERT INTO public.moon VALUES ('Phobos', 2, 9376, 4, 22.2);
INSERT INTO public.moon VALUES ('Deimos', 3, 23463, 4, 12.4);
INSERT INTO public.moon VALUES ('Io', 4, 421700, 5, 3643.2);
INSERT INTO public.moon VALUES ('Europa', 5, 671034, 5, 3121.6);
INSERT INTO public.moon VALUES ('Ganymede', 6, 1070412, 5, 5268.2);
INSERT INTO public.moon VALUES ('Callisto', 7, 1882709, 5, 4820.6);
INSERT INTO public.moon VALUES ('Amalthea', 8, 181365, 5, 167.0);
INSERT INTO public.moon VALUES ('Titan', 9, 1221870, 6, 5149.5);
INSERT INTO public.moon VALUES ('Enceladus', 10, 237948, 6, 504.2);
INSERT INTO public.moon VALUES ('Mimas', 11, 185539, 6, 396.4);
INSERT INTO public.moon VALUES ('Rhea', 12, 527108, 6, 1527.6);
INSERT INTO public.moon VALUES ('Iapetus', 13, 3560820, 6, 1469.0);
INSERT INTO public.moon VALUES ('Dione', 14, 377396, 6, 1122.8);
INSERT INTO public.moon VALUES ('Titania', 15, 435910, 7, 1576.8);
INSERT INTO public.moon VALUES ('Oberon', 16, 583520, 7, 1522.8);
INSERT INTO public.moon VALUES ('Umbriel', 17, 266000, 7, 1169.4);
INSERT INTO public.moon VALUES ('Ariel', 18, 191020, 7, 1157.8);
INSERT INTO public.moon VALUES ('Triton', 19, 354759, 8, 2706.8);
INSERT INTO public.moon VALUES ('Charon', 20, 19591, 9, 1212.0);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES ('Mercury', 1, 0, 0.00001, true, 1);
INSERT INTO public.planet VALUES ('Venus', 2, 0, 0.000004, true, 1);
INSERT INTO public.planet VALUES ('Earth', 3, 1, 0, true, 1);
INSERT INTO public.planet VALUES ('Mars', 4, 2, 0.000015, true, 1);
INSERT INTO public.planet VALUES ('Jupiter', 5, 95, 0.000082, true, 1);
INSERT INTO public.planet VALUES ('Saturn', 6, 146, 0.00015, true, 1);
INSERT INTO public.planet VALUES ('Uranus', 7, 28, 0.0003, true, 1);
INSERT INTO public.planet VALUES ('Neptune', 8, 16, 0.00047, true, 1);
INSERT INTO public.planet VALUES ('Pluto', 9, 5, 0.00062, true, 1);
INSERT INTO public.planet VALUES ('Ceres', 10, 0, 0.00004, true, 1);
INSERT INTO public.planet VALUES ('Proxima Centauri b', 11, 0, 4.24, false, 2);
INSERT INTO public.planet VALUES ('Proxima Centauri d', 12, 0, 4.24, false, 2);
INSERT INTO public.planet VALUES ('Sirius b1', 13, 1, 8.6, false, 3);
INSERT INTO public.planet VALUES ('Betelgeuse I', 14, 3, 642.5, false, 4);
INSERT INTO public.planet VALUES ('Rigel Prime', 15, 4, 860.0, false, 5);


--
-- Data for Name: solar_system; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.solar_system VALUES (1, 1, 'Mercury', 1, false);
INSERT INTO public.solar_system VALUES (2, 2, 'Venus', 2, false);
INSERT INTO public.solar_system VALUES (3, 3, 'Earth', 3, false);
INSERT INTO public.solar_system VALUES (4, 4, 'Mars', 4, false);
INSERT INTO public.solar_system VALUES (5, 5, 'Jupiter', 6, true);
INSERT INTO public.solar_system VALUES (6, 6, 'Saturn', 7, true);
INSERT INTO public.solar_system VALUES (7, 7, 'Uranus', 8, true);
INSERT INTO public.solar_system VALUES (8, 8, 'Neptune', 9, true);
INSERT INTO public.solar_system VALUES (9, 9, 'Pluto', 10, false);
INSERT INTO public.solar_system VALUES (10, 10, 'Ceres', 5, false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, true, 1, 'Sun', 0.0000158);
INSERT INTO public.star VALUES (2, true, 1, 'Proxima Centauri', 4.2465);
INSERT INTO public.star VALUES (3, true, 1, 'Sirius', 8.611);
INSERT INTO public.star VALUES (4, true, 1, 'Betelgeuse', 642.5);
INSERT INTO public.star VALUES (5, true, 1, 'Rigel', 860.0);
INSERT INTO public.star VALUES (6, false, 2, 'Alpheratz', 97.0);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 11, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 15, true);


--
-- Name: solar_system_solar_system_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.solar_system_solar_system_id_seq', 10, true);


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
-- Name: solar_system solar_system_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.solar_system
    ADD CONSTRAINT solar_system_name_key UNIQUE (name);


--
-- Name: solar_system solar_system_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.solar_system
    ADD CONSTRAINT solar_system_pkey PRIMARY KEY (solar_system_id);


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
-- Name: solar_system solar_system_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.solar_system
    ADD CONSTRAINT solar_system_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

