from datetime import datetime, time

from .. import mensajes as M
from .. import validacion as V
from ..modelos import Empleado, RegistroOperacion, TipoOperacion
from . import Control, Resultado


class ControlRegistro(Control):
    def apuntar(self, s, sesion, tipo: TipoOperacion, entidad: str, id_entidad: int, descripcion: str):
        """Lo llaman los demás controles dentro de su transacción (CU-26)."""
        s.add(RegistroOperacion(fecha_hora=self.reloj.ahora(), empleado_id=sesion.empleado_id, tipo=tipo,
                                entidad=entidad, id_entidad=id_entidad, descripcion=descripcion))

    def consultar(self, sesion, filtro: dict | None = None) -> Resultado:
        r = self.comprobar(sesion)
        if not r.ok:
            return r
        filtro = filtro or {}
        with self.bd() as s:
            q = s.query(RegistroOperacion).join(Empleado)
            if not V.vacio(filtro.get("empleado")):
                q = q.filter(Empleado.usuario == filtro["empleado"].strip())
            if not V.vacio(filtro.get("desde")):
                q = q.filter(RegistroOperacion.fecha_hora >= datetime.fromisoformat(filtro["desde"]))
            if not V.vacio(filtro.get("hasta")):
                hasta = datetime.combine(datetime.fromisoformat(filtro["hasta"]).date(), time.max)
                q = q.filter(RegistroOperacion.fecha_hora <= hasta)
            apuntes = [self.fila(a) for a in q.order_by(RegistroOperacion.fecha_hora.desc(), RegistroOperacion.id.desc())]
        if not apuntes:
            return Resultado(True, [M.M13], [])
        return Resultado(True, datos=apuntes)

    @staticmethod
    def fila(a: RegistroOperacion) -> dict:
        return {"fecha y hora": a.fecha_hora.strftime("%Y-%m-%d %H:%M"), "usuario": a.empleado.usuario,
                "tipo": a.tipo.value, "entidad": a.entidad, "número": str(a.id_entidad),
                "descripción": a.descripcion}
