with 
products as (
    select * from {{ ref('stg_products') }}
),

product_sales as (
    select
        product_id,
        count(*) as times_sold,
        sum(price) as total_revenue,
        avg(price) as avg_price
    from {{ ref('stg_order_items') }}
    group by product_id
)

select
    products.product_id,
    products.category,
    products.weight_grams,
    coalesce(product_sales.times_sold, 0) as times_sold,
    coalesce(product_sales.total_revenue, 0) as total_revenue,
    coalesce(product_sales.avg_price, 0) as avg_price
from products
left join product_sales on products.product_id = product_sales.product_id