# Revisión humana del código generado (puerta 3)

La hace una persona que **no** ha lanzado la generación. Sin esta revisión firmada, la
historia no se entrega.

| # | Comprobación | Cómo | ✓ |
|---|---|---|---|
| R1 | Pasan todos los escenarios no manuales | `behave --tags=-manual` sin fallos ni pasos indefinidos | |
| R2 | Los `.feature` no se han tocado | `diff -r ../especificacion/features features` (solo difiere `steps/` y `environment.py`) | |
| R3 | Pasan las pruebas unitarias | `pytest` | |
| R4 | Los pasos no tienen lógica de negocio (G6) | Leer `features/steps/`: solo llaman y comprueban | |
| R5 | Las pantallas no tocan la base de datos (G8) | `grep -rn "session\|query" corebodega/pantallas` no encuentra accesos al ORM | |
| R6 | Contraseñas solo con hash (G12) | Buscar la contraseña de un `.feature` en la base de datos y en los logs: no aparece | |
| R7 | Todas las rutas piden sesión (G13) | Abrir cada ruta de `arquitectura.md` sin sesión: siempre «Debes iniciar sesión» | |
| R8 | Cada operación deja su apunte en la misma transacción (G10) | Leer los controles; escenario «Si no se puede guardar el apunte…» en verde | |
| R9 | Nada fuera de alcance (G1, G3) | Revisar rutas, menús y dependencias | |
| R10 | Las decisiones de la IA están apuntadas | `app/DECISIONES.md` existe y el cliente ha visto las pendientes | |
| R11 | Prueba manual de las pantallas | Registrar un remolque con dos variedades en el navegador, de principio a fin | |

Revisado por: ________________ · Fecha: ________ · Historias: ________________
