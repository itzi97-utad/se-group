# CoreBodega · aplicación generada con la especificación

Aplicación de referencia generada con IA a partir de `../especificacion/` y de
`../AGENTS.md`, siguiendo los prompts de `../prompts/`. Sirve para demostrar que el
material basta para construir y probar CoreBodega.

## Probar

```sh
python3 -m venv .venv && . .venv/bin/activate
pip install -r requirements.txt
behave --tags=-manual        # criterios de aceptación: 107 escenarios
pytest                       # pruebas unitarias y recorrido por las pantallas
```

## Usar

```sh
flask --app corebodega instalar                            # primer administrador
flask --app corebodega cargar-variedades variedades.csv    # variedades y grado mínimo
flask --app corebodega run                                 # http://127.0.0.1:5000
```

`variedades.csv` es un ejemplo con cinco variedades. Las decisiones tomadas al generar
están en `DECISIONES.md`.
