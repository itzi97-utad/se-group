# CoreBodega · Arquitectura que debe seguir el código generado

Sale del diseño de la Entrega 2 (clases de diseño de CoreBodega: una clase de control por
opción del menú) y de la vista de componentes de la Entrega 3. La IA **no elige otra**.

## Tecnología

| Pieza | Elección | Por qué |
|---|---|---|
| Lenguaje | Python 3.11 o superior | Orientado a objetos, legible y conocido por el equipo. |
| Web | Flask 3 con plantillas Jinja2, sin JavaScript obligatorio | Pantallas sencillas de formulario; se usa desde los PC de administración y de bodega por la red local. |
| Datos | SQLAlchemy 2 (ORM). SQLite en desarrollo y pruebas; PostgreSQL en producción (`DATABASE_URL`) | La misma aplicación sirve para las dos alternativas del TCO. |
| Contraseñas | `werkzeug.security` (`generate_password_hash`, `check_password_hash`) | Hash con sal; nunca en claro. |
| Pruebas de aceptación | `behave` con los `.feature` en español (`# language: es`) | Los criterios de aceptación **son** las pruebas. |
| Pruebas unitarias | `pytest` | Reglas de validación (DNI, códigos, rangos). |

Dependencias permitidas: `flask`, `sqlalchemy`, `behave`, `pytest`. Cualquier otra se
pide antes (ver `../AGENTS.md`).

## Capas

```
pantallas (Flask: rutas + plantillas)     ← solo formularios y mensajes
      │ llaman a
controles (una clase por opción del menú) ← reglas del negocio, validar, transacción
      │ usan
entidades (modelos SQLAlchemy)            ← MateriaPrima, DetalleMateriaPrima, Variedad,
      │                                      Empleado, RegistroOperacion
base de datos
```

* Las **pantallas** no contienen reglas: recogen los datos, llaman a un control y
  muestran lo que devuelve.
* Los **controles** son los de la Entrega 2, más los que hacen falta para el acceso, la
  instalación y las copias:

| Control | Operaciones mínimas | Historias |
|---|---|---|
| `ControlAcceso` | `iniciar_sesion(usuario, contraseña)`, `cerrar_sesion(sesion)`, `comprobar(sesion)` | HU-01.1, HU-01.2 |
| `ControlMateriaPrima` | `registrar_entrada(sesion, datos)`, `comprobar_baja(sesion, numero)`, `eliminar_entrada(sesion, numero)`, `buscar(sesion, criterio, valor)`, `consultar(sesion, numero)` | HU-06.1, 06.4, 06.5, 06.6 |
| `ControlDetalleMP` | `ingresar_detalle(sesion, numero, lineas)` | HU-06.2, 06.3 |
| `ControlEmpleado` | `alta(sesion, datos)`, `modificar(sesion, usuario, cambios)`, `comprobar_baja(sesion, usuario)`, `baja(sesion, usuario)`, `buscar(sesion, criterio, valor)` | HU-07.1 a 07.4 |
| `ControlRegistro` | `apuntar(...)` (lo llaman los demás controles), `consultar(sesion, filtro)` | HU-08.1, 08.2 |
| `ControlInstalacion` | `instalar(datos_admin)`, `cargar_variedades(texto_csv)` | HU-10.1, 10.2 |
| `ControlCopias` | `hacer_copia(ahora)`, `restaurar_ultima()` | HU-09.1 |

* Cada operación de un control devuelve un **Resultado** con `ok`, `mensajes` (lista de
  textos de `dominio.md`) y, si procede, `datos`. Los controles **no lanzan excepciones**
  hacia las pantallas por errores de validación.
* **Validar** (S-10): la pantalla muestra un resumen con dos botones, *Validar* y
  *Cancelar*. Solo *Validar* llama al control. *Cancelar* muestra el mensaje M14.
* Cada operación que guarda algo y su apunte del registro van en **una sola transacción**.
* La fecha de hoy y la hora actual se piden a un objeto `Reloj` que las pruebas pueden
  fijar (pasos «que hoy es…» y «que la hora actual es…»).

## Pantallas y rutas

| Ruta | Pantalla |
|---|---|
| `/entrar` | Inicio de sesión (pantalla de entrada). |
| `/` | Menú: MateriaPrima, Personal, Detalle Materia Prima, Registro de operaciones, Cerrar sesión. |
| `/materia-prima` | Buscar entradas; botones *Ingresar* y *Eliminar*. |
| `/materia-prima/nueva` → `/materia-prima/revisar` | Alta de entrada y su resumen para validar. |
| `/materia-prima/<n>` | Consulta de la entrada con su detalle (solo lectura). |
| `/materia-prima/<n>/eliminar` | Resumen para validar la eliminación. |
| `/detalle/<n>` | Introducir el detalle de la entrada `n` (varias líneas) y validarlo. |
| `/personal` | Buscar empleados; *Ingresar*, *Modificar*, *Eliminar*. |
| `/personal/nuevo`, `/personal/<usuario>`, `/personal/<usuario>/baja` | Alta, modificación y baja, cada una con su resumen para validar. |
| `/registro` | Registro de operaciones con filtros. Solo lectura. |
| `/salir` | Cerrar sesión y volver a `/entrar`. |

Atributos para las pruebas de pantalla: los mensajes van en elementos con
`class="mensaje"`; los botones, en `<button>` o `<a>` con `data-accion="..."`
(`ingresar`, `eliminar`, `modificar`, `introducir-detalle`, `validar`, `cancelar`).

## Órdenes de línea (instalación y copias)

```
flask --app corebodega instalar            # HU-10.1: pide los datos del primer administrador
flask --app corebodega cargar-variedades variedades.csv   # HU-10.2
flask --app corebodega copia               # HU-09.1: la lanza cron cada día a las 23:30
flask --app corebodega restaurar           # HU-09.1: restaura la última copia
```

## Estructura de carpetas

```
app/
  corebodega/
    __init__.py          crear_app(config)
    reloj.py
    modelos.py           entidades
    validacion.py        DNI, código de empresa, rangos…
    mensajes.py          los textos de dominio.md, por código
    controles/           un módulo por control
    pantallas/           rutas (blueprints) y templates/
    ordenes.py           órdenes de línea
  features/              copia de especificacion/features (no se edita)
    steps/               definiciones de los pasos
    environment.py       base de datos nueva en cada escenario
  tests/                 pytest
  requirements.txt
  README.md
```
