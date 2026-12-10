// ============================================================
//  Guía de Itziar para la exposición final · 11 de diciembre de 2026
//  Documento interno (no se entrega). Diapositivas 1–5.
// ============================================================

#import "/templates/lib.typ": *

#show: neuranet-breve.with(
  doc-type: [Guía interna],
  title: [Exposición final · parte de Itziar (diapositivas 1–5)],
  project: [AñadaMaster],
  date: "11 de diciembre de 2026",
  author: "Itziar Morales Rodriguez",
  confidential: false,
  extra: (
    ([Tiempo], [unos 3:30]),
    ([Después], [Javier (TCO, diapositivas 6–9)]),
  ),
)
#let tabla(..a) = { set par(justify: false); set text(size: 9.5pt); neuranet-table(..a) }

= Cifras que hay que saber

#tabla(columns: (auto, 1fr), header: ([Cifra], [Qué es]),
  [*16*], [correcciones en el registro (capítulo 2 del informe)],
  [*25 semanas*], [plan nuevo del PUD: del 5 de octubre a finales de marzo, con las semanas 12 y 13 de Navidad sin trabajo],
  [*850 h*], [horas de desarrollo del TCO: 4 personas a unas 15 h por semana],
  [*6 meses*], [de margen antes de la vendimia (septiembre)],
  [*1*], [reunión con el cliente (16 de octubre); *13* dudas se quedaron abiertas],
  [*S-01 a S-17*], [supuestos escritos para avanzar sin respuesta del cliente],
  [*17.527 € / 10.420 €*], [TCO a 3 años: equipos propios / nube (lo cuenta Javier)],
  [*18 · 6 · ≥ 2*], [historias, épicas y criterios por historia (lo cuenta Diego)],
)

= Diapositiva 1 · Portada (15 s)

- Somos Neuranet. Os presentamos el informe final de AñadaMaster para Bodegas Viña Alcorza.
- Presentar al equipo: Samuel, Javier, Diego y yo.

= Diapositiva 2 · Orden del día (15 s)

- Yo os cuento qué hemos corregido y el post mortem.
- Javier, cuánto costaría que AñadaMaster no se pare.
- Samuel, cómo habría ido con Scrum.
- Diego, las historias de CoreBodega y la aplicación hecha con IA.

= Diapositiva 3 · Cómo nos hemos revisado (45 s)

- Hemos repasado todo lo entregado con tres preguntas:
  - *¿Está todo lo que se pedía?* No: faltaba el TCO entero.
  - *¿Se lee bien?* Mirando cada diagrama a tamaño real: había solapes y una secuencia que no se leía.
  - *¿Dice lo mismo en todos los documentos?* Ahora sí, y cada uno tiene una versión 1.1 que dice qué ha cambiado.
- Son *16 correcciones*, todas en un registro: qué estaba mal, qué hemos hecho y dónde está.

= Diapositiva 4 · Algunas correcciones (1:15)

No hace falta leer la tabla. Contar tres:

+ *El TCO.* No estaba y ahora está completo. Javier lo cuenta en un momento.
+ *El plan era demasiado largo.* Duraba casi un año, contado en meses, y no cuadraba con nuestras propias horas. Ahora son *25 semanas*: 850 h entre 4 personas a 15 h por semana. El sistema queda en uso a finales de marzo, seis meses antes de la vendimia.
+ *Los artefactos.* Antes eran una lista mezclada en una celda. Ahora cada fase tiene su tabla: qué artefacto es (con su nombre del PUD), dónde está y si está hecho o planificado.

Si sobra tiempo: los diagramas que se solapaban (stakeholders, dominio, diseño) están arreglados, hay 6 secuencias nuevas y el mapa tiene ahora 15 stakeholders.

= Diapositiva 5 · Post mortem del PUD (1:30)

*Lo que ha ido bien*
- Empezar por los *casos de uso*: de ahí han salido las clases, las secuencias, el backlog y ahora las pruebas.
- *Roles claros* y *fechas claras*: cada uno sabía qué revisar y todas las entregas llegaron a tiempo.
- *Supuestos escritos*: con una sola reunión, nos dejaron seguir sin esperar respuestas.

*Lo que mejoraríamos*
- *Una sola reunión con el cliente.* El PUD cuenta con una en cada fase. Nos quedaron 13 dudas abiertas.
- *Mucho papel y nada ejecutable.* Acabamos Elaboración sin una arquitectura que se pueda ejecutar.
- *Revisiones que nadie hizo.* Las hojas de revisión se quedaron vacías, y se notó en los diagramas.
- *El TCO no tenía dueño*, y por eso se quedó fuera.

*Qué hemos cambiado:* cada documento tiene responsable y revisor con fecha, cada fase acaba con algo que se pueda ejecutar y pediremos una reunión corta al final de cada iteración.

*Pase a Javier:* «Y ahora Javier os cuenta lo que faltaba: cuánto cuesta que AñadaMaster no se pare.»

= Preguntas que pueden caer

#tabla(columns: (1fr, 1.6fr), header: ([Pregunta], [Respuesta corta]),
  [¿Por qué solo una reunión con el cliente?], [El cliente tenía poco tiempo. Las dudas las cubrimos con supuestos escritos (S-01 a S-17), y a partir de ahora pedimos una reunión corta en cada iteración.],
  [¿Qué es un artefacto del PUD?], [Lo que produce cada fase: documento de visión, modelo de casos de uso, modelo de diseño, arquitectura, código, manual… En NN-AM-003 (§4.1) está la tabla por fase.],
  [¿De dónde salen las 25 semanas?], [De las 850 h del TCO: 4 personas a 15 h por semana son unas 14 semanas de trabajo, más Inicio, Elaboración, Transición y Navidad.],
  [¿En qué fase estáis?], [Inicio, cerrada. Elaboración: análisis y diseño hechos; falta la arquitectura ejecutable (semanas 10–11). Construcción y Transición, planificadas.],
  [¿Por qué se os olvidó el TCO?], [No tenía responsable. Ahora cada documento tiene un responsable y un revisor con fecha.],
  [¿Qué es Vendimia?], [Nuestro modelo: la IA construye y las personas aprueban en tres puertas. Los criterios los aprueba Itziar, la arquitectura Javier y la revisión Diego.],
  [¿Volveríais a usar el PUD?], [Para este proyecto, mejor Scrum con las puertas de Vendimia (lo cuenta Samuel). Del PUD nos quedamos con empezar por los casos de uso y con el modelo de dominio.],
)
