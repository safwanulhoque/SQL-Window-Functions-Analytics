1. Salary Ranking Using ROW_NUMBER

SELECT
    first_name,
    email,
    department,
    salary,
    ROW_NUMBER() OVER (
        PARTITION BY department
        ORDER BY salary DESC
    ) AS salary_rank
FROM employees;

2. Salary Ranking Using RANK

SELECT
    first_name,
    email,
    department,
    salary,
    RANK() OVER (
        PARTITION BY department
        ORDER BY salary DESC
    ) AS salary_rank
FROM employees;

3. Department Employee Count

SELECT
    department,
    COUNT(*) AS department_count
FROM employees
GROUP BY department
ORDER BY department_count DESC;

4. Fifth Highest Salary in Each Department

SELECT *
FROM (
    SELECT
        first_name,
        email,
        department,
        salary,
        RANK() OVER (
            PARTITION BY department
            ORDER BY salary DESC
        ) AS salary_rank
    FROM employees
) ranked_employees
WHERE salary_rank = 5;

5. Employee Salary Groups Using NTILE

SELECT
    first_name,
    department,
    salary,
    NTILE(5) OVER (ORDER BY salary DESC) AS salary_group
FROM employees;

6. Running Salary Total

SELECT
    first_name,
    department,
    hire_date,
    salary,
    SUM(salary) OVER (
        ORDER BY hire_date
    ) AS running_salary_total
FROM employees;

7. Region and Department Analysis

SELECT
    first_name,
    department,
    region_id,
    COUNT(*) OVER (
        PARTITION BY department
    ) AS department_count,
    COUNT(*) OVER (
        PARTITION BY region_id
    ) AS region_count
FROM employees;

8. Department Analysis for Region 2

SELECT
    first_name,
    department,
    COUNT(*) OVER (
        PARTITION BY department
    ) AS department_count
FROM employees
WHERE region_id = 2;

9. Salary Running Total with Window Frames

SELECT
    first_name,
    hire_date,
    salary,
    SUM(salary) OVER (
        ORDER BY hire_date
        RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM employees;

10. Salary Total Using Current and Previous Rows

SELECT
    first_name,
    hire_date,
    salary,
    SUM(salary) OVER (
        ORDER BY hire_date
        ROWS BETWEEN 1 PRECEDING AND CURRENT ROW
    ) AS rolling_total
FROM employees;

11. Running Salary Average

SELECT
    first_name,
    hire_date,
    salary,
    AVG(salary) OVER (
        ORDER BY hire_date
        ROWS BETWEEN 1 PRECEDING AND CURRENT ROW
    ) AS running_average
FROM employees;