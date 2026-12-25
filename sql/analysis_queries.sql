-- CareerPulse (synthetic)
SELECT COUNT(*) jobs, AVG(salary_usd) avg_salary FROM jobs;
SELECT role, COUNT(*) jobs, AVG(salary_usd) avg_salary, AVG(applicants) avg_applicants FROM jobs GROUP BY role ORDER BY jobs DESC;
SELECT country, COUNT(*) jobs, AVG(salary_usd) avg_salary FROM jobs GROUP BY country ORDER BY avg_salary DESC;
SELECT level, COUNT(*) jobs, AVG(salary_usd) avg_salary FROM jobs GROUP BY level;
SELECT remote, COUNT(*) jobs FROM jobs GROUP BY remote;
SELECT role, COUNT(*) junior_jobs FROM jobs WHERE level='Junior' GROUP BY role ORDER BY junior_jobs DESC;
