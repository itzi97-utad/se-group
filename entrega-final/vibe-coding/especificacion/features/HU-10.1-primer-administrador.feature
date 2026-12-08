# language: es
@EP-10 @HU-10.1 @sprint-1
Característica: HU-10.1 Crear el primer administrador al instalar
  Como técnico de Neuranet
  quiero crear el primer administrador al instalar el sistema
  para que la bodega pueda empezar a dar de alta al resto (S-06)

  Escenario: Instalar crea el primer administrador
    Dado que no hay ningún empleado
    Cuando instalo el sistema con el administrador:
      | campo             | valor        |
      | nombre            | Ana          |
      | apellidos         | Ruiz Pérez   |
      | DNI               | 12345678Z    |
      | código de empresa | VA0001       |
      | usuario           | ana          |
      | contraseña        | Vendimia2026 |
    Entonces el empleado "ana" tiene:
      | campo  | valor         |
      | rol    | administrador |
      | activo | sí            |
    Y puedo iniciar sesión con el usuario "ana" y la contraseña "Vendimia2026"

  Escenario: Si ya hay un administrador no se crea otro
    Dado que existen los empleados:
      | usuario | contraseña   | nombre | apellidos  | DNI       | código de empresa | rol           | activo |
      | ana     | Vendimia2026 | Ana    | Ruiz Pérez | 12345678Z | VA0001            | administrador | sí     |
    Cuando instalo el sistema con el administrador:
      | campo             | valor      |
      | nombre            | Pedro      |
      | apellidos         | Lara Gómez |
      | DNI               | 11111111H  |
      | código de empresa | VA0009     |
      | usuario           | pedro      |
      | contraseña        | Prensa2026 |
    Entonces veo el mensaje "La instalación ya está hecha: ya hay un administrador"
    Y hay 1 empleados

  Escenario: Se aplican las mismas reglas que en el alta de empleados
    Dado que no hay ningún empleado
    Cuando instalo el sistema con el administrador:
      | campo             | valor      |
      | nombre            | Ana        |
      | apellidos         | Ruiz Pérez |
      | DNI               | 12345678A  |
      | código de empresa | VA0001     |
      | usuario           | ana        |
      | contraseña        | corta      |
    Entonces veo los mensajes:
      | mensaje                                             |
      | El DNI no es válido                                 |
      | La contraseña tiene que tener al menos 8 caracteres |
    Y hay 0 empleados
