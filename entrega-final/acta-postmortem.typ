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

Antes de la reunión, cada uno apuntó en casa qué había ido bien y qué no. Lo hicimos así para que hablara todo el mundo y no solo el que más habla.

= Datos del proyecto

#tabla(columns: (auto, auto, 1fr), header: ([Fecha], [Documento], [Qué incluía]),
  [22/10], [NN-AM-001], [Empresa, marca, roles y casos de uso; acta de la reunión con el cliente.],
  [12/11], [NN-AM-002], [Visión, stakeholders, 15 casos de uso especificados, clases, estados y 8 secuencias.],
  [03/12], [NN-AM-003], [Modelo Vendimia, backlog y PUD (Gantt y artefactos de cada fase).],
)
Del PUD solo hemos cerrado la fase de Inicio. De Elaboración tenemos el análisis y el diseño, pero *ninguna arquitectura que se pueda ejecutar*. Construcción y Transición se quedan en el plan, sin empezar. Con el cliente nos hemos reunido una vez.

= El equipo

#tabla(columns: (1fr, 1fr), header: ([Ha funcionado bien], [Mejoraríamos]),
  [*Roles claros desde el principio.* Cada uno sabía qué le tocaba revisar y quién respondía en la defensa.],
  [*Revisiones que se quedan en el aire.* En NN-AM-002 repartimos hojas de revisión, pero nadie las rellenó. Se colaron fallos de legibilidad en los diagramas que una segunda lectura habría visto.],
  [*Herramientas comunes.* Plantillas de Typst con la marca, diagramas guardados como ficheros y PDF que se generan solos en GitHub: todo sale igual y nadie compila a mano.],
  [*La redacción se concentró en pocas personas.* El resto revisaba tarde. Repartir los capítulos desde el principio equilibra el trabajo y reduce el riesgo.],
  [*Presentaciones repartidas.* Todos hemos presentado alguna vez al cliente, y siempre con guías preparadas.],
  [*Apartados sin dueño.* El TCO venía en el encargo, pero nadie se hizo cargo de él y se nos quedó fuera hasta ahora.],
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
  [*Plan mal medido y rígido.* El primer Gantt duraba casi un año porque no lo cuadramos con las horas. Ya está corregido (25 semanas), pero sigue fijado al principio: la bodega no ve nada funcionando hasta enero.],
)

= Acuerdos

+ Cada documento tendrá un *responsable* y un *revisor*. La revisión se hace dos días antes de enviarlo, y si no está revisado no se envía.
+ Al empezar cada documento repasamos el encargo punto por punto y le ponemos un responsable a cada apartado.
+ Cada fase o iteración termina con *algo que se ejecuta*, aunque sea pequeño.
+ Pedir al cliente una reunión breve al final de cada iteración, con las dudas por escrito.
+ Probar un método ágil en CoreBodega (Scrum con las puertas de Vendimia) y comparar: ver el acta NN-AM-ACT-03.

= Acciones
#neuranet-table(
  columns: (1fr, auto, auto),
  header: ([Acción], [Responsable], [Fecha límite]),
  [Corregir NN-AM-001 a NN-AM-003 y apuntar los cambios (NN-AM-004, apartado 2)], [Itziar Morales Rodriguez], [09/12/2026],
  [Hacer el estudio de coste total que faltaba], [Javier Cejuela García], [09/12/2026],
  [Pasar todas las épicas de CoreBodega a historias con Gherkin], [Samuel Porta Boylan], [09/12/2026],
  [Preparar el material de IA y generar CoreBodega como prueba], [Diego Herrera Rodríguez], [09/12/2026],
  [Pedir al cliente la próxima reunión con las dudas S-01 a S-17], [Itziar Morales Rodriguez], [Enero de 2027],
)
