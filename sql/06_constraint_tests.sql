-- every insert here should fail, run them one by one
USE flatshare_db;

-- amount must be more than 0
INSERT INTO purchases (item, amount, purchase_date, payer_id, category_id)
VALUES ('Bad purchase', -5.00, '2026-11-28', 1, 1);

-- housemate 99 does not exist
INSERT INTO purchases (item, amount, purchase_date, payer_id, category_id)
VALUES ('Ghost payer', 10.00, '2026-11-28', 99, 1);

-- email already used
INSERT INTO housemates (name, email, move_in_date)
VALUES ('Copy', 'dhruv@example.com', '2026-11-28');

-- cannot pay yourself
INSERT INTO settlements
    (from_housemate_id, to_housemate_id, amount, settlement_date, method)
VALUES (1, 1, 5.00, '2026-11-28', 'cash');
