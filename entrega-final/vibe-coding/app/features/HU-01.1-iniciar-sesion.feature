# language: es
@EP-01 @HU-01.1 @sprint-1
Característica: HU-01.1 Iniciar sesión en CoreBodega
  Como administrador
  quiero entrar en CoreBodega con mi usuario y mi contraseña
  para que cada operación quede a mi nombre

  Antecedentes:
    Dado que existen los empleados:
      | usuario | contraseña   | nombre | apellidos   | DNI       | código de empresa | rol           | activo |
      | ana     | Vendimia2026 | Ana    | Ruiz Pérez  | 12345678Z | VA0001            | administrador | sí     |
      | luis    | Racimo2026   | Luis   | Gil Ortega  | 11111111H | VA0002            | personal      | sí     |
      | marta   | Mosto2026    | Marta  | Sanz Lázaro | 87654321X | VA0003            | administrador | no     |

  Escenario: Un administrador activo entra con sus credenciales
    Cuando inicio sesión con el usuario "ana" y la contraseña "Vendimia2026"
    Entonces se abre el menú de CoreBodega con las opciones:
      | opción                  |
      | MateriaPrima            |
      | Personal                |
      | Detalle Materia Prima   |
      | Registro de operaciones |
      | Cerrar sesión           |

  Esquema del escenario: Credenciales incorrectas
    Cuando inicio sesión con el usuario "<usuario>" y la contraseña "<contraseña>"
    Entonces veo el mensaje "Usuario o contraseña incorrectos"
    Y no tengo ninguna sesión abierta

    Ejemplos:
      | usuario | contraseña   |
      | ana     | Vendimia2025 |
      | pedro   | Vendimia2026 |
      | ana     |              |

  Escenario: Un empleado dado de baja no puede entrar
    Cuando inicio sesión con el usuario "marta" y la contraseña "Mosto2026"
    Entonces veo el mensaje "El usuario está dado de baja"
    Y no tengo ninguna sesión abierta

  Escenario: El personal de oficina no puede entrar en CoreBodega
    Cuando inicio sesión con el usuario "luis" y la contraseña "Racimo2026"
    Entonces veo el mensaje "CoreBodega solo es para administradores"
    Y no tengo ninguna sesión abierta

  Escenario: Sin sesión no se abre ninguna pantalla
    Dado que no he iniciado sesión
    Cuando abro la opción "MateriaPrima" del menú
    Entonces veo el mensaje "Debes iniciar sesión"
