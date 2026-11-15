with

source as (
    select * from {{source('dummyjson', 'raw_carts')}}
),

renamed as (

    select
    id as cart_id,
    userId as user_id,
    round(cast(total as numeric), 2) as total,
    round(cast(discountedTotal as numeric), 2) as discounted_total,
    totalProducts as total_products,
    totalQuantity as total_quantity

    from source

)

select * from renamed
