DROP INDEX IF EXISTS rental_order_status_end_at_idx;
ANALYZE;

EXPLAIN (ANALYZE, BUFFERS)
SELECT a.asset_id, a.serial_no
FROM asset a
WHERE a.model_id = 100001
  AND a.status = 'available'
  AND NOT EXISTS (
      SELECT 1
      FROM allocation al
      JOIN order_line ol ON ol.order_line_id = al.order_line_id
      JOIN rental_order o ON o.order_id = ol.order_id
      WHERE al.asset_id = a.asset_id
        AND o.status <> 'cancelled'
        AND o.start_at < TIMESTAMP '2026-12-12 18:00' + INTERVAL '3 hours'
        AND TIMESTAMP '2026-12-10 09:00' < o.end_at + INTERVAL '3 hours')
ORDER BY a.asset_id;

EXPLAIN (ANALYZE, BUFFERS)
SELECT o.order_id, c.name AS customer, a.serial_no, o.end_at,
       TIMESTAMP '2026-12-05 12:00' - o.end_at AS overdue_by
FROM rental_order o
JOIN customer c ON c.customer_id = o.customer_id
JOIN order_line ol ON ol.order_id = o.order_id
JOIN allocation al ON al.order_line_id = ol.order_line_id
JOIN asset a ON a.asset_id = al.asset_id
JOIN handover h ON h.allocation_id = al.allocation_id
LEFT JOIN asset_return r ON r.allocation_id = al.allocation_id
WHERE o.status = 'active'
  AND r.return_id IS NULL
  AND o.end_at < TIMESTAMP '2026-12-05 12:00'
ORDER BY overdue_by DESC, o.order_id;



CREATE INDEX rental_order_status_end_at_idx ON rental_order (status, end_at);
ANALYZE rental_order;

EXPLAIN (ANALYZE, BUFFERS)
SELECT o.order_id, c.name AS customer, a.serial_no, o.end_at,
       TIMESTAMP '2026-12-05 12:00' - o.end_at AS overdue_by
FROM rental_order o
JOIN customer c ON c.customer_id = o.customer_id
JOIN order_line ol ON ol.order_id = o.order_id
JOIN allocation al ON al.order_line_id = ol.order_line_id
JOIN asset a ON a.asset_id = al.asset_id
JOIN handover h ON h.allocation_id = al.allocation_id
LEFT JOIN asset_return r ON r.allocation_id = al.allocation_id
WHERE o.status = 'active'
  AND r.return_id IS NULL
  AND o.end_at < TIMESTAMP '2026-12-05 12:00'
ORDER BY overdue_by DESC, o.order_id;

SELECT pg_size_pretty(pg_relation_size('rental_order_status_end_at_idx')) AS index_size,
       pg_size_pretty(pg_relation_size('rental_order')) AS table_size;