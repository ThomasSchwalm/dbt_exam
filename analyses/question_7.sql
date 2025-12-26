{{ config(tags=['analyses']) }}

SELECT GENRENAME, COUNT(*) AS COUNTS
FROM {{ ref('fct_track') }}
GROUP BY GENRENAME
ORDER BY COUNTS DESC