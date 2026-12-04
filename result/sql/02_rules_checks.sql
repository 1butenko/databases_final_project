INSERT INTO customer VALUES (9001, 'rules-check@example.test', 'Rules Check Studio', NULL);
INSERT INTO staff VALUES (9001, 'wh.check@example.test', 'Check Warehouse', NULL, 'warehouse');
INSERT INTO equipment_model VALUES (9001, 'Rules check LED panel 2 kW', 'lighting', 45.00);
INSERT INTO asset VALUES (9001, 9001, 'RC-9001', 'available');
INSERT INTO rental_order VALUES (9001, 9001, 9001, '2026-12-10 09:00', '2026-12-12 18:00', 'confirmed');
INSERT INTO order_line VALUES (9101, 9001, 9001, 1);
INSERT INTO allocation VALUES (9201, 9101, 9001);
INSERT INTO handover VALUES (9301, 9201, 9001, '2026-12-10 09:15', 'no visible damage');

SELECT 'rental_order' AS table_name, count(*) FROM rental_order
UNION ALL SELECT 'allocation', count(*) FROM allocation
UNION ALL SELECT 'handover', count(*) FROM handover;


INSERT INTO handover VALUES (9302, 9201, 9001, '2026-12-10 10:00', 'second handover');

INSERT INTO allocation VALUES (9202, 9101, 99999);

UPDATE rental_order SET end_at = '2026-12-09 18:00' WHERE order_id = 9001;


SELECT 'rental_order' AS table_name, count(*) FROM rental_order
UNION ALL SELECT 'allocation', count(*) FROM allocation
UNION ALL SELECT 'handover', count(*) FROM handover;
SELECT order_id, start_at, end_at FROM rental_order WHERE order_id = 9001;

DELETE FROM handover WHERE handover_id = 9301;
DELETE FROM allocation WHERE allocation_id = 9201;
DELETE FROM order_line WHERE order_line_id = 9101;
DELETE FROM rental_order WHERE order_id = 9001;
DELETE FROM asset WHERE asset_id = 9001;
DELETE FROM equipment_model WHERE model_id = 9001;
DELETE FROM staff WHERE staff_id = 9001;
DELETE FROM customer WHERE customer_id = 9001;