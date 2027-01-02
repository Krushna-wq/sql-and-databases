SELECT * FROM monitors;

INSERT INTO monitors(name, endpoint_url, method, interval_seconds)
VALUES (
    'Analytics API',
    'https://api.example.com/analytics',
    'GET',
    '120'
);

SELECT * FROM monitors;


INSERT INTO monitors (name, endpoint_url, method, interval_seconds)
VALUES
('Billing API', 'https://api.example.com/billing', 'GET', 60),
('Inventory API', 'https://api.example.com/inventory', 'GET', 90),
('Shipping API', 'https://api.example.com/shipping', 'POST', 120);

SELECT * FROM monitors;

INSERT INTO monitors (name, endpoint_url, interval_seconds)
VALUES (
    'Review API',
    'https://api.example.com/reviews',
    120
);

SELECT * FROM monitors
WHERE name = 'Review API';

UPDATE monitors
SET interval_seconds = 180
WHERE name = 'Analytics API';

SELECT interval_seconds FROM monitors;

UPDATE monitors
SET interval_seconds = 300
WHERE method = 'GET';

SELECT name, method, interval_seconds
FROM monitors;

UPDATE monitors
SET is_active = FALSE
WHERE name = 'Shipping API';

SELECT name, method, interval_seconds, is_active
FROM monitors;

DELETE FROM Monitors
WHERE name = 'Shipping API';


SELECT * FROM monitors;


DELETE FROM Monitors
WHERE (interval_seconds > 300);

SELECT * FROM monitors;

SELECT *
FROM monitors
WHERE interval_seconds > 300;