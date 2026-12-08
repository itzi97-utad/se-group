# Prompt 1 · Arrancar el proyecto (una vez)

> Se pega en la herramienta de IA con la carpeta `vibe-coding/` abierta como proyecto.
> `AGENTS.md` ya va como instrucciones del sistema (ver su cabecera).

```text
Vamos a construir CoreBodega siguiendo AGENTS.md.

1. Lee AGENTS.md y todo especificacion/ (historias.yaml, dominio.md, arquitectura.md y
   los .feature). No escribas código todavía.
2. Devuélveme:
   a) en 10 líneas como máximo, qué vas a construir;
   b) la lista de pasos de Gherkin distintos que aparecen en los .feature, agrupados por
      Dado / Cuando / Entonces, con el control o la pantalla que usará cada uno;
   c) las dudas o contradicciones que veas entre los documentos. Si no hay, dilo.
3. Espera a que te conteste antes de seguir.
```

**Qué revisar en la respuesta:** que no proponga nada fuera de alcance (G1, G3); que cada
paso vaya a un control o a una pantalla, nunca a la base de datos directamente (G6); y
responder a sus dudas. Las respuestas se apuntan en `app/DECISIONES.md`.
