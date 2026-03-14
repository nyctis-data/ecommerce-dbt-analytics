with 
customers as (
    select * from {{ ref('stg_customers') }}
),

orders as (
    select * from {{ ref('int_order_details') }}
),

customer_orders as (
    select
        customers.customer_unique_id,
        min(customers.city) as city,
        min(customers.state) as state,
        count(distinct orders.order_id) as total_orders,
        sum(orders.payment_total) as lifetime_spend,
        min(orders.ordered_at) as first_order_at,
        max(orders.ordered_at) as last_order_at
    from customers
    left join orders on customers.customer_id = orders.customer_id
    group by customers.customer_unique_id
)

select * from customer_orders