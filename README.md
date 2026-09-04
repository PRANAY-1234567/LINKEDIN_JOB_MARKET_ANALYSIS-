# 📊 Data Analyst Job Market Analysis — SQL & Power BI


An end-to-end data analytics project analyzing **123,849 LinkedIn job postings** to understand the Data Analyst job market, including **skill demand, salaries, hiring companies, industries, locations, experience levels, and work arrangements**.


The project demonstrates a complete analytics workflow — from **raw CSV files and data-quality issues to a cleaned relational MySQL database, SQL analysis, and an interactive Power BI dashboard**.

---

## 📌 Project Overview

The objective of this project is to answer practical business questions about the Data Analyst job market using a real-world LinkedIn job postings dataset.
The raw dataset contained several data-quality challenges, including:

* Encoding and delimiter issues
* Hidden characters affecting table joins
* Incorrect handling of blank values
* Unquoted commas within text fields
* Mixed salary units and pay periods
* Inconsistent location data

These issues were investigated, diagnosed, and corrected using **MySQL, SQL validation queries, and controlled data-loading techniques**.

After cleaning and validation, the dataset was filtered to **408 Data Analyst job postings** based on job title.

The complete methodology, cleaning process, findings, and limitations are documented in [`Project_Report.pdf`](Project_Report.pdf).

---

## 🛠️ Tech Stack

| Technology           | Purpose                                                        |
| -------------------- | -------------------------------------------------------------- |
| **MySQL**            | Database creation, data loading, cleaning, joins, aggregations |
| **SQL**              | Data exploration, analysis, business questions, views          |
| **MySQL Workbench**  | Database management and SQL development                        |
| **Power BI Desktop** | Interactive dashboards and data visualization                  |
| **Excel**            | Data dictionary and documentation                              |
| **GitHub**           | Version control and project documentation                      |

---

## 📂 Repository Structure

```text
Data-Analyst-Job-Market-Analysis/
│
├── sql/
│   ├── database_setup.sql
│   ├── data_loading.sql
│   ├── data_cleaning.sql
│   └── analysis_queries.sql
│
├── Project_Report.pdf
├── Data_Dictionary.xlsx
├── Business_Questions.md
├── dashboard_screenshot.png
└── README.md
```

### 📄 Repository Files

| File / Folder              | Description                                                                    |
| -------------------------- | ------------------------------------------------------------------------------ |
| `Project_Report.pdf`       | Detailed project methodology, data-cleaning process, findings, and limitations |
| `Data_Dictionary.xlsx`     | Tables, columns, data types, and data-quality notes                            |
| `Business_Questions.md`    | Business questions, SQL queries, and results                                   |
| `sql/`                     | SQL scripts for database setup, loading, cleaning, and analysis                |
| `dashboard_screenshot.png` | Preview of the Power BI dashboard                                              |
| `Data_Analyst.pbix`        | Power BI dashboard file — available through the external download link below   |

---

## 📊 Power BI Dashboard

The Power BI dashboard provides an interactive view of the Data Analyst job market.

### Dashboard Includes

* 📈 Top skill categories
* 💰 Salary analysis
* 🏢 Top hiring companies
* 🌍 Job posting locations
* 🏭 Top hiring industries
* 🏠 Remote vs. onsite distribution
* 👨‍💼 Experience-level analysis
* 📋 Work-type distribution
* 🎛️ Interactive slicers for experience level and work type

### Dashboard Preview

![Power BI Dashboard](dashboard_screenshot.png)

### 📥 Power BI File

The `.pbix` file is not included directly in this repository because it exceeds GitHub's **100 MB file-size limit**.

**Download the Power BI file:**

[Add your Google Drive / OneDrive link here]

> After downloading the `.pbix` file, connect Power BI Desktop to the local MySQL database used in this project.

---

# 🗃️ Data Source

**LinkedIn Job Postings (2023–2024)**
Source: Kaggle — dataset by **arshkon**

The original dataset contains multiple related CSV files organized across `companies/`, `jobs/`, and `mappings/` directories.

Seven tables were used in this project:

| Table            |    Rows | Purpose                                                |
| ---------------- | ------: | ------------------------------------------------------ |
| `job_postings`   | 123,849 | Core fact table containing job postings                |
| `companies`      |  24,473 | Company information including name, size, and location |
| `salaries`       |  40,785 | Salary information associated with job postings        |
| `job_skills`     | 213,768 | Job-to-skill mapping table                             |
| `skills`         |      35 | Skill code and skill name lookup                       |
| `job_industries` | 164,808 | Job-to-industry mapping table                          |
| `industries`     |     422 | Industry code and industry name lookup                 |

A SQL view named `data_analyst_postings` was created to isolate postings containing **"Data Analyst"** in the job title.

**Final analysis scope: 408 Data Analyst postings.**

---

# 🧹 Data Cleaning & Transformation

One of the main objectives of this project was to demonstrate how real-world data-quality problems can affect analytical results.

### 1. CSV Import Problems

MySQL's automatic import process encountered issues with:

* Long text fields
* Character encoding
* Delimiters
* Special characters

These were resolved using `LOAD DATA INFILE` with explicitly defined:

* Field delimiters
* Text enclosures
* Character sets
* Line terminators

---

### 2. Blank Values Imported as `0`

Some blank fields were incorrectly interpreted as `0`, particularly in:

* Salary fields
* Company-size fields

This could significantly distort averages and aggregations.

Targeted SQL `UPDATE` statements were used to convert invalid `0` values back to appropriate `NULL` values.

---

### 3. Hidden Character Breaking Joins

The `job_skills.skill_abr` values contained an invisible trailing character caused by Windows-style line endings.

Although the values appeared identical visually, joins with the `skills` lookup table returned **zero matching records**.

The issue was diagnosed using:

```sql
LENGTH()
```

and resolved by reloading the data with the correct line-termination settings.

---

### 4. Unquoted Comma in Industry Data

One industry value contained an internal comma:

```text
Technology, Information and Internet
```

Because the field was not handled correctly during import, the comma shifted subsequent columns and corrupted the dataset.

As a result, only **5 of 422 industries** were initially loaded correctly.

The table was reloaded using appropriate CSV quoting and delimiter handling.

---

### 5. Mixed Salary Pay Periods

Salary records contained different pay periods, including hourly and yearly compensation.

Calculating an average without separating these values produced misleading results — for example, an average salary around `$52`, which was clearly invalid for an annual salary analysis.

Salary queries were therefore restricted to:

```sql
pay_period = 'YEARLY'
```

This ensured that salary comparisons were based on comparable values.

---

# ❓ Business Questions

The project answers the following business questions:

1. What are the most in-demand skill categories for Data Analyst roles?
2. What is the average salary for Data Analyst roles?
3. Which companies post the most Data Analyst jobs?
4. Which locations have the highest demand?
5. What proportion of roles are remote vs. onsite?
6. Which work type is most common?
7. What experience level is most frequently requested?
8. Which industries hire the most Data Analysts?
9. Is there a relationship between company size and salary?
10. Which skill categories are associated with the highest-paying postings?

Complete SQL queries and results are available in [`Business_Questions.md`](Business_Questions.md).

---

# 📈 Key Findings

### 💰 Salary

**Median salary: $113,093/year**

Calculated using postings with available **yearly salary data**.

### 🧠 Skill Demand

The most frequently associated skill category was:

**Information Technology — 287 postings**

followed by:

**Analyst — 138 postings**

### 🏭 Top Industry

The largest hiring industry was:

**IT Services and IT Consulting — 115 postings**

### 🏠 Work Arrangement

| Work Arrangement       | Share |
| ---------------------- | ----: |
| Onsite / Not Specified | 63.5% |
| Remote                 | 36.5% |

### 👨‍💼 Experience Level

| Experience Level | Postings |
| ---------------- | -------: |
| Mid-Senior Level |      134 |
| Entry Level      |      116 |

The results indicate that both **entry-level and mid-senior Data Analyst roles** represent significant portions of the analyzed postings.

---

# 🔍 Analytical Approach

The project follows a structured analytics workflow:

```text
Raw CSV Files
      ↓
Data Profiling & Validation
      ↓
MySQL Database
      ↓
Data Cleaning & Transformation
      ↓
Relational Joins
      ↓
SQL Analysis
      ↓
Business Insights
      ↓
Power BI Dashboard

```

This workflow demonstrates practical experience with:

* Relational database design
* Data ingestion
* Data cleaning
* Data validation
* SQL joins
* Aggregations
* Analytical views
* Business-question-driven analysis
* Data visualization
* Dashboard development

---

# ⚠️ Limitations

The analysis has several limitations that should be considered when interpreting the results.

### Skill Granularity

The available skill data is categorical, with values such as:

* Information Technology
* Analyst

It does not consistently represent specific tools such as **SQL, Excel, Python, or Power BI**.

### Salary Coverage

Only approximately **33% of job postings** have associated salary records, and an even smaller subset contains yearly salary information.

Therefore, salary-based conclusions are based on a smaller sample than the overall dataset.

### Company Size vs. Salary

Some company-size groups contain only **1–4 postings**, making comparisons statistically weak.

These results should therefore be treated as **illustrative rather than conclusive**.

### Location Data

Location is stored as relatively unstandardized free text, which limits precise geographic analysis.

---

# 🚀 How to Reproduce

### 1. Download the Dataset

Download the LinkedIn Job Postings dataset from Kaggle.

### 2. Create the MySQL Database

Run the database setup scripts located in:

```text
sql/
```

### 3. Load the Data

Execute the data-loading script using `LOAD DATA INFILE`.

### 4. Clean and Validate

Run the cleaning scripts to:

* Handle `NULL` values
* Correct malformed records
* Fix hidden characters
* Validate relationships
* Standardize salary filtering

### 5. Run the Analysis

Execute:

```text
sql/analysis_queries.sql
```

or review:

```text
Business_Questions.md
```

### 6. Open the Power BI Dashboard

Open the `.pbix` file in Power BI Desktop and connect it to the MySQL database.

---

# 💡 What This Project Demonstrates

This project goes beyond simply creating charts from a dataset.

It demonstrates the ability to:

**✔ Work with messy real-world datasets**
**✔ Build and query a relational MySQL database**
**✔ Diagnose data-quality problems using SQL**
**✔ Write analytical SQL queries**
**✔ Use joins, aggregations, and views**
**✔ Translate business questions into SQL analysis**
**✔ Build an interactive Power BI dashboard**
**✔ Communicate analytical findings and limitations**

---

# 👤 Author

**Pranay Vishwanath Jadhao**

🎓 B.E. Electronics & Telecommunication Engineering

🔗 **LinkedIn:** [www.linkedin.com/in/pranayjadhao](https://www.linkedin.com/in/pranayjadhao)

💻 **GitHub:** [github.com/PRANAY-1234567](https://github.com/PRANAY-1234567)

---

## ⭐ If you find this project useful

Feel free to **star ⭐ the repository** and explore the SQL scripts, documentation, and dashboard.
