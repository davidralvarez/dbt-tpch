
SELECT
    s.S_SUPPKEY,
    s.S_NAME,
    s.S_ADDRESS,
    s.S_PHONE,
    s.S_ACCTBAL,
    n.N_NATIONKEY,
    n.N_NAME AS NATION_NAME,
    r.R_REGIONKEY,
    r.R_NAME AS REGION_NAME

FROM {{ ref('stg_supplier') }} s

LEFT JOIN {{ ref('stg_nation') }} n
    ON s.S_NATIONKEY = n.N_NATIONKEY

LEFT JOIN {{ ref('stg_region') }} r
    ON n.N_REGIONKEY = r.R_REGIONKEY
