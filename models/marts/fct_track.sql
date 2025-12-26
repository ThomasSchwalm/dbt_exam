{{ config(materialized='table', tags=['load_and_transform']) }}

select
    t.TRACKID,
    t.NAME,
    t.ALBUMID,
    t.COMPOSER,
    t.MILLISECONDS,
    g.NAME as GENRENAME,
    m.NAME as MEDIANAME,
    t.BYTES as BYTE_SIZE
from {{ ref('stg_track') }} t
left join {{ ref('stg_genre') }} g
  on t.GENREID = g.GENREID
left join {{ ref('stg_mediatype') }} m
  on t.MEDIATYPEID = m.MEDIATYPEID
