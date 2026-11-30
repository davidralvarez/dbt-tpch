
SELECT
    f.ORDER_KEY,
    f.ORDER_LINE_NUMBER

FROM {{ ref('fact_sales') }} f

LEFT JOIN {{ ref('dim_customer') }} c
    ON f.CUSTOMER_KEY = c.CUSTOMER_KEY

LEFT JOIN {{ ref('dim_product') }} p
    ON f.PRODUCT_KEY = p.PRODUCT_KEY

LEFT JOIN {{ ref('dim_supplier') }} s
    ON f.SUPPLIER_KEY = s.SUPPLIER_KEY

LEFT JOIN {{ ref('dim_order') }} o
    ON f.ORDER_KEY = o.ORDER_KEY

LEFT JOIN {{ ref('dim_date') }} d
    ON f.ORDER_DATE_KEY = d.DATE_KEY

WHERE
    c.CUSTOMER_KEY IS NULL
    OR p.PRODUCT_KEY IS NULL
    OR s.SUPPLIER_KEY IS NULL
    OR o.ORDER_KEY IS NULL
    OR d.DATE_KEY IS NULL
