// ============================================================
//  Acta de la retrospectiva ágil de CoreBodega · 9 de diciembre de 2026
//  Compilar:  ./templates/compilar.sh entrega-final/acta-retrospectiva-agil.typ
// ============================================================

#import "/templates/lib.typ": *

#show: neuranet-breve.with(
  doc-type: [Acta de reunión interna],
  title: [Retrospectiva de los sprints 1 y 2 de CoreBodega con Scrum e IA],
  client: [Bodegas Viña Alcorza],
  project: [AñadaMaster],
  reference: "NN-AM-ACT-03",
  date: "9 de diciembre de 2026",
  author: "Samuel Porta Boylan (Scrum Master)",
  extra: (
    ([Hora], [18:30 – 19:15]),
    ([Lugar], [Online]),
  ),
)
#let tabla(..a) = { set par(justify: false); set text(size: 9pt); neuranet-table(..a) }

= Asistentes
#neuranet-table(
  columns: (1fr, 1fr),
  header: ([Nombre], [Papel en Scrum]),
  [Itziar Morales Rodriguez], [Product Owner],
  [Samuel Porta Boylan], [Scrum Master (modera y levanta acta)],
  [Javier Cejuela García], [Developer · arquitectura],
  [Diego Herrera Rodríguez], [Developer · IA y calidad],
)

= Contexto

Después del post mortem del PUD (NN-AM-ACT-02) nos quedó una pregunta: ¿cómo habría ido AñadaMaster con una metodología ágil? Para verlo cogimos CoreBodega y lo rehicimos con Scrum, sin quitar las puertas de nuestro modelo Vendimia. Hicimos un backlog de 18 historias y un User Story Mapping, planificamos dos sprints y generamos la aplicación con IA a partir de los criterios en Gherkin (informe NN-AM-004, apartados 5 a 7). Esta acta es la retrospectiva. Formato: *bien, mal y mejorable*.

= Datos de los sprints

#tabla(columns: (1fr, auto, auto), header: ([Medida], [Sprint 1], [Sprint 2]),
  [Historias comprometidas / terminadas], [8 / 8], [7 / 7],
  [Puntos comprometidos / terminados], [22 / 22], [19 / 19],
  [Escenarios en verde al cerrar el sprint], [52 de 52], [100 de 100 (acumulado)],
  [Errores encontrados en la especificación], [0], [1 (HU-06.4)],
  [Decisiones pendientes con la bodega], [1], [2],
)
Nos sobró tiempo y adelantamos dos historias del sprint 3 (HU-08.2 y HU-09.1). En total quedaron 107 escenarios automáticos.

= El equipo

#tabla(columns: (auto, 1fr), header: ([], [Qué dijimos]),
  text(fill: sinapsis, weight: 700)[Bien], [
    - Escribir los criterios juntos (Samuel e Itziar) antes de construir evitó discusiones después: el «hecho» estaba claro.
    - Cada uno tenía un papel claro en las puertas: Itziar aprobaba los criterios, Javier la arquitectura y Diego la revisión.
    - La daily de 15 minutos fue suficiente para un equipo de cuatro que trabaja en remoto.
  ],
  text(fill: brasa, weight: 700)[Mal], [
    - El Scrum Master también escribía Gherkin y la PO también redactaba informes: los papeles se mezclan en un equipo tan pequeño.
    - La revisión del código generado se hizo con prisa en el sprint 2; la lista `REVISION.md` llegó tarde.
  ],
  text(fill: petroleo, weight: 700)[Mejorable], [
    - Hace falta una persona de la bodega en las revisiones del sprint; esta vez las hicimos sin cliente.
    - Rotar quién lanza la generación con IA, para que todos sepan hacerlo y nadie se convierta en cuello de botella.
  ],
)

= La metodología (Scrum con IA)

#tabla(columns: (auto, 1fr), header: ([], [Qué dijimos]),
  text(fill: sinapsis, weight: 700)[Bien], [
    - Los criterios en Gherkin funcionan como contrato: la IA programa contra ellos y las pruebas salen solas. 107 escenarios en verde y 21 pruebas unitarias.
    - Las pruebas *encontraron un error en la especificación* (un ejemplo de búsqueda imposible de cumplir) antes de que llegara al cliente. Se corrigió el `.feature`, no el código.
    - El story map dejó claro qué entra en cada sprint y por qué: el sprint 1 ya permite registrar un remolque de principio a fin.
    - Con IA, programar dejó de ser lo lento: el tiempo se fue en definir y revisar, como prevé Vendimia.
  ],
  text(fill: brasa, weight: 700)[Mal], [
    - Los pasos de Gherkin con tabla terminan en «:» y las primeras definiciones no casaban: 311 pasos sin definir en la primera ejecución. Lo arreglamos en minutos, pero hay que avisarlo en las instrucciones.
    - Sin cliente real, la revisión del sprint no validó nada de verdad: las decisiones D4 y D5 de pantalla siguen abiertas.
  ],
  text(fill: petroleo, weight: 700)[Mejorable], [
    - Añadir a la definición de hecho una revisión del texto del `.feature` por alguien que no lo escribió (habría cazado el error de HU-06.4).
    - Estimar en puntos siguió siendo intuitivo; con dos sprints reales tendríamos una velocidad de verdad.
    - Las historias de infraestructura (HU-09.2) no encajan en el ciclo de la IA: necesitan su propio plan de pruebas manuales.
  ],
)

= Comparación con el PUD

#tabla(columns: (1fr, 1fr), header: ([Con el PUD], [Con Scrum e IA]),
  [Diez semanas hasta tener el diseño de CoreBodega, sin una línea de código.], [Dos sprints hasta tener CoreBodega funcionando y probado.],
  [Dudas del cliente cubiertas con supuestos en una tabla.], [Las mismas dudas, pero visibles en el programa: «así funciona ahora, ¿es lo que queréis?».],
  [Calidad comprobada leyendo diagramas.], [Calidad comprobada ejecutando los criterios.],
)

*Qué concluimos.* Scrum con las puertas de Vendimia. Para un proyecto como AñadaMaster lo tenemos claro. Pero del PUD nos quedaríamos con dos cosas que nos han hecho falta igual: empezar por los casos de uso y tener un modelo de dominio.

= Acciones para el siguiente sprint
#neuranet-table(
  columns: (1fr, auto, auto),
  header: ([Acción], [Responsable], [Cuándo]),
  [Avisar en `AGENTS.md` de los «:» al final de los pasos con tabla], [Diego Herrera Rodríguez], [Hecho el 9/12],
  [Añadir la revisión cruzada del `.feature` a la definición de hecho], [Samuel Porta Boylan], [Sprint 3],
  [Enseñar D4 y D5 al representante de la bodega en la primera revisión con cliente], [Itziar Morales Rodriguez], [Enero de 2027],
  [Plan de pruebas de caída del servidor (HU-09.2) con el TCO elegido], [Javier Cejuela García], [Antes de Transición],
)
