DELETE FROM inspection WHERE inspection_id BETWEEN 9400 AND 9499;
DELETE FROM asset_return WHERE return_id BETWEEN 9400 AND 9499;
DELETE FROM handover WHERE handover_id BETWEEN 9400 AND 9499;
DELETE FROM allocation WHERE allocation_id BETWEEN 9400 AND 9499;
DELETE FROM order_line WHERE order_line_id BETWEEN 9400 AND 9499;
DELETE FROM rental_order WHERE order_id BETWEEN 9400 AND 9499;
DELETE FROM asset WHERE asset_id BETWEEN 9400 AND 9499;
DELETE FROM equipment_model WHERE model_id BETWEEN 9400 AND 9499;
DELETE FROM staff WHERE staff_id BETWEEN 9400 AND 9499;
DELETE FROM customer WHERE customer_id BETWEEN 9400 AND 9499;

INSERT INTO customer VALUES (9400, 'process-demo@example.test', 'Process Demo Studio', NULL);
INSERT INTO staff VALUES (9400, 'coord.process@example.test', 'Process Coordinator', NULL, 'coordinator');
INSERT INTO staff VALUES (9401, 'wh.process@example.test', 'Process Warehouse', NULL, 'warehouse');
INSERT INTO staff VALUES (9402, 'tech.process@example.test', 'Process Technician', NULL, 'technician');
INSERT INTO equipment_model VALUES (9400, 'Process demo LED panel 1 kW', 'lighting', 40.00);
INSERT INTO asset VALUES (9400, 9400, 'PD-9400', 'available');
INSERT INTO asset VALUES (9401, 9400, 'PD-9401', 'available');
INSERT INTO asset VALUES (9402, 9400, 'PD-9402', 'available');

SELECT 'customer' AS table_name, count(*) FROM customer WHERE customer_id BETWEEN 9400 AND 9499
UNION ALL SELECT 'staff', count(*) FROM staff WHERE staff_id BETWEEN 9400 AND 9499
UNION ALL SELECT 'asset', count(*) FROM asset WHERE asset_id BETWEEN 9400 AND 9499;


INSERT INTO rental_order VALUES (9400, 9400, 9400, '2027-01-08 09:00', '2027-01-10 07:00', 'confirmed');
INSERT INTO order_line VALUES (9410, 9400, 9400, 1);
INSERT INTO allocation VALUES (9420, 9410, 9400);

INSERT INTO rental_order VALUES (9401, 9400, 9400, '2027-01-10 09:00', '2027-01-12 18:00', 'requested');
INSERT INTO order_line VALUES (9411, 9401, 9400, 2);

SELECT order_id, status, start_at, end_at FROM rental_order WHERE order_id BETWEEN 9400 AND 9499 ORDER BY order_id;

SELECT a.asset_id, a.serial_no, a.status,
       (SELECT count(*)
          FROM allocation al
          JOIN order_line ol ON ol.order_line_id = al.order_line_id
          JOIN rental_order o ON o.order_id = ol.order_id
         WHERE al.asset_id = a.asset_id
           AND o.status <> 'cancelled'
           AND o.start_at < TIMESTAMP '2027-01-12 18:00' + INTERVAL '3 hours'
           AND TIMESTAMP '2027-01-10 09:00' < o.end_at + INTERVAL '3 hours') AS conflicts
FROM asset a
WHERE a.model_id = 9400
ORDER BY a.asset_id;


BEGIN;
SELECT asset_id, status FROM asset WHERE asset_id IN (9400, 9401, 9402) ORDER BY asset_id FOR UPDATE;

INSERT INTO allocation
SELECT 9421, 9411, a.asset_id
FROM asset a
WHERE a.asset_id = 9400
  AND a.status = 'available'
  AND NOT EXISTS (
      SELECT 1
      FROM allocation al
      JOIN order_line ol ON ol.order_line_id = al.order_line_id
      JOIN rental_order o ON o.order_id = ol.order_id
      WHERE al.asset_id = a.asset_id
        AND o.status <> 'cancelled'
        AND o.start_at < TIMESTAMP '2027-01-12 18:00' + INTERVAL '3 hours'
        AND TIMESTAMP '2027-01-10 09:00' < o.end_at + INTERVAL '3 hours');

INSERT INTO allocation
SELECT 9422, 9411, a.asset_id
FROM asset a
WHERE a.asset_id = 9401
  AND a.status = 'available'
  AND NOT EXISTS (
      SELECT 1
      FROM allocation al
      JOIN order_line ol ON ol.order_line_id = al.order_line_id
      JOIN rental_order o ON o.order_id = ol.order_id
      WHERE al.asset_id = a.asset_id
        AND o.status <> 'cancelled'
        AND o.start_at < TIMESTAMP '2027-01-12 18:00' + INTERVAL '3 hours'
        AND TIMESTAMP '2027-01-10 09:00' < o.end_at + INTERVAL '3 hours');

INSERT INTO allocation
SELECT 9423, 9411, a.asset_id
FROM asset a
WHERE a.asset_id = 9402
  AND a.status = 'available'
  AND NOT EXISTS (
      SELECT 1
      FROM allocation al
      JOIN order_line ol ON ol.order_line_id = al.order_line_id
      JOIN rental_order o ON o.order_id = ol.order_id
      WHERE al.asset_id = a.asset_id
        AND o.status <> 'cancelled'
        AND o.start_at < TIMESTAMP '2027-01-12 18:00' + INTERVAL '3 hours'
        AND TIMESTAMP '2027-01-10 09:00' < o.end_at + INTERVAL '3 hours');

UPDATE rental_order SET status = 'confirmed'
WHERE order_id = 9401
  AND status = 'requested'
  AND (SELECT count(*) FROM allocation WHERE order_line_id = 9411) = 2;
COMMIT;

SELECT o.order_id, o.status, al.allocation_id, a.serial_no
FROM rental_order o
JOIN order_line ol ON ol.order_id = o.order_id
JOIN allocation al ON al.order_line_id = ol.order_line_id
JOIN asset a ON a.asset_id = al.asset_id
WHERE o.order_id = 9401
ORDER BY al.allocation_id;


BEGIN;
INSERT INTO handover VALUES (9430, 9422, 9401, '2027-01-10 09:15', 'no visible damage');
INSERT INTO handover VALUES (9431, 9423, 9401, '2027-01-10 09:15', 'no visible damage');
UPDATE rental_order SET status = 'active'
WHERE order_id = 9401
  AND status = 'confirmed';
COMMIT;

SELECT o.order_id, o.status, a.serial_no, h.handed_at, h.condition_out
FROM rental_order o
JOIN order_line ol ON ol.order_id = o.order_id
JOIN allocation al ON al.order_line_id = ol.order_line_id
JOIN asset a ON a.asset_id = al.asset_id
JOIN handover h ON h.allocation_id = al.allocation_id
WHERE o.order_id = 9401
ORDER BY a.serial_no;


INSERT INTO asset_return
SELECT 9440, h.allocation_id, 9401, TIMESTAMP '2027-01-12 17:30'
FROM handover h
WHERE h.allocation_id = 9422
  AND h.handed_at <= TIMESTAMP '2027-01-12 17:30';

INSERT INTO asset_return
SELECT 9441, h.allocation_id, 9401, TIMESTAMP '2027-01-12 17:30'
FROM handover h
WHERE h.allocation_id = 9423
  AND h.handed_at <= TIMESTAMP '2027-01-12 17:30';

INSERT INTO inspection VALUES (9450, 9401, 9440, 9402, 'ok', '2027-01-12 18:30');
INSERT INTO inspection VALUES (9451, 9402, 9441, 9402, 'ok', '2027-01-12 18:30');

SELECT a.serial_no, r.returned_at, i.result, i.inspected_at
FROM allocation al
JOIN asset a ON a.asset_id = al.asset_id
JOIN asset_return r ON r.allocation_id = al.allocation_id
JOIN inspection i ON i.return_id = r.return_id
WHERE al.order_line_id = 9411
ORDER BY a.serial_no;


UPDATE rental_order SET status = 'closed'
WHERE order_id = 9401
  AND status = 'active'
  AND NOT EXISTS (
      SELECT 1
      FROM order_line ol
      JOIN allocation al ON al.order_line_id = ol.order_line_id
      LEFT JOIN asset_return r ON r.allocation_id = al.allocation_id
      LEFT JOIN inspection i ON i.return_id = r.return_id
      WHERE ol.order_id = 9401
        AND (r.return_id IS NULL OR i.inspection_id IS NULL));

SELECT order_id, status FROM rental_order WHERE order_id BETWEEN 9400 AND 9499 ORDER BY order_id;


INSERT INTO rental_order VALUES (9402, 9400, 9400, '2027-01-14 09:00', '2027-01-15 18:00', 'active');
INSERT INTO order_line VALUES (9412, 9402, 9400, 2);
INSERT INTO allocation VALUES (9424, 9412, 9400);
INSERT INTO allocation VALUES (9425, 9412, 9401);
INSERT INTO handover VALUES (9432, 9424, 9401, '2027-01-14 09:10', 'no visible damage');
INSERT INTO handover VALUES (9433, 9425, 9401, '2027-01-14 09:10', 'no visible damage');

INSERT INTO asset_return VALUES (9442, 9424, 9401, '2027-01-15 17:00');
INSERT INTO inspection VALUES (9452, 9400, 9442, 9402, 'ok', '2027-01-15 17:30');

UPDATE rental_order SET status = 'closed'
WHERE order_id = 9402
  AND status = 'active'
  AND NOT EXISTS (
      SELECT 1
      FROM order_line ol
      JOIN allocation al ON al.order_line_id = ol.order_line_id
      LEFT JOIN asset_return r ON r.allocation_id = al.allocation_id
      LEFT JOIN inspection i ON i.return_id = r.return_id
      WHERE ol.order_id = 9402
        AND (r.return_id IS NULL OR i.inspection_id IS NULL));

SELECT o.order_id, a.serial_no, o.end_at,
       TIMESTAMP '2027-01-16 10:00' - o.end_at AS overdue_by
FROM rental_order o
JOIN order_line ol ON ol.order_id = o.order_id
JOIN allocation al ON al.order_line_id = ol.order_line_id
JOIN asset a ON a.asset_id = al.asset_id
LEFT JOIN asset_return r ON r.allocation_id = al.allocation_id
WHERE o.status = 'active'
  AND r.return_id IS NULL
  AND o.end_at < TIMESTAMP '2027-01-16 10:00'
  AND o.order_id BETWEEN 9400 AND 9499;

INSERT INTO asset_return VALUES (9443, 9425, 9401, '2027-01-16 11:30');
INSERT INTO inspection VALUES (9453, 9401, 9443, 9402, 'ok', '2027-01-16 12:00');

UPDATE rental_order SET status = 'closed'
WHERE order_id = 9402
  AND status = 'active'
  AND NOT EXISTS (
      SELECT 1
      FROM order_line ol
      JOIN allocation al ON al.order_line_id = ol.order_line_id
      LEFT JOIN asset_return r ON r.allocation_id = al.allocation_id
      LEFT JOIN inspection i ON i.return_id = r.return_id
      WHERE ol.order_id = 9402
        AND (r.return_id IS NULL OR i.inspection_id IS NULL));

SELECT a.serial_no, o.end_at, r.returned_at, r.returned_at - o.end_at AS late_by, o.status
FROM rental_order o
JOIN order_line ol ON ol.order_id = o.order_id
JOIN allocation al ON al.order_line_id = ol.order_line_id
JOIN asset a ON a.asset_id = al.asset_id
JOIN asset_return r ON r.allocation_id = al.allocation_id
WHERE o.order_id = 9402
ORDER BY a.serial_no;


INSERT INTO rental_order VALUES (9403, 9400, 9400, '2027-01-18 09:00', '2027-01-19 18:00', 'active');
INSERT INTO order_line VALUES (9413, 9403, 9400, 1);
INSERT INTO allocation VALUES (9426, 9413, 9402);
INSERT INTO handover VALUES (9434, 9426, 9401, '2027-01-18 09:10', 'no visible damage');
INSERT INTO asset_return VALUES (9444, 9426, 9401, '2027-01-19 17:00');

BEGIN;
INSERT INTO inspection VALUES (9454, 9402, 9444, 9402, 'damaged', '2027-01-19 17:30');
UPDATE asset SET status = 'in_repair' WHERE asset_id = 9402;
COMMIT;

SELECT asset_id, serial_no, status FROM asset WHERE asset_id = 9402;

INSERT INTO rental_order VALUES (9404, 9400, 9400, '2027-01-25 09:00', '2027-01-26 18:00', 'requested');
INSERT INTO order_line VALUES (9414, 9404, 9400, 1);

BEGIN;
SELECT asset_id, status FROM asset WHERE asset_id = 9402 FOR UPDATE;

INSERT INTO allocation
SELECT 9427, 9414, a.asset_id
FROM asset a
WHERE a.asset_id = 9402
  AND a.status = 'available'
  AND NOT EXISTS (
      SELECT 1
      FROM allocation al
      JOIN order_line ol ON ol.order_line_id = al.order_line_id
      JOIN rental_order o ON o.order_id = ol.order_id
      WHERE al.asset_id = a.asset_id
        AND o.status <> 'cancelled'
        AND o.start_at < TIMESTAMP '2027-01-26 18:00' + INTERVAL '3 hours'
        AND TIMESTAMP '2027-01-25 09:00' < o.end_at + INTERVAL '3 hours');

UPDATE rental_order SET status = 'confirmed'
WHERE order_id = 9404
  AND status = 'requested'
  AND (SELECT count(*) FROM allocation WHERE order_line_id = 9414) = 1;
COMMIT;

SELECT o.order_id, o.status, count(al.allocation_id) AS allocated
FROM rental_order o
JOIN order_line ol ON ol.order_id = o.order_id
LEFT JOIN allocation al ON al.order_line_id = ol.order_line_id
WHERE o.order_id = 9404
GROUP BY o.order_id, o.status;