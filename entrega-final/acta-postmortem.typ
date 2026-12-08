// ============================================================
//  Acta post mortem del Proceso Unificado · 9 de diciembre de 2026
//  Compilar:  ./templates/compilar.sh entrega-final/acta-postmortem.typ
// ============================================================

#import "/templates/lib.typ": *

#show: neuranet-breve.with(
  doc-type: [Acta de reunión interna],
  title: [Post mortem del Proceso Unificado en AñadaMaster],
  client: [Bodegas Viña Alcorza],
  project: [AñadaMaster],
  reference: "NN-AM-ACT-02",
  date: "9 de diciembre de 2026",
  author: "Itziar Morales Rodriguez",
  extra: (
    ([Hora], [17:00 – 18:15]),
    ([Lugar], [Online]),
  ),
)
#let tabla(..a) = { set par(justify: false); set text(size: 9pt); neuranet-table(..a) }

= Asistentes
#neuranet-table(
  columns: (1fr, 1fr),
  header: ([Nombre], [Cargo en Neuranet]),
  [Itziar Morales Rodriguez], [CEO & Project Manager (modera y levanta acta)],
  [Samuel Porta Boylan], [Business Analyst],
  [Javier Cejuela García], [Software Architect],
  [Diego Herrera Rodríguez], [Lead Developer (AI & QA)],
)

= Orden del día
+ Datos del proyecto hasta hoy.
+ Qué ha funcionado bien y qué mejoraríamos: el equipo.
+ Qué ha funcionado bien y qué mejoraríamos: el Proceso Unificado (PUD).
+ Acuerdos y acciones.

Cada uno trajo sus notas por escrito antes de la reunión, para que hablara todo el mundo y no solo quien más habla.

= Datos del proyecto

#tabla(columns: (auto, 1fr, auto), header: ([Entrega], [Qué se entregó], [Resultado]),
  [E1 · 22/10], [Empresa, marca, roles y casos de uso; acta de la reunión con el cliente.], [10],
  [E2 · 12/11], [Visión, stakeholders, 15 casos de uso especificados, clases, estados y 8 secuencias.], [7],
  [E3 · 03/12], [Modelo Vendimia, backlog y PUD (Gantt, artefactos por fase).], [Sin nota aún],
)
Fases del PUD: Inicio terminada; Elaboración con el análisis y el diseño hechos pero *sin arquitectura ejecutable*; Construcción y Transición, solo planificadas. Reuniones con el cliente: una.

= El equipo

#tabla(columns: (1fr, 1fr), header: ([Ha funcionado bien], [Mejoraríamos]),
  [*Roles claros desde el principio.* Cada uno sabía qué le tocaba revisar y quién respondía en la defensa.],
  [*Revisiones que se quedan en el aire.* Las hojas de revisión de la E2 se repartieron, pero nadie las rellenó. La nota (un 7) refleja fallos de legibilidad que una revisión habría cazado.],
  [*Herramientas comunes.* Plantillas de Typst con la marca, diagramas guardados como ficheros y PDF que se generan solos en GitHub: todo sale igual y nadie compila a mano.],
  [*La redacción se concentró en pocas personas.* El resto revisaba tarde. Repartir los capítulos desde el principio equilibra el trabajo y reduce el riesgo.],
  [*Exposiciones repartidas.* Han presentado los cuatro en alguna entrega, con guías y chuletas preparadas.],
  [*Apartados sin dueño.* El TCO estaba en el PDF del enunciado, pero no en Blackboard, y nadie lo reclamó: se perdió hasta hoy.],
  [*Trabajo híbrido.* Las reuniones online cortas y el repositorio compartido funcionaron.],
  [*Plazos muy justos.* Las correcciones de última hora no dejaban tiempo para una segunda lectura.],
)

= La metodología: Proceso Unificado

#tabla(columns: (1fr, 1fr), header: ([Ha funcionado bien], [Mejoraríamos]),
  [*Dirigido por casos de uso.* De los casos de uso han salido las clases, las secuencias, las épicas del backlog y ahora las pruebas: todo es trazable.],
  [*Una sola reunión con el cliente.* El PUD da por hecho que el cliente valida en cada fase; dejamos 13 dudas abiertas que tuvimos que cubrir con supuestos.],
  [*Hitos de fase.* Obligan a cerrar cosas: al final de Inicio teníamos visión, stakeholders y casos de uso acordados.],
  [*Mucho documento antes de código.* Terminamos Elaboración sin arquitectura ejecutable: nada demuestra todavía que el diseño funciona.],
  [*Disciplinas de apoyo.* Control de versiones y gestión de la configuración desde el primer día.],
  [*Coherencia cara.* Con 15 casos de uso, 4 diagramas de clases y 8 secuencias, cada cambio del cliente obliga a revisar varios diagramas.],
  [*Documentación útil para el cliente.* Las especificaciones y los supuestos le dejan ver qué entendimos.],
  [*Plan rígido.* El Gantt da la primera versión usable en mayo de 2027, muy cerca de la vendimia, sin margen si algo falla.],
)

= Acuerdos

+ Cada entregable tiene un *responsable* y un *revisor*, con fecha de revisión dos días antes de la entrega. Sin revisión firmada, no se entrega.
+ Al empezar cada entrega, se cruza el enunciado con Blackboard y cada apartado recibe un dueño en el README.
+ Cada fase o iteración termina con *algo que se ejecuta*, aunque sea pequeño.
+ Pedir al cliente una reunión breve al final de cada iteración, con las dudas por escrito.
+ Probar un método ágil en CoreBodega (Scrum con las puertas de Vendimia) y comparar: ver el acta NN-AM-ACT-03.

= Acciones
#neuranet-table(
  columns: (1fr, auto, auto),
  header: ([Acción], [Responsable], [Fecha límite]),
  [Corregir las entregas 1–3 y registrar los cambios (NN-AM-004, apartado 1)], [Itziar Morales Rodriguez], [10/12/2026],
  [Hacer el estudio de coste total que faltaba], [Javier Cejuela García], [10/12/2026],
  [Pasar todas las épicas de CoreBodega a historias con Gherkin], [Samuel Porta Boylan], [10/12/2026],
  [Preparar el material de IA y generar CoreBodega como prueba], [Diego Herrera Rodríguez], [10/12/2026],
  [Pedir al cliente la próxima reunión con las dudas S-01 a S-17], [Itziar Morales Rodriguez], [Enero de 2027],
)
