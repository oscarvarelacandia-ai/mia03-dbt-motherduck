select
    cast(date as date) as apod_date,
    title,
    media_type,
    explanation,
    url,
    hdurl,
    thumbnail_url,
    copyright,
    service_version,
    _airbyte_extracted_at as extracted_at
from {{ source('airbyte_raw', 'nasa_apod') }}