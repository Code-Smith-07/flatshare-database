# FlatShare Database

A MySQL database for five people who share a flat. It stores who paid for
what, who shares each purchase, and who still owes money to whom.

![ERD](erd.png)

## How to run

Needs MySQL 8.0.16 or newer (older versions ignore CHECK rules).
Run the files in this order, in DBeaver or in the terminal:

    mysql -u root -p < sql/01_create_tables.sql
    mysql -u root -p < sql/02_sample_data.sql
    mysql -u root -p -t < sql/03_crud.sql
    mysql -u root -p -t < sql/04_queries.sql
    mysql -u root -p -t < sql/05_view_and_indexes.sql
    mysql -u root -p -f < sql/06_constraint_tests.sql

Every insert in the last file should fail, that is the test.

To start again: `DROP DATABASE flatshare_db;`

## Tables

| Table | One row is |
|---|---|
| housemates | one person |
| categories | one type of spending |
| purchases | one thing that was paid for |
| purchase_shares | the part of one person in one purchase |
| settlements | one payment between two people |

The view `housemate_balances` shows paid, owed, settled and final balance
for each person. Plus means the person gets money back.

All emails, phone numbers and purchases are sample data.
