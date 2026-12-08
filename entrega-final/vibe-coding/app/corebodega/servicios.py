"""Crea los controles con su base de datos y su reloj."""
from pathlib import Path

from sqlalchemy import create_engine, event
from sqlalchemy.orm import sessionmaker

from .controles.acceso import ControlAcceso
from .controles.copias import ControlCopias
from .controles.detalle import ControlDetalleMP
from .controles.empleado import ControlEmpleado
from .controles.instalacion import ControlInstalacion
from .controles.materia_prima import ControlMateriaPrima
from .controles.registro import ControlRegistro
from .modelos import Base
from .reloj import Reloj


class Servicios:
    def __init__(self, url_bd: str, carpeta_copias: str | Path = "copias"):
        self.motor = create_engine(url_bd)
        if self.motor.dialect.name == "sqlite":
            event.listen(self.motor, "connect", lambda con, _: con.execute("PRAGMA foreign_keys=ON"))
        Base.metadata.create_all(self.motor)
        self.bd = sessionmaker(self.motor, expire_on_commit=False)
        self.reloj = Reloj()
        self.registro = ControlRegistro(self.bd, self.reloj)
        self.acceso = ControlAcceso(self.bd, self.reloj)
        self.materia_prima = ControlMateriaPrima(self.bd, self.reloj, self.registro)
        self.detalle = ControlDetalleMP(self.bd, self.reloj, self.registro)
        self.empleado = ControlEmpleado(self.bd, self.reloj, self.registro)
        self.instalacion = ControlInstalacion(self.bd, self.reloj)
        if self.motor.dialect.name == "sqlite":
            self.copias = ControlCopias(self.bd, self.reloj, self.motor, carpeta_copias)
