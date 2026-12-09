// ============================================================
//  Reparto de tareas para cerrar la entrega final · 9 de diciembre de 2026
//  Documento interno del equipo (no se entrega).
//  Compilar:  ./templates/compilar.sh entrega-final/notas/tareas.typ
// ============================================================

#import "/templates/lib.typ": *

#show: neuranet-breve.with(
  doc-type: [Reparto interno],
  title: [Qué hace cada uno para cerrar la entrega final],
  project: [AñadaMaster],
  date: "9 de diciembre de 2026",
  author: "Itziar Morales Rodriguez",
  confidential: false,
  extra: (
    ([Entrega], [Miércoles 9 de diciembre, 23:55]),
    ([Exposición], [Viernes 11 de diciembre]),
  ),
)
#let tabla(..a) = { set par(justify: false); set text(size: 9.5pt); neuranet-table(..a) }

= Cómo está

Todo lo que pide la entrega ya está en la rama `finalProyect`: correcciones (16, incluido el TCO), acta post mortem, informe ágil con su acta, User Story Mapping y las 18 historias de CoreBodega con al menos 2 criterios cada una. El Gherkin y la app hecha con IA van de extra.

Además hemos arreglado las dos cosas que el profe nos dijo de la E3:

- El plan del PUD duraba casi un año. Ahora son *25 semanas*, que cuadran con las 850 h del TCO.
- Los artefactos de cada fase estaban mal. Ahora hay una tabla por fase (qué artefacto es, dónde está y si está hecho) y una diapositiva por fase en la presentación de E3.

Lo que falta es revisar, ensayar y subir.

*Cómo trabajamos mañana:* cada uno hace sus cambios en su rama, sale de `finalProyect`, y me avisa por el grupo. Yo los junto.

#text(fill: brasa, weight: 700)[Hora límite para cambios: miércoles a las 18:00.] Después solo se corrigen erratas.

= Diego · presentación final

- Repasar las 17 diapositivas (`entrega-final/presentacion.pdf`) y cambiar lo que haga falta.
- Confirmar quién presenta cada parte (propuesta abajo).
- Hacer las guías nuevas para cada uno: qué decir en cada diapositiva y posibles preguntas.
- Preparar la demo: `behave --tags=-manual` dentro de `entrega-final/vibe-coding/app`. Plan B por si falla: una captura con los 107 casos en verde.
- Ensayo con cronómetro, entre 5 y 15 minutos (apuntamos a unos 13).
- Ojo: lo que *sí* se pide son las historias con al menos 2 criterios (30 %). El Gherkin y la IA son extra, así que conviene empezar tu parte por las historias.

= Samuel · revisión del texto

- Leer el informe final (`documento.pdf`) y las dos actas buscando faltas, frases raras o datos que no cuadren.
- Mirar con más calma el capítulo 5 (ágil) y el 6 (User Story Mapping), porque son los que presentas.
- Comprobar que cada fila del registro de correcciones (capítulo 2) apunta al apartado correcto de NN-AM-002 y NN-AM-003.
- Apuntar lo que encuentres (página y qué cambiar) y pasármelo, o corregirlo tú en tu rama.

= Javier · números y diagramas

- Revisar el TCO (capítulo 3): que las sumas cuadren (local 17.527 €, nube 10.420 €) y que sepas de dónde sale cada precio, porque lo presentas tú.
- Abrir los PDF corregidos de E2 y E3 y comprobar que los diagramas arreglados se leen bien (stakeholders, clases, secuencia de Detalle Materia Prima).
- Comprobar el plan nuevo de 25 semanas de E3 (apartado 4.1): que las fechas y las horas cuadran.

= Itziar · juntar y entregar

- Juntar los cambios de todos en `finalProyect` y hacer push.
- Preparar las copias para Blackboard con nuestro formato de nombre y el `.zip` de `vibe-coding/`.
- Subir y darle a *enviar* (no vale solo guardar) antes de las 23:55. Objetivo: subido a las 20:00.

= Diapositivas (propuesta, Diego decide)

#tabla(columns: (auto, 1fr, auto, auto), header: ([Diap.], [Qué hay], [Quién], [Tiempo]),
  [1–2], [Portada y orden del día], [Itziar], [0:30],
  [3–4], [Cómo nos hemos revisado y algunas correcciones (TCO, plan de 25 semanas, artefactos)], [Itziar], [1:30],
  [5], [Post mortem del PUD], [Itziar], [1:30],
  [6–7], [TCO: equipos propios y nube], [Javier], [1:30],
  [8–9], [Coste a 3 años y recomendación (la nube)], [Javier], [1:30],
  [10–11], [Si lo hubiéramos hecho con Scrum: qué cambia y el plan], [Samuel], [2:00],
  [12], [User Story Mapping de los dos primeros sprints], [Samuel], [1:30],
  [13–14], [Las 18 historias con sus criterios y una de cerca (HU-06.3)], [Diego], [1:30],
  [15–16], [Extra: material para la IA y la prueba (demo)], [Diego], [1:30],
  [17], [Gracias y preguntas], [Diego], [—],
)
Total: unos 13 minutos. Todos presentamos algo.
