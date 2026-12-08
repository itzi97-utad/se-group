# language: es
@EP-08 @HU-08.1 @sprint-1
Característica: HU-08.1 Dejar constancia de quién hace cada operación
  Como responsable de la bodega
  quiero que cada alta, modificación o baja de CoreBodega guarde quién la hizo y cuándo
  para poder pedir explicaciones si algo está mal

  Antecedentes:
    Dado que hoy es "2026-09-20"
    Y que existen los empleados:
      | usuario | contraseña   | nombre | apellidos     | DNI       | código de empresa | rol           | activo |
      | ana     | Vendimia2026 | Ana    | Ruiz Pérez    | 12345678Z | VA0001            | administrador | sí     |
      | jorge   | Barrica2026  | Jorge  | Martín Blanco | 87654321X | VA0003            | administrador | sí     |
    Y que existen las variedades:
      | nombre      | grado mínimo |
      | Tempranillo | 21.0         |
    Y que he iniciado sesión como "jorge"

  Escenario: Cada operación validada deja un apunte completo
    Cuando introduzco una entrada de uva con:
      | campo       | valor         |
      | fecha       | 2026-09-20    |
      | procedencia | Finca El Soto |
      | matrícula   | 1234BCD       |
    Y valido la operación
    Entonces el último apunte del registro de operaciones tiene:
      | campo       | valor                      |
      | usuario     | jorge                      |
      | tipo        | ALTA                       |
      | entidad     | MateriaPrima               |
      | número      | 1                          |
      | descripción | Entrada 1 de Finca El Soto |
    Y el último apunte del registro de operaciones tiene la fecha de hoy

  Escenario: Todas las operaciones quedan registradas, en orden
    Cuando introduzco una entrada de uva con:
      | campo       | valor         |
      | fecha       | 2026-09-20    |
      | procedencia | Finca El Soto |
      | matrícula   | 1234BCD       |
    Y valido la operación
    Y introduzco el detalle de la entrada 1:
      | variedad    | peso | grado |
      | Tempranillo | 3000 | 22.0  |
    Y valido la operación
    Y pido eliminar la entrada 1
    Y valido la operación
    Entonces el registro de operaciones contiene los apuntes:
      | usuario | tipo | entidad             | número |
      | jorge   | ALTA | MateriaPrima        | 1      |
      | jorge   | ALTA | DetalleMateriaPrima | 1      |
      | jorge   | BAJA | MateriaPrima        | 1      |

  Escenario: Las operaciones canceladas o con errores no dejan apunte
    Cuando introduzco una entrada de uva con:
      | campo       | valor         |
      | fecha       | 2026-09-20    |
      | procedencia | Finca El Soto |
      | matrícula   | 1234BCD       |
    Y cancelo la operación
    Y introduzco una entrada de uva con:
      | campo       | valor      |
      | fecha       | 2026-09-20 |
      | procedencia |            |
      | matrícula   | 1234BCD    |
    Y valido la operación
    Entonces el registro de operaciones tiene 0 apuntes

  Escenario: Si no se puede guardar el apunte, la operación no se hace
    Dado que el registro de operaciones no se puede guardar
    Cuando introduzco una entrada de uva con:
      | campo       | valor         |
      | fecha       | 2026-09-20    |
      | procedencia | Finca El Soto |
      | matrícula   | 1234BCD       |
    Y valido la operación
    Entonces veo un mensaje de error
    Y hay 0 entradas de uva

  Escenario: Los apuntes no se pueden modificar ni borrar
    Dado que he registrado una entrada de uva
    Cuando abro la opción "Registro de operaciones" del menú
    Entonces la pantalla no ofrece modificar ni borrar apuntes
