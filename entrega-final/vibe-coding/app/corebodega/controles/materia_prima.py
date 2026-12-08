from sqlalchemy import select

from .. import mensajes as M
from .. import validacion as V
from ..modelos import Contador, MateriaPrima, TipoOperacion
from . import Control, Resultado

CAMPOS = ("fecha", "procedencia", "matrícula")


def ficha(mp: MateriaPrima) -> dict:
    return {
        "número": str(mp.numero), "fecha": mp.fecha.isoformat(), "procedencia": mp.procedencia,
        "matrícula": mp.matricula_remolque, "descripción": mp.descripcion or "",
        "detalle": [{"variedad": l.variedad.nombre, "peso": f"{l.peso_kg:.1f}", "grado": f"{l.grado_azucar:.1f}",
                     "aceptada": "sí" if l.aceptada else "no"} for l in mp.detalle],
        "total": f"{mp.peso_total():.1f}", "aceptado": f"{mp.peso_aceptado():.1f}", "abono": f"{mp.peso_abono():.1f}",
    }


def siguiente_numero(s) -> int:
    contador = s.get(Contador, "materia_prima") or Contador(nombre="materia_prima", valor=0)
    s.add(contador)
    contador.valor += 1
    return contador.valor


class ControlMateriaPrima(Control):
    def validar(self, datos: dict):
        errores, limpio = [], {}
        reglas = {"fecha": lambda v: V.fecha(v, self.reloj.hoy()),
                  "procedencia": lambda v: V.texto(v, 2, 100, M.M05.format(campo="procedencia")),
                  "matrícula": V.matricula}
        for campo in CAMPOS:
            valor = datos.get(campo)
            if V.vacio(valor):
                errores.append(M.M05.format(campo=campo))
                continue
            try:
                limpio[campo] = reglas[campo](valor)
            except V.Invalido as e:
                errores.append(str(e))
        limpio["descripción"] = (datos.get("descripción") or "").strip()[:255]
        return errores, limpio

    def registrar_entrada(self, sesion, datos: dict) -> Resultado:
        r = self.comprobar(sesion)
        if not r.ok:
            return r
        errores, d = self.validar(datos)
        if errores:
            return Resultado(False, errores)

        def operacion(s):
            mp = MateriaPrima(numero=siguiente_numero(s), fecha=d["fecha"], procedencia=d["procedencia"],
                              matricula_remolque=d["matrícula"], descripcion=d["descripción"])
            s.add(mp)
            s.flush()
            self.registro.apuntar(s, sesion, TipoOperacion.ALTA, "MateriaPrima", mp.numero,
                                  f"Entrada {mp.numero} de {mp.procedencia}")
            return Resultado(True, [M.M27.format(numero=mp.numero)], mp.numero)
        return self.guardar(sesion, operacion)

    def comprobar_baja(self, sesion, numero: int) -> Resultado:
        r = self.comprobar(sesion)
        if not r.ok:
            return r
        with self.bd() as s:
            mp = s.get(MateriaPrima, numero)
            return Resultado(True, datos=ficha(mp)) if mp else Resultado.error(M.M10.format(numero=numero))

    def eliminar_entrada(self, sesion, numero: int) -> Resultado:
        r = self.comprobar_baja(sesion, numero)
        if not r.ok:
            return r

        def operacion(s):
            mp = s.get(MateriaPrima, numero)
            descripcion = f"Entrada {mp.numero} de {mp.procedencia}"
            s.delete(mp)
            self.registro.apuntar(s, sesion, TipoOperacion.BAJA, "MateriaPrima", numero, descripcion)
            return Resultado(True, [M.M28.format(numero=numero)])
        return self.guardar(sesion, operacion)

    def buscar(self, sesion, criterio: str, valor: str) -> Resultado:
        r = self.comprobar(sesion)
        if not r.ok:
            return r
        valor = (valor or "").strip()
        with self.bd() as s:
            todas = s.scalars(select(MateriaPrima).order_by(MateriaPrima.fecha.desc(), MateriaPrima.numero.desc())).all()
            if criterio == "número":
                halladas = [m for m in todas if str(m.numero) == valor]
            elif criterio == "fecha":
                halladas = [m for m in todas if m.fecha.isoformat() == valor]
            else:
                halladas = [m for m in todas if V.sin_tildes(valor) in V.sin_tildes(m.procedencia)]
            fichas = [ficha(m) for m in halladas]
        return Resultado(True, [] if fichas else [M.M13], fichas)

    def consultar(self, sesion, numero: int) -> Resultado:
        r = self.comprobar_baja(sesion, numero)
        if r.ok and not r.datos["detalle"]:
            r.mensajes.append(M.M26.format(numero=numero))
        return r
