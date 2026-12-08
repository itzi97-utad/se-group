"""Órdenes de línea: instalación (HU-10.1), variedades (HU-10.2) y copias (HU-09.1)."""
import getpass

import click
from flask import current_app


def registrar_ordenes(app):
    def servicios():
        return current_app.extensions["servicios"]

    def mostrar(r):
        for m in r.mensajes:
            click.echo(m)

    @app.cli.command("instalar")
    def instalar():
        campos = ("nombre", "apellidos", "DNI", "código de empresa", "usuario")
        datos = {c: click.prompt(c) for c in campos}
        datos["contraseña"] = getpass.getpass("contraseña: ")
        mostrar(servicios().instalacion.instalar(datos))

    @app.cli.command("cargar-variedades")
    @click.argument("fichero", type=click.File(encoding="utf-8"))
    def cargar_variedades(fichero):
        r = servicios().instalacion.cargar_variedades(fichero.read())
        mostrar(r)
        if r.ok:
            click.echo(f"{r.datos} variedades cargadas")

    @app.cli.command("copia")
    def copia():
        click.echo(f"Copia guardada en {servicios().copias.hacer_copia().datos}")

    @app.cli.command("restaurar")
    def restaurar():
        click.echo(f"Restaurada {servicios().copias.restaurar_ultima().datos}")
