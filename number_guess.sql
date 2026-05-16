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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0 NOT NULL,
    best_game integer
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (5, 'raji', 5, 9);
INSERT INTO public.users VALUES (2, 'user_1778955145068', 2, 630);
INSERT INTO public.users VALUES (1, 'user_1778955145069', 5, 67);
INSERT INTO public.users VALUES (19, 'user_1778956597284', 2, 443);
INSERT INTO public.users VALUES (4, 'user_1778955304454', 2, 632);
INSERT INTO public.users VALUES (18, 'user_1778956597285', 5, 319);
INSERT INTO public.users VALUES (3, 'user_1778955304455', 5, 186);
INSERT INTO public.users VALUES (35, 'user_1778957421447', 2, 138);
INSERT INTO public.users VALUES (7, 'user_1778955416772', 2, 325);
INSERT INTO public.users VALUES (34, 'user_1778957421448', 5, 490);
INSERT INTO public.users VALUES (6, 'user_1778955416773', 5, 131);
INSERT INTO public.users VALUES (21, 'user_1778956620955', 2, 122);
INSERT INTO public.users VALUES (9, 'user_1778955455767', 2, 735);
INSERT INTO public.users VALUES (20, 'user_1778956620956', 5, 128);
INSERT INTO public.users VALUES (8, 'user_1778955455768', 5, 22);
INSERT INTO public.users VALUES (11, 'user_1778955717757', 2, 242);
INSERT INTO public.users VALUES (10, 'user_1778955717758', 5, 533);
INSERT INTO public.users VALUES (23, 'user_1778956736231', 2, 48);
INSERT INTO public.users VALUES (13, 'user_1778956255449', 2, 343);
INSERT INTO public.users VALUES (22, 'user_1778956736232', 5, 357);
INSERT INTO public.users VALUES (12, 'user_1778956255450', 5, 204);
INSERT INTO public.users VALUES (15, 'user_1778956366350', 2, 124);
INSERT INTO public.users VALUES (25, 'user_1778956768309', 2, 19);
INSERT INTO public.users VALUES (14, 'user_1778956366351', 5, 116);
INSERT INTO public.users VALUES (24, 'user_1778956768310', 5, 182);
INSERT INTO public.users VALUES (17, 'user_1778956423080', 2, 366);
INSERT INTO public.users VALUES (16, 'user_1778956423081', 5, 149);
INSERT INTO public.users VALUES (27, 'user_1778956783243', 2, 183);
INSERT INTO public.users VALUES (26, 'user_1778956783244', 5, 27);
INSERT INTO public.users VALUES (29, 'user_1778956847472', 2, 356);
INSERT INTO public.users VALUES (28, 'user_1778956847473', 5, 19);
INSERT INTO public.users VALUES (31, 'user_1778957034470', 2, 208);
INSERT INTO public.users VALUES (30, 'user_1778957034471', 5, 22);
INSERT INTO public.users VALUES (33, 'user_1778957281069', 2, 700);
INSERT INTO public.users VALUES (32, 'user_1778957281070', 5, 13);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 35, true);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- PostgreSQL database dump complete
--

