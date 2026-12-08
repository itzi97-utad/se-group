# language: es
@EP-08 @HU-08.2 @sprint-3
Característica: HU-08.2 Consultar el registro de operaciones
  Como administrador
  quiero ver el registro de operaciones filtrado por empleado o por fechas
  para saber quién hizo un cambio concreto

  Antecedentes:
    Dado que existen los empleados:
      | usuario | contraseña   | nombre | apellidos     | DNI       | código de empresa | rol           | activo |
      | ana     | Vendimia2026 | Ana    | Ruiz Pérez    | 12345678Z | VA0001            | administrador | sí     |
      | jorge   | Barrica2026  | Jorge  | Martín Blanco | 87654321X | VA0003            | administrador | sí     |
    Y que el registro de operaciones tiene los apuntes:
      | fecha y hora     | usuario | tipo         | entidad             | número |
      | 2026-09-14 09:10 | ana     | ALTA         | MateriaPrima        | 1      |
      | 2026-09-14 09:25 | ana     | ALTA         | DetalleMateriaPrima | 1      |
      | 2026-09-15 11:02 | jorge   | ALTA         | MateriaPrima        | 2      |
      | 2026-09-16 17:40 | jorge   | BAJA         | MateriaPrima        | 2      |
      | 2026-09-17 08:05 | ana     | MODIFICACION | Empleado            | 2      |
    Y que he iniciado sesión como "ana"

  Escenario: Ver todo el registro, del más reciente al más antiguo
    Cuando consulto el registro de operaciones
    Entonces veo los apuntes:
      | fecha y hora     | usuario | tipo         | entidad             | número |
      | 2026-09-17 08:05 | ana     | MODIFICACION | Empleado            | 2      |
      | 2026-09-16 17:40 | jorge   | BAJA         | MateriaPrima        | 2      |
      | 2026-09-15 11:02 | jorge   | ALTA         | MateriaPrima        | 2      |
      | 2026-09-14 09:25 | ana     | ALTA         | DetalleMateriaPrima | 1      |
      | 2026-09-14 09:10 | ana     | ALTA         | MateriaPrima        | 1      |

  Escenario: Filtrar por empleado
    Cuando consulto el registro de operaciones con el filtro:
      | campo    | valor |
      | empleado | jorge |
    Entonces veo los apuntes:
      | fecha y hora     | usuario | tipo | entidad      | número |
      | 2026-09-16 17:40 | jorge   | BAJA | MateriaPrima | 2      |
      | 2026-09-15 11:02 | jorge   | ALTA | MateriaPrima | 2      |

  Escenario: Filtrar por un intervalo de fechas, con los dos extremos incluidos
    Cuando consulto el registro de operaciones con el filtro:
      | campo | valor      |
      | desde | 2026-09-15 |
      | hasta | 2026-09-16 |
    Entonces veo los apuntes:
      | fecha y hora     | usuario | tipo | entidad      | número |
      | 2026-09-16 17:40 | jorge   | BAJA | MateriaPrima | 2      |
      | 2026-09-15 11:02 | jorge   | ALTA | MateriaPrima | 2      |

  Escenario: No hay apuntes con ese filtro
    Cuando consulto el registro de operaciones con el filtro:
      | campo | valor      |
      | desde | 2026-10-01 |
    Entonces veo el mensaje "No hay coincidencias"
