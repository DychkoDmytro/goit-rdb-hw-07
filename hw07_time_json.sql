
-- =============================================================
-- HW7 — Time functions & JSON (MySQL 8.0)
-- Target DB: goit_rdb_hw03 (our Northwind-like dataset)
-- Table used: orders (column with datetime is `order_date`)
-- =============================================================

USE goit_rdb_hw03;

-- 1) Extract year, month, day + show id and original date
SELECT
  o.order_id AS id,
  o.order_date AS date,
  EXTRACT(YEAR  FROM o.order_date)  AS yr,
  EXTRACT(MONTH FROM o.order_date)  AS mon,
  EXTRACT(DAY   FROM o.order_date)  AS day
FROM orders o;

-- 2) Add one day to `order_date`
SELECT
  o.order_id AS id,
  o.order_date AS date,
  DATE_ADD(o.order_date, INTERVAL 1 DAY) AS date_plus_1d
FROM orders o;

-- 3) UNIX timestamp (seconds since 1970-01-01 UTC)
SELECT
  o.order_id AS id,
  o.order_date AS date,
  UNIX_TIMESTAMP(o.order_date) AS ts_seconds
FROM orders o;

-- 4) Count orders in range [1996-07-10 00:00:00, 1996-10-08 00:00:00] (inclusive)
SELECT COUNT(*) AS rows_in_range
FROM orders
WHERE order_date BETWEEN '1996-07-10 00:00:00' AND '1996-10-08 00:00:00';

-- 5) JSON object {"id": <id>, "date": <date>} for each row
SELECT
  o.order_id AS id,
  o.order_date AS date,
  JSON_OBJECT('id', o.order_id, 'date', o.order_date) AS as_json
FROM orders o;
