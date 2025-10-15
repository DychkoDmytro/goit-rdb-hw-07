
# ДЗ7 — Робота з часом та JSON (MySQL 8.0)

Репозиторій: **goit-rdb-hw-07**

## Файли
- `sql/hw07_time_json.sql` — усі запити п.1–п.5.

## Як запускати
1. `USE goit_rdb_hw03;`
2. Відкрий і виконай `sql/hw07_time_json.sql` у Workbench.
3. Для кожного пункту виділяй відповідний блок `SELECT` і натискай Execute.

## Що скрінити
- `p1_extract_parts.png` — результат п.1.
- `p2_date_plus_1d.png` — результат п.2.
- `p3_unix_timestamp.png` — результат п.3.
- `p4_between_count.png` — результат п.4 (одне число).
- `p5_json_object.png` — результат п.5.

## Нотатки
- `EXTRACT(YEAR|MONTH|DAY FROM dt)`,
- `DATE_ADD(dt, INTERVAL 1 DAY)`,
- `UNIX_TIMESTAMP(dt)`,
- `BETWEEN` включає обидві межі,
- `JSON_OBJECT('id', id, 'date', date)`.
