USE flatshare_db;

-- create: one purchase and its two shares, saved together
START TRANSACTION;
INSERT INTO purchases (item, amount, purchase_date, payer_id, category_id)
VALUES ('Toilet paper', 11.00, '2026-11-29', 3, 3);
SET @new_id = LAST_INSERT_ID();
INSERT INTO purchase_shares (purchase_id, housemate_id, share_amount)
VALUES (@new_id, 3, 5.50), (@new_id, 5, 5.50);
COMMIT;

-- read
SELECT * FROM purchases WHERE purchase_id = @new_id;
SELECT * FROM purchase_shares WHERE purchase_id = @new_id;

-- update: the receipt said 12.00
START TRANSACTION;
UPDATE purchases SET amount = 12.00 WHERE purchase_id = @new_id;
UPDATE purchase_shares SET share_amount = 6.00 WHERE purchase_id = @new_id;
COMMIT;
SELECT p.item, p.amount, h.name, s.share_amount
FROM purchases p
JOIN purchase_shares s ON s.purchase_id = p.purchase_id
JOIN housemates h ON h.housemate_id = s.housemate_id
WHERE p.purchase_id = @new_id;

-- delete: the shares go too because of ON DELETE CASCADE
DELETE FROM purchases WHERE purchase_id = @new_id;
SELECT COUNT(*) AS purchases_left FROM purchases WHERE purchase_id = @new_id;
SELECT COUNT(*) AS shares_left FROM purchase_shares WHERE purchase_id = @new_id;
