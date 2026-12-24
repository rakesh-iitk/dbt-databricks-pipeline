{% set roles = ['data analyst', 'data engineer', 'data scientist'] -%}

{% for role in roles -%}
SELECT search_term, COUNT(*) AS postings
FROM {{ ref('stg_job_postings') }}
WHERE LOWER(search_term) = '{{ role }}'
GROUP BY search_term
{{ 'UNION ALL' if not loop.last }}
{% endfor %}
