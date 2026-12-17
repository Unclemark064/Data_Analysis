
WITH top_paying_jobs AS (
    SELECT 
        job_postings_fact.job_id,
        job_title_short,
        salary_year_avg,
        name AS company_name

    FROM job_postings_fact
    LEFT JOIN company_dim
        ON job_postings_fact.company_id = company_dim.company_id

    WHERE 
        job_location = 'Anywhere'
        AND job_title_short = 'Data Analyst'
        AND salary_year_avg IS NOT NULL

    ORDER BY salary_year_avg DESC
    LIMIT 10
)

SELECT  
    top_paying_jobs.*,
    skills

FROM top_paying_jobs
INNER JOIN skills_job_dim
    ON top_paying_jobs.job_id = skills_job_dim.job_id

INNER JOIN skills_dim
    ON skills_job_dim.skill_id = skills_dim.skill_id

ORDER BY salary_year_avg DESC;



/*
1. Salary insights
Your results show these salary levels:
Company	Annual salary
AT&T	$255,829.50
Pinterest Job Advertisements	$232,423
UCLA Health	$217,000
SmartAsset	$205,000
Inclusively	$189,309
Motional	$189,000
SmartAsset	$186,000
Get It Recruit	$184,000
These are the distinct jobs visible in the data you pasted, not necessarily all 10 rows of your CTE.

Insight: The highest-paying job in your displayed results is AT&T at approximately $255,830 annually. The lowest displayed salary is $184,000.

That is a difference of $71,829.50.
2. Most frequently requested skills
I counted the skills across the 8 distinct jobs shown in your output.
Number of distinct jobs mentioning each skill in the supplied output.

0369SQLPythonTableauRExcelAzureAWSPandasSnowflakePower BI













Key findings:
- SQL appears in all 8 jobs.
- Python and Tableau each appear in 7 jobs.
- R appears in 5 jobs.
- Excel appears in 3 jobs.
- Azure, AWS, Pandas, Snowflake and Power BI each appear in 2 jobs.
Insight: SQL is the strongest common requirement in this sample. Python and Tableau are also highly represented.
3. What do these skills tell us?
We can group the skills into broader categories:
Category	Skills
Querying	SQL
Programming	Python, R, Go
Data analysis	Pandas, NumPy
Visualization	Tableau, Power BI
Cloud	AWS, Azure
Data warehousing	Snowflake, Databricks
Productivity	Excel, PowerPoint
Collaboration	Git, Jira, Confluence
This suggests that high-paying Data Analyst positions can involve more than producing reports. Some combine traditional analytics with programming, cloud platforms, and data engineering tools.
4. An important observation
Look at AT&T's job:
- Salary: $255,829.50
- Skills: 13 listed skills.
It includes SQL, Python, R, Azure, Databricks, AWS, Pandas, PySpark, Jupyter, Excel, Tableau, Power BI and PowerPoint.

This is a broad technical skill requirement.

However, we shouldn't conclude that having 13 skills causes a higher salary. Your data only shows an association, not causation.
/*