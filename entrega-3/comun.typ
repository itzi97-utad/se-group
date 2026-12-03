// Piezas compartidas por el documento y las diapositivas de la Entrega 3.
#import "/templates/lib.typ": *
#import "/templates/neuranet-report.typ": timeline

// ---------------- Esquemas sencillos ----------------
#let caja(cuerpo, color: petroleo, size: 9pt) = block(width: 100%, fill: niebla, inset: 7pt,
  stroke: (top: 3pt + color), align(center, { set par(justify: false, leading: 0.45em); text(size: size, cuerpo) }))
#let flecha(size: 9pt) = align(center + horizon, text(size: size * 1.4, fill: brasa)[→])

#let flujo(pasos, size: 9pt) = {
  let celdas = ()
  for (i, p) in pasos.enumerate() {
    if i > 0 { celdas.push(flecha(size: size)) }
    celdas.push(caja(p.at(0), color: p.at(1, default: petroleo), size: size))
  }
  grid(columns: range(celdas.len()).map(i => if calc.even(i) { 1fr } else { auto }), column-gutter: 3pt, align: horizon, ..celdas)
}

// ---------------- Modelo Vendimia ----------------
#let ciclo(size: 8.5pt) = {
  flujo(size: size, (
    ([*1. Definir* \ qué se quiere y cómo se comprueba], sinapsis),
    ([*2. Diseñar* \ cómo se va a hacer], sinapsis),
    ([*3. Generar* \ la IA programa en una rama], sinapsis),
    ([*4. Probar* \ pruebas y revisión], sinapsis),
    ([*5. Entregar* \ el cliente lo usa y opina], sinapsis),
  ))
  v(4pt)
  grid(columns: (1fr, 1fr, 1fr), column-gutter: 6pt,
    caja(size: size, color: brasa)[*Puerta 1* (tras definir) \ ¿Es esto lo que quiere el cliente?],
    caja(size: size, color: brasa)[*Puerta 2* (tras diseñar) \ ¿Encaja en la arquitectura?],
    caja(size: size, color: brasa)[*Puerta 3* (tras probar) \ ¿Cumple todos los criterios?])
}

#let etapas = (
  ([0. Preparar (una vez)], [Entender el negocio, acordar la visión, listar casos de uso, fijar la arquitectura y crear el backlog.], [Visión, casos de uso, arquitectura, backlog]),
  ([1. Definir], [Se toma la historia más prioritaria y se escriben sus criterios de aceptación.], [Historia con criterios en Gherkin]),
  ([2. Diseñar], [Se decide qué clases y pantallas cambian. Solo se dibuja lo que ayuda a decidir.], [Plan breve y, si hace falta, UML]),
  ([3. Generar], [La IA escribe código y pruebas a partir de los criterios y el plan, siguiendo reglas escritas.], [Código y pruebas en una rama]),
  ([4. Probar], [Se pasan las pruebas y revisa el código una persona que no lo ha generado.], [Resultado de pruebas y revisión]),
  ([5. Entregar], [Se instala y el cliente lo usa. Lo que diga vuelve al backlog.], [Versión entregada y notas]),
)

#let roles = (
  ([Responsable de producto], [Itziar], [Habla con el cliente, ordena el backlog y firma la puerta 1.]),
  ([Responsable de especificación], [Samuel], [Escribe historias y criterios de aceptación con el cliente.]),
  ([Responsable de arquitectura], [Javier], [Cuida el diseño y firma la puerta 2.]),
  ([Responsable de IA y calidad], [Diego], [Prepara las reglas de la IA, las pruebas y firma la puerta 3. Si él ha generado el código, la firma Javier.]),
)

#let elementos = (
  ([Tablero], [Una columna por etapa. Como máximo 2 historias a la vez entre Generar y Probar: lo que limita no es programar, es revisar.]),
  ([Criterios de aceptación], [Son el contrato: la IA programa contra ellos y las pruebas salen de ellos.]),
  ([Puertas], [Tres decisiones que siempre toma una persona. Sin aprobación, la historia no avanza.]),
  ([Reglas de la IA], [Un fichero en el repositorio: estilo, arquitectura, qué no puede tocar. No se le dan datos reales del cliente.]),
  ([Historial], [Cada etapa guarda su resultado en git: se sabe qué se pidió, qué se generó y quién lo aprobó.]),
  ([Ritmo], [Cada historia debe caber en una semana. Una reunión semanal con demostración.]),
)

#let ventajas = (
  [Se entrega pronto y en partes pequeñas: los errores salen antes.],
  [El cliente puede cambiar prioridades sin rehacer un plan entero.],
  [La IA acelera la programación sin quitar el control a las personas.],
  [Deja una definición escrita del producto, útil para modificarlo en el futuro.],
)
#let inconvenientes = (
  [Escribir buenos criterios cuesta tiempo y práctica.],
  [Revisar código generado cansa y puede volverse un trámite.],
  [Depende de una herramienta de IA externa y de su precio.],
  [Es difícil dar al principio un plazo y un coste cerrados.],
  [Necesita un cliente disponible a menudo, algo que hay que pactar.],
)

#let comparacion = (
  ([Cascada], [No espera al final para enseñar el producto y admite cambios.], [Menos previsible en plazo y coste.]),
  ([Espiral], [Más ligero: no hace un análisis de riesgos completo en cada vuelta.], [Controla peor los riesgos grandes.]),
  ([PUD], [Menos documentos: solo los que se usan para decidir o comprobar.], [Menos trazabilidad de análisis y diseño.]),
  ([Scrum], [No obliga a trabajar en sprints; las puertas definen cuándo algo está bien.], [Menos marcado el ritmo y la mejora del equipo.]),
  ([Kanban], [Añade etapas, roles y controles propios para trabajar con IA.], [Más pesado que un tablero Kanban solo.]),
)

// ---------------- Backlog ----------------
#let epicas = (
  ("EP-01", "Acceso de usuarios", "Entrar en cada programa con usuario y contraseña y según el tipo de usuario.", "CU-01, CU-20", "Imprescindible", "S"),
  ("EP-02", "Catálogo de productos", "Dar de alta y modificar los vinos, confirmando los cambios.", "CU-02", "Imprescindible", "S"),
  ("EP-03", "Clientes", "Alta, modificación, baja y búsqueda de clientes residenciales e industriales.", "CU-03, CU-07", "Imprescindible", "M"),
  ("EP-04", "Pedidos y detalle", "Reservar botellas, cambiar o anular pedidos y seguir su estado.", "CU-04, CU-05, CU-08", "Imprescindible", "L"),
  ("EP-05", "Facturación", "Generar, guardar e imprimir facturas de uno o varios pedidos.", "CU-06", "Imprescindible", "M"),
  ("EP-06", "Entrada de uva", "Registrar remolques y su detalle por variedad y saber qué uva se acepta.", "CU-21, CU-22, CU-24", "Imprescindible", "M"),
  ("EP-07", "Personal", "Alta, modificación, baja y búsqueda de empleados.", "CU-23, CU-25", "Imprescindible", "S"),
  ("EP-08", "Registro de operaciones", "Saber quién hizo cada gestión en CoreBodega y cuándo.", "CU-26", "Imprescindible", "S"),
  ("EP-09", "Disponibilidad y copias", "Seguir trabajando si falla un equipo y no perder datos.", "Encargo y acta", "Imprescindible", "L"),
  ("EP-10", "Puesta en marcha", "Instalar, crear el primer administrador, cargar datos iniciales y formar al personal.", "S-06", "Imprescindible", "M"),
)

#let tabla-epicas(size: 9pt) = {
  set text(size: size)
  set par(justify: false)
  neuranet-table(columns: (auto, auto, 1fr, auto, auto, auto), inset: (x: 5pt, y: 4pt),
    header: ([Código], [Épica], [Qué incluye], [Origen], [Prioridad], [Talla]),
    ..epicas.map(((c, n, d, o, p, t)) => (c, strong(n), d, o.replace(", ", "\n"), p, t)).flatten())
}

#let historias = (
  (id: "HU-06.1", titulo: "Registrar la entrada de un remolque", como: "administrador", quiero: "apuntar la fecha, la procedencia, la matrícula y una descripción de cada remolque", para: "tener constancia de la uva que entra", puntos: "3", prio: "Imprescindible",
   ac: ([Con todos los datos y al validar, la entrada se guarda.], [Si falta un dato, el sistema lo señala y no guarda.], [Sin validar no se guarda nada.])),
  (id: "HU-06.2", titulo: "Registrar el detalle por variedad", como: "administrador", quiero: "añadir a una entrada una línea por variedad con su peso y su grado de azúcar", para: "saber cuánta uva de cada tipo ha llegado", puntos: "5", prio: "Imprescindible",
   ac: ([Solo se puede añadir a una entrada ya registrada.], [El peso tiene que ser un número positivo.], [Una vez validado, no se puede modificar.])),
  (id: "HU-06.3", titulo: "Saber si la uva se acepta", como: "administrador", quiero: "que el sistema compare el grado con el mínimo de la variedad", para: "decidir en el momento si la uva se usa o va a abono", puntos: "3", prio: "Imprescindible",
   ac: ([Si el grado llega al mínimo, la línea queda aceptada.], [Si no llega, queda como no aceptada y se avisa.])),
  (id: "HU-06.4", titulo: "Buscar una entrada de uva", como: "administrador", quiero: "buscar por número, fecha o procedencia", para: "consultarla, completarla o eliminarla", puntos: "2", prio: "Imprescindible",
   ac: ([Se muestran todas las coincidencias y puedo elegir una.], [Si no hay ninguna, el sistema lo indica y deja buscar otra vez.])),
  (id: "HU-06.5", titulo: "Eliminar uva tirada o metida por error", como: "administrador", quiero: "eliminar una entrada que se ha tirado entera o está mal", para: "que los datos de la bodega sean correctos", puntos: "2", prio: "Imprescindible",
   ac: ([El sistema pide validar antes de eliminar.], [Queda registrado quién la eliminó y cuándo.])),
)

#let tarjeta-historia(hu, size: 9.5pt) = block(width: 100%, breakable: false, fill: niebla, inset: 9pt, stroke: (left: 3pt + sinapsis), {
  set text(size: size)
  set par(justify: false)
  set align(left)
  [*#hu.id · #hu.titulo* #h(1fr) #hu.prio · #hu.puntos puntos \ Como *#hu.como*, quiero #hu.quiero, para #hu.para.]
  list(..hu.ac)
})

// ---------------- PUD ----------------
#let gantt(label-width: 6cm, ..args) = timeline(
  total-days: 12,
  labels: ("sep", "oct", "nov", "dic", "ene", "feb", "mar", "abr", "may", "jun", "jul", "ago"),
  groups: (("2026", 4), ("2027", 8)),
  rows: (
    ([Inicio], 1, 2, "done"),
    ([Elaboración: análisis y diseño], 2, 3, "done"),
    ([Elaboración: arquitectura ejecutable], 4, 5, "planned"),
    ([Construcción 1: acceso, productos, clientes], 6, 6, "planned"),
    ([Construcción 2: pedidos y facturas], 7, 8, "planned"),
    ([Construcción 3: bodega y personal], 9, 9, "planned"),
    ([Transición], 10, 11, "planned"),
    ([Vendimia (sistema en uso)], 12, 12, "milestone"),
  ),
  label-width: label-width,
  ..(day-label-size: 7.5pt) + args.named(),
)

#let fases = (
  ([Inicio], [Objetivos del ciclo de vida], [Modelo de negocio, visión, stakeholders, casos de uso, riesgos, plan], [Terminada]),
  ([Elaboración], [Arquitectura del ciclo de vida], [Especificaciones, dominio, diseño, secuencias, estados, componentes, despliegue], [Análisis y diseño hechos; falta la arquitectura ejecutable]),
  ([Construcción], [Capacidad operativa inicial], [Plan de iteraciones, código, plan y casos de prueba], [Planificada]),
  ([Transición], [Entrega del producto], [Plan de despliegue, pruebas de aceptación, formación, manual], [Planificada]),
)

#let riesgos = (
  ([Quedan dudas del cliente sin responder], [Alta], [Supuestos escritos y revisados en la próxima reunión.]),
  ([El ordenador central falla], [Media], [Equipo de respaldo y copias fuera de él.]),
  ([El sistema no está listo antes de la vendimia], [Media], [Entregar por iteraciones y terminar la transición en julio.]),
  ([Al personal le cuesta el cambio], [Media], [Formación y prueba con casos reales antes de arrancar.]),
)

#let componentes(size: 9pt) = {
  grid(columns: (1fr, 1fr), column-gutter: 6pt,
    caja(size: size)[*Pantallas CoreReservas*], caja(size: size)[*Pantallas CoreBodega*])
  align(center, text(fill: brasa)[↓])
  grid(columns: (1fr, 1fr), column-gutter: 6pt,
    caja(size: size, color: sinapsis)[*Controles de Reservas* \ producto, cliente, pedido, detalle, factura],
    caja(size: size, color: sinapsis)[*Controles de Bodega* \ materia prima, detalle, personal])
  align(center, text(fill: brasa)[↓])
  caja(size: size)[*Dominio y acceso* \ entidades, autenticación, registro de operaciones]
  align(center, text(fill: brasa)[↓])
  caja(size: size, color: brasa)[*Base de datos*]
}

#let despliegue(size: 9pt) = {
  grid(columns: (1fr, 1fr), column-gutter: 6pt,
    caja(size: size)[*PC de administración* \ CoreReservas y CoreBodega],
    caja(size: size)[*PC de bodega* \ CoreReservas y CoreBodega])
  align(center, text(size: size, fill: brasa)[↕ red local ↕])
  grid(columns: (1fr, auto, 1fr, auto, 1fr), column-gutter: 3pt, align: horizon,
    caja(size: size, color: sinapsis)[*Ordenador central* \ el de administración: base de datos], flecha(size: size),
    caja(size: size, color: sinapsis)[*Servidor de respaldo* \ réplica], flecha(size: size),
    caja(size: size, color: brasa)[*Copia externa* \ diaria])
}

#let pruebas = (
  ([CP-01], [CU-03], [Alta de cliente con un NIF que ya existe], [No se guarda y se avisa]),
  ([CP-02], [CU-04], [Anular un pedido ya facturado], [No se permite]),
  ([CP-03], [CU-06], [Facturar dos pedidos confirmados del mismo cliente], [Una factura; ambos pasan a facturados]),
  ([CP-04], [CU-22], [Línea con grado inferior al mínimo], [Se guarda como no aceptada]),
  ([CP-05], [CU-26], [Eliminar una entrada de uva], [Queda quién y cuándo]),
  ([CP-06], [EP-09], [Apagar el servidor central], [Se sigue trabajando con el de respaldo]),
)
#let tabla-pruebas(size: 9pt) = { set text(size: size); set par(justify: false)
  neuranet-table(columns: (auto, auto, 1fr, 1fr), inset: (x: 6pt, y: 4pt), header: ([Caso], [Origen], [Qué se hace], [Resultado esperado]), ..pruebas.flatten()) }
