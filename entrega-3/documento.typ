// ============================================================
//  Entrega 3 · Modelo de desarrollo, backlog y Proceso Unificado
//  Compilar:  ./templates/compilar.sh entrega-3/documento.typ
// ============================================================

#import "/templates/lib.typ": *
#import "/templates/neuranet-uml.typ": *
#import "/entrega-2/comun.typ": reservas, bodega, dominio-reservas, dominio-bodega, diseno-reservas, diseno-bodega, estados, stakeholders, vision, secuencias, especificaciones, tabla-supuestos
#import "comun.typ": *

#show: neuranet-doc.with(
  doc-type: [Método de trabajo y plan],
  title: [AñadaMaster],
  subtitle: [Modelo de desarrollo, backlog y Proceso Unificado],
  client: [Bodegas Viña Alcorza],
  project: [AñadaMaster],
  reference: "NN-AM-003",
  version: "1.1",
  status: [Final],
  date: "3 de diciembre de 2026 · revisado el 9 de diciembre de 2026",
  author: "Itziar Morales Rodriguez · Samuel Porta Boylan · Javier Cejuela García · Diego Herrera Rodríguez",
  short-title: [AñadaMaster · Método y plan],
  chapter-break: false,
)
#let tabla(..a) = { set par(justify: false); set text(size: 9.5pt); neuranet-table(..a) }

#outline(title: [Índice], depth: 2)
#v(1cm)
#version-history(
  ("1.0", "03/12/2026", "Neuranet", [Modelo Vendimia, backlog con las historias de EP-06 y Proceso Unificado.]),
  ("1.1", "09/12/2026", "Neuranet", [Correcciones tras nuestra revisión: plan de 25 semanas en lugar de un año, tabla de artefactos por fase, ejemplo de Gherkin bien formado y sin partir, secuencia de Detalle Materia Prima en apaisado, mapa de stakeholders y diagramas de clases sin solapes. Detalle en NN-AM-004, apartado 2.]),
)
#pagebreak()

= Qué hay en este documento

Este documento recoge tres cosas: *Vendimia*, el modelo de desarrollo que proponemos para nuestros próximos proyectos; el *backlog* de AñadaMaster; y cómo se organiza AñadaMaster con el *Proceso Unificado* (PUD), que es el método que estamos usando en este proyecto.

= Nuestro modelo de desarrollo: Vendimia

== Descripción

Vendimia es un modelo *iterativo e incremental* para equipos pequeños que programan con ayuda de la inteligencia artificial (IA). El producto se construye historia a historia. La IA hace gran parte del código, pero las decisiones importantes las toman personas en tres puntos de control, las *puertas*.

El nombre viene de vuestro trabajo: la uva llega en remolques, y cada uno se comprueba antes de aceptarlo. Aquí cada parte del programa se comprueba antes de aceptarla.

Partimos de una idea: con la IA, escribir código deja de ser lo más lento. Lo difícil pasa a ser decir bien qué se quiere y comprobar que lo hecho es correcto. En este proyecto ya hemos visto lo que cuesta definir bien: tras la reunión quedaron dudas abiertas y tuvimos que escribir supuestos para poder avanzar.

== Cómo funciona y sus etapas

Primero se prepara el proyecto una sola vez. Después, cada historia recorre cinco etapas.

#figure(ciclo(), caption: [El ciclo de Vendimia para cada historia.])

Si una puerta no se supera, la historia vuelve a la etapa anterior con el motivo por escrito.

#tabla(columns: (auto, 1fr, 0.6fr), header: ([Etapa], [Qué se hace], [Qué queda]), ..etapas.flatten())

== Roles

#tabla(columns: (auto, auto, 1fr), header: ([Rol], [En Neuranet], [Responsabilidad]), ..roles.flatten())

Cualquiera del equipo puede lanzar la generación; las pruebas y la revisión las hace y firma otra persona. El cliente participa en la preparación, en la puerta 1 y en cada entrega.

== Elementos clave

#tabla(columns: (auto, 1fr), header: ([Elemento], [En qué consiste]), ..elementos.map(((a, b)) => (strong(a), b)).flatten())

== Ventajas e inconvenientes

#grid(columns: (1fr, 1fr), column-gutter: 14pt,
  [*Ventajas* #list(..ventajas)],
  [*Inconvenientes* #list(..inconvenientes)])

#tabla(columns: (auto, 1fr, 1fr), header: ([Frente a], [Qué gana Vendimia], [Qué pierde]), ..comparacion.map(((a, b, c)) => (strong(a), b, c)).flatten())

== Dónde usarlo

*Encaja* en equipos pequeños; en programas de gestión como AñadaMaster, con muchas altas, bajas y consultas; cuando los requisitos pueden cambiar y el cliente puede dar su opinión a menudo; y cuando el cliente quiere seguir modificando el programa con IA.

*No encaja* en sistemas donde un fallo pone en riesgo a personas; en contratos que exigen toda la documentación y un precio cerrado antes de empezar; si los datos o el código no pueden salir a una herramienta externa; o si nadie del equipo sabe revisar el código que genera la IA.

= Backlog

== Épicas

El backlog completo de AñadaMaster, ordenado como el menú del encargo, más las épicas de disponibilidad y puesta en marcha. La *prioridad* usa dos niveles (imprescindible o debería) y la *talla* es una primera estimación relativa: S, pequeña; M, media; L, grande.

#tabla-epicas(size: 8.5pt)

El orden de trabajo es el de las iteraciones de la fase de Construcción. La producción de vino queda para versiones posteriores, como acordamos. Proponemos dejar también fuera PayPal y el móvil o tablet en la bodega, pendiente de que lo confirméis.

== Historias de usuario de EP-06 · Entrada de uva

Elegimos la entrada de uva porque es lo más propio de una bodega, se concentra en las 2 o 3 semanas de vendimia (un fallo entonces es grave) y está bien definida desde la reunión. Los puntos son una estimación relativa del equipo.

#for h in historias { tarjeta-historia(h) }

Como ejemplo, así queda un criterio de HU-06.3 en Gherkin antes de construirla (todos los criterios de CoreBodega están en Gherkin en el informe final, NN-AM-004):

#block(breakable: false)[
```gherkin
# language: es
Escenario: La uva que no llega al grado mínimo va a abono
  Dado que la variedad "Garnacha" tiene un grado mínimo de 22.0
  Cuando introduzco el detalle de la entrada 1:
    | variedad | peso | grado |
    | Garnacha | 1200 | 20.0  |
  Y valido la operación
  Entonces la línea queda como no aceptada
  Y veo el mensaje "Hay uva que no llega al grado mínimo: va a abono"
```]

El grado mínimo de cada variedad no tiene una opción de menú en el encargo: suponemos que se carga al instalar el sistema y lo confirmaremos con vosotros.

= Proceso Unificado

El PUD está *dirigido por casos de uso*, es *iterativo e incremental* y tiene cuatro fases: Inicio, Elaboración, Construcción y Transición. Cada una acaba en un hito. Las dos primeras ya están en marcha o terminadas; Construcción y Transición son el *plan*, todavía no ejecutado.

Cada fase combina varias disciplinas, con distinto peso:

#tabla(columns: (1fr, auto, auto, auto, auto), header: ([Disciplina], [Inicio], [Elaboración], [Construcción], [Transición]),
  [Modelado del negocio], [Mucho], [Algo], [Poco], [Poco],
  [Requisitos], [Mucho], [Mucho], [Poco], [Poco],
  [Análisis y diseño], [Poco], [Mucho], [Algo], [Poco],
  [Implementación], [Poco], [Algo], [Mucho], [Algo],
  [Pruebas], [Poco], [Algo], [Mucho], [Mucho],
  [Despliegue], [Poco], [Poco], [Algo], [Mucho],
)
Durante todo el proyecto hay además disciplinas de apoyo: gestión del proyecto, gestión de la configuración y los cambios, y entorno.

== Planificación (diagrama de Gantt)

#figure(gantt(), caption: [Plan de AñadaMaster por semanas (la semana 1 empieza el 5 de octubre de 2026). En color oscuro, lo realizado; en claro, lo previsto.])

El plan es de 25 semanas. Lo hemos ajustado a las horas del estudio de coste: unas 850 horas de desarrollo entre cuatro personas, a unas 15 horas por semana cada una. Las semanas 12 y 13 son Navidad y no hay trabajo. Así el sistema queda en uso a finales de marzo de 2027, seis meses antes de la vendimia. Si algo se retrasa, hay margen.

#tabla(columns: (auto, auto, 1fr, 1.1fr), header: ([Fase], [Semanas], [Hito], [Estado]), ..fases.flatten())

Cada fase deja sus artefactos. Esta tabla dice dónde está cada uno y si ya está hecho:

#grid(columns: (1fr, 1fr), column-gutter: 0.5cm, row-gutter: 0.4cm,
  [*Inicio* #tabla-artefactos("inicio", size: 8pt)], [*Elaboración* #tabla-artefactos("elaboracion", size: 8pt)],
  [*Construcción* #tabla-artefactos("construccion", size: 8pt)], [*Transición* #tabla-artefactos("transicion", size: 8pt)],
)

== Fase de Inicio

*Objetivo:* acordar qué se va a hacer y decidir si merece la pena seguir.

=== Modelo de negocio

El proceso principal de la bodega, tal como nos lo contasteis:

#figure(flujo((([El cliente llama],), ([Se reserva],), ([Se confirma],), ([Se factura],), ([Se envía],), ([Se cierra],))), caption: [Proceso de un pedido.])
#figure(flujo((([Llega el remolque],), ([Se pesa],), ([Se mide el grado de azúcar],), ([Se acepta o va a abono],), ([Se embotella y etiqueta],))), caption: [Proceso de la uva. El embotellado queda fuera de la primera versión.])

=== Visión

#vision-pitch(vision)

=== Stakeholders

#figure(grid(columns: (1fr, 1fr), column-gutter: 0.6cm, align: horizon,
  stakeholder-onion(stakeholders, side: 7.4cm, size: 6.4pt), stakeholder-grid(stakeholders, side: 7cm, size: 6pt)),
  caption: [Cebolla y matriz de poder e interés. #stakeholder-legend(size: 7.5pt)])
#stakeholder-table(stakeholders)

=== Casos de uso

#figure(usecase-diagram(reservas), caption: [Casos de uso de CoreReservas.])
#figure(usecase-diagram(bodega), caption: [Casos de uso de CoreBodega.])

=== Glosario

#tabla(columns: (auto, 1fr), header: ([Término], [Significado]),
  [Añada], [Año de la cosecha de la uva de un vino.],
  [Vendimia], [Recogida de la uva; dura 2 o 3 semanas al año.],
  [Materia prima], [La uva que llega en un remolque.],
  [Variedad], [Tipo de uva; cada una tiene su grado de azúcar mínimo.],
  [Pedido Detalle], [Línea de un pedido: un vino y una cantidad.],
)

=== Riesgos

#tabla(columns: (1fr, auto, 1.2fr), header: ([Riesgo], [Probabilidad], [Qué hacemos]), ..riesgos.flatten())

== Fase de Elaboración

*Objetivo:* estabilizar los requisitos, reducir riesgos y fijar la arquitectura.

=== Requisitos

Cada caso de uso tiene su especificación completa (actor, precondiciones, flujos y postcondiciones) en el anexo de este documento. Los supuestos que citan (S-01 a S-13) están al final de esta fase. Requisitos no funcionales:

- *Disponibilidad:* de lunes a viernes de 9 a 18 h como mínimo; en la reunión se pidió que no se caiga nunca (por concretar).
- *Redundancia:* la caída de un equipo no para la empresa.
- *Usuarios a la vez:* unas 8.
- *Seguridad:* acceso con usuario y contraseña, y registro de las operaciones de bodega.
- *Uso interno:* sin acceso desde fuera de la empresa.

=== Modelo de dominio

#class-legend()
#figure(class-diagram(dominio-reservas, max-height: 15cm), caption: [Dominio de CoreReservas.])
#figure(class-diagram(dominio-bodega, max-height: 15cm), caption: [Dominio de CoreBodega.])

#page(flipped: true)[
=== Modelo de diseño
#figure(class-diagram(diseno-reservas, max-height: 14cm), caption: [Clases de diseño de CoreReservas.])]
#page(flipped: true)[#figure(class-diagram(diseno-bodega, max-height: 15cm), caption: [Clases de diseño de CoreBodega.])]

#figure(state-diagram(estados, max-height: 12cm), caption: [Ciclo de vida de un pedido.])

=== Diagramas de secuencia

#for (i, s) in secuencias.enumerate() {
  if "partir" in s {
    let (a, b, n) = split-sequence(s.d, s.partir)
    pagebreak(weak: true)
    figure(sequence-diagram(a, max-height: 21cm), caption: [#s.opcion (#s.cu), parte 1.])
    pagebreak(weak: true)
    figure(sequence-diagram(b, max-height: 22cm, number-from: n + 1), caption: [#s.opcion (#s.cu), parte 2.])
  } else if s.at("apaisada", default: false) {
    page(flipped: true, figure(sequence-diagram(s.d, max-height: 14.5cm), caption: [#s.opcion (#s.cu).]))
  } else {
    figure(sequence-diagram(s.d, max-height: 20cm), caption: [#s.opcion (#s.cu).])
  }
}

Las búsquedas, el inicio de sesión y el registro del responsable se reutilizan desde otros casos de uso. Sus secuencias están en NN-AM-002, apartado 7.9.

=== Supuestos

#tabla-supuestos(size: 8.5pt)

=== Arquitectura: componentes y despliegue

#figure(block(width: 85%, componentes()), caption: [Vista de desarrollo: componentes por capas.])
#figure(despliegue(), caption: [Vista física: despliegue previsto.])

El ordenador central es el de administración, como pide el encargo; el de respaldo guarda una copia para sustituirlo si falla. La forma de hacer el cambio se concretará con el estudio de coste total. La elección entre equipos propios o en la nube, y sus costes, se decidirá con el estudio de coste total (TCO). Para cerrar la fase falta construir la *arquitectura ejecutable*: entrar en el programa, guardar y leer un pedido y una entrada de uva, y comprobar que se sigue trabajando si falla el servidor central.

== Fase de Construcción (planificada)

*Objetivo:* un sistema completo que funcione en un entorno de pruebas.

#tabla(columns: (auto, 1fr, auto, 1fr), header: ([Iteración], [Casos de uso], [Cuándo], [Se da por buena si…]),
  [C1], [CU-01, 02, 03, 07, 20], [semanas 14–16 (enero)], [Se puede entrar y gestionar productos y clientes.],
  [C2], [CU-04, 05, 06, 08], [semanas 17–19 (febrero)], [Un pedido llega desde la reserva hasta la factura.],
  [C3], [CU-21 a 26], [semanas 20–22 (febrero–marzo)], [Se registra un remolque completo y quién lo hizo.],
)

*Modelo de implementación:* un módulo por cada componente de la figura anterior; las clases salen del diagrama de diseño. En cada iteración se programa, se prueba y se entrega una versión que funciona.

*Modelo de pruebas:* pruebas de cada clase al programarla, pruebas de integración al final de cada iteración y pruebas de sistema al final de la fase. Algunos casos de prueba:

#tabla-pruebas()

== Fase de Transición (planificada)

*Objetivo:* que el sistema quede instalado y en uso (semanas 23 y 24, marzo de 2027).

+ *Despliegue:* instalar servidores y programas según el diagrama de despliegue y crear el primer administrador.
+ *Datos iniciales:* cargar productos, clientes, empleados y grados mínimos por variedad.
+ *Pruebas de aceptación:* vuestro personal repite con casos reales un pedido completo, una factura y una entrada de uva.
+ *Formación:* una sesión para oficina (CoreReservas) y otra para administradores (CoreBodega).
+ *Manual de usuario:* una página por opción del menú, con los pasos de su caso de uso.
+ *Vuelta atrás:* mantener la aplicación actual disponible hasta que aceptéis el sistema nuevo.
+ *Soporte:* corregir lo que aparezca, antes y durante la vendimia.

== Reuniones con el cliente

Hemos tenido una reunión, el *16 de octubre de 2026* (acta NN-AM-ACT-01, que se adjunta). Sus acuerdos principales: la primera versión cubre el encargo inicial; la factura se genera, se guarda y se imprime; el pedido pasa por reservado, confirmado, facturado, enviado y cerrado; el cliente es residencial o industrial; y la entrada de uva registra peso, variedad y grado. Las dudas abiertas se trataron con los supuestos S-01 a S-13.

== Qué hemos aprendido

- Empezar por los casos de uso ayudó: las clases, las secuencias, las épicas y las pruebas salen de ellos.
- Lo que más nos ha frenado son las dudas sin respuesta. Por eso Vendimia exige aprobar los criterios antes de construir.
- Mantener muchos diagramas coherentes cuesta: un cambio del cliente obliga a revisar varios. Por eso Vendimia solo dibuja lo que ayuda a decidir.

#pagebreak()
= Anexo: especificaciones de los casos de uso

== CoreReservas
#especificaciones(reservas)

== CoreBodega
#especificaciones(bodega)
