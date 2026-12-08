select
    apod_year,
    apod_month,
    media_type,
    copyright_owner,
    count(*) as total_posts,
    count(*) filter (where has_hd_version) as posts_with_hd,
    round(avg(explanation_length_chars), 1) as avg_explanation_chars
from {{ ref('int_nasa_apod_enriched') }}
group by
    apod_year,
    apod_month,
    media_type,
    copyright_owner