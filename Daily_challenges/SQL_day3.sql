-- Build the employee compensation projection required by the downstream export.


SELECT employee_id AS staff_id, first_name, last_name, 'Employee' AS record_type, 
(salary*.10) AS projected_bonus, 
(salary + (salary*.10)) AS projected_total_compensation 
FROM employees


-- Find the employee whose first name is exactly John.

SELECT first_name, last_name, salary, department_id
FROM employees
WHERE first_name LIKE '%John'


-- Find the approved audit slice for candidates 102 through 109: compensation above $60,000 and capped at $75,000.

SELECT candidate_id, team_code, salary FROM cohort_candidates
WHERE candidate_id BETWEEN 102 AND 107
AND salary > 60000 AND salary <= 75000


-- Find employees assigned to either IT_PROG or HR_REP.

SELECT first_name, last_name, job_id FROM employees
WHERE job_id IN ('IT_PROG','HR_REP')

-- Find employees whose first name begins with J.

SELECT first_name, last_name FROM employees
WHERE first_name LIKE 'J%'