CREATE TABLE listing (
    id          UUID PRIMARY KEY,
    title       TEXT NOT NULL,
    description TEXT NOT NULL DEFAULT '',
    status      TEXT NOT NULL DEFAULT 'ACTIVE'
                CHECK (status IN ('ACTIVE', 'RESERVED', 'SOLD')),
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);
