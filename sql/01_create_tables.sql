CREATE DATABASE flatshare_db;
USE flatshare_db;

CREATE TABLE housemates (
    housemate_id  INT AUTO_INCREMENT PRIMARY KEY,
    name          VARCHAR(50)  NOT NULL,
    email         VARCHAR(100) NOT NULL UNIQUE,
    phone         VARCHAR(20),
    move_in_date  DATE         NOT NULL
);

CREATE TABLE categories (
    category_id    INT AUTO_INCREMENT PRIMARY KEY,
    category_name  VARCHAR(40) NOT NULL UNIQUE
);

CREATE TABLE purchases (
    purchase_id    INT AUTO_INCREMENT PRIMARY KEY,
    item           VARCHAR(100) NOT NULL,
    amount         DECIMAL(8,2) NOT NULL,
    purchase_date  DATE         NOT NULL,
    payer_id       INT          NOT NULL,
    category_id    INT          NOT NULL,
    CONSTRAINT chk_purchase_amount CHECK (amount > 0),
    CONSTRAINT fk_purchase_payer
        FOREIGN KEY (payer_id) REFERENCES housemates (housemate_id),
    CONSTRAINT fk_purchase_category
        FOREIGN KEY (category_id) REFERENCES categories (category_id)
);

-- one row per person per purchase
CREATE TABLE purchase_shares (
    purchase_id   INT          NOT NULL,
    housemate_id  INT          NOT NULL,
    share_amount  DECIMAL(8,2) NOT NULL,
    PRIMARY KEY (purchase_id, housemate_id),
    CONSTRAINT chk_share_amount CHECK (share_amount > 0),
    CONSTRAINT fk_share_purchase
        FOREIGN KEY (purchase_id) REFERENCES purchases (purchase_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_share_housemate
        FOREIGN KEY (housemate_id) REFERENCES housemates (housemate_id)
);

CREATE TABLE settlements (
    settlement_id      INT AUTO_INCREMENT PRIMARY KEY,
    from_housemate_id  INT          NOT NULL,
    to_housemate_id    INT          NOT NULL,
    amount             DECIMAL(8,2) NOT NULL,
    settlement_date    DATE         NOT NULL,
    method             VARCHAR(20)  NOT NULL,
    CONSTRAINT chk_settlement_amount CHECK (amount > 0),
    CONSTRAINT chk_settlement_people
        CHECK (from_housemate_id <> to_housemate_id),
    CONSTRAINT chk_settlement_method
        CHECK (method IN ('cash', 'bank transfer', 'paypal')),
    CONSTRAINT fk_settlement_from
        FOREIGN KEY (from_housemate_id) REFERENCES housemates (housemate_id),
    CONSTRAINT fk_settlement_to
        FOREIGN KEY (to_housemate_id) REFERENCES housemates (housemate_id)
);
