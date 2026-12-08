# Prompt 2 · Esqueleto y entorno de pruebas

```text
Crea el esqueleto de app/ tal como dice arquitectura.md:
- requirements.txt solo con las dependencias permitidas;
- crear_app(config) con SQLite, el Reloj y mensajes.py con TODOS los mensajes de
  dominio.md (apartado 3), por código;
- los modelos de las cinco entidades con sus atributos y relaciones;
- features/ con una copia exacta de especificacion/features y un environment.py que cree
  una base de datos vacía en cada escenario y salte los escenarios @manual;
- las definiciones de TODOS los pasos, vacías (raise NotImplementedError).

Ejecuta `behave --dry-run` y enséñame que no queda ningún paso sin definir.
No implementes todavía ninguna historia.
```

**Qué revisar:** `behave --dry-run` sin pasos indefinidos; los `.feature` de `app/features`
idénticos a los de `especificacion/features` (`diff -r`); nada de lógica en los pasos.
