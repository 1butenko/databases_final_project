DELETE FROM inspection WHERE inspection_id BETWEEN 9600 AND 9699;
DELETE FROM asset_return WHERE return_id BETWEEN 9600 AND 9699;
DELETE FROM handover WHERE handover_id BETWEEN 9600 AND 9699;
DELETE FROM allocation WHERE allocation_id BETWEEN 9600 AND 9699;
DELETE FROM order_line WHERE order_line_id BETWEEN 9600 AND 9699;
DELETE FROM rental_order WHERE order_id BETWEEN 9600 AND 9699;
DELETE FROM asset WHERE asset_id BETWEEN 9600 AND 9699;
DELETE FROM equipment_model WHERE model_id BETWEEN 9600 AND 9699;
DELETE FROM staff WHERE staff_id BETWEEN 9600 AND 9699;
DELETE FROM customer WHERE customer_id BETWEEN 9600 AND 9699;

INSERT INTO customer VALUES (9600, 'concurrency-demo@example.test', 'Concurrency Demo Studio', NULL);
INSERT INTO staff VALUES (9600, 'coord-a.concurrency@example.test', 'Concurrency Coordinator A', NULL, 'coordinator');
INSERT INTO staff VALUES (9601, 'coord-b.concurrency@example.test', 'Concurrency Coordinator B', NULL, 'coordinator');
INSERT INTO equipment_model VALUES (9600, 'Concurrency demo LED panel 1 kW', 'lighting', 40.00);
INSERT INTO asset VALUES (9600, 9600, 'CC-9600', 'available');
INSERT INTO asset VALUES (9601, 9600, 'CC-9601', 'available');

INSERT INTO rental_order VALUES (9601, 9600, 9600, '2027-03-01 09:00', '2027-03-03 18:00', 'requested');
INSERT INTO order_line VALUES (9611, 9601, 9600, 1);
INSERT INTO rental_order VALUES (9602, 9600, 9601, '2027-03-01 09:00', '2027-03-03 18:00', 'requested');
INSERT INTO order_line VALUES (9612, 9602, 9600, 1);

SELECT order_id, staff_id, status, start_at, end_at FROM rental_order WHERE order_id BETWEEN 9600 AND 9699 ORDER BY order_id;