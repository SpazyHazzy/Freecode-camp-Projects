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
    name character varying(60),
    galaxy_type character varying(60),
    description text,
    is_spherical boolean,
    main_id integer NOT NULL,
    star_id integer NOT NULL,
    moon_id integer NOT NULL,
    planet_id integer NOT NULL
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
-- Name: galaxy_main_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_main_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_main_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_main_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_main_id_seq OWNED BY public.galaxy.main_id;


--
-- Name: galaxy_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_moon_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_moon_id_seq OWNED BY public.galaxy.moon_id;


--
-- Name: galaxy_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_planet_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_planet_id_seq OWNED BY public.galaxy.planet_id;


--
-- Name: galaxy_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_star_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_star_id_seq OWNED BY public.galaxy.star_id;


--
-- Name: main; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.main (
    main_id integer NOT NULL,
    name character varying(60) NOT NULL,
    main_type text
);


ALTER TABLE public.main OWNER TO freecodecamp;

--
-- Name: main_main_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.main_main_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.main_main_id_seq OWNER TO freecodecamp;

--
-- Name: main_main_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.main_main_id_seq OWNED BY public.main.main_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(60),
    distance_from_earth_in_lightyears numeric,
    year_discovered integer,
    discoverers_spacecraft_mission text,
    planet_id integer NOT NULL,
    star_id integer NOT NULL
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
-- Name: moon_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_planet_id_seq OWNER TO freecodecamp;

--
-- Name: moon_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_planet_id_seq OWNED BY public.moon.planet_id;


--
-- Name: moon_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_star_id_seq OWNER TO freecodecamp;

--
-- Name: moon_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_star_id_seq OWNED BY public.moon.star_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(60),
    planet_type text,
    distance_from_earth_in_lightyears numeric,
    is_spherical boolean,
    main_id integer NOT NULL,
    star_id integer NOT NULL,
    galaxy_id integer NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: planet_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_galaxy_id_seq OWNED BY public.planet.galaxy_id;


--
-- Name: planet_main_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_main_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_main_id_seq OWNER TO freecodecamp;

--
-- Name: planet_main_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_main_id_seq OWNED BY public.planet.main_id;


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
-- Name: planet_star_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_star_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_star_seq OWNER TO freecodecamp;

--
-- Name: planet_star_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_star_seq OWNED BY public.planet.star_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(60),
    star_type text,
    year_discovered integer,
    who_discovered text,
    main_id integer NOT NULL,
    galaxy_id integer NOT NULL,
    planet_id integer NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: star_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_galaxy_id_seq OWNED BY public.star.galaxy_id;


--
-- Name: star_main_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_main_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_main_id_seq OWNER TO freecodecamp;

--
-- Name: star_main_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_main_id_seq OWNED BY public.star.main_id;


--
-- Name: star_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_planet_id_seq OWNER TO freecodecamp;

--
-- Name: star_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_planet_id_seq OWNED BY public.star.planet_id;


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
-- Name: galaxy main_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN main_id SET DEFAULT nextval('public.galaxy_main_id_seq'::regclass);


--
-- Name: galaxy star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN star_id SET DEFAULT nextval('public.galaxy_star_id_seq'::regclass);


--
-- Name: galaxy moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN moon_id SET DEFAULT nextval('public.galaxy_moon_id_seq'::regclass);


--
-- Name: galaxy planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN planet_id SET DEFAULT nextval('public.galaxy_planet_id_seq'::regclass);


--
-- Name: main main_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.main ALTER COLUMN main_id SET DEFAULT nextval('public.main_main_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: moon planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN planet_id SET DEFAULT nextval('public.moon_planet_id_seq'::regclass);


--
-- Name: moon star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN star_id SET DEFAULT nextval('public.moon_star_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: planet main_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN main_id SET DEFAULT nextval('public.planet_main_id_seq'::regclass);


--
-- Name: planet star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN star_id SET DEFAULT nextval('public.planet_star_seq'::regclass);


--
-- Name: planet galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN galaxy_id SET DEFAULT nextval('public.planet_galaxy_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Name: star main_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN main_id SET DEFAULT nextval('public.star_main_id_seq'::regclass);


--
-- Name: star galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN galaxy_id SET DEFAULT nextval('public.star_galaxy_id_seq'::regclass);


--
-- Name: star planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN planet_id SET DEFAULT nextval('public.star_planet_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral Galaxy', 'Our Home Galaxy', false, 1, 1, 1, 1);
INSERT INTO public.galaxy VALUES (2, 'Canis Major', 'Dwarf Galaxy', 'Current Closest known galaxy', false, 2, 2, 2, 2);
INSERT INTO public.galaxy VALUES (3, 'Ursa Major', 'Dwarf Galaxy', 'Small satelitte galacy of the Milky Way', false, 3, 3, 3, 3);
INSERT INTO public.galaxy VALUES (4, 'Draco II', 'Dwarf Galaxy', ' A dwarf spherodial satelitte galaxy', true, 4, 4, 4, 4);
INSERT INTO public.galaxy VALUES (5, 'Segue I', 'Dwarf Galaxy', 'A satelitte galaxy', false, 5, 5, 5, 5);
INSERT INTO public.galaxy VALUES (6, 'Tucana III', 'Dwarf Galaxy', ' A satelitte galaxy currently being tidally disrupted by the Milky Way', false, 6, 6, 6, 6);
INSERT INTO public.galaxy VALUES (7, NULL, NULL, NULL, NULL, 7, 7, 7, 7);
INSERT INTO public.galaxy VALUES (8, NULL, NULL, NULL, NULL, 8, 8, 8, 8);
INSERT INTO public.galaxy VALUES (9, NULL, NULL, NULL, NULL, 9, 9, 9, 9);
INSERT INTO public.galaxy VALUES (10, NULL, NULL, NULL, NULL, 10, 10, 10, 10);
INSERT INTO public.galaxy VALUES (11, NULL, NULL, NULL, NULL, 11, 11, 11, 11);
INSERT INTO public.galaxy VALUES (12, NULL, NULL, NULL, NULL, 12, 12, 12, 12);
INSERT INTO public.galaxy VALUES (13, NULL, NULL, NULL, NULL, 13, 13, 13, 13);
INSERT INTO public.galaxy VALUES (14, NULL, NULL, NULL, NULL, 14, 14, 14, 14);
INSERT INTO public.galaxy VALUES (15, NULL, NULL, NULL, NULL, 15, 15, 15, 15);
INSERT INTO public.galaxy VALUES (16, NULL, NULL, NULL, NULL, 16, 16, 16, 16);
INSERT INTO public.galaxy VALUES (17, NULL, NULL, NULL, NULL, 17, 17, 17, 17);
INSERT INTO public.galaxy VALUES (18, NULL, NULL, NULL, NULL, 18, 18, 18, 18);
INSERT INTO public.galaxy VALUES (19, NULL, NULL, NULL, NULL, 19, 19, 19, 19);
INSERT INTO public.galaxy VALUES (20, NULL, NULL, NULL, NULL, 20, 20, 20, 20);
INSERT INTO public.galaxy VALUES (21, NULL, NULL, NULL, NULL, 21, 21, 21, 21);


--
-- Data for Name: main; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.main VALUES (1, 'Milky Way', 'Galaxy');
INSERT INTO public.main VALUES (2, 'Canis Major', 'Galaxy');
INSERT INTO public.main VALUES (3, 'Ursa Major III', 'Galaxy');
INSERT INTO public.main VALUES (4, 'Draco II', 'Galaxy');
INSERT INTO public.main VALUES (5, 'Segue II', 'Galaxy');
INSERT INTO public.main VALUES (6, 'Tucana III', 'Galaxy');
INSERT INTO public.main VALUES (7, 'Triton', 'Moon');
INSERT INTO public.main VALUES (8, 'Nereid', 'Moon');
INSERT INTO public.main VALUES (9, 'Naiad', 'Moon');
INSERT INTO public.main VALUES (10, 'Thalassa', 'Moon');
INSERT INTO public.main VALUES (11, 'Despina', 'Moon');
INSERT INTO public.main VALUES (12, 'Galatea', 'Moon');
INSERT INTO public.main VALUES (13, 'Larissa', 'Moon');
INSERT INTO public.main VALUES (14, 'Proteus', 'Moon');
INSERT INTO public.main VALUES (15, 'Halimede', 'Moon');
INSERT INTO public.main VALUES (16, 'Psamathe', 'Moon');
INSERT INTO public.main VALUES (17, 'Sao', 'Moon');
INSERT INTO public.main VALUES (18, 'Laomedia', 'Moon');
INSERT INTO public.main VALUES (19, 'Neso', 'Moon');
INSERT INTO public.main VALUES (20, 'Hippocamp', 'Moon');
INSERT INTO public.main VALUES (21, 'XV unknown', 'Moon');
INSERT INTO public.main VALUES (22, 'XVI unknown', 'Moon');
INSERT INTO public.main VALUES (23, 'Charon', 'Moon');
INSERT INTO public.main VALUES (24, 'Nix', 'Moon');
INSERT INTO public.main VALUES (25, 'Hydra', 'Moon');
INSERT INTO public.main VALUES (26, 'Kerberos', 'Moon');
INSERT INTO public.main VALUES (27, 'Styx', 'Moon');
INSERT INTO public.main VALUES (28, 'Earth', 'Planet');
INSERT INTO public.main VALUES (29, 'Venus', 'Planet');
INSERT INTO public.main VALUES (30, 'Mars', 'Planet');
INSERT INTO public.main VALUES (31, 'Mercury', 'Planet');
INSERT INTO public.main VALUES (32, 'Jupiter', 'Planet');
INSERT INTO public.main VALUES (33, 'Saturn', 'Planet');
INSERT INTO public.main VALUES (34, 'Uranus', 'Planet');
INSERT INTO public.main VALUES (35, 'Neptune', 'Planet');
INSERT INTO public.main VALUES (36, 'Proxima Centauri B', 'Planet');
INSERT INTO public.main VALUES (37, 'Proxima Centauri C', 'Planet');
INSERT INTO public.main VALUES (38, 'Barnards Star B', 'Planet');
INSERT INTO public.main VALUES (39, 'Barnards Star D', 'Planet');
INSERT INTO public.main VALUES (40, 'Ross 128B', 'Planet');
INSERT INTO public.main VALUES (41, 'Luyten B', 'Planet');
INSERT INTO public.main VALUES (42, 'Wolf 359 B', 'Planet');
INSERT INTO public.main VALUES (43, 'Wolf 359 C', 'Planet');
INSERT INTO public.main VALUES (44, 'Lalande 21185B', 'Planet');
INSERT INTO public.main VALUES (45, 'Lalande 21185C', 'Planet');
INSERT INTO public.main VALUES (46, 'Sirius', 'Star');
INSERT INTO public.main VALUES (47, 'Vega', 'Star');
INSERT INTO public.main VALUES (48, 'Proxima Centauri', 'Star');
INSERT INTO public.main VALUES (49, 'Barnards Star', 'Star');
INSERT INTO public.main VALUES (50, 'Van Maneens Star', 'Star');
INSERT INTO public.main VALUES (51, 'Betelgeuse', 'Star');
INSERT INTO public.main VALUES (52, 'Tabbys Star', 'Star');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Triton', NULL, 1846, 'W. Lassell', 1, 1);
INSERT INTO public.moon VALUES (2, 'Nereid', NULL, 1949, 'G. P. Kuiper', 2, 2);
INSERT INTO public.moon VALUES (3, 'Naiad', NULL, 1989, 'Voyager Science Team', 3, 3);
INSERT INTO public.moon VALUES (4, 'Thalassa', NULL, 1989, 'Voyager Science Team', 4, 4);
INSERT INTO public.moon VALUES (5, 'Despina', NULL, 1989, 'Voyager Science Team', 5, 5);
INSERT INTO public.moon VALUES (6, 'Galatea', NULL, 1989, 'Voyager Science Team', 6, 6);
INSERT INTO public.moon VALUES (7, 'Larissa', NULL, 1989, 'Voyager Science Team', 7, 7);
INSERT INTO public.moon VALUES (8, 'Proteus', NULL, 1989, 'Voyager Science Team', 8, 8);
INSERT INTO public.moon VALUES (9, 'Halimede', NULL, 2002, 'M. Holman', 9, 9);
INSERT INTO public.moon VALUES (10, 'Psamathe', NULL, 2003, 'S. S. Sheppard', 10, 10);
INSERT INTO public.moon VALUES (11, 'Sao', NULL, 2002, 'T. Grav', 11, 11);
INSERT INTO public.moon VALUES (12, 'Laomedia', NULL, 2002, 'J. Kavelaars', 12, 12);
INSERT INTO public.moon VALUES (13, 'Neso', NULL, 2002, 'M. Holman', 13, 13);
INSERT INTO public.moon VALUES (14, 'Hippocamp', NULL, 2013, 'M. R. Showalter', 14, 14);
INSERT INTO public.moon VALUES (15, 'XV unamed', NULL, 2002, 'M. Holman', 15, 15);
INSERT INTO public.moon VALUES (16, 'XVI unamed', NULL, 2021, 'S. S. Sheppard', 16, 16);
INSERT INTO public.moon VALUES (17, 'Charon', NULL, 1978, 'J. W. Christy', 17, 17);
INSERT INTO public.moon VALUES (18, 'Nix', NULL, 2005, 'H. A. Weaver', 18, 18);
INSERT INTO public.moon VALUES (19, 'Hydra', NULL, 2005, 'H. A. Weaver', 19, 19);
INSERT INTO public.moon VALUES (20, 'Kerberos', NULL, 2011, 'M. R. Showalter', 20, 20);
INSERT INTO public.moon VALUES (21, 'Styx', NULL, 2012, 'M. R. Showalter', 21, 21);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 'Terrestial', 0, true, 1, 1, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'Terrestial', 0.000003, true, 2, 2, 2);
INSERT INTO public.planet VALUES (3, 'Mars', 'Terrestial', 0.000015, true, 3, 3, 3);
INSERT INTO public.planet VALUES (4, 'Mercury', 'Terrestial', 0.000014, true, 4, 4, 4);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Gas Giant', 0.000054, true, 5, 5, 5);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Gas Giant', 0.00017, true, 6, 6, 6);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice Giant', 0.0003, true, 7, 7, 7);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Ice Giant', 0.0005, true, 8, 8, 8);
INSERT INTO public.planet VALUES (9, 'Proxima Centauri B', 'Terrestial', 4.25, true, 9, 9, 9);
INSERT INTO public.planet VALUES (10, 'Proxima Centauri C', 'Terrestial', 4.22, true, 10, 10, 10);
INSERT INTO public.planet VALUES (11, 'Barnards Star B', 'Terrestial', 5.96, true, 11, 11, 11);
INSERT INTO public.planet VALUES (12, 'Barnards Star C', 'Terrestial', 6, true, 12, 12, 12);
INSERT INTO public.planet VALUES (13, 'Ross 128 B', 'Terrestial', 11.03, true, 13, 13, 13);
INSERT INTO public.planet VALUES (14, 'Luyten B', 'Terrestial', 12.2, true, 14, 14, 14);
INSERT INTO public.planet VALUES (15, 'Wolf 359 B', 'Ice Giant', 7.86, true, 15, 15, 15);
INSERT INTO public.planet VALUES (16, 'Wolf 359 C', 'Terrestial', 7.86, true, 16, 16, 16);
INSERT INTO public.planet VALUES (17, 'Lalande 21185B', 'Terrestial', 8.31, true, 17, 17, 17);
INSERT INTO public.planet VALUES (18, 'Lalande 21185 C', 'Gas Giant', 8.31, true, 18, 18, 18);
INSERT INTO public.planet VALUES (19, NULL, NULL, NULL, NULL, 19, 19, 19);
INSERT INTO public.planet VALUES (20, NULL, NULL, NULL, NULL, 20, 20, 20);
INSERT INTO public.planet VALUES (21, NULL, NULL, NULL, NULL, 21, 21, 21);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sirus', 'Main Sequence', 1862, NULL, 1, 1, 1);
INSERT INTO public.star VALUES (2, 'Vega', 'Main Sequence', 1850, NULL, 2, 2, 2);
INSERT INTO public.star VALUES (3, 'Proxima Centuari', 'Red Dwarf', 1915, 'Robert Innes', 3, 3, 3);
INSERT INTO public.star VALUES (4, 'Barnards Star', 'Red Dwarf', 1916, 'E. E. Barnard', 4, 4, 4);
INSERT INTO public.star VALUES (5, 'Van Maneens Star', 'White Dwarf', 1917, 'Adrian Van Maneen', 5, 5, 5);
INSERT INTO public.star VALUES (6, 'Betelgeuse', 'Red Dwarf', 1920, NULL, 6, 6, 6);
INSERT INTO public.star VALUES (7, NULL, NULL, NULL, NULL, 7, 7, 7);
INSERT INTO public.star VALUES (8, NULL, NULL, NULL, NULL, 8, 8, 8);
INSERT INTO public.star VALUES (9, NULL, NULL, NULL, NULL, 9, 9, 9);
INSERT INTO public.star VALUES (10, NULL, NULL, NULL, NULL, 10, 10, 10);
INSERT INTO public.star VALUES (11, NULL, NULL, NULL, NULL, 11, 11, 11);
INSERT INTO public.star VALUES (12, NULL, NULL, NULL, NULL, 12, 12, 12);
INSERT INTO public.star VALUES (13, NULL, NULL, NULL, NULL, 13, 13, 13);
INSERT INTO public.star VALUES (14, NULL, NULL, NULL, NULL, 14, 14, 14);
INSERT INTO public.star VALUES (15, NULL, NULL, NULL, NULL, 15, 15, 15);
INSERT INTO public.star VALUES (16, NULL, NULL, NULL, NULL, 16, 16, 16);
INSERT INTO public.star VALUES (17, NULL, NULL, NULL, NULL, 17, 17, 17);
INSERT INTO public.star VALUES (18, NULL, NULL, NULL, NULL, 18, 18, 18);
INSERT INTO public.star VALUES (19, NULL, NULL, NULL, NULL, 19, 19, 19);
INSERT INTO public.star VALUES (20, NULL, NULL, NULL, NULL, 20, 20, 20);
INSERT INTO public.star VALUES (21, NULL, NULL, NULL, NULL, 21, 21, 21);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: galaxy_main_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_main_id_seq', 6, true);


--
-- Name: galaxy_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_moon_id_seq', 18, true);


--
-- Name: galaxy_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_planet_id_seq', 18, true);


--
-- Name: galaxy_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_star_id_seq', 6, true);


--
-- Name: main_main_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.main_main_id_seq', 1, false);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 1, false);


--
-- Name: moon_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_planet_id_seq', 21, true);


--
-- Name: moon_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_star_id_seq', 21, true);


--
-- Name: planet_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_galaxy_id_seq', 21, true);


--
-- Name: planet_main_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_main_id_seq', 18, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 1, false);


--
-- Name: planet_star_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_star_seq', 18, true);


--
-- Name: star_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_galaxy_id_seq', 6, true);


--
-- Name: star_main_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_main_id_seq', 6, true);


--
-- Name: star_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_planet_id_seq', 18, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 1, false);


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
-- Name: main main_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.main
    ADD CONSTRAINT main_name_key UNIQUE (name);


--
-- Name: main main_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.main
    ADD CONSTRAINT main_pkey PRIMARY KEY (main_id);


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
-- Name: galaxy galaxy_main_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_main_id_fkey FOREIGN KEY (main_id) REFERENCES public.main(main_id);


--
-- Name: galaxy galaxy_main_id_fkey1; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_main_id_fkey1 FOREIGN KEY (main_id) REFERENCES public.main(main_id);


--
-- Name: galaxy galaxy_moon_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_moon_id_fkey FOREIGN KEY (moon_id) REFERENCES public.moon(moon_id);


--
-- Name: galaxy galaxy_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: galaxy galaxy_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: galaxy galaxy_star_id_fkey1; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_star_id_fkey1 FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: galaxy galaxy_star_id_fkey2; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_star_id_fkey2 FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: moon moon_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: planet planet_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: planet planet_main_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_main_id_fkey FOREIGN KEY (main_id) REFERENCES public.main(main_id);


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
-- Name: star star_main_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_main_id_fkey FOREIGN KEY (main_id) REFERENCES public.main(main_id);


--
-- Name: star star_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- PostgreSQL database dump complete
--

