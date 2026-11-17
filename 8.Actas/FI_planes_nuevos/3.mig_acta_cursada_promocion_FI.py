# -*- coding: utf-8 -*-
import datetime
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


def conectar():
    return pymysql.connect(**CONEXION_CONFIG)


def to_int(valor):
    try:
        return int(valor)
    except (TypeError, ValueError):
        return -100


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
    cur.execute("SELECT IDLectivo, Lec_Reducido, fecini, fecfin FROM fiadm.lectivo")
    return {f['IDLectivo']: f for f in cur.fetchall()}


def cargar_geograficas(cur):
    cur.execute("SELECT Geo_ID, Geo_Iniciales FROM fiadm.geografica")
    return {f['Geo_ID']: f['Geo_Iniciales'] for f in cur.fetchall()}


def cargar_facultad(cur):
    cur.execute("SELECT Fac_Acron FROM fiadm.facultad WHERE IDFacultad = %s LIMIT 1", (FACULTAD_ID,))
    fila = cur.fetchone()
    return fila['Fac_Acron'] if fila else 'FI'


def cargar_geo_inscripcion(cur):
    cur.execute("""
        SELECT IDDocumento, IDTipoDoc, IDLectivo, Ins_Geo_ID
        FROM `SIU-SIUM`.SIUM_fiadm_inscripcion
    """)
    datos = {}
    for fila in cur.fetchall():
        clave = (str(fila['IDDocumento']).strip(), fila['IDTipoDoc'], fila['IDLectivo'])
        datos[clave] = fila['Ins_Geo_ID']
    return datos


def resolver_plan(mat, reg_plan, reg_carr, clas, propuesta, old_map, actividades):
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


def fecha_regularidad(fecha, lectivo):
    if not lectivo:
        return fecha
    fecini = lectivo.get('fecini')
    fecfin = lectivo.get('fecfin')
    if fecini and fecfin and not (fecini <= fecha <= fecfin):
        return fecfin - datetime.timedelta(days=1)
    return fecha


def asignar_numeros_acta(cur):
    cur.execute("""
        SELECT anio_academico, fecha, _geo_id, actividad_codigo
        FROM `SIU-SIUM`.mig_acta_cursada_promocion_FI_nuevo
        WHERE nro_acta = '0'
        GROUP BY anio_academico, fecha, _geo_id, actividad_codigo
        ORDER BY anio_academico, fecha, _geo_id, actividad_codigo
    """)
    grupos = cur.fetchall()
    contador = 617717
    asignados = 0
    for grupo in grupos:
        cur.execute("""
            UPDATE `SIU-SIUM`.mig_acta_cursada_promocion_FI_nuevo
            SET nro_acta = %s
            WHERE nro_acta = '0'
              AND anio_academico <=> %s
              AND fecha <=> %s
              AND _geo_id <=> %s
              AND actividad_codigo <=> %s
        """, (
            str(contador), grupo['anio_academico'], grupo['fecha'],
            grupo['_geo_id'], grupo['actividad_codigo'],
        ))
        asignados += cur.rowcount
        contador += 1
    cur.connection.commit()
    print('Actas de cursada FI numeradas:', asignados, 'grupos:', len(grupos))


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
            geo_inscripcion = cargar_geo_inscripcion(cur)

            cur.execute("DELETE FROM `SIU-SIUM`.mig_acta_cursada_promocion_FI_nuevo")

            cur.execute("""
                SELECT r.IDDocumento, r.IDTipoDoc, r.IDLectivo, r.IDPlan, r.IDMateria,
                       r.fecha, r.Reg_Vencimiento, r._idcarrera_inscripcion
                FROM `SIU-SIUM`.SIUM_fiadm_regularidad r
                WHERE EXISTS (
                    SELECT 1
                    FROM `SIU-SIUM`.mig_fi_alumnos_clasificacion p
                    WHERE p.nro_documento = r.IDDocumento
                      AND p.grupo IN ('ya_migrado_fi', 'nuevo')
                )
                  AND (r.IDLectivo = 37 OR r.fecha <= %s)
                ORDER BY r.IDDocumento, r.fecha
            """, (CORTE,))

            filas = []
            for reg in cur.fetchall():
                doc = str(reg['IDDocumento']).strip()
                clas = clasificacion.get(doc)
                if not clas:
                    continue

                reg_fecha = reg['fecha'].date() if isinstance(reg['fecha'], datetime.datetime) else reg['fecha']
                if clas['corte_aplica'] == 'N':
                    if reg['IDLectivo'] != 37:
                        continue
                else:
                    if str(reg_fecha) > CORTE:
                        continue
                    if str(reg_fecha) < '2026-03-13':
                        continue
                    if reg_fecha >= clas['fecha_cambio']:
                        continue

                mat = str(reg['IDMateria']).strip()
                carrera_reg = reg['_idcarrera_inscripcion']
                if carrera_reg is None:
                    carrera_reg = clas['id_carrera_nueva']

                resuelto = resolver_plan(
                    mat,
                    reg['IDPlan'],
                    carrera_reg,
                    clas,
                    propuesta,
                    old_map,
                    actividades,
                )
                if not resuelto:
                    continue

                estrategia, plan_acta, carrera_acta, codigo, prop, revisar = resuelto
                lectivo = lectivos.get(reg['IDLectivo'], {})
                lec_reducido = lectivo.get('Lec_Reducido')
                geo = geo_inscripcion.get((doc, reg['IDTipoDoc'], reg['IDLectivo']), 1)
                geo_ini = geograficas.get(geo)
                nro_libro = None
                if geo_ini is not None and lec_reducido is not None:
                    nro_libro = 'R_%s_%s_%s' % (fac_acron, geo_ini, lec_reducido)
                nro_libro_base = None
                if lec_reducido is not None:
                    nro_libro_base = 'R_%s_%s' % (fac_acron, lec_reducido)
                fecha = fecha_regularidad(reg_fecha, lectivo)

                filas.append((
                    'R',
                    '0',
                    fecha,
                    20,
                    nro_libro,
                    1,
                    -100,
                    lec_reducido,
                    -100,
                    codigo,
                    documentos.get(reg['IDTipoDoc'], -100),
                    reg['IDDocumento'],
                    to_int(prop['carrera_siu']),
                    to_int(prop['plan_siu']),
                    None,
                    -1,
                    -1,
                    100,
                    '4',
                    reg['Reg_Vencimiento'],
                    114,
                    'AP',
                    'A',
                    '',
                    reg['IDDocumento'],
                    reg['IDTipoDoc'],
                    reg['IDLectivo'],
                    FACULTAD_ID,
                    plan_acta,
                    reg['IDMateria'],
                    nro_libro_base,
                    carrera_acta,
                    geo,
                    plan_acta,
                    carrera_acta,
                    estrategia,
                    revisar,
                    reg['IDPlan'],
                    clas['fecha_cambio'],
                    plan_acta,
                    clas['old_idplan'] if clas['grupo'] == 'ya_migrado_fi' else None,
                ))

            if filas:
                cur.executemany("""
                    INSERT IGNORE INTO `SIU-SIUM`.mig_acta_cursada_promocion_FI_nuevo (
                        origen, nro_acta, fecha, renglones_folio, nro_libro, nro_tomo,
                        comision_nombre, anio_academico, periodo_lectivo_nombre,
                        actividad_codigo, tipo_documento, nro_documento, propuesta,
                        plan_version, folio_fisico, folio, renglon, pct_asistencia,
                        cond_regularidad, fecha_vigencia, escala_nota, nota, resultado,
                        observaciones, _IDDocumento, _IDTipoDoc, _IDLectivo, _IDFacultad,
                        _IDPlan, _IDMateria, _nro_libro, _idcarrera_actividad, _geo_id,
                        _plan_inscripcion, _carrera_inscripcion, _plan_strategy, _revisar,
                        _plan_original, _fecha_cambio_plan, _plan_acta, _plan_anterior
                    ) VALUES (
                        %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s,
                        %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s,
                        %s, %s, %s, %s, %s, %s, %s, %s, %s
                    )
                """, filas)

            conexion.commit()
            asignar_numeros_acta(cur)
            cur.execute("SELECT COUNT(*) AS total FROM `SIU-SIUM`.mig_acta_cursada_promocion_FI_nuevo")
            print('Actas de cursada/promocion FI procesadas:', len(filas))
            print('Actas de cursada/promocion FI en tabla:', cur.fetchone()['total'])
    finally:
        conexion.close()


if __name__ == '__main__':
    main()
