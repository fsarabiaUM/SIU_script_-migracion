# -*- coding: utf-8 -*-
import argparse
import csv
import os
from collections import Counter

import pymysql

DEFAULT_DIR = r'C:\Users\Administrador\Documents\fi_migracion\final'

CONEXION_CONFIG = {
    'host': 'tales.um.edu.ar',
    'user': 'root',
    'password': 'qmzp1029',
    'database': 'fcsadm',
    'charset': 'utf8mb4',
    'cursorclass': pymysql.cursors.DictCursor,
}


def leer(ruta):
    with open(ruta, encoding='utf-8-sig', newline='') as archivo:
        return list(csv.DictReader(archivo, delimiter=';'))


def doc(valor):
    return str(valor).strip()


def entero(valor):
    try:
        return int(str(valor).strip())
    except (TypeError, ValueError):
        return None


def cargar_propuesta():
    conexion = pymysql.connect(**CONEXION_CONFIG)
    try:
        with conexion.cursor() as cur:
            cur.execute("""
                SELECT plan_siu, vinculo, nombre_carrera, carrera_siu
                FROM `SIU-SIUM`.propuesta
                WHERE idfacultad = 1
            """)
            return {
                entero(f['plan_siu']): f
                for f in cur.fetchall()
            }
    finally:
        conexion.close()


def verificar(rows, campos, alumnos, propuesta, etiqueta):
    conteo = Counter()
    otras = []
    for fila in rows:
        clave = (doc(fila[campos['documento']]), entero(fila[campos['tipo']]))
        alumno = alumnos.get(clave)
        if not alumno:
            conteo['sin_alumno'] += 1
            continue

        plan_acta = entero(fila[campos['plan']])
        version_acta = entero(fila[campos['version']])
        propuesta_acta = entero(fila[campos['propuesta']])
        plan_alumno = entero(alumno['_idplan'])
        version_alumno = entero(alumno['plan_version_actual'])
        propuesta_alumno = entero(alumno['propuesta'])

        if (
            plan_acta == plan_alumno
            and version_acta == version_alumno
            and propuesta_acta == propuesta_alumno
        ):
            conteo['coincide'] += 1
            continue

        conteo['no_coincide'] += 1
        info_acta = propuesta.get(version_acta, {})
        info_alumno = propuesta.get(version_alumno, {})
        if info_acta.get('vinculo') == info_alumno.get('vinculo'):
            conteo['misma_carrera'] += 1
        else:
            conteo['otra_carrera'] += 1
            if len(otras) < 20:
                otras.append((
                    clave,
                    'acta', (version_acta, info_acta.get('vinculo'), info_acta.get('nombre_carrera')),
                    'alumno', (version_alumno, info_alumno.get('vinculo'), info_alumno.get('nombre_carrera')),
                    'fecha', fila.get('fecha'),
                ))

    print('===', etiqueta, '===')
    print('  filas:', len(rows))
    print('  coincide:', conteo['coincide'])
    print('  no_coincide:', conteo['no_coincide'])
    print('  mismas_carrera:', conteo['misma_carrera'])
    print('  otra_carrera:', conteo['otra_carrera'])
    print('  sin_alumno:', conteo['sin_alumno'])
    for otro in otras:
        print('  ', otro)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--dir', default=DEFAULT_DIR)
    args = parser.parse_args()

    alumnos = leer(os.path.join(args.dir, 'alumnos_FI_nuevo.csv'))
    examenes = leer(os.path.join(args.dir, 'actas_examen_FI_nuevo.csv'))
    cursada = leer(os.path.join(args.dir, 'actas_cursada_FI_nuevo.csv'))
    propuesta = cargar_propuesta()

    alumnos_map = {
        (doc(f['nro_documento']), entero(f['tipo_documento'])): f
        for f in alumnos
    }

    verificar(examenes, {
        'documento': '_iddocumento',
        'tipo': '_idtipodocumento_siu',
        'plan': '_idplan',
        'version': '_plan_version',
        'propuesta': '_propuesta',
    }, alumnos_map, propuesta, 'ACTAS DE EXAMEN')

    verificar(cursada, {
        'documento': '_IDDocumento',
        'tipo': 'tipo_documento',
        'plan': '_IDPlan',
        'version': 'plan_version',
        'propuesta': 'propuesta',
    }, alumnos_map, propuesta, 'ACTAS DE CURSADA/PROMOCION')

    alternate = os.path.join(args.dir, 'alumnos_FI_nuevo_actualizado.csv')
    if os.path.exists(alternate):
        alt = leer(alternate)
        alt_map = {
            (doc(f['nro_documento']), entero(f['tipo_documento'])): f
            for f in alt
        }
        diff = []
        for clave, fila in alumnos_map.items():
            otra = alt_map.get(clave)
            if not otra:
                diff.append((clave, 'solo en alumnos'))
                continue
            if (
                entero(fila['_idplan']) != entero(otra['_idplan'])
                or entero(fila['plan_version_actual']) != entero(otra['plan_version_actual'])
            ):
                diff.append((
                    clave,
                    'principal', (fila['_idplan'], fila['plan_version_actual']),
                    'actualizado', (otra['_idplan'], otra['plan_version_actual']),
                ))
        print('=== alumnos vs actualizado ===')
        print('  filas alumnos:', len(alumnos))
        print('  filas actualizado:', len(alt))
        print('  diferencias plan:', len(diff))
        for d in diff[:20]:
            print('  ', d)


if __name__ == '__main__':
    main()
