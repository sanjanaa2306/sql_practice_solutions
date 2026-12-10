-- SQL Practice Solutions
-- Practice script covering common SQL concepts.
-- Example schema: EMPLOYEE and DEPARTMENT

-- 1. Create sample tables
CREATE TABLE DEPARTMENT (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

CREATE TABLE EMPLOYEE (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary DECIMAL(10, 2),
    dept_id INT,
    manager_id INT,
    FOREIGN KEY (dept_id) REFERENCES DEPARTMENT(dept_id)
);

-- 2. Insert sample data
INSERT INTO DEPARTMENT (dept_id, dept_name) VALUES
(10, 'IT'),
(20, 'HR'),
(30, 'Finance');

INSERT INTO EMPLOYEE (emp_id, emp_name, salary, dept_id, manager_id) VALUES
(1, 'Ananya', 55000, 10, NULL),
(2, 'Rahul', 42000, 20, 1),
(3, 'Meera', 60000, 10, 1),
(4, 'Kiran', 48000, 30, 1),
(5, 'Divya', 39000, 20, 2);

-- 3. SELECT: display all employees
SELECT * FROM EMPLOYEE;

-- 4. WHERE: employees earning more than 45000
SELECT emp_name, salary
FROM EMPLOYEE
WHERE salary > 45000;

-- 5. ORDER BY: employees from highest to lowest salary
SELECT emp_name, salary
FROM EMPLOYEE
ORDER BY salary DESC;

-- 6. Aggregate functions: count and average salary
SELECT COUNT(*) AS employee_count,
       AVG(salary) AS average_salary
FROM EMPLOYEE;

-- 7. GROUP BY: average salary in each department
SELECT dept_id, AVG(salary) AS average_salary
FROM EMPLOYEE
GROUP BY dept_id;

-- 8. HAVING: departments with average salary above 45000
SELECT dept_id, AVG(salary) AS average_salary
FROM EMPLOYEE
GROUP BY dept_id
HAVING AVG(salary) > 45000;

-- 9. INNER JOIN: employee names with department names
SELECT e.emp_name, d.dept_name
FROM EMPLOYEE e
INNER JOIN DEPARTMENT d
    ON e.dept_id = d.dept_id;

-- 10. LEFT JOIN: show all departments and matching employees
SELECT d.dept_name, e.emp_name
FROM DEPARTMENT d
LEFT JOIN EMPLOYEE e
    ON d.dept_id = e.dept_id;

-- 11. Subquery: employees earning above the overall average
SELECT emp_name, salary
FROM EMPLOYEE
WHERE salary > (
    SELECT AVG(salary)
    FROM EMPLOYEE
);

-- 12. DISTINCT: list departments represented in the employee table
SELECT DISTINCT dept_id
FROM EMPLOYEE;

-- Note: This is a learning/practice script. Run it in a SQL environment
-- compatible with the syntax, and be prepared to explain each query.
