--coalesce is used to avoid null values in case there are no rows in the tables
with carts as (
    select coalesce(sum(total), 0) as total
    from {{ ref('fct_carts') }}
),

carts_items as (
    select coalesce(sum(total), 0) as total
    from {{ ref('fct_carts_items') }}
)


select * from carts
cross join carts_items
where carts.total <> carts_items.total