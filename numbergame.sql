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

DROP DATABASE numbergame;
--
-- Name: numbergame; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE numbergame WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE numbergame OWNER TO freecodecamp;

\connect numbergame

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer NOT NULL,
    guesses integer NOT NULL,
    CONSTRAINT games_guesses_check CHECK ((guesses > 0))
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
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
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 3, 11);
INSERT INTO public.games VALUES (2, 31, 12);
INSERT INTO public.games VALUES (3, 32, 69);
INSERT INTO public.games VALUES (4, 33, 345);
INSERT INTO public.games VALUES (5, 32, 288);
INSERT INTO public.games VALUES (6, 32, 119);
INSERT INTO public.games VALUES (7, 32, 1000);
INSERT INTO public.games VALUES (8, 35, 472);
INSERT INTO public.games VALUES (9, 36, 618);
INSERT INTO public.games VALUES (10, 35, 475);
INSERT INTO public.games VALUES (11, 35, 364);
INSERT INTO public.games VALUES (12, 35, 335);
INSERT INTO public.games VALUES (13, 41, 361);
INSERT INTO public.games VALUES (14, 42, 317);
INSERT INTO public.games VALUES (15, 41, 721);
INSERT INTO public.games VALUES (16, 41, 42);
INSERT INTO public.games VALUES (17, 41, 128);
INSERT INTO public.games VALUES (18, 45, 342);
INSERT INTO public.games VALUES (19, 46, 598);
INSERT INTO public.games VALUES (20, 45, 588);
INSERT INTO public.games VALUES (21, 45, 412);
INSERT INTO public.games VALUES (22, 45, 517);
INSERT INTO public.games VALUES (23, 51, 820);
INSERT INTO public.games VALUES (24, 52, 381);
INSERT INTO public.games VALUES (25, 51, 95);
INSERT INTO public.games VALUES (26, 51, 770);
INSERT INTO public.games VALUES (27, 51, 180);
INSERT INTO public.games VALUES (28, 53, 257);
INSERT INTO public.games VALUES (29, 54, 564);
INSERT INTO public.games VALUES (30, 53, 166);
INSERT INTO public.games VALUES (31, 53, 844);
INSERT INTO public.games VALUES (32, 53, 744);
INSERT INTO public.games VALUES (33, 57, 756);
INSERT INTO public.games VALUES (34, 58, 193);
INSERT INTO public.games VALUES (35, 57, 200);
INSERT INTO public.games VALUES (36, 57, 282);
INSERT INTO public.games VALUES (37, 57, 289);
INSERT INTO public.games VALUES (38, 59, 698);
INSERT INTO public.games VALUES (39, 60, 344);
INSERT INTO public.games VALUES (40, 59, 489);
INSERT INTO public.games VALUES (41, 59, 109);
INSERT INTO public.games VALUES (42, 59, 676);
INSERT INTO public.games VALUES (43, 61, 38);
INSERT INTO public.games VALUES (44, 62, 545);
INSERT INTO public.games VALUES (45, 61, 467);
INSERT INTO public.games VALUES (46, 61, 689);
INSERT INTO public.games VALUES (47, 61, 354);
INSERT INTO public.games VALUES (48, 63, 183);
INSERT INTO public.games VALUES (49, 64, 303);
INSERT INTO public.games VALUES (50, 63, 76);
INSERT INTO public.games VALUES (51, 63, 313);
INSERT INTO public.games VALUES (52, 63, 490);
INSERT INTO public.games VALUES (53, 65, 677);
INSERT INTO public.games VALUES (54, 66, 332);
INSERT INTO public.games VALUES (55, 65, 453);
INSERT INTO public.games VALUES (56, 65, 521);
INSERT INTO public.games VALUES (57, 65, 207);
INSERT INTO public.games VALUES (58, 67, 16);
INSERT INTO public.games VALUES (59, 68, 772);
INSERT INTO public.games VALUES (60, 67, 600);
INSERT INTO public.games VALUES (61, 67, 662);
INSERT INTO public.games VALUES (62, 67, 336);
INSERT INTO public.games VALUES (63, 69, 620);
INSERT INTO public.games VALUES (64, 70, 479);
INSERT INTO public.games VALUES (65, 69, 349);
INSERT INTO public.games VALUES (66, 69, 840);
INSERT INTO public.games VALUES (67, 69, 639);
INSERT INTO public.games VALUES (68, 3, 10);
INSERT INTO public.games VALUES (69, 71, 207);
INSERT INTO public.games VALUES (70, 72, 243);
INSERT INTO public.games VALUES (71, 71, 693);
INSERT INTO public.games VALUES (72, 71, 901);
INSERT INTO public.games VALUES (73, 71, 635);
INSERT INTO public.games VALUES (74, 73, 719);
INSERT INTO public.games VALUES (75, 74, 926);
INSERT INTO public.games VALUES (76, 73, 181);
INSERT INTO public.games VALUES (77, 73, 463);
INSERT INTO public.games VALUES (78, 73, 83);
INSERT INTO public.games VALUES (79, 75, 80);
INSERT INTO public.games VALUES (80, 76, 947);
INSERT INTO public.games VALUES (81, 75, 239);
INSERT INTO public.games VALUES (82, 75, 387);
INSERT INTO public.games VALUES (83, 75, 202);
INSERT INTO public.games VALUES (84, 77, 336);
INSERT INTO public.games VALUES (85, 78, 16);
INSERT INTO public.games VALUES (86, 77, 131);
INSERT INTO public.games VALUES (87, 77, 794);
INSERT INTO public.games VALUES (88, 77, 312);
INSERT INTO public.games VALUES (89, 79, 721);
INSERT INTO public.games VALUES (90, 80, 102);
INSERT INTO public.games VALUES (91, 79, 547);
INSERT INTO public.games VALUES (92, 79, 410);
INSERT INTO public.games VALUES (93, 79, 779);
INSERT INTO public.games VALUES (94, 81, 979);
INSERT INTO public.games VALUES (95, 82, 86);
INSERT INTO public.games VALUES (96, 81, 949);
INSERT INTO public.games VALUES (97, 81, 212);
INSERT INTO public.games VALUES (98, 81, 663);
INSERT INTO public.games VALUES (99, 83, 763);
INSERT INTO public.games VALUES (100, 84, 723);
INSERT INTO public.games VALUES (101, 83, 116);
INSERT INTO public.games VALUES (102, 83, 785);
INSERT INTO public.games VALUES (103, 83, 490);
INSERT INTO public.games VALUES (104, 85, 173);
INSERT INTO public.games VALUES (105, 86, 524);
INSERT INTO public.games VALUES (106, 85, 87);
INSERT INTO public.games VALUES (107, 85, 185);
INSERT INTO public.games VALUES (108, 85, 255);
INSERT INTO public.games VALUES (109, 87, 400);
INSERT INTO public.games VALUES (110, 88, 412);
INSERT INTO public.games VALUES (111, 87, 634);
INSERT INTO public.games VALUES (112, 87, 482);
INSERT INTO public.games VALUES (113, 87, 970);
INSERT INTO public.games VALUES (114, 89, 403);
INSERT INTO public.games VALUES (115, 90, 223);
INSERT INTO public.games VALUES (116, 89, 442);
INSERT INTO public.games VALUES (117, 89, 942);
INSERT INTO public.games VALUES (118, 89, 988);
INSERT INTO public.games VALUES (119, 91, 777);
INSERT INTO public.games VALUES (120, 92, 759);
INSERT INTO public.games VALUES (121, 91, 303);
INSERT INTO public.games VALUES (122, 91, 417);
INSERT INTO public.games VALUES (123, 91, 556);
INSERT INTO public.games VALUES (124, 93, 677);
INSERT INTO public.games VALUES (125, 94, 652);
INSERT INTO public.games VALUES (126, 93, 610);
INSERT INTO public.games VALUES (127, 93, 612);
INSERT INTO public.games VALUES (128, 93, 204);
INSERT INTO public.games VALUES (129, 95, 850);
INSERT INTO public.games VALUES (130, 96, 26);
INSERT INTO public.games VALUES (131, 95, 566);
INSERT INTO public.games VALUES (132, 95, 669);
INSERT INTO public.games VALUES (133, 95, 174);
INSERT INTO public.games VALUES (134, 97, 703);
INSERT INTO public.games VALUES (135, 98, 605);
INSERT INTO public.games VALUES (136, 97, 792);
INSERT INTO public.games VALUES (137, 97, 203);
INSERT INTO public.games VALUES (138, 97, 898);
INSERT INTO public.games VALUES (139, 99, 460);
INSERT INTO public.games VALUES (140, 100, 791);
INSERT INTO public.games VALUES (141, 99, 529);
INSERT INTO public.games VALUES (142, 99, 630);
INSERT INTO public.games VALUES (143, 99, 42);
INSERT INTO public.games VALUES (144, 101, 273);
INSERT INTO public.games VALUES (145, 102, 173);
INSERT INTO public.games VALUES (146, 101, 970);
INSERT INTO public.games VALUES (147, 101, 102);
INSERT INTO public.games VALUES (148, 101, 169);
INSERT INTO public.games VALUES (149, 103, 868);
INSERT INTO public.games VALUES (150, 104, 903);
INSERT INTO public.games VALUES (151, 103, 551);
INSERT INTO public.games VALUES (152, 103, 879);
INSERT INTO public.games VALUES (153, 103, 544);
INSERT INTO public.games VALUES (154, 105, 697);
INSERT INTO public.games VALUES (155, 105, 440);
INSERT INTO public.games VALUES (156, 106, 54);
INSERT INTO public.games VALUES (157, 106, 198);
INSERT INTO public.games VALUES (158, 105, 332);
INSERT INTO public.games VALUES (159, 105, 757);
INSERT INTO public.games VALUES (160, 105, 825);
INSERT INTO public.games VALUES (161, 3, 12);
INSERT INTO public.games VALUES (162, 107, 308);
INSERT INTO public.games VALUES (163, 108, 355);
INSERT INTO public.games VALUES (164, 107, 960);
INSERT INTO public.games VALUES (165, 107, 510);
INSERT INTO public.games VALUES (166, 107, 398);
INSERT INTO public.games VALUES (167, 109, 442);
INSERT INTO public.games VALUES (168, 110, 542);
INSERT INTO public.games VALUES (169, 109, 47);
INSERT INTO public.games VALUES (170, 109, 379);
INSERT INTO public.games VALUES (171, 109, 99);
INSERT INTO public.games VALUES (172, 111, 246);
INSERT INTO public.games VALUES (173, 112, 484);
INSERT INTO public.games VALUES (174, 111, 624);
INSERT INTO public.games VALUES (175, 111, 913);
INSERT INTO public.games VALUES (176, 111, 564);
INSERT INTO public.games VALUES (177, 113, 76);
INSERT INTO public.games VALUES (178, 113, 643);
INSERT INTO public.games VALUES (179, 114, 754);
INSERT INTO public.games VALUES (180, 114, 72);
INSERT INTO public.games VALUES (181, 113, 108);
INSERT INTO public.games VALUES (182, 113, 945);
INSERT INTO public.games VALUES (183, 113, 954);
INSERT INTO public.games VALUES (184, 3, 14);
INSERT INTO public.games VALUES (185, 115, 259);
INSERT INTO public.games VALUES (186, 115, 283);
INSERT INTO public.games VALUES (187, 116, 287);
INSERT INTO public.games VALUES (188, 116, 335);
INSERT INTO public.games VALUES (189, 115, 765);
INSERT INTO public.games VALUES (190, 115, 59);
INSERT INTO public.games VALUES (191, 115, 163);
INSERT INTO public.games VALUES (192, 117, 893);
INSERT INTO public.games VALUES (193, 117, 532);
INSERT INTO public.games VALUES (194, 118, 894);
INSERT INTO public.games VALUES (195, 118, 811);
INSERT INTO public.games VALUES (196, 117, 494);
INSERT INTO public.games VALUES (197, 117, 420);
INSERT INTO public.games VALUES (198, 117, 964);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'user_1754862703739');
INSERT INTO public.users VALUES (2, 'user_1754862703738');
INSERT INTO public.users VALUES (3, 'Omar');
INSERT INTO public.users VALUES (4, 'user_1754862865811');
INSERT INTO public.users VALUES (5, 'user_1754862865810');
INSERT INTO public.users VALUES (6, 'user_1754862868753');
INSERT INTO public.users VALUES (7, 'user_1754862868752');
INSERT INTO public.users VALUES (8, 'user_1754862925742');
INSERT INTO public.users VALUES (9, 'user_1754862925741');
INSERT INTO public.users VALUES (10, 'user_1754862930944');
INSERT INTO public.users VALUES (11, 'user_1754862930943');
INSERT INTO public.users VALUES (12, 'user_1754863228383');
INSERT INTO public.users VALUES (13, 'user_1754863228382');
INSERT INTO public.users VALUES (14, 'Oma');
INSERT INTO public.users VALUES (15, 'user_1754863280710');
INSERT INTO public.users VALUES (16, 'user_1754863280709');
INSERT INTO public.users VALUES (17, 'user_1754864274511');
INSERT INTO public.users VALUES (18, 'user_1754864274510');
INSERT INTO public.users VALUES (19, 'user_1754864324600');
INSERT INTO public.users VALUES (20, 'user_1754864324599');
INSERT INTO public.users VALUES (21, 'user_1754864625942');
INSERT INTO public.users VALUES (22, 'user_1754864625941');
INSERT INTO public.users VALUES (23, 'user_1754864724114');
INSERT INTO public.users VALUES (24, 'user_1754864724113');
INSERT INTO public.users VALUES (25, 'user_1754866840771');
INSERT INTO public.users VALUES (26, 'user_1754866840770');
INSERT INTO public.users VALUES (27, 'user_1754866993267');
INSERT INTO public.users VALUES (28, 'user_1754866993266');
INSERT INTO public.users VALUES (29, 'user_1754867073483');
INSERT INTO public.users VALUES (30, 'user_1754867073482');
INSERT INTO public.users VALUES (31, 'oMAR');
INSERT INTO public.users VALUES (32, 'user_1754867545901');
INSERT INTO public.users VALUES (33, 'user_1754867545900');
INSERT INTO public.users VALUES (34, 'jaja');
INSERT INTO public.users VALUES (35, 'user_1754867602668');
INSERT INTO public.users VALUES (36, 'user_1754867602667');
INSERT INTO public.users VALUES (37, 'user_1754867669922');
INSERT INTO public.users VALUES (38, 'user_1754867669921');
INSERT INTO public.users VALUES (39, 'user_1754867706297');
INSERT INTO public.users VALUES (40, 'user_1754867706296');
INSERT INTO public.users VALUES (41, 'user_1754867721861');
INSERT INTO public.users VALUES (42, 'user_1754867721860');
INSERT INTO public.users VALUES (43, 'user_1754867742123');
INSERT INTO public.users VALUES (44, 'user_1754867742122');
INSERT INTO public.users VALUES (45, 'user_1754867767006');
INSERT INTO public.users VALUES (46, 'user_1754867767005');
INSERT INTO public.users VALUES (47, 'user_1754867854721');
INSERT INTO public.users VALUES (48, 'user_1754867854720');
INSERT INTO public.users VALUES (49, 'user_1754867876078');
INSERT INTO public.users VALUES (50, 'user_1754867876077');
INSERT INTO public.users VALUES (51, 'user_1754867911227');
INSERT INTO public.users VALUES (52, 'user_1754867911226');
INSERT INTO public.users VALUES (53, 'user_1754867930527');
INSERT INTO public.users VALUES (54, 'user_1754867930526');
INSERT INTO public.users VALUES (55, 'user_1754867943683');
INSERT INTO public.users VALUES (56, 'user_1754867943682');
INSERT INTO public.users VALUES (57, 'user_1754867981474');
INSERT INTO public.users VALUES (58, 'user_1754867981473');
INSERT INTO public.users VALUES (59, 'user_1754868103087');
INSERT INTO public.users VALUES (60, 'user_1754868103086');
INSERT INTO public.users VALUES (61, 'user_1754868131046');
INSERT INTO public.users VALUES (62, 'user_1754868131045');
INSERT INTO public.users VALUES (63, 'user_1754868186583');
INSERT INTO public.users VALUES (64, 'user_1754868186582');
INSERT INTO public.users VALUES (65, 'user_1754868229642');
INSERT INTO public.users VALUES (66, 'user_1754868229641');
INSERT INTO public.users VALUES (67, 'user_1754868270232');
INSERT INTO public.users VALUES (68, 'user_1754868270231');
INSERT INTO public.users VALUES (69, 'user_1754868303003');
INSERT INTO public.users VALUES (70, 'user_1754868303002');
INSERT INTO public.users VALUES (71, 'user_1754868420208');
INSERT INTO public.users VALUES (72, 'user_1754868420207');
INSERT INTO public.users VALUES (73, 'user_1754868501368');
INSERT INTO public.users VALUES (74, 'user_1754868501367');
INSERT INTO public.users VALUES (75, 'user_1754868576974');
INSERT INTO public.users VALUES (76, 'user_1754868576973');
INSERT INTO public.users VALUES (77, 'user_1754868601310');
INSERT INTO public.users VALUES (78, 'user_1754868601309');
INSERT INTO public.users VALUES (79, 'user_1754868699759');
INSERT INTO public.users VALUES (80, 'user_1754868699758');
INSERT INTO public.users VALUES (81, 'user_1754868717574');
INSERT INTO public.users VALUES (82, 'user_1754868717573');
INSERT INTO public.users VALUES (83, 'user_1754868980193');
INSERT INTO public.users VALUES (84, 'user_1754868980192');
INSERT INTO public.users VALUES (85, 'user_1754869020325');
INSERT INTO public.users VALUES (86, 'user_1754869020324');
INSERT INTO public.users VALUES (87, 'user_1754869041188');
INSERT INTO public.users VALUES (88, 'user_1754869041187');
INSERT INTO public.users VALUES (89, 'user_1754869103057');
INSERT INTO public.users VALUES (90, 'user_1754869103056');
INSERT INTO public.users VALUES (91, 'user_1754869252349');
INSERT INTO public.users VALUES (92, 'user_1754869252348');
INSERT INTO public.users VALUES (93, 'user_1754869291108');
INSERT INTO public.users VALUES (94, 'user_1754869291107');
INSERT INTO public.users VALUES (95, 'user_1754869343368');
INSERT INTO public.users VALUES (96, 'user_1754869343367');
INSERT INTO public.users VALUES (97, 'user_1754869412366');
INSERT INTO public.users VALUES (98, 'user_1754869412365');
INSERT INTO public.users VALUES (99, 'user_1754869483412');
INSERT INTO public.users VALUES (100, 'user_1754869483411');
INSERT INTO public.users VALUES (101, 'user_1754869518028');
INSERT INTO public.users VALUES (102, 'user_1754869518027');
INSERT INTO public.users VALUES (103, 'user_1754869708525');
INSERT INTO public.users VALUES (104, 'user_1754869708524');
INSERT INTO public.users VALUES (105, 'user_1754869812379');
INSERT INTO public.users VALUES (106, 'user_1754869812378');
INSERT INTO public.users VALUES (107, 'user_1754869918582');
INSERT INTO public.users VALUES (108, 'user_1754869918581');
INSERT INTO public.users VALUES (109, 'user_1754869940178');
INSERT INTO public.users VALUES (110, 'user_1754869940177');
INSERT INTO public.users VALUES (111, 'user_1754869976615');
INSERT INTO public.users VALUES (112, 'user_1754869976614');
INSERT INTO public.users VALUES (113, 'user_1754870029176');
INSERT INTO public.users VALUES (114, 'user_1754870029175');
INSERT INTO public.users VALUES (115, 'user_1754870109557');
INSERT INTO public.users VALUES (116, 'user_1754870109556');
INSERT INTO public.users VALUES (117, 'user_1754870189419');
INSERT INTO public.users VALUES (118, 'user_1754870189418');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 198, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 118, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_user_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_user_name_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

