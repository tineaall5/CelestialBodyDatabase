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
    name character varying(100) NOT NULL,
    galaxy_type character varying(50) NOT NULL,
    diameter_kly integer NOT NULL,
    has_life boolean NOT NULL,
    description text
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.galaxy ALTER COLUMN galaxy_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.galaxy_galaxy_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    radius_km integer NOT NULL,
    tidally_locked boolean NOT NULL,
    description text
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.moon ALTER COLUMN moon_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.moon_moon_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: nebula; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.nebula (
    nebula_id integer NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_id integer,
    size_ly integer NOT NULL,
    ionized boolean NOT NULL,
    notes text
);


ALTER TABLE public.nebula OWNER TO freecodecamp;

--
-- Name: nebula_nebula_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.nebula ALTER COLUMN nebula_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.nebula_nebula_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    radius_km integer NOT NULL,
    mass_earth numeric(8,3),
    habitable boolean NOT NULL,
    description text
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.planet ALTER COLUMN planet_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.planet_planet_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    mass_solar numeric(6,2) NOT NULL,
    age_million_years integer,
    is_main_sequence boolean NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.star ALTER COLUMN star_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.star_star_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (1, 'Milky Way', 'Spiral', 105, true, 'Home galaxy');
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (2, 'Andromeda', 'Spiral', 220, false, 'Closest major galaxy');
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (3, 'Triangulum', 'Spiral', 60, false, 'Small spiral galaxy');
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (4, 'Sombrero', 'Elliptical', 50, false, 'Bright central bulge');
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (5, 'Whirlpool', 'Spiral', 77, false, 'Interacting galaxy');
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (6, 'Pinwheel', 'Spiral', 170, false, 'Large grand-design spiral');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (1, 'Moon', 1, 1737, true, 'Earth Moon');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (2, 'Phobos', 2, 11, true, 'Mars moon');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (3, 'Deimos', 2, 6, true, 'Mars moon');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (4, 'Europa', 3, 1560, true, 'Icy moon');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (5, 'Ganymede', 3, 2634, true, 'Largest moon');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (6, 'Callisto', 3, 2410, true, 'Cratered');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (7, 'Io', 3, 1821, true, 'Volcanic');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (8, 'Aphrodite', 4, 300, true, 'Small moon');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (9, 'Shadow', 5, 800, true, 'Dark moon');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (10, 'Light', 5, 600, true, 'Bright moon');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (11, 'Storm', 6, 1200, true, 'Violent storms');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (12, 'S1-A', 7, 200, true, 'Rocky');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (13, 'S1-B', 7, 250, true, 'Dusty');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (14, 'S2-A', 8, 300, true, 'Gas moon');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (15, 'Prime-1', 9, 900, true, 'Main moon');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (16, 'Prime-2', 9, 400, true, 'Small companion');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (17, 'A-Ring', 10, 200, true, 'Ring object');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (18, 'Tri-A', 11, 500, true, 'Cold moon');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (19, 'Tri-B', 11, 300, true, 'Ice');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (20, 'Tri-C', 12, 350, true, 'Rock');


--
-- Data for Name: nebula; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.nebula OVERRIDING SYSTEM VALUE VALUES (1, 'Orion Nebula', 1, 24, true, 'Star forming');
INSERT INTO public.nebula OVERRIDING SYSTEM VALUE VALUES (2, 'Andromeda Cloud', 2, 30, false, 'Cold gas region');
INSERT INTO public.nebula OVERRIDING SYSTEM VALUE VALUES (3, 'Triangulum Mist', 3, 18, true, 'Bright emission');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (1, 'Earth', 1, 6371, 1.000, true, 'Our home');
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (2, 'Mars', 1, 3389, 0.107, false, 'Red planet');
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (3, 'Jupiter', 1, 69911, 317.800, false, 'Gas giant');
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (4, 'Venus', 1, 6051, 0.815, false, 'Hot planet');
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (5, 'Proxima b', 3, 7200, 1.300, true, 'Exoplanet');
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (6, 'Centauri Bb', 2, 15000, 4.200, false, 'Gas world');
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (7, 'Sirius I', 4, 5000, 0.500, false, 'Rocky');
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (8, 'Sirius II', 4, 42000, 50.000, false, 'Gas giant');
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (9, 'Andromeda Prime', 5, 8000, 2.000, true, 'Habitable');
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (10, 'Andromeda II', 5, 6000, 1.100, false, 'Rocky');
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (11, 'Triangulum One', 6, 7000, 1.300, true, 'Life possible');
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (12, 'Triangulum Two', 6, 9000, 3.000, false, 'Dense atmosphere');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (1, 'Sun', 1, 1.00, 4600, true);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (2, 'Alpha Centauri', 1, 1.10, 5000, true);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (3, 'Proxima Centauri', 1, 0.12, 4500, true);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (4, 'Sirius', 1, 2.10, 300, true);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (5, 'Andromeda Star A', 2, 1.50, 2000, true);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (6, 'Triangulum Star B', 3, 0.90, 3500, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: nebula_nebula_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.nebula_nebula_id_seq', 3, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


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
-- Name: nebula nebula_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nebula
    ADD CONSTRAINT nebula_name_key UNIQUE (name);


--
-- Name: nebula nebula_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nebula
    ADD CONSTRAINT nebula_pkey PRIMARY KEY (nebula_id);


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
-- Name: nebula nebula_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nebula
    ADD CONSTRAINT nebula_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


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

