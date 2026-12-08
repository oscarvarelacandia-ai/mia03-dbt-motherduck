select
    pokemon_id,
    pokemon_name,
    base_experience,
    height / 10.0 as height_meters,
    weight / 10.0 as weight_kg,
    case
        when (height / 10.0) > 0 then round((weight / 10.0) / power(height / 10.0, 2), 2)
        else null
    end as bmi_index,
    case
        when weight / 10.0 < 10 then 'Ligero'
        when weight / 10.0 between 10 and 60 then 'Mediano'
        else 'Pesado'
    end as weight_category,
    is_default,
    extracted_at
from {{ ref('stg_pokemon') }}