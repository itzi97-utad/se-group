// Guía de Samuel para la exposición final · 11 de diciembre de 2026. Documento interno (no se entrega).
#import "/templates/lib.typ": *
#show: neuranet-breve.with(
  doc-type: [Guía interna],
  title: [Exposición final · parte de Samuel (diapositivas 10–12)],
  project: [AñadaMaster],
  date: "11 de diciembre de 2026",
  author: "Samuel Porta Boylan",
  confidential: false,
  extra: (([Tiempo], [unos 3:30]), ([Antes], [Javier (coste total)]), ([Después], [Diego (historias e IA, diapositivas 13–17)])),
)
#let tabla(..a) = { set par(justify: false); set text(size: 9.5pt); neuranet-table(..a) }

= Cifras que hay que saber

#tabla(columns: (auto, 1fr), header: ([Cifra], [Qué es]),
  [*2 semanas*], [cada sprint; unos *20 puntos* por sprint],
  [*Sprint 1 · 22 puntos*], [8 historias: registrar un remolque completo y saber si su uva se acepta],
  [*Sprint 2 · 19 puntos*], [7 historias: corregir errores de la entrada de uva y gestionar al personal],
  [*Noviembre / marzo*], [cuándo tendría la bodega CoreBodega: con Scrum / con el PUD],
  [*25 semanas*], [mismo horizonte que el plan del PUD, para poder compararlos],
  [*1 h cada 2 semanas*], [lo que Scrum le pide al representante de la bodega (la revisión del sprint)],
)

= Diapositiva 10 · Si lo hubiéramos hecho con Scrum (1:15)

- Elegimos Scrum porque es el método ágil más usado. Los dos son iterativos; la diferencia es qué manda:
  - En el PUD, un *plan por fases* con sus documentos.
  - En Scrum, un *backlog ordenado* y una versión que funciona cada dos semanas.
- Encaja con lo que nos pasó: cliente con poco tiempo, muchas dudas y una fecha que no se mueve, la vendimia.
- Contar 3 filas de la tabla:
  - *Cliente:* una sola reunión → revisión cada dos semanas con el programa delante.
  - *Primera versión:* enero con el PUD → noviembre con Scrum.
  - *Pruebas:* al final de cada fase → en cada historia, porque la definición de hecho exige que pasen sus escenarios.

= Diapositiva 11 · Cómo lo habríamos hecho (1:00)

- *Roles:* Itziar Product Owner, yo Scrum Master, y Javier, Diego y yo como developers. En las revisiones, el representante de la bodega.
- *Eventos:* planificación, daily de 15 minutos, refinamiento semanal, revisión y retrospectiva.
- *Plan:* empezamos por CoreBodega porque tiene que estar lista para la vendimia. Sprint 0 con la arquitectura; en los sprints 1 y 2, la uva, el acceso y el personal.
- Resultado: CoreBodega usable a *finales de noviembre*, no en marzo.

= Diapositiva 12 · User Story Mapping (1:15)

- Se lee así: de izquierda a derecha, lo que hace el administrador (entrar, preparar la vendimia, recibir el remolque, revisar la uva, gestionar al personal); de arriba abajo, por sprints.
- *Sprint 1:* lo mínimo para hacer el recorrido entero: instalar, entrar, registrar un remolque y saber si su uva se acepta. Sin eso no hay vendimia.
- *Sprint 2:* corregir errores de la entrada y gestionar al personal.
- Lo que queda (registro de operaciones, copias y redundancia) va en los siguientes sprints.
- Conclusión: con Scrum, el mayor problema del proyecto (faltaban respuestas del cliente) pasa a ser una reunión fija cada dos semanas.

*Pase a Diego:* «Y Diego os enseña esas historias por dentro y cómo las hemos construido con IA.»

= Preguntas que pueden caer

#tabla(columns: (1fr, 1.6fr), header: ([Pregunta], [Respuesta corta]),
  [¿Qué perderíais con Scrum?], [Previsión del precio y la fecha de todo el alcance, menos documentación escrita del análisis, y exige una hora del cliente cada dos semanas.],
  [¿Cómo sería el contrato?], [Precio por sprint, o precio cerrado con alcance flexible: se cambian unas historias por otras del mismo tamaño.],
  [¿Qué es la definición de hecho?], [Pasan sus escenarios Gherkin y los anteriores, otra persona ha revisado el código, está instalada en pruebas, queda en el registro de operaciones y tiene su página en el manual.],
  [¿Por qué 20 puntos por sprint?], [Es una estimación para cuatro personas a tiempo parcial. Hasta tener un par de sprints reales no sabremos la velocidad de verdad.],
  [¿Lo habéis probado de verdad?], [Sí, con CoreBodega: los dos primeros sprints los construimos con IA, y la retrospectiva está en el acta NN-AM-ACT-03.],
  [¿Y Vendimia, vuestro modelo?], [También es iterativo e incremental. Scrum con las tres puertas de Vendimia es lo que elegiríamos.],
)
