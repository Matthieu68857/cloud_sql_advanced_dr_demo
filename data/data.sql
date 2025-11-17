CREATE TABLE public.products (
    product_id integer NOT NULL,
    name character varying(255) NOT NULL,
    description text DEFAULT 'Not available'::text,
    price double precision DEFAULT ((random() * (((10)::numeric - 0.1))::double precision) + (0.1)::double precision)
);