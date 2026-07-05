-- basic tables for first migration

create table events
(
    sequence_number BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    aggregate_type  VARCHAR(64) NOT NULL,
    aggregate_id    UUID        NOT NULL,
    event_type      VARCHAR(64) NOT NULL,
    payload         JSONB       NOT NULL,
    occurred_at     TIMESTAMPTZ NOT NULL DEFAULT now()
);

create index idx_events_aggregate on events (aggregate_id, sequence_number);

create table materials
(
    id       UUID PRIMARY KEY,
    name     VARCHAR(64)    NOT NULL UNIQUE,
    category VARCHAR(64)    NOT NULL,
    rarity   INT            NOT NULL,
    weight   NUMERIC(10, 2) NOT NULL
);

create table currencies
(
    id            UUID PRIMARY KEY,
    name          VARCHAR(64)    NOT NULL UNIQUE,
    code          VARCHAR(8)     NOT NULL UNIQUE,
    exchange_rate NUMERIC(18, 8) NOT NULL,
    is_base       BOOLEAN        NOT NULL DEFAULT false
);

create table stalls
(
    id             UUID PRIMARY KEY,
    name           VARCHAR(64)    NOT NULL UNIQUE,
    balance        NUMERIC(18, 8) NOT NULL DEFAULT 0,
    exposure_limit NUMERIC(18, 8) NOT NULL
);

create table individuals
(
    id          UUID PRIMARY KEY,
    name        VARCHAR(64)    NOT NULL UNIQUE,
    balance     NUMERIC(18, 8) NOT NULL DEFAULT 0,
    max_storage NUMERIC(10, 2) NOT NULL
);