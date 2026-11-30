USE flatshare_db;

-- settled = sent - received, final_balance is what is still open today
CREATE VIEW housemate_balances AS
SELECT h.housemate_id,
       h.name,
       COALESCE(p.paid, 0) AS paid,
       COALESCE(s.owed, 0) AS owed,
       COALESCE(p.paid, 0) - COALESCE(s.owed, 0) AS balance,
       COALESCE(o.sent, 0) - COALESCE(i.received, 0) AS settled,
       COALESCE(p.paid, 0) - COALESCE(s.owed, 0)
         + COALESCE(o.sent, 0) - COALESCE(i.received, 0) AS final_balance
FROM housemates h
LEFT JOIN (SELECT payer_id, SUM(amount) AS paid
           FROM purchases GROUP BY payer_id) p
       ON p.payer_id = h.housemate_id
LEFT JOIN (SELECT housemate_id, SUM(share_amount) AS owed
           FROM purchase_shares GROUP BY housemate_id) s
       ON s.housemate_id = h.housemate_id
LEFT JOIN (SELECT from_housemate_id, SUM(amount) AS sent
           FROM settlements GROUP BY from_housemate_id) o
       ON o.from_housemate_id = h.housemate_id
LEFT JOIN (SELECT to_housemate_id, SUM(amount) AS received
           FROM settlements GROUP BY to_housemate_id) i
       ON i.to_housemate_id = h.housemate_id;

CREATE INDEX idx_purchases_payer ON purchases (payer_id);
CREATE INDEX idx_purchases_date ON purchases (purchase_date);
CREATE INDEX idx_shares_housemate ON purchase_shares (housemate_id);

SELECT name, paid, owed, balance, settled, final_balance
FROM housemate_balances
ORDER BY final_balance DESC;

-- who owes whom: debts in both directions are netted against each other
WITH debts AS (
    SELECT s.housemate_id AS debtor, p.payer_id AS creditor, s.share_amount AS amount
    FROM purchase_shares s
    JOIN purchases p ON p.purchase_id = s.purchase_id
    WHERE s.housemate_id <> p.payer_id
    UNION ALL
    SELECT to_housemate_id, from_housemate_id, amount
    FROM settlements
),
netted AS (
    SELECT LEAST(debtor, creditor) AS a,
           GREATEST(debtor, creditor) AS b,
           SUM(CASE WHEN debtor < creditor THEN amount ELSE -amount END) AS net
    FROM debts
    GROUP BY a, b
)
SELECT d.name AS owes, c.name AS gets, ABS(n.net) AS amount
FROM netted n
JOIN housemates d ON d.housemate_id = IF(n.net > 0, n.a, n.b)
JOIN housemates c ON c.housemate_id = IF(n.net > 0, n.b, n.a)
WHERE n.net <> 0
ORDER BY owes, amount DESC;
