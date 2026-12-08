"""CoreBodega: entrada de uva, personal y registro de operaciones de AñadaMaster."""
import os
import secrets

from flask import Flask

from .servicios import Servicios


def crear_app(config: dict | None = None) -> Flask:
    app = Flask(__name__, template_folder="pantallas/templates")
    app.config.update(
        SECRET_KEY=os.environ.get("SECRET_KEY", secrets.token_hex(16)),
        DATABASE_URL=os.environ.get("DATABASE_URL", "sqlite:///corebodega.db"),
        CARPETA_COPIAS=os.environ.get("CARPETA_COPIAS", "copias"),
    )
    app.config.update(config or {})
    app.extensions["servicios"] = Servicios(app.config["DATABASE_URL"], app.config["CARPETA_COPIAS"])

    from .pantallas import pantallas
    app.register_blueprint(pantallas)
    from .ordenes import registrar_ordenes
    registrar_ordenes(app)
    return app


# «flask --app corebodega» busca una función con este nombre
create_app = crear_app
