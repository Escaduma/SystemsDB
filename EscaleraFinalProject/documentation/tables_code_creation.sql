BEGIN;


CREATE TABLE IF NOT EXISTS public.crafts
(
    craft_id character varying(3)[] COLLATE pg_catalog."default" NOT NULL,
    craft_name character varying(150)[] COLLATE pg_catalog."default",
    material character varying(500)[] COLLATE pg_catalog."default",
    craft_description text[] COLLATE pg_catalog."default",
    magic_town character varying(200)[] COLLATE pg_catalog."default",
    CONSTRAINT crafts_pkey PRIMARY KEY (craft_id)
);

CREATE TABLE IF NOT EXISTS public.dances
(
    dance_name character varying(200)[] COLLATE pg_catalog."default" NOT NULL,
    dance_type character varying(50)[] COLLATE pg_catalog."default",
    typical_costume text[] COLLATE pg_catalog."default",
    description text[] COLLATE pg_catalog."default",
    state character varying(100)[] COLLATE pg_catalog."default",
    CONSTRAINT dances_pkey PRIMARY KEY (dance_name)
);

CREATE TABLE IF NOT EXISTS public.dishes
(
    dish_id character varying(5)[] COLLATE pg_catalog."default" NOT NULL,
    dish_name character varying(100)[] COLLATE pg_catalog."default",
    main_ingredient character varying(50)[] COLLATE pg_catalog."default",
    dish_type character varying(50)[] COLLATE pg_catalog."default",
    magic_town character varying(200)[] COLLATE pg_catalog."default",
    CONSTRAINT dishes_pkey PRIMARY KEY (dish_id)
);

CREATE TABLE IF NOT EXISTS public.magic_towns
(
    magic_town character varying(200)[] COLLATE pg_catalog."default" NOT NULL,
    state character varying(100)[] COLLATE pg_catalog."default",
    description text[] COLLATE pg_catalog."default",
    year_designated integer[],
    founded_year integer[],
    CONSTRAINT magic_towns_pkey PRIMARY KEY ("magicTown")
);

CREATE TABLE IF NOT EXISTS public."main attraction"
(
    attraction character varying(200)[] COLLATE pg_catalog."default" NOT NULL,
    attraction_type character varying(100)[] COLLATE pg_catalog."default",
    attraction_description text[] COLLATE pg_catalog."default",
    setting character varying(50)[] COLLATE pg_catalog."default",
    magic_town character varying(200)[] COLLATE pg_catalog."default",
    PRIMARY KEY (attraction)
);

CREATE TABLE IF NOT EXISTS public.states
(
    state character varying(100)[] COLLATE pg_catalog."default" NOT NULL,
    description text[] COLLATE pg_catalog."default",
    population integer[],
    climate character varying(75)[] COLLATE pg_catalog."default",
    total_mt integer[],
    capital_city text[] COLLATE pg_catalog."default",
    CONSTRAINT states_pkey PRIMARY KEY (state)
);

CREATE TABLE IF NOT EXISTS public.traditions
(
    tra_name character varying(200)[] COLLATE pg_catalog."default" NOT NULL,
    tra_type character varying(100)[] COLLATE pg_catalog."default",
    month character varying(50)[] COLLATE pg_catalog."default",
    description text[] COLLATE pg_catalog."default",
    key_elements text[] COLLATE pg_catalog."default",
    state character varying(100)[] COLLATE pg_catalog."default",
    CONSTRAINT traditions_pkey PRIMARY KEY (tra_name)
);

ALTER TABLE IF EXISTS public.crafts
    ADD FOREIGN KEY (magic_town)
    REFERENCES public.magic_towns (magic_town) MATCH SIMPLE
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
    NOT VALID;


ALTER TABLE IF EXISTS public.dances
    ADD CONSTRAINT dances_state_fkey FOREIGN KEY (state)
    REFERENCES public.states (state) MATCH SIMPLE
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
    NOT VALID;


ALTER TABLE IF EXISTS public.dishes
    ADD FOREIGN KEY (magic_town)
    REFERENCES public.magic_towns (magic_town) MATCH SIMPLE
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
    NOT VALID;


ALTER TABLE IF EXISTS public.magic_towns
    ADD CONSTRAINT magic_towns_state_fkey FOREIGN KEY (state)
    REFERENCES public.states (state) MATCH SIMPLE
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
    NOT VALID;


ALTER TABLE IF EXISTS public."main attraction"
    ADD FOREIGN KEY (magic_town)
    REFERENCES public.magic_towns (magic_town) MATCH SIMPLE
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
    NOT VALID;


ALTER TABLE IF EXISTS public.traditions
    ADD CONSTRAINT traditions_state_fkey FOREIGN KEY (state)
    REFERENCES public.states (state) MATCH SIMPLE
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
    NOT VALID;

END;
