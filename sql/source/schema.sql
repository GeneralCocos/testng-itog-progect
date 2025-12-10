CREATE TABLE IF NOT EXISTS customer (
    customer_id   BIGSERIAL PRIMARY KEY,
    first_name    VARCHAR(50) NOT NULL,
    last_name     VARCHAR(50) NOT NULL,
    birth_date    DATE,
    email         VARCHAR(255),
    phone         VARCHAR(30),
    created_at    TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS account (
    account_id     BIGSERIAL PRIMARY KEY,
    customer_id    BIGINT NOT NULL REFERENCES customer(customer_id),
    account_number VARCHAR(34) NOT NULL,
    currency_code  CHAR(3) NOT NULL,
    balance        NUMERIC(18,2) NOT NULL DEFAULT 0,
    status         VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    opened_at      TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS cards (
    card_id       BIGSERIAL PRIMARY KEY,
    account_id    BIGINT NOT NULL REFERENCES account(account_id),
    pan_last4     CHAR(4) NOT NULL,
    brand         VARCHAR(20),
    card_type     VARCHAR(20),
    issued_at     TIMESTAMPTZ DEFAULT now(),
    expires_at    DATE,
    status        VARCHAR(20) NOT NULL DEFAULT 'ACTIVE'
);

CREATE TABLE IF NOT EXISTS geo_pos (
    geo_pos_id    BIGSERIAL PRIMARY KEY,
    latitude      NUMERIC(10,7),
    longitude     NUMERIC(10,7),
    country       VARCHAR(50),
    city          VARCHAR(50),
    address       VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS transactions (
    txn_id        BIGSERIAL PRIMARY KEY,
    account_id    BIGINT NOT NULL REFERENCES account(account_id),
    card_id       BIGINT REFERENCES cards(card_id),
    amount        NUMERIC(18,2) NOT NULL,
    currency_code CHAR(3) NOT NULL,
    direction     VARCHAR(10) NOT NULL, -- DEBIT / CREDIT
    category      VARCHAR(50),
    merchant      VARCHAR(100),
    geo_pos_id    BIGINT REFERENCES geo_pos(geo_pos_id),
    channel       VARCHAR(20),          -- ATM, POS, WEB, MOBILE
    created_at    TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS web_device (
    event_id      BIGSERIAL PRIMARY KEY,
    customer_id   BIGINT REFERENCES customer(customer_id),
    device_id     VARCHAR(64),
    device_type   VARCHAR(30),
    user_agent    TEXT,
    ip_address    INET,
    event_type    VARCHAR(30),
    event_ts      TIMESTAMPTZ NOT NULL DEFAULT now()
);
