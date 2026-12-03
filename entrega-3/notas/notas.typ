// Chuletas de la Entrega 3 (formato móvil). --input quien=itziar|diego|samuel|javier
#import "/templates/lib.typ": petroleo, brasa, chispa, sinapsis, niebla, muted, headingfont, sansfont

#let quien = sys.inputs.at("quien", default: "itziar")

#set page(width: 9cm, height: 16cm, margin: (x: 0.55cm, top: 0.5cm, bottom: 0.6cm), fill: white,
  footer: context align(center, text(size: 8pt, fill: muted)[#counter(page).display() / #counter(page).final().first()]))
#set text(font: sansfont, size: 15pt, fill: petroleo, lang: "es", hyphenate: false)
#set par(justify: false, leading: 0.5em)
#set list(marker: box(baseline: -0.25em, square(size: 0.32em, fill: chispa)), spacing: 0.95em, body-indent: 0.45em)

// Una página por diapositiva: miniatura, título y 3–4 puntos cortos
#let nota(n, titulo, puntos, siguiente: none) = page({
  grid(columns: (auto, 1fr), column-gutter: 6pt, align: horizon,
    box(fill: petroleo, inset: (x: 7pt, y: 4pt), text(fill: white, weight: 700, size: 12pt, font: headingfont)[#n]),
    text(font: headingfont, weight: 700, size: 15pt)[#titulo])
  v(0.25cm)
  block(stroke: 0.5pt + rgb("#C9D6D8"), image("img/d-" + (if n < 10 { "0" } else { "" }) + str(n) + ".png", width: 100%))
  v(0.35cm)
  puntos
  if siguiente != none {
    v(1fr)
    block(width: 100%, fill: niebla, inset: 8pt, stroke: (left: 3pt + brasa),
      text(size: 11.5pt, fill: brasa, weight: 600)[→ #siguiente])
  }
})

#let portada(nombre, partes, tiempo, nota-plan) = page(fill: petroleo, footer: none, {
  set text(fill: white)
  v(1fr)
  image("/templates/logo-full-white.svg", width: 5cm)
  v(0.5cm)
  text(font: headingfont, size: 22pt, weight: 700)[Chuleta de #nombre]
  v(0.2cm)
  text(size: 13pt, fill: rgb("#DCE4E5"))[AñadaMaster · Entrega 3]
  v(0.8cm)
  text(size: 13pt)[#partes]
  v(0.3cm)
  text(size: 13pt, fill: chispa, weight: 600)[#tiempo]
  v(1fr)
  text(size: 10pt, fill: rgb("#DCE4E5"))[#nota-plan]
})

// Página con texto (reparto, plan B, preguntas)
#let hoja(titulo, cuerpo) = page(header: text(font: headingfont, weight: 700, size: 15pt, fill: brasa)[#titulo],
  margin: (x: 0.55cm, top: 1.3cm, bottom: 0.7cm), { set text(size: 12.5pt); cuerpo })

#let pregunta(p, r) = block(width: 100%, below: 0.42cm, breakable: false, {
  text(weight: 700, size: 12.5pt)[#p]
  v(0.12cm, weak: true)
  text(size: 12pt, fill: rgb("#3B5359"))[#r]
})


#let reparto = hoja([Tiempos], {
  [- Vendimia: diap. 1–9 (≈ 5,5 min)
   - Backlog: diap. 10–11 (≈ 2 min)
   - PUD: diap. 12–19 (≈ 4,5 min)
   - Cierre: diap. 20–21 (≈ 1 min)]
  v(0.3cm)
  [Total ≈ 13 min. Máximo 15: ensaya una vez con reloj.]
})

#let textos = (
  itziar: (
    (1, [Portada], [- Somos *Neuranet*, tercera entrega de *AñadaMaster*
      - Tres partes: nuestro modelo, backlog y PUD], none),
    (2, [Índice], [- 1: Vendimia
      - 2: Backlog
      - 3: Proceso Unificado], none),
    (3, [Vendimia en una frase], [- La IA programa, *las personas deciden*
      - Iterativo e incremental
      - Escribir código ya no es lo lento: definir y comprobar sí
      - Nombre: cada remolque se comprueba antes de aceptarlo], none),
    (4, [Cómo funciona], [- Preparar una vez
      - Definir, Diseñar, Generar, Probar, Entregar
      - *Puertas*: tras definir, diseñar y probar
      - Si no pasa, vuelve atrás con el motivo], [Diego: roles]),
    (20, [Transición y siguientes pasos], [- Junio y julio, antes de la vendimia
      - Pruebas de aceptación, formación, vuelta atrás
      - Falta: arquitectura ejecutable, TCO, confirmar supuestos], none),
    (21, [Gracias], [- «¿Alguna pregunta?»], none),
  ),
  diego: (
    (5, [Roles], [- Un rol por persona
      - Quien genera el código no lo aprueba], none),
    (6, [Elementos clave], [- Tablero, máximo *2* entre Generar y Probar
      - Criterios = contrato
      - Reglas de la IA en el repo; sin datos reales], none),
    (7, [Ventajas e inconvenientes], [- Entregas pronto, admite cambios
      - Cuesta escribir criterios y revisar
      - Depende de una herramienta externa], none),
    (8, [Frente a otros modelos], [- Menos documentos que PUD
      - Sin sprints obligatorios, a diferencia de Scrum
      - Kanban + etapas y puertas], none),
    (9, [Dónde usarlo], [- Sí: equipos pequeños, programas de gestión
      - No: sistemas críticos, contratos cerrados], [Samuel: backlog]),
    (19, [Construcción], [- 3 iteraciones: feb, mar–abr, may
      - Planificada, no ejecutada
      - Casos de prueba salen de los casos de uso], [Itziar: transición]),
  ),
  samuel: (
    (10, [Épicas], [- 10 épicas, salen del menú, el encargo y el acta
      - Prioridad: imprescindible / debería
      - Talla relativa S, M, L], none),
    (11, [EP-06 Entrada de uva], [- Propia de bodega, concentrada en la vendimia
      - 5 historias: registrar, detalle, aceptar, buscar, eliminar
      - Como / quiero / para + criterios], [Javier: PUD]),
  ),
  javier: (
    (12, [Planificación], [- 4 fases; oscuro hecho, claro previsto
      - Instalado antes de la vendimia 2027], none),
    (13, [Cuatro fases], [- Cada fase acaba en un hito
      - Elaboración: falta la arquitectura ejecutable], none),
    (14, [Casos de uso · Reservas], [- UP: *dirigido por casos de uso*
      - 8 casos de uso], none),
    (15, [Casos de uso · Bodega], [- 7 casos de uso
      - Cada gestión queda registrada], none),
    (16, [Clases de diseño], [- Entidades + un control por opción del menú], none),
    (17, [Secuencia Factura], [- Pantalla, control, entidades, base de datos
      - Factura de 1..\* pedidos confirmados], none),
    (18, [Arquitectura], [- Capas: pantallas, controles, dominio, datos
      - Servidor central + respaldo + copia diaria
      - Local o nube: lo decidirá el TCO], [Diego: construcción]),
  ),
)

// Diego expone solo: todas las diapositivas, en orden y sin relevos
#let todas = textos.values().join().sorted(key: x => x.at(0)).map(x => (x.at(0), x.at(1), x.at(2), none))

#let preguntas = (
  ([¿En qué se diferencia de Scrum?], [No hay sprints fijos: flujo con límite de trabajo y tres puertas con responsable.]),
  ([¿Y de Kanban?], [Kanban no define etapas ni roles; nosotros sí, y añadimos las puertas.]),
  ([¿Es un modelo o una metodología?], [Modelo: ordena las actividades (iterativo e incremental). Los roles y reglas lo acercan a una metodología.]),
  ([¿Iterativo o incremental?], [Ambos: cada historia añade una parte (incremento) y con la opinión del cliente se mejora (iteración).]),
  ([¿Quién responde si el código de la IA falla?], [El equipo; en concreto quien firmó la puerta 3 junto con el equipo. La IA no aprueba nada.]),
  ([Si Vendimia es mejor, ¿por qué usáis PUD?], [El proyecto ya se decidió con UP, por ser conservadores. Vendimia es la propuesta para los siguientes.]),
  ([¿Épica vs historia?], [La épica es demasiado grande para una iteración y se divide en historias.]),
  ([¿Por qué EP-06?], [Propia del cliente, crítica en vendimia y bien definida en la reunión.]),
  ([¿Cómo habéis estimado?], [Estimación relativa del equipo: tallas en épicas, puntos en historias.]),
  ([¿Por qué la elaboración no está cerrada?], [El hito pide una arquitectura ejecutable y aún no está construida.]),
  ([¿Hitos del PUD?], [Objetivos, arquitectura, capacidad operativa inicial y entrega del producto.]),
  ([¿Dónde están las iteraciones?], [Tres en construcción, de uno o dos meses.]),
  ([¿Puede haber un pedido sin líneas?], [Sí: se crea y las líneas se añaden después. En el diagrama pone 1..\*; debería ser 0..\* y lo corregimos en la final.]),
  ([¿Por qué «include» si el alta no busca?], [Cada caso agrupa varias operaciones; la búsqueda solo se usa en algunas. Es una simplificación que revisaremos.]),
  ([¿Se puede anular un pedido anulado?], [No. Solo reservado o confirmado; la condición «no facturado» del diagrama se queda corta.]),
  ([¿Qué pasa si falla el ordenador central?], [Entra el de respaldo, que tiene la copia. Cómo se hace el cambio se decide con el TCO.]),
  ([¿Quién carga el grado mínimo?], [Supuesto: se carga al instalar. Hay que confirmarlo.]),
  ([¿Por qué eliminar uva si hay trazabilidad?], [El encargo pide borrarla; el registro de operación guarda quién, cuándo y qué.]),
  ([¿Cómo medirías si Vendimia funciona?], [Días por historia e historias rechazadas en cada puerta.]),
  ([¿Y el TCO?], [Pendiente; irá en la entrega final.]),
)

#let nombres = (itziar: "Itziar", diego: "Diego", samuel: "Samuel", javier: "Javier")
#portada(nombres.at(quien), [Entrega 3 · 4 dic], [≈ 13 min en total], [])
#reparto
#for (n, t, p, s) in (if quien == "diego" { todas } else { textos.at(quien) }) { nota(n, t, p, siguiente: s) }
#hoja([Preguntas probables], for (p, r) in preguntas { pregunta(p, r) })
