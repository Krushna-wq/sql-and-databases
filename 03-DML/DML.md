
# DML – Data Manipulation Language

## 1. Introduction to DML

**DML (Data Manipulation Language)** is used to manipulate the data stored inside database tables.

DML allows us to:
- Insert new records.
- Update existing records.
- Delete existing records.

DML mainly covers three operations:

| Command | Purpose |
|---|---|
| `INSERT` | Add new records |
| `UPDATE` | Modify existing records |
| `DELETE` | Remove existing records |

These operations are also related to CRUD:

| CRUD Operation | SQL Command |
|---|---|
| Create | INSERT |
| Read | SELECT (DQL) |
| Update | UPDATE |
| Delete | DELETE |

---

## 2. INSERT – Adding Records

The `INSERT` statement is used to add new records into a table.

### A. Single-row INSERT

Used to insert one record at a time.

**Syntax:**

```sql
INSERT INTO table_name (column1, column2, column3)
VALUES (value1, value2, value3);
```

**Example:**

```sql
INSERT INTO monitors (name, endpoint_url, method, interval_seconds)
VALUES (
    'Analytics API',
    'https://api.example.com/analytics',
    'GET',
    120
);
```

### B. Multiple-row INSERT

Used to insert multiple records using a single INSERT statement.

**Syntax:**

```sql
INSERT INTO table_name (column1, column2, column3)
VALUES
    (value1, value2, value3),
    (value1, value2, value3),
    (value1, value2, value3);
```

**Example:**

```sql
INSERT INTO monitors (name, endpoint_url, method, interval_seconds)
VALUES
('Billing API', 'https://api.example.com/billing', 'GET', 60),
('Inventory API', 'https://api.example.com/inventory', 'GET', 90),
('Shipping API', 'https://api.example.com/shipping', 'POST', 120);
```

### C. INSERT with DEFAULT values

When a column has a default value, we can omit that column from the INSERT statement.

PostgreSQL automatically inserts its defined default value.

**Example:**

```sql
INSERT INTO monitors (name, endpoint_url, interval_seconds)
VALUES (
    'Review API',
    'https://api.example.com/reviews',
    120
);
```

The following columns are automatically populated:

| Column | Default Value |
|---|---|
| `method` | `'GET'` |
| `is_active` | `TRUE` |
| `created_at` | `CURRENT_TIMESTAMP` |
| `last_checked_at` | `NULL` (no default explicitly defined; nullable column) |

**Important:** If a column has a default value and is omitted from the INSERT statement, PostgreSQL uses that default.

### Verifying inserted records

```sql
SELECT * FROM monitors;
```

---

## 3. UPDATE – Modifying Existing Records

The `UPDATE` statement is used to modify existing records in a table.

**Syntax:**

```sql
UPDATE table_name
SET column_name = new_value
WHERE condition;
```

**Important:** Always use `WHERE` when you intend to update specific records. Without `WHERE`, every row in the table will be updated.

### A. Single-row UPDATE

Used to modify a specific record.

**Example:**

Increase the checking interval of Analytics API to 180 seconds.

```sql
UPDATE monitors
SET interval_seconds = 180
WHERE name = 'Analytics API';
```

### B. Bulk UPDATE

Used to update multiple records that satisfy a condition.

**Example:**

Set the checking interval of all GET monitors to 300 seconds.

```sql
UPDATE monitors
SET interval_seconds = 300
WHERE method = 'GET';
```

### C. UPDATE a Boolean value

Used to change a Boolean column value.

**Example:**

Mark Shipping API as inactive.

```sql
UPDATE monitors
SET is_active = FALSE
WHERE name = 'Shipping API';
```

### Verifying updated records

```sql
SELECT name, method, interval_seconds, is_active
FROM monitors;
```

---

## 4. DELETE – Removing Records

The `DELETE` statement is used to remove existing records from a table.

**Syntax:**

```sql
DELETE FROM table_name
WHERE condition;
```

**Important:** Always use `WHERE` when you intend to delete specific records. Without `WHERE`, all records will be deleted.

### A. Delete a specific record

Used to delete one particular record based on a condition.

**Example:**

Delete Shipping API.

```sql
DELETE FROM monitors
WHERE name = 'Shipping API';
```

### B. Conditional DELETE

Used to delete multiple records that satisfy a particular condition.

**Example:**

Delete monitors whose checking interval is greater than 300 seconds.

```sql
DELETE FROM monitors
WHERE interval_seconds > 300;
```

If no records satisfy the condition, PostgreSQL deletes zero rows without throwing an error.

### C. DELETE all records

Used to delete every record from a table.

```sql
DELETE FROM monitors;
```

**Warning:** This deletes all rows from the table but preserves the table structure, columns, constraints and indexes.

Do not execute this on a table containing important data unless you intentionally want to remove every record.

---

## 5. Important Points to Remember

| Concept | Explanation |
|---|---|
| INSERT | Adds new records to a table |
| Multiple-row INSERT | Adds multiple records in one statement |
| DEFAULT | Uses the predefined default value when a column is omitted |
| UPDATE | Modifies existing records |
| Bulk UPDATE | Modifies multiple matching records |
| DELETE | Removes records from a table |
| DELETE without WHERE | Removes all records from the table |
| UPDATE without WHERE | Updates all records in the table |

### Important reminders

1. Always check your conditions before executing UPDATE or DELETE.
2. Use `WHERE` to target specific records.
3. INSERT can add one or multiple records.
4. Default values are automatically applied when applicable columns are omitted.
5. DELETE removes records, not the table itself.
6. PostgreSQL does not report an error when a DELETE condition matches zero records.

---

## 6. DML Completion Checklist

- [x] Single-row INSERT
- [x] Multiple-row INSERT
- [x] INSERT with DEFAULT values
- [x] Single-row UPDATE
- [x] Bulk UPDATE
- [x] UPDATE Boolean value
- [x] Specific-row DELETE
- [x] Conditional DELETE
- [x] DELETE all records
