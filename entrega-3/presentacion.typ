// ============================================================
//  Entrega 3 · Diapositivas para la exposición (5–15 min)
//  Compilar:  ./templates/compilar.sh entrega-3/presentacion.typ
// ============================================================

#import "/templates/lib.typ": *
#import "/templates/neuranet-uml.typ": *
#import "/entrega-2/comun.typ": reservas, bodega, diseno-reservas, secuencias
#import "comun.typ": *

#let pieza(titulo, cuerpo, color: petroleo, alto: auto) = block(width: 100%, height: alto, fill: niebla, inset: 14pt,
  stroke: (top: 4pt + color), {
    set par(justify: false, leading: 0.5em)
    text(font: headingfont, weight: 700, size: 19pt, fill: color, titulo)
    v(0.3cm)
    text(size: 16pt, cuerpo)
  })
#let tabla(size: 14pt, ..a) = { set text(size: size); set par(justify: false); neuranet-table(..a) }

#title-slide(
  title: [AñadaMaster],
  subtitle: [Nuestro modelo, el backlog y el Proceso Unificado],
  client: [Bodegas Viña Alcorza],
  author: "Itziar Morales · Samuel Porta · Javier Cejuela · Diego Herrera",
  date: "4 de diciembre de 2026",
)
#agenda-slide(("Vendimia, nuestro modelo", "Backlog", "Proceso Unificado"))

#section-tag[1 · Vendimia]
#slide(title: [Vendimia en una frase])[
  #text(size: 24pt)[La IA programa; *las personas deciden* qué se construye y cuándo está bien.]
  #v(0.8cm)
  #grid(columns: (1fr, 1fr, 1fr), column-gutter: 0.6cm,
    pieza([Iterativo e incremental], [Historia a historia, con entregas pequeñas.], alto: 4.5cm),
    pieza([Con IA], [Escribir código ya no es lo lento: lo es definir y comprobar.], color: sinapsis, alto: 4.5cm),
    pieza([El nombre], [Como la uva: cada remolque se comprueba antes de aceptarlo.], color: brasa, alto: 4.5cm))
]
#slide(title: [Cómo funciona])[
  #text(size: 18pt)[Primero, una preparación: visión, casos de uso, arquitectura y backlog. Después, cada historia:]
  #v(0.8cm)
  #ciclo(size: 15pt)
  #v(0.6cm)
  #text(size: 16pt)[Si no pasa una puerta, vuelve atrás con el motivo por escrito.]
]

#section-tag[1 · Vendimia]
#slide(title: [Roles])[
  #tabla(size: 17pt, columns: (auto, auto, 1fr), header: ([Rol], [Quién], [Responsabilidad]), ..roles.flatten())
  #v(0.5cm)
  #text(size: 17pt)[Quien genera el código no es quien lo aprueba.]
]
#slide(title: [Elementos clave])[
  #grid(columns: (1fr, 1fr, 1fr), column-gutter: 0.5cm, row-gutter: 0.5cm,
    ..elementos.map(((t, c)) => pieza(t, c, alto: 5.6cm)))
]
#slide(title: [Ventajas e inconvenientes])[
  #grid(columns: (1fr, 1fr), column-gutter: 0.8cm,
    pieza([Ventajas], list(..ventajas), color: sinapsis, alto: 9cm),
    pieza([Inconvenientes], list(..inconvenientes), color: brasa, alto: 9cm))
]
#slide(title: [Frente a otros modelos])[
  #tabla(size: 16pt, columns: (auto, 1.3fr, 1fr), header: ([Frente a], [Qué gana], [Qué pierde]), ..comparacion.map(((a, b, c)) => (strong(a), b, c)).flatten())
]
#slide(title: [Dónde usarlo])[
  #grid(columns: (1fr, 1fr), column-gutter: 0.8cm,
    pieza([Encaja], [- Equipos pequeños
      - Programas de gestión como AñadaMaster
      - Requisitos que cambian y cliente disponible
      - Cliente que quiere seguir modificando con IA], color: sinapsis, alto: 8cm),
    pieza([No encaja], [- Sistemas donde un fallo pone en riesgo a personas
      - Contratos con todo cerrado y documentado antes
      - Código o datos que no pueden salir fuera
      - Equipos que no saben revisar código generado], color: brasa, alto: 8cm))
]

#section-tag[2 · Backlog]
#slide(title: [10 épicas para todo AñadaMaster], fit: true)[#box(width: 27cm, tabla-epicas(size: 12pt))]
#slide(title: [EP-06 · Entrada de uva], fit: true)[
  #box(width: 30cm, grid(columns: (1fr, 1fr), gutter: 0.4cm, ..historias.map(h => tarjeta-historia(h, size: 13pt))))
]

#section-tag[3 · Proceso Unificado]
#slide(title: [Planificación], fit: true)[#box(width: 24cm, gantt(row-height: 0.8cm, label-size: 11pt, day-label-size: 10pt, label-width: 9cm))]
#slide(title: [Cuatro fases en 25 semanas])[
  #tabla(size: 17pt, columns: (auto, auto, 1fr, 1fr), header: ([Fase], [Semanas], [Hito], [Estado]), ..fases.flatten())
  #v(0.4cm)
  #text(size: 15pt)[850 h de desarrollo · 4 personas × 15 h/semana · en uso a finales de marzo, 6 meses antes de la vendimia.]
]
#slide(title: [Inicio · artefactos])[
  #grid(columns: (1fr, 1fr), column-gutter: 0.8cm, align: horizon,
    tabla-artefactos("inicio", size: 13pt), usecase-diagram(reservas, max-scale: 1.5))
]
#slide(title: [Casos de uso · CoreBodega], fit: true)[#usecase-diagram(bodega, max-scale: 3)]
#slide(title: [Elaboración · artefactos])[
  #grid(columns: (1fr, 1fr), column-gutter: 0.8cm, align: horizon,
    tabla-artefactos("elaboracion", size: 13pt), componentes(size: 12pt))
]
#slide(title: [Secuencia · Factura (CU-06)], fit: true)[#sequence-two-columns(secuencias.at(4).d)]
#slide(title: [Elaboración: arquitectura])[
  #grid(columns: (1fr, 1.3fr), column-gutter: 1cm, align: horizon, componentes(size: 13pt), despliegue(size: 13pt))
]

#section-tag[3 · Proceso Unificado]
#slide(title: [Construcción (planificada)])[
  #tabla(size: 16pt, columns: (auto, 1fr, 2fr), header: ([Iteración], [Cuándo], [Se da por buena si…]),
    [C1], [semanas 14–16], [Se puede entrar y gestionar productos y clientes.],
    [C2], [semanas 17–19], [Un pedido llega desde la reserva hasta la factura.],
    [C3], [semanas 20–22], [Se registra un remolque completo y quién lo hizo.])
  #v(0.5cm)
  #tabla-pruebas(size: 13pt)
]
#section-tag[3 · Proceso Unificado]
#slide(title: [Transición y siguientes pasos])[
  #grid(columns: (1fr, 1fr), column-gutter: 0.8cm,
    pieza([Transición · semanas 23 y 24], [- Plan de despliegue y carga de datos
      - Pruebas de aceptación con la bodega
      - Manual de usuario y formación
      - Versión final y acta de aceptación], alto: 7.5cm),
    pieza([Lo siguiente], [- Arquitectura ejecutable
      - Estudio de coste total: local o nube
      - Reunión para confirmar los supuestos], color: brasa, alto: 7.5cm))
]
#focus-slide[Gracias \ #text(size: 22pt, weight: 500, fill: chispa)[Soluciones de IA a tu medida]]
