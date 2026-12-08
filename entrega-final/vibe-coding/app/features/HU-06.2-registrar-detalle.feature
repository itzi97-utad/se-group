# language: es
@EP-06 @HU-06.2 @sprint-1
Característica: HU-06.2 Registrar el detalle por variedad
  Como administrador
  quiero añadir a una entrada una línea por variedad con su peso y su grado de azúcar
  para saber cuánta uva de cada tipo ha llegado

  Antecedentes:
    Dado que existen los empleados:
      | usuario | contraseña   | nombre | apellidos  | DNI       | código de empresa | rol           | activo |
      | ana     | Vendimia2026 | Ana    | Ruiz Pérez | 12345678Z | VA0001            | administrador | sí     |
    Y que existen las variedades:
      | nombre      | grado mínimo |
      | Tempranillo | 21.0         |
      | Garnacha    | 22.0         |
      | Viura       | 19.5         |
    Y que existen las entradas de uva:
      | número | fecha      | procedencia   | matrícula | descripción |
      | 1      | 2026-09-15 | Finca El Soto | 1234BCD   |             |
    Y que he iniciado sesión como "ana"

  Escenario: Registrar varias líneas de una entrada
    Cuando introduzco el detalle de la entrada 1:
      | variedad    | peso   | grado |
      | Tempranillo | 4200.5 | 23.1  |
      | Garnacha    | 1800   | 22.4  |
    Y valido la operación
    Entonces el detalle de la entrada 1 es:
      | variedad    | peso   | grado | aceptada |
      | Tempranillo | 4200.5 | 23.1  | sí       |
      | Garnacha    | 1800.0 | 22.4  | sí       |
    Y los últimos apuntes del registro de operaciones son:
      | usuario | tipo | entidad             | número |
      | ana     | ALTA | DetalleMateriaPrima | 1      |

  Escenario: Una variedad puede repetirse en varias líneas
    Cuando introduzco el detalle de la entrada 1:
      | variedad    | peso | grado |
      | Tempranillo | 2000 | 23.0  |
      | Tempranillo | 1500 | 21.5  |
    Y valido la operación
    Entonces el detalle de la entrada 1 tiene 2 líneas

  Escenario: Solo se puede añadir detalle a una entrada que existe
    Cuando introduzco el detalle de la entrada 99:
      | variedad    | peso | grado |
      | Tempranillo | 2000 | 23.0  |
    Y valido la operación
    Entonces veo el mensaje "La entrada 99 no existe"

  Esquema del escenario: Una línea no válida impide guardar todo el detalle
    Cuando introduzco el detalle de la entrada 1:
      | variedad   | peso   | grado   |
      | Garnacha   | 1000   | 22.5    |
      | <variedad> | <peso> | <grado> |
    Y valido la operación
    Entonces veo el mensaje "<mensaje>"
    Y la entrada 1 no tiene detalle

    Ejemplos:
      | variedad    | peso  | grado | mensaje                                                 |
      | Albariño    | 1000  | 22.0  | La variedad Albariño no existe                          |
      | Tempranillo | 0     | 22.0  | El peso tiene que ser mayor que 0 y como mucho 40000 kg |
      | Tempranillo | -50   | 22.0  | El peso tiene que ser mayor que 0 y como mucho 40000 kg |
      | Tempranillo | 40001 | 22.0  | El peso tiene que ser mayor que 0 y como mucho 40000 kg |
      | Tempranillo | 1000  | 35.1  | El grado tiene que estar entre 0 y 35                   |
      | Tempranillo | 1000  | -1    | El grado tiene que estar entre 0 y 35                   |
      |             | 1000  | 22.0  | Falta el dato: variedad                                 |
      | Tempranillo |       | 22.0  | Falta el dato: peso                                     |
      | Tempranillo | 1000  |       | Falta el dato: grado                                    |

  Escenario: El detalle validado no se puede modificar ni ampliar
    Dado que la entrada 1 tiene el detalle:
      | variedad    | peso | grado |
      | Tempranillo | 3000 | 22.0  |
    Cuando introduzco el detalle de la entrada 1:
      | variedad | peso | grado |
      | Viura    | 500  | 20.0  |
    Y valido la operación
    Entonces veo el mensaje "La entrada 1 ya tiene detalle y no se puede modificar"
    Y el detalle de la entrada 1 tiene 1 líneas

  Escenario: Si no valido el detalle no se guarda
    Cuando introduzco el detalle de la entrada 1:
      | variedad    | peso | grado |
      | Tempranillo | 3000 | 22.0  |
    Y cancelo la operación
    Entonces la entrada 1 no tiene detalle
    Y el registro de operaciones tiene 0 apuntes
