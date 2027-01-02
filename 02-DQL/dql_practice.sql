SELECT *
FROM monitors;
SELECT name,
    endpoint_url,
    method
FROM monitors;
SELECT *
FROM monitors
WHERE method = 'GET';
SELECT *
FROM monitors
WHERE interval_seconds > 60;
SELECT name,
    interval_seconds
FROM monitors
WHERE interval_seconds < 60;
SELECT name,
    interval_seconds
FROM monitors
WHERE interval_seconds >= 60;
SELECT name,
    interval_seconds
FROM monitors
WHERE interval_seconds <= 60;
SELECT name,
    interval_seconds,
    is_active
FROM monitors
WHERE interval_seconds > 60
    AND is_active = TRUE;
SELECT name,
    interval_seconds,
    is_active,
    method
FROM monitors
WHERE interval_seconds > 60
    OR method = 'POST'
SELECT name,
    interval_seconds,
    is_active,
    method
FROM monitors
WHERE is_active = TRUE
    AND (
        method = 'GET'
        OR method = 'POST'
    );
SELECT name,
    method
FROM monitors
WHERE method != 'GET';
SELECT name,
    method
FROM monitors
WHERE method <> 'GET';
SELECT *
FROM monitors
WHERE name LIKE 'P%';
SELECT *
FROM monitors
WHERE name LIKE '_a%';
SELECT *
FROM monitors
WHERE name LIKE '__r%';
SELECT name
FROM monitors
WHERE name NOT LIKE 'P%';
SELECT name,
    interval_seconds
FROM monitors
WHERE interval_seconds BETWEEN 30 AND 90;
SELECT name,
    method
FROM monitors
WHERE method IN ('GET', 'POST');
SELECT name,
    method
FROM monitors
WHERE method NOT IN ('GET', 'POST');
SELECT name,
    interval_seconds
FROM monitors
WHERE interval_seconds NOT BETWEEN 30 AND 90;
SELECT name,
    last_checked_at
FROM monitors
WHERE last_checked_at IS NULL;
SELECT name,
    last_checked_at
FROM monitors
WHERE last_checked_at IS NOT NULL;
SELECT name,
    interval_seconds
FROM monitors
ORDER BY interval_seconds ASC;
SELECT name,
    interval_seconds
FROM monitors
ORDER BY interval_seconds DESC;
SELECT name,
    interval_seconds
FROM monitors
ORDER BY method ASC,
    interval_seconds DESC;
SELECT name,
    interval_seconds
FROM monitors
ORDER BY name ASC,
    interval_seconds ASC
LIMIT 3;
-- pagination
SELECT name,
    interval_seconds
FROM monitors
ORDER BY interval_seconds DESC
LIMIT 3 OFFSET 3;
SELECT name,
    interval_seconds,
    interval_seconds + 30 AS adjusted_interval
FROM monitors;
SELECT name,
    interval_seconds,
    interval_seconds * 1000 AS interval_ms
FROM monitors;


SELECT
    status_code,
    response_time_ms,
    status_code + response_time_ms AS combined_value
FROM monitor_logs;

SELECT DISTINCT method
FROM monitors;