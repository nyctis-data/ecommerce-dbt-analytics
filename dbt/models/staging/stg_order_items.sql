with 
source as (
    select * from {{ source('raw', 'RAW_ORDER_ITEMS') }}
),

renamed as (
    select
        order_id,
        order_item_id as item_number,
        product_id,
        seller_id,
        cast(shipping_limit_date as timestamp) as shipping_limit_at,
        price,
        freight_value as shipping_cost
    from source
)

select * from renamed