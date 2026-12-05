DELETE FROM inspection WHERE inspection_id BETWEEN 9500 AND 9599;
DELETE FROM asset_return WHERE return_id BETWEEN 9500 AND 9599;
DELETE FROM handover WHERE handover_id BETWEEN 9500 AND 9599;
DELETE FROM allocation WHERE allocation_id BETWEEN 9500 AND 9599;
DELETE FROM order_line WHERE order_line_id BETWEEN 9500 AND 9599;
DELETE FROM rental_order WHERE order_id BETWEEN 9500 AND 9599;
DELETE FROM asset WHERE asset_id BETWEEN 9500 AND 9599;
DELETE FROM equipment_model WHERE model_id BETWEEN 9500 AND 9599;
DELETE FROM staff WHERE staff_id BETWEEN 9500 AND 9599;
DELETE FROM customer WHERE customer_id BETWEEN 9500 AND 9599;

INSERT INTO customer VALUES (9500, 'transaction-demo@example.test', 'Transaction Demo Studio', NULL);
INSERT INTO staff VALUES (9500, 'coord.transaction@example.test', 'Transaction Coordinator', NULL, 'coordinator');
INSERT INTO equipment_model VALUES (9500, 'Transaction demo LED panel 1 kW', 'lighting', 40.00);
INSERT INTO asset VALUES (9500, 9500, 'TX-9500', 'available');
INSERT INTO asset VALUES (9501, 9500, 'TX-9501', 'available');
INSERT INTO asset VALUES (9502, 9500, 'TX-9502', 'available');

INSERT INTO rental_order VALUES (9501, 9500, 9500, '2027-02-01 09:00', '2027-02-03 18:00', 'requested');
INSERT INTO order_line VALUES (9511, 9501, 9500, 3);

SELECT o.order_id, o.status, count(al.allocation_id) AS allocated
FROM rental_order o
JOIN order_line ol ON ol.order_id = o.order_id
LEFT JOIN allocation al ON al.order_line_id = ol.order_line_id
WHERE o.order_id = 9501
GROUP BY o.order_id, o.status;

BEGIN ISOLATION LEVEL READ COMMITTED;
SELECT asset_id, status FROM asset WHERE asset_id IN (9500, 9501, 9502) ORDER BY asset_id FOR UPDATE;

SELECT al.asset_id, COUNT(*) AS conflicts
FROM allocation al
JOIN order_line ol ON ol.order_line_id = al.order_line_id
JOIN rental_order o ON o.order_id = ol.order_id
WHERE al.asset_id IN (9500, 9501, 9502)
  AND o.status <> 'cancelled'
  AND o.start_at < TIMESTAMP '2027-02-03 18:00' + INTERVAL '3 hours'
  AND TIMESTAMP '2027-02-01 09:00' < o.end_at + INTERVAL '3 hours'
GROUP BY al.asset_id;

INSERT INTO allocation
SELECT a.asset_id + 20, 9511, a.asset_id
FROM asset a
WHERE a.asset_id IN (9500, 9501, 9502)
  AND a.status = 'available'
  AND NOT EXISTS (
      SELECT 1
      FROM allocation al
      JOIN order_line ol ON ol.order_line_id = al.order_line_id
      JOIN rental_order o ON o.order_id = ol.order_id
      WHERE al.asset_id = a.asset_id
        AND o.status <> 'cancelled'
        AND o.start_at < TIMESTAMP '2027-02-03 18:00' + INTERVAL '3 hours'
        AND TIMESTAMP '2027-02-01 09:00' < o.end_at + INTERVAL '3 hours');

UPDATE rental_order SET status = 'confirmed'
WHERE order_id = 9501
  AND status = 'requested'
  AND (SELECT count(*) FROM allocation WHERE order_line_id = 9511) = 3;
COMMIT;

SELECT o.order_id, o.status, count(al.allocation_id) AS allocated
FROM rental_order o
JOIN order_line ol ON ol.order_id = o.order_id
LEFT JOIN allocation al ON al.order_line_id = ol.order_line_id
WHERE o.order_id = 9501
GROUP BY o.order_id, o.status;



INSERT INTO rental_order VALUES (9502, 9500, 9500, '2027-02-10 09:00', '2027-02-12 18:00', 'requested');
INSERT INTO order_line VALUES (9512, 9502, 9500, 2);

SELECT o.order_id, o.status, count(al.allocation_id) AS allocated
FROM rental_order o
JOIN order_line ol ON ol.order_id = o.order_id
LEFT JOIN allocation al ON al.order_line_id = ol.order_line_id
WHERE o.order_id = 9502
GROUP BY o.order_id, o.status;

\set ON_ERROR_STOP off
\set VERBOSITY verbose
BEGIN ISOLATION LEVEL READ COMMITTED;
SELECT asset_id, status FROM asset WHERE asset_id IN (9500, 9501) ORDER BY asset_id FOR UPDATE;
INSERT INTO allocation VALUES (9530, 9512, 9500);
INSERT INTO allocation VALUES (9531, 9512, 9500);
UPDATE rental_order SET status = 'confirmed' WHERE order_id = 9502 AND status = 'requested';
ROLLBACK;
\set VERBOSITY default
\set ON_ERROR_STOP on

SELECT o.order_id, o.status, count(al.allocation_id) AS allocated
FROM rental_order o
JOIN order_line ol ON ol.order_id = o.order_id
LEFT JOIN allocation al ON al.order_line_id = ol.order_line_id
WHERE o.order_id = 9502
GROUP BY o.order_id, o.status;

SELECT count(*) AS allocation_9530 FROM allocation WHERE allocation_id = 9530;