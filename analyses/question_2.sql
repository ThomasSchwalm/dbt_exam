{{ config(tags=['analyses']) }}

SELECT TITLE
FROM {{ ref('dim_album') }}
WHERE PROD_YEAR = 2000 OR PROD_YEAR = 2002
ORDER BY TITLE