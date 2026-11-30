USE flatshare_db;

INSERT INTO housemates (name, email, phone, move_in_date) VALUES
('Vishwateja', 'vishwateja@example.com', '0151-0000001', '2026-09-01'),
('Dhruv',      'dhruv@example.com',      '0151-0000002', '2026-09-01'),
('Tirth',      'tirth@example.com',      '0151-0000003', '2026-09-05'),
('Sandeep',    'sandeep@example.com',    '0151-0000004', '2026-09-10'),
('Yash',       'yash@example.com',       '0151-0000005', '2026-09-15');

INSERT INTO categories (category_name) VALUES
('Groceries'), ('Utilities'), ('Cleaning'), ('Takeaway'), ('Transport');

INSERT INTO purchases (item, amount, purchase_date, payer_id, category_id) VALUES
('Weekly groceries',       62.50, '2026-10-03', 1, 1),
('Electricity October',    85.00, '2026-10-05', 2, 2),
('Internet October',       39.95, '2026-10-09', 3, 2),
('Pizza night',            36.00, '2026-10-14', 4, 4),
('Cleaning supplies',      18.75, '2026-10-20', 5, 3),
('Airport taxi',           27.00, '2026-10-25', 1, 5),
('Weekly groceries',       71.25, '2026-11-02', 2, 1),
('Electricity November',   88.50, '2026-11-05', 4, 2),
('Internet November',      39.95, '2026-11-06', 3, 2),
('Rice and spices',        24.60, '2026-11-08', 4, 1),
('Burger takeaway',        31.50, '2026-11-12', 5, 4),
('Dish soap and sponges',   8.40, '2026-11-15', 1, 3),
('Train tickets',          44.00, '2026-11-19', 2, 5),
('Milk and bread',          9.60, '2026-11-22', 5, 1),
('Groceries for dinner',   47.00, '2026-11-27', 1, 1);

INSERT INTO purchase_shares (purchase_id, housemate_id, share_amount) VALUES
(1, 1, 12.50), (1, 2, 12.50), (1, 3, 12.50), (1, 4, 12.50), (1, 5, 12.50),
(2, 1, 17.00), (2, 2, 17.00), (2, 3, 17.00), (2, 4, 17.00), (2, 5, 17.00),
(3, 1, 7.99), (3, 2, 7.99), (3, 3, 7.99), (3, 4, 7.99), (3, 5, 7.99),
(4, 1, 12.00), (4, 2, 12.00), (4, 4, 12.00),
(5, 1, 3.75), (5, 2, 3.75), (5, 3, 3.75), (5, 4, 3.75), (5, 5, 3.75),
(6, 1, 13.50), (6, 5, 13.50),
(7, 1, 14.25), (7, 2, 14.25), (7, 3, 14.25), (7, 4, 14.25), (7, 5, 14.25),
(8, 1, 17.70), (8, 2, 17.70), (8, 3, 17.70), (8, 4, 17.70), (8, 5, 17.70),
(9, 1, 7.99), (9, 2, 7.99), (9, 3, 7.99), (9, 4, 7.99), (9, 5, 7.99),
(10, 1, 8.20), (10, 3, 8.20), (10, 4, 8.20),
-- not split equally, everyone paid for their own order
(11, 2, 12.00), (11, 4, 9.50), (11, 5, 10.00),
(12, 1, 1.68), (12, 2, 1.68), (12, 3, 1.68), (12, 4, 1.68), (12, 5, 1.68),
(13, 2, 22.00), (13, 3, 22.00),
(14, 1, 3.20), (14, 2, 3.20), (14, 5, 3.20),
(15, 1, 9.40), (15, 2, 9.40), (15, 3, 9.40), (15, 4, 9.40), (15, 5, 9.40);

INSERT INTO settlements
    (from_housemate_id, to_housemate_id, amount, settlement_date, method) VALUES
(5, 1, 13.50, '2026-10-28', 'paypal'),
(3, 2, 22.00, '2026-11-20', 'bank transfer'),
(3, 1, 7.60, '2026-11-24', 'cash');
