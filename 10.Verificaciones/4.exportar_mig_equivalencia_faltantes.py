# -*- coding: utf-8 -*-
import argparse
import csv
import os
import sys

import pymysql


MYSQL_CONFIG = {
    'host': 'tales.um.edu.ar',
    'user': 'root',
    'password': 'qmzp1029',
    'database': 'fcsadm',
    'charset': 'utf8mb4',
    'cursorclass': pymysql.cursors.DictCursor,
}

TABLA_MIG_EQUIVALENCIA = '`SIU-SIUM`.mig_equivalencia'

DIRECTORIO = os.path.dirname(os.path.abspath(__file__))


def parse_args():
    parser = argparse.ArgumentParser(
        description='Cruza un CSV de faltantes con mig_equivalencia y exporta las filas completas. Sólo lectura.'
    )
    parser.add_argument(
        '--csv',
        default=None,
        help=(
            'CSV de faltantes generado por 3.verificar_equivalencias_guarani.py. '
            'Por defecto usa faltantes_equivalencias_<idfacultad>.csv.'
        ),
    )
    parser.add_argument(
        '--salida',
        default=None,
        help=(
            'CSV de salida con todas las columnas de mig_equivalencia. '
            'Por defecto usa mig_equivalencia_faltantes_<idfacultad>.csv.'
        ),
    )
    parser.add_argument(
        '--idfacultad',
        type=int,
        default=4,
        help='ID de facultad a filtrar en mig_equivalencia (default: 4, fcsadm).',
    )
    return parser.parse_args()


def norm_int(valor):
    if valor is None:
        return None
    try:
        return int(valor)
    except (TypeError, ValueError):
        return None


def leer_ids(ruta):
    with open(ruta, 'r', encoding='utf-8-sig', newline='') as archivo:
        muestra = archivo.read(4096)
        archivo.seek(0)
        try:
            dialecto = csv.Sniffer().sniff(muestra, delimiters=';,\t')
            lector = csv.DictReader(archivo, dialect=dialecto)
        except csv.Error:
            lector = csv.DictReader(archivo, delimiter=';')

        campos = lector.fieldnames or []
        if 'mig_id' in campos:
            columna = 'mig_id'
        elif 'id' in campos:
            columna = 'id'
        else:
            raise ValueError(f'El CSV {ruta} no tiene la columna mig_id ni id.')

        filas = list(lector)

    ids = set()
    for fila in filas:
        if 'ya_cargada' in campos:
            estado = (fila.get('ya_cargada') or '').strip().upper()
            if estado and estado != 'N':
                continue
        valor = norm_int(fila.get(columna))
        if valor is not None:
            ids.add(valor)

    return sorted(ids), len(filas)


def exportar(ruta, columnas, filas):
    with open(ruta, 'w', newline='', encoding='utf-8-sig') as archivo:
        escritor = csv.DictWriter(archivo, fieldnames=columnas, delimiter=';')
        escritor.writeheader()
        for fila in filas:
            escritor.writerow({columna: fila.get(columna) for columna in columnas})


def main():
    argumentos = parse_args()

    ruta_csv = argumentos.csv or os.path.join(
        DIRECTORIO, f'faltantes_equivalencias_{argumentos.idfacultad}.csv'
    )
    ruta_salida = argumentos.salida or os.path.join(
        DIRECTORIO, f'mig_equivalencia_faltantes_{argumentos.idfacultad}.csv'
    )

    try:
        ids, filas_entrada = leer_ids(ruta_csv)
    except Exception as error:
        print(f'Error leyendo el CSV: {error}')
        return 1

    if not ids:
        print('No hay IDs para cruzar (ya_cargada = N).')
        return 1

    print(f'CSV de entrada: {ruta_csv}')
    print(f'Filas leídas: {filas_entrada}')
    print(f'IDs distintos a cruzar: {len(ids)}')
    print(f'Facultad: {argumentos.idfacultad}')

    conexion = None
    try:
        conexion = pymysql.connect(**MYSQL_CONFIG)
        with conexion.cursor() as cursor:
            marcadores = ', '.join(['%s'] * len(ids))
            cursor.execute(
                f"""
                SELECT *
                FROM {TABLA_MIG_EQUIVALENCIA}
                WHERE `_idfacultad` = %s
                  AND `_id` IN ({marcadores})
                ORDER BY `_id`
                """,
                [argumentos.idfacultad] + ids,
            )
            filas = cursor.fetchall()
            columnas = [descripcion[0] for descripcion in cursor.description]
    except pymysql.Error as error:
        print(f'Error consultando mig_equivalencia: {error}')
        return 1
    finally:
        if conexion is not None:
            conexion.close()

    encontrados = {norm_int(fila.get('_id')) for fila in filas}
    faltantes_en_bd = [valor for valor in ids if valor not in encontrados]

    exportar(ruta_salida, columnas, filas)

    print(f'\nFilas encontradas en mig_equivalencia: {len(filas)}')
    print(f'IDs sin coincidencia: {len(faltantes_en_bd)}')
    if faltantes_en_bd:
        print('  ' + ', '.join(str(valor) for valor in faltantes_en_bd[:50]))
        if len(faltantes_en_bd) > 50:
            print(f'  ... y {len(faltantes_en_bd) - 50} más')
    print(f'\nCSV generado: {ruta_salida} ({len(filas)} filas, {len(columnas)} columnas)')

    return 0


if __name__ == '__main__':
    sys.exit(main())
