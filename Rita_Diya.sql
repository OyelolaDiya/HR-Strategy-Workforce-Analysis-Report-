/* CAPSTONE PROJECT - HR & STRATEGY WORKFORCE ANALYSIS
   Database: MySQL Workbench
   Schema: capstone


/* QUESTION 1: WORKFORCE DISTRIBUTION
   How many employees are in each department, and which
   department has the highest headcount?
   Concepts: SELECT, COUNT, GROUP BY, ORDER BY */

SELECT
    d.department_id,
    d.department_name,
    COUNT(e.employee_id) AS employee_count
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY employee_count DESC;


/* Department with the highest headcount */

SELECT
    d.department_id,
    d.department_name,
    COUNT(e.employee_id) AS employee_count
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY employee_count DESC
LIMIT 1;


/* QUESTION 2: SALARY COMPARISON
   Average salary per department.
   Identify highest and lowest average salaries.
   Concepts: AVG, GROUP BY, ORDER BY, LIMIT */

SELECT
    d.department_id,
    d.department_name,
    ROUND(AVG(e.salary), 2) AS avg_salary
FROM departments d
JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY avg_salary DESC;


/* Department with highest average salary */

SELECT
    d.department_id,
    d.department_name,
    ROUND(AVG(e.salary), 2) AS avg_salary
FROM departments d
JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY avg_salary DESC
LIMIT 1;


/* Department with lowest average salary */

SELECT
    d.department_id,
    d.department_name,
    ROUND(AVG(e.salary), 2) AS avg_salary
FROM departments d
JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY avg_salary ASC
LIMIT 1;


/* QUESTION 3: SALARY BANDS FOR EMPLOYEES
   Low (<5000)
   Medium (5000 - 10000)
   High (>10000)
   Concepts: CASE, COUNT, GROUP BY */

SELECT
    CASE
        WHEN salary < 5000 THEN 'Low'
        WHEN salary BETWEEN 5000 AND 10000 THEN 'Medium'
        ELSE 'High'
    END AS salary_band,
    COUNT(*) AS employee_count
FROM employees
GROUP BY salary_band
ORDER BY employee_count DESC;


/* QUESTION 4: COUNTRY-LEVEL ANALYSIS
   List countries and number of departments located there.
   Concepts: JOIN, GROUP BY, COUNT */

SELECT
    c.country_name,
    COUNT(d.department_id) AS department_count
FROM countries c
LEFT JOIN departments d
    ON c.country_id = d.location_id
GROUP BY c.country_id, c.country_name
ORDER BY department_count DESC;


/* QUESTION 5: HIGH EARNERS
   Employees earning above company average salary.
   Concepts: Subquery, AVG, WHERE */

SELECT
    employee_id,
    emp_name,
    salary,
    department_id
FROM employees
WHERE salary >
(
    SELECT AVG(salary)
    FROM employees
)
ORDER BY salary DESC;


/* QUESTION 6: JOB ROLE ANALYSIS
   Average salary by job title.
   Identify job titles with average salary > 12000.
   Concepts: CTE, AVG, HAVING */

WITH JobSalaryAnalysis AS
(
  SELECT
        j.job_title,
        ROUND(AVG(e.salary), 2) AS avg_salary
    FROM jobs j
    JOIN employees e
        ON j.job_id = e.job_id
    GROUP BY j.job_title
)

SELECT
    job_title,
    avg_salary
FROM JobSalaryAnalysis
WHERE avg_salary > 12000
ORDER BY avg_salary DESC;


/* QUESTION 7: SALARY GROWTH TREND
   Total salary cost per country.
   Concepts: JOIN, SUM, GROUP BY, ORDER BY */

SELECT
    c.country_name,
    SUM(e.salary) AS total_salary_cost
FROM countries c
JOIN employees e
    ON c.country_id = e.country_id
GROUP BY c.country_id, c.country_name
ORDER BY total_salary_cost DESC;


/* QUESTION 8: WORKFORCE GAPS
   Job roles with no employees assigned.
   Concepts: JOIN, WHERE, IS NULL */

SELECT
    j.job_id,
    j.job_title
FROM jobs j
LEFT JOIN employees e
    ON j.job_id = e.job_id
WHERE e.employee_id IS NULL
ORDER BY j.job_title;

