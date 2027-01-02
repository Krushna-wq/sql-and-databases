# DDL – Data Definition Language

## Overview

DDL (Data Definition Language) is used to create, modify and manage the structure of database objects such as databases and tables.

## 1. DDL Commands

### CREATE

Creates a new database or database object.

```sql
-- Create database
CREATE DATABASE uptime_db;

-- Create table
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);
```

### ALTER

Modifies the structure of an existing table.

```sql
-- Add a new column
ALTER TABLE students
ADD COLUMN city VARCHAR(50);
```

### DROP

Deletes a database object along with its structure.

```sql
DROP TABLE students;
```

### TRUNCATE

Deletes all records from a table while preserving its structure.

```sql
TRUNCATE TABLE students;
```

## 2. SQL Data Types

### Numeric Data Types

| Data Type | Purpose | Example |
|---|---|---|
| `INT` / `INTEGER` | Whole numbers | `age INT` |
| `NUMERIC(p,s)` | Exact decimal numbers | `score NUMERIC(5,2)` |
| `SERIAL` | Auto-incrementing integer | `id SERIAL` |

```sql
age INT,
score NUMERIC(5,2),
student_id SERIAL
```

`NUMERIC(5,2)` means 5 total digits, with 2 digits after the decimal point.

### Character / String Data Types

| Data Type | Purpose | Example |
|---|---|---|
| `VARCHAR(n)` | Variable-length string | `name VARCHAR(50)` |
| `CHAR(n)` | Fixed-length string | `code CHAR(10)` |
| `TEXT` | Variable-length text | `description TEXT` |

```sql
name VARCHAR(50),
phone_number CHAR(10),
description TEXT
```

### Other Data Types

| Data Type | Purpose | Example |
|---|---|---|
| `BOOLEAN` | True or False | `is_active BOOLEAN` |
| `DATE` | Calendar date | `created_date DATE` |
| `TIME` | Time of day | `start_time TIME` |
| `TIMESTAMP` | Date and time | `created_at TIMESTAMP` |
| `TIMESTAMPTZ` | Timestamp with time-zone awareness | `created_at TIMESTAMPTZ` |

```sql
is_active BOOLEAN,
created_date DATE,
start_time TIME,
created_at TIMESTAMP,
updated_at TIMESTAMPTZ
```

## 3. SQL Constraints

Constraints enforce rules on the data stored in a table.

### PRIMARY KEY

Uniquely identifies each row. Cannot contain NULL or duplicate values.

```sql
student_id SERIAL PRIMARY KEY
```

### NOT NULL

Prevents a column from containing NULL values.

```sql
first_name VARCHAR(50) NOT NULL
```

### UNIQUE

Prevents duplicate non-NULL values by default.

```sql
email VARCHAR(100) UNIQUE
```

### CHECK

Ensures that values satisfy a specified condition.

**Important:** Write the condition inside parentheses.

```sql
-- Age must be greater than 12
age INT CHECK (age > 12);

-- Score must be between 0 and 100
score NUMERIC(5,2)
CHECK (score >= 0 AND score <= 100);

-- Status must match one of the allowed values
current_status VARCHAR(20)
CHECK (current_status IN ('active', 'graduated', 'dropped_out'));
```

### DEFAULT

Automatically provides a value when one is not explicitly supplied.

```sql
current_status VARCHAR(20) DEFAULT 'active',

is_active BOOLEAN DEFAULT TRUE,

enrollment_date DATE DEFAULT CURRENT_DATE,

created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
```

## 4. INSERT INTO

Used to insert new records into a table.

### Insert a single record

```sql
INSERT INTO students (first_name, email, age)
VALUES ('John', 'john@example.com', 22);
```

### Insert multiple records

```sql
INSERT INTO students (first_name, email, age)
VALUES
('John', 'john@example.com', 22),
('Alex', 'alex@example.com', 24);
```

### Insert records using DEFAULT values

```sql
INSERT INTO students (first_name, email)
VALUES ('John', 'john@example.com');
```

Columns with DEFAULT values automatically receive their default values when omitted.

## 5. SELECT

Used to retrieve records from a table.

```sql
-- Retrieve all columns
SELECT * FROM students;

-- Retrieve specific columns
SELECT first_name, email FROM students;

-- Check the current database
SELECT current_database();
```

## 6. ALTER TABLE – Adding and Removing Constraints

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

## 7. FOREIGN KEY and REFERENCES

A FOREIGN KEY establishes a relationship between two tables and enforces referential integrity.

```sql
CREATE TABLE submissions (
    submission_id SERIAL PRIMARY KEY,

    student_id INT
    REFERENCES students(student_id),

    assignment_id INT
    REFERENCES assignments(assignment_id)
);
```

- `student_id` references `students(student_id)`.
- `assignment_id` references `assignments(assignment_id)`.

## 8. ON DELETE CASCADE

Automatically deletes associated child records when the referenced parent record is deleted.

```sql
CREATE TABLE submissions (
    submission_id SERIAL PRIMARY KEY,

    student_id INT
    REFERENCES students(student_id)
    ON DELETE CASCADE,

    assignment_id INT
    REFERENCES assignments(assignment_id)
    ON DELETE CASCADE
);
```

## 9. Composite UNIQUE Constraint

Ensures that a combination of multiple columns contains no duplicate combinations.

```sql
CREATE TABLE submissions (
    submission_id SERIAL PRIMARY KEY,

    student_id INT REFERENCES students(student_id),

    assignment_id INT REFERENCES assignments(assignment_id),

    UNIQUE (student_id, assignment_id)
);
```

A student can submit different assignments, but the same student cannot submit the same assignment twice.

---

## Learning Checklist


- [x] Introduction to DDL
- [x] CREATE DATABASE
- [x] CREATE TABLE
- [x] ALTER TABLE
- [x] DROP TABLE
- [x] TRUNCATE TABLE
- [x] Numeric Data Types
- [x] Character / String Data Types
- [x] Other Data Types
- [x] SERIAL
- [x] PRIMARY KEY
- [x] NOT NULL
- [x] UNIQUE
- [x] CHECK
- [x] DEFAULT
- [x] INSERT INTO
- [x] SELECT
- [x] ADD CONSTRAINT
- [x] DROP CONSTRAINT
- [x] FOREIGN KEY and REFERENCES
- [x] ON DELETE CASCADE
- [x] Composite UNIQUE Constraint