CREATE TABLE employee_confidential(
    employee_id bigint PRIMARY KEY,
    date_of_birth date,
    salary numeric(10,2) CHECK (salary >= 0),
    FOREIGN KEY (employee_id) REFERENCES public.employee(employee_id) ON DELETE RESTRICT
);



-- INSERT INTO public.employee_confidential (employee_id, date_of_birth)
-- VALUES (1, DATE '1995-04-12')
-- RETURNING employee_id, date_of_birth, salary;