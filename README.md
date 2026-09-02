Data Analyst Job Market Analysis — SQL & Power BI

Analyzing the Data Analyst job market using a real-world LinkedIn job postings dataset — from raw CSV files, through a cleaned relational database in MySQL, to an interactive Power BI dashboard.

📌 Overview

This project analyzes ~124,000 LinkedIn job postings to answer real business questions about the Data Analyst job market: what skills are in demand, what salaries look like, which companies and industries hire the most, and how roles break down by location, experience level, and work type.

The dataset arrived messy, the way real data usually does — encoding errors, mismatched delimiters, hidden characters, and mixed units all had to be diagnosed and fixed before the analysis could be trusted. That process is documented below and in full in Project_Report.pdf.

🛠 Tools Used
MySQL / MySQL Workbench — database design, data loading, cleaning, and analysis
SQL — joins, aggregations, views, LOAD DATA INFILE
Power BI Desktop — interactive dashboard and data visualization
📂 Repository Contents
File	Description
Project_Report.pdf	Full write-up: methodology, data cleaning log, findings, limitations
Data_Dictionary.xlsx	Every table and column, with data types and known data-quality notes
Business_Questions.md	10 business questions, their SQL, and results
sql/	SQL scripts used to load, clean, and query the data
dashboard_screenshot.png	Preview of the Power BI dashboard
Data_Analyst.pbix	(not included in repo — see below)

Note on the Power BI file: the .pbix file exceeds GitHub's 100MB file size limit, so it isn't stored in this repo. Download it here (replace with your Google Drive/OneDrive link).

🗃 Data Source

LinkedIn Job Postings (2023–2024) — Kaggle, by arshkon.

The dataset was provided as 11 related CSV files across companies/, jobs/, and mappings/ folders. Seven were used for this project:

Table	Rows	Purpose
job_postings	123,849	Core fact table — one row per job posting
companies	24,473	Company name, size, location
salaries	40,785	Normalized salary detail per job
job_skills	213,768	Job-to-skill bridge table
skills	35	Skill code → skill name lookup
job_industries	164,808	Job-to-industry bridge table
industries	422	Industry code → industry name lookup

A SQL view, data_analyst_postings, filters this down to the 408 postings with "Data Analyst" in the title — the actual scope of this analysis.

🧹 Data Cleaning Highlights

Real datasets don't import cleanly. A few of the issues found and fixed:

Import wizard failures — long text fields and non-UTF-8 characters broke MySQL's automatic CSV import; resolved using LOAD DATA INFILE with explicit delimiter, quoting, and character set settings.
Blank values loading as 0 instead of NULL — blank salary and company-size fields silently became 0 on import, which would have skewed every average. Corrected with targeted UPDATE statements.
A hidden character breaking every join — job_skills.skill_abr values all carried an invisible trailing character from Windows-style line endings, making every join to the skills lookup table return zero rows despite values looking identical. Diagnosed with LENGTH() and fixed by reloading with the correct line terminator.
An unquoted comma corrupting an entire file — one industry name, "Technology, Information and Internet," contains an internal comma that shifted every following row's columns on import, leaving only 5 of 422 industries loaded. Fixed by reloading with proper quote handling.
Mixed pay periods skewing salary averages — averaging salary columns without separating hourly from yearly pay produced nonsense figures (a "$52" average salary). Fixed by filtering every salary query to pay_period = 'YEARLY'.

Full detail on each issue is in Project_Report.pdf.

❓ Business Questions Answered
What are the most in-demand skill categories for Data Analyst roles?
What is the average salary for Data Analyst roles?
Which companies post the most Data Analyst jobs?
Which locations have the highest demand?
What proportion of roles are remote vs. onsite?
Which work type (full-time, contract, etc.) is most common?
What experience level is most requested?
Which industries hire the most Data Analysts?
Is there a relationship between company size and salary?
Which skill categories are associated with the highest-paying postings?

Full SQL and results for each: Business_Questions.md

📊 Key Findings
Average median salary: $113,093/year (yearly-pay postings only)
Top skill category: Information Technology (287 postings), followed by Analyst (138)
Top industry: IT Services and IT Consulting (115 postings)
Work mode: 63.5% onsite/not specified, 36.5% remote
Experience level: Mid-Senior (134) and Entry-level (116) postings appear in nearly equal numbers
📈 Dashboard

An interactive Power BI dashboard visualizes these findings, including:

Top skill categories (bar chart)
Average salary (card visuals)
Top hiring industries (column chart)
Posting locations (map)
Slicers for experience level and work type

Show Image

⚠️ Limitations
Skill data is categorical (e.g., "Information Technology," "Analyst") rather than specific tools like SQL, Excel, or Python.
Only ~33% of postings have an associated salary record, and fewer specify a yearly pay period — salary-based cuts rely on comparatively small samples.
The company-size-vs-salary comparison is based on very small group sizes (1–4 postings) and should be read as illustrative, not statistically conclusive.
Location is unstandardized free text, limiting precise geographic aggregation.
🚀 How to Reproduce
Download the dataset from Kaggle
Run the scripts in sql/ in order to create the database, load the tables, and clean the data
Run the queries in Business_Questions.md (or the sql/analysis_queries.sql file) to reproduce the findings
Open the .pbix file (linked above) in Power BI Desktop and connect it to your local MySQL instance to explore the dashboard
👤 Author

Pranay — LinkedIn · Portfolio
