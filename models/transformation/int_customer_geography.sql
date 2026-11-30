
SELECT
    c.C_CUSTKEY,
    c.C_NAME,
    c.C_ADDRESS,
    c.C_PHONE,
    c.C_ACCTBAL,
    c.C_MKTSEGMENT,
    n.N_NATIONKEY,
    n.N_NAME AS NATION_NAME,
    r.R_REGIONKEY,
    r.R_NAME AS REGION_NAME

FROM {{ ref('stg_customer') }} c

LEFT JOIN {{ ref('stg_nation') }} n
    ON c.C_NATIONKEY = n.N_NATIONKEY

LEFT JOIN {{ ref('stg_region') }} r
    ON n.N_REGIONKEY = r.R_REGIONKEY
