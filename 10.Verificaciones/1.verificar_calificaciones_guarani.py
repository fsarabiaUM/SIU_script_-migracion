# -*- coding: utf-8 -*-
import argparse
import csv
import re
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

TABLA_CALIFICACIONES = ''

COMPARAR_MIG_EQUIVALENCIA = True
TABLA_MIG_EQUIVALENCIA = '`SIU-SIUM`.mig_equivalencia'

INSTANCIAS_EQUIVALENCIA = {7, 10, 11, 12, 13, 14}
INSTANCIAS_NO_EQUIVALENCIA = {1, 2, 3, 4, 5, 6, 8, 9}
CAL_PASE_ES_EQUIVALENCIA = True
INCLUIR_PROMOCIONES = True

MOTIVOS_COMPROBABLES = {'no está en Guaraní', 'fecha distinta', 'categoría distinta'}
MOTIVOS_NO_COMPROBABLES = {
    'sin actividad SGA',
    'sin inscripcion',
    'sin materia',
    'sin tipo de documento',
    'fecha inválida',
}

NOMBRES_INSTANCIA = {
    1: 'Regularidad',
    2: 'Promoción',
    3: 'Regular',
    4: 'Libre',
    5: 'Reválida de Cursada',
    6: 'Reválida de Examen',
    7: 'Examen Complementario por Equivalencia',
    8: 'Tesis',
    9: 'Evaluaciones de la Comision',
    10: 'Equivalencia Total',
    11: 'Equivalencia de Regularidad',
    12: 'Equivalencia Parcial',
    13: 'Aprobación por Resolución',
    14: 'Equivalencia de Regularidad - Correlativas',
}

CAMPOS_DETALLE = [
    'facultad',
    'calificacion__id',
    'id',
    'IDDocumento',
    'IDTipoDoc',
    'id_sium',
    'IDPlan',
    'IDMateria',
    'codigo',
    'fecha',
    'calif',
    'categoria',
    'motivo',
    'en_mig_equivalencia',
    'instancias_en_guarani',
    'fechas_en_guarani',
]

COLUMNAS_REQUERIDAS = [
    'id',
    'IDDocumento',
    'IDTipoDoc',
    'IDFacultad',
    'IDPlan',
    'IDMateria',
    'fecha',
    'calif',
    'Cal_Equivalencia',
    'Cal_Pase',
]


def parse_args():
    parser = argparse.ArgumentParser(
        description='Verifica qué calificaciones legacy no están en Guaraní. Sólo lectura.'
    )
    parser.add_argument(
        '--tabla',
        default=None,
        help='Tabla de calificaciones a verificar. El esquema es opcional; si se omite, se usa SIU-SIUM.'
    )
    parser.add_argument(
        '--anio',
        type=int,
        default=2000,
        help='Año desde el cual comparar. Usar 0 para comparar todo el histórico.'
    )
    parser.add_argument(
        '--csv',
        nargs='?',
        const='calificaciones_no_en_guarani.csv',
        default=None,
        help='Exporta el detalle a CSV. Si no se indica ruta, usa calificaciones_no_en_guarani.csv'
    )
    return parser.parse_args()


def normalizar_tabla(tabla):
    limpia = tabla.strip()
    if '.' in limpia:
        esquema, nombre = limpia.split('.', 1)
    else:
        esquema, nombre = 'SIU-SIUM', limpia

    esquema = re.sub(r'[`\s]', '', esquema)
    nombre = re.sub(r'[`\s]', '', nombre)

    if not re.fullmatch(r'[A-Za-z0-9_\-]+', esquema) or not re.fullmatch(r'[A-Za-z0-9_\-]+', nombre):
        raise ValueError(
            'Nombre de tabla inválido. Usar tabla o esquema.tabla, '
            'por ejemplo: SIUM_fcmadm_calificacion o SIU-SIUM.SIUM_fcmadm_calificacion.'
        )

    return f'`{esquema}`.`{nombre}`'


def norm_texto(valor):
    if valor is None:
        return ''
    return str(valor).strip().upper()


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
    validos = set()
    for fila in cursor.fetchall():
        id_sium = norm_int(fila['id_sium'])
        id_siu = norm_int(fila['id_siu'])
        if id_sium is not None:
            validos.add(id_sium)
        if id_siu is not None and id_sium is not None:
            mapa.setdefault(id_siu, id_sium)
    return mapa, validos


def cargar_actividades(cursor):
    cursor.execute("""
        SELECT _idfacultad, _idplan, _idcarrera, _idmateria, codigo
        FROM `SIU-SIUM`.actividades
    """)
    exacto = {}
    por_plan_materia = {}
    for fila in cursor.fetchall():
        facultad = norm_int(fila['_idfacultad'])
        plan = norm_int(fila['_idplan'])
        carrera = norm_int(fila['_idcarrera'])
        materia = norm_texto(fila['_idmateria'])
        codigo = norm_texto(fila['codigo'])
        if facultad is None or plan is None or carrera is None or not materia or not codigo:
            continue
        exacto.setdefault((facultad, plan, carrera, materia), set()).add(codigo)
        por_plan_materia.setdefault((facultad, plan, materia), set()).add(codigo)
    return exacto, por_plan_materia


def cargar_mig_equivalencia(cursor):
    if not COMPARAR_MIG_EQUIVALENCIA:
        return None
    try:
        cursor.execute(
            f'SELECT _idfacultad, calificacion_id '
            f'FROM {TABLA_MIG_EQUIVALENCIA} '
            'WHERE calificacion_id IS NOT NULL'
        )
        return {
            (norm_int(fila['_idfacultad']), norm_id(fila['calificacion_id']))
            for fila in cursor.fetchall()
        }
    except pymysql.Error as error:
        print(f'Advertencia: no se pudo leer mig_equivalencia: {error}')
        return None


def cargar_guarani(conexion, documentos):
    consulta = f"""
        SELECT j.codigo, j.nombre, a.fecha, h.elemento,
               f.tipo_documento, f.nro_documento, a.instancia
        FROM {PG_SCHEMA}.sga_actas_detalle a
        JOIN {PG_SCHEMA}.sga_alumnos s
          ON a.alumno = s.alumno
        JOIN {PG_SCHEMA}.mdp_personas d
          ON s.persona = d.persona
        JOIN {PG_SCHEMA}.mdp_personas_documentos f
          ON d.documento_principal = f.documento
        JOIN {PG_SCHEMA}.sga_actas g
          ON a.id_acta = g.id_acta
        JOIN {PG_SCHEMA}.sga_comisiones h
          ON g.comision = h.comision
        JOIN {PG_SCHEMA}.sga_elementos j
          ON h.elemento = j.elemento
    """
    with conexion.cursor(cursor_factory=psycopg2.extras.RealDictCursor) as cursor:
        cursor.execute(consulta)
        filas = cursor.fetchall()

    equivalencias = set()
    no_equivalencias = set()
    por_clave = {}
    por_documento_codigo = {}
    por_instancia = {}
    documentos_sin_mapeo = set()
    sin_tipo_documento = 0
    instancias_desconocidas = 0

    for fila in filas:
        instancia = norm_int(fila['instancia'])
        por_instancia[instancia] = por_instancia.get(instancia, 0) + 1

        tipo_documento = norm_int(fila['tipo_documento'])
        if tipo_documento is None:
            sin_tipo_documento += 1
            continue

        id_sium = documentos.get(tipo_documento)
        if id_sium is None:
            documentos_sin_mapeo.add(tipo_documento)
            continue

        codigo = norm_texto(fila['codigo'])
        fecha = norm_fecha(fila['fecha'])
        documento = norm_doc(fila['nro_documento'])
        if not codigo or fecha is None or not documento:
            continue

        clave = (id_sium, documento, codigo, fecha)
        info = {
            'instancia': instancia,
            'fecha': fecha,
            'elemento': fila['elemento'],
            'nombre': fila['nombre'],
        }
        por_clave.setdefault(clave, []).append(info)
        por_documento_codigo.setdefault((id_sium, documento, codigo), []).append(info)

        if instancia in INSTANCIAS_EQUIVALENCIA:
            equivalencias.add(clave)
        elif instancia in INSTANCIAS_NO_EQUIVALENCIA:
            no_equivalencias.add(clave)
        else:
            instancias_desconocidas += 1

    return {
        'total': len(filas),
        'equivalencias': equivalencias,
        'no_equivalencias': no_equivalencias,
        'por_clave': por_clave,
        'por_documento_codigo': por_documento_codigo,
        'por_instancia': por_instancia,
        'documentos_sin_mapeo': documentos_sin_mapeo,
        'sin_tipo_documento': sin_tipo_documento,
        'instancias_desconocidas': instancias_desconocidas,
    }


def obtener_columnas(cursor, tabla_sql):
    cursor.execute(f'SHOW COLUMNS FROM {tabla_sql}')
    return {str(fila['Field']).lower() for fila in cursor.fetchall()}


def cargar_legacy(cursor, tabla_sql, anio):
    columnas = obtener_columnas(cursor, tabla_sql)
    faltantes = [nombre for nombre in COLUMNAS_REQUERIDAS if nombre.lower() not in columnas]
    if faltantes:
        raise ValueError(
            f'La tabla {tabla_sql} no tiene las columnas requeridas: {", ".join(faltantes)}'
        )

    id_calificacion = '`_id`' if '_id' in columnas else '`id` AS `_id`'
    plan_inscripcion = '`inscripcion_plan`' if 'inscripcion_plan' in columnas else 'NULL AS `inscripcion_plan`'
    carrera_inscripcion = '`inscripcion_carrera`' if 'inscripcion_carrera' in columnas else 'NULL AS `inscripcion_carrera`'

    consulta = f"""
        SELECT {id_calificacion}, `id`, `IDDocumento`, `IDTipoDoc`, `IDFacultad`,
               `IDPlan`, `IDMateria`, `fecha`, `calif`,
               `Cal_Equivalencia`, `Cal_Pase`,
               {plan_inscripcion}, {carrera_inscripcion}
        FROM {tabla_sql}
    """
    parametros = []
    if anio and anio > 0:
        consulta += ' WHERE `fecha` >= %s'
        parametros.append(f'{anio}-01-01')
    cursor.execute(consulta, parametros)
    return cursor.fetchall()


def resolver_codigo(facultad, plan_inscripcion, carrera_inscripcion, plan, materia, exacto, por_plan_materia):
    intentos = []
    if plan_inscripcion is not None and carrera_inscripcion is not None:
        intentos.append((facultad, plan_inscripcion, carrera_inscripcion, materia))
    if plan is not None and carrera_inscripcion is not None:
        intentos.append((facultad, plan, carrera_inscripcion, materia))

    for clave in intentos:
        codigos = exacto.get(clave)
        if codigos and len(codigos) == 1:
            return next(iter(codigos))

    planes = []
    if plan_inscripcion is not None:
        planes.append(plan_inscripcion)
    if plan is not None and plan != plan_inscripcion:
        planes.append(plan)

    for plan_busqueda in planes:
        codigos = por_plan_materia.get((facultad, plan_busqueda, materia))
        if codigos and len(codigos) == 1:
            return next(iter(codigos))

    return None


def buscar_instancias(guarani, clave, motivo):
    if motivo in ('encontrada', 'categoría distinta'):
        return guarani['por_clave'].get(clave, [])
    return []


def procesar(legacy, documentos_validos, exacto, por_plan_materia, guarani, tabla, anio, mig_equivalencia=None):
    detalle = []
    motivos = {}
    resumen = {
        'tabla': tabla,
        'anio': anio,
        'legacy_total': 0,
        'equivalencia_total': 0,
        'equivalencia_encontradas': 0,
        'equivalencia_no_encontradas': 0,
        'no_equivalencia_total': 0,
        'no_equivalencia_encontradas': 0,
        'no_equivalencia_no_encontradas': 0,
        'mig_comparado': mig_equivalencia is not None,
        'comprobables_total': 0,
        'comprobables_en_mig': 0,
        'comprobables_no_en_mig': 0,
        'no_comprobables_total': 0,
        'no_comprobables_en_mig': 0,
        'no_comprobables_no_en_mig': 0,
    }

    for fila in legacy:
        facultad = norm_int(fila['IDFacultad'])
        tipo_documento = norm_int(fila['IDTipoDoc'])
        plan = norm_int(fila['IDPlan'])
        plan_inscripcion = norm_int(fila['inscripcion_plan'])
        carrera_inscripcion = norm_int(fila['inscripcion_carrera'])
        materia = norm_texto(fila['IDMateria'])
        fecha = norm_fecha(fila['fecha'])
        documento = norm_doc(fila['IDDocumento'])
        calificacion = '' if fila['calif'] is None else str(fila['calif']).strip()
        cal_equivalencia = norm_int(fila['Cal_Equivalencia']) or 0
        cal_pase = norm_int(fila['Cal_Pase']) or 0

        if not INCLUIR_PROMOCIONES and calificacion.upper() in ('AP', 'COL', 'NA'):
            continue

        es_equivalencia = (
            cal_equivalencia == 1
            or (CAL_PASE_ES_EQUIVALENCIA and cal_pase == 1)
        )
        categoria = 'equivalencia' if es_equivalencia else 'no_equivalencia'
        resumen['legacy_total'] += 1
        if es_equivalencia:
            resumen['equivalencia_total'] += 1
        else:
            resumen['no_equivalencia_total'] += 1

        codigo = None
        motivo = None
        clave = None
        coincidencias = []

        if tipo_documento is None or tipo_documento not in documentos_validos:
            motivo = 'sin tipo de documento'
        elif fecha is None:
            motivo = 'fecha inválida'
        else:
            codigo = resolver_codigo(
                facultad,
                plan_inscripcion,
                carrera_inscripcion,
                plan,
                materia,
                exacto,
                por_plan_materia,
            )
            if codigo is None:
                if not materia:
                    motivo = 'sin materia'
                elif plan_inscripcion is None or carrera_inscripcion is None:
                    motivo = 'sin inscripcion'
                else:
                    motivo = 'sin actividad SGA'
            else:
                clave = (tipo_documento, documento, codigo, fecha)
                if es_equivalencia:
                    if clave in guarani['equivalencias']:
                        motivo = 'encontrada'
                    elif clave in guarani['no_equivalencias']:
                        motivo = 'categoría distinta'
                else:
                    if clave in guarani['no_equivalencias']:
                        motivo = 'encontrada'
                    elif clave in guarani['equivalencias']:
                        motivo = 'categoría distinta'

                if motivo is None:
                    otras = guarani['por_documento_codigo'].get((tipo_documento, documento, codigo), [])
                    if otras:
                        motivo = 'fecha distinta'
                        coincidencias = otras
                    else:
                        motivo = 'no está en Guaraní'
                else:
                    coincidencias = buscar_instancias(guarani, clave, motivo)

        if motivo == 'encontrada':
            if es_equivalencia:
                resumen['equivalencia_encontradas'] += 1
            else:
                resumen['no_equivalencia_encontradas'] += 1
        else:
            if es_equivalencia:
                resumen['equivalencia_no_encontradas'] += 1
            else:
                resumen['no_equivalencia_no_encontradas'] += 1

        en_mig = ''
        if es_equivalencia:
            if mig_equivalencia is not None:
                en_mig = 'S' if (facultad, norm_id(fila['id'])) in mig_equivalencia else 'N'
            if motivo in MOTIVOS_COMPROBABLES:
                resumen['comprobables_total'] += 1
                if en_mig == 'S':
                    resumen['comprobables_en_mig'] += 1
                elif en_mig == 'N':
                    resumen['comprobables_no_en_mig'] += 1
            elif motivo in MOTIVOS_NO_COMPROBABLES:
                resumen['no_comprobables_total'] += 1
                if en_mig == 'S':
                    resumen['no_comprobables_en_mig'] += 1
                elif en_mig == 'N':
                    resumen['no_comprobables_no_en_mig'] += 1

        motivos[motivo] = motivos.get(motivo, 0) + 1

        instancias = sorted({str(item['instancia']) for item in coincidencias if item['instancia'] is not None})
        fechas = sorted({item['fecha'].isoformat() for item in coincidencias if item['fecha'] is not None})

        detalle.append({
            'facultad': facultad,
            'calificacion__id': fila['_id'],
            'id': fila['id'],
            'IDDocumento': fila['IDDocumento'],
            'IDTipoDoc': fila['IDTipoDoc'],
            'id_sium': tipo_documento,
            'IDPlan': fila['IDPlan'],
            'IDMateria': fila['IDMateria'],
            'codigo': codigo or '',
            'fecha': fecha.isoformat() if fecha else '',
            'calif': calificacion,
            'categoria': categoria,
            'motivo': motivo,
            'en_mig_equivalencia': en_mig,
            'instancias_en_guarani': ','.join(instancias),
            'fechas_en_guarani': ','.join(fechas),
        })

    resumen['motivos'] = motivos
    return detalle, resumen


def calcular_estado(resumen):
    motivos = resumen['motivos']
    encontradas = motivos.get('encontrada', 0)
    faltantes = resumen['legacy_total'] - encontradas
    comprobables = resumen.get('comprobables_total', 0)
    comprobables_en_mig = resumen.get('comprobables_en_mig', 0)
    comprobables_no_en_mig = resumen.get('comprobables_no_en_mig', 0)
    no_comprobables = resumen.get('no_comprobables_total', 0)
    comparado = resumen.get('mig_comparado', False)

    if comparado and comprobables_no_en_mig > 0:
        estado = 'SE DETECTA FALTA DE MIGRACIÓN'
    elif comparado and comprobables > 0 and comprobables_no_en_mig == 0:
        estado = 'FALTANTES EN GUARANÍ CUBIERTOS POR mig_equivalencia'
    elif comprobables > 0:
        estado = 'SE DETECTA FALTA DE MIGRACIÓN'
    elif faltantes > 0:
        estado = 'NO SE PUEDE CONFIRMAR (faltan datos para verificar)'
    else:
        estado = 'NO SE DETECTA FALTA DE MIGRACIÓN'

    return {
        'estado': estado,
        'total': resumen['legacy_total'],
        'encontradas': encontradas,
        'faltantes': faltantes,
        'verificables': comprobables,
        'no_verificables': no_comprobables,
        'en_mig_equivalencia': comprobables_en_mig,
        'no_en_mig_equivalencia': comprobables_no_en_mig,
        'comparado': comparado,
    }


def imprimir_estado(estado):
    print('ESTADO DE MIGRACIÓN')
    print(f"  {estado['estado']}")
    print(f"  Calificaciones legacy: {estado['total']}")
    print(f"  Encontradas en Guaraní: {estado['encontradas']}")
    print(f"  Faltantes: {estado['faltantes']}")
    print(f"    Comprobables: {estado['verificables']}")
    if estado['comparado']:
        print(f"      En mig_equivalencia: {estado['en_mig_equivalencia']}")
        print(f"      NO en mig_equivalencia: {estado['no_en_mig_equivalencia']}")
    print(f"    No comprobables: {estado['no_verificables']}")


def imprimir_detalle(detalle):
    print('DETALLE')
    print('\t'.join(CAMPOS_DETALLE))
    for fila in detalle:
        print('\t'.join('' if fila[campo] is None else str(fila[campo]) for campo in CAMPOS_DETALLE))


def imprimir_faltantes_mig(detalle):
    filas = [
        fila
        for fila in detalle
        if fila.get('en_mig_equivalencia') == 'N' and fila.get('motivo') in MOTIVOS_COMPROBABLES
    ]
    print(f'\nCOMPROBABLES NO EN MIG_EQUIVALENCIA: {len(filas)}')
    if not filas:
        return
    columnas = [
        'id',
        'IDDocumento',
        'IDTipoDoc',
        'IDPlan',
        'IDMateria',
        'codigo',
        'fecha',
        'motivo',
    ]
    print('\t'.join(columnas))
    for fila in filas:
        print('\t'.join('' if fila.get(columna) is None else str(fila.get(columna, '')) for columna in columnas))


def imprimir_resumen(resumen, guarani):
    print('\nRESUMEN')
    print(f"Tabla: {resumen['tabla']}")
    print(f"Desde: {resumen['anio'] if resumen['anio'] and resumen['anio'] > 0 else 'todo el histórico'}")
    print(f"Legacy total: {resumen['legacy_total']}")
    print(
        'Equivalencias: '
        f"total {resumen['equivalencia_total']}, "
        f"encontradas {resumen['equivalencia_encontradas']}, "
        f"no encontradas {resumen['equivalencia_no_encontradas']}"
    )
    print(
        'No equivalencias: '
        f"total {resumen['no_equivalencia_total']}, "
        f"encontradas {resumen['no_equivalencia_encontradas']}, "
        f"no encontradas {resumen['no_equivalencia_no_encontradas']}"
    )

    if resumen.get('mig_comparado'):
        print('\nmig_equivalencia (sólo equivalencias):')
        print(f"  Comprobables en Guaraní: {resumen['comprobables_total']}")
        print(f"    En mig_equivalencia: {resumen['comprobables_en_mig']}")
        print(f"    NO en mig_equivalencia: {resumen['comprobables_no_en_mig']}")
        print(f"  No comprobables en Guaraní: {resumen['no_comprobables_total']}")
        print(f"    En mig_equivalencia: {resumen['no_comprobables_en_mig']}")
        print(f"    NO en mig_equivalencia: {resumen['no_comprobables_no_en_mig']}")

    print('\nMotivos:')
    for motivo, cantidad in sorted(resumen['motivos'].items(), key=lambda item: item[0]):
        print(f'  {motivo}: {cantidad}')

    print('\nGuaraní por instancia:')
    for instancia, cantidad in sorted(
        guarani['por_instancia'].items(),
        key=lambda item: (item[0] is None, item[0] if item[0] is not None else 0),
    ):
        nombre = NOMBRES_INSTANCIA.get(instancia, 'Desconocida')
        print(f'  {instancia} {nombre}: {cantidad}')

    if guarani['documentos_sin_mapeo']:
        print(
            '\nDocumentos de Guaraní sin mapeo en documento: '
            + ', '.join(str(valor) for valor in sorted(guarani['documentos_sin_mapeo']))
        )
    if guarani['sin_tipo_documento']:
        print(f"Filas de Guaraní sin tipo de documento: {guarani['sin_tipo_documento']}")
    if guarani['instancias_desconocidas']:
        print(f"Filas de Guaraní con instancia desconocida: {guarani['instancias_desconocidas']}")


def exportar_csv(detalle, ruta):
    with open(ruta, 'w', newline='', encoding='utf-8-sig') as archivo:
        escritor = csv.DictWriter(archivo, fieldnames=CAMPOS_DETALLE, delimiter=';')
        escritor.writeheader()
        for fila in detalle:
            escritor.writerow({campo: fila[campo] for campo in CAMPOS_DETALLE})


def main():
    argumentos = parse_args()
    tabla_entrada = argumentos.tabla or TABLA_CALIFICACIONES
    if not tabla_entrada:
        print('Error: indique TABLA_CALIFICACIONES o use --tabla.')
        return 1
    try:
        tabla_sql = normalizar_tabla(tabla_entrada)
    except ValueError as error:
        print(f'Error: {error}')
        return 1

    conexion_mysql = None
    conexion_postgres = None

    try:
        conexion_mysql = conectar_mysql()
        conexion_postgres = conectar_postgres()

        with conexion_mysql.cursor() as cursor:
            documentos, documentos_validos = cargar_documentos(cursor)
            exacto, por_plan_materia = cargar_actividades(cursor)
            mig_equivalencia = cargar_mig_equivalencia(cursor)
            legacy = cargar_legacy(cursor, tabla_sql, argumentos.anio)

        guarani = cargar_guarani(conexion_postgres, documentos)
        detalle, resumen = procesar(
            legacy,
            documentos_validos,
            exacto,
            por_plan_materia,
            guarani,
            tabla_sql,
            argumentos.anio,
            mig_equivalencia,
        )

        imprimir_estado(calcular_estado(resumen))
        imprimir_detalle(detalle)
        if mig_equivalencia is not None:
            imprimir_faltantes_mig(detalle)
        imprimir_resumen(resumen, guarani)

        if argumentos.csv:
            exportar_csv(detalle, argumentos.csv)
            print(f'\nCSV generado: {argumentos.csv}')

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
