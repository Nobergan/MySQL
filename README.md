# MySQL Cheat Sheet

A comprehensive collection of commonly used MySQL commands, structured for quick reference.

## 1. Environment & Connection

### Setup PATH
Add MySQL binaries to your system path to run `mysql` from any directory.
```bash
export PATH="/usr/local/mysql/bin:additional_paths"
```

### Log in to MySQL
Connect to the server as the `root` user (you will be prompted for a password).
```bash
mysql -u root -p
```

### Database Context
List all tables in the current database or switch to a specific database.
```sql
-- Select a database
USE database_name;

-- Show all tables in the current database
SHOW TABLES;
```

---

## 2. Table Management (DDL)
*Data Definition Language — used to define and modify the database structure (e.g., creating tables).*

### Create Table
Define a new table with specific columns and constraints.
```sql
CREATE TABLE table_name (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    age INT NOT NULL,
    gender VARCHAR(6) NOT NULL
);
```

#### Key Terms:
- **INT**: Integer (numeric value).
- **PRIMARY KEY**: Uniquely identifies each record; provides the fastest search performance.
- **AUTO_INCREMENT**: Automatically generates a unique ID for every new entry.
- **VARCHAR(size)**: Variable-length string with a maximum character limit (e.g., 255).
- **NOT NULL**: Ensures the column cannot be empty.

---

## 3. Data Manipulation (DML)
*Data Manipulation Language — used to manage the data within the tables (e.g., inserting or updating records).*

### Insert Data
Add new records to a table.
```sql
-- Insert values into all columns (ID is null because of auto_increment)
INSERT INTO table_name VALUES (NULL, 'Julia', 34, 'female');

-- Insert values into specific columns
INSERT INTO table_name (name, age) VALUES ('Julia', 34);
```

### Update Data
Modify existing records.
```sql
UPDATE table_name 
SET column_name = new_value 
WHERE column_name = target_value;
```

### Delete Data
Remove records from a table.
```sql
DELETE FROM table_name 
WHERE column_name = value;
```

---

## 4. Querying Data

### Basic Selects
```sql
-- Retrieve everything from a table
SELECT * FROM table_name;

-- Retrieve specific columns
SELECT column_1, column_2 FROM table_name;
```

### Filtering with WHERE
```sql
-- Exact match
SELECT * FROM table_name WHERE column_name = 'value';

-- Comparison (Greater than)
SELECT * FROM table_name WHERE column_name > number;

-- Interval check
SELECT * FROM table_name WHERE column_name BETWEEN min AND max;

-- Outside interval check
SELECT * FROM table_name WHERE column_name NOT BETWEEN min AND max;

-- Check if value is in a list
SELECT * FROM table_name WHERE column_name IN (10, 20, 30, other_values);

-- Check if value is NOT in a list
SELECT * FROM table_name WHERE column_name NOT IN (10, 20, 30);

-- Length check
SELECT * FROM table_name WHERE LENGTH(column_name) = 4;

-- Combining conditions
SELECT * FROM table_name 
WHERE col1 >= val1 AND col2 <= val2 OR col3 = 'val3';
```

### Pattern Matching (LIKE)
- `%`: Wildcard (any characters).
- `_`: Single character placeholder.

```sql
-- Starts with a symbol
SELECT * FROM table_name WHERE column_name LIKE 'symbol%';

-- Contains a symbol
SELECT * FROM table_name WHERE column_name LIKE '%symbol%';

-- Exact position (e.g., 3rd symbol is 'X')
SELECT * FROM table_name WHERE column_name LIKE '__X%';
```

---

## 5. Sorting & Pagination

### Order By
```sql
-- Sort records (Default is ASC, use DESC for descending)
SELECT * FROM table_name 
ORDER BY column_name DESC;
```

### Limit & Offset
```sql
-- Show only the first N records
SELECT * FROM table_name LIMIT n;

-- Skip M records and show the next N records
SELECT * FROM table_name LIMIT n OFFSET m;
```

---

## 6. Aggregations & Grouping

### Aggregate Functions
```sql
-- MIN, MAX, AVG, SUM
SELECT MIN(column) AS min_val FROM table_name;
SELECT MAX(column) AS max_val FROM table_name;
SELECT AVG(column) AS average FROM table_name;
SELECT SUM(column) AS total FROM table_name;

-- Count specific records
SELECT COUNT(*) AS count_alias 
FROM table_name 
WHERE column = value;
```

### Group By
```sql
-- Group by a column and count occurrences in each group
SELECT COUNT(*) AS count, column 
FROM table_name 
GROUP BY column;

-- Group by and find max value per group
SELECT MAX(col1) AS max_val, col2 
FROM table_name 
GROUP BY col2;

-- Grouping with conditions (HAVING)
SELECT COUNT(*) AS total, column 
FROM table_name 
WHERE column_name = value 
GROUP BY column 
HAVING total > threshold;
```

---

## 7. Table Relationships & Joins

### One-to-One
A user has exactly one profile.

```sql
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(20) NOT NULL,
    password VARCHAR(20) NOT NULL
);

CREATE TABLE profile (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(20) NOT NULL,
    user_id INT NOT NULL UNIQUE,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Join query
SELECT * FROM profile 
JOIN users ON profile.user_id = users.id;
```

### One-to-Many
A city can have many users.

```sql
CREATE TABLE cities (
    id INT PRIMARY KEY AUTO_INCREMENT,
    city VARCHAR(20) NOT NULL
);

CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    city_id INT NOT NULL,
    FOREIGN KEY (city_id) REFERENCES cities(id)
);

-- Basic Join
SELECT * FROM users 
JOIN cities ON cities.id = users.city_id;

-- Prioritize tables (LEFT/RIGHT JOIN)
SELECT * FROM users LEFT JOIN cities ON cities.id = users.city_id;
```

### Many-to-Many
Users can own many cars, and a car can be shared by many users. Use a junction table.

```sql
CREATE TABLE user_cars (
    car_id BIGINT,
    user_id INT,
    PRIMARY KEY (car_id, user_id),
    FOREIGN KEY (car_id) REFERENCES cars(id),
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Find all users for a specific car
SELECT users.* FROM users 
JOIN user_cars ON users.id = user_cars.user_id 
WHERE car_id = 40;
```

### Joining Multiple Tables
Example: Linking `client`, `application`, and `department`.

```sql
-- Join three tables with a specific city condition
SELECT client.* FROM client
JOIN application ON client.id_client = application.client_id
JOIN department ON client.department_id = department.id_department
WHERE department.city = 'Kyiv';
```
