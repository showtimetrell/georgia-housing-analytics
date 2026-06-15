-- Table: public.dim_location

-- DROP TABLE IF EXISTS public.dim_location;

CREATE TABLE IF NOT EXISTS public.dim_location
(
    location_id integer NOT NULL DEFAULT nextval('dim_location_location_id_seq'::regclass),
    zipcode character varying(10) COLLATE pg_catalog."default",
    city character varying(50) COLLATE pg_catalog."default",
    county character varying(50) COLLATE pg_catalog."default",
    state character varying(50) COLLATE pg_catalog."default",
    CONSTRAINT dim_location_pkey PRIMARY KEY (location_id)
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.dim_location
    OWNER to postgres;                                                                                                                          -- Table: public.raw_listings

-- DROP TABLE IF EXISTS public.raw_listings;

CREATE TABLE IF NOT EXISTS public.raw_listings
(
    id character varying(50) COLLATE pg_catalog."default",
    stateid character varying(10) COLLATE pg_catalog."default",
    countyid character varying(10) COLLATE pg_catalog."default",
    cityid integer,
    country character varying(10) COLLATE pg_catalog."default",
    date date,
    is_bankowned integer,
    is_forauction integer,
    event character varying(50) COLLATE pg_catalog."default",
    "time" numeric,
    price numeric,
    pricepersqft numeric,
    city character varying(50) COLLATE pg_catalog."default",
    state character varying(50) COLLATE pg_catalog."default",
    yearbuilt integer,
    address character varying(250) COLLATE pg_catalog."default",
    zipcode character varying(10) COLLATE pg_catalog."default",
    longitude numeric,
    latitude numeric,
    hasbadgeocode integer,
    description text COLLATE pg_catalog."default",
    currency character varying(10) COLLATE pg_catalog."default",
    livingarea numeric,
    livingareavalue numeric,
    lotareaunit character varying(20) COLLATE pg_catalog."default",
    bathrooms numeric,
    bedrooms numeric,
    buildingarea numeric,
    parking integer,
    garagespaces numeric,
    hasgarage integer,
    levels character varying(50) COLLATE pg_catalog."default",
    pool integer,
    spa integer,
    newconstruction integer,
    petsallowed integer,
    hometype character varying(50) COLLATE pg_catalog."default",
    county character varying(50) COLLATE pg_catalog."default"
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.raw_listings
    OWNER to postgres;                                                                                                -- Table: public.sales_facts

-- DROP TABLE IF EXISTS public.sales_facts;

CREATE TABLE IF NOT EXISTS public.sales_facts
(
    listing_id character varying(50) COLLATE pg_catalog."default" NOT NULL,
    listed_date date,
    listed_price numeric,
    price_per_sqft numeric,
    bedrooms integer,
    bathrooms numeric,
    square_feet integer,
    yearbuilt integer,
    house_age integer,
    property_age character varying(50) COLLATE pg_catalog."default",
    city character varying(50) COLLATE pg_catalog."default",
    zipcode character varying(10) COLLATE pg_catalog."default",
    county character varying(50) COLLATE pg_catalog."default",
    clean_description text COLLATE pg_catalog."default",
    CONSTRAINT sales_facts_pkey PRIMARY KEY (listing_id)
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.sales_facts
    OWNER to postgres;
