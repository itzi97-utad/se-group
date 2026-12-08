import csv
import io

from sqlalchemy import func, select
from werkzeug.security import generate_password_hash

from .. import mensajes as M
from .. import validacion as V
from ..modelos import Empleado, Variedad
from . import Control, Resultado
from .empleado import ControlEmpleado


class ControlInstalacion(Control):
    """Órdenes de línea de la puesta en marcha (EP-10). No hay sesión ni apunte."""

    def instalar(self, datos: dict) -> Resultado:
        with self.bd.begin() as s:
            if s.query(Empleado).filter_by(rol="administrador").count() > 0:
                return Resultado.error(M.M20)
            errores, d = ControlEmpleado(self.bd, self.reloj).validar(s, {**datos, "rol": "administrador"})
            if errores:
                return Resultado(False, errores)
            s.add(Empleado(activo=True, **d))
            return Resultado(True, [M.M29.format(usuario=d["usuario"])])

    def cargar_variedades(self, texto_csv: str) -> Resultado:
        filas = list(csv.DictReader(io.StringIO(texto_csv.strip()), delimiter=";"))
        errores, validas, vistos = [], [], set()
        for n, fila in enumerate(filas, start=2):
            nombre = (fila.get("nombre") or "").strip()
            grado = fila.get("grado_minimo")
            fallos = []
            if V.vacio(nombre):
                fallos.append(M.M05.format(campo="nombre"))
            elif nombre.lower() in vistos:
                fallos.append(M.M31.format(nombre=nombre.capitalize()))
            if V.vacio(grado):
                fallos.append(M.M05.format(campo="grado mínimo"))
            else:
                try:
                    grado = V.grado(grado)
                except V.Invalido as e:
                    fallos.append(str(e))
            errores.extend(M.M21.format(n=n, motivo=f) for f in fallos)
            vistos.add(nombre.lower())
            if not fallos:
                validas.append((nombre, grado))
        if errores:
            return Resultado(False, errores)
        with self.bd.begin() as s:
            for nombre, grado in validas:
                variedad = s.scalars(select(Variedad).where(func.lower(Variedad.nombre) == nombre.lower())).first()
                if variedad:
                    variedad.grado_minimo = grado
                else:
                    s.add(Variedad(nombre=nombre, grado_minimo=grado))
        return Resultado(True, datos=len(validas))


def hash_de(contrasena: str) -> str:
    return generate_password_hash(contrasena)
