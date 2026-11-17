# -*- coding: utf-8 -*-
import argparse
import csv
import os
import sys
from decimal import Decimal

import psycopg2
import psycopg2.extras
import pymysql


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

PG_SCHEMA = 'negocio'

DIRECTORIO = os.path.dirname(os.path.abspath(__file__))

TABLA_MIG_EQUIVALENCIA = '`SIU-SIUM`.mig_equivalencia'

CAMPOS_SALIDA = [
    'mig_id',
    'calificacion_id',
    'idfacultad',
    'tipo_documento',
    'tipo_sium',
    'nro_documento',
    'elemento',
    'instancia',
    'fecha_otorgada',
    'nota',
    'resultado',
    'ya_cargada',
    'equivalencia_guarani',
]

NOMBRES_INSTANCIA = {
    7: 'Examen Complementario por Equivalencia',
    10: 'Equivalencia Total',
    11: 'Equivalencia de Regularidad',
    12: 'Equivalencia Parcial',
    13: 'Aprobación por Resolución',
    14: 'Equivalencia de Regularidad - Correlativas',
}


def parse_args():
    parser = argparse.ArgumentParser(
        description='Verifica qué equivalencias de mig_equivalencia ya están cargadas en Guaraní. Sólo lectura.'
    )
    parser.add_argument(
        '--idfacultad',
        type=int,
        default=4,
        help='ID de facultad a verificar en mig_equivalencia (default: 4, fcsadm).',
    )
    parser.add_argument(
        '--csv',
        default=None,
        help=(
            'Ruta del CSV de salida. Exporta sólo las filas no cargadas (ya_cargada = N). '
            'Por defecto genera faltantes_equivalencias_<idfacultad>.csv en esta carpeta.'
        ),
    )
    return parser.parse_args()


def norm_doc(valor):
    if valor is None:
        return ''
    if isinstance(valor, bool):
        return str(int(valor))
    if isinstance(valor, int):
        return str(valor)
    if isinstance(valor, Decimal):
        if valor == valor.to_integral_value():
            return str(int(valor))
        return str(valor)
    if isinstance(valor, float) and valor.is_integer():
        return str(int(valor))
    return str(valor).strip()


def norm_fecha(valor):
    if valor is None:
        return None
    if hasattr(valor, 'date') and not isinstance(valor, type):
        try:
            return valor.date()
        except AttributeError:
            pass
    if hasattr(valor, 'year') and hasattr(valor, 'month') and hasattr(valor, 'day'):
        return valor
    texto = str(valor).strip()
    if not texto:
        return None
    try:
        from datetime import datetime
        return datetime.strptime(texto[:10], '%Y-%m-%d').date()
    except ValueError:
        return None


def norm_int(valor):
    if valor is None:
        return None
    try:
        return int(valor)
    except (TypeError, ValueError):
        return None


def norm_id(valor):
    if valor is None:
        return ''
    texto = str(valor).strip()
    if texto.endswith('.0') and texto[:-2].isdigit():
        return texto[:-2]
    return texto


def conectar_mysql():
    return pymysql.connect(**MYSQL_CONFIG)


def conectar_postgres():
    conexion = psycopg2.connect(**PG_CONFIG)
    conexion.autocommit = True
    return conexion


def cargar_documentos(cursor):
    cursor.execute('SELECT id_sium, id_siu FROM `SIU-SIUM`.documento')
    mapa = {}
    for fila in cursor.fetchall():
        id_sium = norm_int(fila['id_sium'])
        id_siu = norm_int(fila['id_siu'])
        if id_sium is not None and id_siu is not None:
            mapa.setdefault(id_siu, id_sium)
    return mapa


def cargar_mig_equivalencia(cursor, idfacultad):
    cursor.execute(
        f"""
        SELECT `_id`, `calificacion_id`, `tipo_documento`, `nro_documento`,
               `elemento`, `instancia`, `fecha_otorgada`, `nota`, `resultado`
        FROM {TABLA_MIG_EQUIVALENCIA}
        WHERE `_idfacultad` = %s
        """,
        (idfacultad,),
    )
    return cursor.fetchall()


def cargar_guarani(conexion):
    consulta = f"""
        SELECT f.tipo_documento, f.nro_documento,
               o.elemento, o.fecha, o.instancia,
               o.estado, o.rectificado, o.equivalencia, o.equivalencia_tramite
        FROM {PG_SCHEMA}.sga_equiv_otorgada o
        JOIN {PG_SCHEMA}.sga_equiv_tramite t
          ON t.equivalencia_tramite = o.equivalencia_tramite
        JOIN {PG_SCHEMA}.sga_alumnos s
          ON s.alumno = t.alumno
        JOIN {PG_SCHEMA}.mdp_personas d
          ON d.persona = s.persona
        JOIN {PG_SCHEMA}.mdp_personas_documentos f
          ON f.documento = d.documento_principal
        WHERE o.estado = 'A'
          AND o.rectificado = 'N'
          AND t.estado = 'C'
    """
    with conexion.cursor(cursor_factory=psycopg2.extras.RealDictCursor) as cursor:
        cursor.execute(consulta)
        filas = cursor.fetchall()

    claves = {}
    por_instancia = {}
    documentos_sin_tipo = 0
    datos_incompletos = 0

    for fila in filas:
        instancia = norm_int(fila['instancia'])
        por_instancia[instancia] = por_instancia.get(instancia, 0) + 1

        tipo_documento = norm_int(fila['tipo_documento'])
        documento = norm_doc(fila['nro_documento'])
        elemento = norm_int(fila['elemento'])
        fecha = norm_fecha(fila['fecha'])

        if tipo_documento is None:
            documentos_sin_tipo += 1
            continue
        if not documento or elemento is None or elemento < 0 or fecha is None:
            datos_incompletos += 1
            continue

        clave = (tipo_documento, documento, elemento, fecha, instancia)
        claves.setdefault(clave, fila['equivalencia'])

    return {
        'total': len(filas),
        'claves': claves,
        'por_instancia': por_instancia,
        'documentos_sin_tipo': documentos_sin_tipo,
        'datos_incompletos': datos_incompletos,
    }


def procesar(mig_equivalencia, documentos, guarani, idfacultad):
    detalle = []
    resumen = {
        'idfacultad': idfacultad,
        'total': 0,
        'cargadas': 0,
        'no_cargadas': 0,
        'no_verificables': 0,
        'por_instancia': {},
    }
    tipos_invalidos = set()

    for fila in mig_equivalencia:
        mig_id = fila['_id']
        tipo_documento = norm_int(fila['tipo_documento'])
        tipo_sium = documentos.get(tipo_documento) if tipo_documento is not None else None
        documento = norm_doc(fila['nro_documento'])
        elemento = norm_int(fila['elemento'])
        fecha = norm_fecha(fila['fecha_otorgada'])
        instancia = norm_int(fila['instancia'])

        if tipo_documento is None or tipo_documento < 0:
            ya_cargada = '?'
            tipos_invalidos.add(tipo_documento)
        elif not documento or elemento is None or elemento < 0 or fecha is None:
            ya_cargada = '?'
        else:
            clave = (tipo_documento, documento, elemento, fecha, instancia)
            ya_cargada = 'S' if clave in guarani['claves'] else 'N'

        resumen['total'] += 1
        if ya_cargada == 'S':
            resumen['cargadas'] += 1
        elif ya_cargada == 'N':
            resumen['no_cargadas'] += 1
        else:
            resumen['no_verificables'] += 1

        instancia_resumen = resumen['por_instancia'].setdefault(
            instancia, {'total': 0, 'cargadas': 0, 'no_cargadas': 0, 'no_verificables': 0}
        )
        instancia_resumen['total'] += 1
        if ya_cargada == 'S':
            instancia_resumen['cargadas'] += 1
        elif ya_cargada == 'N':
            instancia_resumen['no_cargadas'] += 1
        else:
            instancia_resumen['no_verificables'] += 1

        clave = (tipo_documento, documento, elemento, fecha, instancia)
        equivalencia_guarani = guarani['claves'].get(clave, '') if ya_cargada == 'S' else ''

        detalle.append({
            'mig_id': mig_id,
            'calificacion_id': fila['calificacion_id'],
            'idfacultad': idfacultad,
            'tipo_documento': fila['tipo_documento'],
            'tipo_sium': tipo_sium if tipo_sium is not None else '',
            'nro_documento': fila['nro_documento'],
            'elemento': fila['elemento'],
            'instancia': fila['instancia'],
            'fecha_otorgada': fecha.isoformat() if fecha else '',
            'nota': fila['nota'],
            'resultado': fila['resultado'],
            'ya_cargada': ya_cargada,
            'equivalencia_guarani': equivalencia_guarani,
        })

    resumen['tipos_invalidos'] = tipos_invalidos
    return detalle, resumen


def imprimir_estado(resumen):
    print('ESTADO DE CARGA DE EQUIVALENCIAS')
    if resumen['no_cargadas'] > 0:
        print(f"  SE DETECTAN {resumen['no_cargadas']} EQUIVALENCIAS NO CARGADAS EN GUARANÍ")
    else:
        print('  NO SE DETECTAN EQUIVALENCIAS PENDIENTES (según los datos comparables)')
    print(f"  Facultad: {resumen['idfacultad']}")
    print(f"  Total en mig_equivalencia: {resumen['total']}")
    print(f"  Ya cargadas en Guaraní (S): {resumen['cargadas']}")
    print(f"  No cargadas (N): {resumen['no_cargadas']}")
    print(f"  No verificables (?): {resumen['no_verificables']}")


def imprimir_detalle(detalle):
    print('\nDETALLE')
    print('\t'.join(CAMPOS_SALIDA))
    for fila in detalle:
        print('\t'.join('' if fila[campo] is None else str(fila[campo]) for campo in CAMPOS_SALIDA))


def imprimir_resumen(resumen, guarani):
    print('\nRESUMEN')
    print(f"Facultad: {resumen['idfacultad']}")
    print(f"mig_equivalencia total: {resumen['total']}")
    print(f"  Ya cargadas en Guaraní (S): {resumen['cargadas']}")
    print(f"  No cargadas (N): {resumen['no_cargadas']}")
    print(f"  No verificables (?): {resumen['no_verificables']}")

    print('\nPor instancia en mig_equivalencia:')
    for instancia, datos in sorted(
        resumen['por_instancia'].items(),
        key=lambda item: (item[0] is None, item[0] if item[0] is not None else 0),
    ):
        nombre = NOMBRES_INSTANCIA.get(instancia, 'Desconocida')
        print(
            f"  {instancia} {nombre}: total {datos['total']}, "
            f"S {datos['cargadas']}, N {datos['no_cargadas']}, ? {datos['no_verificables']}"
        )

    if resumen['tipos_invalidos']:
        print(
            '\nTipos de documento de mig_equivalencia inválidos o sin mapeo: '
            + ', '.join(str(valor) for valor in sorted(
                resumen['tipos_invalidos'], key=lambda valor: (valor is None, valor if valor is not None else 0)
            ))
        )

    print('\nGuaraní (sga_equiv_otorgada):')
    print(f"  Filas leídas: {guarani['total']}")
    for instancia, cantidad in sorted(
        guarani['por_instancia'].items(),
        key=lambda item: (item[0] is None, item[0] if item[0] is not None else 0),
    ):
        nombre = NOMBRES_INSTANCIA.get(instancia, 'Desconocida')
        print(f"  {instancia} {nombre}: {cantidad}")
    if guarani['documentos_sin_tipo']:
        print(f"  Filas sin tipo de documento: {guarani['documentos_sin_tipo']}")
    if guarani['datos_incompletos']:
        print(f"  Filas con datos incompletos: {guarani['datos_incompletos']}")


def exportar_csv(detalle, ruta):
    filas = [fila for fila in detalle if fila['ya_cargada'] == 'N']
    with open(ruta, 'w', newline='', encoding='utf-8-sig') as archivo:
        escritor = csv.DictWriter(archivo, fieldnames=CAMPOS_SALIDA, delimiter=';')
        escritor.writeheader()
        for fila in filas:
            escritor.writerow({campo: fila[campo] for campo in CAMPOS_SALIDA})
    return len(filas)


def main():
    argumentos = parse_args()

    ruta_csv = argumentos.csv or os.path.join(
        DIRECTORIO, f'faltantes_equivalencias_{argumentos.idfacultad}.csv'
    )

    conexion_mysql = None
    conexion_postgres = None

    try:
        conexion_mysql = conectar_mysql()
        conexion_postgres = conectar_postgres()

        with conexion_mysql.cursor() as cursor:
            documentos = cargar_documentos(cursor)
            mig_equivalencia = cargar_mig_equivalencia(cursor, argumentos.idfacultad)

        guarani = cargar_guarani(conexion_postgres)
        detalle, resumen = procesar(
            mig_equivalencia,
            documentos,
            guarani,
            argumentos.idfacultad,
        )

        imprimir_estado(resumen)
        imprimir_detalle(detalle)
        imprimir_resumen(resumen, guarani)

        cantidad = exportar_csv(detalle, ruta_csv)
        print(f'\nCSV generado: {ruta_csv} ({cantidad} filas)')

        return 0
    except Exception as error:
        print(f'Error durante la verificación: {error}')
        return 1
    finally:
        if conexion_mysql is not None:
            conexion_mysql.close()
        if conexion_postgres is not None:
            conexion_postgres.close()


if __name__ == '__main__':
    sys.exit(main())
