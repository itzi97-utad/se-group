# language: es
@EP-09 @HU-09.2 @sprint-3 @manual @infraestructura
Característica: HU-09.2 Seguir trabajando si falla el servidor central
  Como administrador
  quiero seguir trabajando si se cae el servidor central
  para que la vendimia no se pare

  # Prueba manual de la instalación real (despliegue del TCO). No la ejecuta
  # la aplicación generada con IA: la hace Neuranet en la fase de Transición y
  # se repite una vez al año, antes de la vendimia.

  Escenario: El servidor de respaldo toma el relevo
    Dado que CoreBodega funciona con el servidor central y el de respaldo
    Y que he registrado la entrada de uva 1 y la he validado
    Cuando se apaga el servidor central
    Entonces en menos de 15 minutos puedo volver a entrar en CoreBodega
    Y la entrada de uva 1 sigue existiendo

  Escenario: No se pierde ninguna operación validada antes de la caída
    Dado que he validado 20 operaciones seguidas en CoreBodega
    Cuando se apaga el servidor central justo después de la última
    Entonces tras el cambio al servidor de respaldo están las 20 operaciones
    Y el registro de operaciones tiene sus 20 apuntes
