# language: es
@EP-07 @HU-07.3 @sprint-2
Característica: HU-07.3 Dar de baja a un empleado
  Como administrador
  quiero dar de baja a un trabajador que deja la empresa
  para que ya no pueda entrar en el sistema

  Antecedentes:
    Dado que hoy es "2026-09-20"
    Y que existen los empleados:
      | usuario | contraseña   | nombre | apellidos     | DNI       | código de empresa | rol           | activo |
      | ana     | Vendimia2026 | Ana    | Ruiz Pérez    | 12345678Z | VA0001            | administrador | sí     |
      | jorge   | Barrica2026  | Jorge  | Martín Blanco | 87654321X | VA0003            | administrador | sí     |
    Y que he iniciado sesión como "ana"

  Escenario: Dar de baja a un empleado
    Cuando pido dar de baja al empleado "jorge"
    Y valido la operación
    Entonces veo el mensaje "Empleado jorge dado de baja"
    Y el empleado "jorge" tiene:
      | campo  | valor |
      | activo | no    |
    Y los últimos apuntes del registro de operaciones son:
      | usuario | tipo | entidad  | número |
      | ana     | BAJA | Empleado | 2      |

  Escenario: Un empleado dado de baja ya no puede entrar
    Dado que he dado de baja al empleado "jorge"
    Y que he cerrado la sesión
    Cuando inicio sesión con el usuario "jorge" y la contraseña "Barrica2026"
    Entonces veo el mensaje "El usuario está dado de baja"

  Escenario: Su historial de operaciones se conserva
    Dado que he cerrado la sesión
    Y que he iniciado sesión como "jorge"
    Y que he registrado una entrada de uva
    Y que he cerrado la sesión
    Y que he iniciado sesión como "ana"
    Cuando pido dar de baja al empleado "jorge"
    Y valido la operación
    Entonces el registro de operaciones contiene los apuntes:
      | usuario | tipo | entidad      | número |
      | jorge   | ALTA | MateriaPrima | 1      |
      | ana     | BAJA | Empleado     | 2      |
    Y hay 2 empleados

  Escenario: Un administrador no puede darse de baja a sí mismo
    Cuando pido dar de baja al empleado "ana"
    Entonces veo el mensaje "No puedes darte de baja a ti mismo"
    Y el empleado "ana" tiene:
      | campo  | valor |
      | activo | sí    |

  Escenario: Si no valido la baja, el empleado sigue activo
    Cuando pido dar de baja al empleado "jorge"
    Y cancelo la operación
    Entonces el empleado "jorge" tiene:
      | campo  | valor |
      | activo | sí    |
