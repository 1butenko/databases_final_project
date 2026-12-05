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