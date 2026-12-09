// ============================================================
//  Entrega 2 · Documento (UML, mapa de stakeholders y visión)
//  Compilar desde la raíz del repo:
//    ./templates/compilar.sh entrega-2/documento.typ
//  Los diagramas se leen de diagramas/ (los mismos ficheros que se
//  abren en se-ramify): si cambias un diagrama, el PDF cambia con él.
// ============================================================

#import "/templates/lib.typ": *
#import "/templates/neuranet-uml.typ": *
#import "comun.typ": *

#show: neuranet-doc.with(
  doc-type: [Análisis y diseño],
  title: [AñadaMaster],
  subtitle: [Visión, stakeholders y modelos UML del sistema],
  client: [Bodegas Viña Alcorza],
  project: [AñadaMaster],
  reference: "NN-AM-002",
  version: "1.1",
  status: [Final],
  date: "12 de noviembre de 2026 · revisado el 9 de diciembre de 2026",
  author: "Itziar Morales Rodriguez · Samuel Porta Boylan · Javier Cejuela García · Diego Herrera Rodríguez",
  short-title: [AñadaMaster · Análisis y diseño],
  chapter-break: false,
)

#outline(title: [Índice], depth: 2)
#v(1cm)
#version-history(
  ("1.0", "12/11/2026", "Neuranet", [Visión, mapa de stakeholders, casos de uso con su especificación, modelo de dominio, diseño de clases, estados del pedido y diagramas de secuencia.]),
  ("1.1", "09/12/2026", "Neuranet", [Correcciones tras nuestra revisión: secuencias de los 7 casos de uso que no tenían (iniciar sesión, búsquedas y registro del responsable), diseño de clases completado, 15 stakeholders (con uno en contra), pitch por segmento y en versión hablada, prioridad y frecuencia en las fichas, diagramas sin solapes ni cruces y erratas. Detalle en NN-AM-004, apartado 2.]),
)
#pagebreak()

= Qué hay en este documento

En la propuesta inicial (NN-AM-001) os presentamos Neuranet y los casos de uso de AñadaMaster. Aquí damos el siguiente paso: explicamos qué queremos conseguir con el sistema, quién está implicado y cómo va a funcionar por dentro.

#cards(
  (title: [Visión], accent: chispa, body: [Qué es AñadaMaster, en un párrafo.]),
  (title: [Stakeholders], accent: brasa, body: [Quién está implicado y cómo tratamos con cada uno.]),
  (title: [Modelos UML], accent: sinapsis, body: [Casos de uso, clases, estados y secuencias.]),
)

Todo parte de lo que hablamos en la reunión del 16 de octubre (acta NN-AM-ACT-01). Algunas dudas quedaron abiertas. Para poder avanzar hemos supuesto la respuesta más razonable y la hemos marcado con un código (S-01, S-02…). Están todas juntas al final de los casos de uso (@supuestos), para que nos digáis si estáis de acuerdo.

= Visión del producto

Antes de entrar en los detalles, esta es la idea de AñadaMaster en pocas líneas. Seguimos la plantilla del _elevator pitch_: lo que contaríamos en un minuto, el tiempo de un viaje en ascensor.

#vision-pitch(vision)

#callout(title: [Así lo contaríamos en voz alta (30 segundos)], accent: chispa)[
  _#pitch-hablado _

  #text(weight: 700, fill: petroleo)[#lema]
]

= Mapa de stakeholders

Un _stakeholder_ es cualquier persona u organización a la que el proyecto le afecta, o que puede afectar al proyecto. Hemos identificado #stakeholders.data.stakeholders.len(). Los mostramos en los dos formatos habituales:

- *La cebolla* los ordena por lo cerca que tienen que estar del proyecto: en el centro, a los que es vital involucrar; fuera, a los que basta con informar. Además, los divide en decisores, clientes, influyentes y proveedores.
- *La matriz de poder e interés* nos dice cómo tratar con cada uno: a quién gestionar de cerca, a quién mantener satisfecho, a quién informar y a quién solo vigilar.

Cada número es el mismo stakeholder en las dos figuras y en la tabla. El color es su actitud hacia el proyecto.

#figure(
  grid(columns: (1fr, 1fr), column-gutter: 0.6cm, align: horizon,
    stakeholder-onion(stakeholders, side: 7.6cm, size: 6.6pt),
    stakeholder-grid(stakeholders, side: 7.2cm, size: 6.2pt)),
  caption: [Los stakeholders de AñadaMaster: la cebolla (izquierda) y la matriz de poder e interés (derecha). #stakeholder-legend(size: 7.5pt)],
) <stakeholders>

#stakeholder-table(stakeholders)

Lo que sacamos de este mapa:

- *Hay que gestionar de cerca a la dirección, a vuestro representante y a los administradores.* Con ellos validamos cada versión. A los administradores les enseñaremos las pantallas de CoreBodega antes de la vendimia, que es cuando más se usa.
- *El personal de oficina tiene mucho interés pero poco poder.* Les mantendremos informados y les formaremos antes del cambio, para que el sistema nuevo no les haga ir más lentos al teléfono.
- *Hacienda y la protección de datos no participan en el día a día, pero pueden obligarnos a cambiar cosas.* Por eso las facturas y los datos personales se tienen en cuenta desde el diseño.
- *La empresa de la aplicación actual es el único stakeholder en contra.* Pierde el cliente, pero tiene vuestros datos. La dirección le pide la entrega de los datos antes de empezar y no apagamos el programa viejo hasta comprobar que todo está en AñadaMaster.
- *El enólogo decide qué uva se acepta.* Él valida el grado mínimo de cada variedad antes de la vendimia, porque de ese número depende lo que se paga a los viticultores.

= Casos de uso

AñadaMaster son dos programas: *CoreReservas*, para los clientes, los pedidos y las facturas, y *CoreBodega*, para la entrada de uva y los empleados. Cada opción del menú es un caso de uso. Para cada programa mostramos primero el diagrama y después la ficha de cada caso de uso: quién lo usa, qué tiene que pasar antes, los pasos, qué puede salir distinto y cómo queda todo al terminar.

#callout(title: [Qué ha cambiado desde la propuesta inicial], accent: brasa)[
  - Una factura puede juntar varios pedidos del mismo cliente. Por eso Generar factura empieza buscando el cliente.
  - Un pedido se puede confirmar, marcar como enviado o cerrado, y anular solo antes de facturarlo.
  - La entrada de uva se registra por líneas: una por variedad, con su peso y su grado.
  - Nada que tenga historial se borra del todo: productos, clientes con pedidos y empleados se marcan como inactivos o dados de baja.
]

== CoreReservas

#figure(usecase-diagram(reservas), caption: [Casos de uso de CoreReservas.])

#especificaciones(reservas)

== CoreBodega

#figure(usecase-diagram(bodega), caption: [Casos de uso de CoreBodega.])

#especificaciones(bodega)

== Supuestos pendientes de confirmar <supuestos>

Estas son las dudas que quedaron abiertas en la reunión y lo que hemos supuesto para cada una. Si alguna no es correcta, la cambiamos en la siguiente versión.

#tabla-supuestos()

#pagebreak()
= Modelo de dominio

El modelo de dominio recoge los conceptos de vuestro negocio y cómo se relacionan: qué datos tiene un pedido, a quién pertenece, qué lleva dentro… Todavía no habla de programación, por eso no lleva tipos de datos ni operaciones.

#class-legend()

== CoreReservas

#figure(class-diagram(dominio-reservas, max-height: 17cm), caption: [Modelo de dominio de CoreReservas.])

- Un *cliente* es residencial (con NIF) o industrial (con CIF y razón social). Por eso hay una clase para cada tipo, y las dos comparten lo común.
- Un *pedido* es de un cliente y tiene una o más *líneas*. Cada línea es un vino y una cantidad, y guarda el precio del momento, para que un cambio de precio no altere los pedidos antiguos. Si se borra el pedido, se borran sus líneas.
- Una *factura* junta uno o varios pedidos del mismo cliente, y cada pedido se factura una sola vez.
- El *estado* del pedido solo puede tomar los valores acordados en la reunión, más «anulado».

== CoreBodega

#figure(class-diagram(dominio-bodega, max-height: 17cm), caption: [Modelo de dominio de CoreBodega.])

- La *materia prima* es la entrada de un remolque. Su *detalle* son las líneas, una por variedad, con el peso y el grado de azúcar (S-05).
- Cada *variedad* tiene su grado mínimo. Si una línea no llega, se marca como no aceptada y esa uva va a abono.
- Cada operación deja un *registro*: quién la hizo, cuándo y sobre qué. Así se cumple lo que pide el encargo: que quede constancia de qué usuario hizo cada gestión.
- Los *empleados* son administradores o personal, igual que en los casos de uso, y son también los usuarios de los dos programas (S-01).

= Diseño

== Clases de diseño

El diagrama de diseño parte del modelo de dominio y añade lo que hace falta para programarlo: el tipo de cada dato, qué se puede hacer con cada clase y qué es público (+) o privado (-). Además aparece una *clase de control* por cada opción del menú, en verde. Es la que recibe lo que el usuario hace en la pantalla y coordina el trabajo, como se ve en los diagramas de secuencia.

#page(flipped: true)[
  #figure(class-diagram(diseno-reservas, max-height: 15.2cm), caption: [Diagrama de clases de diseño de CoreReservas.])
]
#page(flipped: true)[
  #figure(class-diagram(diseno-bodega, max-height: 15.2cm), caption: [Diagrama de clases de diseño de CoreBodega.])
]

Las pantallas no aparecen en estos diagramas para no cargarlos: hay una por opción del menú y solo hablan con su control. _DatosProducto_, _DatosCliente_ y las demás clases de datos son lo que se rellena en cada formulario. _ControlSesion_, en el diseño de CoreBodega, es común a los dos programas: abre la sesión (CU-01 y CU-20) y da el empleado que firma cada operación (CU-26). Las búsquedas (CU-07, CU-08, CU-24 y CU-25) son operaciones del control de su opción.

== Estados del pedido

Un pedido pasa por varios estados desde que el cliente llama hasta que lo recibe. El diagrama recoge lo acordado en la reunión: se reserva, se confirma, se factura, se envía y se cierra. Solo se puede modificar o anular antes de facturarlo.

#figure(state-diagram(estados), caption: [Ciclo de vida de un pedido.])

= Diagramas de secuencia

Hay un diagrama por cada caso de uso: primero las opciones del menú y después los casos de uso que estas incluyen (iniciar sesión, buscar y registrar el responsable). Cada uno muestra, paso a paso, qué pasa dentro del sistema cuando el usuario usa esa opción, con todas sus operaciones (alta, modificación, baja…) en fragmentos `alt`. Los mensajes están numerados en orden.

En todos aparecen las mismas piezas: el usuario, la *pantalla* (_boundary_), el *control* de esa opción, las *entidades* del modelo y la *base de datos*. Los recuadros `ref` remiten a otro caso de uso (por ejemplo, buscar un cliente), que no se repite en cada diagrama.

#for (i, s) in secuencias.enumerate() {
  if s.at("apaisada", default: false) {
    // muchas líneas de vida: en vertical no se leía, va en una página apaisada
    page(flipped: true, [== #s.opcion (#s.cu)
      #s.texto
      #figure(sequence-diagram(s.d, max-height: 13.5cm), caption: [Secuencia de la opción #s.opcion (#s.cu).])])
    continue
  }
  pagebreak(weak: true)
  [== #s.opcion (#s.cu)]
  s.texto
  if "partir" in s {
    let (a, b, n) = split-sequence(s.d, s.partir)
    [ Es la secuencia más larga, así que la mostramos en dos partes: la numeración sigue de una a otra.]
    figure(sequence-diagram(a, max-height: 20.5cm), caption: [Secuencia de la opción #s.opcion (#s.cu), parte 1 de 2: alta y confirmación.])
    pagebreak()
    figure(sequence-diagram(b, max-height: 22.5cm, number-from: n + 1), caption: [Secuencia de la opción #s.opcion (#s.cu), parte 2 de 2: modificar, cambiar de estado y anular.])
  } else {
    figure(sequence-diagram(s.d, max-height: 21cm), caption: [Secuencia de la opción #s.opcion (#s.cu).])
  }
}

#pagebreak(weak: true)
== Casos de uso de apoyo

Iniciar sesión, las búsquedas y el registro del responsable no son opciones del menú: las usan las opciones de arriba (son sus `include`). Son los recuadros `ref` de los diagramas anteriores. Con ellos, todos los casos de uso tienen su secuencia.

// las búsquedas son cortas: van de dos en dos por página
#for (i, s) in secuencias-apoyo.enumerate() {
  if i in (1, 3, 5) { pagebreak(weak: true) }
  [=== #s.opcion (#s.cu)]
  s.texto
  figure(sequence-diagram(s.d, max-height: if i in (1, 2, 3, 4) { 8.6cm } else { 15cm }), caption: [Secuencia de #s.opcion (#s.cu).])
}
