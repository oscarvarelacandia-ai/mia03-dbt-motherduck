select
    id as pokemon_id,
    name as pokemon_name,
    base_experience,
    height,
    weight,
    is_default,
    types,
    stats,
    abilities,
    _airbyte_extracted_at as extracted_at
from {{ source('airbyte_raw', 'pokemon') }}