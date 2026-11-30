
SELECT
    -- Claves de dimensiones
    l.L_ORDERKEY AS ORDER_KEY,
    l.L_LINENUMBER AS ORDER_LINE_NUMBER,

    l.O_CUSTKEY AS CUSTOMER_KEY,
    l.L_PARTKEY AS PRODUCT_KEY,
    l.L_SUPPKEY AS SUPPLIER_KEY,

    TO_NUMBER(TO_CHAR(l.O_ORDERDATE, 'YYYYMMDD'))
        AS ORDER_DATE_KEY,

    TO_NUMBER(TO_CHAR(l.L_SHIPDATE, 'YYYYMMDD'))
        AS SHIP_DATE_KEY,

    TO_NUMBER(TO_CHAR(l.L_COMMITDATE, 'YYYYMMDD'))
        AS COMMIT_DATE_KEY,

    TO_NUMBER(TO_CHAR(l.L_RECEIPTDATE, 'YYYYMMDD'))
        AS RECEIPT_DATE_KEY,

    -- Atributos del pedido
    l.O_ORDERSTATUS AS ORDER_STATUS,
    l.O_ORDERPRIORITY AS ORDER_PRIORITY,

    -- Métricas
    l.L_QUANTITY AS QUANTITY,
    l.L_EXTENDEDPRICE AS GROSS_REVENUE,
    l.L_DISCOUNT AS DISCOUNT_RATE,
    l.L_TAX AS TAX_RATE,

    l.NET_REVENUE,
    l.SUPPLY_COST,
    l.ESTIMATED_MARGIN,

    -- Información logística
    l.L_RETURNFLAG AS RETURN_FLAG,
    l.L_LINESTATUS AS LINE_STATUS,
    l.L_SHIPMODE AS SHIP_MODE

FROM {{ ref('int_lineitem') }} l

INNER JOIN {{ ref('dim_customer') }} c
    ON l.O_CUSTKEY = c.CUSTOMER_KEY

INNER JOIN {{ ref('dim_product') }} p
    ON l.L_PARTKEY = p.PRODUCT_KEY

INNER JOIN {{ ref('dim_supplier') }} s
    ON l.L_SUPPKEY = s.SUPPLIER_KEY

INNER JOIN {{ ref('dim_order') }} o
    ON l.L_ORDERKEY = o.ORDER_KEY

INNER JOIN {{ ref('dim_date') }} d
    ON TO_NUMBER(TO_CHAR(l.O_ORDERDATE, 'YYYYMMDD'))
       = d.DATE_KEY
