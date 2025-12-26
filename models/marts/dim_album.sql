{{ config(materialized='table', tags=['load_and_transform']) }}

SELECT
  al.ALBUMID,
  al.TITLE,
  al.PROD_YEAR,
  al.CD_YEAR,
  ar.NAME AS ARTISTNAME, 
  ar.BIRTHYEAR AS ARTISTBIRTHYEAR,
  ar.COUNTRY AS ARTISTCOUNTRY
FROM {{ ref('stg_album') }} al
LEFT JOIN {{ ref('stg_artist') }} ar ON al.ARTISTID = ar.ARTISTID