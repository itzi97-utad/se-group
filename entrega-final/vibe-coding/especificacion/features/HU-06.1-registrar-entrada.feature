# language: es
@EP-06 @HU-06.1 @sprint-1
Característica: HU-06.1 Registrar la entrada de un remolque
  Como administrador
  quiero apuntar la fecha, la procedencia, la matrícula y una descripción de cada remolque que llega
  para tener constancia de la uva que entra en la bodega

  Antecedentes:
    Dado que hoy es "2026-09-20"
    Y que existen los empleados:
      | usuario | contraseña   | nombre | apellidos  | DNI       | código de empresa | rol           | activo |
      | ana     | Vendimia2026 | Ana    | Ruiz Pérez | 12345678Z | VA0001            | administrador | sí     |
    Y que he iniciado sesión como "ana"

  Escenario: Registrar un remolque con todos los datos
    Cuando introduzco una entrada de uva con:
      | campo       | valor                   |
      | fecha       | 2026-09-20              |
      | procedencia | Finca El Soto           |
      | matrícula   | 1234 bcd                |
      | descripción | Primer remolque del día |
    Y valido la operación
    Entonces veo el mensaje "Entrada 1 guardada"
    Y existen las entradas de uva:
      | número | fecha      | procedencia   | matrícula | descripción             |
      | 1      | 2026-09-20 | Finca El Soto | 1234BCD   | Primer remolque del día |

  Escenario: La descripción es opcional y el número sigue al último
    Dado que existen las entradas de uva:
      | número | fecha      | procedencia | matrícula | descripción |
      | 7      | 2026-09-19 | Viñas Altas | 5678CDF   |             |
    Cuando introduzco una entrada de uva con:
      | campo       | valor         |
      | fecha       | 2026-09-20    |
      | procedencia | Finca El Soto |
      | matrícula   | 1234BCD       |
    Y valido la operación
    Entonces veo el mensaje "Entrada 8 guardada"
    Y hay 2 entradas de uva

  Esquema del escenario: Falta un dato obligatorio
    Cuando introduzco una entrada de uva con:
      | campo       | valor         |
      | fecha       | <fecha>       |
      | procedencia | <procedencia> |
      | matrícula   | <matrícula>   |
    Y valido la operación
    Entonces veo el mensaje "Falta el dato: <campo>"
    Y hay 0 entradas de uva

    Ejemplos:
      | fecha      | procedencia   | matrícula | campo       |
      |            | Finca El Soto | 1234BCD   | fecha       |
      | 2026-09-20 |               | 1234BCD   | procedencia |
      | 2026-09-20 | Finca El Soto |           | matrícula   |

  Escenario: Si faltan varios datos se señalan todos
    Cuando introduzco una entrada de uva con:
      | campo       | valor |
      | fecha       |       |
      | procedencia |       |
      | matrícula   |       |
    Y valido la operación
    Entonces veo los mensajes:
      | mensaje                    |
      | Falta el dato: fecha       |
      | Falta el dato: procedencia |
      | Falta el dato: matrícula   |

  Escenario: La fecha no puede ser posterior a hoy
    Cuando introduzco una entrada de uva con:
      | campo       | valor         |
      | fecha       | 2026-09-21    |
      | procedencia | Finca El Soto |
      | matrícula   | 1234BCD       |
    Y valido la operación
    Entonces veo el mensaje "La fecha no puede ser posterior a hoy"
    Y hay 0 entradas de uva

  Escenario: La matrícula tiene que tener entre 4 y 12 caracteres
    Cuando introduzco una entrada de uva con:
      | campo       | valor         |
      | fecha       | 2026-09-20    |
      | procedencia | Finca El Soto |
      | matrícula   | 12            |
    Y valido la operación
    Entonces veo el mensaje "La matrícula no es válida"
    Y hay 0 entradas de uva

  Escenario: Si no valido no se guarda nada
    Cuando introduzco una entrada de uva con:
      | campo       | valor         |
      | fecha       | 2026-09-20    |
      | procedencia | Finca El Soto |
      | matrícula   | 1234BCD       |
    Y cancelo la operación
    Entonces veo el mensaje "Operación cancelada: no se ha guardado nada"
    Y hay 0 entradas de uva
    Y el registro de operaciones tiene 0 apuntes

  Escenario: Queda registrado quién dio de alta la entrada
    Cuando introduzco una entrada de uva con:
      | campo       | valor         |
      | fecha       | 2026-09-20    |
      | procedencia | Finca El Soto |
      | matrícula   | 1234BCD       |
    Y valido la operación
    Entonces los últimos apuntes del registro de operaciones son:
      | usuario | tipo | entidad      | número |
      | ana     | ALTA | MateriaPrima | 1      |
