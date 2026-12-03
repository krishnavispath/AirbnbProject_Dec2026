with raw_listings as (
    select *
    from AIRBNB_DBT.RAW_AIRBNB.RAW_LISTINGS
)
SELECT
    id as listing_id,
    name as listing_name,
    listing_url,
    room_type,
    minimum_nights,
    host_id,
    price as price_str,
    created_at,
    updated_at
from raw_listings