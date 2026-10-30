with source as (

    select * from {{ source('dummyjson', 'raw_carts_items') }}

),

renamed as (

    select
        {{ dbt_utils.generate_surrogate_key(['cart_id', 'id']) }} as cart_item_id,
        id as product_id,
        title,
        price,
        quantity,
        total,
        discountpercentage as discount_percentage,
        discountedtotal as discounted_total,
        thumbnail,
        cart_id,
        cart_userid as user_id

    from source

)

select * from renamed