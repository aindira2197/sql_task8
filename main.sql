CREATE TABLE employees (
  id INT PRIMARY KEY,
  name VARCHAR(255),
  department VARCHAR(255),
  salary DECIMAL(10, 2)
);

CREATE TABLE managers (
  id INT PRIMARY KEY,
  name VARCHAR(255),
  department VARCHAR(255),
  salary DECIMAL(10, 2)
);

INSERT INTO employees (id, name, department, salary)
VALUES
  (1, 'John Doe', 'Sales', 50000.00),
  (2, 'Jane Doe', 'Marketing', 60000.00),
  (3, 'Bob Smith', 'IT', 70000.00),
  (4, 'Alice Johnson', 'HR', 40000.00),
  (5, 'Mike Brown', 'Finance', 80000.00);

INSERT INTO managers (id, name, department, salary)
VALUES
  (1, 'John Doe', 'Sales', 55000.00),
  (2, 'Jane Doe', 'Marketing', 65000.00),
  (3, 'Bob Smith', 'IT', 75000.00),
  (4, 'Emma Davis', 'HR', 45000.00),
  (5, 'Michael Lee', 'Finance', 85000.00);

SELECT name, department, salary FROM employees
UNION
SELECT name, department, salary FROM managers;

SELECT name, department, salary FROM employees
UNION ALL
SELECT name, department, salary FROM managers;

SELECT name, department, salary FROM employees
WHERE salary > 60000
UNION
SELECT name, department, salary FROM managers
WHERE salary > 60000;

SELECT name, department, salary FROM employees
WHERE salary > 60000
UNION ALL
SELECT name, department, salary FROM managers
WHERE salary > 60000;

SELECT name, department, salary FROM employees
WHERE department = 'Sales' OR department = 'Marketing'
UNION
SELECT name, department, salary FROM managers
WHERE department = 'Sales' OR department = 'Marketing';

SELECT name, department, salary FROM employees
WHERE department = 'Sales' OR department = 'Marketing'
UNION ALL
SELECT name, department, salary FROM managers
WHERE department = 'Sales' OR department = 'Marketing';