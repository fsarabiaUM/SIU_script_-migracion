# -*- coding: utf-8 -*-
import csv
import os
from collections import Counter, defaultdict

import psycopg2
import pymysql

DIRECTORIO = os.path.dirname(os.path.abspath(__file__))
ENTRADA = os.path.join(DIRECTORIO, 'equivalencias_FI_desde_2026-03-30.csv')
SALIDA = os.path.join(DIRECTORIO, 'equivalencias_FI_desde_2026-03-30_filtrado.csv')
DESCARTADAS = os.path.join(DIRECTORIO, 'equivalencias_FI_descartadas.csv')

MYSQL_CONFIG = {
    'host': 'tales.um.edu.ar',
    'user': 'root',
    'password': 'qmzp1029',
    'database': 'fcsadm',
    'charset': 'utf8mb4',
    'cursorclass': pymysql.cursors.DictCursor,
}

PG_CONFIG = {
    'host': '192.168.11.34',
    'database': 'toba_3_3',
    'user': 'umuser',
    'password': 'qJCiAkXghxpbDW3',
}


def entero(valor):
    try:
        return int(str(valor).strip())
    except (TypeError, ValueError):
        return None


def leer_csv(ruta):
    with open(ruta, encoding='utf-8-sig', newline='') as archivo:
        lector = csv.DictReader(archivo, delimiter=';')
        return lector.fieldnames, list(lector)


def escribir_csv(ruta, columnas, filas):
    with open(ruta, 'w', newline='', encoding='utf-8-sig') as archivo:
        escritor = csv.DictWriter(archivo, fieldnames=columnas, delimiter=';')
        escritor.writeheader()
        escritor.writerows(filas)


def main():
    columnas, filas = leer_csv(ENTRADA)
    docs = sorted({str(fila['nro_documento']).strip() for fila in filas})

    my = pymysql.connect(**MYSQL_CONFIG)
    try:
        with my.cursor() as cur:
            cur.execute(
                "SELECT nro_documento, tipo_documento, propuesta, plan_version_actual "
                "FROM `SIU-SIUM`.mig_alumnos_FI_nuevo"
            )
            alumnos = {
                (str(f['nro_documento']).strip(), int(f['tipo_documento'])): f
                for f in cur.fetchall()
            }
    finally:
        my.close()

    pg = psycopg2.connect(**PG_CONFIG)
    pg.set_session(readonly=True)
    try:
        with pg.cursor() as cur:
            cur.execute(
                "SELECT identificacion, plan_version FROM negocio.vw_alumnos "
                "WHERE identificacion = ANY(%s)",
                (docs,),
            )
            guarani = defaultdict(set)
            for identificacion, plan_version in cur.fetchall():
                valor = entero(plan_version)
                if valor is not None:
                    guarani[str(identificacion).strip()].add(valor)
    finally:
        pg.close()

    mantenidas = []
    descartadas = []
    motivos = Counter()
    por_origen = Counter()
    for fila in filas:
        doc = str(fila['nro_documento']).strip()
        tipo = entero(fila['tipo_documento'])
        propuesta = entero(fila['propuesta_alumno'])
        plan_version = entero(fila['plan_version'])
        alumno = alumnos.get((doc, tipo))
        coincide_mig = (
            alumno is not None
            and propuesta == int(alumno['propuesta'])
            and plan_version == int(alumno['plan_version_actual'])
        )
        coincide_guarani = plan_version in guarani.get(doc, set())
        if coincide_mig or coincide_guarani:
            motivos['mig_alumnos' if coincide_mig else 'guarani'] += 1
            por_origen[(fila['origen'], 'mantenida')] += 1
            mantenidas.append(fila)
        else:
            motivo = 'sin_coincidencia'
            if alumno is None:
                motivo = 'sin_alumno'
            motivos[motivo] += 1
            por_origen[(fila['origen'], 'descartada')] += 1
            nueva = dict(fila)
            nueva['motivo'] = motivo
            descartadas.append(nueva)

    escribir_csv(SALIDA, columnas, mantenidas)
    escribir_csv(DESCARTADAS, columnas + ['motivo'], descartadas)

    print('Entrada:', len(filas))
    print('Mantenidas:', len(mantenidas))
    print('Descartadas:', len(descartadas))
    print('Motivos:', dict(motivos))
    print('Por origen:', dict(por_origen))
    print('Archivo filtrado:', SALIDA)
    print('Archivo descartadas:', DESCARTADAS)


if __name__ == '__main__':
    main()
