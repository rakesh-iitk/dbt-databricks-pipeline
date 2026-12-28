{{ config(severity='warn') }}
select
    job_id,
    search_term,
    job_title,
    salary_min,
    salary_max,
    salary_period,
    salary_currency
FROM dev.staging.stg_job_postings
WHERE salary_period = 'year'
    AND coalesce(salary_min, salary_max) < 1000000
    AND salary_currency = 'USD'
