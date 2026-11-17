# -*- coding: utf-8 -*-
import pymysql

CONEXION_CONFIG = {
    'host': 'tales.um.edu.ar',
    'user': 'root',
    'password': 'qmzp1029',
    'database': 'fcsadm',
    'charset': 'utf8mb4',
    'cursorclass': pymysql.cursors.DictCursor,
}

CORTE = '2026-08-31'
FACULTAD_ID = 1
MESES = {
    1: 'Enero', 2: 'Febrero', 3: 'Marzo', 4: 'Abril', 5: 'Mayo', 6: 'Junio',
    7: 'Julio', 8: 'Agosto', 9: 'Septiembre', 10: 'Octubre', 11: 'Noviembre', 12: 'Diciembre',
}


def conectar():
    return pymysql.connect(**CONEXION_CONFIG)


def to_int(valor):
    try:
        return int(valor)
    except (TypeError, ValueError):
        return -100


def turno_desde_fecha(fecha):
    mes = fecha.month
    if mes in (4, 5):
        return 'Turno 1'
    if mes in (6, 7):
        return 'Turno 2'
    if mes in (8, 9):
        return 'Turno 3'
    if mes in (10, 11):
        return 'Turno 4'
    if mes in (12, 1):
        return 'Turno 5'
    if mes in (2, 3):
        return 'Turno 6'
    return ''


def llamado_desde_fecha(fecha):
    mes = fecha.month
    if mes in (4, 5):
        return 'Llamado 1'
    if mes in (6, 7):
        return 'Llamado 2'
    if mes in (8, 9):
        return 'Llamado 3'
    if mes in (10, 11):
        return 'Llamado 4'
    if mes in (12, 1):
        return 'Llamado 5'
    if mes in (2, 3):
        return 'Llamado 6'
    return ''


def cargar_clasificacion(cur):
    cur.execute("""
        SELECT c.nro_documento, c.grupo, c.corte_aplica, c.lectivo_solo,
               c.plan_nuevo, c.id_plan_nuevo, c.id_carrera_nueva, c.fecha_cambio,
               c.old_idplan, c.old_idcarrera, c.old_plan_siu, c.old_propuesta,
               a._idplan AS actual_idplan, a._idcarrera AS actual_idcarrera
        FROM `SIU-SIUM`.mig_fi_alumnos_clasificacion c
        LEFT JOIN `SIU-SIUM`.mig_alumnos_FI_nuevo a
            ON a.nro_documento = c.nro_documento
           AND a.tipo_documento = c.tipo_documento
        WHERE c.grupo IN ('ya_migrado_fi', 'nuevo')
    """)
    return {str(f['nro_documento']).strip(): f for f in cur.fetchall()}


def cargar_propuesta(cur):
    cur.execute("""
        SELECT id_plan, idcarrera, plan_siu, carrera_siu, vinculo
        FROM `SIU-SIUM`.propuesta
        WHERE idfacultad = %s
    """, (FACULTAD_ID,))
    propuesta = {(f['id_plan'], f['idcarrera']): f for f in cur.fetchall()}
    old_map = {}
    for fila in propuesta.values():
        plan_siu = to_int(fila['plan_siu'])
        if plan_siu < 300:
            vinculo = fila['vinculo']
            actual = old_map.get(vinculo)
            if actual is None or plan_siu > to_int(actual['plan_siu']):
                old_map[vinculo] = fila
    return propuesta, old_map


def cargar_actividades(cur):
    cur.execute("""
        SELECT _idplan, _idcarrera, _idmateria, codigo
        FROM `SIU-SIUM`.actividades
        WHERE _idfacultad = %s
    """, (FACULTAD_ID,))
    return {
        (f['_idplan'], f['_idcarrera'], str(f['_idmateria']).strip()): f['codigo']
        for f in cur.fetchall()
    }


def cargar_documentos(cur):
    cur.execute("SELECT id_sium, id_siu FROM `SIU-SIUM`.documento")
    return {f['id_sium']: f['id_siu'] for f in cur.fetchall()}


def cargar_lectivos(cur):
    cur.execute("SELECT IDLectivo, Lec_Reducido FROM fiadm.lectivo")
    return {f['IDLectivo']: f for f in cur.fetchall()}


def cargar_geograficas(cur):
    cur.execute("SELECT Geo_ID, Geo_Iniciales FROM fiadm.geografica")
    return {f['Geo_ID']: f['Geo_Iniciales'] for f in cur.fetchall()}


def cargar_facultad(cur):
    cur.execute("SELECT Fac_Acron FROM fiadm.facultad WHERE IDFacultad = %s LIMIT 1", (FACULTAD_ID,))
    fila = cur.fetchone()
    return fila['Fac_Acron'] if fila else 'FI'


def resolver_plan(mat, exam_plan, exam_carr, clas, propuesta, old_map, actividades):
    if clas.get('actual_idplan') is not None:
        plan = clas['actual_idplan']
        carrera = clas['actual_idcarrera']
    else:
        plan = clas['id_plan_nuevo']
        carrera = clas['id_carrera_nueva']
    estrategia = 'V' if clas['grupo'] == 'ya_migrado_fi' else 'N'

    prop = propuesta.get((plan, carrera))
    if not prop:
        return None

    codigo = actividades.get((plan, carrera, mat))
    if not codigo:
        return None

    revisar = 'S' if (estrategia == 'N' and mat == '5002') else 'N'
    return estrategia, plan, carrera, codigo, prop, revisar


def asignar_numeros_acta(cur):
    cur.execute("""
        SELECT anio_academico, fecha, _geo_id, actividad_codigo, _libro
        FROM `SIU-SIUM`.mig_actas_examen_FI_nuevo
        WHERE nro_acta = '0'
          AND _cal_equivalencia = 0
        GROUP BY anio_academico, fecha, _geo_id, actividad_codigo, _libro
        ORDER BY anio_academico, fecha, _geo_id, actividad_codigo, _libro
    """)
    grupos = cur.fetchall()
    contador = 637132
    asignados = 0
    for grupo in grupos:
        cur.execute("""
            UPDATE `SIU-SIUM`.mig_actas_examen_FI_nuevo
            SET nro_acta = %s
            WHERE nro_acta = '0'
              AND _cal_equivalencia = 0
              AND anio_academico <=> %s
              AND fecha <=> %s
              AND _geo_id <=> %s
              AND actividad_codigo <=> %s
              AND _libro <=> %s
        """, (
            str(contador), grupo['anio_academico'], grupo['fecha'],
            grupo['_geo_id'], grupo['actividad_codigo'], grupo['_libro'],
        ))
        asignados += cur.rowcount
        contador += 1
    cur.connection.commit()
    print('Actas de examen FI numeradas:', asignados, 'grupos:', len(grupos))


def main():
    conexion = conectar()
    try:
        with conexion.cursor() as cur:
            clasificacion = cargar_clasificacion(cur)
            propuesta, old_map = cargar_propuesta(cur)
            actividades = cargar_actividades(cur)
            documentos = cargar_documentos(cur)
            lectivos = cargar_lectivos(cur)
            geograficas = cargar_geograficas(cur)
            fac_acron = cargar_facultad(cur)

            cur.execute("DELETE FROM `SIU-SIUM`.mig_actas_examen_FI_nuevo")

            cur.execute("""
                SELECT c.IDDocumento, c.IDTipoDoc, c.IDPlan, c.inscripcion_carrera,
                       c.IDMateria, c.fecha, c.Cal_Lec_ID_Ex, c.Cal_Lla_ID_Ex,
                       c.Cal_Geo_ID, c.calif, c.libro, c.folio,
                       c.Cal_Equivalencia, c.id
                FROM `SIU-SIUM`.SIUM_fiadm_calificacion c
                WHERE EXISTS (
                    SELECT 1
                    FROM `SIU-SIUM`.mig_fi_alumnos_clasificacion p
                    WHERE p.nro_documento = c.IDDocumento
                      AND p.grupo IN ('ya_migrado_fi', 'nuevo')
                )
                  AND c.Cal_Equivalencia = 0
                  AND c.Cal_Pase = 0
                  AND c.calif NOT IN ('AP', 'COL', 'NA')
                  AND (c.Cal_Lec_ID_Ex = 37 OR c.fecha <= %s)
                ORDER BY c.IDDocumento, c.fecha
            """, (CORTE,))

            filas = []
            for examen in cur.fetchall():
                doc = str(examen['IDDocumento']).strip()
                clas = clasificacion.get(doc)
                if not clas:
                    continue

                if clas['corte_aplica'] == 'N':
                    if examen['Cal_Lec_ID_Ex'] != 37:
                        continue
                else:
                    if str(examen['fecha']) > CORTE:
                        continue
                    if examen['fecha'] >= clas['fecha_cambio']:
                        continue
                    if not (str(examen['fecha']) >= '2026-01-01' or examen['Cal_Lec_ID_Ex'] == 37):
                        continue

                mat = str(examen['IDMateria']).strip()
                resuelto = resolver_plan(
                    mat,
                    examen['IDPlan'],
                    examen['inscripcion_carrera'],
                    clas,
                    propuesta,
                    old_map,
                    actividades,
                )
                if not resuelto:
                    continue

                estrategia, plan_acta, carrera_acta, codigo, prop, revisar = resuelto
                lectivo = lectivos.get(examen['Cal_Lec_ID_Ex'], {})
                lec_reducido = lectivo.get('Lec_Reducido')
                geo_ini = geograficas.get(examen['Cal_Geo_ID'])
                nro_libro = None
                if examen['libro'] is not None:
                    nro_libro = '%s_%s' % (examen['libro'], fac_acron)
                turno_nombre = None
                llamado_nombre = None
                if lec_reducido is not None:
                    turno_nombre = '%s_Lec_%s_%s' % (
                        fac_acron, lec_reducido, turno_desde_fecha(examen['fecha'])
                    )
                    llamado_nombre = '%s_Lec_%s_%s' % (
                        fac_acron, lec_reducido, llamado_desde_fecha(examen['fecha'])
                    )
                mesa_nombre = None
                if geo_ini and codigo:
                    mesa_nombre = '%s_%s_%s_%s_%02d' % (
                        geo_ini,
                        codigo,
                        examen['fecha'].year,
                        MESES.get(examen['fecha'].month, ''),
                        examen['fecha'].day,
                    )

                filas.append((
                    '0',
                    nro_libro,
                    1,
                    25,
                    lec_reducido,
                    turno_nombre,
                    mesa_nombre,
                    llamado_nombre,
                    codigo,
                    examen['fecha'],
                    None,
                    -1,
                    'C',
                    FACULTAD_ID,
                    examen['id'],
                    examen['libro'],
                    examen['folio'],
                    plan_acta,
                    examen['IDMateria'],
                    examen['Cal_Lec_ID_Ex'],
                    examen['Cal_Lla_ID_Ex'],
                    examen['IDDocumento'],
                    examen['IDTipoDoc'],
                    25,
                    documentos.get(examen['IDTipoDoc'], -100),
                    to_int(prop['carrera_siu']),
                    to_int(prop['plan_siu']),
                    examen['folio'],
                    examen['calif'],
                    'R',
                    3,
                    examen['Cal_Geo_ID'],
                    examen['Cal_Equivalencia'],
                    plan_acta,
                    carrera_acta,
                    examen['Cal_Lec_ID_Ex'],
                    estrategia,
                    revisar,
                    examen['IDPlan'],
                    clas['fecha_cambio'],
                    plan_acta,
                    clas['old_idplan'] if clas['grupo'] == 'ya_migrado_fi' else None,
                ))

            if filas:
                cur.executemany("""
                    INSERT IGNORE INTO `SIU-SIUM`.mig_actas_examen_FI_nuevo (
                        nro_acta, nro_libro, nro_tomo, renglones_folio, anio_academico,
                        turno_examen_nombre, mesa_examen_nombre, llamado_nombre, actividad_codigo,
                        fecha, observaciones, escala_nota, estado, _idfacultad, _calificacion_id,
                        _libro, _folio, _idplan, _idmateria, _idlectivo, _idllamado,
                        _iddocumento, _idtipodoc, _reglon, _idtipodocumento_siu, _propuesta,
                        _plan_version, _folio_fisico, _nota, _resultado, _tipo_inscripcion,
                        _geo_id, _cal_equivalencia, inscripcion_plan, inscripcion_carrera,
                        inscripcion_idlectivo, _plan_strategy, _revisar, _plan_original,
                        _fecha_cambio_plan, _plan_acta, _plan_anterior
                    ) VALUES (
                        %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s,
                        %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s,
                        %s, %s, %s, %s, %s, %s, %s, %s, %s, %s
                    )
                """, filas)

            conexion.commit()
            asignar_numeros_acta(cur)
            cur.execute("SELECT COUNT(*) AS total FROM `SIU-SIUM`.mig_actas_examen_FI_nuevo")
            print('Actas de examen FI procesadas:', len(filas))
            print('Actas de examen FI en tabla:', cur.fetchone()['total'])
    finally:
        conexion.close()


if __name__ == '__main__':
    main()
