"""Base de datos y carpeta de copias nuevas en cada escenario."""
import tempfile
from pathlib import Path

from corebodega import crear_app


def before_scenario(context, scenario):
    if "manual" in scenario.effective_tags:
        scenario.skip("Prueba manual de la instalación (HU-09.2)")
        return
    context.tmp = tempfile.TemporaryDirectory()
    carpeta = Path(context.tmp.name)
    context.app = crear_app({"TESTING": True, "SECRET_KEY": "pruebas",
                             "DATABASE_URL": f"sqlite:///{carpeta / 'corebodega.db'}",
                             "CARPETA_COPIAS": str(carpeta / "copias")})
    context.sv = context.app.extensions["servicios"]
    context.web = context.app.test_client()
    context.claves = {}        # contraseñas de los empleados de los «Dado», para entrar por la web
    context.sesion = None
    context.resultado = None
    context.pendiente = None


def after_scenario(context, scenario):
    if hasattr(context, "sv"):
        context.sv.motor.dispose()
    if hasattr(context, "tmp"):
        context.tmp.cleanup()
