# language: es
@EP-10 @HU-10.2 @sprint-1
Característica: HU-10.2 Cargar las variedades y su grado mínimo
  Como técnico de Neuranet
  quiero cargar las variedades de uva con su grado mínimo desde un fichero que nos da la bodega
  para que el sistema pueda decidir qué uva se acepta

  Escenario: Cargar un fichero de variedades
    Cuando cargo el fichero de variedades:
      """
      nombre;grado_minimo
      Tempranillo;21.0
      Garnacha;22,0
      Viura;19.5
      """
    Entonces existen las variedades:
      | nombre      | grado mínimo |
      | Garnacha    | 22.0         |
      | Tempranillo | 21.0         |
      | Viura       | 19.5         |

  Escenario: Si una línea no es válida no se carga ninguna
    Cuando cargo el fichero de variedades:
      """
      nombre;grado_minimo
      Tempranillo;21.0
      Garnacha;40
      Viura;
      """
    Entonces veo los mensajes:
      | mensaje                                                    |
      | Línea 3 del fichero: El grado tiene que estar entre 0 y 35 |
      | Línea 4 del fichero: Falta el dato: grado mínimo           |
    Y hay 0 variedades

  Escenario: Volver a cargar una variedad actualiza su grado mínimo
    Dado que existen las variedades:
      | nombre      | grado mínimo |
      | Tempranillo | 21.0         |
    Cuando cargo el fichero de variedades:
      """
      nombre;grado_minimo
      tempranillo;21.5
      """
    Entonces existen las variedades:
      | nombre      | grado mínimo |
      | Tempranillo | 21.5         |

  Escenario: Un nombre repetido en el mismo fichero es un error
    Cuando cargo el fichero de variedades:
      """
      nombre;grado_minimo
      Garnacha;22.0
      garnacha;21.0
      """
    Entonces veo el mensaje "Línea 3 del fichero: La variedad Garnacha está repetida"
    Y hay 0 variedades
