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



INSERT INTO rental_order VALUES (1, 1, 1, '2026-11-02 09:00', '2026-11-04 18:00', 'closed');
INSERT INTO rental_order VALUES (2, 2, 1, '2026-11-20 09:00', '2026-11-22 18:00', 'closed');
INSERT INTO rental_order VALUES (3, 3, 1, '2026-12-01 09:00', '2026-12-03 18:00', 'active');
INSERT INTO rental_order VALUES (4, 1, 1, '2026-12-10 09:00', '2026-12-12 18:00', 'confirmed');
INSERT INTO rental_order VALUES (5, 2, 1, '2026-12-10 09:00', '2026-12-12 18:00', 'cancelled');
INSERT INTO rental_order VALUES (6, 3, 1, '2026-12-15 09:00', '2026-12-16 18:00', 'requested');

INSERT INTO order_line VALUES (1, 1, 1, 1);
INSERT INTO order_line VALUES (2, 1, 2, 1);
INSERT INTO order_line VALUES (3, 2, 1, 1);
INSERT INTO order_line VALUES (4, 3, 1, 1);
INSERT INTO order_line VALUES (5, 4, 2, 1);
INSERT INTO order_line VALUES (6, 5, 1, 1);
INSERT INTO order_line VALUES (7, 6, 3, 1);

INSERT INTO allocation VALUES (1, 1, 1);
INSERT INTO allocation VALUES (2, 2, 4);
INSERT INTO allocation VALUES (3, 3, 3);
INSERT INTO allocation VALUES (4, 4, 2);
INSERT INTO allocation VALUES (5, 5, 5);
INSERT INTO allocation VALUES (6, 6, 1);

INSERT INTO handover VALUES (1, 1, 2, '2026-11-02 09:10', 'no visible damage');
INSERT INTO handover VALUES (2, 2, 2, '2026-11-02 09:10', 'no visible damage');
INSERT INTO handover VALUES (3, 3, 2, '2026-11-20 09:10', 'no visible damage');
INSERT INTO handover VALUES (4, 4, 2, '2026-12-01 09:10', 'no visible damage');

INSERT INTO asset_return VALUES (1, 1, 2, '2026-11-04 17:30');
INSERT INTO asset_return VALUES (2, 2, 2, '2026-11-04 17:30');
INSERT INTO asset_return VALUES (3, 3, 2, '2026-11-22 17:00');

INSERT INTO inspection VALUES (1, 1, 1, 3, 'ok', '2026-11-04 18:30');
INSERT INTO inspection VALUES (2, 4, 2, 3, 'ok', '2026-11-04 18:30');
INSERT INTO inspection VALUES (3, 3, 3, 3, 'damaged', '2026-11-22 17:30');

SELECT o.order_id, o.status, o.start_at, o.end_at, count(al.allocation_id) AS allocated
FROM rental_order o
JOIN order_line ol ON ol.order_id = o.order_id
LEFT JOIN allocation al ON al.order_line_id = ol.order_line_id
WHERE o.order_id BETWEEN 1 AND 999
GROUP BY o.order_id, o.status, o.start_at, o.end_at
ORDER BY o.order_id;



INSERT INTO customer
SELECT g, 'customer' || g || '@example.test', 'Customer ' || g, NULL
FROM generate_series(100001, 101000) AS g;

INSERT INTO staff
SELECT g, 'staff' || g || '@example.test', 'Staff ' || g, NULL,
       CASE WHEN g <= 100004 THEN 'coordinator'
            WHEN g <= 100007 THEN 'warehouse'
            ELSE 'technician' END
FROM generate_series(100001, 100010) AS g;

INSERT INTO equipment_model
SELECT g, 'Model ' || g, 'lighting', 10 + (g % 30) * 2
FROM generate_series(100001, 100030) AS g;

INSERT INTO asset
SELECT g, 100001 + (g - 100001) % 30, 'SN-' || g, 'available'
FROM generate_series(100001, 100500) AS g;

SELECT 'customer' AS table_name, count(*) FROM customer WHERE customer_id >= 100001
UNION ALL SELECT 'staff', count(*) FROM staff WHERE staff_id >= 100001
UNION ALL SELECT 'equipment_model', count(*) FROM equipment_model WHERE model_id >= 100001
UNION ALL SELECT 'asset', count(*) FROM asset WHERE asset_id >= 100001;