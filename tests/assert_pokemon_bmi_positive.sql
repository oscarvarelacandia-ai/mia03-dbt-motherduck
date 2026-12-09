select *
from {{ ref('mart_pokemon_summary') }}
where height_meters <= 0
   or weight_kg <= 0
   or bmi_index <= 0
