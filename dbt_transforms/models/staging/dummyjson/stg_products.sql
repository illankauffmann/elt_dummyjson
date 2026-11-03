with source as (

    select * from {{ source('dummyjson', 'raw_products') }}

),

renamed as (

    select
        id as product_id,
        title,
        description,
        category,
        price,
        discountpercentage as discount_percentage,
        rating,
        stock,
        tags,
        -- array_to_string(tags, ', ') as tags,
        brand,
        sku,
        weight,
        dimensions.depth as depth,
        dimensions.width as width,
        dimensions.height as height,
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