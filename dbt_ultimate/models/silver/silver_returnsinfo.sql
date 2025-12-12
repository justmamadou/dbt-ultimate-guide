WITH returns AS (
    SELECT 
        sales_id,
        product_sk,
        returned_qty,
        return_reason,
        refund_amount
    FROM {{ ref('bronze_returns') }}
),
products AS (
    SELECT 
        product_sk,
        category
    FROM {{ ref('bronze_product') }}
),

joined_data AS (
    SELECT 
        r.sales_id,
        r.returned_qty,
        r.return_reason,
        r.refund_amount,
    p.category
FROM returns r
JOIN products p ON r.product_sk = p.product_sk
)

SELECT
    category,
    return_reason,
    sum(refund_amount) AS total_refund_amount,
    sum(returned_qty) AS total_returned_qty
FROM joined_data
GROUP BY
    category,
    return_reason
    