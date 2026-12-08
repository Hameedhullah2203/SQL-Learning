-- Find IT or Sales candidates who earn strictly more than $70,000.

SELECT candidate_id,team_code,salary FROM cohort_candidates
WHERE salary > 70000 AND team_code IN ('SALES','IT')
ORDER BY candidate_id

-- Find candidates earning from $60,000 through $75,000.

SELECT candidate_id, team_code,salary FROM cohort_candidates
WHERE salary >= 60000 AND salary <=75000
ORDER BY salary

