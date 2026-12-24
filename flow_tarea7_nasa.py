from pathlib import Path
import subprocess
from dotenv import load_dotenv
from prefect import flow, task

load_dotenv()

@task(name="Verificar carpeta dbt")
def verificar_proyecto(project_dir: str) -> str:
    ruta = Path(project_dir)
    if not (ruta / "dbt_project.yml").exists():
        raise FileNotFoundError(f"No se encontro dbt_project.yml en {ruta}")
    return str(ruta)

@task(name="Ejecutar dbt build (NASA)")
def correr_dbt_build(project_dir: str) -> None:
    resultado = subprocess.run(
        ["dbt", "build"],
        cwd=project_dir,
        capture_output=True,
        text=True,
        check=False,
    )
    print(resultado.stdout)
    if resultado.returncode != 0:
        print(resultado.stderr)
        raise RuntimeError("dbt build fallo dentro del flujo de Prefect.")

@flow(name="Tarea 7 - Pipeline NASA (MotherDuck + dbt)")
def pipeline_nasa() -> None:
    project_dir = verificar_proyecto("C:\\Users\\HP\\mia_dbt\\proyecto_mia03")
    correr_dbt_build(project_dir)

if __name__ == "__main__":
    pipeline_nasa()
