BEGIN;

CREATE TABLE user_account(
    user_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_id bigint UNIQUE,
    username text NOT NULL UNIQUE check (username ~ '[^[:space:]]'),
    status text NOT NULL DEFAULT 'active' check(status IN ('active', 'inactive')),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (employee_id) REFERENCES public.employee(employee_id) ON DELETE RESTRICT
);

ALTER TABLE inventory_operation
    ADD CONSTRAINT inventory_operation_performed_by_fk
    FOREIGN KEY (performed_by_user_id) REFERENCES public.user_account(user_id) ON DELETE RESTRICT;

COMMIT;