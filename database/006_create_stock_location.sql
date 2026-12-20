CREATE TABLE stock_location(
    stock_location_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    store_id bigint NOT NULL,
    location_type text NOT NULL CHECK( location_type IN ('sales_floor', 'backstore')),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (store_id) REFERENCES public.store(store_id) ON DELETE RESTRICT,
    CONSTRAINT unique_stock_location UNIQUE (store_id, location_type)
);