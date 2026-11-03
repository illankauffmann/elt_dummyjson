with stg_products as (
    select 
    product_id,
    reviews
    from {{ ref('stg_products') }}
),

reviews as (
    select
        p.product_id,
        --review_index is necessary for generating a surrogate key, because the same client can leave multiple reviews for the same product at the same time 
        --e.g: Eleanor Collins, product_id: 1
        review_index,
        review.rating as rating,
        review.comment as comment,
        cast(review.date as timestamp) as review_date,
        review.reviewerName as reviewer_name,
        review.reviewerEmail as reviewer_email
    from stg_products p
    cross join unnest(reviews) as review
    with offset as review_index
),

final as (
    select
        {{ dbt_utils.generate_surrogate_key(['product_id', 'review_index']) }} as product_review_id,
        product_id,
        --review_index,
        rating,
        comment,
        review_date,
        reviewer_name,
        reviewer_email
    from reviews
)


select * from final