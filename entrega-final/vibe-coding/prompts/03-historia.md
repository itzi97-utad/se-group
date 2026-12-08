# Prompt 3 · Construir una historia (se repite para cada una)

> Se cambia `{HU}` por el código de la historia, en el orden de `historias.yaml`:
> sprint 1 → HU-10.1, HU-01.1, HU-01.2, HU-10.2, HU-06.1, HU-06.2, HU-06.3, HU-08.1;
> sprint 2 → HU-06.4, HU-06.6, HU-06.5, HU-07.1, HU-07.4, HU-07.2, HU-07.3;
> después → HU-08.2, HU-09.1.

```text
Implementa la historia {HU}.

- Su contrato es features/{HU}-*.feature. Lee también lo que dice dominio.md de las
  entidades y mensajes que toca.
- Implementa los controles, las pantallas y las definiciones de pasos que hagan falta,
  respetando AGENTS.md (sobre todo G4, G6, G7 y G10).
- Ejecuta `behave --tags=@{HU}` y después `behave --tags=-manual` para comprobar que no
  has roto nada de lo anterior.
- Termina con el resumen de G18.
```

## Si algo falla

```text
Fallan estos escenarios: <pegar la salida de behave>.
Arregla el código, no las pruebas (G4, G20). Si crees que el escenario está mal, explica
por qué y no toques nada.
```

## Si cambia un requisito

1. El responsable de especificación cambia la historia en `historias.yaml` y su `.feature`
   (y `dominio.md` si hace falta), y el cliente lo aprueba (puerta 1).
2. Se copia el `.feature` a `app/features/` y se lanza este mismo prompt con esa historia.
3. Se vuelven a ejecutar **todas** las pruebas.
