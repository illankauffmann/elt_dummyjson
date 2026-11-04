with stg_carts as (
    select * from {{ ref('stg_carts') }}
),

final as (
    select 
    cart_id,
    user_id,
    total,
    discounted_total,
    round(total - discounted_total, 2) as discount,
    round((1 - discounted_total/total) * 100, 2) as discount_percentage,
    total_products,
    total_quantity
    from stg_carts
)

select * from final