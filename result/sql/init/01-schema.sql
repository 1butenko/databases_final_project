DROP TABLE IF EXISTS inspection,
asset_return,
handover,
allocation,
order_line,
rental_order,
asset,
equipment_model,
staff,
customer;

CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    email TEXT NOT NULL UNIQUE,
    name TEXT NOT NULL,
    phone VARCHAR(15)
);

CREATE TABLE staff (
    staff_id INT PRIMARY KEY,
    email TEXT NOT NULL UNIQUE,
    name TEXT NOT NULL,
    phone VARCHAR(15),
    role TEXT NOT NULL CHECK (
        role IN (
            'coordinator',
            'warehouse',
            'technician'
        )
    )
);

CREATE TABLE equipment_model (
    model_id INT PRIMARY KEY,
    name text NOT NULL UNIQUE,
    category TEXT NOT NULL,
    daily_rate NUMERIC(10, 2) NOT NULL CHECK (daily_rate >= 0)
);

CREATE TABLE asset (
    asset_id INT PRIMARY KEY,
    model_id INT NOT NULL REFERENCES equipment_model (model_id),
    serial_no TEXT NOT NULL UNIQUE,
    status TEXT NOT NULL DEFAULT 'available' CHECK (
        status IN (
            'available',
            'in_repair',
            'retired'
        )
    )
);

CREATE TABLE rental_order (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customer (customer_id),
    staff_id INT NOT NULL REFERENCES staff (staff_id),
    start_at TIMESTAMP NOT NULL,
    end_at TIMESTAMP NOT NULL,
    status TEXT NOT NULL DEFAULT 'requested' CHECK (
        status IN (
            'requested',
            'confirmed',
            'active',
            'closed',
            'cancelled'
        )
    ),
    CHECK (end_at > start_at)
);

CREATE TABLE order_line (
    order_line_id INT PRIMARY KEY,
    order_id INT NOT NULL REFERENCES rental_order (order_id),
    model_id INT NOT NULL REFERENCES equipment_model (model_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    UNIQUE (order_id, model_id)
);

CREATE TABLE allocation (
    allocation_id INT PRIMARY KEY,
    order_line_id INT NOT NULL REFERENCES order_line (order_line_id),
    asset_id INT NOT NULL REFERENCES asset (asset_id),
    UNIQUE (order_line_id, asset_id)
);

CREATE TABLE handover (
    handover_id INT PRIMARY KEY,
    allocation_id INT NOT NULL UNIQUE REFERENCES allocation (allocation_id),
    staff_id INT NOT NULL REFERENCES staff (staff_id),
    handed_at TIMESTAMP NOT NULL,
    condition_out TEXT NOT NULL
);

CREATE TABLE asset_return (
    return_id INT PRIMARY KEY,
    allocation_id INT NOT NULL UNIQUE REFERENCES allocation (allocation_id),
    staff_id INT NOT NULL REFERENCES staff (staff_id),
    returned_at TIMESTAMP NOT NULL
);

CREATE TABLE inspection (
    inspection_id INT PRIMARY KEY,
    asset_id INT NOT NULL REFERENCES asset (asset_id),
    return_id INT REFERENCES asset_return (return_id),
    staff_id INT NOT NULL REFERENCES staff (staff_id),
    result TEXT NOT NULL CHECK (result IN ('ok', 'damaged')),
    inspected_at TIMESTAMP NOT NULL
);