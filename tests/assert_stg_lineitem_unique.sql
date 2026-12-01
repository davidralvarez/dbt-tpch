
SELECT
    L_ORDERKEY,
    L_LINENUMBER,
    COUNT(*) AS RECORD_COUNT

FROM {{ ref('stg_lineitem') }}

GROUP BY
    L_ORDERKEY,
    L_LINENUMBER

HAVING COUNT(*) > 1
