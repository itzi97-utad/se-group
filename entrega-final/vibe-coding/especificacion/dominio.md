# CoreBodega · Definición del dominio

Este documento fija **los datos, las reglas y los mensajes** de CoreBodega. Junto con
[`historias.yaml`](historias.yaml) y los ficheros de [`features/`](features/) es la
definición formal de la aplicación: si algo no está aquí ni en los `.feature`, **no se
inventa**; se pregunta (ver `../AGENTS.md`).

Sale de la Entrega 2 (modelo de dominio y diseño de CoreBodega), de los casos de uso
CU-20 a CU-26 y de los supuestos S-01 a S-17.

## 1. Glosario

| Término | Significado |
|---|---|
| Entrada de uva (MateriaPrima) | Un remolque de uva que llega a la bodega. Se identifica con un número correlativo. |
| Detalle (DetalleMateriaPrima) | Las líneas de una entrada: una por variedad, con su peso y su grado de azúcar. |
| Variedad | Tipo de uva (Tempranillo, Garnacha…). Cada una tiene un grado mínimo. |
| Grado | Grado de azúcar en grados Brix (°Bx), con un decimal. |
| Aceptada | Una línea está aceptada si su grado es **mayor o igual** que el mínimo de su variedad. Si no, esa uva va a abono. |
| Validar | Último paso de toda operación: el administrador revisa el resumen y confirma. Sin validar no se guarda nada (S-10). |
| Apunte | Una fila del registro de operaciones (RegistroOperacion). |
| Empleado | Persona de la bodega. Es también usuario del sistema (S-01). Rol `administrador` o `personal`. |

## 2. Entidades y reglas de validación

Los nombres entre paréntesis son los de los `.feature` (columna «campo» de las tablas).

### Variedad
| Atributo | Tipo | Reglas |
|---|---|---|
| nombre (`nombre`) | texto | Obligatorio, único sin distinguir mayúsculas, 2–40 caracteres. |
| gradoMinimo (`grado mínimo`) | decimal (1) | Obligatorio, entre 0 y 35. |

Las variedades no tienen opción en el menú del encargo: se cargan desde un fichero CSV al
instalar (S-17, HU-10.2) y se pueden volver a cargar para actualizar los mínimos.

### MateriaPrima (entrada de uva)
| Atributo | Tipo | Reglas |
|---|---|---|
| numero | entero | Lo asigna el sistema: el mayor usado hasta ahora + 1. **No se reutiliza** aunque se elimine una entrada. |
| fecha (`fecha`) | fecha `AAAA-MM-DD` | Obligatoria. No puede ser posterior a hoy. |
| procedencia (`procedencia`) | texto | Obligatoria, 2–100 caracteres (finca o viticultor). |
| matriculaRemolque (`matrícula`) | texto | Obligatoria, 4–12 caracteres; se guarda en mayúsculas y sin espacios. |
| descripcion (`descripción`) | texto | Opcional, hasta 255 caracteres. |
| /pesoTotal, /pesoAceptado, /pesoAbono | decimal | Calculados a partir del detalle. |

Una entrada **no se puede modificar** (enunciado, p. 5). Solo se puede eliminar (HU-06.5).

### DetalleMateriaPrima (línea)
| Atributo | Tipo | Reglas |
|---|---|---|
| variedad (`variedad`) | Variedad | Obligatoria; tiene que existir en el catálogo. |
| pesoKg (`peso`) | decimal (1) | Obligatorio, mayor que 0 y como mucho 40 000. |
| gradoAzucar (`grado`) | decimal (1) | Obligatorio, entre 0 y 35. |
| aceptada | sí / no | La calcula el sistema al validar: `grado >= variedad.gradoMinimo`. |

* El detalle se introduce **de una vez** y, una vez validado, no se puede modificar ni
  ampliar (S-16). Si una línea no es válida, no se guarda ninguna.
* Una misma variedad puede aparecer en varias líneas de una entrada (por ejemplo, dos
  parcelas distintas en el mismo remolque).

### Empleado
| Atributo | Tipo | Reglas |
|---|---|---|
| nombre (`nombre`) | texto | Obligatorio, 2–60 caracteres. |
| apellidos (`apellidos`) | texto | Obligatorio, 2–80 caracteres. |
| dni (`DNI`) | texto | Obligatorio, único. 8 cifras y la letra de control correcta (tabla `TRWAGMYFPDXBNJZSQVHLCKE`, resto de dividir entre 23). Se guarda en mayúsculas. |
| telefono (`teléfono`) | texto | Opcional. 9 cifras. |
| email (`email`) | texto | Opcional. Formato `algo@dominio.ext`. |
| codigoEmpresa (`código de empresa`) | texto | Obligatorio, único. `VA` y 4 cifras (por ejemplo, `VA0007`). |
| rol (`rol`) | `administrador` \| `personal` | Obligatorio. |
| usuario (`usuario`) | texto | Obligatorio, único. 3–20 caracteres: minúsculas, cifras, punto o guion bajo. |
| contraseña (`contraseña`) | texto | Obligatoria en el alta, al menos 8 caracteres. **Solo se guarda su hash** (bcrypt, scrypt o PBKDF2). En la modificación, si se deja vacía, no cambia. |
| activo | sí / no | `sí` al dar de alta. La baja lo pone a `no` (S-04). No se borran empleados. |

* Un administrador no puede darse de baja a sí mismo (S-14).
* Solo pueden entrar en CoreBodega los empleados **activos** con rol `administrador` (S-11).

### RegistroOperacion (apunte)
| Atributo | Tipo | Reglas |
|---|---|---|
| fechaHora | fecha y hora | La del servidor al validar. |
| empleado | Empleado | El de la sesión. |
| tipo | `ALTA` \| `MODIFICACION` \| `BAJA` | Según la operación. |
| entidad | `MateriaPrima` \| `DetalleMateriaPrima` \| `Empleado` | Lo que se ha tocado. |
| idEntidad | entero | Número de la entrada o id del empleado. |
| descripcion | texto | Resumen legible: «Entrada 12 de Finca El Soto», «Detalle de la entrada 12 (3 líneas)». |

* Se guarda **en la misma transacción** que la operación: si falla el apunte, la operación
  no se hace (CU-26, flujo 2a).
* La aplicación no ofrece ninguna forma de modificar ni borrar apuntes.
* Qué operación deja qué apunte:

| Operación | tipo | entidad | idEntidad |
|---|---|---|---|
| Registrar entrada (HU-06.1) | ALTA | MateriaPrima | número de la entrada |
| Registrar detalle (HU-06.2) | ALTA | DetalleMateriaPrima | número de la entrada |
| Eliminar entrada (HU-06.5) | BAJA | MateriaPrima | número de la entrada |
| Alta de empleado (HU-07.1) | ALTA | Empleado | id del empleado |
| Modificar empleado (HU-07.2) | MODIFICACION | Empleado | id del empleado |
| Baja de empleado (HU-07.3) | BAJA | Empleado | id del empleado |

La instalación (HU-10.1) y la carga de variedades (HU-10.2) se hacen por línea de órdenes,
antes de que exista una sesión, y no dejan apunte.

## 3. Mensajes

Los `.feature` comprueban estos textos **literalmente**. `{x}` se sustituye por el valor.

| Código | Mensaje | Cuándo |
|---|---|---|
| M01 | `Usuario o contraseña incorrectos` | Credenciales que no casan (no se dice cuál falla). |
| M02 | `El usuario está dado de baja` | Empleado inactivo con la contraseña correcta. |
| M03 | `CoreBodega solo es para administradores` | Empleado activo con rol `personal`. |
| M04 | `Debes iniciar sesión` | Cualquier pantalla u operación sin sesión. |
| M05 | `Falta el dato: {campo}` | Campo obligatorio vacío. `{campo}` es el nombre de la columna del `.feature`. |
| M06 | `La fecha no puede ser posterior a hoy` | |
| M07 | `El peso tiene que ser mayor que 0 y como mucho 40000 kg` | |
| M08 | `El grado tiene que estar entre 0 y 35` | Grado de una línea o grado mínimo de una variedad. |
| M09 | `La variedad {nombre} no existe` | |
| M10 | `La entrada {numero} no existe` | |
| M11 | `La entrada {numero} ya tiene detalle y no se puede modificar` | |
| M12 | `Hay uva que no llega al grado mínimo: va a abono` | Al validar un detalle con alguna línea no aceptada. |
| M13 | `No hay coincidencias` | Búsquedas y registro sin resultados. |
| M14 | `Operación cancelada: no se ha guardado nada` | Al no validar (cancelar). |
| M15 | `Ya existe un empleado con ese {campo}` | `{campo}` es `DNI`, `usuario` o `código de empresa`. |
| M16 | `El DNI no es válido` | |
| M17 | `El código de empresa no es válido` | |
| M18 | `La contraseña tiene que tener al menos 8 caracteres` | |
| M19 | `No puedes darte de baja a ti mismo` | |
| M20 | `La instalación ya está hecha: ya hay un administrador` | |
| M21 | `Línea {n} del fichero: {motivo}` | Carga de variedades; `{motivo}` es uno de los mensajes anteriores. |
| M22 | `El teléfono no es válido` | |
| M23 | `El email no es válido` | |
| M24 | `La matrícula no es válida` | |
| M25 | `El usuario no es válido` | |
| M26 | `La entrada {numero} no tiene detalle todavía` | Al consultar una entrada sin líneas. |
| M27 | `Entrada {numero} guardada` | Confirmación tras validar el alta de una entrada. |
| M28 | `Entrada {numero} eliminada` | |
| M29 | `Empleado {usuario} guardado` | Alta o modificación. |
| M30 | `Empleado {usuario} dado de baja` | |
| M31 | `La variedad {nombre} está repetida` | Carga de variedades: el mismo nombre dos veces en el fichero. |
| M32 | `No se ha podido guardar la operación` | Error al guardar (por ejemplo, si falla el apunte del registro). Nada queda guardado. |
| M33 | `La fecha no es válida` | La fecha no tiene el formato `AAAA-MM-DD`. |

Si hay varios errores a la vez, se muestran todos, en el orden de los campos.

## 3 bis. Orden de los listados

| Listado | Orden |
|---|---|
| Búsqueda de entradas (HU-06.4) | Fecha descendente y, a igual fecha, número descendente. |
| Búsqueda de empleados (HU-07.4) | Nombre y apellidos, alfabético, sin tener en cuenta tildes. |
| Registro de operaciones (HU-08.2) | Fecha y hora descendente. |
| Variedades (HU-10.2) | Nombre, alfabético. |
| Detalle de una entrada | En el orden en que se introdujeron las líneas. |

Las búsquedas de texto (procedencia, nombre y apellidos) no distinguen mayúsculas ni
tildes y encuentran también parte de una palabra. Las de número, fecha, DNI y código de
empresa son exactas (sin distinguir mayúsculas).

## 3 ter. Fichero de variedades

CSV en UTF-8 con `;` como separador y una cabecera `nombre;grado_minimo`. El grado admite
coma o punto decimal. La carga es **todo o nada**: si alguna línea falla, no se carga
ninguna y se listan todas las líneas con error (M21). Si una variedad ya existe (sin
distinguir mayúsculas), se actualiza su grado mínimo y se conserva el nombre que tenía.

## 4. Menú

Tras iniciar sesión, el menú tiene, en este orden, las opciones del encargo:
**MateriaPrima**, **Personal**, **Detalle Materia Prima**. Además, **Registro de
operaciones** (HU-08.2) y **Cerrar sesión**.

## 5. Supuestos

S-01 a S-13 están en la Entrega 2 (NN-AM-002, apartado 4.3). Para construir CoreBodega
hemos añadido:

| Código | Supuesto |
|---|---|
| S-14 | Un administrador no puede darse de baja a sí mismo; así siempre queda al menos uno activo. |
| S-15 | Rangos de validación: peso de 0 a 40 000 kg por línea (un remolque grande) y grado de 0 a 35 °Bx. |
| S-16 | El detalle de una entrada se introduce de una vez y, validado, no se modifica ni se amplía. Si está mal, se elimina la entrada y se vuelve a registrar. |
| S-17 | Los grados mínimos se expresan en grados Brix y los da la bodega en un fichero al instalar. |

Están pendientes de confirmar con el cliente en la próxima reunión.
