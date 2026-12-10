// Guía de Diego para la exposición final · 11 de diciembre de 2026. Documento interno (no se entrega).
#import "/templates/lib.typ": *
#show: neuranet-breve.with(
  doc-type: [Guía interna],
  title: [Exposición final · parte de Diego (diapositivas 13–17)],
  project: [AñadaMaster],
  date: "11 de diciembre de 2026",
  author: "Diego Herrera Rodríguez",
  confidential: false,
  extra: (([Tiempo], [unos 3:00]), ([Antes], [Samuel (Scrum y story map)]), ([Después], [preguntas del público])),
)
#let tabla(..a) = { set par(justify: false); set text(size: 9.5pt); neuranet-table(..a) }

= Cifras que hay que saber

#tabla(columns: (auto, 1fr), header: ([Cifra], [Qué es]),
  [*18 · 6*], [historias de usuario en 6 épicas: todas las de CoreBodega],
  [*≥ 2*], [criterios de aceptación en cada historia (es lo que pedían: 30 %)],
  [*78*], [escenarios en Gherkin (extra)],
  [*107/107*], [casos automáticos en verde con `behave --tags=-manual`],
  [*21/21*], [pruebas unitarias y de pantallas],
  [*1*], [error encontrado por las pruebas, y estaba en la especificación (HU-06.4), no en el código],
  [*20*], [reglas de `AGENTS.md` para la IA],
)

= Diapositiva 13 · 18 historias en 6 épicas (45 s)

- Todas las épicas de CoreBodega están en historias, con el formato *como / quiero / para*.
- Cada historia tiene *al menos dos criterios* de aceptación. Esto es lo obligatorio.
- Además, como extra, los criterios están en Gherkin: 78 escenarios. Con esos mismos criterios hemos probado la aplicación.

= Diapositiva 14 · HU-06.3 de cerca (45 s)

- Leer la tarjeta: *Como* administrador, *quiero* que el sistema compare el grado de cada línea con el mínimo de su variedad, *para* decidir en el momento si la uva se usa o va a abono. Es imprescindible, 3 puntos, sprint 1.
- A la derecha, el mismo criterio en Gherkin: *Dado* un grado mínimo, *Cuando* llega una variedad con su grado, *Entonces* se acepta o se rechaza.
- La idea: el criterio está escrito de forma que se puede ejecutar como prueba.

= Diapositiva 15 · El material para la IA (45 s)

- *Especificación:* las historias, los `.feature`, el dominio y la arquitectura.
- *Guardrails:* `AGENTS.md`, con 20 reglas. Por ejemplo: la IA no puede tocar los `.feature`, no inventa nada y no usa datos reales.
- *Proceso:* 3 prompts, historia a historia, y al final una persona revisa el código con `REVISION.md`.
- El flujo es el de Vendimia: definir, puerta del cliente, generar, probar y puerta de revisión.

= Diapositiva 16 · Lo hemos probado (40 s, demo si da tiempo)

- 107 de 107 casos en verde y 21 de 21 pruebas unitarias.
- Lo mejor: las pruebas encontraron un error *en nuestra especificación* (un ejemplo de búsqueda imposible de cumplir). Lo arreglamos en el `.feature` y el código no se tocó.
- *Demo:* en `entrega-final/vibe-coding/app`, `behave --tags=-manual`. *Plan B:* enseñar la salida que ya está en la diapositiva.

= Diapositiva 17 · Gracias (15 s)

- «Gracias. ¿Alguna pregunta?» Las preguntas de cada parte las responde quien la presentó.

= Preguntas que pueden caer

#tabla(columns: (1fr, 1.6fr), header: ([Pregunta], [Respuesta corta]),
  [¿Qué es Gherkin?], [Una forma de escribir criterios con *Dado / Cuando / Entonces* que se pueden ejecutar como pruebas. Lo usamos en español.],
  [¿La IA lo ha hecho todo?], [La IA programa, pero las personas aprueban en tres puertas: Itziar los criterios, Javier la arquitectura y yo la revisión del código.],
  [¿Qué pasa si la IA se inventa algo?], [Las reglas de `AGENTS.md` se lo prohíben, y lo que decide la IA queda apuntado en `DECISIONES.md` para revisarlo.],
  [¿Por qué hay 2 escenarios sin ejecutar?], [Son los de HU-09.2, la caída del servidor. Hay que probarlos a mano con la instalación real.],
  [¿Cómo se cambia algo más adelante?], [Se cambia la historia y su `.feature`, la bodega da el visto bueno, se lanza el prompt de esa historia y se pasan todas las pruebas.],
  [¿Cuánto tardasteis?], [Los dos primeros sprints de CoreBodega, en un día.],
)
