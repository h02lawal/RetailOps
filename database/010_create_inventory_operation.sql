CREATE TABLE inventory_operation(
    operation_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    operation_type text NOT NULL check (operation_type IN ('opening_balance', 'supplier_receipt', 'replenishment', 'sale', 'transfer_dispatch', 'transfer_receipt', 'adjustment', 'removal')),
    performed_by_user_id bigint NOT NULL,
    request_key UUID NOT NULL,
    payload_fingerprint text NOT NULL,
    reason text,
    posted_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT performer_of_operation UNIQUE (performed_by_user_id, request_key),
    CONSTRAINT inventory_operation_reason_required CHECK (
        operation_type NOT IN ('adjustment', 'removal')
        OR (reason IS NOT NULL AND reason ~ '[^[:space:]]')
        )

);