from werkzeug.security import check_password_hash

from .. import mensajes as M
from ..modelos import Empleado
from . import Control, Resultado, Sesion


class ControlAcceso(Control):
    def iniciar_sesion(self, usuario: str, contrasena: str) -> Resultado:
        with self.bd() as s:
            empleado = s.query(Empleado).filter_by(usuario=(usuario or "").strip()).one_or_none()
            if empleado is None or not check_password_hash(empleado.hash_contrasena, contrasena or ""):
                return Resultado.error(M.M01)
            if not empleado.activo:
                return Resultado.error(M.M02)
            if not empleado.es_administrador():
                return Resultado.error(M.M03)
            return Resultado(True, datos=Sesion(empleado.id, empleado.usuario))

    def cerrar_sesion(self, sesion: Sesion) -> Resultado:
        if sesion is not None:
            sesion.cerrada = True
        return Resultado(True)
