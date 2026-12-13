select
s.id,
s.price as source_price,
t.price as target_price
from {{ source('my_airbnb', 'my_listings') }} s
inner join {{ ref('dim_listings_cleansed') }} t
on s.id = t.listing_id
where replace(s.price, '$', '') is distinct from t.price