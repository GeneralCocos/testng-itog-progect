CREATE TABLE IF NOT EXISTS customer (
    customer_id   BIGINT,
    first_name    VARCHAR(50),
    last_name     VARCHAR(50),
    birth_date    DATE,
    email         VARCHAR(255),
    phone         VARCHAR(30),
    created_at    TIMESTAMPTZ,
    etl_load_ts   TIMESTAMPTZ
);

CREATE TABLE IF NOT EXISTS account (
    account_id     BIGINT,
    customer_id    BIGINT,
    account_number VARCHAR(34),
    currency_code  CHAR(3),
    balance        NUMERIC(18,2),
    status         VARCHAR(20),
    opened_at      TIMESTAMPTZ,
    etl_load_ts    TIMESTAMPTZ
);

CREATE TABLE IF NOT EXISTS cards (
    card_id       BIGINT,
    account_id    BIGINT,
    pan_last4     CHAR(4),
    brand         VARCHAR(20),
    card_type     VARCHAR(20),
    issued_at     TIMESTAMPTZ,
    expires_at    DATE,
    status        VARCHAR(20),
    etl_load_ts   TIMESTAMPTZ
);

CREATE TABLE IF NOT EXISTS geo_pos (
    geo_pos_id    BIGINT,
    latitude      NUMERIC(10,7),
    longitude     NUMERIC(10,7),
    country       VARCHAR(50),
    city          VARCHAR(50),
    address       VARCHAR(255),
    etl_load_ts   TIMESTAMPTZ
);

CREATE TABLE IF NOT EXISTS transactions (
    txn_id        BIGINT,
    account_id    BIGINT,
    card_id       BIGINT,
    amount        NUMERIC(18,2),
    currency_code CHAR(3),
    direction     VARCHAR(10),
    category      VARCHAR(50),
    merchant      VARCHAR(100),
    geo_pos_id    BIGINT,
    channel       VARCHAR(20),
    created_at    TIMESTAMPTZ,
    etl_load_ts   TIMESTAMPTZ
);

CREATE TABLE IF NOT EXISTS web_device (
    event_id      BIGINT,
    customer_id   BIGINT,
    device_id     VARCHAR(64),
    device_type   VARCHAR(30),
    user_agent    TEXT,
    ip_address    INET,
    event_type    VARCHAR(30),
    event_ts      TIMESTAMPTZ,
    etl_load_ts   TIMESTAMPTZ
);
