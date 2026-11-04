with stg_carts_items as (
    select * from {{ ref('stg_carts_items') }}
),

final as (
    select 
    cart_item_id,
    product_id,
    title,
    price,
    quantity,
    total,
    discount_percentage,
    round(total - discounted_total, 2) as discount,
    discounted_total,
    thumbnail,
    cart_id,
    user_id
    from stg_carts_items
)

select * from final