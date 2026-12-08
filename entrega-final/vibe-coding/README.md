# CoreBodega con IA (vibe coding) · material para generar y probar la aplicación

Todo lo necesario para que un modelo de IA habitual (Claude, ChatGPT/Codex, Gemini,
Copilot…) construya CoreBodega y para comprobar que lo ha hecho bien. El cliente puede
usarlo también para **modificar la aplicación en el futuro**: se cambia la definición y se
vuelve a generar.

## Qué hay

| Fichero | Qué es | Quién lo mantiene |
|---|---|---|
| [`especificacion/historias.yaml`](especificacion/historias.yaml) | Las 18 historias de las 6 épicas de CoreBodega: como / quiero / para, prioridad, puntos, sprint y criterios | Responsable de especificación (Samuel) |
| [`especificacion/features/`](especificacion/features/) | Un `.feature` por historia con **todos** sus criterios de aceptación en Gherkin (español): 18 ficheros, 78 escenarios (109 casos de prueba con los ejemplos) | Responsable de especificación, aprobados por el cliente (puerta 1) |
| [`especificacion/dominio.md`](especificacion/dominio.md) | Datos, reglas de validación, mensajes literales, orden de los listados y supuestos S-14 a S-17 | Responsable de especificación |
| [`especificacion/arquitectura.md`](especificacion/arquitectura.md) | Tecnología, capas, controles, rutas y carpetas | Responsable de arquitectura (Javier) · puerta 2 |
| [`AGENTS.md`](AGENTS.md) | Instrucciones y **guardrails** G1–G20 para la IA | Responsable de IA y calidad (Diego) |
| [`prompts/`](prompts/) | Los tres prompts del proceso: arrancar, esqueleto e historia a historia | Responsable de IA y calidad |
| [`REVISION.md`](REVISION.md) | Lista de comprobación de la revisión humana (puerta 3) | Quien no ha generado el código |
| [`app/`](app/) | **Resultado de la prueba**: la aplicación generada con este material, con sus pruebas | — |

## Proceso

```
 historias.yaml + .feature ──► Puerta 1: el cliente aprueba los criterios
            │
 dominio.md + arquitectura.md ──► Puerta 2: encaja en la arquitectura
            │
 AGENTS.md + prompts/01 → 02 → 03 (una historia cada vez)
            │                    └─ behave --tags=@HU-xx.y  y  behave --tags=-manual
            ▼
 Puerta 3: REVISION.md firmada ──► se entrega la versión
```

1. Abrir esta carpeta en la herramienta de IA y poner `AGENTS.md` como instrucciones del
   proyecto (en Claude Code, copiarlo como `CLAUDE.md`).
2. Lanzar [`prompts/01-arrancar.md`](prompts/01-arrancar.md) y responder a sus dudas.
3. Lanzar [`prompts/02-esqueleto.md`](prompts/02-esqueleto.md).
4. Lanzar [`prompts/03-historia.md`](prompts/03-historia.md) para cada historia, en el
   orden de los sprints. Tras cada una, todas las pruebas en verde.
5. Revisión humana con [`REVISION.md`](REVISION.md).

## Cómo se prueba

```sh
cd app
python3 -m venv .venv && . .venv/bin/activate
pip install -r requirements.txt
behave --tags=-manual      # 107 casos automáticos (los 2 de HU-09.2 son manuales)
pytest                     # 21 pruebas unitarias y de pantallas
```

Los dos escenarios de HU-09.2 (`@manual`) se prueban sobre la instalación real.

## Resultado de nuestra prueba (8 de diciembre de 2026)

* **107 de 107** escenarios automáticos en verde; 2 manuales; **21 de 21** pruebas unitarias.
* La ejecución encontró **un error en la especificación** (un ejemplo de búsqueda que no
  podía cumplirse). Se corrigió el `.feature`, no el código: ver `app/DECISIONES.md`.
* Quedan 2 decisiones de pantalla pendientes de confirmar con la bodega (D4 y D5).
