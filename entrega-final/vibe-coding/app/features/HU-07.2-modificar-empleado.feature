# language: es
@EP-07 @HU-07.2 @sprint-2
Característica: HU-07.2 Modificar los datos de un empleado
  Como administrador
  quiero corregir los datos de un empleado
  para que estén al día

  Antecedentes:
    Dado que existen los empleados:
      | usuario | contraseña   | nombre | apellidos  | DNI       | código de empresa | rol           | activo |
      | ana     | Vendimia2026 | Ana    | Ruiz Pérez | 12345678Z | VA0001            | administrador | sí     |
      | luis    | Racimo2026   | Luis   | Gil Ortega | 11111111H | VA0002            | personal      | sí     |
    Y que he iniciado sesión como "ana"

  Escenario: Corregir los datos de un empleado
    Cuando introduzco estos cambios en el empleado "luis":
      | campo     | valor         |
      | apellidos | Gil Ortiz     |
      | teléfono  | 600123123     |
      | rol       | administrador |
    Y valido la operación
    Entonces veo el mensaje "Empleado luis guardado"
    Y el empleado "luis" tiene:
      | campo     | valor         |
      | nombre    | Luis          |
      | apellidos | Gil Ortiz     |
      | teléfono  | 600123123     |
      | rol       | administrador |
    Y los últimos apuntes del registro de operaciones son:
      | usuario | tipo         | entidad  | número |
      | ana     | MODIFICACION | Empleado | 2      |

  Escenario: Cambiar la contraseña
    Cuando introduzco estos cambios en el empleado "luis":
      | campo      | valor        |
      | contraseña | NuevaClave27 |
    Y valido la operación
    Entonces la contraseña de "luis" es "NuevaClave27"
    Y la contraseña de "luis" no está guardada en claro

  Escenario: Si dejo la contraseña vacía no cambia
    Cuando introduzco estos cambios en el empleado "luis":
      | campo      | valor |
      | contraseña |       |
    Y valido la operación
    Entonces la contraseña de "luis" es "Racimo2026"

  Esquema del escenario: Se aplican las mismas reglas que en el alta
    Cuando introduzco estos cambios en el empleado "luis":
      | campo   | valor   |
      | <campo> | <valor> |
    Y valido la operación
    Entonces veo el mensaje "<mensaje>"
    Y el empleado "luis" tiene:
      | campo             | valor     |
      | DNI               | 11111111H |
      | código de empresa | VA0002    |

    Ejemplos:
      | campo             | valor     | mensaje                                         |
      | DNI               | 12345678Z | Ya existe un empleado con ese DNI               |
      | DNI               | 22222222A | El DNI no es válido                             |
      | código de empresa | VA0001    | Ya existe un empleado con ese código de empresa |
      | usuario           | ana       | Ya existe un empleado con ese usuario           |
      | nombre            |           | Falta el dato: nombre                           |

  Escenario: Si no valido el empleado sigue igual
    Cuando introduzco estos cambios en el empleado "luis":
      | campo     | valor     |
      | apellidos | Gil Ortiz |
    Y cancelo la operación
    Entonces el empleado "luis" tiene:
      | campo     | valor      |
      | apellidos | Gil Ortega |
    Y el registro de operaciones tiene 0 apuntes
