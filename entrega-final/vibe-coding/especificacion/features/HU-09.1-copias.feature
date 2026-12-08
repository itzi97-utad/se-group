# language: es
@EP-09 @HU-09.1 @sprint-3
Característica: HU-09.1 Hacer copias de seguridad
  Como responsable de la bodega
  quiero que se haga una copia de seguridad de los datos cada día
  para no perder la información si falla un equipo

  # La copia diaria la lanza el programador de tareas del servidor (cron)
  # con la misma orden que usan estos escenarios.

  Antecedentes:
    Dado que existen los empleados:
      | usuario | contraseña   | nombre | apellidos  | DNI       | código de empresa | rol           | activo |
      | ana     | Vendimia2026 | Ana    | Ruiz Pérez | 12345678Z | VA0001            | administrador | sí     |
    Y que existen las entradas de uva:
      | número | fecha      | procedencia   | matrícula | descripción |
      | 1      | 2026-09-15 | Finca El Soto | 1234BCD   |             |
      | 2      | 2026-09-16 | Viñas Altas   | 5678CDF   |             |

  Escenario: La copia lleva la fecha y la hora en su nombre
    Dado que la hora actual es "2026-09-20 23:30"
    Cuando hago una copia de seguridad
    Entonces existe la copia "corebodega-20260920-2330.db"

  Escenario: Una copia se puede restaurar con todos los datos
    Dado que he hecho una copia de seguridad
    Y que se ha eliminado la entrada 2
    Cuando restauro la última copia de seguridad
    Entonces hay 2 entradas de uva
    Y hay 1 empleados

  Escenario: Se conservan las 30 copias más recientes
    Dado que hay 30 copias de seguridad de días anteriores
    Cuando hago una copia de seguridad
    Entonces hay 30 copias de seguridad
    Y la copia más antigua se ha borrado
