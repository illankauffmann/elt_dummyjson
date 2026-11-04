with stg_users as (
    select * from {{ ref('stg_users') }}
),

stg_carts as (
    select * from {{ ref('stg_carts') }}
),

final as (
    select 
    u.*,
    sum(c.total) as total_value_user,
    sum(c.discounted_total) as discounted_total_value_user,
    sum(c.total_quantity) as total_quantity_user,
    count(distinct c.cart_id) as total_carts_user

    from stg_users u
    left join stg_carts c
    on u.user_id = c.user_id

    group by all
)

select * from final