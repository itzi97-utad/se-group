from datetime import date

import pytest

from corebodega import validacion as V


@pytest.mark.parametrize("dni", ["12345678Z", "11111111h", "87654321X", "00000000T"])
def test_dni_valido(dni):
    assert V.dni(dni) == dni.upper()


@pytest.mark.parametrize("dni", ["12345678A", "1234567Z", "X2345678Z", ""])
def test_dni_no_valido(dni):
    with pytest.raises(V.Invalido):
        V.dni(dni)


def test_codigo_empresa():
    assert V.codigo_empresa("va0007") == "VA0007"
    with pytest.raises(V.Invalido):
        V.codigo_empresa("VA007")


@pytest.mark.parametrize("texto,esperado", [("0,1", 0.1), ("40000", 40000.0), ("1800", 1800.0)])
def test_peso_en_rango(texto, esperado):
    assert V.peso(texto) == esperado


@pytest.mark.parametrize("texto", ["0", "-1", "40000.1", "mucho"])
def test_peso_fuera_de_rango(texto):
    with pytest.raises(V.Invalido):
        V.peso(texto)


def test_grado_admite_los_extremos():
    assert V.grado("0") == 0 and V.grado("35") == 35


def test_fecha_no_futura():
    with pytest.raises(V.Invalido):
        V.fecha("2026-09-21", date(2026, 9, 20))


def test_matricula_se_normaliza():
    assert V.matricula(" 1234 bcd ") == "1234BCD"


def test_busquedas_sin_tildes():
    assert V.sin_tildes("Martín Lázaro") == "martin lazaro"
