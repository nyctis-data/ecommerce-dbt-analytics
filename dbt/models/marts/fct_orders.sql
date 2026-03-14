select
    order_id,
    customer_id,
    order_status,
    ordered_at,
    delivered_at,
    estimated_delivery_at,
    item_count,
    item_total,
    shipping_total,
    payment_total,
    datediff('day', ordered_at, delivered_at) as delivery_days,
    datediff('day', ordered_at, estimated_delivery_at) as estimated_delivery_days,
    case
        when delivered_at <= estimated_delivery_at then true
        else false
    end as delivered_on_time
from {{ ref('int_order_details') }}
where order_status = 'delivered'