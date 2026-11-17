# -*- coding: utf-8 -*-
import argparse
import csv
import sys
from collections import Counter

import pymysql


MYSQL_CONFIG = {
    'host': 'tales.um.edu.ar',
    'user': 'root',
    'password': 'qmzp1029',
    'database': 'fcsadm',
    'charset': 'utf8mb4',
    'cursorclass': pymysql.cursors.DictCursor,
}

CAMPOS_COMPARACION = ['en_mig_equivalencia']

MOTIVOS_COMPROBABLES = {'no está en Guaraní', 'fecha distinta', 'categoría distinta'}
MOTIVOS_NO_COMPROBABLES = {
    'sin actividad SGA',
    'sin inscripcion',
    'sin materia',
    'sin tipo de documento',
    'fecha inválida',
}


def parse_args():
    parser = argparse.ArgumentParser(
        description='Compara el CSV de calificaciones no migradas a Guaraní contra mig_equivalencia. Sólo lectura.'
    )
    parser.add_argument(
        '--csv',
        default='calificaciones_no_en_guarani.csv',
        help='CSV generado por verificar_calificaciones_guarani.py.'
    )
    parser.add_argument(
        '--idfacultad',
        type=int,
        default=14,
        help='ID de facultad para filtrar mig_equivalencia.'
    )
    parser.add_argument(
        '--csv-mig',
        default=None,
        help='CSV alternativo con la columna calificacion_id. Si se indica, no conecta a MySQL.'
    )
    parser.add_argument(
        '--salida',
        default=None,
        help='CSV de salida con la columna en_mig_equivalencia.'
    )
    parser.add_argument(
        '--detalle',
        action='store_true',
        help='Muestra las filas que no están en mig_equivalencia.'
    )
    parser.add_argument(
        '--limite',
        type=int,
        default=100,
        help='Máximo de filas a mostrar con --detalle.'
    )
    parser.add_argument(
        '--solo-comprobables',
        action='store_true',
        help='Compara sólo los motivos verificables: no está en Guaraní, fecha distinta, categoría distinta.'
    )
    return parser.parse_args()


def norm_id(valor):
    if valor is None:
        return ''
    texto = str(valor).strip()
    if texto.endswith('.0') and texto[:-2].isdigit():
        return texto[:-2]
    return texto


def leer_csv(ruta):
    with open(ruta, 'r', encoding='utf-8-sig', newline='') as archivo:
        muestra = archivo.read(4096)
        archivo.seek(0)
        try:
            dialecto = csv.Sniffer().sniff(muestra, delimiters=';,\t')
            lector = csv.DictReader(archivo, dialect=dialecto)
        except csv.Error:
            lector = csv.DictReader(archivo, delimiter=';')
        campos = lector.fieldnames or []
        filas = list(lector)
    return campos, filas


def cargar_mig_equivalencia(idfacultad):
    conexion = pymysql.connect(**MYSQL_CONFIG)
    try:
        with conexion.cursor() as cursor:
            cursor.execute(
                'SELECT DISTINCT calificacion_id '
                'FROM `SIU-SIUM`.mig_equivalencia '
                'WHERE _idfacultad = %s AND calificacion_id IS NOT NULL',
                (idfacultad,),
            )
            return {norm_id(fila['calificacion_id']) for fila in cursor.fetchall()}
    finally:
        conexion.close()


def cargar_mig_desde_csv(ruta):
    campos, filas = leer_csv(ruta)
    if 'calificacion_id' not in campos and 'id' not in campos:
        raise ValueError(f'El CSV {ruta} no tiene calificacion_id ni id.')
    columna = 'calificacion_id' if 'calificacion_id' in campos else 'id'
    return {norm_id(fila[columna]) for fila in filas}


def exportar_csv(ruta, campos, filas):
    with open(ruta, 'w', encoding='utf-8-sig', newline='') as archivo:
        escritor = csv.DictWriter(archivo, fieldnames=campos, delimiter=';')
        escritor.writeheader()
        escritor.writerows(filas)


def imprimir_resumen(filas, mig_ids, ruta_csv, idfacultad, solo_comprobables=False):
    ids_csv = {norm_id(fila['id']) for fila in filas}
    en_mig = ids_csv & mig_ids
    no_en_mig = ids_csv - mig_ids

    ids_comprobables = {
        norm_id(fila['id'])
        for fila in filas
        if fila.get('motivo') in MOTIVOS_COMPROBABLES
    }
    ids_no_comprobables = {
        norm_id(fila['id'])
        for fila in filas
        if fila.get('motivo') in MOTIVOS_NO_COMPROBABLES
    }
    comprobables_en_mig = ids_comprobables & mig_ids
    comprobables_no_en_mig = ids_comprobables - mig_ids
    no_comprobables_en_mig = ids_no_comprobables & mig_ids
    no_comprobables_no_en_mig = ids_no_comprobables - mig_ids

    print('COMPARACIÓN CON mig_equivalencia')
    print(f'  CSV: {ruta_csv}')
    print(f'  Facultad: {idfacultad}')
    if solo_comprobables:
        print('  Filtro: sólo comprobables')
    print(f'  Filas consideradas: {len(filas)}')
    print(f'  IDs distintos considerados: {len(ids_csv)}')
    print(f'  IDs de mig_equivalencia: {len(mig_ids)}')
    print(f'  En mig_equivalencia: {len(en_mig)}')
    print(f'  NO en mig_equivalencia: {len(no_en_mig)}')

    if comprobables_no_en_mig:
        print(
            f'  RESULTADO: faltan {len(comprobables_no_en_mig)} comprobables '
            'que no serán cubiertos por mig_equivalencia.'
        )
    elif no_en_mig:
        print('  RESULTADO: no hay faltantes comprobables; los no encontrados son no comprobables.')
    else:
        print('  RESULTADO: no falta ninguno; todos los IDs considerados están en mig_equivalencia.')

    print('\n  Comprobables:')
    print(f'    IDs en CSV: {len(ids_comprobables)}')
    print(f'    En mig_equivalencia: {len(comprobables_en_mig)}')
    print(f'    NO en mig_equivalencia: {len(comprobables_no_en_mig)}')

    print('\n  No comprobables:')
    print(f'    IDs en CSV: {len(ids_no_comprobables)}')
    print(f'    En mig_equivalencia: {len(no_comprobables_en_mig)}')
    print(f'    NO en mig_equivalencia: {len(no_comprobables_no_en_mig)}')

    motivos_no = Counter(
        fila.get('motivo', '') for fila in filas if norm_id(fila['id']) in no_en_mig
    )
    motivos_si = Counter(
        fila.get('motivo', '') for fila in filas if norm_id(fila['id']) in en_mig
    )

    print('\n  NO en mig_equivalencia por motivo:')
    for motivo, cantidad in sorted(motivos_no.items()):
        print(f'    {motivo or "(sin motivo)"}: {cantidad}')

    print('\n  SÍ en mig_equivalencia por motivo:')
    for motivo, cantidad in sorted(motivos_si.items()):
        print(f'    {motivo or "(sin motivo)"}: {cantidad}')

    solo_mig = mig_ids - ids_csv
    print(f'\n  IDs de mig_equivalencia que no están en el CSV: {len(solo_mig)}')

    return en_mig, no_en_mig, comprobables_no_en_mig


def imprimir_detalle(filas, no_en_mig, limite):
    if not no_en_mig:
        return
    print('\nDETALLE NO EN MIG_EQUIVALENCIA')
    columnas = [
        'id',
        'IDDocumento',
        'IDTipoDoc',
        'IDPlan',
        'IDMateria',
        'codigo',
        'fecha',
        'categoria',
        'motivo',
    ]
    print('\t'.join(columnas))
    mostradas = 0
    for fila in filas:
        if norm_id(fila['id']) not in no_en_mig:
            continue
        print('\t'.join('' if fila.get(columna) is None else str(fila.get(columna, '')) for columna in columnas))
        mostradas += 1
        if limite and mostradas >= limite:
            break


def main():
    argumentos = parse_args()
    try:
        campos, filas = leer_csv(argumentos.csv)
        if 'id' not in campos:
            raise ValueError(f'El CSV {argumentos.csv} no tiene la columna id.')
        if argumentos.solo_comprobables:
            filas = [fila for fila in filas if fila.get('motivo') in MOTIVOS_COMPROBABLES]
        if argumentos.csv_mig:
            mig_ids = cargar_mig_desde_csv(argumentos.csv_mig)
        else:
            mig_ids = cargar_mig_equivalencia(argumentos.idfacultad)
    except Exception as error:
        print(f'Error: {error}')
        return 1

    en_mig, no_en_mig, _ = imprimir_resumen(
        filas,
        mig_ids,
        argumentos.csv,
        argumentos.idfacultad,
        argumentos.solo_comprobables,
    )

    if argumentos.detalle:
        imprimir_detalle(filas, no_en_mig, argumentos.limite)

    if argumentos.salida:
        campos_salida = campos + CAMPOS_COMPARACION
        filas_salida = []
        for fila in filas:
            nueva = dict(fila)
            nueva['en_mig_equivalencia'] = 'S' if norm_id(fila['id']) in en_mig else 'N'
            filas_salida.append(nueva)
        exportar_csv(argumentos.salida, campos_salida, filas_salida)
        print(f'\nCSV generado: {argumentos.salida}')

    return 0


if __name__ == '__main__':
    sys.exit(main())
