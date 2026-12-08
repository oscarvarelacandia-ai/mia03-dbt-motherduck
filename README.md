# Proyecto dbt - Modelado de Datos para Analítica (MIA 03)

**Alumno:** Oscar Varela Candia  
**Profesor:** Rodrigo Parra, M.Sc.  
**Stack:** Airbyte + MotherDuck (DuckDB Cloud) + dbt-Core

## Arquitectura del Proyecto
- **Sources (`models/staging/_sources.yml`):** Tablas crudas `pokemon` y `nasa_apod` ingeridas mediante Airbyte en `airbyte_curso.main`.
- **Staging (`models/staging/`):** Limpieza, tipado y estandarización (`stg_pokemon`, `stg_nasa_apod`).
- **Intermediate (`models/intermediate/`):** Transformaciones y métricas derivadas (`int_pokemon_metrics`, `int_nasa_apod_enriched`).
- **Marts (`models/marts/`):** Tablas finales listas para análisis y pruebas de calidad (`mart_pokemon_summary`, `mart_nasa_apod_summary`).

## Linaje de Datos (DAG)
![Gráfico de Linaje dbt](docs/dag_linaje.png)