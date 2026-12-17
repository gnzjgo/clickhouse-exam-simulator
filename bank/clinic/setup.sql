-- Builds the practice data in the `exam` database. Run on reset.
-- The candidate creates their own tables alongside these.

CREATE TABLE exam.visits (
    visit_id UInt64,
    patient_id UInt32,
    visit_date Date,
    country String,
    treatment String,
    cost Float64,
    status String
) ENGINE = MergeTree ORDER BY (visit_date, visit_id);

INSERT INTO exam.visits
SELECT
    number + 1,
    toUInt32(rand() % 200 + 1),
    toDate('2025-01-01') + rand() % 365,
    arrayElement(['UK', 'FR', 'DE', 'US', 'IN'], rand() % 5 + 1),
    arrayElement(['checkup', 'physio', 'dental', 'radiology', 'optics', 'cardio'], rand() % 6 + 1),
    round(rand() % 50000 / 100 + 5, 2),
    arrayElement(['attended', 'attended', 'attended', 'booked', 'no_show'], rand() % 5 + 1)
FROM numbers(5000);

CREATE TABLE exam.patient_record_raw (
    patient_record_id UInt32,
    email String,
    updated_at DateTime
) ENGINE = MergeTree ORDER BY (patient_record_id, updated_at);

INSERT INTO exam.patient_record_raw VALUES
    (1, 'a@example.com', '2025-01-01 10:00:00'),
    (1, 'a2@example.com', '2025-02-01 09:00:00'),
    (2, 'b@example.com', '2025-01-15 12:00:00'),
    (2, 'b@example.com', '2025-01-10 12:00:00'),
    (3, 'c@example.com', '2025-03-03 08:00:00');

CREATE TABLE exam.raw_visit (
    visit_id String,
    visit_date String,
    cost String,
    status String
) ENGINE = MergeTree ORDER BY visit_id;

INSERT INTO exam.raw_visit VALUES
    ('1', '2025-01-05', '19.99', 'attended'),
    ('2', '2025-01-06', '', 'attended'),
    ('3', '2025-02-28', '5.00', 'booked'),
    ('4', '2025-02-10', '100.50', 'no_show'),
    ('5', '2025-03-01', '7', 'attended');

CREATE TABLE exam.patients (
    patient_id UInt32,
    name String,
    country String
) ENGINE = MergeTree ORDER BY patient_id;

INSERT INTO exam.patients
SELECT toUInt32(number + 1), concat('Patient ', toString(number + 1)), arrayElement(['UK', 'FR', 'DE', 'US', 'IN'], number % 5 + 1)
FROM numbers(200);
