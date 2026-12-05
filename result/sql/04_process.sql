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