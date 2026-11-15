with source as (

    select * from {{ source('dummyjson', 'raw_products') }}

),

renamed as (

    select
        id as product_id,
        title,
        description,
        category,
        round(cast(price as numeric), 2) as price,
        round(cast(discountpercentage as numeric), 2) as discount_percentage,
        round(cast(rating as numeric), 2) as rating,
        stock,
        tags,
        -- array_to_string(tags, ', ') as tags,
        brand,
        sku,
        weight,
        round(cast(dimensions.depth as numeric), 2) as depth,
        round(cast(dimensions.width as numeric), 2) as width,
        round(cast(dimensions.height as numeric), 2) as height,
        warrantyinformation as warranty_information,
        shippinginformation as shipping_information,
        availabilitystatus as availability_status,
        reviews,
        returnpolicy as return_policy,
        minimumorderquantity as minimum_order_quantity,
        meta.barcode as barcode,
        cast(meta.createdAt AS timestamp) as created_at,
        meta.qrCode as qr_code,
        cast(meta.updatedAt AS timestamp) as updated_at,
        images,
        thumbnail

    from source

)

select * from renamed
