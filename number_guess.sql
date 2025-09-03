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
-- Name: game; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.game (
    game_id integer NOT NULL,
    user_id integer,
    n_guess integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.game OWNER TO freecodecamp;

--
-- Name: game_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.game_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.game_game_id_seq OWNER TO freecodecamp;

--
-- Name: game_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.game_game_id_seq OWNED BY public.game.game_id;


--
-- Name: players; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.players (
    user_id integer NOT NULL,
    username character varying(22)
);


ALTER TABLE public.players OWNER TO freecodecamp;

--
-- Name: player_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.player_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.player_user_id_seq OWNER TO freecodecamp;

--
-- Name: player_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.player_user_id_seq OWNED BY public.players.user_id;


--
-- Name: game game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.game ALTER COLUMN game_id SET DEFAULT nextval('public.game_game_id_seq'::regclass);


--
-- Name: players user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.players ALTER COLUMN user_id SET DEFAULT nextval('public.player_user_id_seq'::regclass);


--
-- Data for Name: game; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.game VALUES (1, 23, 6);
INSERT INTO public.game VALUES (2, 23, 10);
INSERT INTO public.game VALUES (3, 23, 9);
INSERT INTO public.game VALUES (4, 24, 256);
INSERT INTO public.game VALUES (5, 24, 879);
INSERT INTO public.game VALUES (6, 25, 910);
INSERT INTO public.game VALUES (7, 25, 929);
INSERT INTO public.game VALUES (8, 24, 57);
INSERT INTO public.game VALUES (9, 24, 398);
INSERT INTO public.game VALUES (10, 24, 461);
INSERT INTO public.game VALUES (11, 26, 579);
INSERT INTO public.game VALUES (12, 26, 607);
INSERT INTO public.game VALUES (13, 27, 456);
INSERT INTO public.game VALUES (14, 27, 195);
INSERT INTO public.game VALUES (15, 26, 846);
INSERT INTO public.game VALUES (16, 26, 761);
INSERT INTO public.game VALUES (17, 26, 704);
INSERT INTO public.game VALUES (18, 28, 951);
INSERT INTO public.game VALUES (19, 28, 622);
INSERT INTO public.game VALUES (20, 29, 470);
INSERT INTO public.game VALUES (21, 29, 292);
INSERT INTO public.game VALUES (22, 28, 402);
INSERT INTO public.game VALUES (23, 28, 498);
INSERT INTO public.game VALUES (24, 28, 116);
INSERT INTO public.game VALUES (25, 30, 652);
INSERT INTO public.game VALUES (26, 30, 19);
INSERT INTO public.game VALUES (27, 31, 518);
INSERT INTO public.game VALUES (28, 31, 806);
INSERT INTO public.game VALUES (29, 30, 344);
INSERT INTO public.game VALUES (30, 30, 57);
INSERT INTO public.game VALUES (31, 30, 608);
INSERT INTO public.game VALUES (32, 32, 285);
INSERT INTO public.game VALUES (33, 32, 171);
INSERT INTO public.game VALUES (34, 33, 787);
INSERT INTO public.game VALUES (35, 33, 489);
INSERT INTO public.game VALUES (36, 32, 166);
INSERT INTO public.game VALUES (37, 32, 251);
INSERT INTO public.game VALUES (38, 32, 781);
INSERT INTO public.game VALUES (39, 34, 9);
INSERT INTO public.game VALUES (40, 35, 257);
INSERT INTO public.game VALUES (41, 35, 324);
INSERT INTO public.game VALUES (42, 36, 667);
INSERT INTO public.game VALUES (43, 36, 209);
INSERT INTO public.game VALUES (44, 35, 350);
INSERT INTO public.game VALUES (45, 35, 736);
INSERT INTO public.game VALUES (46, 35, 547);
INSERT INTO public.game VALUES (47, 34, 7);
INSERT INTO public.game VALUES (48, 37, 239);
INSERT INTO public.game VALUES (49, 37, 483);
INSERT INTO public.game VALUES (50, 38, 745);
INSERT INTO public.game VALUES (51, 38, 191);
INSERT INTO public.game VALUES (52, 37, 494);
INSERT INTO public.game VALUES (53, 37, 642);
INSERT INTO public.game VALUES (54, 37, 736);
INSERT INTO public.game VALUES (55, 39, 90);
INSERT INTO public.game VALUES (56, 39, 949);
INSERT INTO public.game VALUES (57, 40, 601);
INSERT INTO public.game VALUES (58, 40, 660);
INSERT INTO public.game VALUES (59, 39, 907);
INSERT INTO public.game VALUES (60, 39, 682);
INSERT INTO public.game VALUES (61, 39, 602);
INSERT INTO public.game VALUES (62, 41, 10);
INSERT INTO public.game VALUES (63, 34, 12);
INSERT INTO public.game VALUES (64, 42, 564);
INSERT INTO public.game VALUES (65, 42, 511);
INSERT INTO public.game VALUES (66, 43, 921);
INSERT INTO public.game VALUES (67, 43, 664);
INSERT INTO public.game VALUES (68, 42, 43);
INSERT INTO public.game VALUES (69, 42, 825);
INSERT INTO public.game VALUES (70, 42, 883);
INSERT INTO public.game VALUES (71, 44, 252);
INSERT INTO public.game VALUES (72, 44, 273);
INSERT INTO public.game VALUES (73, 45, 596);
INSERT INTO public.game VALUES (74, 45, 488);
INSERT INTO public.game VALUES (75, 44, 641);
INSERT INTO public.game VALUES (76, 44, 724);
INSERT INTO public.game VALUES (77, 44, 173);


--
-- Data for Name: players; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.players VALUES (19, 'Testkung');
INSERT INTO public.players VALUES (20, 'user_1756932892162');
INSERT INTO public.players VALUES (21, 'user_1756932892161');
INSERT INTO public.players VALUES (22, 'P1k');
INSERT INTO public.players VALUES (23, 'Print');
INSERT INTO public.players VALUES (24, 'user_1756936268753');
INSERT INTO public.players VALUES (25, 'user_1756936268752');
INSERT INTO public.players VALUES (26, 'user_1756936411023');
INSERT INTO public.players VALUES (27, 'user_1756936411022');
INSERT INTO public.players VALUES (28, 'user_1756936484037');
INSERT INTO public.players VALUES (29, 'user_1756936484036');
INSERT INTO public.players VALUES (30, 'user_1756936899196');
INSERT INTO public.players VALUES (31, 'user_1756936899195');
INSERT INTO public.players VALUES (32, 'user_1756937118868');
INSERT INTO public.players VALUES (33, 'user_1756937118867');
INSERT INTO public.players VALUES (34, 'PQ');
INSERT INTO public.players VALUES (35, 'user_1756937366022');
INSERT INTO public.players VALUES (36, 'user_1756937366021');
INSERT INTO public.players VALUES (37, 'user_1756937510743');
INSERT INTO public.players VALUES (38, 'user_1756937510742');
INSERT INTO public.players VALUES (39, 'user_1756937695635');
INSERT INTO public.players VALUES (40, 'user_1756937695634');
INSERT INTO public.players VALUES (41, 'Test');
INSERT INTO public.players VALUES (42, 'user_1756937953461');
INSERT INTO public.players VALUES (43, 'user_1756937953460');
INSERT INTO public.players VALUES (44, 'user_1756937986780');
INSERT INTO public.players VALUES (45, 'user_1756937986779');


--
-- Name: game_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.game_game_id_seq', 77, true);


--
-- Name: player_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.player_user_id_seq', 45, true);


--
-- Name: game game_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.game
    ADD CONSTRAINT game_pkey PRIMARY KEY (game_id);


--
-- Name: players player_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.players
    ADD CONSTRAINT player_pkey PRIMARY KEY (user_id);


--
-- Name: game game_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.game
    ADD CONSTRAINT game_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.players(user_id);


--
-- PostgreSQL database dump complete
--

