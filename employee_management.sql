DROP DATABASE IF EXISTS company_db;
CREATE DATABASE company_db;
USE company_db;

--CREATE TABLES
CREATE TABLE departments (
    dept_id   INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL,
    location  VARCHAR(50)
);

CREATE TABLE employees (
    emp_id     INT PRIMARY KEY,
    emp_name   VARCHAR(50) NOT NULL,
    dept_id    INT,
    manager_id INT,
    salary     DECIMAL(10,2),
    hire_date  DATE,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

--INSERT DATA
INSERT INTO departments VALUES
(10, 'HR',        'Delhi'),
(20, 'IT',        'Bengaluru'),
(30, 'Finance',   'Mumbai'),
(40, 'Marketing', 'Pune');          -- has no employees

INSERT INTO employees VALUES
(101, 'Aarav Sharma', 20,   NULL, 95000, '2020-03-15'),
(102, 'Priya Verma',  20,   101,  72000, '2021-07-01'),
(103, 'Rohan Gupta',  10,   101,  55000, '2022-01-10'),
(104, 'Sneha Iyer',   30,   101,  68000, '2019-11-23'),
(105, 'Karan Mehta',  30,   104,  61000, '2023-05-18'),
(106, 'Neha Singh',   10,   103,  48000, '2024-02-05'),
(107, 'Vikram Rao',   NULL, 101,  40000, '2025-06-30');  -- no department

--SELECT and filtering
SELECT * FROM employees;
SELECT emp_name, salary FROM employees WHERE salary > 60000;
SELECT emp_name FROM employees WHERE emp_name LIKE 'S%';
SELECT emp_name, salary FROM employees WHERE salary BETWEEN 50000 AND 70000;
SELECT emp_name, dept_id FROM employees WHERE dept_id IN (10, 20);

--UPDATE
UPDATE employees SET salary = salary * 1.10 WHERE dept_id = 20;

--ORDER BY
SELECT emp_name, salary FROM employees ORDER BY salary DESC;
SELECT emp_name, dept_id, hire_date FROM employees ORDER BY dept_id, hire_date;

--GROUP BY and HAVING
SELECT dept_id,
       COUNT(*)    AS total_employees,
       SUM(salary) AS total_salary,
       AVG(salary) AS average_salary,
       MIN(salary) AS lowest_salary,
       MAX(salary) AS highest_salary
FROM employees
GROUP BY dept_id;

SELECT dept_id, AVG(salary) AS average_salary
FROM employees
GROUP BY dept_id
HAVING AVG(salary) > 60000;

--STRING, NUMBER and DATE functions
SELECT UPPER(emp_name)         AS upper_name,
       LOWER(emp_name)         AS lower_name,
       LENGTH(emp_name)        AS name_length,
       SUBSTRING(emp_name,1,3) AS short_name,
       CONCAT(emp_id, ' - ', emp_name) AS id_and_name
FROM employees;

SELECT emp_name,
       ROUND(salary / 12, 2) AS monthly_salary,
       YEAR(hire_date)       AS joining_year,
       DATEDIFF(CURDATE(), hire_date) AS days_in_company
FROM employees;

SELECT emp_name,
       COALESCE(dept_id, 0) AS dept_id,
       CASE
           WHEN salary >= 80000 THEN 'High'
           WHEN salary >= 55000 THEN 'Medium'
           ELSE 'Low'
       END AS salary_band
FROM employees;

--JOINS
-- INNER JOIN: only matching rows
SELECT e.emp_id, e.emp_name, d.dept_name
FROM employees e
INNER JOIN departments d ON e.dept_id = d.dept_id;

-- LEFT JOIN: all employees, with department if any
SELECT e.emp_name, d.dept_name
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.dept_id;

-- RIGHT JOIN: all departments, with employees if any
SELECT e.emp_name, d.dept_name
FROM employees e
RIGHT JOIN departments d ON e.dept_id = d.dept_id;

-- FULL OUTER JOIN: MySQL has no keyword for it, so combine LEFT and RIGHT
SELECT e.emp_name, d.dept_name
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.dept_id
UNION
SELECT e.emp_name, d.dept_name
FROM employees e
RIGHT JOIN departments d ON e.dept_id = d.dept_id;

-- CROSS JOIN: every employee paired with every department
SELECT e.emp_name, d.dept_name
FROM employees e
CROSS JOIN departments d;

-- SELF JOIN: each employee with their manager
SELECT e.emp_name AS employee, m.emp_name AS manager
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.emp_id;

--SUBQUERY: employees earning above the average
SELECT emp_name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

--DELETE, TRUNCATE and DROP (on a copy, so the main data stays safe)
CREATE TABLE employees_backup AS SELECT * FROM employees;

--DELETE: removes selected rows; the table remains
DELETE FROM employees_backup WHERE emp_id = 107;
SELECT * FROM employees_backup;

-- TRUNCATE: removes all rows; the table structure remains
TRUNCATE TABLE employees_backup;
SELECT COUNT(*) AS rows_after_truncate FROM employees_backup;

-- DROP: removes the table itself (data and structure)
DROP TABLE employees_backup;
SHOW TABLES;
