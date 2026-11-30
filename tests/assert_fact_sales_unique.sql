
SELECT
    ORDER_KEY,
    ORDER_LINE_NUMBER,
    COUNT(*) AS RECORDS

FROM {{ ref('fact_sales') }}

GROUP BY
    ORDER_KEY,
    ORDER_LINE_NUMBER

HAVING COUNT(*) > 1
