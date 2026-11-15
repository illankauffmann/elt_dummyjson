with stg_products as (
    select * from {{ ref('stg_products') }}
),

stg_carts_items as (
    select * from {{ ref('stg_carts_items') }}
),

final as (
    select 
        p.product_id,
        p.title,
        p.description,
        p.category,
        p.price,
        p.discount_percentage,
        round(p.price * (1 - p.discount_percentage / 100), 2) as sale_price,
        p.rating,
        p.stock,
        p.tags,
        -- array_to_string(tags, ', ') as tags,
        p.brand,
        p.sku,
        p.weight,
        p.depth,
        p.width,
        p.height,
        p.warranty_information,
        p.shipping_information,
        p.availability_status,
        p.return_policy,
        p.minimum_order_quantity,
        p.barcode,
        p.created_at,
        p.qr_code,
        p.updated_at,
        p.images,
        p.thumbnail,
        sum(c.total) as product_full_revenue,
        sum(c.discounted_total) as product_discounted_revenue,
        sum(c.quantity) as product_orders_quantity,
        count(distinct c.cart_id) as product_orders_carts
    
    from stg_products p
    left join stg_carts_items c
    on p.product_id = c.product_id

    group by all
)

select * from final
