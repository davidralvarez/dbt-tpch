
{{ config(materialized='table') }}

SELECT
    PS_PARTKEY,
    PS_SUPPKEY,
    PS_AVAILQTY,
    PS_SUPPLYCOST,
    PS_COMMENT
FROM {{ source('tpch_sf1', 'PARTSUPP') }}
