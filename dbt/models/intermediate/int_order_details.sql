with 
orders as (
    select * from {{ ref('stg_orders') }}
),

items as (
    select
        order_id,
        count(*) as item_count,
        sum(price) as item_total,
        sum(shipping_cost) as shipping_total
    from {{ ref('stg_order_items') }}
    group by order_id
),

payments as (
    select
        order_id,
        sum(amount) as payment_total
    from {{ ref('stg_order_payments') }}
    group by order_id
)

select
    orders.order_id,
    orders.customer_id,
    orders.order_status,
    orders.ordered_at,
    orders.approved_at,
    orders.delivered_at,
    orders.estimated_delivery_at,
    coalesce(items.item_count, 0) as item_count,
    coalesce(items.item_total, 0) as item_total,
    coalesce(items.shipping_total, 0) as shipping_total,
    coalesce(payments.payment_total, 0) as payment_total
from orders
left join items on orders.order_id = items.order_id
left join payments on orders.order_id = payments.order_id