CREATE TABLE inventory_batch(
    batch_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_id bigint NOT NULL,
    batch_number text NOT NULL check (batch_number ~ '[^[:space:]]'),
    date_type text NOT NULL check (date_type IN ('best_before', 'expiration')),
    label_date date NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES public.product(product_id) ON DELETE RESTRICT,
    CONSTRAINT unique_product_batch UNIQUE (product_id, batch_number)
);

