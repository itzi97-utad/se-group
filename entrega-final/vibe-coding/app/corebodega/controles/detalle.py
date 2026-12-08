from sqlalchemy import func, select

from .. import mensajes as M
from .. import validacion as V
from ..modelos import MateriaPrima, TipoOperacion, Variedad
from . import Control, Resultado


class ControlDetalleMP(Control):
    def ingresar_detalle(self, sesion, numero: int, lineas: list[dict]) -> Resultado:
        r = self.comprobar(sesion)
        if not r.ok:
            return r

        def operacion(s):
            mp = s.get(MateriaPrima, numero)
            if mp is None:
                return Resultado.error(M.M10.format(numero=numero))
            if mp.detalle:
                return Resultado.error(M.M11.format(numero=numero))
            errores, validas = self.validar(s, lineas)
            if errores:
                return Resultado(False, errores)
            for variedad, peso, grado in validas:
                mp.anadir_detalle(variedad, peso, grado)
            self.registro.apuntar(s, sesion, TipoOperacion.ALTA, "DetalleMateriaPrima", numero,
                                  f"Detalle de la entrada {numero} ({len(validas)} líneas)")
            avisos = [] if all(l.aceptada for l in mp.detalle) else [M.M12]
            return Resultado(True, avisos)
        return self.guardar(sesion, operacion)

    @staticmethod
    def validar(s, lineas):
        errores, validas = [], []
        for linea in lineas:
            fallos = [M.M05.format(campo=c) for c in ("variedad", "peso", "grado") if V.vacio(linea.get(c))]
            variedad = None
            if not V.vacio(linea.get("variedad")):
                nombre = linea["variedad"].strip()
                variedad = s.scalars(select(Variedad).where(func.lower(Variedad.nombre) == nombre.lower())).first()
                if variedad is None:
                    fallos.append(M.M09.format(nombre=nombre))
            valores = {}
            for campo, regla in (("peso", V.peso), ("grado", V.grado)):
                if not V.vacio(linea.get(campo)):
                    try:
                        valores[campo] = regla(linea[campo])
                    except V.Invalido as e:
                        fallos.append(str(e))
            if fallos:
                errores.extend(f for f in fallos if f not in errores)
            else:
                validas.append((variedad, valores["peso"], valores["grado"]))
        return errores, validas
