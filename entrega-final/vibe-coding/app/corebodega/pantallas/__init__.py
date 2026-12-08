"""Pantallas: recogen los datos, llaman a un control y muestran lo que devuelve (G8)."""
from functools import wraps

from flask import Blueprint, current_app, redirect, render_template, request, session, url_for

from .. import mensajes as M
from ..controles import Sesion

pantallas = Blueprint("pantallas", __name__)
CAMPOS_ENTRADA = ("fecha", "procedencia", "matrícula", "descripción")
CAMPOS_EMPLEADO = ("nombre", "apellidos", "DNI", "teléfono", "email", "código de empresa", "rol", "usuario", "contraseña")


def servicios():
    return current_app.extensions["servicios"]


def sesion_actual():
    if "empleado_id" not in session:
        return None
    return Sesion(session["empleado_id"], session["usuario"])


def con_sesion(vista):
    @wraps(vista)
    def envoltura(*args, **kwargs):
        r = servicios().acceso.comprobar(sesion_actual())
        if not r.ok:
            session.clear()
            return render_template("entrar.html", mensajes=r.mensajes), 401
        return vista(*args, **kwargs)
    return envoltura


def formulario(campos):
    return {c: request.form.get(c, "") for c in campos}


def revisar(titulo, datos, accion, volver):
    """Resumen antes de validar (S-10). Los datos se guardan hasta que se valida o se cancela."""
    session["pendiente"] = {"accion": accion, "datos": datos}
    visibles = {k: ("••••••••" if k == "contraseña" and v else v) for k, v in datos.items()} if isinstance(datos, dict) else datos
    return render_template("revisar.html", titulo=titulo, datos=visibles, volver=volver)


# ---------- acceso (HU-01.1, HU-01.2)
@pantallas.route("/entrar", methods=["GET", "POST"])
def entrar():
    if request.method == "GET":
        return render_template("entrar.html")
    r = servicios().acceso.iniciar_sesion(request.form.get("usuario"), request.form.get("contraseña"))
    if not r.ok:
        return render_template("entrar.html", mensajes=r.mensajes), 401
    session.clear()
    session.update(empleado_id=r.datos.empleado_id, usuario=r.datos.usuario)
    return redirect(url_for("pantallas.menu"))


@pantallas.route("/salir")
def salir():
    servicios().acceso.cerrar_sesion(sesion_actual())
    session.clear()
    return redirect(url_for("pantallas.entrar"))


@pantallas.route("/")
@con_sesion
def menu():
    return render_template("menu.html")


# ---------- validar o cancelar cualquier operación pendiente
@pantallas.route("/validar", methods=["POST"])
@con_sesion
def validar():
    pendiente = session.pop("pendiente", None)
    if pendiente is None or request.form.get("decision") != "validar":
        return render_template("menu.html", mensajes=servicios().materia_prima.cancelar().mensajes)
    s, d, sv = sesion_actual(), pendiente["datos"], servicios()
    acciones = {
        "registrar_entrada": lambda: sv.materia_prima.registrar_entrada(s, d),
        "eliminar_entrada": lambda: sv.materia_prima.eliminar_entrada(s, int(d["número"])),
        "ingresar_detalle": lambda: sv.detalle.ingresar_detalle(s, int(d["número"]), d["lineas"]),
        "alta_empleado": lambda: sv.empleado.alta(s, d),
        "modificar_empleado": lambda: sv.empleado.modificar(s, d.pop("_usuario"), d),
        "baja_empleado": lambda: sv.empleado.baja(s, d["usuario"]),
    }
    r = acciones[pendiente["accion"]]()
    return render_template("menu.html", mensajes=r.mensajes, error=not r.ok)


# ---------- MateriaPrima (HU-06.1, 06.4, 06.5, 06.6)
@pantallas.route("/materia-prima")
@con_sesion
def materia_prima():
    criterio, valor = request.args.get("criterio", "procedencia"), request.args.get("valor")
    r = servicios().materia_prima.buscar(sesion_actual(), criterio, valor or "")
    return render_template("materia_prima.html", entradas=r.datos, mensajes=r.mensajes if valor else [],
                           criterio=criterio, valor=valor or "")


@pantallas.route("/materia-prima/nueva", methods=["GET", "POST"])
@con_sesion
def nueva_entrada():
    if request.method == "GET":
        return render_template("entrada_form.html", campos=CAMPOS_ENTRADA)
    return revisar("Nueva entrada de uva", formulario(CAMPOS_ENTRADA), "registrar_entrada", url_for(".materia_prima"))


@pantallas.route("/materia-prima/<int:numero>")
@con_sesion
def entrada(numero):
    r = servicios().materia_prima.consultar(sesion_actual(), numero)
    return render_template("entrada.html", e=r.datos, mensajes=r.mensajes), (200 if r.ok else 404)


@pantallas.route("/materia-prima/<int:numero>/eliminar")
@con_sesion
def eliminar_entrada(numero):
    r = servicios().materia_prima.comprobar_baja(sesion_actual(), numero)
    if not r.ok:
        return render_template("menu.html", mensajes=r.mensajes, error=True), 404
    datos = {k: v for k, v in r.datos.items() if isinstance(v, str)}
    return revisar(f"Eliminar la entrada {numero}", datos, "eliminar_entrada", url_for(".entrada", numero=numero))


# ---------- Detalle Materia Prima (HU-06.2, 06.3)
@pantallas.route("/detalle/<int:numero>", methods=["GET", "POST"])
@con_sesion
def detalle(numero):
    if request.method == "GET":
        return render_template("detalle_form.html", numero=numero, filas=range(6))
    lineas = [{"variedad": v, "peso": p, "grado": g}
              for v, p, g in zip(request.form.getlist("variedad"), request.form.getlist("peso"), request.form.getlist("grado"))
              if v or p or g]
    return revisar(f"Detalle de la entrada {numero}", {"número": str(numero), "lineas": lineas}, "ingresar_detalle",
                   url_for(".detalle", numero=numero))


# ---------- Personal (HU-07.1 a 07.4)
@pantallas.route("/personal")
@con_sesion
def personal():
    criterio, valor = request.args.get("criterio", "nombre"), request.args.get("valor")
    r = servicios().empleado.buscar(sesion_actual(), criterio, valor or "")
    return render_template("personal.html", empleados=r.datos, mensajes=r.mensajes if valor else [],
                           criterio=criterio, valor=valor or "")


@pantallas.route("/personal/nuevo", methods=["GET", "POST"])
@con_sesion
def nuevo_empleado():
    if request.method == "GET":
        return render_template("empleado_form.html", campos=CAMPOS_EMPLEADO, e={})
    return revisar("Alta de empleado", formulario(CAMPOS_EMPLEADO), "alta_empleado", url_for(".personal"))


@pantallas.route("/personal/<usuario>", methods=["GET", "POST"])
@con_sesion
def empleado(usuario):
    if request.method == "GET":
        r = servicios().empleado.ver(sesion_actual(), usuario)
        return render_template("empleado_form.html", campos=CAMPOS_EMPLEADO, e=r.datos or {}, mensajes=r.mensajes)
    return revisar(f"Cambios en {usuario}", {**formulario(CAMPOS_EMPLEADO), "_usuario": usuario},
                   "modificar_empleado", url_for(".empleado", usuario=usuario))


@pantallas.route("/personal/<usuario>/baja")
@con_sesion
def baja_empleado(usuario):
    r = servicios().empleado.comprobar_baja(sesion_actual(), usuario)
    if not r.ok:
        return render_template("menu.html", mensajes=r.mensajes, error=True), 400
    return revisar(f"Dar de baja a {usuario}", r.datos, "baja_empleado", url_for(".personal"))


# ---------- Registro de operaciones (HU-08.2)
@pantallas.route("/registro")
@con_sesion
def registro():
    filtro = {k: request.args.get(k, "") for k in ("empleado", "desde", "hasta")}
    r = servicios().registro.consultar(sesion_actual(), filtro)
    return render_template("registro.html", apuntes=r.datos, mensajes=r.mensajes, filtro=filtro)


@pantallas.app_context_processor
def comunes():
    return {"usuario_actual": session.get("usuario"), "M": M}
