CREATE DATABASE uptime_db;

CREATE TABLE monitors(
    monitor_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    endpoint_url VARCHAR(255) UNIQUE NOT NULL,
    method VARCHAR(10) DEFAULT 'GET',
    interval_seconds INT CHECK (interval_seconds > 0),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SELECT * FROM monitors;

INSERT INTO monitors(name, endpoint_url, method, interval_seconds)
VALUES
('GitHub API', 'https://api.github.com', 'GET', 60),
('JSONPlaceholder', 'https://jsonplaceholder.typicode.com/posts', 'GET', 120),
('Payment API', 'https://example.com/api/payments', 'POST', 30);

SELECT * FROM monitors;

INSERT INTO monitors (name, endpoint_url, interval_seconds)
VALUES (
    'Weather API',
    'https://example.org/weather',
    60
);

SELECT * FROM monitors;

ALTER TABLE monitors
ADD COLUMN last_checked_at TIMESTAMP;

SELECT * FROM monitors;


ALTER TABLE monitors
ADD CONSTRAINT valid_http_method 
CHECK( 
    method IN('GET', 'POST', 'PUT', 'PATCH', 'DELETE')
    );

INSERT INTO monitors (name, endpoint_url, method, interval_seconds)
VALUES (
    'Weather API',
    'https://example.org/weather',
    'HELLO',
    60
);

ALTER TABLE monitors
DROP CONSTRAINT valid_http_method;


CREATE TABLE monitor_logs(
    log_id SERIAL PRIMARY KEY,
    monitor_id INT REFERENCES monitors(monitor_id),
    status_code INT,
    response_time_ms INT
);

SELECT * FROM monitor_logs;

SELECT monitor_id FROM monitors;

INSERT INTO monitor_logs (monitor_id, status_code, response_time_ms)
VALUES (1, 200, 150);

SELECT * FROM monitor_logs;

-- INSERT INTO monitor_logs (monitor_id, status_code, response_time_ms)
-- VALUES (9999, 500, 300);

SELECT * FROM monitor_logs;

CREATE TABLE monitor_logs_cascade(
    log_id SERIAL PRIMARY KEY,
    monitor_id INT REFERENCES monitors(monitor_id) ON DELETE CASCADE,
    status_code INT,
    response_time_ms INT
);

SELECT monitor_id, name FROM monitors;

-- INSERT INTO monitor_logs_cascade
-- (monitor_id, status_code, response_time_ms)
-- VALUES
-- (1, 200, 150),
-- (1, 500, 300);

SELECT monitor_id, name
FROM monitors;

INSERT INTO monitors (name, endpoint_url, interval_seconds)
VALUES (
    'Cascade Test Monitor',
    'https://cascade-test.example.com',
    60
)
RETURNING monitor_id;


INSERT INTO monitor_logs_cascade
(monitor_id, status_code, response_time_ms)
VALUES
(10, 200, 150),
(10, 500, 300);

SELECT * FROM monitor_logs_cascade;

DELETE FROM monitors
WHERE monitor_id = 10;

SELECT * FROM monitor_logs_cascade;


CREATE TABLE monitor_checks (
    check_id SERIAL PRIMARY KEY,
    monitor_id INT REFERENCES monitors(monitor_id),
    checked_at TIMESTAMP NOT NULL,
    status_code INT,
    response_time_ms INT,

    UNIQUE (monitor_id, checked_at)
);


INSERT INTO monitor_checks
(monitor_id, checked_at, status_code, response_time_ms)
VALUES
(1, '2027-01-01 10:00:00', 200, 150),
(1, '2027-01-01 10:05:00', 200, 120);


SELECT * FROM monitor_checks;


INSERT INTO monitor_checks
(monitor_id, checked_at, status_code, response_time_ms)
VALUES
(1, '2027-01-01 10:00:00', 500, 300);


--