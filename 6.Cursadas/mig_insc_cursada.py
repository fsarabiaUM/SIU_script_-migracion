# -*- coding: utf-8 -*-
import pymysql
from pymysql import Error

CONEXION_CONFIG = {
    'host': 'tales.um.edu.ar',
    'user': 'root',
    'password': 'qmzp1029',
    'database': 'fcsadm',
    'charset': 'utf8mb4',
    'cursorclass': pymysql.cursors.DictCursor,
}

# Facultades a procesar: idfacultad y lectivo
FACULTADES = {
    'fiadm': {'idfacultad': 1, 'lectivo': 37, 'procesar': False},
    'fceadm': {'idfacultad': 5, 'lectivo': 37, 'procesar': False},
    'fcjsadm': {'idfacultad': 3, 'lectivo': 37, 'procesar': False},
    'fauadm': {'idfacultad': 2, 'lectivo': 37, 'procesar': False},
    'fcsadm': {'idfacultad': 4, 'lectivo': 37, 'procesar': False},
    'fcmadm': {'idfacultad': 14, 'lectivo': 37, 'procesar': True},
}


def conectar():
    return pymysql.connect(**CONEXION_CONFIG)


def limpiar_tabla_insc_cursada(conexion, facultad_id):
    """Elimina las inscripciones de la facultad antes de insertar."""
    with conexion.cursor() as cursor:
        cursor.execute(
            "delete from `SIU-SIUM`.`mig_insc_cursada` where `_idfacultad` = %s",
            (facultad_id,),
        )
    print(f"Tabla mig_insc_cursada limpiada para facultad {facultad_id}")


def insertar_inscripciones_cursada(conexion, facultad, facultad_id, id_lectivo):
    """Inserta inscripciones a cursada para la facultad y lectivo indicados."""
    plantilla_sql = f"""
        INSERT INTO `SIU-SIUM`.`mig_insc_cursada` (
            comision_nombre, anio_academico, periodo_lectivo_nombre, actividad_codigo,
            tipo_documento, nro_documento, propuesta, plan_version, fecha_inscripcion,
            estado, instancia_regular, instancia_promocion, `_idfacultad`, `_idplan`,
            `_idcarrera`, `_idmateria`
        )
        SELECT
            COALESCE((SELECT c.nombre
              FROM `SIU-SIUM`.mig_comisiones c
              WHERE c.`_idfacultad` = a.IDFacultad
                AND c.`_idplan` = d.`_idplan`
                AND c.`_idcarrera` = d.`_idcarrera`
                AND c.`_idmateria` = d.`_idmateria`
                AND c.actividad_codigo = d.codigo
                AND c.anio_academico = l.Lec_Reducido
                AND c.`_geo_id` = COALESCE(a.Ins_Geo_ID, 1)
              LIMIT 1), -100) AS comision_nombre,
            l.Lec_Reducido AS anio_academico,
            COALESCE((SELECT c.periodo_lectivo_nombre
              FROM `SIU-SIUM`.mig_comisiones c
              WHERE c.`_idfacultad` = a.IDFacultad
                AND c.`_idplan` = d.`_idplan`
                AND c.`_idcarrera` = d.`_idcarrera`
                AND c.`_idmateria` = d.`_idmateria`
                AND c.actividad_codigo = d.codigo
                AND c.anio_academico = l.Lec_Reducido
                AND c.`_geo_id` = COALESCE(a.Ins_Geo_ID, 1)
              LIMIT 1), -100) AS periodo_lectivo_nombre,
            d.codigo AS actividad_codigo,
            COALESCE((SELECT x.id_siu
              FROM `SIU-SIUM`.documento x
              WHERE x.id_sium = a.IDTipoDoc), -100) AS tipo_documento,
            a.IDDocumento AS nro_documento,
            COALESCE((SELECT p.carrera_siu
              FROM `SIU-SIUM`.propuesta p
              WHERE p.idfacultad = a.IDFacultad
                AND p.id_plan = a.Ins_Pla_ID
                AND p.idcarrera = a.Ins_Car_ID
              LIMIT 1), -100) AS propuesta,
            (SELECT p.plan_siu
              FROM `SIU-SIUM`.propuesta p
              WHERE p.idfacultad = a.IDFacultad
                AND p.id_plan = a.Ins_Pla_ID
                AND p.idcarrera = a.Ins_Car_ID
              LIMIT 1) AS plan_version,
            a.Fecha AS fecha_inscripcion,
            'A' AS estado,
            'S' AS instancia_regular,
            CASE WHEN UPPER(TRIM(d.es_promocional)) IN ('S', '1', 'SI', 'SÍ') THEN 'S' ELSE 'N' END AS instancia_promocion,
            d.`_idfacultad`,
            d.`_idplan`,
            d.`_idcarrera`,
            d.`_idmateria`
        FROM {facultad}.inscripcion a
        INNER JOIN {facultad}.detinscripcion s
            ON a.IDFacultad = s.IDFacultad
            AND a.Ins_Pla_ID = s.IDPlan
            AND a.IDDocumento = s.IDDocumento
            AND a.IDTipoDoc = s.IDTipoDoc
            AND a.IDLectivo = s.IDLectivo
        INNER JOIN `SIU-SIUM`.actividades d
            ON a.IDFacultad = d.`_idfacultad`
            AND a.Ins_Pla_ID = d.`_idplan`
            AND a.Ins_Car_ID = d.`_idcarrera`
            AND s.IDMateria = d.`_idmateria`
        INNER JOIN {facultad}.lectivo l
            ON a.IDLectivo = l.IDLectivo
        WHERE a.IDLectivo = {id_lectivo}
          AND a.idfacultad = {facultad_id}
    """

    with conexion.cursor() as cursor:
        cursor.execute(plantilla_sql)
        insertadas = cursor.rowcount
    print(f"Inscripciones insertadas desde {facultad} (lectivo {id_lectivo}): {insertadas}")


def main():
    conexion = conectar()
    try:
        for facultad, datos in FACULTADES.items():
            if not datos.get('procesar', True):
                continue

            facultad_id = datos['idfacultad']
            id_lectivo = datos['lectivo']

            try:
                limpiar_tabla_insc_cursada(conexion, facultad_id)
                insertar_inscripciones_cursada(conexion, facultad, facultad_id, id_lectivo)
                conexion.commit()
                print(f"Proceso completado para {facultad}")
            except Error as error:
                conexion.rollback()
                print(f"Error al procesar {facultad}: {error}")
    finally:
        conexion.close()
        print("Conexión cerrada")


if __name__ == "__main__":
    main()
