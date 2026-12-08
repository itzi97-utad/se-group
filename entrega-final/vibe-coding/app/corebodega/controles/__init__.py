"""Controles: una clase por opción del menú (diseño de la Entrega 2)."""
from dataclasses import dataclass, field

from sqlalchemy.exc import SQLAlchemyError

from .. import mensajes as M
from ..modelos import Empleado


@dataclass
class Resultado:
    ok: bool
    mensajes: list[str] = field(default_factory=list)
    datos: object = None

    @classmethod
    def error(cls, *mensajes):
        return cls(False, list(mensajes))


@dataclass
class Sesion:
    empleado_id: int
    usuario: str
    cerrada: bool = False


class Control:
    def __init__(self, bd, reloj, registro=None):
        self.bd = bd            # fábrica de sesiones de SQLAlchemy
        self.reloj = reloj
        self.registro = registro

    def comprobar(self, sesion) -> Resultado:
        """Solo un administrador activo con la sesión abierta puede usar CoreBodega."""
        if sesion is None or sesion.cerrada:
            return Resultado.error(M.M04)
        with self.bd() as s:
            empleado = s.get(Empleado, sesion.empleado_id)
            if empleado is None or not empleado.activo or not empleado.es_administrador():
                return Resultado.error(M.M04)
        return Resultado(True)

    abrir = comprobar

    @staticmethod
    def cancelar() -> Resultado:
        return Resultado(False, [M.M14])

    def guardar(self, sesion, operacion) -> Resultado:
        """Ejecuta la operación y su apunte en una sola transacción (G10)."""
        try:
            with self.bd.begin() as s:
                return operacion(s)
        except SQLAlchemyError:
            return Resultado.error(M.M32)
