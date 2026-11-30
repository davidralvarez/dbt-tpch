
{{ config(materialized='table') }}

SELECT
    N_NATIONKEY,
    N_NAME,
    N_REGIONKEY,
    N_COMMENT
FROM {{ source('tpch_sf1', 'NATION') }}
