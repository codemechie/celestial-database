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
-- Name: blackhole; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.blackhole (
    blackhole_id integer NOT NULL,
    name character varying(300) NOT NULL,
    mass integer,
    galaxy_id integer
);


ALTER TABLE public.blackhole OWNER TO freecodecamp;

--
-- Name: blackhole_blackhole_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.blackhole_blackhole_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.blackhole_blackhole_id_seq OWNER TO freecodecamp;

--
-- Name: blackhole_blackhole_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.blackhole_blackhole_id_seq OWNED BY public.blackhole.blackhole_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(300) NOT NULL,
    galaxy_types character varying(50),
    number_of_stars integer,
    age_in_millions_of_years integer,
    description text,
    has_black_hole boolean NOT NULL,
    size numeric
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
    name character varying(300) NOT NULL,
    radius integer,
    distance_from_earth numeric,
    description text,
    has_water boolean NOT NULL,
    is_spherical boolean NOT NULL,
    planet_id integer NOT NULL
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
    name character varying(300) NOT NULL,
    planet_types character varying(50),
    radius integer,
    mass integer,
    description text,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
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
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(300) NOT NULL,
    star_types character varying(50),
    temperature integer,
    luminosity integer,
    description text,
    is_visible boolean NOT NULL,
    age_in_millions_of_years integer,
    galaxy_id integer NOT NULL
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
-- Name: blackhole blackhole_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.blackhole ALTER COLUMN blackhole_id SET DEFAULT nextval('public.blackhole_blackhole_id_seq'::regclass);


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
-- Data for Name: blackhole; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.blackhole VALUES (1, 'Sagittarius A*', 4300000, 1);
INSERT INTO public.blackhole VALUES (2, 'M87*', 650000, 2);
INSERT INTO public.blackhole VALUES (3, 'TON 618', 6600000, 3);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 100000, 13600, 'Our home galaxy', true, 100000.5);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 120000, 10000, 'Nearest spiral galaxy', true, 120000.3);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 40000, 13000, 'Part of Local Group', false, 50000.1);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Spiral', 80000, 12500, 'Bright nucleus', true, 67000.8);
INSERT INTO public.galaxy VALUES (5, 'Pinwheel', 'Spiral', 70000, 11000, 'Face-on spiral', false, 75000.2);
INSERT INTO public.galaxy VALUES (6, 'Whirlpool', 'Spiral', 50000, 10500, 'Interacting galaxy', true, 60000.4);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 1737, 384400, 'Earth natural satellite', false, true, 1);
INSERT INTO public.moon VALUES (2, 'Phobos', 11, 9378, 'Moon of Mars', false, false, 2);
INSERT INTO public.moon VALUES (3, 'Deimos', 6, 23460, 'Smaller moon of Mars', false, false, 2);
INSERT INTO public.moon VALUES (4, 'Io', 1821, 628300, 'Volcanic moon', false, true, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 1560, 628300, 'Icy moon', true, true, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 2634, 628300, 'Largest moon', true, true, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 2410, 628300, 'Heavily cratered', true, true, 5);
INSERT INTO public.moon VALUES (8, 'Titan', 2574, 1275000, 'Largest moon of Saturn', true, true, 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', 252, 1275000, 'Icy geysers', true, true, 6);
INSERT INTO public.moon VALUES (10, 'Mimas', 198, 1275000, 'Death Star moon', false, true, 6);
INSERT INTO public.moon VALUES (11, 'Tethys', 531, 1275000, 'Icy moon', false, true, 6);
INSERT INTO public.moon VALUES (12, 'Dione', 561, 1275000, 'Icy moon with cliffs', false, true, 6);
INSERT INTO public.moon VALUES (13, 'Rhea', 763, 1275000, 'Second largest of Saturn', false, true, 6);
INSERT INTO public.moon VALUES (14, 'Iapetus', 734, 1275000, 'Two-tone moon', false, true, 6);
INSERT INTO public.moon VALUES (15, 'Titania', 788, 2723000, 'Largest moon of Uranus', true, true, 8);
INSERT INTO public.moon VALUES (16, 'Oberon', 761, 2723000, 'Second largest of Uranus', true, true, 8);
INSERT INTO public.moon VALUES (17, 'Umbriel', 584, 2723000, 'Darkest moon of Uranus', false, true, 8);
INSERT INTO public.moon VALUES (18, 'Ariel', 578, 2723000, 'Brightest moon of Uranus', true, true, 8);
INSERT INTO public.moon VALUES (19, 'Miranda', 235, 2723000, 'Smallest major moon', false, true, 8);
INSERT INTO public.moon VALUES (20, 'Triton', 1353, 4370000, 'Largest moon of Neptune', true, true, 7);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 'Terrestrial', 6371, 5972, 'Home planet', true, true, 1);
INSERT INTO public.planet VALUES (2, 'Mars', 'Terrestrial', 3390, 639, 'Red planet', false, true, 1);
INSERT INTO public.planet VALUES (3, 'Venus', 'Terrestrial', 6052, 4867, 'Hottest planet', false, true, 1);
INSERT INTO public.planet VALUES (4, 'Mercury', 'Terrestrial', 2440, 330, 'Closest to Sun', false, true, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Gas Giant', 69911, 189800, 'Largest planet', false, true, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Gas Giant', 58232, 56800, 'Ringed planet', false, true, 1);
INSERT INTO public.planet VALUES (7, 'Neptune', 'Ice Giant', 24622, 10200, 'Windiest planet', false, true, 1);
INSERT INTO public.planet VALUES (8, 'Uranus', 'Ice Giant', 25362, 8680, 'Tilted planet', false, true, 1);
INSERT INTO public.planet VALUES (9, 'Kepler-22b', 'Exoplanet', 12000, 20000, 'Potentially habitable', false, true, 2);
INSERT INTO public.planet VALUES (10, 'Proxima b', 'Exoplanet', 7000, 1500, 'Closest exoplanet', false, true, 5);
INSERT INTO public.planet VALUES (11, 'HD 209458 b', 'Gas Giant', 71494, 22000, 'Hot Jupiter', false, true, 3);
INSERT INTO public.planet VALUES (12, 'TRAPPIST-1d', 'Terrestrial', 5500, 1000, 'Earth-sized exoplanet', false, true, 4);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'G-type', 5778, 1, 'Our star', true, 4600, 1);
INSERT INTO public.star VALUES (2, 'Sirius', 'A-type', 9940, 25, 'Brightest night star', true, 230, 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 'M-type', 3500, 120000, 'Red supergiant', true, 800, 1);
INSERT INTO public.star VALUES (4, 'Vega', 'A-type', 9600, 40, 'Summer star', true, 450, 1);
INSERT INTO public.star VALUES (5, 'Proxima Centauri', 'M-type', 3042, 0, 'Closest star', false, 4850, 1);
INSERT INTO public.star VALUES (6, 'Arcturus', 'K-type', 4286, 170, 'Orange giant', true, 7100, 1);


--
-- Name: blackhole_blackhole_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.blackhole_blackhole_id_seq', 3, true);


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
-- Name: blackhole blackhole_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.blackhole
    ADD CONSTRAINT blackhole_name_key UNIQUE (name);


--
-- Name: blackhole blackhole_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.blackhole
    ADD CONSTRAINT blackhole_pkey PRIMARY KEY (blackhole_id);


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
-- Name: blackhole blackhole_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.blackhole
    ADD CONSTRAINT blackhole_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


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

