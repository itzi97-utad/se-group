"""Reglas de formato de dominio.md. Devuelven el valor normalizado o lanzan Invalido."""
import re
import unicodedata
from datetime import date

from . import mensajes as M

LETRAS_DNI = "TRWAGMYFPDXBNJZSQVHLCKE"


class Invalido(Exception):
    pass


def vacio(valor) -> bool:
    return valor is None or str(valor).strip() == ""


def sin_tildes(texto: str) -> str:
    sin = unicodedata.normalize("NFD", texto)
    return "".join(c for c in sin if unicodedata.category(c) != "Mn").lower()


def decimal(texto, minimo, maximo, mensaje, minimo_incluido=True) -> float:
    try:
        valor = float(str(texto).strip().replace(",", "."))
    except ValueError:
        raise Invalido(mensaje)
    por_abajo = valor < minimo if minimo_incluido else valor <= minimo
    if por_abajo or valor > maximo:
        raise Invalido(mensaje)
    return round(valor, 1)


def peso(texto) -> float:
    return decimal(texto, 0, 40000, M.M07, minimo_incluido=False)


def grado(texto) -> float:
    return decimal(texto, 0, 35, M.M08)


def fecha(texto, hoy: date) -> date:
    try:
        valor = date.fromisoformat(str(texto).strip())
    except ValueError:
        raise Invalido(M.M33)
    if valor > hoy:
        raise Invalido(M.M06)
    return valor


def matricula(texto) -> str:
    valor = re.sub(r"\s+", "", str(texto)).upper()
    if not 4 <= len(valor) <= 12 or not valor.isalnum():
        raise Invalido(M.M24)
    return valor


def dni(texto) -> str:
    valor = str(texto).strip().upper()
    if not re.fullmatch(r"\d{8}[A-Z]", valor) or LETRAS_DNI[int(valor[:8]) % 23] != valor[8]:
        raise Invalido(M.M16)
    return valor


def codigo_empresa(texto) -> str:
    valor = str(texto).strip().upper()
    if not re.fullmatch(r"VA\d{4}", valor):
        raise Invalido(M.M17)
    return valor


def usuario(texto) -> str:
    valor = str(texto).strip()
    if not re.fullmatch(r"[a-z0-9._]{3,20}", valor):
        raise Invalido(M.M25)
    return valor


def telefono(texto) -> str:
    valor = str(texto).strip()
    if not re.fullmatch(r"\d{9}", valor):
        raise Invalido(M.M22)
    return valor


def email(texto) -> str:
    valor = str(texto).strip()
    if not re.fullmatch(r"[^@\s]+@[^@\s]+\.[^@\s]+", valor):
        raise Invalido(M.M23)
    return valor


def contrasena(texto) -> str:
    if len(str(texto)) < 8:
        raise Invalido(M.M18)
    return str(texto)


def texto(valor, minimo, maximo, mensaje) -> str:
    valor = str(valor).strip()
    if not minimo <= len(valor) <= maximo:
        raise Invalido(mensaje)
    return valor


def rol(texto) -> str:
    valor = str(texto).strip()
    if valor not in ("administrador", "personal"):
        raise Invalido(M.M05.format(campo="rol"))
    return valor
