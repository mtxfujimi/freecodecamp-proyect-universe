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
    name character varying(50),
    description text,
    distance integer,
    age integer NOT NULL,
    mass numeric(10,2) NOT NULL,
    life boolean,
    active boolean,
    star_id integer
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50),
    distance integer,
    mass numeric(10,2) NOT NULL,
    description text,
    life boolean,
    active boolean,
    age integer NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(50),
    age integer NOT NULL,
    distance integer,
    mass numeric(10,2) NOT NULL,
    description text,
    life boolean,
    active boolean,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(50),
    age integer NOT NULL,
    distance integer,
    mass numeric(10,2) NOT NULL,
    description text,
    life boolean,
    active boolean,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50),
    age integer NOT NULL,
    distance integer,
    mass numeric(10,2) NOT NULL,
    description text,
    life boolean,
    active boolean,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_id_seq OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_id_seq OWNED BY public.star.star_id;


--
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_id_seq'::regclass);


--
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', 'The largest object in the asteroid belt and a classified dwarf planet.', 413, 4500, 0.00, false, false, 1);
INSERT INTO public.asteroid VALUES (2, 'Vesta', 'One of the largest asteroids, known for its bright surface and giant south pole crater.', 353, 4500, 0.00, false, false, 1);
INSERT INTO public.asteroid VALUES (3, 'Pallas', 'The second asteroid to be discovered, with a highly inclined orbital path.', 414, 4500, 0.00, false, false, 1);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 0, 1.50, 'Ours home', true, false, 13600);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 2, 1.20, 'The closest neigboor', false, true, 10000);
INSERT INTO public.galaxy VALUES (3, 'HAT', 29, 0.80, 'Famous by his shiny core', false, true, 13200);
INSERT INTO public.galaxy VALUES (4, 'Maffei 1', 11, 1.20, 'Elyptic giant', false, false, 13000);
INSERT INTO public.galaxy VALUES (5, 'Wheel', 500, 0.30, 'Famous by his ring form', false, true, 10000);
INSERT INTO public.galaxy VALUES (6, 'Hoag', 600, 0.70, 'Strange galaxy with a blue ring', false, false, 11000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 4500, 384400, 0.01, 'Earths only natural sattelite', false, false, 1);
INSERT INTO public.moon VALUES (2, 'Phobos', 4600, 9377, 0.00, 'The larger martian sattelite', false, false, 5);
INSERT INTO public.moon VALUES (3, 'Deimos', 4600, 23460, 0.00, 'Small and cratered', false, false, 5);
INSERT INTO public.moon VALUES (4, 'Io', 4500, 421700, 0.02, 'Most geologically active body with over 400 volcanoes.', false, true, 6);
INSERT INTO public.moon VALUES (5, 'Europa', 4500, 670900, 0.01, 'Icy crust with a massive saltwater ocean underneath.', true, false, 6);
INSERT INTO public.moon VALUES (6, 'Ganymede', 4500, 1070400, 0.03, 'The largest moon in the solar system, bigger than Mercury.', false, false, 6);
INSERT INTO public.moon VALUES (7, 'Callisto', 4500, 1882700, 0.02, 'The most heavily cratered object in the solar system.', false, false, 6);
INSERT INTO public.moon VALUES (8, 'Amalthea', 4500, 181365, 0.00, 'Oddly shaped and very red moon of the inner group.', false, false, 6);
INSERT INTO public.moon VALUES (9, 'Titan', 4500, 1221800, 0.02, 'Has a thick atmosphere and liquid hydrocarbon lakes.', true, false, 2);
INSERT INTO public.moon VALUES (10, 'Enceladus', 4500, 237900, 0.00, 'Shoots plumes of water ice into space from its south pole.', true, true, 2);
INSERT INTO public.moon VALUES (11, 'Mimas', 4500, 185520, 0.00, 'Small moon dominated by a giant impact crater called Herschel.', false, false, 2);
INSERT INTO public.moon VALUES (12, 'Dione', 4500, 377396, 0.00, 'Icy moon with bright cliffs and a possible internal ocean.', false, false, 2);
INSERT INTO public.moon VALUES (13, 'Rhea', 4500, 527108, 0.00, 'Highly cratered moon, possibly has its own thin ring system.', false, false, 2);
INSERT INTO public.moon VALUES (14, 'Iapetus', 4500, 3560820, 0.00, 'The "Yin-Yang" moon, with one dark and one light hemisphere.', false, false, 2);
INSERT INTO public.moon VALUES (15, 'Miranda', 4000, 129390, 0.00, 'A patchwork moon with some of the steepest cliffs.', false, false, 12);
INSERT INTO public.moon VALUES (16, 'Ariel', 4000, 191020, 0.00, 'The brightest of the moons orbiting Uranus.', false, false, 12);
INSERT INTO public.moon VALUES (17, 'Umbriel', 4000, 266000, 0.00, 'A very dark moon, covered in large craters.', false, false, 12);
INSERT INTO public.moon VALUES (18, 'Titania', 4000, 435910, 0.00, 'The largest moon of Uranus, with massive canyons.', false, false, 12);
INSERT INTO public.moon VALUES (19, 'Triton', 4500, 354759, 0.00, 'Orbits backwards and has active nitrogen geysers.', false, true, 11);
INSERT INTO public.moon VALUES (20, 'Charon', 4500, 19570, 0.00, 'Plutos massive moon that shares a barycenter with it.', false, false, 3);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Venus', 4500, 108, 0.81, 'A planet with a runayway', false, true, 1);
INSERT INTO public.planet VALUES (2, 'Saturn', 4503, 1433, 95.11, 'Famour for its coompelx ring', false, true, 1);
INSERT INTO public.planet VALUES (4, 'Mercury', 4503, 58, 0.05, 'The smallest planet and closest to the Sun.', false, false, 1);
INSERT INTO public.planet VALUES (5, 'Mars', 4603, 227, 0.10, 'The Red Planet, known for its dust storms and volcanoes.', false, false, 1);
INSERT INTO public.planet VALUES (6, 'Jupiter', 4503, 778, 317.80, 'Gas giant with the Great Red Spot, a massive storm.', false, true, 1);
INSERT INTO public.planet VALUES (3, 'Proxima d', 4850, 4, 0.26, 'A very light planet', false, false, 3);
INSERT INTO public.planet VALUES (7, 'Proxima b', 4850, 7, 1.17, 'An earth-sized exoplanet in the habitable zone.', true, false, 3);
INSERT INTO public.planet VALUES (8, 'Proxima c', 4850, 220, 7.00, 'A super-earth orbiting its star every 5 years.', false, false, 3);
INSERT INTO public.planet VALUES (9, 'Sirius b1', 242, 150, 3.50, 'A rocky planet with extreme surface gravity.', false, true, 2);
INSERT INTO public.planet VALUES (10, 'Vega Prime', 455, 300, 2.10, 'A world of white rocks and intense blue light.', false, false, 5);
INSERT INTO public.planet VALUES (11, 'Orion-9', 10, 5000, 500.00, 'A massive gas giant orbiting a dying red supergiant.', false, true, 4);
INSERT INTO public.planet VALUES (12, 'Rigel Minor', 8, 12000, 0.80, 'A frozen world at the edge of the Rigel system.', false, false, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 4600, 0, 1.00, 'Our star', true, true, 1);
INSERT INTO public.star VALUES (2, 'Sirius A', 242, 8, 2.06, 'The brighest star in the night', false, true, 1);
INSERT INTO public.star VALUES (3, 'Proxima Centauri', 4850, 600, 0.12, 'Small low mass star', false, true, 1);
INSERT INTO public.star VALUES (5, 'Vega', 455, 25, 2.10, 'A bright blue-white star', false, false, 1);
INSERT INTO public.star VALUES (4, 'Betelguese', 10, 642, 16.50, 'Massive red supergiant', false, true, 2);
INSERT INTO public.star VALUES (6, 'Rigel', 8, 860, 21.00, 'A blue supergiant', false, true, 4);


--
-- Name: asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_id_seq', 3, true);


--
-- Name: galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_seq', 6, true);


--
-- Name: moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_id_seq', 20, true);


--
-- Name: planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_id_seq', 12, true);


--
-- Name: star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_seq', 6, true);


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
-- Name: asteroid fk_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT fk_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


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

