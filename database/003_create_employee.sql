CREATE TABLE employee(
    employee_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name text NOT NULL,
    last_name text NOT NULL,
    employment_start_date date NOT NULL,
    employment_end_date date,
    employment_status text NOT NULL DEFAULT 'active' CHECK (employment_status IN ('active','inactive')),
    created_at TIMESTAMPTZ  NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CHECK (
        employment_end_date IS NULL
        OR employment_end_date >= employment_start_date 
    )
);