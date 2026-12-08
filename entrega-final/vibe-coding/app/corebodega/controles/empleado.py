from werkzeug.security import generate_password_hash

from .. import mensajes as M
from .. import validacion as V
from ..modelos import Empleado, TipoOperacion
from . import Control, Resultado

# campo del formulario -> (atributo, regla, obligatorio)
CAMPOS = {
    "nombre": ("nombre", lambda v: V.texto(v, 2, 60, M.M05.format(campo="nombre")), True),
    "apellidos": ("apellidos", lambda v: V.texto(v, 2, 80, M.M05.format(campo="apellidos")), True),
    "DNI": ("dni", V.dni, True),
    "teléfono": ("telefono", V.telefono, False),
    "email": ("email", V.email, False),
    "código de empresa": ("codigo_empresa", V.codigo_empresa, True),
    "rol": ("rol", V.rol, True),
    "usuario": ("usuario", V.usuario, True),
    "contraseña": ("hash_contrasena", V.contrasena, True),
}
UNICOS = (("DNI", "dni"), ("usuario", "usuario"), ("código de empresa", "codigo_empresa"))


def ficha(e: Empleado) -> dict:
    return {"usuario": e.usuario, "nombre": e.nombre, "apellidos": e.apellidos, "DNI": e.dni,
            "teléfono": e.telefono or "", "email": e.email or "", "código de empresa": e.codigo_empresa,
            "rol": e.rol, "activo": "sí" if e.activo else "no"}


class ControlEmpleado(Control):
    def validar(self, s, datos: dict, actual: Empleado | None = None):
        """Reglas de dominio.md para el alta (actual=None) o para modificar a `actual`."""
        errores, limpio = [], {}
        for campo, (atributo, regla, obligatorio) in CAMPOS.items():
            if campo not in datos and actual is not None:
                continue
            valor = datos.get(campo)
            if V.vacio(valor):
                if campo == "contraseña" and actual is not None:
                    continue    # en la modificación, vacía = no cambia
                if obligatorio:
                    errores.append(M.M05.format(campo=campo))
                elif actual is not None:
                    limpio[atributo] = ""
                continue
            try:
                limpio[atributo] = regla(valor)
            except V.Invalido as e:
                errores.append(str(e))
        for campo, atributo in UNICOS:
            if atributo in limpio:
                otro = s.query(Empleado).filter(getattr(Empleado, atributo) == limpio[atributo]).one_or_none()
                if otro is not None and otro is not actual:
                    errores.append(M.M15.format(campo=campo))
        if "hash_contrasena" in limpio:
            limpio["hash_contrasena"] = generate_password_hash(limpio["hash_contrasena"])
        return errores, limpio

    def alta(self, sesion, datos: dict) -> Resultado:
        r = self.comprobar(sesion)
        if not r.ok:
            return r

        def operacion(s):
            errores, d = self.validar(s, datos)
            if errores:
                return Resultado(False, errores)
            empleado = Empleado(activo=True, **d)
            s.add(empleado)
            s.flush()
            self.registro.apuntar(s, sesion, TipoOperacion.ALTA, "Empleado", empleado.id,
                                  f"Alta de {empleado.usuario}")
            return Resultado(True, [M.M29.format(usuario=empleado.usuario)])
        return self.guardar(sesion, operacion)

    def modificar(self, sesion, usuario: str, cambios: dict) -> Resultado:
        r = self.comprobar(sesion)
        if not r.ok:
            return r

        def operacion(s):
            empleado = s.query(Empleado).filter_by(usuario=usuario).one_or_none()
            if empleado is None:
                return Resultado.error(M.M13)
            errores, d = self.validar(s, cambios, actual=empleado)
            if errores:
                return Resultado(False, errores)
            for atributo, valor in d.items():
                setattr(empleado, atributo, valor)
            self.registro.apuntar(s, sesion, TipoOperacion.MODIFICACION, "Empleado", empleado.id,
                                  f"Cambios en {empleado.usuario}")
            return Resultado(True, [M.M29.format(usuario=empleado.usuario)])
        return self.guardar(sesion, operacion)

    def comprobar_baja(self, sesion, usuario: str) -> Resultado:
        r = self.comprobar(sesion)
        if not r.ok:
            return r
        if usuario == sesion.usuario:
            return Resultado.error(M.M19)
        with self.bd() as s:
            empleado = s.query(Empleado).filter_by(usuario=usuario).one_or_none()
            return Resultado(True, datos=ficha(empleado)) if empleado else Resultado.error(M.M13)

    def baja(self, sesion, usuario: str) -> Resultado:
        r = self.comprobar_baja(sesion, usuario)
        if not r.ok:
            return r

        def operacion(s):
            empleado = s.query(Empleado).filter_by(usuario=usuario).one()
            empleado.activo = False
            self.registro.apuntar(s, sesion, TipoOperacion.BAJA, "Empleado", empleado.id, f"Baja de {usuario}")
            return Resultado(True, [M.M30.format(usuario=usuario)])
        return self.guardar(sesion, operacion)

    def buscar(self, sesion, criterio: str, valor: str) -> Resultado:
        r = self.comprobar(sesion)
        if not r.ok:
            return r
        buscado = V.sin_tildes((valor or "").strip())
        with self.bd() as s:
            todos = s.query(Empleado).all()
            if criterio == "nombre":
                hallados = [e for e in todos if buscado in V.sin_tildes(f"{e.nombre} {e.apellidos}")]
            elif criterio == "DNI":
                hallados = [e for e in todos if e.dni.lower() == buscado]
            else:
                hallados = [e for e in todos if e.codigo_empresa.lower() == buscado]
            hallados.sort(key=lambda e: V.sin_tildes(f"{e.nombre} {e.apellidos}"))
            fichas = [ficha(e) for e in hallados]
        return Resultado(True, [] if fichas else [M.M13], fichas)

    def ver(self, sesion, usuario: str) -> Resultado:
        r = self.comprobar(sesion)
        if not r.ok:
            return r
        with self.bd() as s:
            e = s.query(Empleado).filter_by(usuario=usuario).one_or_none()
            return Resultado(True, datos=ficha(e)) if e else Resultado.error(M.M13)
