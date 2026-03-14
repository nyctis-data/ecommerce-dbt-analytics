with 
source as (
    select * from {{ source('raw', 'RAW_ORDER_PAYMENTS') }}
),

renamed as (
    select
        order_id,
        payment_sequential as payment_number,
        payment_type,
        payment_installments as installments,
        payment_value as amount
    from source
)

select * from renamed