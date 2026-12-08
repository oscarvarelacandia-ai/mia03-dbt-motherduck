select
    pokemon_id,
    pokemon_name,
    base_experience,
    height_meters,
    weight_kg,
    bmi_index,
    weight_category,
    is_default,
    extracted_at
from {{ ref('int_pokemon_metrics') }}