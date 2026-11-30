
{{
    config(
        materialized='incremental',
        unique_key=['L_ORDERKEY', 'L_LINENUMBER'],
        incremental_strategy='merge'
    )
}}

SELECT
    L_ORDERKEY,
    L_PARTKEY,
    L_SUPPKEY,
    L_LINENUMBER,
    L_QUANTITY,
    L_EXTENDEDPRICE,
    L_DISCOUNT,
    L_TAX,
    L_RETURNFLAG,
    L_LINESTATUS,
    L_SHIPDATE,
    L_COMMITDATE,
    L_RECEIPTDATE,
    L_SHIPINSTRUCT,
    L_SHIPMODE,
    L_COMMENT
FROM {{ source('tpch_sf1', 'LINEITEM') }}

{% if is_incremental() %}

WHERE L_ORDERKEY > (
    SELECT COALESCE(MAX(L_ORDERKEY), 0)
    FROM {{ this }}
)

{% endif %}
