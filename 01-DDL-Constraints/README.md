# DDL – Data Definition Language

## Overview

DDL (Data Definition Language) is used to create, modify and manage the structure of database objects such as databases and tables.

## 1. DDL Commands

| Command | Purpose |
|---|---|
| `CREATE` | Creates a database object. |
| `ALTER` | Modifies an existing database object's structure. |
| `DROP` | Deletes a database object and its structure. |
| `TRUNCATE` | Removes all records while preserving the table structure. |

### Examples

```sql
CREATE DATABASE sql_learning;

CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

ALTER TABLE students
ADD COLUMN city VARCHAR(50);

DROP TABLE students;

TRUNCATE TABLE students;
```

## 2. SQL Data Types

### Numeric Types

| Data Type | Purpose |
|---|---|
| `INT` / `INTEGER` | Stores whole numbers. |
| `NUMERIC(p,s)` | Stores exact decimal numbers. |
| `SERIAL` | Automatically generates sequential integer values. |

### Character / String Types

| Data Type | Purpose |
|---|---|
| `VARCHAR(n)` | Variable-length string with a maximum length. |
| `CHAR(n)` | Fixed-length string, padded with spaces. |
| `TEXT` | Variable-length text without a declared length limit. |

### Other Data Types

| Data Type | Purpose |
|---|---|
| `BOOLEAN` | Stores TRUE or FALSE. |
| `DATE` | Stores calendar dates. |
| `TIME` | Stores time of day. |
| `TIMESTAMP` | Stores date and time. |
| `TIMESTAMPTZ` | Stores a timestamp with time-zone awareness. |

## 3. SQL Constraints

Constraints enforce rules on data stored in a table.

| Constraint | Purpose |
|---|---|
| `PRIMARY KEY` | Uniquely identifies each row and cannot be NULL. |
| `NOT NULL` | Prevents NULL values in a column. |
| `UNIQUE` | Prevents duplicate non-NULL values by default. |
| `CHECK` | Ensures values satisfy a specified condition. |
| `DEFAULT` | Provides a value when one is not explicitly supplied. |
| `FOREIGN KEY` | Establishes a relationship with another table and enforces referential integrity. |

## 4. Adding and Removing Constraints

### ADD CONSTRAINT

Adds a constraint to an existing table.

```sql
ALTER TABLE submissions
ADD CONSTRAINT check_link_format
CHECK (submission_link LIKE 'http%');
```

### DROP CONSTRAINT

Removes an existing constraint from a table.

```sql
ALTER TABLE submissions
DROP CONSTRAINT check_link_format;
```

## 5. Foreign Keys and Referential Actions

### REFERENCES

A foreign key references a key in another table.

```sql
student_id INT REFERENCES students(student_id)
```

### ON DELETE CASCADE

Automatically deletes associated child records when the referenced parent record is deleted.

```sql
student_id INT
REFERENCES students(student_id)
ON DELETE CASCADE
```

## 6. Composite UNIQUE Constraint

Ensures that a combination of multiple column values is unique.

```sql
UNIQUE (student_id, assignment_id)
```

Example: A student can submit an assignment only once, while different students can submit the same assignment.

---

## Learning Status

- [x] DDL commands
- [x] SQL data types
- [x] CREATE TABLE
- [x] SQL constraints
- [x] ALTER TABLE
- [x] ADD CONSTRAINT and DROP CONSTRAINT
- [x] FOREIGN KEY and REFERENCES
- [x] ON DELETE CASCADE
- [x] Composite UNIQUE constraint

