"""Definiciones de los pasos. Los «Dado» preparan datos; los «Cuando» llaman a los
controles o a las pantallas; los «Entonces» comprueban. Sin reglas de negocio (G6)."""
from datetime import datetime, timedelta

from behave import given, step, then, when
from sqlalchemy import text
from werkzeug.security import check_password_hash, generate_password_hash

from corebodega.controles.materia_prima import ficha as ficha_entrada
from corebodega.modelos import (Contador, DetalleMateriaPrima, Empleado, MateriaPrima, RegistroOperacion,
                                TipoOperacion, Variedad)

RUTAS_MENU = {"MateriaPrima": "/materia-prima", "Personal": "/personal",
              "Detalle Materia Prima": "/materia-prima", "Registro de operaciones": "/registro"}


# ------------------------------------------------------------------ utilidades
def vertical(tabla) -> dict:
    """Tabla | campo | valor | → diccionario."""
    return {fila["campo"]: fila["valor"] for fila in tabla}


def filas(tabla) -> list[dict]:
    return [{k: fila[k] for k in tabla.headings} for fila in tabla]


def bd(context):
    return context.sv.bd


def entrar_web(context, usuario):
    context.web.get("/salir")
    context.web.post("/entrar", data={"usuario": usuario, "contraseña": context.claves[usuario]})


def resultado(context, r):
    context.resultado = r
    return r


def pendiente(context, abrir, accion):
    """Abre la pantalla de la operación (exige sesión) y deja la acción para validar."""
    r = resultado(context, abrir())
    context.pendiente = accion if r.ok else None


def entrada_de(context, numero) -> dict:
    with bd(context)() as s:
        return ficha_entrada(s.get(MateriaPrima, numero))


# ------------------------------------------------------------------ Dado
@given('que hoy es "{fecha}"')
def hoy_es(context, fecha):
    context.sv.reloj.fijar(datetime.fromisoformat(fecha).replace(hour=10))


@given('que la hora actual es "{momento}"')
def hora_actual(context, momento):
    context.sv.reloj.fijar(datetime.fromisoformat(momento))


@given("que existen los empleados:")
def existen_empleados(context):
    with bd(context).begin() as s:
        for f in context.table:
            context.claves[f["usuario"]] = f["contraseña"]
            s.add(Empleado(usuario=f["usuario"], hash_contrasena=generate_password_hash(f["contraseña"]),
                           nombre=f["nombre"], apellidos=f["apellidos"], dni=f["DNI"],
                           codigo_empresa=f["código de empresa"], rol=f["rol"], activo=f["activo"] == "sí"))


@given("que no hay ningún empleado")
def sin_empleados(context):
    with bd(context)() as s:
        assert s.query(Empleado).count() == 0


@given("que existen las variedades:")
def existen_variedades(context):
    with bd(context).begin() as s:
        for f in context.table:
            s.add(Variedad(nombre=f["nombre"], grado_minimo=float(f["grado mínimo"])))


@given("que existen las entradas de uva:")
def existen_entradas(context):
    with bd(context).begin() as s:
        for f in context.table:
            s.add(MateriaPrima(numero=int(f["número"]), fecha=datetime.fromisoformat(f["fecha"]).date(),
                               procedencia=f["procedencia"], matricula_remolque=f["matrícula"],
                               descripcion=f["descripción"]))
        mayor = max(int(f["número"]) for f in context.table)
        s.merge(Contador(nombre="materia_prima", valor=mayor))


@given("que la entrada {numero:d} tiene el detalle:")
def entrada_con_detalle(context, numero):
    with bd(context).begin() as s:
        mp = s.get(MateriaPrima, numero)
        for f in context.table:
            variedad = s.query(Variedad).filter_by(nombre=f["variedad"]).one()
            mp.anadir_detalle(variedad, float(f["peso"]), float(f["grado"]))


@given("que el registro de operaciones tiene los apuntes:")
def existen_apuntes(context):
    with bd(context).begin() as s:
        for f in context.table:
            empleado = s.query(Empleado).filter_by(usuario=f["usuario"]).one()
            s.add(RegistroOperacion(fecha_hora=datetime.fromisoformat(f["fecha y hora"]), empleado=empleado,
                                    tipo=TipoOperacion(f["tipo"]), entidad=f["entidad"], id_entidad=int(f["número"])))


@given('que he iniciado sesión como "{usuario}"')
def sesion_iniciada(context, usuario):
    r = context.sv.acceso.iniciar_sesion(usuario, context.claves[usuario])
    assert r.ok, r.mensajes
    context.sesion = r.datos
    entrar_web(context, usuario)


@given("que no he iniciado sesión")
def sin_sesion(context):
    context.sesion = None
    context.web.get("/salir")


@given("que he cerrado la sesión")
def sesion_cerrada(context):
    cierro_sesion(context)


@given("que he registrado una entrada de uva")
def entrada_registrada(context):
    r = context.sv.materia_prima.registrar_entrada(
        context.sesion, {"fecha": context.sv.reloj.hoy().isoformat(), "procedencia": "Finca El Soto", "matrícula": "1234BCD"})
    assert r.ok, r.mensajes


@given("que he eliminado la entrada {numero:d}")
def entrada_eliminada(context, numero):
    assert context.sv.materia_prima.eliminar_entrada(context.sesion, numero).ok


@given('que he dado de baja al empleado "{usuario}"')
def empleado_de_baja(context, usuario):
    assert context.sv.empleado.baja(context.sesion, usuario).ok


@given("que el registro de operaciones no se puede guardar")
def registro_roto(context):
    with context.sv.motor.begin() as con:
        con.execute(text("DROP TABLE registro_operacion"))


@given("que he hecho una copia de seguridad")
def copia_hecha(context):
    context.sv.copias.hacer_copia()


@given("que se ha eliminado la entrada {numero:d}")
def entrada_borrada(context, numero):
    with bd(context).begin() as s:
        s.delete(s.get(MateriaPrima, numero))


@given("que hay {n:d} copias de seguridad de días anteriores")
def copias_anteriores(context, n):
    context.sv.copias.carpeta.mkdir(parents=True, exist_ok=True)
    inicio = context.sv.reloj.ahora() - timedelta(days=n)
    for i in range(n):
        (context.sv.copias.carpeta / f"corebodega-{inicio + timedelta(days=i):%Y%m%d-%H%M}.db").write_bytes(b"")
    context.copia_mas_antigua = context.sv.copias.copias()[0]


# ------------------------------------------------------------------ Cuando
@when('inicio sesión con el usuario "{usuario}" y la contraseña "{contrasena}"')
def inicio_sesion(context, usuario, contrasena):
    r = resultado(context, context.sv.acceso.iniciar_sesion(usuario, contrasena))
    context.sesion = r.datos if r.ok else None
    respuesta = context.web.post("/entrar", data={"usuario": usuario, "contraseña": contrasena}, follow_redirects=True)
    context.html = respuesta.get_data(as_text=True)


@when('inicio sesión con el usuario "{usuario}" y la contraseña ""')
def inicio_sesion_sin_clave(context, usuario):
    inicio_sesion(context, usuario, "")


@step("cierro la sesión")
def cierro_sesion(context):
    resultado(context, context.sv.acceso.cerrar_sesion(context.sesion))
    context.html = context.web.get("/salir", follow_redirects=True).get_data(as_text=True)


@when('abro la opción "{opcion}" del menú')
def abro_opcion(context, opcion):
    context.html = context.web.get(RUTAS_MENU[opcion], follow_redirects=True).get_data(as_text=True)
    context.resultado = None


@step("introduzco una entrada de uva con:")
def introduzco_entrada(context):
    datos = vertical(context.table)
    pendiente(context, lambda: context.sv.materia_prima.abrir(context.sesion),
              lambda: context.sv.materia_prima.registrar_entrada(context.sesion, datos))


@step("introduzco el detalle de la entrada {numero:d}:")
def introduzco_detalle(context, numero):
    lineas = filas(context.table)
    pendiente(context, lambda: context.sv.detalle.abrir(context.sesion),
              lambda: context.sv.detalle.ingresar_detalle(context.sesion, numero, lineas))


@step("pido eliminar la entrada {numero:d}")
def pido_eliminar(context, numero):
    pendiente(context, lambda: context.sv.materia_prima.comprobar_baja(context.sesion, numero),
              lambda: context.sv.materia_prima.eliminar_entrada(context.sesion, numero))


@step("introduzco el alta de un empleado con:")
def introduzco_alta(context):
    datos = vertical(context.table)
    pendiente(context, lambda: context.sv.empleado.abrir(context.sesion),
              lambda: context.sv.empleado.alta(context.sesion, datos))


@step('introduzco estos cambios en el empleado "{usuario}":')
def introduzco_cambios(context, usuario):
    cambios = vertical(context.table)
    pendiente(context, lambda: context.sv.empleado.abrir(context.sesion),
              lambda: context.sv.empleado.modificar(context.sesion, usuario, cambios))


@step('pido dar de baja al empleado "{usuario}"')
def pido_baja(context, usuario):
    pendiente(context, lambda: context.sv.empleado.comprobar_baja(context.sesion, usuario),
              lambda: context.sv.empleado.baja(context.sesion, usuario))


@step("valido la operación")
def valido(context):
    if context.pendiente is not None:
        resultado(context, context.pendiente())
        context.pendiente = None


@step("cancelo la operación")
def cancelo(context):
    context.pendiente = None
    resultado(context, context.sv.materia_prima.cancelar())


@when('busco entradas de uva por {criterio} "{valor}"')
def busco_entradas(context, criterio, valor):
    resultado(context, context.sv.materia_prima.buscar(context.sesion, criterio, valor))


@when("consulto la entrada {numero:d}")
def consulto_entrada(context, numero):
    resultado(context, context.sv.materia_prima.consultar(context.sesion, numero))
    context.html = context.web.get(f"/materia-prima/{numero}").get_data(as_text=True)


@when('busco empleados por {criterio} "{valor}"')
def busco_empleados(context, criterio, valor):
    resultado(context, context.sv.empleado.buscar(context.sesion, criterio, valor))


@when("consulto el registro de operaciones")
def consulto_registro(context):
    resultado(context, context.sv.registro.consultar(context.sesion))


@when("consulto el registro de operaciones con el filtro:")
def consulto_registro_filtrado(context):
    resultado(context, context.sv.registro.consultar(context.sesion, vertical(context.table)))


@when("instalo el sistema con el administrador:")
def instalo(context):
    datos = vertical(context.table)
    context.claves[datos["usuario"]] = datos["contraseña"]
    resultado(context, context.sv.instalacion.instalar(datos))


@when("cargo el fichero de variedades:")
def cargo_variedades(context):
    resultado(context, context.sv.instalacion.cargar_variedades(context.text))


@when("hago una copia de seguridad")
def hago_copia(context):
    resultado(context, context.sv.copias.hacer_copia())


@when("restauro la última copia de seguridad")
def restauro(context):
    resultado(context, context.sv.copias.restaurar_ultima())


# ------------------------------------------------------------------ Entonces: mensajes y pantallas
@then('veo el mensaje "{mensaje}"')
def veo_mensaje(context, mensaje):
    vistos = context.resultado.mensajes if context.resultado else []
    if context.resultado is None or (not vistos and hasattr(context, "html")):
        assert mensaje in context.html, f"No aparece «{mensaje}» en la pantalla"
    else:
        assert mensaje in vistos, f"Esperaba «{mensaje}» y hay {vistos}"


@then('no veo el mensaje "{mensaje}"')
def no_veo_mensaje(context, mensaje):
    assert mensaje not in context.resultado.mensajes


@then("veo los mensajes:")
def veo_mensajes(context):
    esperados = [f["mensaje"] for f in context.table]
    assert context.resultado.mensajes == esperados, context.resultado.mensajes


@then("veo un mensaje de error")
def veo_error(context):
    assert not context.resultado.ok and context.resultado.mensajes


@then("no tengo ninguna sesión abierta")
def sin_sesion_abierta(context):
    assert context.sesion is None or context.sesion.cerrada
    assert 'data-pantalla="entrar"' in context.web.get("/", follow_redirects=True).get_data(as_text=True)


@then("se abre el menú de CoreBodega con las opciones:")
def menu_con_opciones(context):
    import re
    opciones = re.findall(r'class="opcion-menu"[^>]*>([^<]+)<', context.html)
    assert opciones == [f["opción"] for f in context.table], opciones


@then("veo la pantalla de entrada")
def pantalla_entrada(context):
    assert 'data-pantalla="entrar"' in context.html


@then("la pantalla no permite modificar la entrada")
def entrada_solo_lectura(context):
    assert "<input" not in context.html and 'data-accion="modificar"' not in context.html


@then("la pantalla ofrece introducir el detalle")
def ofrece_detalle(context):
    assert 'data-accion="introducir-detalle"' in context.html


@then("la pantalla no ofrece modificar ni borrar apuntes")
def registro_solo_lectura(context):
    assert 'data-accion="modificar"' not in context.html and 'data-accion="eliminar"' not in context.html
    assert 'data-pantalla="entrar"' not in context.html


@then('puedo iniciar sesión con el usuario "{usuario}" y la contraseña "{contrasena}"')
def puedo_entrar(context, usuario, contrasena):
    assert context.sv.acceso.iniciar_sesion(usuario, contrasena).ok


# ------------------------------------------------------------------ Entonces: entradas de uva
@then("existen las entradas de uva:")
def comprobar_entradas(context):
    with bd(context)() as s:
        reales = [{k: ficha_entrada(m)[k] for k in context.table.headings}
                  for m in s.query(MateriaPrima).order_by(MateriaPrima.numero)]
    assert reales == filas(context.table), reales


@then("hay {n:d} entradas de uva")
def numero_entradas(context, n):
    with bd(context)() as s:
        assert s.query(MateriaPrima).count() == n


@then("veo {n:d} entradas de uva")
def veo_n_entradas(context, n):
    assert len(context.resultado.datos) == n


@then("veo las entradas de uva:")
def veo_entradas(context):
    vistas = [{k: e[k] for k in context.table.headings} for e in context.resultado.datos]
    assert vistas == filas(context.table), vistas


@then("veo la entrada:")
def veo_entrada(context):
    for campo, valor in vertical(context.table).items():
        assert context.resultado.datos[campo] == valor, (campo, context.resultado.datos[campo])


@then("el detalle de la entrada {numero:d} es:")
def detalle_es(context, numero):
    assert entrada_de(context, numero)["detalle"] == filas(context.table), entrada_de(context, numero)["detalle"]


@then("el detalle de la entrada {numero:d} tiene {n:d} líneas")
def detalle_tiene(context, numero, n):
    assert len(entrada_de(context, numero)["detalle"]) == n


@then("la entrada {numero:d} no tiene detalle")
def sin_detalle(context, numero):
    assert entrada_de(context, numero)["detalle"] == []


@then("no queda detalle de la entrada {numero:d}")
def detalle_borrado(context, numero):
    with bd(context)() as s:
        assert s.query(DetalleMateriaPrima).filter_by(numero_mp=numero).count() == 0


@then("los pesos de la entrada {numero:d} son:")
def pesos(context, numero):
    e = entrada_de(context, numero)
    assert {k: e[k] for k in ("total", "aceptado", "abono")} == filas(context.table)[0], e


# ------------------------------------------------------------------ Entonces: empleados
@then('el empleado "{usuario}" tiene:')
def empleado_tiene(context, usuario):
    r = context.sv.empleado.ver(context.sesion, usuario) if context.sesion else None
    if r is None or not r.ok:
        from corebodega.controles.empleado import ficha
        with bd(context)() as s:
            datos = ficha(s.query(Empleado).filter_by(usuario=usuario).one())
    else:
        datos = r.datos
    for campo, valor in vertical(context.table).items():
        assert datos[campo] == valor, (campo, datos[campo])


@then("hay {n:d} empleados")
def numero_empleados(context, n):
    with bd(context)() as s:
        assert s.query(Empleado).count() == n


@then("veo los empleados:")
def veo_empleados(context):
    vistos = [{k: e[k] for k in context.table.headings} for e in context.resultado.datos]
    assert vistos == filas(context.table), vistos


@then('la contraseña de "{usuario}" no está guardada en claro')
def sin_clave_en_claro(context, usuario):
    with bd(context)() as s:
        e = s.query(Empleado).filter_by(usuario=usuario).one()
        claves = {context.claves.get(usuario), "Racimo2026", "NuevaClave27"}
        assert e.hash_contrasena not in claves and ":" in e.hash_contrasena


@then('la contraseña de "{usuario}" es "{contrasena}"')
def clave_es(context, usuario, contrasena):
    with bd(context)() as s:
        assert check_password_hash(s.query(Empleado).filter_by(usuario=usuario).one().hash_contrasena, contrasena)


# ------------------------------------------------------------------ Entonces: registro de operaciones
def apuntes(context) -> list[dict]:
    with bd(context)() as s:
        return [{"usuario": a.empleado.usuario, "tipo": a.tipo.value, "entidad": a.entidad,
                 "número": str(a.id_entidad), "descripción": a.descripcion, "fecha_hora": a.fecha_hora}
                for a in s.query(RegistroOperacion).order_by(RegistroOperacion.id)]


def recorte(lista, columnas):
    return [{k: a[k] for k in columnas} for a in lista]


@then("los últimos apuntes del registro de operaciones son:")
def ultimos_apuntes(context):
    esperados = filas(context.table)
    assert recorte(apuntes(context)[-len(esperados):], context.table.headings) == esperados, apuntes(context)


@then("el registro de operaciones contiene los apuntes:")
def todos_los_apuntes(context):
    assert recorte(apuntes(context), context.table.headings) == filas(context.table), apuntes(context)


@then("el registro de operaciones tiene {n:d} apuntes")
def numero_apuntes(context, n):
    assert len(apuntes(context)) == n


@then("el último apunte del registro de operaciones tiene:")
def ultimo_apunte(context):
    ultimo = apuntes(context)[-1]
    for campo, valor in vertical(context.table).items():
        assert ultimo[campo] == valor, (campo, ultimo[campo])


@then("el último apunte del registro de operaciones tiene la fecha de hoy")
def ultimo_apunte_hoy(context):
    assert apuntes(context)[-1]["fecha_hora"].date() == context.sv.reloj.hoy()


@then("veo los apuntes:")
def veo_apuntes(context):
    vistos = recorte(context.resultado.datos, context.table.headings)
    assert vistos == filas(context.table), vistos


# ------------------------------------------------------------------ Entonces: variedades y copias
@then("existen las variedades:")
def comprobar_variedades(context):
    with bd(context)() as s:
        reales = [{"nombre": v.nombre, "grado mínimo": f"{v.grado_minimo:.1f}"}
                  for v in s.query(Variedad).order_by(Variedad.nombre)]
    assert reales == filas(context.table), reales


@then("hay {n:d} variedades")
def numero_variedades(context, n):
    with bd(context)() as s:
        assert s.query(Variedad).count() == n


@then('existe la copia "{nombre}"')
def existe_copia(context, nombre):
    assert (context.sv.copias.carpeta / nombre).exists(), context.sv.copias.copias()


@then("hay {n:d} copias de seguridad")
def numero_copias(context, n):
    assert len(context.sv.copias.copias()) == n


@then("la copia más antigua se ha borrado")
def copia_antigua_borrada(context):
    assert not context.copia_mas_antigua.exists()
