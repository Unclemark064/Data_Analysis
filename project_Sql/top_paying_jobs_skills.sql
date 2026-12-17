WITH top_paying_jobs AS (
    SELECT 
    job_id,
    job_title_short,
    salary_hour_avg,
    name AS company_name

FROM 
    job_postings_fact 
    LEFT JOIN company_dim ON job_postings_fact.company_id=   company_dim.company_id

WHERE 
    job_location = 'Anywhere' AND
    job_title_short = 'Data Analyst' AND
    salary_hour_avg IS NOT NULL

ORDER BY salary_hour_avg DESC
LIMIT 10
)

SELECT  * 
FROM 
    top_paying_jobs