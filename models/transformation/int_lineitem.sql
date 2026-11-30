
SELECT
    l.L_ORDERKEY,
    l.L_LINENUMBER,
    l.L_PARTKEY,
    l.L_SUPPKEY,

    o.O_CUSTKEY,
    o.O_ORDERDATE,
    o.O_ORDERSTATUS,
    o.O_ORDERPRIORITY,

    p.P_NAME,
    p.P_BRAND,
    p.P_TYPE,

    s.S_NAME AS SUPPLIER_NAME,

    ps.PS_SUPPLYCOST,

    l.L_QUANTITY,
    l.L_EXTENDEDPRICE,
    l.L_DISCOUNT,
    l.L_TAX,

    l.L_RETURNFLAG,
    l.L_LINESTATUS,

    l.L_SHIPDATE,
    l.L_COMMITDATE,
    l.L_RECEIPTDATE,
    l.L_SHIPMODE,

    l.L_EXTENDEDPRICE * (1 - l.L_DISCOUNT)
        AS NET_REVENUE,

    l.L_QUANTITY * ps.PS_SUPPLYCOST
        AS SUPPLY_COST,

    l.L_EXTENDEDPRICE * (1 - l.L_DISCOUNT)
        - (l.L_QUANTITY * ps.PS_SUPPLYCOST)
        AS ESTIMATED_MARGIN

FROM {{ ref('stg_lineitem') }} l

LEFT JOIN {{ ref('stg_orders') }} o
    ON l.L_ORDERKEY = o.O_ORDERKEY

LEFT JOIN {{ ref('stg_part') }} p
    ON l.L_PARTKEY = p.P_PARTKEY

LEFT JOIN {{ ref('stg_supplier') }} s
    ON l.L_SUPPKEY = s.S_SUPPKEY

LEFT JOIN {{ ref('stg_partsupp') }} ps
    ON l.L_PARTKEY = ps.PS_PARTKEY
    AND l.L_SUPPKEY = ps.PS_SUPPKEY
