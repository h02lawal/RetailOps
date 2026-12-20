CREATE TABLE inventory_batch_location(
    batch_id bigint,
    stock_location_id bigint,
    quantity integer NOT NULL DEFAULT 0 check(quantity >= 0),
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (batch_id) REFERENCES public.inventory_batch(batch_id) ON DELETE RESTRICT,
    FOREIGN KEY (stock_location_id) REFERENCES public.stock_location(stock_location_id) ON DELETE RESTRICT,
    CONSTRAINT inventory_batch_location_pk PRIMARY KEY (batch_id, stock_location_id)
);