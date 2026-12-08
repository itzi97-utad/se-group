"""La fecha y la hora del sistema. Las pruebas pueden fijarlas."""
from datetime import date, datetime


class Reloj:
    def __init__(self):
        self._ahora = None

    def fijar(self, ahora: datetime):
        self._ahora = ahora

    def ahora(self) -> datetime:
        return self._ahora or datetime.now().replace(second=0, microsecond=0)

    def hoy(self) -> date:
        return self.ahora().date()
