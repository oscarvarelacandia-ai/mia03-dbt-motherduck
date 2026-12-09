select *
from {{ ref('mart_nasa_apod_summary') }}
where total_posts <= 0
   or posts_with_hd > total_posts
