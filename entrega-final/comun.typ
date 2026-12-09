// Piezas compartidas por el documento, las actas y las diapositivas de la entrega final.
// Las historias y sus criterios en Gherkin se leen de vibe-coding/especificacion: el mismo
// material con el que se genera la aplicación.
#import "/templates/lib.typ": *
#import "/entrega-3/comun.typ": caja, flecha, flujo

#let espec = "/entrega-final/vibe-coding/especificacion/"
#let hu = yaml(espec + "historias.yaml")
#let historias = hu.historias
#let epicas = hu.epicas
#let actividades = hu.actividades
#let sprints = hu.sprints
#let puntos(lista) = lista.map(h => h.puntos).sum(default: 0)
#let de-sprint(n) = historias.filter(h => h.sprint == n)
#let de-epica(e) = historias.filter(h => h.epica == e)

// ---------------- Historias de usuario ----------------
#let color-epica = (
  "EP-01": petroleo, "EP-06": sinapsis, "EP-07": brasa, "EP-08": rgb("#7A5C99"),
  "EP-09": muted, "EP-10": rgb("#B08A2E"),
)

#let tarjeta(hu, size: 9.3pt) = block(width: 100%, breakable: false, fill: niebla, inset: 9pt, below: 0.6em,
  stroke: (left: 3pt + color-epica.at(hu.epica)), {
    set text(size: size)
    set par(justify: false, leading: 0.5em)
    set align(left)
    [#text(weight: 700, fill: petroleo)[#hu.id · #hu.titulo] #h(1fr) #text(fill: muted)[#hu.prioridad · #hu.puntos #if hu.puntos == 1 [pto] else [ptos] · Sprint #if hu.sprint == 3 [3+] else [#hu.sprint] · #hu.cu]]
    v(2pt)
    [*Como* #hu.como, *quiero* #hu.quiero, *para* #hu.para.]
    v(1pt)
    text(weight: 700, fill: petroleo)[Criterios de aceptación]
    enum(tight: true, spacing: 0.4em, ..hu.criterios.map(c => [#c]))
  })

// El .feature tal cual, sin la cabecera (idioma y etiquetas), que ya está en la tarjeta.
// Se dibuja aquí y no con un bloque de código porque la plantilla fija su tamaño.
// Con `escenario: n` solo se muestra el escenario n (desde 1), para las diapositivas.
#let gherkin(hu, size: 6.2pt, escenario: none) = {
  let lineas = read(espec + "features/" + hu.feature).split("\n")
    .filter(l => not l.starts-with("# language") and not l.starts-with("@"))
  if escenario != none {
    let inicios = lineas.enumerate().filter(((i, l)) => l.trim().starts-with("Escenario:") or l.trim().starts-with("Esquema del escenario:")).map(((i, l)) => i)
    let fin = if escenario < inicios.len() { inicios.at(escenario) } else { lineas.len() }
    lineas = lineas.slice(inicios.at(escenario - 1), fin)
  }
  while lineas.len() > 0 and lineas.last().trim() == "" { let _ = lineas.pop() }
  let clave = ("Característica:", "Antecedentes:", "Escenario:", "Esquema del escenario:", "Ejemplos:")
  let paso = ("Dado ", "Cuando ", "Entonces ", "Y ", "Pero ")
  block(width: 100%, fill: codebg, stroke: 0.6pt + hairline, inset: 8pt, above: 0.5em, below: 0.9em, {
    set align(left)
    set par(justify: false, leading: 0.38em)
    set text(font: monofont, size: size, fill: ink)
    for (i, l) in lineas.enumerate() {
      let t = l.trim()
      let estilo = if clave.any(k => t.starts-with(k)) { (weight: 700, fill: petroleo) }
        else if paso.any(k => t.starts-with(k)) { (fill: ink) }
        else if t.starts-with("|") { (fill: rgb("#2E6B60")) }
        else if t.starts-with("#") { (fill: muted, style: "italic") }
        else { (fill: muted) }
      box(width: 1.8em, align(right, text(fill: muted.lighten(30%), str(i + 1))))
      h(0.8em)
      text(..estilo, l)
      linebreak()
    }
  })
}

#let escenarios(h) = {
  let lineas = read(espec + "features/" + h.feature).split("\n").map(l => l.trim())
  lineas.filter(l => l.starts-with("Escenario:") or l.starts-with("Esquema del escenario:")).len()
}

// ---------------- User Story Mapping ----------------
#let mini(hu, size: 7pt) = block(width: 100%, fill: white, inset: (x: 5pt, y: 4pt), below: 3pt,
  stroke: (left: 2.5pt + color-epica.at(hu.epica), rest: 0.4pt + hairline), {
    set par(justify: false, leading: 0.35em)
    set text(size: size)
    text(weight: 700, fill: petroleo, hu.id); h(1fr); text(fill: muted)[#hu.puntos]
    linebreak()
    hu.titulo
  })

#let usm(size: 7pt, etiqueta: 2.6cm) = {
  let n = actividades.len()
  let fondo(s) = if s.n == 1 { rgb("#E6F2EF") } else if s.n == 2 { rgb("#FCE9E1") } else { niebla }
  let celda-sprint(s) = (
    grid.cell(fill: fondo(s), inset: 6pt, {
      set par(justify: false, leading: 0.4em)
      text(size: size * 1.15, weight: 700, fill: petroleo, s.nombre); linebreak()
      text(size: size * 0.9, fill: ink, s.objetivo); linebreak()
      v(2pt)
      text(size: size, weight: 700, fill: brasa)[#puntos(de-sprint(s.n)) puntos]
    }),
    ..actividades.map(a => grid.cell(fill: fondo(s), inset: 4pt,
      for x in historias.filter(x => x.sprint == s.n and x.actividad == a.id).sorted(key: x => if x.epica == "EP-10" { 0 } else { 1 }) { mini(x, size: size) })),
  )
  let corte = grid.cell(colspan: n + 1, inset: 0pt, line(length: 100%, stroke: (paint: brasa, thickness: 1pt, dash: "dashed")))
  set par(justify: false)
  grid(columns: (etiqueta,) + (1fr,) * n, column-gutter: 3pt, row-gutter: 3pt,
    grid.cell(inset: 6pt, text(size: size, fill: muted)[Recorrido del administrador →]),
    ..actividades.enumerate().map(((i, a)) => grid.cell(fill: petroleo, inset: 6pt,
      text(size: size * 1.15, weight: 700, fill: white)[#(i + 1). #a.nombre])),
    grid.cell(inset: 6pt, text(size: size, fill: muted)[Tareas]),
    ..actividades.map(a => grid.cell(fill: rgb("#E1EBEC"), inset: 5pt, {
      set par(justify: false, leading: 0.35em)
      set text(size: size, fill: petroleo)
      a.tareas.join(linebreak())
    })),
    corte, ..celda-sprint(sprints.at(0)),
    corte, ..celda-sprint(sprints.at(1)),
    corte, ..celda-sprint(sprints.at(2)),
  )
}

#let leyenda-epicas(size: 8pt) = {
  set text(size: size, fill: muted)
  for e in epicas {
    box(inset: (right: 10pt), { box(baseline: 1pt, rect(width: 8pt, height: 8pt, fill: color-epica.at(e.id))); h(3pt); [#e.id #e.nombre] })
  }
}

// ---------------- Registro de correcciones ----------------
#let correcciones = (
  ([NN-AM-001], [Faltaba el estudio de coste total (TCO). Lo pedíais en el encargo, pero se nos quedó fuera de la propuesta inicial.], [Estudio completo: dos alternativas con su arquitectura y su diagrama, costes a 3 años con precios reales y recomendación.], [Este documento, @tco]),
  ([NN-AM-003], [El plan del PUD duraba casi un año (de septiembre a agosto), contado en meses. No cuadraba con las 850 horas de desarrollo del estudio de coste.], [Gantt nuevo de 25 semanas, contado en semanas: 4 personas a unas 15 h por semana. El sistema queda en uso en marzo, seis meses antes de la vendimia.], [NN-AM-003 §4.1 · §4.4 · §4.5]),
  ([NN-AM-003], [Los artefactos de cada fase eran una lista mezclada en una celda, sin decir dónde estaban ni si estaban hechos. En la presentación solo se veía esa tabla.], [Tabla de artefactos por fase con su nombre del PUD, dónde está cada uno y su estado. En la presentación, una diapositiva por fase con sus artefactos y un ejemplo real.], [NN-AM-003 §4.1 · presentación de NN-AM-003]),
  ([NN-AM-002 · 003], [Mapa de stakeholders: los títulos «Monitorizar» y «Mantener informados» y los nombres de los anillos de la cebolla quedaban tapados por los puntos.], [Títulos de los cuadrantes de abajo en la parte inferior, nombres de los anillos en una leyenda y dos stakeholders recolocados para que no se pisen.], [NN-AM-002 §3 · NN-AM-003 §4.2.3]),
  ([NN-AM-002], [Modelo de dominio de CoreReservas: la etiqueta «recibe» quedaba debajo de _EstadoPedido_.], [Clases reordenadas: Producto junto a LineaPedido y el enumerado aparte, sin cruces.], [NN-AM-002 §5.1]),
  ([NN-AM-002], [Diseño de CoreReservas: _ControlFactura_ tapaba la composición Pedido–LineaPedido. Diseño de CoreBodega: una dependencia cruzaba _MateriaPrima_.], [Cajas recolocadas; ninguna línea atraviesa una clase.], [NN-AM-002 §6.1]),
  ([NN-AM-002], [La secuencia de Detalle Materia Prima (9 líneas de vida) no se podía leer en vertical.], [Va en una página apaisada, con su título, a tamaño legible.], [NN-AM-002 §7.7]),
  ([NN-AM-002], [Errata: «en el Sección 4.3».], [«al final de los casos de uso (Sección 4.3)».], [NN-AM-002 §1]),
  ([NN-AM-002], [Solo había secuencia para las 8 opciones del menú: 7 de los 15 casos de uso no tenían, y los recuadros `ref` (Buscar cliente, Buscar materia prima…) remitían a diagramas que no existían.], [Seis secuencias nuevas: Iniciar sesión (CU-01 y CU-20), las cuatro búsquedas y Registrar responsable (CU-26). Ahora todos los casos de uso tienen la suya.], [NN-AM-002 §7.9]),
  ([NN-AM-002], [El diseño no tenía las operaciones de búsqueda ni quién lleva la sesión, y _Factura_ no sabía de qué cliente era.], [Operaciones de búsqueda en sus controles, nuevo _ControlSesion_ y `cliente` en _Factura_, igual que en las secuencias.], [NN-AM-002 §6.1]),
  ([NN-AM-002], [Mapa de stakeholders sin nadie en contra y sin el enólogo, la D.O. ni el transporte.], [15 stakeholders: la empresa de la aplicación actual (en contra, con plan para tratarla), el enólogo, el Consejo Regulador y la empresa de transporte.], [NN-AM-002 §3]),
  ([NN-AM-002], [El _elevator pitch_ hablaba de un cliente y no de un tipo de cliente, y no había una versión para decirla en voz alta. Las fichas no tenían prioridad ni frecuencia.], [«Para» es ahora el segmento (bodegas familiares como Viña Alcorza) y «que», su necesidad. Pitch hablado de 30 segundos con lema. Prioridad y frecuencia en las 15 fichas.], [NN-AM-002 §2 · §4]),
  ([NN-AM-003], [El ejemplo de Gherkin no usaba la sintaxis (faltaban `Escenario`, el idioma y el mensaje) y se partía entre dos páginas.], [Escenario bien formado y en un bloque. Además, *todos* los criterios de CoreBodega están ahora en Gherkin y se ejecutan.], [NN-AM-003 §3.2 · este documento, @historias]),
  ([NN-AM-003], [Las historias de EP-06 tenían criterios en lenguaje natural y faltaba poder consultar una entrada.], [Criterios completos, nueva HU-06.6 «Consultar una entrada» y las 6 épicas de CoreBodega en 18 historias.], [este documento, @historias]),
  ([NN-AM-003], [El grado mínimo de cada variedad «se carga al instalar», sin historia que lo cubra.], [Nueva HU-10.2 y supuesto S-17; también S-14 a S-16 para las reglas que no fijaba el encargo.], [@historias · `dominio.md`]),
  ([Todas], [Los documentos no decían qué había cambiado.], [Versión 1.1 en el control de versiones de NN-AM-002 y NN-AM-003, con el resumen de los cambios.], [Portada y control de versiones]),
)

// ---------------- TCO ----------------
// Precios sin IVA, consultados en diciembre de 2026; la fuente de cada uno está
// en fuentes-tco. Los de tienda vienen con IVA y se dividen entre 1,21. Los de
// AWS y Backblaze están en dólares y se pasan a euros a 1,09 $/€.
// Cada fila se redondea al euro para que las sumas de la tabla cuadren.
#let tarifa-neuranet = 45   // €/h
#let tarifa-sistemas = 40   // €/h, técnico de sistemas externo
#let sin-iva(x) = x / 1.21
#let dolares(x) = x / 1.09
#let horas-año = 730 * 12
#let tco-comun = (
  ([Desarrollo de AñadaMaster (850 h × 45 €/h)], 850 * tarifa-neuranet),
  ([Mantenimiento de Neuranet (250 €/mes × 36)], 250 * 36),
)
#let tco-local-inicial = (
  ([2 servidores torre Dell PowerEdge T160 (Xeon 6315P, 16 GB, 2 discos de 2 TB en RAID 1)], 2 * calc.round(sin-iva(2589) + 139.99)),
  ([NAS Synology DS224+ con 2 discos de 4 TB (copias locales)], calc.round(sin-iva(420.90) + 2 * sin-iva(242.61))),
  ([2 SAI Salicru SPS 1500 ADV T (uno por servidor)], calc.round(2 * sin-iva(290.90))),
  ([Switch gestionable de 8 puertos TP-Link TL-SG108E], calc.round(45.50)),
  ([Armario rack mural de 12U con ventiladores (saca los equipos del sitio caluroso)], calc.round(sin-iva(145.19))),
  ([Instalación y configuración: réplica, copias y pruebas de caída (40 h × 45 €/h)], 40 * tarifa-neuranet),
)
#let tco-local-anual = (
  ([Soporte de sistemas externo (6 h/mes × 40 €/h)], 6 * 12 * tarifa-sistemas),
  ([Copia diaria fuera de la bodega en Backblaze B2 (1 TB)], calc.round(dolares(6.95 * 12))),
  ([Reparaciones: un disco y las baterías de un SAI en 3 años (estimación)], 300),
)
#let tco-nube-inicial = (
  ([Router Teltonika RUT241: VPN con AWS, fibra y línea 4G de respaldo], calc.round(168.80)),
  ([Migración y configuración en AWS (50 h × 45 €/h)], 50 * tarifa-neuranet),
)
#let tco-nube-anual = (
  ([2 servidores de aplicación EC2 t4g.small en dos zonas (≈ 25 €/mes)], calc.round(dolares(2 * 0.0184 * horas-año))),
  ([Balanceador de carga interno (≈ 20 €/mes)], calc.round(dolares((0.0225 + 0.008) * horas-año))),
  ([Base de datos RDS PostgreSQL db.t4g.small Multi-AZ, 20 GB y copias automáticas (≈ 52 €/mes)], calc.round(dolares(0.07 * horas-año) + 5 * 12)),
  ([VPN sitio a sitio de AWS (0,05 \$/h ≈ 34 €/mes)], calc.round(dolares(0.05 * horas-año))),
  ([Transferencia de datos, discos y monitorización (≈ 6 €/mes, estimación)], 6 * 12),
  ([Línea 4G de respaldo, solo datos (≈ 6 €/mes)], calc.round(12 * sin-iva(7))),
  ([Soporte de sistemas externo (2 h/mes × 40 €/h)], 2 * 12 * tarifa-sistemas),
)
// De dónde sale cada precio (se imprime en el informe, después de la recomendación)
#let fuentes-tco = (
  ([Servidor], [Dell PowerEdge T160 con Xeon 6315P, 16 GB y un disco de 2 TB: 2.589 € con IVA en #link("https://www.pccomponentes.com/servidor-dell-poweredge-t160-intel-xeon-6315p-16gb-2tb-tower-no-os")[PcComponentes]. Segundo disco Seagate Exos 7E10 de 2 TB para el RAID 1 (por software): 139,99 € sin IVA en #link("https://bechtle.com/es-en/shop/seagate-exos-7e10-2tb-hdd--4609101--p")[Bechtle].]),
  ([NAS], [Synology DS224+, 420,90 €, y dos WD Red Plus de 4 TB, 242,61 € cada uno, con IVA en PcComponentes (#link("https://www.pccomponentes.com/synology-diskstation-ds224-plus-nas")[NAS], #link("https://www.pccomponentes.com/disco-duro-western-digital-red-plus-4tb-hdd-5400rpm-sata-iii-para-nas-180mb-s")[disco]).]),
  ([SAI], [Salicru SPS 1500 ADV T, 290,90 € con IVA en #link("https://www.pccomponentes.com/salicru-sps-advance-t-sai-line-1500-va")[PcComponentes].]),
  ([Switch y armario], [TP-Link TL-SG108E, 45,50 € sin IVA en #link("https://www.bruneau.es/product/tp-link-tl-sg108e-gestionado-l2-gigabit-ethernet-10-100-1000-negro/427930")[Bruneau]. Armario Phasak Pro PHO 2112 (12U, 600 × 450, con 2 ventiladores), 145,19 € con IVA en #link("https://www.pccomponentes.com/phasak-pro-pho-2112-armario-rack-mural-19-12u-600x450")[PcComponentes].]),
  ([Copia fuera], [Backblaze B2: 6,95 \$ por TB al mes (#link("https://www.backblaze.com/cloud-storage/pricing")[Backblaze]).]),
  ([Router y línea 4G], [Teltonika RUT241, 168,80 € sin IVA en #link("https://ie.rs-online.com/web/p/routers/2872377")[RS Components], que hace la VPN con AWS y pasa a 4G si se cae la fibra. Tarifa solo datos de 100 GB de Simyo, 7 €/mes con IVA (#link("https://roams.es/telefonia/rankings/tarifa-solo-datos/")[Roams], septiembre de 2026).]),
  ([AWS], [EC2 t4g.small: 0,0184 \$/h en la región de España (#link("https://aws-pricing.com/t4g.small.html")[aws-pricing.com]). Balanceador: 0,0225 \$/h más 0,008 \$ por LCU y hora, con 1 LCU (#link("https://aws.amazon.com/elasticloadbalancing/pricing/")[AWS], precios de su ejemplo de EE. UU.; en España puede ser algo más). RDS Multi-AZ: 0,07 \$/h en la región de España (#link("https://sparecores.com/database/aws/db.t4g.small")[Spare Cores]), más unos 5 €/mes de disco (estimación). VPN: 0,05 \$/h por conexión (#link("https://aws.amazon.com/vpn/pricing/")[AWS]). Un mes son 730 horas.]),
  ([Horas de trabajo], [Neuranet: 45 €/h, la tarifa de nuestra propuesta. Técnico de sistemas: un sueldo medio de 27.205 €/año (#link("https://es.indeed.com/salaries/t%C3%A9cnico-de-sistemas-Salaries")[Indeed], octubre de 2026), con la Seguridad Social (× 1,3) y unas 1.750 h al año, cuesta unos 20 €/h; una empresa externa factura más o menos el doble, 40 €/h.]),
  ([Cambio e IVA], [1 € = 1,09 \$ (#link("https://www.bbvaresearch.com/publicaciones/europa-el-euro-bajo-presion/")[BBVA Research], 1 de diciembre de 2026). Los precios de tienda con IVA se dividen entre 1,21.]),
)
#let suma(l) = l.map(x => x.at(1)).sum()
#let euros(n) = {
  let s = str(calc.round(n))
  let partes = ()
  while s.len() > 3 { partes.insert(0, s.slice(s.len() - 3)); s = s.slice(0, s.len() - 3) }
  partes.insert(0, s)
  partes.join(".") + " €"
}
#let total-local = suma(tco-local-inicial) + 3 * suma(tco-local-anual)
#let total-nube = suma(tco-nube-inicial) + 3 * suma(tco-nube-anual)

#let tabla-coste(inicial, anual, size: 9pt) = {
  set text(size: size)
  set par(justify: false)
  neuranet-table(columns: (1fr, auto), inset: (x: 6pt, y: 4pt), header: ([Concepto], [Importe]),
    table.cell(colspan: 2, fill: rgb("#E1EBEC"), text(weight: 700)[Inversión inicial (año 1)]),
    ..inicial.map(((c, v)) => (c, align(right, euros(v)))).flatten(),
    [*Subtotal inicial*], align(right, strong(euros(suma(inicial)))),
    table.cell(colspan: 2, fill: rgb("#E1EBEC"), text(weight: 700)[Operación (cada año)]),
    ..anual.map(((c, v)) => (c, align(right, euros(v)))).flatten(),
    [*Subtotal anual*], align(right, strong(euros(suma(anual)))),
    [*Total a 3 años* (inicial + 3 × anual)], align(right, text(weight: 700, fill: brasa, euros(suma(inicial) + 3 * suma(anual)))),
  )
}

// Coste acumulado al final de cada año, para la comparación
#let acumulado(inicial, anual) = range(1, 4).map(a => suma(inicial) + a * suma(anual))

#let barras-tco(alto: 3.6cm, size: 8.5pt) = {
  let l = acumulado(tco-local-inicial, tco-local-anual)
  let n = acumulado(tco-nube-inicial, tco-nube-anual)
  let maximo = calc.max(..l, ..n)
  let barra(v, c) = box(width: 0.9cm, height: alto * v / maximo, fill: c)
  grid(columns: (auto,) * 3, column-gutter: 1.1cm, align: bottom,
    ..range(3).map(i => stack(spacing: 3pt,
      align(center, text(size: size * 0.9, weight: 700, { text(fill: petroleo, euros(l.at(i))); linebreak(); text(fill: sinapsis, euros(n.at(i))) })),
      align(center, grid(columns: 2, column-gutter: 4pt, align: bottom, barra(l.at(i), petroleo), barra(n.at(i), sinapsis))),
      align(center, text(size: size, weight: 700)[Año #(i + 1)]))))
  v(4pt)
  set text(size: size, fill: muted)
  box(baseline: 1pt, rect(width: 8pt, height: 8pt, fill: petroleo)); [ Local #h(10pt)]
  box(baseline: 1pt, rect(width: 8pt, height: 8pt, fill: sinapsis)); [ Nube (AWS)]
}

#let arq-local(size: 8.5pt) = {
  grid(columns: (1fr, 1fr), column-gutter: 6pt,
    caja(size: size)[*PC de administración* \ navegador → AñadaMaster],
    caja(size: size)[*PC de bodega* \ navegador → AñadaMaster])
  align(center, text(size: size, fill: brasa)[↕ red local · switch gestionable ↕])
  grid(columns: (1fr, auto, 1fr), column-gutter: 3pt, align: horizon,
    caja(size: size, color: sinapsis)[*Servidor 1 (principal)* \ aplicación + PostgreSQL \ SAI propio],
    text(size: size, fill: brasa)[⇄ \ réplica],
    caja(size: size, color: sinapsis)[*Servidor 2 (respaldo)* \ réplica en espera \ SAI propio])
  align(center, text(size: size, fill: brasa)[↓ copia cada noche ↓])
  grid(columns: (1fr, auto, 1fr), column-gutter: 3pt, align: horizon,
    caja(size: size, color: brasa)[*NAS* \ 30 copias diarias], flecha(size: size),
    caja(size: size, color: brasa)[*Almacenamiento en la nube* \ copia fuera de la bodega])
  v(2pt)
  align(center, text(size: size * 0.9, fill: muted)[Todo en un armario ventilado en administración. Si cae el servidor 1, se activa el 2 (≤ 15 min).])
}

#let arq-nube(size: 8.5pt) = {
  grid(columns: (1fr, 1fr), column-gutter: 6pt,
    caja(size: size)[*PC de administración*], caja(size: size)[*PC de bodega*])
  align(center, text(size: size, fill: brasa)[↓ red local ↓])
  caja(size: size)[*Router con VPN* · fibra + línea 4G de respaldo]
  align(center, text(size: size, fill: brasa)[↓ túnel VPN cifrado (sin acceso desde internet) ↓])
  block(width: 100%, stroke: (paint: sinapsis, dash: "dashed"), inset: 6pt, radius: 3pt, {
    align(center, text(size: size, weight: 700, fill: sinapsis)[AWS · región de España (Aragón)])
    caja(size: size, color: sinapsis)[*Balanceador de carga interno*]
    v(3pt)
    grid(columns: (1fr, 1fr), column-gutter: 6pt,
      caja(size: size, color: sinapsis)[*Servidor de aplicación* \ zona A],
      caja(size: size, color: sinapsis)[*Servidor de aplicación* \ zona B])
    v(3pt)
    grid(columns: (1fr, 1fr), column-gutter: 6pt,
      caja(size: size, color: brasa)[*PostgreSQL principal* \ zona A],
      caja(size: size, color: brasa)[*PostgreSQL en espera* \ zona B (Multi-AZ)])
    v(2pt)
    align(center, text(size: size * 0.9, fill: muted)[Copias automáticas diarias, 7 días · cambio automático de zona en 1–2 minutos])
  })
}

#let comparacion-tco = (
  ([Coste a 3 años], [#euros(total-local)], [#euros(total-nube)]),
  ([Inversión inicial], [#euros(suma(tco-local-inicial))], [#euros(suma(tco-nube-inicial))]),
  ([Si falla un servidor], [Se pasa al de respaldo a mano, hasta 15 min], [Cambio automático en 1–2 min]),
  ([Si se corta internet], [Se sigue trabajando], [Se pasa a la línea 4G; si también falla, no se trabaja]),
  ([Mantenimiento del hardware], [De la bodega: discos, SAI, sustituciones], [Del proveedor]),
  ([Dónde están los datos], [En la bodega, con copia fuera], [En España (región de Aragón), con copia en otra zona]),
  ([Crecer o cambiar], [Comprar equipos], [Cambiar el tamaño en minutos]),
  ([Riesgos], [Que nadie vigile los equipos; el sitio caluroso], [Depender de internet; precios en dólares]),
)

// ---------------- Ágil (Scrum) ----------------
#let cambios-agil = (
  ([Planificación], [Gantt por fases de 25 semanas, fijado al principio (Inicio → Transición).], [Backlog ordenado por valor y sprints de 2 semanas; un plan de entregas que se revisa en cada sprint.]),
  ([Requisitos], [15 casos de uso con su especificación completa antes de diseñar.], [Épicas e historias; los criterios en Gherkin se escriben justo antes de construir cada historia.]),
  ([Documentación], [Dominio, diseño, 8 secuencias y estados de todo el sistema.], [Lo que ayuda a decidir: dominio, arquitectura y criterios ejecutables. Las secuencias solo para lo difícil (factura, detalle de la uva).]),
  ([Cliente], [Una reunión de requisitos; las dudas se cubrieron con 13 supuestos.], [Revisión del sprint cada 2 semanas con el representante de la bodega: las dudas se resuelven con el programa delante.]),
  ([Primera versión usable], [Al final de Construcción 1 (enero 2027); CoreBodega, al final de Construcción 3 (marzo).], [Al final del sprint 2 (noviembre 2026): CoreBodega básico.]),
  ([Pruebas], [Al final de cada iteración y de la fase.], [En cada historia: la definición de hecho exige que pasen sus escenarios.]),
  ([Riesgos], [Lista de riesgos en Inicio; la arquitectura ejecutable, en Elaboración.], [Sprint 0 con la arquitectura mínima; impedimentos a la vista cada día.]),
  ([Contrato], [Precio cerrado por proyecto.], [Precio por sprint, o precio cerrado con alcance flexible: se cambian unas historias por otras del mismo tamaño.]),
)

#let roles-scrum = (
  ([Product Owner], [Itziar], [Ordena el backlog con la bodega y acepta cada incremento. Es la única voz del «qué».]),
  ([Scrum Master], [Samuel], [Organiza los eventos, quita impedimentos y cuida que se cumpla la definición de hecho.]),
  ([Developers], [Javier, Diego y Samuel], [Diseñan, programan (con IA), prueban y despliegan. Samuel escribe el Gherkin con la bodega.]),
  ([Cliente en la revisión], [Representante de la bodega], [Usa el incremento y propone cambios en cada revisión del sprint.]),
)

#let eventos-scrum = (
  ([Sprint], [2 semanas], [Termina siempre con un incremento instalado en el entorno de pruebas.]),
  ([Planificación], [2 h al empezar], [Objetivo del sprint e historias que caben (unos 20 puntos).]),
  ([Daily], [15 min, en línea], [Qué hice, qué haré, qué me bloquea. Encaja con el trabajo híbrido de Neuranet.]),
  ([Refinamiento], [1 h por semana], [Samuel y la bodega preparan los criterios en Gherkin de las historias siguientes.]),
  ([Revisión], [1 h al terminar], [La bodega prueba el incremento; lo que diga vuelve al backlog.]),
  ([Retrospectiva], [45 min], [Bien, mal, mejorable; como mucho dos acciones para el sprint siguiente.]),
)

#let definicion-hecho = (
  [Pasan todos los escenarios Gherkin de la historia y los anteriores (`behave`).],
  [Otra persona ha revisado el código (lista `REVISION.md`).],
  [Está instalada en el entorno de pruebas y la bodega la puede usar.],
  [El registro de operaciones recoge sus operaciones.],
  [El manual de usuario tiene su página.],
)

#let plan-agil(label-width: 5.2cm, ..args) = timeline(
  total-days: 25,
  labels: range(1, 26).map(str),
  groups: (("oct 2026", 4), ("nov", 5), ("dic", 4), ("ene 2027", 4), ("feb", 4), ("mar", 4)),
  rows: (
    ([Sprint 0: visión, backlog, arquitectura], 1, 3, "planned"),
    ([Sprints 1–2: uva, acceso y personal], 4, 7, "planned"),
    ([Sprints 3–4: consulta del registro, copias], 8, 11, "planned"),
    ([Sprints 5–7: clientes, productos, pedidos], 14, 19, "planned"),
    ([Sprints 8–9: facturas y redundancia], 20, 23, "planned"),
    ([Sprint 10: formación y ajustes], 24, 25, "planned"),
    ([Sistema en uso], 25, 25, "milestone"),
  ),
  label-width: label-width,
  ..(day-label-size: 7.5pt) + args.named(),
)
