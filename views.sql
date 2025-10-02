-- Task 7: Creating Views - Final SQL Script

-- 1) Create tables
CREATE TABLE departments (
  dept_id INTEGER PRIMARY KEY,
  dept_name TEXT
);

CREATE TABLE employees (
  emp_id INTEGER PRIMARY KEY,
  name TEXT,
  salary REAL,
  dept_id INTEGER,
  is_active INTEGER DEFAULT 1,
  hire_date DATE,
  FOREIGN KEY(dept_id) REFERENCES departments(dept_id)
);

-- 2) Insert sample data
INSERT INTO departments (dept_id, dept_name) VALUES
 (1, 'Engineering'), (2, 'HR'), (3, 'Sales');

INSERT INTO employees (emp_id, name, salary, dept_id, is_active, hire_date) VALUES
 (101, 'Asha', 60000, 1, 1, '2022-01-15'),
 (102, 'Vikram', 45000, 1, 1, '2020-07-20'),
 (103, 'Priya', 30000, 2, 1, '2021-03-10'),
 (104, 'Kumar', 25000, 3, 0, '2019-11-01');

-- 3) Create views

-- Simple view
CREATE VIEW v_employee_basic AS
SELECT emp_id, name, salary, dept_id
FROM employees;

-- Join view
CREATE VIEW v_employee_dept AS
SELECT e.emp_id, e.name, e.salary, d.dept_name
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id;

-- Aggregated view
CREATE VIEW v_avg_salary_by_dept AS
SELECT d.dept_id, d.dept_name, ROUND(AVG(e.salary),2) AS avg_salary, COUNT(e.emp_id) AS num_emps
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name;

-- Updatable view
CREATE VIEW v_active_employees AS
SELECT emp_id, name, salary, dept_id
FROM employees
WHERE is_active = 1;

-- Example WITH CHECK OPTION (MySQL only)
-- CREATE VIEW v_active_employees_check AS
-- SELECT emp_id, name, salary, dept_id, is_active
-- FROM employees
-- WHERE is_active = 1
-- WITH CHECK OPTION;

-- 4) Example usage

-- Query data
SELECT * FROM v_employee_dept;
SELECT * FROM v_avg_salary_by_dept;

-- Update via updatable view (if supported)
UPDATE v_active_employees SET salary = salary + 1000 WHERE emp_id = 102;

-- Drop views (example)
-- DROP VIEW IF EXISTS v_employee_basic, v_employee_dept, v_avg_salary_by_dept, v_active_employees;
