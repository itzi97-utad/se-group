// ============================================================
//  Entrega final · Diapositivas para la exposición (5–15 min)
//  Compilar:  ./templates/compilar.sh entrega-final/presentacion.typ
// ============================================================

#import "/templates/lib.typ": *
#import "comun.typ": *

#let pieza(titulo, cuerpo, color: petroleo, alto: auto, size: 16pt) = block(width: 100%, height: alto, fill: niebla, inset: 14pt,
  stroke: (top: 4pt + color), {
    set par(justify: false, leading: 0.5em)
    text(font: headingfont, weight: 700, size: size * 1.15, fill: color, titulo)
    v(0.3cm)
    text(size: size, cuerpo)
  })
#let tabla(size: 14pt, ..a) = { set text(size: size); set par(justify: false); neuranet-table(..a) }
#let cifra(n, t, color: sinapsis) = block(width: 100%, height: 4.4cm, fill: niebla, inset: 14pt, stroke: (top: 4pt + color), {
  align(center, text(font: headingfont, size: 40pt, weight: 700, fill: petroleo, n))
  align(center, text(size: 15pt, t))
})
#let hu-por-id(id) = historias.find(x => x.id == id)

#title-slide(
  title: [AñadaMaster],
  subtitle: [Informe final: correcciones, coste total, ágil e IA],
  client: [Bodegas Viña Alcorza],
  author: "Itziar Morales · Samuel Porta · Javier Cejuela · Diego Herrera",
  date: "11 de diciembre de 2026",
)
#agenda-slide(("Qué hemos corregido", "Post mortem del PUD", "Equipos propios o nube", "¿Y con ágil?", "CoreBodega: historias y Gherkin", "Construido con IA"))

// ---------------------------------------------------------------- Itziar
#section-tag[1 · Correcciones · Itziar]
#slide(title: [Cómo nos hemos revisado])[
  #grid(columns: (1fr, 1fr, 1fr), column-gutter: 0.6cm,
    pieza([Completitud], [Cada documento frente al encargo. *Faltaba el TCO* entero.], color: brasa, alto: 6.5cm),
    pieza([Legibilidad], [Cada diagrama a tamaño real: solapes, cruces y una secuencia ilegible.], alto: 6.5cm),
    pieza([Coherencia], [Lo mismo dicho igual en todos los documentos; versión 1.1 con los cambios.], color: sinapsis, alto: 6.5cm))
  #v(0.6cm)
  #text(size: 17pt)[#correcciones.len() correcciones, todas en un registro: qué estaba mal, qué hemos hecho y dónde.]
]
#slide(title: [Algunas correcciones], fit: true)[
  #box(width: 30cm, tabla(size: 13pt, columns: (auto, 1fr, 1fr), header: ([Documento], [Qué estaba mal], [Qué hemos hecho]),
    ..correcciones.slice(0, 6).map(((a, b, c, d)) => (a, b, c)).flatten()))
]

#section-tag[2 · Post mortem · Itziar]
#slide(title: [Post mortem del Proceso Unificado])[
  #grid(columns: (1fr, 1fr), column-gutter: 0.8cm,
    pieza([Bien], [- Casos de uso como hilo de todo
      - Roles claros
      - Plantillas y PDF automáticos
      - Supuestos escritos], color: sinapsis, alto: 8.5cm),
    pieza([Mejoraríamos], [- Una sola reunión con el cliente
      - Mucho papel y nada ejecutable
      - Revisiones que nadie hizo
      - El TCO no tenía dueño], color: brasa, alto: 8.5cm))
]

// ---------------------------------------------------------------- Javier
#section-tag[3 · Coste total · Javier]
#slide(title: [A · Equipos propios])[
  #grid(columns: (1.25fr, 1fr), column-gutter: 1cm, align: horizon,
    arq-local(size: 12pt),
    pieza([En pocas palabras], [- Dos servidores iguales: uno trabaja, otro con la réplica
      - Copia cada noche en un NAS y fuera de la bodega
      - Armario ventilado y SAI
      - *#euros(total-local)* en 3 años], size: 15pt))
]
#slide(title: [B · Nube (AWS, región de España)])[
  #grid(columns: (1.25fr, 1fr), column-gutter: 1cm, align: horizon,
    scale(82%, reflow: true, arq-nube(size: 11pt)),
    pieza([En pocas palabras], [- Aplicación y base de datos duplicadas en dos zonas
      - La bodega entra por VPN: nada abierto a internet
      - Línea 4G si se corta la fibra
      - *#euros(total-nube)* en 3 años], color: sinapsis, size: 15pt))
]
#slide(title: [Coste a 3 años])[
  #grid(columns: (1fr, 1.1fr), column-gutter: 1cm, align: horizon,
    grid(rows: 2, row-gutter: 0.5cm,
      cifra(euros(total-local), [Equipos propios], color: petroleo),
      cifra(euros(total-nube), [Nube])),
    barras-tco(alto: 7cm, size: 13pt))
  #v(0.3cm)
  #text(size: 14pt, fill: muted)[Sin IVA. El desarrollo (#euros(tco-comun.at(0).at(1))) y el mantenimiento son iguales en las dos.]
]
#slide(title: [Recomendación: la nube])[
  #grid(columns: (1fr, 1fr), column-gutter: 0.8cm,
    pieza([Por qué], [- #calc.round((1 - total-nube / total-local) * 100)% más barata en 3 años
      - Cambio automático si falla un servidor (1–2 min)
      - Adiós al ordenador que se calienta
      - Sin nada abierto a internet: VPN], color: sinapsis, alto: 8.5cm),
    pieza([Ojo], [- Depende de internet → línea 4G de respaldo
      - Precios en dólares
      - Si la conexión falla a menudo, mejor la A: la aplicación es la misma], color: brasa, alto: 8.5cm))
]

// ---------------------------------------------------------------- Samuel
#section-tag[4 · ¿Y con ágil? · Samuel]
#slide(title: [Si lo hubiéramos hecho con Scrum], fit: true)[
  #box(width: 30cm, tabla(size: 14pt, columns: (auto, 1fr, 1fr), header: ([], [PUD (lo que hicimos)], [Scrum]),
    ..cambios-agil.slice(0, 6).map(((a, b, c)) => (strong(a), b, c)).flatten()))
]
#slide(title: [Cómo lo habríamos hecho], fit: true)[
  #box(width: 30cm, grid(columns: (0.75fr, 2fr), column-gutter: 0.8cm, align: horizon,
    tabla(size: 14pt, columns: (auto, auto), header: ([Rol], [Quién]), ..roles-scrum.map(((a, b, c)) => (a, b)).flatten()),
    plan-agil(row-height: 0.8cm, label-size: 11pt, day-label-size: 8.5pt, label-width: 7.2cm)))
  #v(0.3cm)
  #text(size: 15pt)[Sprints de 2 semanas · CoreBodega usable a finales de noviembre, no en marzo.]
]
#section-tag[4 · ¿Y con ágil? · Samuel]
#slide(title: [User Story Mapping de CoreBodega], fit: true)[
  #box(width: 34cm, usm(size: 9pt, etiqueta: 3.6cm))
]

// ---------------------------------------------------------------- Diego
#section-tag[5 · Historias y Gherkin · Diego]
#slide(title: [18 historias en 6 épicas])[
  #grid(columns: (1fr, 1fr, 1fr), column-gutter: 0.6cm,
    cifra([#historias.len()], [historias \ como / quiero / para]),
    cifra([≥ 2], [criterios de aceptación \ en cada historia], color: brasa),
    cifra([#historias.map(escenarios).sum()], [escenarios en Gherkin \ (extra)], color: petroleo))
  #v(0.5cm)
  #text(size: 17pt)[Todas las épicas de CoreBodega están en historias, y cada una tiene al menos dos criterios. Además los hemos escrito en Gherkin. El documento los saca de los mismos ficheros con los que probamos la aplicación.]
]
#slide(title: [Una historia de cerca: HU-06.3])[
  #grid(columns: (0.9fr, 1.6fr), column-gutter: 0.5cm, align: top,
    tarjeta(hu-por-id("HU-06.3"), size: 12.5pt),
    gherkin(hu-por-id("HU-06.3"), size: 8.6pt, escenario: 1))
]

#section-tag[6 · Construido con IA · Diego]
#slide(title: [El material para la IA])[
  #grid(columns: (1fr, 1fr, 1fr), column-gutter: 0.5cm, row-gutter: 0.5cm,
    pieza([Especificación], [`historias.yaml`, `.feature`, `dominio.md`, `arquitectura.md`], size: 14pt, alto: 5cm),
    pieza([Guardrails], [`AGENTS.md`: 20 reglas. No tocar los `.feature`, nada inventado, nada de datos reales…], color: brasa, size: 14pt, alto: 5cm),
    pieza([Proceso], [3 prompts, historia a historia, y la revisión humana `REVISION.md`], color: sinapsis, size: 14pt, alto: 5cm))
  #v(0.5cm)
  #flujo(size: 13pt, (
    ([*Definir*], sinapsis), ([*Puerta 1* \ cliente], brasa), ([*Generar* \ con IA], sinapsis),
    ([*Probar* \ behave], sinapsis), ([*Puerta 3* \ revisión], brasa)))
]
#slide(title: [Lo hemos probado])[
  #grid(columns: (1fr, 1fr, 1fr), column-gutter: 0.6cm,
    cifra([107/107], [casos automáticos en verde]),
    cifra([21/21], [pruebas unitarias y de pantallas], color: petroleo),
    cifra([1], [error encontrado *en la especificación*], color: brasa))
  #v(0.5cm)
  #block(width: 100%, fill: petroleo, inset: 14pt, text(font: monofont, size: 13pt, fill: white)[
    \$ behave \-\-tags=-manual \
    17 features passed, 0 failed, 1 skipped \
    107 scenarios passed, 0 failed, 2 skipped
  ])
  #v(0.3cm)
  #text(size: 15pt)[El error lo encontraron las pruebas. Arreglamos el `.feature`, no el código.]
]

#focus-slide[Gracias \ #text(size: 22pt, weight: 500, fill: chispa)[Soluciones de IA a tu medida]]
