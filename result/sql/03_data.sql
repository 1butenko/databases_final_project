DELETE FROM inspection WHERE inspection_id BETWEEN 1 AND 999 OR inspection_id >= 100001;
DELETE FROM asset_return WHERE return_id BETWEEN 1 AND 999 OR return_id >= 100001;
DELETE FROM handover WHERE handover_id BETWEEN 1 AND 999 OR handover_id >= 100001;
DELETE FROM allocation WHERE allocation_id BETWEEN 1 AND 999 OR allocation_id >= 100001;
DELETE FROM order_line WHERE order_line_id BETWEEN 1 AND 999 OR order_line_id >= 100001;
DELETE FROM rental_order WHERE order_id BETWEEN 1 AND 999 OR order_id >= 100001;
DELETE FROM asset WHERE asset_id BETWEEN 1 AND 999 OR asset_id >= 100001;
DELETE FROM equipment_model WHERE model_id BETWEEN 1 AND 999 OR model_id >= 100001;
DELETE FROM staff WHERE staff_id BETWEEN 1 AND 999 OR staff_id >= 100001;
DELETE FROM customer WHERE customer_id BETWEEN 1 AND 999 OR customer_id >= 100001;

INSERT INTO customer VALUES (1, 'seed-studio-1@example.test', 'Seed Studio 1', NULL);
INSERT INTO customer VALUES (2, 'seed-studio-2@example.test', 'Seed Studio 2', NULL);
INSERT INTO customer VALUES (3, 'seed-studio-3@example.test', 'Seed Studio 3', NULL);
INSERT INTO staff VALUES (1, 'coord.seed@example.test', 'Seed Coordinator', NULL, 'coordinator');
INSERT INTO staff VALUES (2, 'wh.seed@example.test', 'Seed Warehouse', NULL, 'warehouse');
INSERT INTO staff VALUES (3, 'tech.seed@example.test', 'Seed Technician', NULL, 'technician');
INSERT INTO equipment_model VALUES (1, 'Seed LED panel 1 kW', 'lighting', 40.00);
INSERT INTO equipment_model VALUES (2, 'Seed Fresnel 650 W', 'lighting', 25.00);
INSERT INTO equipment_model VALUES (3, 'Seed Softbox 90 cm', 'lighting', 12.00);
INSERT INTO asset VALUES (1, 1, 'SD-1', 'available');
INSERT INTO asset VALUES (2, 1, 'SD-2', 'available');
INSERT INTO asset VALUES (3, 1, 'SD-3', 'in_repair');
INSERT INTO asset VALUES (4, 2, 'SD-4', 'available');
INSERT INTO asset VALUES (5, 2, 'SD-5', 'available');
INSERT INTO asset VALUES (6, 3, 'SD-6', 'available');

SELECT 'customer' AS table_name, count(*) FROM customer WHERE customer_id BETWEEN 1 AND 999
UNION ALL SELECT 'staff', count(*) FROM staff WHERE staff_id BETWEEN 1 AND 999
UNION ALL SELECT 'equipment_model', count(*) FROM equipment_model WHERE model_id BETWEEN 1 AND 999
UNION ALL SELECT 'asset', count(*) FROM asset WHERE asset_id BETWEEN 1 AND 999;