with cart_totals as (
    select coalesce(sum(total), 0) as total
    from {{ ref('fct_carts') }}
)

select *
from cart_totals
where total <= 0