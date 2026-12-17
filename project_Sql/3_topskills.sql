SELECT 
    skills,
    Count(skills_job_dim.job_id) as jbb
FROM
 job_postings_fact
INNER JOIN skills_job_dim
    ON job_postings_fact.job_id = skills_job_dim.job_id

INNER JOIN skills_dim
    ON skills_job_dim.skill_id = skills_dim.skill_id
GROUP BY skills
ORDER BY jbb DESC
LIMIT 10


