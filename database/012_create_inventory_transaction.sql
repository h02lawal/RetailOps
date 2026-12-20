BEGIN;

ALTER TABLE public.inventory_batch
    ADD CONSTRAINT inventory_batch_id_product_key UNIQUE (batch_id, product_id);

CREATE TABLE inventory_transaction(
    operation_id bigint NOT NULL,
    line_no integer NOT NULL check (line_no > 0),
    stock_location_id bigint NOT NULL,
    product_id bigint NOT NULL,
    batch_id bigint,
    quantity_change integer NOT NULL check ( quantity_change <> 0 ),
    FOREIGN KEY (operation_id) REFERENCES public.inventory_operation(operation_id) ON DELETE RESTRICT,
    FOREIGN KEY (stock_location_id, product_id) REFERENCES public.inventory (stock_location_id, product_id) ON DELETE RESTRICT,
    FOREIGN KEY (batch_id, product_id) REFERENCES public.inventory_batch ( batch_id, product_id ) ON DELETE RESTRICT,
    CONSTRAINT inventory_transaction_pk PRIMARY KEY (operation_id, line_no)
);

COMMIT;