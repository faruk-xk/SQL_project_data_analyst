SELECT
    job_title_short,
    job_via,
    job_location,
    job_posted_date::DATE,
    salary_year_avg
FROM(
    SELECT *
    FROM january_job
    UNION ALL
    SELECT *
    FROM february_job
    UNION ALL
    SELECT *
    FROM march_job
) AS q1_jobs
WHERE
    job_title_short = 'Data Analyst' AND
    salary_year_avg > 70000 AND
    job_posted_date::DATE = '2023-02-11' 
 ORDER BY
    salary_year_avg DESC

