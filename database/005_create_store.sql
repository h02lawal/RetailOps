CREATE TABLE store(
    store_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    store_name text NOT NULL,
    address text NOT NULL,
    city text NOT NULL,
    province_or_state text NOT NULL,
    country text NOT NULL,
    status text NOT NULL DEFAULT 'active' CHECK (status IN ('active','inactive')),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP 
);