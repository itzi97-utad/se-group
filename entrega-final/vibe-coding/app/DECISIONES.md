# Decisiones tomadas al generar CoreBodega

Lo que la especificación no fijaba y se ha resuelto al construir (G2). Las marcadas como
**pendiente** hay que confirmarlas con la bodega.

| # | Decisión | Estado |
|---|---|---|
| D1 | Si la fecha no tiene formato `AAAA-MM-DD`, se muestra «La fecha no es válida» (mensaje M33, añadido a `dominio.md`). | Aprobada por el equipo |
| D2 | El número de entrada se guarda en una tabla `contador`, para no reutilizar números aunque se eliminen entradas. | Técnica |
| D3 | Los pasos «Dado» crean los datos de partida directamente con los modelos; los «Cuando» siempre pasan por los controles o las pantallas. | Técnica |
| D4 | La opción «Detalle Materia Prima» del menú lleva a la lista de entradas, desde la que se elige la entrada a completar (incluye CU-24). | **Pendiente** |
| D5 | La pantalla de detalle ofrece 6 filas; las vacías no cuentan. | **Pendiente** |
| D6 | En producción con PostgreSQL, las copias se hacen con `pg_dump`; la orden `copia` de la aplicación cubre SQLite (desarrollo y prueba). | Técnica |

## Error encontrado en la especificación

Al ejecutar HU-06.4 falló «Buscar por parte de la procedencia»: el ejemplo esperaba que
«soto» encontrara «Cooperativa Sotillo», y no lo contiene. Se corrigió **el dato del
`.feature`** (ahora «Cooperativa Soto Alto»), con el visto bueno del responsable de
especificación, no el código. Es justo lo que tienen que detectar las puertas.
