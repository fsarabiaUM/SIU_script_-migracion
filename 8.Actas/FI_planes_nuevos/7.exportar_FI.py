# -*- coding: utf-8 -*-
import csv
import os
import pymysql

CONEXION_CONFIG = {
    'host': 'tales.um.edu.ar',
    'user': 'root',
    'password': 'qmzp1029',
    'database': 'fcsadm',
    'charset': 'utf8mb4',
    'cursorclass': pymysql.cursors.DictCursor,
}

ALUMNOS_COLS = [
    'legajo', 'tipo_documento', 'nro_documento', 'propuesta',
    'plan_version_ingreso', 'plan_version_actual', 'plan_version_actual_fecha',
    'ubicacion', 'modalidad', 'regular', 'calidad', 'anio_academico',
    'fecha_inscripcion', 'estado_inscripcion', 'noreg_anio_academico',
    'noreg_fecha', 'noreg_causa', 'pasivo_fecha', 'pasivo_motivo',
    'egre_titulo', 'egre_fecha_egreso', 'egre_nro_expediente', 'egre_promedio',
    'egre_promedio_sin_aplazos', 'egre_observaciones', 'orientacion', 'division',
    'ID_LECTIVO_SIUM', 'ID_LECTIVO_MATRICULACION', '_idfacultad', '_idplan',
    '_idcarrera',
]

LIBROS_COLS = [
    'nro_libro', 'nombre', 'descripcion', 'anio_academico',
    'cant_max_folios_x_tomo', 'alcance_acta_regular', 'alcance_acta_promocion',
    'alcance_acta_examen', 'propuesta', 'elemento', 'ubicacion',
    'fecha_activacion', 'fecha_fin_vigencia', 'es_libro_activo',
]

EXAMEN_COLS = [
    'nro_acta', 'nro_libro', 'nro_tomo', 'renglones_folio', 'anio_academico',
    'turno_examen_nombre', 'mesa_examen_nombre', 'actividad_codigo', 'fecha',
    'observaciones', 'escala_nota', 'estado', 'llamado_nombre', '_idfacultad',
    '_calificacion_id', '_libro', '_folio', 'id', '_idplan', '_idmateria',
    '_idlectivo', '_idllamado', '_iddocumento', '_idtipodoc', '_nro_acta',
    '_reglon', '_idtipodocumento_siu', '_propuesta', '_plan_version',
    '_folio_fisico', '_nota', '_resultado', '_tipo_inscripcion', '_geo_id',
    '_cal_equivalencia', 'inscripcion_carrera', 'inscripcion_plan',
    'inscripcion_idlectivo',
]

DETALLE_COLS = [
    'nro_acta', 'nro_libro', 'tipo_documento', 'nro_documento', 'propuesta',
    'plan_version', 'tipo_inscripcion', 'fecha', 'folio_fisico', 'folio',
    'renglon', 'nota', 'resultado', 'observaciones', '_nro_tomo',
    '_renglones_folio', '_anio_academico', '_turno_examen_nombre',
    '_mesa_examen_nombre', 'actividad_codigo', '_escala_nota', '_estado',
    '_idfacultad', '_calificacion_id', '_libro', '_id', '_idplan', '_idmateria',
    '_idlectivo', '_idllamado', '_idtipodoc', '_nro_acta', '_tipo_inscripcion',
    '_cal_equivalencia',
]

CURSADA_COLS = [
    'origen', 'nro_acta', 'fecha', 'renglones_folio', 'nro_libro', 'nro_tomo',
    'comision_nombre', 'anio_academico', 'periodo_lectivo_nombre',
    'actividad_codigo', 'tipo_documento', 'nro_documento', 'propuesta',
    'plan_version', 'folio_fisico', 'folio', 'renglon', 'pct_asistencia',
    'cond_regularidad', 'fecha_vigencia', 'escala_nota', 'nota', 'resultado',
    'observaciones', '_IDDocumento', '_IDTipoDoc', '_IDLectivo', '_IDFacultad',
    '_IDPlan', '_IDMateria', '_nro_libro', '_id', '_plan_inscripcion',
    '_carrera_inscripcion', '_idcarrera_actividad', '_geo_id',
    'existe_en_mig_alumnos',
]

DETALLE_SELECT = """
SELECT
    nro_acta,
    nro_libro,
    _idtipodocumento_siu AS tipo_documento,
    _iddocumento AS nro_documento,
    _propuesta AS propuesta,
    _plan_version AS plan_version,
    _tipo_inscripcion AS tipo_inscripcion,
    fecha,
    _folio_fisico AS folio_fisico,
    folio,
    reglon AS renglon,
    _nota AS nota,
    resultado,
    observaciones,
    nro_tomo AS _nro_tomo,
    renglones_folio AS _renglones_folio,
    anio_academico AS _anio_academico,
    turno_examen_nombre AS _turno_examen_nombre,
    mesa_examen_nombre AS _mesa_examen_nombre,
    actividad_codigo,
    _escala_nota,
    _estado,
    _idfacultad,
    _calificacion_id,
    _libro,
    _id,
    _idplan,
    _idmateria,
    _idlectivo,
    _idllamado,
    _idtipodoc,
    _nro_acta,
    _tipo_inscripcion,
    _cal_equivalencia
FROM `SIU-SIUM`.mig_actas_examen_detalle_FI_nuevo
"""

CURSADA_SELECT = """
SELECT
    c.origen,
    c.nro_acta,
    c.fecha,
    c.renglones_folio,
    c.nro_libro,
    c.nro_tomo,
    c.comision_nombre,
    c.anio_academico,
    c.periodo_lectivo_nombre,
    c.actividad_codigo,
    c.tipo_documento,
    c.nro_documento,
    c.propuesta,
    c.plan_version,
    c.folio_fisico,
    c.folio,
    c.renglon,
    c.pct_asistencia,
    c.cond_regularidad,
    c.fecha_vigencia,
    c.escala_nota,
    c.nota,
    c.resultado,
    c.observaciones,
    c._IDDocumento,
    c._IDTipoDoc,
    c._IDLectivo,
    c._IDFacultad,
    c._IDPlan,
    c._IDMateria,
    c._nro_libro,
    c._id,
    c._plan_inscripcion,
    c._carrera_inscripcion,
    c._idcarrera_actividad,
    c._geo_id,
    CASE WHEN EXISTS (
        SELECT 1
        FROM `SIU-SIUM`.mig_alumnos_FI_nuevo a
        WHERE a.nro_documento = c._IDDocumento
          AND a.tipo_documento = c.tipo_documento
          AND a.plan_version_actual = c.plan_version
          AND a.propuesta = c.propuesta
    ) THEN 'S' ELSE 'N' END AS existe_en_mig_alumnos
FROM `SIU-SIUM`.mig_acta_cursada_promocion_FI_nuevo c
"""

TABLAS = [
    ('actas_examen_FI_nuevo.csv', 'mig_actas_examen_FI_nuevo', EXAMEN_COLS, None),
    ('detalle_actas_examen_FI_nuevo.csv', 'mig_actas_examen_detalle_FI_nuevo', DETALLE_COLS, DETALLE_SELECT),
    ('actas_cursada_FI_nuevo.csv', 'mig_acta_cursada_promocion_FI_nuevo', CURSADA_COLS, CURSADA_SELECT),
    ('libros_de_actas_FI_nuevo.csv', 'mig_libros_de_actas_FI_nuevo', LIBROS_COLS, None),
    ('alumnos_FI_nuevo.csv', 'mig_alumnos_FI_nuevo', ALUMNOS_COLS, None),
]


def exportar(cur, tabla, ruta, cols, select_sql=None):
    if select_sql:
        cur.execute(select_sql)
    else:
        cur.execute(
            'SELECT %s FROM `SIU-SIUM`.`%s`' % (
                ', '.join('`%s`' % c for c in cols), tabla,
            )
        )
    filas = cur.fetchall()
    with open(ruta, 'w', newline='', encoding='utf-8-sig') as archivo:
        escritor = csv.DictWriter(archivo, fieldnames=cols, delimiter=';', extrasaction='ignore')
        escritor.writeheader()
        for fila in filas:
            escritor.writerow(fila)
    print('Exportado:', ruta, 'filas:', len(filas))


def main():
    conexion = pymysql.connect(**CONEXION_CONFIG)
    try:
        with conexion.cursor() as cur:
            base = os.path.dirname(os.path.abspath(__file__))
            for nombre, tabla, cols, select_sql in TABLAS:
                exportar(cur, tabla, os.path.join(base, nombre), cols, select_sql)
    finally:
        conexion.close()


if __name__ == '__main__':
    main()
