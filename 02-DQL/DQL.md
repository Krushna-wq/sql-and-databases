# DQL — Data Query Language

DQL (Data Query Language) is used to retrieve and fetch data from database tables.

The main command used in DQL is `SELECT`.

## 1. SELECT Basics

### Select All Columns

Retrieves all columns and records from a table.

**Syntax:**
```sql
SELECT * FROM table_name;
```

**Example:**
```sql
SELECT * FROM monitors;
```

### Select Specific Columns

Retrieves only the specified columns.

**Syntax:**
```sql
SELECT column1, column2
FROM table_name;
```

**Example:**
```sql
SELECT name, endpoint_url, method
FROM monitors;
```

## 2. WHERE Clause — Filtering

The `WHERE` clause filters records based on specified conditions.

### A. Exact Match (=)

Find records that exactly match a value.

```sql
SELECT *
FROM monitors
WHERE method = 'GET';
```

### B. Comparison Operators

Used to compare values.

| Operator | Meaning |
|---|---|
| `=` | Equal to |
| `>` | Greater than |
| `<` | Less than |
| `>=` | Greater than or equal to |
| `<=` | Less than or equal to |
| `!=` | Not equal to |
| `<>` | Not equal to (standard SQL) |

**Examples:**
```sql
SELECT *
FROM monitors
WHERE interval_seconds > 60;

SELECT *
FROM monitors
WHERE interval_seconds < 60;

SELECT *
FROM monitors
WHERE interval_seconds >= 60;

SELECT *
FROM monitors
WHERE interval_seconds <= 60;

SELECT *
FROM monitors
WHERE method <> 'GET';
```

### C. Logical Operators (AND, OR)

**AND:** All conditions must be TRUE.

```sql
SELECT *
FROM monitors
WHERE interval_seconds > 60
AND is_active = TRUE;
```

**OR:** At least one condition must be TRUE.

```sql
SELECT *
FROM monitors
WHERE interval_seconds > 60
OR method = 'POST';
```

**Combining AND and OR:**

Parentheses group conditions and control how they are evaluated.

```sql
SELECT *
FROM monitors
WHERE is_active = TRUE
AND (method = 'GET' OR method = 'POST');
```

### D. Pattern Matching (LIKE)

`LIKE` searches for values that match a specified pattern.

**Example — Names starting with P:**
```sql
SELECT *
FROM monitors
WHERE name LIKE 'P%';
```

### E. LIKE Wildcards

| Wildcard | Meaning |
|---|---|
| `%` | Matches any sequence of characters, including zero characters |
| `_` | Matches exactly one character |

**Examples:**

Names with `a` as the second character:
```sql
SELECT *
FROM monitors
WHERE name LIKE '_a%';
```

Names with `r` as the third character:
```sql
SELECT *
FROM monitors
WHERE name LIKE '__r%';
```

### F. NOT LIKE

Find values that do not match a specified pattern.

```sql
SELECT *
FROM monitors
WHERE name NOT LIKE 'P%';
```

### G. BETWEEN

Find values within a specified range. Both boundaries are included.

**Syntax:**
```sql
SELECT *
FROM table_name
WHERE column_name BETWEEN value1 AND value2;
```

**Example:**
```sql
SELECT *
FROM monitors
WHERE interval_seconds BETWEEN 30 AND 90;
```

### H. IN

Checks whether a value matches any value in a specified list.

```sql
SELECT *
FROM monitors
WHERE method IN ('GET', 'POST');
```

### I. NOT IN

Excludes the specified values.

```sql
SELECT *
FROM monitors
WHERE method NOT IN ('GET', 'POST');
```

### J. NOT BETWEEN

Finds values outside the specified range.

```sql
SELECT *
FROM monitors
WHERE interval_seconds NOT BETWEEN 30 AND 90;
```

### K. NULL Handling

`NULL` represents a missing or unknown value.

**IS NULL:** Finds records where a column has no value.

```sql
SELECT *
FROM monitors
WHERE last_checked_at IS NULL;
```

**IS NOT NULL:** Finds records where a column contains a value.

```sql
SELECT *
FROM monitors
WHERE last_checked_at IS NOT NULL;
```

**Note:** Use `IS NULL` and `IS NOT NULL` instead of `= NULL` or `!= NULL`.

### L. Complex Logic — Parentheses

Parentheses group conditions when combining logical operators.

```sql
SELECT *
FROM monitors
WHERE is_active = TRUE
AND (method = 'GET' OR method = 'POST');
```

## 3. Sorting — ORDER BY

`ORDER BY` sorts records based on one or more columns.

### A. Ascending Order (ASC)

Sorts values from smallest to largest.

```sql
SELECT name, interval_seconds
FROM monitors
ORDER BY interval_seconds ASC;
```

### B. Descending Order (DESC)

Sorts values from largest to smallest.

```sql
SELECT name, interval_seconds
FROM monitors
ORDER BY interval_seconds DESC;
```

### C. Multiple-Column Sorting

Sorts using multiple columns.

```sql
SELECT name, method, interval_seconds
FROM monitors
ORDER BY method ASC, interval_seconds DESC;
```

The first column is sorted first. The second column determines the order within matching values of the first column.

## 4. LIMIT and OFFSET — Pagination

### A. LIMIT

Restricts the number of records returned.

```sql
SELECT name, interval_seconds
FROM monitors
ORDER BY interval_seconds DESC
LIMIT 3;
```

Returns only the first three records after sorting.

### B. OFFSET

Skips a specified number of records before returning results.

```sql
SELECT name, interval_seconds
FROM monitors
ORDER BY interval_seconds DESC
LIMIT 3 OFFSET 3;
```

Skips the first three records and returns the next three.

**Pagination example:**

| Page | LIMIT | OFFSET |
|---|---:|---:|
| Page 1 | 3 | 0 |
| Page 2 | 3 | 3 |
| Page 3 | 3 | 6 |

## 5. Arithmetic Operations and Aliases

SQL supports arithmetic operations directly inside `SELECT` queries.

| Operator | Operation |
|---|---|
| `+` | Addition |
| `-` | Subtraction |
| `*` | Multiplication |
| `/` | Division |

### A. Arithmetic Calculations

**Addition:**
```sql
SELECT
    name,
    interval_seconds,
    interval_seconds + 30 AS adjusted_interval
FROM monitors;
```

**Multiplication:**
```sql
SELECT
    name,
    interval_seconds,
    interval_seconds * 1000 AS interval_ms
FROM monitors;
```

**Calculation using multiple columns:**
```sql
SELECT
    monitor_id,
    status_code,
    response_time_ms,
    status_code + response_time_ms AS combined_value
FROM monitor_logs;
```

### B. Aliases (AS)

`AS` assigns a temporary readable name to a column or calculated expression in the query result.

```sql
SELECT
    name,
    interval_seconds * 1000 AS interval_ms
FROM monitors;
```

**Note:** Calculated columns and aliases in a SELECT query do not permanently modify the database table.

## 6. DISTINCT

`DISTINCT` retrieves unique values and removes duplicate rows from the query result.

**Syntax:**
```sql
SELECT DISTINCT column_name
FROM table_name;
```

**Example:**
```sql
SELECT DISTINCT method
FROM monitors;
```

Returns each HTTP method only once, even if multiple API endpoints use the same method.

## DQL Summary

| Concept | Command / Keyword |
|---|---|
| Retrieve all columns | `SELECT *` |
| Retrieve specific columns | `SELECT column1, column2` |
| Filter records | `WHERE` |
| Compare values | `=`, `>`, `<`, `>=`, `<=` |
| Not equal | `!=`, `<>` |
| Combine conditions | `AND`, `OR` |
| Pattern matching | `LIKE`, `NOT LIKE` |
| Wildcards | `%`, `_` |
| Range filtering | `BETWEEN`, `NOT BETWEEN` |
| List filtering | `IN`, `NOT IN` |
| NULL filtering | `IS NULL`, `IS NOT NULL` |
| Sort records | `ORDER BY`, `ASC`, `DESC` |
| Limit records | `LIMIT` |
| Skip records | `OFFSET` |
| Arithmetic | `+`, `-`, `*`, `/` |
| Column aliases | `AS` |
| Unique values | `DISTINCT` |

## Learning Progress

- [x] SELECT Basics
- [x] WHERE and Filtering
- [x] Comparison Operators
- [x] Logical Operators (AND, OR)
- [x] LIKE and Wildcards
- [x] BETWEEN and IN
- [x] NULL Handling
- [x] Complex Conditions
- [x] ORDER BY
- [x] LIMIT and OFFSET
- [x] Arithmetic Operations and Aliases
- [x] DISTINCT

