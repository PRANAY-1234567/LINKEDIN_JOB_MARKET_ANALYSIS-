# Business Questions — Data Analyst Job Market Analysis

This document lists the core business questions this project answers, the SQL used to answer each one, and a short takeaway. All queries run against the `data_analyst_postings` view (408 LinkedIn postings with "Data Analyst" in the title), joined against the supporting lookup and detail tables.

---

## Q1. What are the most in-demand skill categories for Data Analyst roles?

```sql
SELECT s.skill_name, COUNT(*) AS skill_count
FROM data_analyst_postings dap
JOIN job_skills js ON dap.job_id = js.job_id
JOIN skills s ON js.skill_abr = s.skill_abr
GROUP BY s.skill_name
ORDER BY skill_count DESC
LIMIT 15;
```

| Skill Category | Postings |
|---|---|
| Information Technology | 287 |
| Analyst | 138 |
| Research | 58 |
| Engineering | 46 |
| Other | 20 |
| Finance | 12 |
| Marketing | 10 |
| Quality Assurance | 10 |
| Administrative | 6 |
| Business Development | 5 |

**Takeaway:** Information Technology and Analyst-tagged skills dominate, together covering roughly 60% of tagged postings. The dataset's skill field is a broad functional category (not a specific-tool tag like "SQL" or "Excel"), which is a known limitation — see the Data Dictionary and Project Report for detail.

---

## Q2. What is the average salary for Data Analyst roles?

```sql
SELECT ROUND(AVG(sal.max_salary),0) AS avg_max_salary,
       ROUND(AVG(sal.min_salary),0) AS avg_min_salary,
       ROUND(AVG(sal.med_salary),0) AS avg_med_salary
FROM data_analyst_postings dap
JOIN salaries sal ON dap.job_id = sal.job_id
WHERE sal.pay_period = 'YEARLY';
```

| Metric | Value |
|---|---|
| Average Max Salary | $121,941 |
| Average Min Salary | $85,959 |
| Average Median Salary | $113,093 |

**Takeaway:** Figures are restricted to `pay_period = 'YEARLY'` — mixing hourly and yearly rates without this filter produces nonsensical averages (an early pass returned a $52 "average salary" before this was caught and fixed).

---

## Q3. Which companies post the most Data Analyst jobs?

```sql
SELECT c.name AS company_name, COUNT(*) AS job_count
FROM data_analyst_postings dap
JOIN companies c ON dap.company_id = c.company_id
GROUP BY c.name
ORDER BY job_count DESC
LIMIT 10;
```

| Company | Postings |
|---|---|
| DataAnnotation | 37 |
| ATC | 18 |
| TELUS International | 11 |
| TELUS International AI Data Solutions | 10 |
| Coders Data | 7 |
| Insight Global | 5 |
| Talentify.io | 5 |
| ClearanceJobs | 4 |
| Experis | 3 |
| Lightcast | 3 |

**Takeaway:** Hiring is concentrated among a small number of high-volume posters, several of which are staffing/data-labeling firms rather than direct end employers.

---

## Q4. Which locations have the highest demand?

```sql
SELECT location, COUNT(*) AS job_count
FROM data_analyst_postings
GROUP BY location
ORDER BY job_count DESC
LIMIT 10;
```

| Location | Postings |
|---|---|
| United States (remote/unspecified) | 57 |
| New York, NY | 12 |
| Richmond, VA | 8 |
| New York City Metropolitan Area | 7 |
| Plano, TX | 7 |
| Atlanta, GA | 6 |
| San Francisco, CA | 6 |
| Washington, DC | 6 |
| Charlotte, NC | 5 |
| Austin, TX | 5 |

---

## Q5. What proportion of roles are remote vs. onsite?

```sql
SELECT CASE WHEN remote_allowed = 1 THEN 'Remote' ELSE 'Onsite/Not specified' END AS work_mode,
       COUNT(*) AS job_count
FROM data_analyst_postings
GROUP BY work_mode;
```

| Work Mode | Postings | % |
|---|---|---|
| Onsite / Not specified | 259 | 63.5% |
| Remote | 149 | 36.5% |

---

## Q6. Which work type is most common?

```sql
SELECT formatted_work_type, COUNT(*) AS job_count
FROM data_analyst_postings
GROUP BY formatted_work_type
ORDER BY job_count DESC;
```

| Work Type | Postings |
|---|---|
| Full-time | 221 |
| Contract | 165 |
| Part-time | 17 |
| Temporary | 4 |
| Internship | 1 |

---

## Q7. What experience level is most requested?

```sql
SELECT formatted_experience_level, COUNT(*) AS job_count
FROM data_analyst_postings
GROUP BY formatted_experience_level
ORDER BY job_count DESC;
```

| Experience Level | Postings |
|---|---|
| Mid-Senior level | 134 |
| Not specified | 117 |
| Entry level | 116 |
| Associate | 39 |
| Internship | 2 |

**Takeaway:** Entry-level and Mid-Senior roles are nearly tied, meaning the market isn't overwhelmingly senior-skewed — a fair number of postings are accessible to early-career candidates.

---

## Q8. Which industries hire the most Data Analysts?

```sql
SELECT i.industry_name, COUNT(DISTINCT dap.job_id) AS job_count
FROM data_analyst_postings dap
JOIN job_industries ji ON dap.job_id = ji.job_id
JOIN industries i ON ji.industry_id = i.industry_id
GROUP BY i.industry_name
ORDER BY job_count DESC
LIMIT 10;
```

| Industry | Postings |
|---|---|
| IT Services and IT Consulting | 115 |
| Software Development | 69 |
| Computer and Network Security | 39 |
| Engineering Services | 38 |
| Financial Services | 38 |
| Hospitals and Health Care | 23 |
| Staffing and Recruiting | 18 |
| Information Services | 17 |
| Banking | 15 |
| Insurance | 15 |

---

## Q9. Is there a relationship between company size and salary?

```sql
SELECT c.company_size, ROUND(AVG(sal.med_salary),0) AS avg_median_salary, COUNT(*) AS job_count
FROM data_analyst_postings dap
JOIN companies c ON dap.company_id = c.company_id
JOIN salaries sal ON dap.job_id = sal.job_id
WHERE c.company_size IS NOT NULL AND sal.med_salary IS NOT NULL AND sal.pay_period = 'YEARLY'
GROUP BY c.company_size
ORDER BY c.company_size;
```

| Company Size Code | Avg Median Salary | Postings |
|---|---|---|
| 1 | $109,450 | 4 |
| 4 | $130,000 | 1 |
| 7 | $168,850 | 1 |

**Takeaway:** Sample sizes here are too small (1–4 postings per group) to draw a reliable conclusion about company size vs. salary. This is presented with that caveat rather than as a confirmed trend.

---

## Q10. Which skill categories are associated with the highest-paying postings?

```sql
SELECT s.skill_name, ROUND(AVG(sal.med_salary),0) AS avg_median_salary, COUNT(*) AS job_count
FROM data_analyst_postings dap
JOIN job_skills js ON dap.job_id = js.job_id
JOIN skills s ON js.skill_abr = s.skill_abr
JOIN salaries sal ON dap.job_id = sal.job_id
WHERE sal.med_salary IS NOT NULL AND sal.pay_period = 'YEARLY'
GROUP BY s.skill_name
HAVING job_count >= 2
ORDER BY avg_median_salary DESC
LIMIT 10;
```

| Skill Category | Avg Median Salary | Postings |
|---|---|---|
| Information Technology | $111,925 | 2 |
| Analyst | $109,450 | 4 |

**Takeaway:** Only two categories cleared the minimum sample threshold after filtering to yearly-pay postings, reflecting how few postings have both a skill tag and a yearly salary figure populated.

---

*All figures generated against the `job_market_analysis` MySQL database, built from the Kaggle LinkedIn Job Postings (2023–2024) dataset. See `Project_Report.pdf` for full methodology and `Data_Dictionary.xlsx` for table/column definitions.*
