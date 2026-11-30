USE flatshare_db;

-- 1. total paid per person
SELECT h.name, COALESCE(SUM(p.amount), 0) AS total_paid
FROM housemates h
LEFT JOIN purchases p ON p.payer_id = h.housemate_id
GROUP BY h.housemate_id, h.name
ORDER BY total_paid DESC;

-- 2. total share owed per person
SELECT h.name, COALESCE(SUM(s.share_amount), 0) AS total_owed
FROM housemates h
LEFT JOIN purchase_shares s ON s.housemate_id = h.housemate_id
GROUP BY h.housemate_id, h.name
ORDER BY total_owed DESC;

-- 3. balance = paid - owed
SELECT h.name,
       COALESCE(p.paid, 0) AS paid,
       COALESCE(s.owed, 0) AS owed,
       COALESCE(p.paid, 0) - COALESCE(s.owed, 0) AS balance
FROM housemates h
LEFT JOIN (SELECT payer_id, SUM(amount) AS paid
           FROM purchases GROUP BY payer_id) p
       ON p.payer_id = h.housemate_id
LEFT JOIN (SELECT housemate_id, SUM(share_amount) AS owed
           FROM purchase_shares GROUP BY housemate_id) s
       ON s.housemate_id = h.housemate_id
ORDER BY balance DESC;

-- 4. spending by category per month
SELECT DATE_FORMAT(p.purchase_date, '%Y-%m') AS month,
       c.category_name,
       COUNT(*) AS purchases,
       SUM(p.amount) AS total
FROM purchases p
JOIN categories c ON c.category_id = p.category_id
GROUP BY month, c.category_name
ORDER BY month, total DESC;

-- 5. purchases over 10 euro in November
SELECT p.purchase_date, p.item, p.amount, h.name AS paid_by
FROM purchases p
JOIN housemates h ON h.housemate_id = p.payer_id
WHERE p.amount > 10
  AND p.purchase_date >= '2026-11-01'
  AND p.purchase_date <  '2026-12-01'
ORDER BY p.purchase_date;

-- 6. check: shares must add up to the purchase (should return no rows)
SELECT p.purchase_id, p.item, p.amount, SUM(s.share_amount) AS share_total
FROM purchases p
LEFT JOIN purchase_shares s ON s.purchase_id = p.purchase_id
GROUP BY p.purchase_id, p.item, p.amount
HAVING share_total IS NULL OR share_total <> p.amount;
