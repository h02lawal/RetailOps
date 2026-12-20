CREATE TABLE inventory(
    stock_location_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL DEFAULT 0 CHECK (quantity >= 0),
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (stock_location_id) REFERENCES public.stock_location(stock_location_id) ON DELETE RESTRICT,
    FOREIGN KEY (product_id) REFERENCES public.product(product_id) ON DELETE RESTRICT,

    CONSTRAINT inventory_pk PRIMARY KEY (stock_location_id, product_id)
);