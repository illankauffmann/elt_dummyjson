with source as (

    select * from {{ source('dummyjson', 'raw_carts_items') }}

),

row_number as (

    select *,
        row_number() over (partition by id, cart_id order by total, quantity, price) as item_sequence  
    from source

),

renamed as (

    select
        {{ dbt_utils.generate_surrogate_key(['cart_id', 'id', 'item_sequence']) }} as cart_item_id,
        id as product_id,
        title,
        round(cast(price as numeric), 2) as price,
        quantity,
        round(cast(total as numeric), 2) as total,
        round(cast(discountpercentage as numeric), 2) as discount_percentage,
        round(cast(discountedtotal as numeric), 2) as discounted_total,
        thumbnail,
        cart_id,
        cart_userid as user_id

    from row_number

)

select * from renamed
