# language: es
@EP-06 @HU-06.4 @sprint-2
Característica: HU-06.4 Buscar una entrada de uva
  Como administrador
  quiero buscar las entradas por número, fecha o procedencia
  para consultarlas, completarlas o eliminarlas

  Antecedentes:
    Dado que existen los empleados:
      | usuario | contraseña   | nombre | apellidos  | DNI       | código de empresa | rol           | activo |
      | ana     | Vendimia2026 | Ana    | Ruiz Pérez | 12345678Z | VA0001            | administrador | sí     |
    Y que existen las entradas de uva:
      | número | fecha      | procedencia           | matrícula | descripción |
      | 1      | 2026-09-14 | Finca El Soto         | 1234BCD   |             |
      | 2      | 2026-09-15 | Viñas Altas           | 5678CDF   |             |
      | 3      | 2026-09-15 | Cooperativa Soto Alto | 9012FGH   |             |
    Y que he iniciado sesión como "ana"

  Escenario: Buscar por número
    Cuando busco entradas de uva por número "2"
    Entonces veo las entradas de uva:
      | número | procedencia |
      | 2      | Viñas Altas |

  Escenario: Buscar por fecha, de la más reciente a la más antigua
    Cuando busco entradas de uva por fecha "2026-09-15"
    Entonces veo las entradas de uva:
      | número | procedencia           |
      | 3      | Cooperativa Soto Alto |
      | 2      | Viñas Altas           |

  Escenario: Buscar por parte de la procedencia, sin distinguir mayúsculas
    Cuando busco entradas de uva por procedencia "soto"
    Entonces veo las entradas de uva:
      | número | procedencia           |
      | 3      | Cooperativa Soto Alto |
      | 1      | Finca El Soto         |

  Escenario: No hay ninguna coincidencia
    Cuando busco entradas de uva por procedencia "Ribera"
    Entonces veo el mensaje "No hay coincidencias"
    Y veo 0 entradas de uva
