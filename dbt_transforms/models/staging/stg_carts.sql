with

source as (
    select * from {{source('dummyjson', 'raw_carts')}}
),

renamed as (

    select
    id as cart_id,
    userId as user_id,
    total as total,
    discountedTotal as discounted_total,
    totalProducts as total_products,
    totalQuantity as total_quantity

    from source

)

select * from renamed
