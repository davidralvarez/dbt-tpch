
{{ config(materialized='table') }}

SELECT
    S_SUPPKEY,
    S_NAME,
    S_ADDRESS,
    S_NATIONKEY,
    S_PHONE,
    S_ACCTBAL,
    S_COMMENT
FROM {{ source('tpch_sf1', 'SUPPLIER') }}
