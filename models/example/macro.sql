SELECT
    o.order_id,
    c.customer_id,
    p.product_id,
    p.product_name,
    o.quantity,
    {{get_date_parts('order_date')}} as date_extract --macro for date extraction
FROM raw_data.orders o
INNER JOIN {{ ref("stg_customers") }} c 
    ON o.customer_id = c.customer_id
INNER JOIN raw_data.products p 
    ON o.product_id = p.product_id