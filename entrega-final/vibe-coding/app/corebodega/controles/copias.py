import sqlite3
from pathlib import Path

from . import Control, Resultado

CONSERVAR = 30


class ControlCopias(Control):
    """Copias de la base de datos SQLite (HU-09.1). En PostgreSQL se usa pg_dump."""

    def __init__(self, bd, reloj, motor, carpeta: Path):
        super().__init__(bd, reloj)
        self.motor = motor
        self.fichero_bd = Path(motor.url.database)
        self.carpeta = Path(carpeta)

    def copias(self) -> list[Path]:
        return sorted(self.carpeta.glob("corebodega-*.db"))

    def hacer_copia(self) -> Resultado:
        self.carpeta.mkdir(parents=True, exist_ok=True)
        destino = self.carpeta / f"corebodega-{self.reloj.ahora():%Y%m%d-%H%M}.db"
        with sqlite3.connect(self.fichero_bd) as origen, sqlite3.connect(destino) as copia:
            origen.backup(copia)
        for vieja in self.copias()[:-CONSERVAR]:
            vieja.unlink()
        return Resultado(True, datos=destino)

    def restaurar_ultima(self) -> Resultado:
        ultima = self.copias()[-1]
        self.motor.dispose()
        with sqlite3.connect(ultima) as copia, sqlite3.connect(self.fichero_bd) as destino:
            copia.backup(destino)
        return Resultado(True, datos=ultima)
