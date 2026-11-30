
{{ config(materialized='table') }}

SELECT
    R_REGIONKEY,
    R_NAME,
    R_COMMENT
FROM {{ source('tpch_sf1', 'REGION') }}
