# language: es
@EP-07 @HU-07.1 @sprint-2
Característica: HU-07.1 Dar de alta a un empleado
  Como administrador
  quiero dar de alta a un empleado con sus datos personales, su código de empresa, su rol y su usuario
  para que pueda usar el sistema y quede identificado en lo que hace

  Antecedentes:
    Dado que existen los empleados:
      | usuario | contraseña   | nombre | apellidos  | DNI       | código de empresa | rol           | activo |
      | ana     | Vendimia2026 | Ana    | Ruiz Pérez | 12345678Z | VA0001            | administrador | sí     |
    Y que he iniciado sesión como "ana"

  Escenario: Dar de alta a un empleado con todos sus datos
    Cuando introduzco el alta de un empleado con:
      | campo             | valor               |
      | nombre            | Luis                |
      | apellidos         | Gil Ortega          |
      | DNI               | 11111111h           |
      | teléfono          | 941123456           |
      | email             | luis@vinaalcorza.es |
      | código de empresa | VA0002              |
      | rol               | personal            |
      | usuario           | luis                |
      | contraseña        | Racimo2026          |
    Y valido la operación
    Entonces veo el mensaje "Empleado luis guardado"
    Y el empleado "luis" tiene:
      | campo             | valor               |
      | nombre            | Luis                |
      | apellidos         | Gil Ortega          |
      | DNI               | 11111111H           |
      | teléfono          | 941123456           |
      | email             | luis@vinaalcorza.es |
      | código de empresa | VA0002              |
      | rol               | personal            |
      | activo            | sí                  |
    Y la contraseña de "luis" no está guardada en claro
    Y los últimos apuntes del registro de operaciones son:
      | usuario | tipo | entidad  | número |
      | ana     | ALTA | Empleado | 2      |

  Escenario: El teléfono y el email son opcionales
    Cuando introduzco el alta de un empleado con:
      | campo             | valor      |
      | nombre            | Luis       |
      | apellidos         | Gil Ortega |
      | DNI               | 11111111H  |
      | código de empresa | VA0002     |
      | rol               | personal   |
      | usuario           | luis       |
      | contraseña        | Racimo2026 |
    Y valido la operación
    Entonces hay 2 empleados

  Esquema del escenario: Datos no válidos
    Cuando introduzco el alta de un empleado con:
      | campo             | valor        |
      | nombre            | Luis         |
      | apellidos         | Gil Ortega   |
      | DNI               | <DNI>        |
      | teléfono          | <teléfono>   |
      | email             | <email>      |
      | código de empresa | <código>     |
      | rol               | personal     |
      | usuario           | <usuario>    |
      | contraseña        | <contraseña> |
    Y valido la operación
    Entonces veo el mensaje "<mensaje>"
    Y hay 1 empleados

    Ejemplos:
      | DNI       | teléfono  | email          | código | usuario | contraseña | mensaje                                             |
      | 11111111A | 941123456 | luis@bodega.es | VA0002 | luis    | Racimo2026 | El DNI no es válido                                 |
      | 1111111H  | 941123456 | luis@bodega.es | VA0002 | luis    | Racimo2026 | El DNI no es válido                                 |
      | 11111111H | 94112     | luis@bodega.es | VA0002 | luis    | Racimo2026 | El teléfono no es válido                            |
      | 11111111H | 941123456 | luis-bodega.es | VA0002 | luis    | Racimo2026 | El email no es válido                               |
      | 11111111H | 941123456 | luis@bodega.es | VB0002 | luis    | Racimo2026 | El código de empresa no es válido                   |
      | 11111111H | 941123456 | luis@bodega.es | VA002  | luis    | Racimo2026 | El código de empresa no es válido                   |
      | 11111111H | 941123456 | luis@bodega.es | VA0002 | Luis G  | Racimo2026 | El usuario no es válido                             |
      | 11111111H | 941123456 | luis@bodega.es | VA0002 | luis    | corta      | La contraseña tiene que tener al menos 8 caracteres |

  Esquema del escenario: No se pueden repetir el DNI, el usuario ni el código de empresa
    Cuando introduzco el alta de un empleado con:
      | campo             | valor      |
      | nombre            | Luis       |
      | apellidos         | Gil Ortega |
      | DNI               | <DNI>      |
      | código de empresa | <código>   |
      | rol               | personal   |
      | usuario           | <usuario>  |
      | contraseña        | Racimo2026 |
    Y valido la operación
    Entonces veo el mensaje "Ya existe un empleado con ese <campo>"
    Y hay 1 empleados

    Ejemplos:
      | DNI       | código | usuario | campo             |
      | 12345678Z | VA0002 | luis    | DNI               |
      | 11111111H | VA0001 | luis    | código de empresa |
      | 11111111H | VA0002 | ana     | usuario           |

  Esquema del escenario: Faltan datos obligatorios
    Cuando introduzco el alta de un empleado con:
      | campo             | valor       |
      | nombre            | <nombre>    |
      | apellidos         | <apellidos> |
      | DNI               | 11111111H   |
      | código de empresa | VA0002      |
      | rol               | <rol>       |
      | usuario           | luis        |
      | contraseña        | Racimo2026  |
    Y valido la operación
    Entonces veo el mensaje "Falta el dato: <campo>"
    Y hay 1 empleados

    Ejemplos:
      | nombre | apellidos  | rol      | campo     |
      |        | Gil Ortega | personal | nombre    |
      | Luis   |            | personal | apellidos |
      | Luis   | Gil Ortega |          | rol       |

  Escenario: Si no valido no se da de alta
    Cuando introduzco el alta de un empleado con:
      | campo             | valor      |
      | nombre            | Luis       |
      | apellidos         | Gil Ortega |
      | DNI               | 11111111H  |
      | código de empresa | VA0002     |
      | rol               | personal   |
      | usuario           | luis       |
      | contraseña        | Racimo2026 |
    Y cancelo la operación
    Entonces hay 1 empleados
    Y el registro de operaciones tiene 0 apuntes
