use subqueries_ctes;
-- ============================================================
-- Part 1: Subqueries 
-- ============================================================

-- 1. Calculate the average price of each company's products along with the company name.
--    Return company_name and average_price.
SELECT c.company_name,
       (SELECT AVG(i.price)
        FROM items i
        WHERE i.company_id = c.company_id) AS average_price
FROM company c;

-- 2. Find all companies where the average item price is greater than the overall average price of all products.
--    Return company_name and average_price.
SELECT c.company_name, AVG(i.price) AS average_price
FROM company c
JOIN items i ON c.company_id = i.company_id
GROUP BY c.company_id, c.company_name
HAVING AVG(i.price) > (SELECT AVG(price) FROM items);

-- 3. Find all items whose price is greater than the average price of all items.
--    Return item_id, item_name, price, and company_id.
SELECT item_id, item_name, price, company_id
FROM items
WHERE price > (SELECT AVG(price) FROM items);

-- 4. Find all employees who work in departments whose department budget is greater than the average department budget.
--    Return emp_id, emp_fname, emp_lname, and dept_code.
SELECT emp_id, emp_fname, emp_lname, emp_dept AS dept_code
FROM employees
WHERE emp_dept IN (
    SELECT dept_code
    FROM departments
    WHERE dept_budget > (SELECT AVG(dept_budget) FROM departments)
);

-- 5. Find departments which have more employees than the average number of employees per department.
--    Return dept_code and dept_name.
SELECT d.dept_code, d.dept_name
FROM departments d
WHERE (SELECT COUNT(*)
       FROM employees e
       WHERE e.emp_dept = d.dept_code) > (
    SELECT AVG(emp_count)
    FROM (
        SELECT COUNT(*) AS emp_count
        FROM employees
        GROUP BY emp_dept
    ) dept_counts
);

-- 6. Find all items whose price is less than the average price of items for the same company.
--    Return item_id, item_name, price, and company_id.
SELECT i.item_id, i.item_name, i.price, i.company_id
FROM items i
WHERE i.price < (
    SELECT AVG(i2.price)
    FROM items i2
    WHERE i2.company_id = i.company_id
);

-- 7. Find departments that have only one employee assigned to them.
--    Return dept_code, dept_name, and the count of employees.
SELECT d.dept_code, d.dept_name,
       (SELECT COUNT(*)
        FROM employees e
        WHERE e.emp_dept = d.dept_code) AS employee_count
FROM departments d
WHERE (SELECT COUNT(*)
       FROM employees e
       WHERE e.emp_dept = d.dept_code) = 1;

-- 8. Find companies whose average item price is equal to the minimum average price among all companies.
--    Return company_name and average_price.
SELECT c.company_name, AVG(i.price) AS average_price
FROM company c
JOIN items i ON c.company_id = i.company_id
GROUP BY c.company_id, c.company_name
HAVING AVG(i.price) = (
    SELECT MIN(avg_price)
    FROM (
        SELECT AVG(price) AS avg_price
        FROM items
        GROUP BY company_id
    ) company_avgs
);

-- 9. Find employees whose department budget is less than the average department budget.
--    Return emp_id, emp_fname, emp_lname, and dept_code.
SELECT emp_id, emp_fname, emp_lname, emp_dept AS dept_code
FROM employees
WHERE emp_dept IN (
    SELECT dept_code
    FROM departments
    WHERE dept_budget < (SELECT AVG(dept_budget) FROM departments)
);


-- ============================================================
-- Part 2: CTEs 
-- ============================================================

-- Q1. Create a CTE that calculates the average item price, then display all items whose price is greater than the average.
WITH avg_price_cte AS (
    SELECT AVG(price) AS overall_avg_price
    FROM items
)
SELECT i.item_id, i.item_name, i.price, i.company_id
FROM items i
CROSS JOIN avg_price_cte a
WHERE i.price > a.overall_avg_price;

-- Q2. Create a CTE that calculates the total number of items per company, then display company name and item count.
WITH item_count_cte AS (
    SELECT company_id, COUNT(*) AS item_count
    FROM items
    GROUP BY company_id
)
SELECT c.company_name, ic.item_count
FROM company c
JOIN item_count_cte ic ON c.company_id = ic.company_id;

-- Q3. Using a CTE, calculate the average price per company, then display companies where the average price is greater than 2000.
WITH company_avg_cte AS (
    SELECT company_id, AVG(price) AS average_price
    FROM items
    GROUP BY company_id
)
SELECT c.company_name, ca.average_price
FROM company c
JOIN company_avg_cte ca ON c.company_id = ca.company_id
WHERE ca.average_price > 2000;

-- Q4. Create a CTE that joins employees and departments to display employee full name and department name.
WITH emp_dept_cte AS (
    SELECT e.emp_fname, e.emp_lname, d.dept_name
    FROM employees e
    JOIN departments d ON e.emp_dept = d.dept_code
)
SELECT CONCAT(emp_fname, ' ', emp_lname) AS full_name, dept_name
FROM emp_dept_cte;

-- Q5. Using a CTE, find departments where the department budget is greater than the average budget.
WITH avg_budget_cte AS (
    SELECT AVG(dept_budget) AS avg_budget
    FROM departments
)
SELECT d.dept_code, d.dept_name, d.dept_budget
FROM departments d
CROSS JOIN avg_budget_cte ab
WHERE d.dept_budget > ab.avg_budget;

-- Q6. Create a CTE that calculates the number of employees per department, then display departments that have more than one employee.
WITH dept_emp_count_cte AS (
    SELECT emp_dept AS dept_code, COUNT(*) AS employee_count
    FROM employees
    GROUP BY emp_dept
)
SELECT d.dept_code, d.dept_name, ec.employee_count
FROM departments d
JOIN dept_emp_count_cte ec ON d.dept_code = ec.dept_code
WHERE ec.employee_count > 1;

-- Q7. Create a CTE that calculates the average item price across all companies, then display companies whose average item price is below the overall average.
WITH overall_avg_cte AS (
    SELECT AVG(price) AS overall_avg_price
    FROM items
),
company_avg_cte AS (
    SELECT company_id, AVG(price) AS average_price
    FROM items
    GROUP BY company_id
)
SELECT c.company_name, ca.average_price
FROM company c
JOIN company_avg_cte ca ON c.company_id = ca.company_id
CROSS JOIN overall_avg_cte oa
WHERE ca.average_price < oa.overall_avg_price;
