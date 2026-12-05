# Concurrency

Data: `sql/06_concurrency.sql`. T1 and T2 are two psql sessions run by hand.

## Scenario

Coordinators A (T1) and B (T2) confirm two orders at the same time. Both orders need asset CC-9600 for 1-3 March 2027.

## Threatened rule

One asset cannot be in two non-cancelled orders that overlap, including the 3 h buffer.

## Mechanism

Both sessions run at `READ COMMITTED`, lock the asset row with `SELECT ... FOR UPDATE`, and count conflicts after the lock.

## Steps

| Step | Session | Statement | Result |
|---|---|---|---|
| 1 | T1 | `BEGIN`; lock asset 9600 | row locked |
| 2 | T2 | `BEGIN`; lock asset 9600 | waits |
| 3 | T1 | count conflicts for 9600 | 0 |
| 4 | T1 | insert allocation 9620, confirm order 9601 | `INSERT 0 1`, `UPDATE 1` |
| 5 | T1 | `COMMIT` | T2 stops waiting and gets row 9600 |
| 6 | T2 | count conflicts for 9600 | 1, no booking |
| 7 | T2 | lock asset 9601, count, insert allocation 9621, confirm order 9602, `COMMIT` | 0, `INSERT 0 1`, `UPDATE 1` |

## Result

Order 9601 has CC-9600 and order 9602 has CC-9601. If T1 rolls back instead, T2 counts 0 and books CC-9600.

## Without the lock

Both sessions count before either commits, both see 0, and CC-9600 ends up in two overlapping orders.