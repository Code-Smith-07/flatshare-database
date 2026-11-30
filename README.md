# FlatShare Database

A MySQL database for five people who share a flat. It stores who paid for
what, who shares each purchase, and who still owes money to whom.

It was made for the module Databases B103.

**Video (3 to 5 minutes):** link will be added here

## What is in this repository

| Part | Where |
|---|---|
| Tables, keys and rules | [sql/01_create_tables.sql](sql/01_create_tables.sql) |
| Sample data | [sql/02_sample_data.sql](sql/02_sample_data.sql) |
| Insert, read, update, delete | [sql/03_crud.sql](sql/03_crud.sql) |
| Queries | [sql/04_queries.sql](sql/04_queries.sql) |
| View, indexes, who owes whom | [sql/05_view_and_indexes.sql](sql/05_view_and_indexes.sql) |
| Inserts that must fail | [sql/06_constraint_tests.sql](sql/06_constraint_tests.sql) |
| ER diagram | [erd.png](erd.png) |
| Documentation | this README |

## ER diagram

![ER diagram](erd.png)

| Table | One row is |
|---|---|
| housemates | one person |
| categories | one type of spending |
| purchases | one thing that was paid for |
| purchase_shares | the part of one person in one purchase |
| settlements | one payment between two people |

`purchase_shares` is the most important table. A purchase can be for all
five people or only for two, and the split does not have to be equal.

## How to run

You need MySQL 8.0.16 or newer (older versions ignore CHECK rules).

    git clone https://github.com/Code-Smith-07/flatshare-database.git
    cd flatshare-database

Then run the files in this order, in DBeaver or in the terminal:

    mysql -u root -p < sql/01_create_tables.sql
    mysql -u root -p < sql/02_sample_data.sql
    mysql -u root -p -t < sql/03_crud.sql
    mysql -u root -p -t < sql/04_queries.sql
    mysql -u root -p -t < sql/05_view_and_indexes.sql
    mysql -u root -p -f < sql/06_constraint_tests.sql

Leave out `-p` if your MySQL has no password. Every insert in the last file
should fail, that is the test.

To start again: `DROP DATABASE flatshare_db;`

## Sample data

5 housemates, 5 categories, 15 purchases from October and November 2026,
61 share rows and 3 settlements. All emails, phone numbers and purchases
are made up.

## Example

    SELECT name, final_balance FROM housemate_balances
    ORDER BY final_balance DESC;

```
+------------+---------------+
| name       | final_balance |
+------------+---------------+
| Dhruv      |         36.79 |
| Sandeep    |         27.14 |
| Vishwateja |         -5.36 |
| Tirth      |        -12.96 |
| Yash       |        -45.61 |
+------------+---------------+
```

Plus means the person gets money back, minus means the person owes money.
All balances together are always 0.00.

A purchase with the amount -5 is refused:

```
ERROR 3819 (HY000): Check constraint 'chk_purchase_amount' is violated.
```
