# language: es
@EP-06 @HU-06.3 @sprint-1
Característica: HU-06.3 Saber si la uva se acepta
  Como administrador
  quiero que el sistema compare el grado de cada línea con el mínimo de su variedad
  para decidir en el momento si la uva se usa o va a abono

  Antecedentes:
    Dado que existen los empleados:
      | usuario | contraseña   | nombre | apellidos  | DNI       | código de empresa | rol           | activo |
      | ana     | Vendimia2026 | Ana    | Ruiz Pérez | 12345678Z | VA0001            | administrador | sí     |
    Y que existen las variedades:
      | nombre      | grado mínimo |
      | Tempranillo | 21.0         |
      | Garnacha    | 22.0         |
    Y que existen las entradas de uva:
      | número | fecha      | procedencia   | matrícula | descripción |
      | 1      | 2026-09-15 | Finca El Soto | 1234BCD   |             |
    Y que he iniciado sesión como "ana"

  Esquema del escenario: La línea se acepta si llega al mínimo de su variedad
    Cuando introduzco el detalle de la entrada 1:
      | variedad   | peso | grado   |
      | <variedad> | 1000 | <grado> |
    Y valido la operación
    Entonces el detalle de la entrada 1 es:
      | variedad   | peso   | grado   | aceptada   |
      | <variedad> | 1000.0 | <grado> | <aceptada> |

    Ejemplos:
      | variedad    | grado | aceptada |
      | Tempranillo | 21.0  | sí       |
      | Tempranillo | 24.5  | sí       |
      | Tempranillo | 20.9  | no       |
      | Garnacha    | 21.5  | no       |
      | Garnacha    | 22.0  | sí       |

  Escenario: El sistema avisa cuando hay uva que va a abono
    Cuando introduzco el detalle de la entrada 1:
      | variedad    | peso | grado |
      | Tempranillo | 3000 | 22.5  |
      | Garnacha    | 1200 | 20.0  |
    Y valido la operación
    Entonces veo el mensaje "Hay uva que no llega al grado mínimo: va a abono"
    Y los pesos de la entrada 1 son:
      | total  | aceptado | abono  |
      | 4200.0 | 3000.0   | 1200.0 |

  Escenario: Si toda la uva llega al mínimo no hay aviso de abono
    Cuando introduzco el detalle de la entrada 1:
      | variedad    | peso | grado |
      | Tempranillo | 3000 | 22.5  |
    Y valido la operación
    Entonces no veo el mensaje "Hay uva que no llega al grado mínimo: va a abono"
    Y los pesos de la entrada 1 son:
      | total  | aceptado | abono |
      | 3000.0 | 3000.0   | 0.0   |
