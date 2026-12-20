CREATE TABLE product(
    product_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    sku text NOT NULL UNIQUE,
    product_name text NOT NULL,
    description text,
    product_category_id bigint NOT NULL,
    unit_of_measure text NOT NULL,
    unit_price numeric(10, 2) CHECK (unit_price >= 0),
    status text NOT NULL DEFAULT 'inactive' CHECK (status IN('active', 'inactive')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_category_id) REFERENCES public.product_category(category_id) ON DELETE RESTRICT
);