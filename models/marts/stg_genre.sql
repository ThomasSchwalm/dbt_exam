{{ config(tags=['load_and_transform']) }}

select *
from {{ source('exam', 'GENRE') }}
