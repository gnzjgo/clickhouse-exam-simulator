-- Builds the practice data in the `exam` database. Run on reset.
-- The candidate creates their own tables alongside these.

CREATE TABLE exam.deliveries (
    delivery_id UInt64,
    depot_id UInt32,
    delivery_date Date,
    country String,
    service String,
    fee Float64,
    status String
) ENGINE = MergeTree ORDER BY (delivery_date, delivery_id);

INSERT INTO exam.deliveries
SELECT
    number + 1,
    toUInt32(rand() % 200 + 1),
    toDate('2025-01-01') + rand() % 365,
    arrayElement(['UK', 'FR', 'DE', 'US', 'IN'], rand() % 5 + 1),
    arrayElement(['express', 'standard', 'economy', 'freight', 'same_day', 'bulk'], rand() % 6 + 1),
    round(rand() % 50000 / 100 + 5, 2),
    arrayElement(['delivered', 'delivered', 'delivered', 'in_transit', 'failed'], rand() % 5 + 1)
FROM numbers(5000);

CREATE TABLE exam.courier_raw (
    courier_id UInt32,
    email String,
    updated_at DateTime
) ENGINE = MergeTree ORDER BY (courier_id, updated_at);

INSERT INTO exam.courier_raw VALUES
    (1, 'a@example.com', '2025-01-01 10:00:00'),
    (1, 'a2@example.com', '2025-02-01 09:00:00'),
    (2, 'b@example.com', '2025-01-15 12:00:00'),
    (2, 'b@example.com', '2025-01-10 12:00:00'),
    (3, 'c@example.com', '2025-03-03 08:00:00');

CREATE TABLE exam.raw_delivery (
    delivery_id String,
    delivery_date String,
    fee String,
    status String
) ENGINE = MergeTree ORDER BY delivery_id;

INSERT INTO exam.raw_delivery VALUES
    ('1', '2025-01-05', '19.99', 'delivered'),
    ('2', '2025-01-06', '', 'delivered'),
    ('3', '2025-02-28', '5.00', 'in_transit'),
    ('4', '2025-02-10', '100.50', 'failed'),
    ('5', '2025-03-01', '7', 'delivered');

CREATE TABLE exam.depots (
    depot_id UInt32,
    name String,
    country String
) ENGINE = MergeTree ORDER BY depot_id;

INSERT INTO exam.depots
SELECT toUInt32(number + 1), concat('Depot ', toString(number + 1)), arrayElement(['UK', 'FR', 'DE', 'US', 'IN'], number % 5 + 1)
FROM numbers(200);
