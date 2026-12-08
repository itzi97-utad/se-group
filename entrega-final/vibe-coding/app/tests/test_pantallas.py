"""Recorrido completo por las pantallas: entrar, registrar un remolque con su detalle y salir."""
from werkzeug.security import generate_password_hash

from corebodega import crear_app
from corebodega.modelos import Empleado, Variedad


def test_recorrido_de_un_remolque(tmp_path):
    app = crear_app({"TESTING": True, "SECRET_KEY": "x", "DATABASE_URL": f"sqlite:///{tmp_path / 'bd.db'}",
                     "CARPETA_COPIAS": str(tmp_path / "copias")})
    sv = app.extensions["servicios"]
    with sv.bd.begin() as s:
        s.add(Empleado(usuario="ana", hash_contrasena=generate_password_hash("Vendimia2026"), nombre="Ana",
                       apellidos="Ruiz", dni="12345678Z", codigo_empresa="VA0001", rol="administrador"))
        s.add(Variedad(nombre="Tempranillo", grado_minimo=21))
    web = app.test_client()

    assert web.get("/materia-prima", follow_redirects=True).status_code == 401
    assert "MateriaPrima" in web.post("/entrar", data={"usuario": "ana", "contraseña": "Vendimia2026"},
                                      follow_redirects=True).get_data(as_text=True)

    web.post("/materia-prima/nueva", data={"fecha": "2026-01-10", "procedencia": "Finca El Soto", "matrícula": "1234BCD"})
    assert "Entrada 1 guardada" in web.post("/validar", data={"decision": "validar"}).get_data(as_text=True)

    web.post("/detalle/1", data={"variedad": ["Tempranillo", ""], "peso": ["3000", ""], "grado": ["19", ""]})
    assert "va a abono" in web.post("/validar", data={"decision": "validar"}).get_data(as_text=True)
    ficha = web.get("/materia-prima/1").get_data(as_text=True)
    assert "A abono: 3000.0 kg" in ficha and "<input" not in ficha

    web.post("/materia-prima/nueva", data={"fecha": "2026-01-10", "procedencia": "X", "matrícula": "1"})
    assert "Operación cancelada" in web.post("/validar", data={"decision": "cancelar"}).get_data(as_text=True)

    assert 'data-pantalla="entrar"' in web.get("/salir", follow_redirects=True).get_data(as_text=True)
