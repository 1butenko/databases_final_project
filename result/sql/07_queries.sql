SELECT a.asset_id, a.serial_no
FROM asset a
WHERE a.model_id = 1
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



SELECT m.name AS model, count(*) AS rentals,
       round(sum(EXTRACT(EPOCH FROM o.end_at - o.start_at)) / 3600) AS booked_hours,
       round(100 * sum(EXTRACT(EPOCH FROM o.end_at - o.start_at)) / 3600
             / ((SELECT count(*) FROM asset x WHERE x.model_id = m.model_id) * 30 * 24), 1) AS utilisation_pct
FROM rental_order o
JOIN order_line ol ON ol.order_id = o.order_id
JOIN allocation al ON al.order_line_id = ol.order_line_id
JOIN asset a ON a.asset_id = al.asset_id
JOIN equipment_model m ON m.model_id = a.model_id
WHERE o.status <> 'cancelled'
  AND o.start_at >= TIMESTAMP '2026-11-01'
  AND o.start_at < TIMESTAMP '2026-12-01'
GROUP BY m.model_id, m.name
ORDER BY utilisation_pct DESC
LIMIT 5;

SELECT a.serial_no, count(*) AS damaged_count, count(DISTINCT o.customer_id) AS customers,
       max(i.inspected_at) AS last_damage
FROM inspection i
JOIN asset a ON a.asset_id = i.asset_id
JOIN asset_return r ON r.return_id = i.return_id
JOIN allocation al ON al.allocation_id = r.allocation_id
JOIN order_line ol ON ol.order_line_id = al.order_line_id
JOIN rental_order o ON o.order_id = ol.order_id
WHERE i.result = 'damaged'
GROUP BY a.serial_no
ORDER BY damaged_count DESC, a.serial_no
LIMIT 5;