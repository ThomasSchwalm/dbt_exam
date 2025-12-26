{{ config(tags=['analyses']) }}

SELECT TITLE
FROM {{ ref('dim_album') }}
WHERE CD_YEAR > 1
ORDER BY TITLE ASC