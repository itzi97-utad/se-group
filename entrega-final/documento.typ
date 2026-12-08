// ============================================================
//  Entrega final · Informe final de AñadaMaster
//  Compilar:  ./templates/compilar.sh entrega-final/documento.typ
//  Las historias y su Gherkin se leen de vibe-coding/especificacion.
// ============================================================

#import "/templates/lib.typ": *
#import "/entrega-3/comun.typ": gantt
#import "comun.typ": *

#show: neuranet-doc.with(
  doc-type: [Informe final],
  title: [AñadaMaster],
  subtitle: [Correcciones, coste total, revisión ágil e historias de CoreBodega listas para construir con IA],
  client: [Bodegas Viña Alcorza],
  project: [AñadaMaster],
  reference: "NN-AM-004",
  version: "1.0",
  status: [Final],
  date: "10 de diciembre de 2026",
  author: "Itziar Morales Rodriguez · Samuel Porta Boylan · Javier Cejuela García · Diego Herrera Rodríguez",
  short-title: [AñadaMaster · Informe final],
  chapter-break: false,
)
#let tabla(size: 9.3pt, ..a) = { set par(justify: false); set text(size: size); neuranet-table(..a) }

#outline(title: [Índice], depth: 2)
#v(0.6cm)
#version-history(
  ("1.0", "10/12/2026", "Neuranet", [Informe final: correcciones de NN-AM-001 a NN-AM-003, coste total, post mortem, revisión ágil, User Story Mapping e historias de CoreBodega con sus criterios en Gherkin.]),
)
#pagebreak()

= Qué hay en este documento

Es el cierre de esta etapa de AñadaMaster. Junto a este informe entregamos las versiones corregidas de los documentos anteriores y dos actas:

#tabla(columns: (auto, 1fr, auto), header: ([Referencia], [Documento], [Versión]),
  [NN-AM-001], [Propuesta inicial: Neuranet y casos de uso], [1.0],
  [NN-AM-002], [Análisis y diseño: visión, stakeholders y modelos UML], [1.1],
  [NN-AM-003], [Método de trabajo y plan: Vendimia, backlog y Proceso Unificado], [1.1],
  [NN-AM-004], [*Este informe final*], [1.0],
  [NN-AM-ACT-01], [Acta de la reunión de requisitos (16/10/2026)], [1.0],
  [NN-AM-ACT-02], [*Acta post mortem del Proceso Unificado* (09/12/2026)], [1.0],
  [NN-AM-ACT-03], [*Acta de la retrospectiva ágil de CoreBodega* (09/12/2026)], [1.0],
)

#cards(columns: 3,
  (title: [1 · Correcciones], accent: petroleo, body: [Qué hemos corregido de las entregas anteriores y dónde.]),
  (title: [2 · Coste total], accent: brasa, body: [Equipos propios o nube: arquitectura, costes a 3 años y recomendación.]),
  (title: [3 · Post mortem], accent: chispa, body: [Qué ha ido bien y qué mejoraríamos del equipo y del PUD.]),
  (title: [4 · ¿Y con ágil?], accent: sinapsis, body: [Qué habría cambiado con Scrum y cómo lo habríamos hecho.]),
  (title: [5 · Story map], accent: petroleo, body: [Los dos primeros sprints de CoreBodega.]),
  (title: [6–7 · CoreBodega con IA], accent: brasa, body: [18 historias, 78 escenarios en Gherkin (109 casos de prueba) y el material para generar y probar la aplicación.]),
)

= Correcciones de las entregas anteriores <correcciones>

No hemos recibido comentarios de las entregas, así que hemos hecho nuestra propia revisión: cada entrega frente a lo que pedía el enunciado y cada página frente a nuestra lista de calidad (completitud, que se lea bien, coherencia entre documentos). Lo que hemos encontrado y cómo lo hemos resuelto:

#tabla(size: 8.6pt, columns: (auto, 1.25fr, 1.25fr, 0.75fr), header: ([Entrega], [Qué estaba mal], [Qué hemos hecho], [Dónde está]),
  ..correcciones.flatten())

Los diagramas son ficheros compartidos (carpeta `diagramas/`), así que una corrección llega a la vez a todos los documentos que los usan. Lo más importante: *faltaba un apartado entero*, el TCO, que va en el capítulo siguiente.

= Coste total: equipos propios o nube <tco>

== Qué se pide

Hoy la aplicación está en un solo ordenador, en un sitio malo (se calienta y se desconecta): si se para, la bodega deja de trabajar. Queréis saber cuánto cuesta evitarlo con equipos propios o en la nube. Las dos alternativas cumplen lo mismo:

- *Redundancia:* la caída de un equipo no para la empresa.
- *Disponibilidad:* de lunes a viernes de 9 a 18 h como mínimo; en la reunión pedisteis que no se caiga nunca.
- *Uso interno:* nada abierto a internet (acta NN-AM-ACT-01), unas 8 personas a la vez.

Los costes son *a 3 años, sin IVA*, con precios de mercado de diciembre de 2026. La luz, la conexión y la refrigeración del edificio no se cuentan en la alternativa local, como indica el encargo. Los PC de los puestos son los mismos en las dos y tampoco se cuentan.

Hay costes que *no cambian* con la alternativa y que, por eso, no ayudan a decidir: el desarrollo de AñadaMaster (#euros(suma(tco-comun.slice(0, 1)))) y nuestro mantenimiento (#euros(suma(tco-comun.slice(1)))), #euros(suma(tco-comun)) en total. La aplicación es la misma en las dos alternativas, porque funciona igual con su base de datos en un servidor propio o en la nube.

== Alternativa A: equipos propios

Dos servidores iguales en un armario ventilado: uno trabaja y el otro tiene una réplica al día de la base de datos. Cada noche se hace una copia en un NAS y otra fuera de la bodega.

#grid(columns: (1fr, 1fr), column-gutter: 14pt, align: top,
  figure(arq-local(size: 8pt), caption: [Arquitectura con equipos propios.]),
  tabla-coste(tco-local-inicial, tco-local-anual, size: 8pt))

== Alternativa B: nube (AWS)

La aplicación y la base de datos están en AWS, en su región de España, duplicadas en dos centros de datos (zonas). La bodega se conecta por un túnel VPN cifrado, así que el sistema sigue sin estar abierto a internet. Una línea 4G entra si se corta la fibra.

#grid(columns: (1fr, 1fr), column-gutter: 14pt, align: top,
  figure(arq-nube(size: 8pt), caption: [Arquitectura en la nube.]),
  tabla-coste(tco-nube-inicial, tco-nube-anual, size: 8pt))

== Comparación

#tabla(size: 8.8pt, columns: (auto, 1fr, 1fr), header: ([], [A · Equipos propios], [B · Nube]),
  ..comparacion-tco.map(((a, b, c)) => (strong(a), b, c)).flatten())

#figure(barras-tco(size: 8pt), caption: [Coste acumulado de cada alternativa al final de cada año (sin el desarrollo ni el mantenimiento, que son iguales).])

== Recomendación

#callout(title: [Recomendamos la nube (alternativa B)], accent: sinapsis)[
  - *Cuesta menos:* #euros(total-nube) frente a #euros(total-local) en 3 años (#calc.round((1 - total-nube / total-local) * 100)% menos), y la inversión inicial es mucho menor.
  - *Cumple mejor lo que pedisteis:* si falla un servidor, el cambio es automático en uno o dos minutos y no hace falta que nadie esté atento; es lo más parecido a «que no se caiga nunca».
  - *Quita el problema de raíz:* no hay equipos que se calienten ni discos que cambiar.
  - *El riesgo es internet.* Por eso incluimos una línea 4G de respaldo. Si en la bodega la conexión fallara a menudo, la alternativa A sería la buena: la aplicación es la misma y se puede cambiar de una a otra.
]

*Cómo se ha calculado.* Servidor Dell PowerEdge T160: 1.215 € sin IVA en un distribuidor español (#link("https://servermall.com/es/sets/dell-poweredge-t160-server/")[servermall.com]), con los discos en RAID 1, unos 1.300 €. Base de datos RDS Multi-AZ: unos 0,07 \$/h en la región de España (#link("https://sparecores.com/database/aws/db.t4g.small")[Spare Cores]). VPN de AWS: 0,049 €/h (#link("https://www.aws.eu/vpn/pricing/")[AWS]). Técnico de sistemas: 27.205 €/año de salario medio en España (#link("https://es.indeed.com/salaries/t%C3%A9cnico-de-sistemas-Salaries")[Indeed], octubre de 2026); contratado por horas a una empresa externa, unos 40 €/h. El NAS, los SAI, el switch, el armario y las máquinas EC2 son precios orientativos de mercado. Antes de firmar, los volveremos a pedir con un presupuesto cerrado y la calculadora de AWS.

== Otras opciones en el mercado

También nos preguntasteis qué otras soluciones hay:

#tabla(columns: (auto, 1fr, 1fr), header: ([Opción], [A favor], [En contra]),
  [*ERP genérico* (Odoo, Holded, Sage…)], [Facturación muy completa; nube incluida.], [No entiende de variedades, grados ni remolques: habría que adaptarlo, y cada adaptación se paga en cada actualización.],
  [*Programa de gestión de bodegas*], [Pensado para el sector; trae trazabilidad y declaraciones.], [Más caro y más grande de lo que necesitáis; os adaptáis vosotros a él.],
  [*Hojas de cálculo*], [Gratis y conocidas.], [Sin control de quién hace qué, sin varias personas a la vez y con el mismo problema del ordenador único.],
  [*AñadaMaster*], [A la medida y pequeño; preparado para cambiarlo con IA (@ia).], [Lo mantenemos nosotros: dependéis de Neuranet o de la definición que os dejamos.],
)

= Post mortem del Proceso Unificado <postmortem>

El 9 de diciembre nos reunimos los cuatro para repasar cómo ha ido el proyecto con el Proceso Unificado (PUD). El acta completa es NN-AM-ACT-02. Lo principal:

#grid(columns: (1fr, 1fr), column-gutter: 12pt,
  callout(title: [Ha funcionado bien], accent: sinapsis)[
    - Empezar por los *casos de uso*: de ellos han salido las clases, las secuencias, el backlog y ahora las pruebas.
    - *Roles claros* desde la E1; cada uno sabía qué revisar.
    - Plantillas comunes y PDF generados solos en GitHub: todo se ve igual y nadie compila a mano.
    - Los *supuestos escritos* (S-01…S-17) nos dejaron avanzar sin respuestas del cliente.
  ],
  callout(title: [Mejoraríamos], accent: brasa)[
    - *Una sola reunión con el cliente.* El PUD la da por hecha en cada fase; nosotros dejamos 13 dudas abiertas.
    - *Mucho documento antes de código:* acabamos Elaboración sin arquitectura ejecutable.
    - *Revisiones que no se hicieron:* las hojas de revisión de la E2 se quedaron vacías, y se notó en los diagramas.
    - *El TCO se perdió* entre el PDF y Blackboard; nadie era su dueño.
  ])

*Qué cambiamos ya:* cada entregable tiene un responsable *y* un revisor con fecha; cada fase termina con algo que se ejecuta; y pedimos al cliente una reunión al final de cada iteración.

= ¿Y si lo hubiéramos hecho con una metodología ágil? <agil>

== Qué método y por qué

Elegimos *Scrum*, el método ágil más extendido, para compararlo con el PUD. Es iterativo como el PUD, pero cambia el centro de gravedad: en vez de un plan por fases con sus documentos, un *backlog* ordenado y una versión que funciona cada dos semanas. Encaja con lo que nos pasó: un cliente con poco tiempo, dudas que no se resolvieron sobre el papel y una fecha que no se mueve, la vendimia.

== Qué habría cambiado

#tabla(size: 8.8pt, columns: (auto, 1fr, 1fr), header: ([Aspecto], [Con el PUD (lo que hicimos)], [Con Scrum]),
  ..cambios-agil.map(((a, b, c)) => (strong(a), b, c)).flatten())

== Cómo lo habríamos hecho

*Roles.* El equipo es el mismo; cambian las responsabilidades:

#tabla(columns: (auto, auto, 1fr), header: ([Rol], [Quién], [Qué hace]), ..roles-scrum.flatten())

*Eventos.*

#tabla(columns: (auto, auto, 1fr), header: ([Evento], [Duración], [Para qué]), ..eventos-scrum.flatten())

*Artefactos.* El _product backlog_ son las épicas de NN-AM-003 partidas en historias (para CoreBodega, las de la @historias); el _sprint backlog_, las historias del sprint con sus tareas; el _incremento_, la versión instalada en pruebas. Una historia está *hecha* cuando:

#list(..definicion-hecho)

*Plan.* El orden lo decide el valor y el riesgo, no la fase. Empezaríamos por CoreBodega, que tiene que estar lista en vendimia y es lo más propio de la bodega, y dejaríamos un margen amplio antes de septiembre:

#figure(plan-agil(label-width: 5.6cm), caption: [Plan con Scrum: sprints de 2 semanas desde octubre de 2026.])

Comparado con el Gantt del PUD (NN-AM-003, §4.1), la bodega habría usado CoreBodega a finales de noviembre, en vez de a partir de mayo, y habría podido decirnos antes lo que no le encaja.

== Qué habríamos ganado y qué perdido

#grid(columns: (1fr, 1fr), column-gutter: 12pt,
  callout(title: [Ganaríamos], accent: sinapsis)[
    - Dudas resueltas con el programa delante, cada dos semanas.
    - Software usable desde el segundo sprint.
    - Pruebas automáticas desde el primer día, gracias a los criterios en Gherkin.
    - Menos documentos que mantener coherentes.
  ],
  callout(title: [Perderíamos], accent: brasa)[
    - Previsión: el precio y la fecha de *todo* el alcance son menos seguros.
    - Exige al representante de la bodega una hora cada dos semanas.
    - Menos trazabilidad escrita del análisis y el diseño.
    - Un equipo de 4 cubre muchos papeles a la vez: el Scrum Master también programa.
  ])

*Conclusión.* Para AñadaMaster, Scrum (o nuestro modelo Vendimia, que se apoya en él) habría ido mejor: el mayor problema del proyecto fue la falta de respuestas del cliente, y Scrum lo convierte en una cita fija. Lo hemos probado con CoreBodega: los dos primeros sprints del apartado siguiente se han construido con IA en un día, y su retrospectiva está en el acta NN-AM-ACT-03.

= User Story Mapping de CoreBodega <usm>

El mapa ordena las historias según el recorrido del administrador (de izquierda a derecha) y por sprints (de arriba abajo). El *sprint 1* deja un recorrido completo, aunque mínimo: instalar, entrar, registrar un remolque y saber si su uva se acepta. Es lo imprescindible para la vendimia. El *sprint 2* completa lo que hace falta para corregir errores y gestionar al personal. Con una velocidad prevista de unos 20 puntos por sprint, caben #puntos(de-sprint(1)) y #puntos(de-sprint(2)) puntos.

#tabla(columns: (auto, 1fr, auto, auto), header: ([Sprint], [Objetivo], [Historias], [Puntos]),
  ..sprints.map(s => ([#s.nombre], [#s.objetivo], [#de-sprint(s.n).len()], [#puntos(de-sprint(s.n))])).flatten())

La historia de cada casilla se describe completa, con sus criterios, en la @historias.

#page(flipped: true)[
  #text(font: headingfont, weight: 700, size: 13pt, fill: petroleo)[User Story Mapping · CoreBodega]
  #v(4pt)
  #usm(size: 7.2pt, etiqueta: 3.2cm)
  #v(4pt)
  #leyenda-epicas(size: 7.5pt)
]


= Historias de usuario de CoreBodega <historias>

Todas las épicas de CoreBodega del backlog (NN-AM-003, §3.1), desarrolladas en historias. Cada historia sigue el formato *como / quiero / para*, tiene sus criterios de aceptación en lenguaje natural y *todos* ellos en Gherkin, en español. El Gherkin de este capítulo no está copiado: el documento lo lee de los mismos ficheros `.feature` con los que se genera y se prueba la aplicación (@ia).

#tabla(columns: (auto, 1fr, auto, auto, auto), header: ([Épica], [Objetivo], [Historias], [Puntos], [Escenarios]),
  ..epicas.map(e => ([*#e.id* #e.nombre], [#e.objetivo], [#de-epica(e.id).len()], [#puntos(de-epica(e.id))],
    [#de-epica(e.id).map(escenarios).sum()])).flatten(),
  [*Total*], [], [*#historias.len()*], [*#puntos(historias)*], [*#historias.map(escenarios).sum()*])

Los supuestos nuevos que usan las historias (S-14 a S-17) y todas las reglas y mensajes están en `especificacion/dominio.md`.

#for e in epicas {
  [== #e.id · #e.nombre]
  for h in de-epica(e.id) {
    tarjeta(h)
    gherkin(h)
    v(0.4em)
  }
}

= Material para generar y probar la aplicación con IA <ia>

Queríais poder cambiar AñadaMaster en el futuro con ayuda de la IA. Para eso hace falta una *definición formal* que una IA pueda seguir y que permita comprobar el resultado sin depender de quien lo programó. La entregamos en la carpeta `vibe-coding/`:

#tabla(columns: (auto, 1fr), header: ([Fichero], [Qué es]),
  [`especificacion/historias.yaml`], [Las 18 historias: formato estándar, prioridad, puntos, sprint y criterios.],
  [`especificacion/features/`], [Un `.feature` por historia: todos los criterios en Gherkin: 78 escenarios, 109 casos de prueba al desplegar los ejemplos. *Son el contrato.*],
  [`especificacion/dominio.md`], [Datos y reglas de validación, los 33 mensajes literales, orden de los listados y supuestos.],
  [`especificacion/arquitectura.md`], [Tecnología, capas (pantallas → controles → entidades), controles de la E2, rutas y carpetas.],
  [`AGENTS.md`], [Instrucciones para la IA con 20 *guardrails* (G1–G20).],
  [`prompts/`], [Los prompts del proceso: arrancar, esqueleto y uno por historia, también para cambios.],
  [`REVISION.md`], [Lista de la revisión humana antes de entregar (puerta 3 de Vendimia).],
  [`app/`], [El resultado de nuestra prueba: la aplicación generada, con sus pruebas.],
)

== Guardrails principales

#grid(columns: (1fr, 1fr), column-gutter: 12pt,
  callout(title: [Lo que la IA no puede hacer], accent: brasa)[
    - Cambiar los `.feature` o saltarse escenarios (G4, G5).
    - Inventar funciones o reglas que no estén escritas (G1, G2).
    - Poner reglas de negocio en las pruebas (G6).
    - Guardar contraseñas sin cifrar o usar datos reales (G12, G15).
    - Añadir dependencias sin pedirlo (G16).
  ],
  callout(title: [Lo que tiene que hacer], accent: sinapsis)[
    - Seguir las capas y los nombres del diseño de la E2 (G8, G9).
    - Guardar cada operación con su apunte en la misma transacción (G10).
    - Usar los mensajes exactos de `dominio.md` (G7).
    - Trabajar historia a historia y ejecutar todas las pruebas cada vez (G17).
    - Apuntar sus decisiones y dudas (G2, G18).
  ])

== Proceso

#figure(flujo(size: 8.5pt, (
  ([*Definir* \ historia y Gherkin], sinapsis), ([*Puerta 1* \ la bodega aprueba], brasa),
  ([*Generar* \ AGENTS.md + prompt 3], sinapsis), ([*Probar* \ behave + pytest], sinapsis),
  ([*Puerta 3* \ REVISION.md], brasa))), caption: [Cómo se genera o se cambia una historia. Es el ciclo de Vendimia.])

Para *cambiar* el programa más adelante se sigue el mismo camino: se cambia la historia y su `.feature`, la bodega lo aprueba, se lanza el prompt de esa historia y se ejecutan *todas* las pruebas. Si alguna falla, se corrige el código, no la prueba.

== Resultado de la prueba

Hemos seguido el proceso completo con un modelo de IA, sin escribir a mano el código de la aplicación:

#grid(columns: (1fr, 1fr, 1fr, 1fr), column-gutter: 8pt,
  ..((stat-n: "107/107", t: [escenarios automáticos en verde]), (stat-n: "21/21", t: [pruebas unitarias y de pantallas]),
     (stat-n: "1", t: [error encontrado en la especificación]), (stat-n: "2", t: [decisiones pendientes con la bodega])).map(x =>
    block(width: 100%, fill: niebla, inset: 10pt, stroke: (top: 3pt + sinapsis), {
      align(center, text(font: headingfont, size: 20pt, weight: 700, fill: petroleo, x.stat-n))
      align(center, text(size: 8.5pt, x.t))
    })))

- Los dos escenarios de HU-09.2 (caída del servidor) son pruebas manuales de la instalación real.
- El error de la especificación era un ejemplo de búsqueda imposible de cumplir. Al ejecutar las pruebas falló; se corrigió el `.feature`, no el código. Para eso están las puertas.
- Las decisiones que tomó la IA están en `app/DECISIONES.md`. Dos son de pantalla y os las enseñaremos para que decidáis.

Para repetirlo: `cd vibe-coding/app`, instalar las dependencias y ejecutar `behave --tags=-manual` y `pytest` (instrucciones en `vibe-coding/README.md`).
