# Performance

Numbers are from one run of `sql/08_indexes.sql` on a fresh database, right after `sql/03_data.sql`.

## Data

| Table | Rows |
|---|---|
| customer | 1 003 |
| staff | 13 |
| equipment_model | 33 |
| asset | 506 |
| rental_order | 47 696 |
| order_line | 47 697 |
| allocation | 47 696 |
| handover | 43 912 |
| asset_return | 43 840 |
| inspection | 43 840 |

Orders cover 2025-01-01 to 2026-12-29.

## Workload (assumption)

Staff run the availability check (Q1) for every new order and the overdue check (Q2) once a day. New orders come a few times a day.

## Q1: free assets of model 100001, 10-12 December

Q1 returns 0 rows in 14.2 ms, because all 17 assets of this model are booked. Its plan already uses the unique index on `allocation (order_line_id, asset_id)`, so we added no index for it.

## Q2: overdue returns at 2026-12-05 12:00

`CREATE INDEX rental_order_status_end_at_idx ON rental_order (status, end_at);`

| | Before | After |
|---|---|---|
| Access to `rental_order` | `Seq Scan` | `Index Scan` |
| Rows removed by filter | 47 624 | 0 |
| Buffers on `rental_order` | 403 | 28 |
| Result rows | 72 | 72 |
| Execution time | 2.712 ms | 0.377 ms |

`status` comes first because Q2 looks for one value, `'active'`, and `end_at` second because it looks for a range.

## Cost and decision

The index takes 360 kB, the table 3 224 kB. Each new order and each status change also writes to the index, which is cheap at a few orders a day. We keep the index.

## Limitations

Q1 checks only order dates. An asset from an overdue order that was never returned (SD-2) looks free, so staff need to run Q2 before they trust Q1.