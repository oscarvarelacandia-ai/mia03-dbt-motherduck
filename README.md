# Tarea Clase 7 — Pipeline End-to-End (`proyecto_mia03`)

**Programa:** MIAYAD — Cohorte 2026 (`dataintc26g1`)\
**Docente:** Prof. Rodrigo Parra\
**Estudiante:** Oscar Varela

## Alcance y contingencia documentada

* El túnel temporal MySQL (`maven_fuzzy_factory`) no se encontraba activo al momento de la prueba; conforme a la orientación docente en el canal de la cohorte, se mantuvo el flujo end-to-end con la fuente `nasa_apod` hacia `airbyte_curso` en MotherDuck.
* La entrega formal en Moodle incluye el informe PDF y el archivo `fe_de_erratas_tarea_clase_7.txt` (donde se corrige el error tipográfico `25 gráficos` → `5 gráficos` en la matriz de cumplimiento y se anotan repeticiones de maquetación).

## Evidencia verificada en ejecución

* **Airbyte → MotherDuck:** conexión `Nasa -> MotherDuck` sincronizada (`nasa_apod`, 7 registros).
* **dbt + DuckDB:** `dbt build` finalizado con `PASS=17`, `WARN=0`, `ERROR=0` (6 vistas y 11 pruebas en consola; modelos materializados bajo `main` con prefijos `stg_`, `int_` y `mart_`).
* **Prefect:** corrida `versatile-wasp` en estado `Completed` (2 task runs); configuración documentada vía `.env.example` (sin credenciales reales).
* **Metabase:** tablero *Tarea 7 - NASA APOD* con 5 visualizaciones y 2 filtros activos en URL (`texto=image` y `copyright_owner`).

## Estado del checklist actualizado de Git (pendientes de auditoría)

* \[ \] `packages.yml` y evidencia de `dbt deps` (`dbt-expectations` instalado).
* \[ \] Verificación en archivos YAML del conteo exacto de tests genéricos (≥ 5) y de `dbt-expectations` (≥ 3).
* \[ \] Confirmación de rutas en el repo para tests singulares personalizados (≥ 2; en consola se observan `assert_pokemon_bmi_positive` y `assert_apod_hd_subset_of_total`).
* \[ \] Documentación completa de modelos y columnas clave.
* \[ \] Captura del DAG con documentación generada (`dbt docs generate`).

## Fe de erratas (resumen)

* **Matriz de cumplimiento (pág. 1 del PDF):** corregir `"25 gráficos"` por `"5 gráficos"`.
* **Maquetación:** se conservan párrafos/miniaturas duplicadas en el PDF exportado; este `README.md` y `fe_de_erratas_tarea_clase_7.txt` sirven como constancia de rectificación.