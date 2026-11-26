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
    name character varying(50) NOT NULL,
    description text,
    galaxy_type character varying(50),
    is_spherical boolean,
    distance_from_earth numeric,
    age_in_millions_of_years numeric,
    number_of_stars integer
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
    name character varying(50) NOT NULL,
    planet_id integer NOT NULL,
    description text,
    is_spherical boolean,
    distance_from_earth numeric,
    age_in_millions_of_years numeric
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
    name character varying(50) NOT NULL,
    star_id integer NOT NULL,
    description text,
    has_life boolean,
    distance_from_earth numeric,
    age_in_millions_of_years numeric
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
-- Name: planet_types; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet_types (
    planet_types_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text
);


ALTER TABLE public.planet_types OWNER TO freecodecamp;

--
-- Name: planet_types_planet_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_types_planet_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_types_planet_type_id_seq OWNER TO freecodecamp;

--
-- Name: planet_types_planet_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_types_planet_type_id_seq OWNED BY public.planet_types.planet_types_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    galaxy_id integer NOT NULL,
    description text,
    is_spherical boolean,
    distance_from_earth numeric,
    age_in_millions_of_years numeric,
    planets_in_system integer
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
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: planet_types planet_types_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_types ALTER COLUMN planet_types_id SET DEFAULT nextval('public.planet_types_planet_type_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy', 'Spiral', true, 0, 13600, 100000);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'A nearby large galaxy', 'Spiral', true, 2537000, 10000, 1000000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'A small spiral galaxy', 'Spiral', true, 2730000, 10000, 40000);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 'A well known spiral galaxy', 'Spiral', true, 23000000, 10000, 100000);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'A bright galaxy with a large central bulge', 'Spiral', true, 31000000, 9000, 800000);
INSERT INTO public.galaxy VALUES (6, 'Pinwheel', 'A face-on spiral galaxy', 'Spiral', true, 21000000, 10000, 100000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 'Earth natural satellite', true, 0.000384, 4500);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 'A small moon of Mars', false, 0.000009, 4500);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 'The smaller outer moon of Mars', false, 0.000023, 4500);
INSERT INTO public.moon VALUES (4, 'Io', 5, 'A volcanic moon of Jupiter', true, 0.000628, 4500);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 'An icy moon of Jupiter', true, 0.00067, 4500);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 'The largest moon of Jupiter', true, 0.00107, 4500);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 'An ancient moon of Jupiter', true, 0.00188, 4500);
INSERT INTO public.moon VALUES (8, 'Titan', 6, 'A large moon of Saturn', true, 0.00127, 4500);
INSERT INTO public.moon VALUES (9, 'Rhea', 6, 'A moon of Saturn', true, 0.00153, 4500);
INSERT INTO public.moon VALUES (10, 'Iapetus', 6, 'A two-toned moon of Saturn', true, 0.00356, 4500);
INSERT INTO public.moon VALUES (11, 'Dione', 6, 'An icy moon of Saturn', true, 0.00122, 4500);
INSERT INTO public.moon VALUES (12, 'Tethys', 6, 'A moon with a large crater', true, 0.00122, 4500);
INSERT INTO public.moon VALUES (13, 'Enceladus', 6, 'An icy moon with water plumes', true, 0.00127, 4500);
INSERT INTO public.moon VALUES (14, 'Mimas', 6, 'A small moon of Saturn', true, 0.00124, 4500);
INSERT INTO public.moon VALUES (15, 'Miranda', 7, 'A small moon of Uranus', true, 0.0026, 4500);
INSERT INTO public.moon VALUES (16, 'Ariel', 7, 'A bright moon of Uranus', true, 0.0026, 4500);
INSERT INTO public.moon VALUES (17, 'Umbriel', 7, 'A dark moon of Uranus', true, 0.00266, 4500);
INSERT INTO public.moon VALUES (18, 'Titania', 7, 'The largest moon of Uranus', true, 0.00272, 4500);
INSERT INTO public.moon VALUES (19, 'Oberon', 7, 'An outer moon of Uranus', true, 0.00289, 4500);
INSERT INTO public.moon VALUES (20, 'Triton', 8, 'A large moon of Neptune', true, 0.00435, 4500);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'The smallest planet in our solar system', false, 0.00003, 4500);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'A hot planet with a thick atmosphere', false, 0.00004, 4500);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Our home planet', true, 0, 4500);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'The red planet', false, 0.00006, 4500);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 'The largest planet in our solar system', false, 0.00008, 4500);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'A gas giant with prominent rings', false, 0.00009, 4500);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 'An ice giant that rotates on its side', false, 0.0001, 4500);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 'A distant blue ice giant', false, 0.00012, 4500);
INSERT INTO public.planet VALUES (9, 'Proxima b', 3, 'A planet orbiting Proxima Centauri', false, 4.2, 4800);
INSERT INTO public.planet VALUES (10, 'Alpha Centauri Bb', 4, 'A planet candidate near Alpha Centauri', false, 4.4, 5000);
INSERT INTO public.planet VALUES (11, 'Kepler-22b', 5, 'A planet outside our solar system', false, 600, 4000);
INSERT INTO public.planet VALUES (12, 'TRAPPIST-1e', 6, 'A planet orbiting a small red star', false, 39, 7600);


--
-- Data for Name: planet_types; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet_types VALUES (1, 'Terrestrial', 'A rocky planet with a solid surface');
INSERT INTO public.planet_types VALUES (2, 'Gas Giant', 'A large planet made mostly of gas');
INSERT INTO public.planet_types VALUES (3, 'Ice Giant', 'A planet with a cold atmosphere rich in icy materials');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'The star at the center of our solar system', true, 0, 4600, 8);
INSERT INTO public.star VALUES (2, 'Sirius', 1, 'A bright star in the night sky', true, 8.6, 242, 0);
INSERT INTO public.star VALUES (3, 'Proxima Centauri', 1, 'The closest known star to the Sun', true, 4.2, 4850, 1);
INSERT INTO public.star VALUES (4, 'Alpha Centauri A', 1, 'A Sun-like star near the Sun', true, 4.4, 5000, 0);
INSERT INTO public.star VALUES (5, 'Betelgeuse', 1, 'A red supergiant star', true, 642.5, 10, 0);
INSERT INTO public.star VALUES (6, 'Vega', 1, 'A bright star in the constellation Lyra', true, 25, 455, 0);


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
-- Name: planet_types_planet_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_types_planet_type_id_seq', 3, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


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
-- Name: planet_types planet_types_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_types
    ADD CONSTRAINT planet_types_name_key UNIQUE (name);


--
-- Name: planet_types planet_types_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_types
    ADD CONSTRAINT planet_types_pkey PRIMARY KEY (planet_types_id);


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

