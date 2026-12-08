"""Entidades de CoreBodega (modelo de diseño de la Entrega 2)."""
import enum
from datetime import date, datetime

from sqlalchemy import Boolean, Date, DateTime, Enum, Float, ForeignKey, Integer, String
from sqlalchemy.orm import DeclarativeBase, Mapped, mapped_column, relationship


class Base(DeclarativeBase):
    pass


class TipoOperacion(enum.Enum):
    ALTA = "ALTA"
    MODIFICACION = "MODIFICACION"
    BAJA = "BAJA"


class Variedad(Base):
    __tablename__ = "variedad"
    id: Mapped[int] = mapped_column(primary_key=True)
    nombre: Mapped[str] = mapped_column(String(40), unique=True)
    grado_minimo: Mapped[float] = mapped_column(Float)


class MateriaPrima(Base):
    __tablename__ = "materia_prima"
    numero: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=False)
    fecha: Mapped[date] = mapped_column(Date)
    procedencia: Mapped[str] = mapped_column(String(100))
    matricula_remolque: Mapped[str] = mapped_column(String(12))
    descripcion: Mapped[str] = mapped_column(String(255), default="")
    detalle: Mapped[list["DetalleMateriaPrima"]] = relationship(
        back_populates="materia_prima", cascade="all, delete-orphan", order_by="DetalleMateriaPrima.id")

    def anadir_detalle(self, variedad: "Variedad", peso_kg: float, grado: float) -> "DetalleMateriaPrima":
        linea = DetalleMateriaPrima(variedad=variedad, peso_kg=peso_kg, grado_azucar=grado)
        linea.evaluar()
        self.detalle.append(linea)
        return linea

    def peso_total(self) -> float:
        return round(sum(l.peso_kg for l in self.detalle), 1)

    def peso_aceptado(self) -> float:
        return round(sum(l.peso_kg for l in self.detalle if l.aceptada), 1)

    def peso_abono(self) -> float:
        return round(self.peso_total() - self.peso_aceptado(), 1)


class DetalleMateriaPrima(Base):
    __tablename__ = "detalle_materia_prima"
    id: Mapped[int] = mapped_column(primary_key=True)
    numero_mp: Mapped[int] = mapped_column(ForeignKey("materia_prima.numero"))
    variedad_id: Mapped[int] = mapped_column(ForeignKey("variedad.id"))
    peso_kg: Mapped[float] = mapped_column(Float)
    grado_azucar: Mapped[float] = mapped_column(Float)
    aceptada: Mapped[bool] = mapped_column(Boolean)
    materia_prima: Mapped[MateriaPrima] = relationship(back_populates="detalle")
    variedad: Mapped[Variedad] = relationship()

    def evaluar(self):
        self.aceptada = self.grado_azucar >= self.variedad.grado_minimo


class Empleado(Base):
    __tablename__ = "empleado"
    id: Mapped[int] = mapped_column(primary_key=True)
    codigo_empresa: Mapped[str] = mapped_column(String(6), unique=True)
    nombre: Mapped[str] = mapped_column(String(60))
    apellidos: Mapped[str] = mapped_column(String(80))
    dni: Mapped[str] = mapped_column(String(9), unique=True)
    telefono: Mapped[str] = mapped_column(String(9), default="")
    email: Mapped[str] = mapped_column(String(120), default="")
    usuario: Mapped[str] = mapped_column(String(20), unique=True)
    hash_contrasena: Mapped[str] = mapped_column(String(255))
    rol: Mapped[str] = mapped_column(String(20))
    activo: Mapped[bool] = mapped_column(Boolean, default=True)

    def es_administrador(self) -> bool:
        return self.rol == "administrador"


class RegistroOperacion(Base):
    __tablename__ = "registro_operacion"
    id: Mapped[int] = mapped_column(primary_key=True)
    fecha_hora: Mapped[datetime] = mapped_column(DateTime)
    empleado_id: Mapped[int] = mapped_column(ForeignKey("empleado.id"))
    tipo: Mapped[TipoOperacion] = mapped_column(Enum(TipoOperacion))
    entidad: Mapped[str] = mapped_column(String(30))
    id_entidad: Mapped[int] = mapped_column(Integer)
    descripcion: Mapped[str] = mapped_column(String(255), default="")
    empleado: Mapped[Empleado] = relationship()


class Contador(Base):
    """Último número de entrada usado: los números no se reutilizan (HU-06.5)."""
    __tablename__ = "contador"
    nombre: Mapped[str] = mapped_column(String(30), primary_key=True)
    valor: Mapped[int] = mapped_column(Integer, default=0)
