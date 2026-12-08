# language: es
@EP-06 @HU-06.5 @sprint-2
Característica: HU-06.5 Eliminar una entrada tirada o metida por error
  Como administrador
  quiero eliminar una entrada que se ha tirado entera o que se metió mal
  para que los datos de la bodega sean correctos

  Antecedentes:
    Dado que hoy es "2026-09-20"
    Y que existen los empleados:
      | usuario | contraseña   | nombre | apellidos  | DNI       | código de empresa | rol           | activo |
      | ana     | Vendimia2026 | Ana    | Ruiz Pérez | 12345678Z | VA0001            | administrador | sí     |
    Y que existen las variedades:
      | nombre      | grado mínimo |
      | Tempranillo | 21.0         |
    Y que existen las entradas de uva:
      | número | fecha      | procedencia   | matrícula | descripción |
      | 1      | 2026-09-15 | Finca El Soto | 1234BCD   |             |
      | 2      | 2026-09-16 | Viñas Altas   | 5678CDF   |             |
    Y que la entrada 2 tiene el detalle:
      | variedad    | peso | grado |
      | Tempranillo | 3000 | 19.0  |
    Y que he iniciado sesión como "ana"

  Escenario: Eliminar una entrada con su detalle
    Cuando pido eliminar la entrada 2
    Y valido la operación
    Entonces veo el mensaje "Entrada 2 eliminada"
    Y existen las entradas de uva:
      | número | fecha      | procedencia   | matrícula | descripción |
      | 1      | 2026-09-15 | Finca El Soto | 1234BCD   |             |
    Y no queda detalle de la entrada 2

  Escenario: Si no valido, la entrada sigue igual
    Cuando pido eliminar la entrada 2
    Y cancelo la operación
    Entonces hay 2 entradas de uva
    Y el detalle de la entrada 2 tiene 1 líneas

  Escenario: Queda registrado quién la eliminó aunque ya no exista
    Cuando pido eliminar la entrada 1
    Y valido la operación
    Entonces los últimos apuntes del registro de operaciones son:
      | usuario | tipo | entidad      | número |
      | ana     | BAJA | MateriaPrima | 1      |

  Escenario: No se puede eliminar una entrada que no existe
    Cuando pido eliminar la entrada 99
    Entonces veo el mensaje "La entrada 99 no existe"

  Escenario: Los números de entrada no se reutilizan
    Dado que he eliminado la entrada 2
    Cuando introduzco una entrada de uva con:
      | campo       | valor         |
      | fecha       | 2026-09-20    |
      | procedencia | Finca El Soto |
      | matrícula   | 1234BCD       |
    Y valido la operación
    Entonces veo el mensaje "Entrada 3 guardada"
