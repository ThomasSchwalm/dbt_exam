{{ config(tags=['analyses']) }}

SELECT NAME
FROM {{ ref('fct_track') }}
ORDER BY MILLISECONDS DESC, NAME
LIMIT 10