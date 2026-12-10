// Guía de Javier para la exposición final · 11 de diciembre de 2026. Documento interno (no se entrega).
#import "/templates/lib.typ": *
#show: neuranet-breve.with(
  doc-type: [Guía interna],
  title: [Exposición final · parte de Javier (diapositivas 6–9)],
  project: [AñadaMaster],
  date: "11 de diciembre de 2026",
  author: "Javier Cejuela García",
  confidential: false,
  extra: (([Tiempo], [unos 3:00]), ([Antes], [Itziar (correcciones y post mortem)]), ([Después], [Samuel (Scrum, diapositivas 10–12)])),
)
#let tabla(..a) = { set par(justify: false); set text(size: 9.5pt); neuranet-table(..a) }

= Cifras que hay que saber

#tabla(columns: (auto, 1fr), header: ([Cifra], [Qué es]),
  [*17.527 €*], [equipos propios a 3 años (7.756 € de inversión + 3 × 3.257 € al año)],
  [*10.420 €*], [nube a 3 años (2.419 € de inversión + 3 × 2.667 € al año)],
  [*41 %*], [lo que ahorra la nube en 3 años],
  [*47.250 €*], [desarrollo (38.250 €) + mantenimiento (9.000 €): igual en las dos, por eso no cuenta para decidir],
  [*≤ 15 min / 1–2 min*], [lo que tarda en volver el servicio si cae un servidor: local (a mano) / nube (automático)],
  [*8 personas*], [usuarios a la vez; uso interno, nada abierto a internet],
  [*Sin IVA*], [todos los precios, consultados en diciembre de 2026],
)

= Diapositiva 6 · A · Equipos propios (45 s)

- El problema hoy: la aplicación va en un solo ordenador, en un sitio que se calienta. Si se para, la bodega no trabaja.
- Opción A: *dos servidores iguales* en un armario ventilado. Uno trabaja y el otro tiene la base de datos copiada al momento.
- Cada noche, copia en un NAS y otra fuera de la bodega. Cada servidor con su SAI.
- Si cae el principal, se pasa al de respaldo *a mano*, en unos 15 minutos.
- Total: *17.527 € en 3 años*.

= Diapositiva 7 · B · Nube (45 s)

- La aplicación y la base de datos en *AWS, región de España (Aragón)*, duplicadas en dos centros de datos.
- La bodega entra por una *VPN cifrada*: nada abierto a internet, como pidió el cliente.
- Si se corta la fibra, entra una *línea 4G* de respaldo.
- Si cae un servidor, el cambio es *automático en 1–2 minutos*.
- Total: *10.420 € en 3 años*.

= Diapositiva 8 · Coste a 3 años (40 s)

- La nube es más barata desde el primer año: la inversión inicial es mucho menor (2.419 € frente a 7.756 €).
- Las barras son el coste acumulado año a año. La diferencia se mantiene los tres años.
- El desarrollo y el mantenimiento son iguales en las dos opciones, así que no los contamos para decidir.

= Diapositiva 9 · Recomendación: la nube (50 s)

- *Por qué:* 41 % más barata, cambio automático si falla un servidor, se acaba el ordenador que se calienta y no hay nada abierto a internet.
- *Ojo:* depende de internet (por eso la línea 4G) y los precios van en dólares.
- Si la conexión de la bodega falla a menudo, mejor la A. La aplicación es la misma en las dos, así que se puede cambiar.

*Pase a Samuel:* «Y ahora Samuel os cuenta cómo habría ido todo esto con Scrum.»

= Preguntas que pueden caer

#tabla(columns: (1fr, 1.6fr), header: ([Pregunta], [Respuesta corta]),
  [¿Por qué no contáis la luz?], [El encargo pedía no contarla, igual que la conexión y la refrigeración del edificio. Los PC de los puestos tampoco, porque son los mismos en las dos opciones.],
  [¿Y si se cae internet con la nube?], [Entra la línea 4G (unos 6 € al mes). Si fallan las dos, no se trabaja; por eso, si la conexión es mala, recomendamos la A.],
  [¿De dónde salen los precios?], [De tiendas y de las páginas de AWS y Backblaze, consultados en diciembre de 2026. Están todos en la tabla de fuentes del capítulo 3, con su enlace.],
  [¿Por qué dos servidores y no uno?], [Porque piden que la caída de un equipo no pare la empresa. Con uno solo volvemos al problema de ahora.],
  [¿Dónde quedan los datos en la nube?], [En España (región de Aragón), con copia en otra zona y copias automáticas de 7 días.],
  [¿Qué pasa con el dólar?], [AWS cobra en dólares; si sube, la nube sube un poco. Aun así, la diferencia con la A es grande.],
)
