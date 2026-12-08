# language: es
@EP-01 @HU-01.2 @sprint-1
Característica: HU-01.2 Cerrar sesión
  Como administrador
  quiero cerrar mi sesión al terminar
  para que nadie haga operaciones a mi nombre en un ordenador compartido

  Antecedentes:
    Dado que existen los empleados:
      | usuario | contraseña   | nombre | apellidos  | DNI       | código de empresa | rol           | activo |
      | ana     | Vendimia2026 | Ana    | Ruiz Pérez | 12345678Z | VA0001            | administrador | sí     |
    Y que he iniciado sesión como "ana"

  Escenario: Al cerrar la sesión vuelvo a la pantalla de entrada
    Cuando cierro la sesión
    Entonces veo la pantalla de entrada
    Y no tengo ninguna sesión abierta

  Escenario: Después de cerrar la sesión no puedo hacer operaciones
    Dado que he cerrado la sesión
    Cuando introduzco una entrada de uva con:
      | campo       | valor         |
      | fecha       | 2026-09-15    |
      | procedencia | Finca El Soto |
      | matrícula   | 1234BCD       |
    Entonces veo el mensaje "Debes iniciar sesión"
    Y hay 0 entradas de uva
