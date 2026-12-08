# language: es
@EP-07 @HU-07.4 @sprint-2
Característica: HU-07.4 Buscar un empleado
  Como administrador
  quiero buscar empleados por nombre, DNI o código de empresa
  para modificarlos o darlos de baja

  Antecedentes:
    Dado que existen los empleados:
      | usuario | contraseña   | nombre | apellidos     | DNI       | código de empresa | rol           | activo |
      | ana     | Vendimia2026 | Ana    | Ruiz Pérez    | 12345678Z | VA0001            | administrador | sí     |
      | luis    | Racimo2026   | Luis   | Gil Ortega    | 11111111H | VA0002            | personal      | sí     |
      | jorge   | Barrica2026  | Jorge  | Martín Blanco | 87654321X | VA0003            | administrador | no     |
    Y que he iniciado sesión como "ana"

  Escenario: Buscar por nombre o apellidos sin distinguir mayúsculas ni tildes
    Cuando busco empleados por nombre "martin"
    Entonces veo los empleados:
      | usuario | nombre | apellidos     | activo |
      | jorge   | Jorge  | Martín Blanco | no     |

  Escenario: Buscar por DNI
    Cuando busco empleados por DNI "11111111h"
    Entonces veo los empleados:
      | usuario | nombre | apellidos  | activo |
      | luis    | Luis   | Gil Ortega | sí     |

  Escenario: Buscar por código de empresa
    Cuando busco empleados por código de empresa "VA0001"
    Entonces veo los empleados:
      | usuario | nombre | apellidos  | activo |
      | ana     | Ana    | Ruiz Pérez | sí     |

  Escenario: Se muestran también los dados de baja, con su estado
    Cuando busco empleados por nombre "r"
    Entonces veo los empleados:
      | usuario | nombre | apellidos     | activo |
      | ana     | Ana    | Ruiz Pérez    | sí     |
      | jorge   | Jorge  | Martín Blanco | no     |
      | luis    | Luis   | Gil Ortega    | sí     |

  Escenario: No hay ninguna coincidencia
    Cuando busco empleados por DNI "00000000T"
    Entonces veo el mensaje "No hay coincidencias"
