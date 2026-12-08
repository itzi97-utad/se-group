# language: es
@EP-06 @HU-06.6 @sprint-2
Característica: HU-06.6 Consultar una entrada con su detalle
  Como administrador
  quiero ver una entrada con todas sus líneas y sus totales
  para comprobar lo que se registró sin poder cambiarlo por error

  Antecedentes:
    Dado que existen los empleados:
      | usuario | contraseña   | nombre | apellidos  | DNI       | código de empresa | rol           | activo |
      | ana     | Vendimia2026 | Ana    | Ruiz Pérez | 12345678Z | VA0001            | administrador | sí     |
    Y que existen las variedades:
      | nombre      | grado mínimo |
      | Tempranillo | 21.0         |
      | Viura       | 19.5         |
    Y que existen las entradas de uva:
      | número | fecha      | procedencia   | matrícula | descripción       |
      | 1      | 2026-09-15 | Finca El Soto | 1234BCD   | Remolque de Pablo |
      | 2      | 2026-09-16 | Viñas Altas   | 5678CDF   |                   |
    Y que la entrada 1 tiene el detalle:
      | variedad    | peso | grado |
      | Tempranillo | 2500 | 22.0  |
      | Viura       | 800  | 18.0  |
    Y que he iniciado sesión como "ana"

  Escenario: Ver una entrada con su detalle y sus totales
    Cuando consulto la entrada 1
    Entonces veo la entrada:
      | campo       | valor             |
      | número      | 1                 |
      | fecha       | 2026-09-15        |
      | procedencia | Finca El Soto     |
      | matrícula   | 1234BCD           |
      | descripción | Remolque de Pablo |
    Y el detalle de la entrada 1 es:
      | variedad    | peso   | grado | aceptada |
      | Tempranillo | 2500.0 | 22.0  | sí       |
      | Viura       | 800.0  | 18.0  | no       |
    Y los pesos de la entrada 1 son:
      | total  | aceptado | abono |
      | 3300.0 | 2500.0   | 800.0 |
    Y la pantalla no permite modificar la entrada

  Escenario: Una entrada sin detalle lo indica
    Cuando consulto la entrada 2
    Entonces veo el mensaje "La entrada 2 no tiene detalle todavía"
    Y la pantalla ofrece introducir el detalle

  Escenario: Consultar una entrada que no existe
    Cuando consulto la entrada 99
    Entonces veo el mensaje "La entrada 99 no existe"
