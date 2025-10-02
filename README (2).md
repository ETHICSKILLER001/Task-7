# Task 7: Creating Views

This project demonstrates creating, using, and managing **SQL Views** with sample data.

## Files
- `views.sql` → SQL script containing:
  - Table creation (`departments`, `employees`)
  - Sample data inserts
  - Multiple views (simple, join, aggregate, updatable, with check option example)
  - Example queries, updates, and drop commands

## Instructions

### SQLite (DB Browser for SQLite)
1. Open `views.sql` in DB Browser and execute all queries.
2. Run the sample SELECT/UPDATE statements to test views.
3. Note: `WITH CHECK OPTION` is **not supported** in SQLite.

### MySQL (Workbench)
1. Create a new schema and open `views.sql` in MySQL Workbench.
2. Execute queries step by step.
3. MySQL supports `WITH CHECK OPTION` — uncomment that part if you want to test it.

## Views Created
- `v_employee_basic` → Simplified employee info (hides sensitive columns).
- `v_employee_dept` → Employee + Department join view.
- `v_avg_salary_by_dept` → Aggregated view (average salary per department).
- `v_active_employees` → Updatable view for only active employees.
- `v_active_employees_check` → Example with `WITH CHECK OPTION` (MySQL only).

## How to Drop Views
```sql
DROP VIEW IF EXISTS v_employee_basic, v_employee_dept, v_avg_salary_by_dept, v_active_employees;
```

## Notes
- Views simplify queries, improve security, and can provide abstraction layers.
- Complex/aggregated views are read-only in most databases.
- Materialized/Indexed views are DBMS-specific (e.g., supported in SQL Server, Oracle).
