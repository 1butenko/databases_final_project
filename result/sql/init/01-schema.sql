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
    serial_no INT NOT NULL UNIQUE,
    status TEXT NOT NULL DEFAULT 'available' CHECK (
        status IN (
            'available',
            'in_repair',
            'retired'
        )
    )
);

CREATE TABLE rental_order (
    order_id integer PRIMARY KEY,
    customer_id integer NOT NULL REFERENCES customer (customer_id),
    staff_id integer NOT NULL REFERENCES staff (staff_id), -- coordinator
    start_at timestamp NOT NULL,
    end_at timestamp NOT NULL,
    status text NOT NULL DEFAULT 'requested' CHECK (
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
    order_line_id integer PRIMARY KEY,
    order_id integer NOT NULL REFERENCES rental_order (order_id),
    model_id integer NOT NULL REFERENCES equipment_model (model_id),
    quantity integer NOT NULL CHECK (quantity > 0),
    UNIQUE (order_id, model_id)
);

CREATE TABLE allocation (
    allocation_id integer PRIMARY KEY,
    order_line_id integer NOT NULL REFERENCES order_line (order_line_id),
    asset_id integer NOT NULL REFERENCES asset (asset_id),
    UNIQUE (order_line_id, asset_id)
);

CREATE TABLE handover (
    handover_id integer PRIMARY KEY,
    allocation_id integer NOT NULL UNIQUE REFERENCES allocation (allocation_id),
    staff_id integer NOT NULL REFERENCES staff (staff_id),
    handed_at timestamp NOT NULL,
    condition_out text NOT NULL
);

CREATE TABLE asset_return (
    return_id integer PRIMARY KEY,
    allocation_id integer NOT NULL UNIQUE REFERENCES allocation (allocation_id),
    staff_id integer NOT NULL REFERENCES staff (staff_id),
    returned_at timestamp NOT NULL
);

CREATE TABLE inspection (
    inspection_id integer PRIMARY KEY,
    asset_id integer NOT NULL REFERENCES asset (asset_id),
    return_id integer REFERENCES asset_return (return_id),
    staff_id integer NOT NULL REFERENCES staff (staff_id),
    result text NOT NULL CHECK (result IN ('ok', 'damaged')),
    inspected_at timestamp NOT NULL
);