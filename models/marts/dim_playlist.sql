{{ config(materialized='table', tags=['load_and_transform']) }}

SELECT DISTINCT
  pt.TRACKID,
  p.NAME AS PLAYLISTNAME
FROM  {{ ref('stg_playlisttrack') }} pt
LEFT JOIN  {{ ref('stg_playlist') }} p ON pt.PLAYLISTID = p.PLAYLISTID