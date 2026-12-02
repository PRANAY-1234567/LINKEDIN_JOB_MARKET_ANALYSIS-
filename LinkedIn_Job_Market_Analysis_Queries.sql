CREATE DATABASE job_market_analysis;

USE job_market_analysis;

UPDATE salaries SET max_salary = NULL WHERE max_salary = 0;

UPDATE salaries SET min_salary = NULL WHERE min_salary = 0;

UPDATE salaries SET med_salary = NULL WHERE med_salary = 0;

SET SQL_SAFE_UPDATES = 0;

SELECT COUNT(*) FROM salaries WHERE max_salary IS NULL;

SELECT COUNT(*) FROM salaries WHERE max_salary IS NULL;
SELECT COUNT(*) FROM salaries WHERE min_salary IS NULL;
SELECT COUNT(*) FROM salaries WHERE med_salary IS NULL;

UPDATE companies SET company_size = NULL WHERE company_size = 0;

SELECT COUNT(*) FROM job_postings WHERE job_id NOT IN (SELECT job_id FROM job_skills);

SELECT COUNT(*) 
FROM job_postings jp 
LEFT JOIN companies c ON jp.company_id = c.company_id 
WHERE c.company_id IS NULL;

SELECT COUNT(*) FROM job_postings WHERE LOWER(title) LIKE '%data analyst%';

CREATE VIEW data_analyst_postings AS 
SELECT * FROM job_postings WHERE LOWER(title) LIKE '%data analyst%';

SELECT * FROM data_analyst_postings;

# Q1: What are the most in-demand skills for Data Analyst roles?
SELECT 
    s.skill_name,
    COUNT(*) AS skill_count
FROM data_analyst_postings dap
JOIN job_skills js ON dap.job_id = js.job_id
JOIN skills s ON js.skill_abr = s.skill_abr
GROUP BY s.skill_name
ORDER BY skill_count DESC
LIMIT 15;

SELECT COUNT(*) FROM data_analyst_postings;

SELECT COUNT(*) 
FROM data_analyst_postings dap
JOIN job_skills js ON dap.job_id = js.job_id;

SELECT COUNT(*) FROM skills;
SELECT DISTINCT skill_abr FROM job_skills LIMIT 5;
SELECT DISTINCT skill_abr FROM skills LIMIT 5;

SELECT DISTINCT skill_abr FROM job_skills LIMIT 10;

SELECT DISTINCT skill_abr FROM skills;

SELECT skill_abr, LENGTH(skill_abr) FROM job_skills LIMIT 5;
SELECT skill_abr, LENGTH(skill_abr) FROM skills LIMIT 5;


TRUNCATE TABLE job_skills;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/job_skills.csv'
IGNORE INTO TABLE job_skills
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(job_id, skill_abr);

SELECT skill_abr, LENGTH(skill_abr) FROM job_skills LIMIT 5;

#Q1: What are the most in-demand skills for Data Analyst roles?
SELECT 
    s.skill_name,
    COUNT(*) AS skill_count
FROM data_analyst_postings dap
JOIN job_skills js ON dap.job_id = js.job_id
JOIN skills s ON js.skill_abr = s.skill_abr
GROUP BY s.skill_name
ORDER BY skill_count DESC
LIMIT 15;

#Q2: What is the average and median salary for Data Analyst roles?

SELECT 
    ROUND(AVG(sal.max_salary), 0) AS avg_max_salary,
    ROUND(AVG(sal.min_salary), 0) AS avg_min_salary,
    ROUND(AVG(sal.med_salary), 0) AS avg_med_salary
FROM data_analyst_postings dap
JOIN salaries sal ON dap.job_id = sal.job_id
WHERE sal.pay_period = 'YEARLY';

#Q3: Which companies post the most Data Analyst jobs?
SELECT 
    c.name AS company_name,
    COUNT(*) AS job_count
FROM data_analyst_postings dap
JOIN companies c ON dap.company_id = c.company_id
GROUP BY c.name
ORDER BY job_count DESC
LIMIT 10;

#Q4: Which locations have the highest demand for Data Analysts?

SELECT 
    location,
    COUNT(*) AS job_count
FROM data_analyst_postings
GROUP BY location
ORDER BY job_count DESC
LIMIT 10;

#Q5: What proportion of Data Analyst roles are remote vs onsite?

SELECT 
    CASE 
        WHEN remote_allowed = 1 THEN 'Remote'
        ELSE 'Onsite/Not specified'
    END AS work_mode,
    COUNT(*) AS job_count
FROM data_analyst_postings
GROUP BY work_mode;

#Q6: Which work type (Full-time, Contract, etc.) is most common?

SELECT 
    formatted_work_type,
    COUNT(*) AS job_count
FROM data_analyst_postings
GROUP BY formatted_work_type
ORDER BY job_count DESC;

#Q7: What experience level is most requested?

SELECT 
    formatted_experience_level,
    COUNT(*) AS job_count
FROM data_analyst_postings
GROUP BY formatted_experience_level
ORDER BY job_count DESC;

#Q8: Which industries hire the most Data Analysts?

SELECT 
    i.industry_name,
    COUNT(DISTINCT dap.job_id) AS job_count
FROM data_analyst_postings dap
JOIN job_industries ji ON dap.job_id = ji.job_id
JOIN industries i ON ji.industry_id = i.industry_id
GROUP BY i.industry_name
ORDER BY job_count DESC
LIMIT 10;

#Q9: Is there a correlation between company size and salary offered?

SELECT 
    c.company_size,
    ROUND(AVG(sal.med_salary), 0) AS avg_median_salary,
    COUNT(*) AS job_count
FROM data_analyst_postings dap
JOIN companies c ON dap.company_id = c.company_id
JOIN salaries sal ON dap.job_id = sal.job_id
WHERE c.company_size IS NOT NULL 
  AND sal.med_salary IS NOT NULL
  AND sal.pay_period = 'YEARLY'
GROUP BY c.company_size
ORDER BY c.company_size;

# Q10: Which skills are associated with the highest-paying postings?

SELECT 
    s.skill_name,
    ROUND(AVG(sal.med_salary), 0) AS avg_median_salary,
    COUNT(*) AS job_count
FROM data_analyst_postings dap
JOIN job_skills js ON dap.job_id = js.job_id
JOIN skills s ON js.skill_abr = s.skill_abr
JOIN salaries sal ON dap.job_id = sal.job_id
WHERE sal.med_salary IS NOT NULL
  AND sal.pay_period = 'YEARLY'
GROUP BY s.skill_name
HAVING job_count >= 2
ORDER BY avg_median_salary DESC
LIMIT 10;

