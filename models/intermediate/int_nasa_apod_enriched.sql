select
    apod_date,
    extract(year from apod_date) as apod_year,
    extract(month from apod_date) as apod_month,
    title,
    media_type,
    length(explanation) as explanation_length_chars,
    case when hdurl is not null and hdurl != '' then true else false end as has_hd_version,
    coalesce(copyright, 'Dominio Público / NASA') as copyright_owner,
    url,
    hdurl,
    extracted_at
from {{ ref('stg_nasa_apod') }}