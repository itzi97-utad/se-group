# Entrega final · Correcciones, TCO, post mortem, ágil, Story Map y CoreBodega con IA

> Peso: 40 % del proyecto. Hay que sacar **al menos un 5** para que cuenten las demás entregas.

## Qué se entrega

| Fichero | Qué es | Parte (peso) |
|---|---|---|
| [`documento.pdf`](documento.pdf) | **NN-AM-004 · Informe final**: registro de correcciones, TCO, post mortem, informe ágil, User Story Mapping, historias de CoreBodega y, como extra, su Gherkin y el material de IA | Todas |
| [`acta-postmortem.pdf`](acta-postmortem.pdf) | NN-AM-ACT-02 · Acta post mortem del PUD: bien / mejoraríamos, equipo y metodología | Post mortem (10 %) |
| [`acta-retrospectiva-agil.pdf`](acta-retrospectiva-agil.pdf) | NN-AM-ACT-03 · Acta de la retrospectiva ágil: bien / mal / mejorable, equipo y metodología | Ágil (20 %) |
| [`presentacion.pdf`](presentacion.pdf) | 17 diapositivas para la exposición | Presentación y exposición |
| [`vibe-coding/`](vibe-coding/README.md) | Material para generar y probar CoreBodega con IA: historias, `.feature`, dominio, arquitectura, `AGENTS.md` (guardrails), prompts, revisión y la app generada | Extra (ya no se pide, ver abajo) |
| `../entrega-1/`, `../entrega-2/`, `../entrega-3/` | Entregas anteriores **corregidas** (NN-AM-002 y NN-AM-003 en versión 1.1) | Correcciones (30 %) |

Para Blackboard: subir los cuatro PDF de esta carpeta, los PDF corregidos de las entregas 1–3 y un `.zip` de `vibe-coding/` (sin `app/.venv`).

## Dónde está cada cosa que pide el enunciado

| Se pide | Dónde |
|---|---|
| Elementos previos corregidos | Capítulo 1 del informe (registro de 10 correcciones) + PDF corregidos. Incluye el **TCO**, que faltaba (capítulo 2) |
| Acta post mortem (equipo y PUD) | `acta-postmortem.pdf` y resumen en el capítulo 3 |
| Informe ágil + acta bien/mal/mejorable | Capítulo 4 del informe (Scrum: qué cambia, roles, eventos, definición de hecho, plan) + `acta-retrospectiva-agil.pdf` |
| User Story Mapping de los 2 primeros sprints | Capítulo 5 (página apaisada) y diapositiva 12 |
| Todas las épicas de CoreBodega en historias (formato estándar, ≥ 2 criterios) | Capítulo 6: 6 épicas, 18 historias, de 2 a 5 criterios cada una (30 %) |

> **Alcance reducido (Jorge, 4 de diciembre):** el Gherkin completo y el material de IA ya no se piden.
> Lo que sí se pide es que *todas* las historias de CoreBodega tengan al menos dos criterios de aceptación.
> Dejamos el Gherkin (78 escenarios) y la carpeta `vibe-coding/` (107/107 casos en verde) como extra.

## Exposición (5–15 min)

Todos han presentado ya alguna vez (E1: Itziar y Sam; E2: Diego y Javier; E3: Diego). Propuesta, que va en la etiqueta de cada diapositiva:

| Diapositivas | Quién | Qué |
|---|---|---|
| 1–5 | Itziar | Correcciones y post mortem |
| 6–9 | Javier | Coste total: las dos alternativas, costes y recomendación |
| 10–12 | Samuel | ¿Y con ágil? y User Story Mapping |
| 13–17 | Diego | Historias, Gherkin, material de IA y resultado (se puede hacer demo: `behave --tags=-manual`) |

## Checklist

- [x] Revisión de E1–E3 frente al enunciado y registro de correcciones
- [x] TCO completo (faltaba)
- [x] Acta post mortem del PUD
- [x] Informe ágil y acta de retrospectiva
- [x] User Story Mapping de los dos primeros sprints
- [x] 18 historias de CoreBodega, todas con ≥ 2 criterios
- [x] Extra: Gherkin, material de IA y prueba (107/107 casos, 21/21 pruebas unitarias)
- [ ] Revisión del informe por alguien que no lo ha escrito (ortografía)
- [ ] Ensayar la exposición cronometrando
- [ ] Subir a Blackboard y **enviar**

## Compilar

```sh
./templates/compilar.sh entrega-final/documento.typ
./templates/compilar.sh entrega-final/presentacion.typ
```

El informe lee las historias de `vibe-coding/especificacion/historias.yaml` y el Gherkin de
`vibe-coding/especificacion/features/`: si cambia una historia, el PDF cambia con ella.
