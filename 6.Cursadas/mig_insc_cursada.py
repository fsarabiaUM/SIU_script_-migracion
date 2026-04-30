# -*- coding: utf-8 -*-
import pymysql
from pymysql import Error

# Configuración de conexión
conexion = pymysql.connect(
    host='tales.um.edu.ar',
    user='root',
    password='qmzp1029',
    database='fcsadm',
    charset='utf8mb4',
    cursorclass=pymysql.cursors.DictCursor
)

# Diccionario de facultades con sus IDs correspondientes
# FACULTADES = { 
#     'fceadm': 5,
#     'fcjsadm': 3,
#     'fcmadm': 14,
#     'fauadm': 2,
#     'fcsadm': 4,
#     'fiadm': 1
# }
FACULTADES = { 
      'fcjsadm': 3
 }

def limpiar_tabla_insc_cursada(conexion,facultad_id):
    """Vacía la tabla mig_insc_cursada antes de insertar nuevos datos"""
    try:
        with conexion.cursor() as cursor:
            cursor.execute(f"delete from  `SIU-SIUM`.`mig_insc_cursada` where `_idfacultad` = {facultad_id} ")
            conexion.commit()
            print(f"Tabla mig_insc_cursada limpiada correctamente para facultad {facultad_id}")
    except Error as e:
        print(f"Error al limpiar la tabla mig_insc_cursada: {e}")
        conexion.rollback()

def insertar_inscripciones_cursada(conexion, facultad, facultad_id,id_lectivo=37):
    """Inserta datos de inscripciones a cursada desde todas las facultades"""
    try:
        with conexion.cursor() as cursor:
            # Plantilla SQL común para todas las facultades
            plantilla_sql = f"""
            INSERT INTO `SIU-SIUM`.`mig_insc_cursada` (
                comision_nombre, anio_academico, periodo_lectivo_nombre, actividad_codigo,
                tipo_documento, nro_documento, propuesta, plan_version, fecha_inscripcion,
                estado, instancia_regular, instancia_promocion, `_idfacultad`, `_idplan`,
                `_idcarrera`, `_idmateria`
            )
            SELECT 
                (SELECT nombre FROM `SIU-SIUM`.mig_comisiones m 
                 WHERE m.`_idfacultad` = a.IDFacultad 
                 AND m.`_idplan` = a.Ins_Pla_ID 
                 AND m.`_idcarrera` = a.Ins_Car_ID 
                 AND m.actividad_codigo = d.codigo 
                 AND m.anio_academico = l.Lec_Reducido 
                 LIMIT 1) AS comision_nombre,
                l.Lec_Reducido AS anio_academico,
                (SELECT nombre FROM `SIU-SIUM`.mig_periodos_lectivos z
                 WHERE z.anio_academico = l.Lec_Reducido 
                 AND z.`_idfacultad` = a.IDFacultad 
                 AND z.`_idplan` = a.Ins_Pla_ID 
                 AND z.`_idcarrera` = a.Ins_Car_ID) AS periodo_lectivo_nombre,
                d.codigo AS actividad_codigo,
                (SELECT id_siu FROM `SIU-SIUM`.documento x WHERE x.id_sium = a.IDTipoDoc) AS tipo_documento,
                a.IDDocumento AS nro_documento,
                (SELECT p.carrera_siu FROM `SIU-SIUM`.propuesta p 
                 WHERE p.idfacultad = a.IDFacultad 
                 AND p.id_plan = a.Ins_Pla_ID  
                 AND p.idcarrera = a.Ins_Car_ID) AS propuesta,
                null AS plan_version,
                a.Fecha AS fecha_inscripcion,
                'A' AS estado,
                'S' AS instancia_regular,
                d.es_promocional  AS instancia_promocion,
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
            and a.idfacultad = {facultad_id}
            """
            
            try:
                cursor.execute(plantilla_sql)
                print(f"Inscripciones insertadas desde {facultad} (ID Lectivo: {id_lectivo})")
            except Error as e:
                print(f"Error al insertar inscripciones de {facultad}: {e}")
            
            conexion.commit()
            print("Proceso de inserción de inscripciones completado")
            
    except Error as e:
        print(f"Error general en inserción de inscripciones: {e}")
        conexion.rollback()

# Ejecutar las funciones
if __name__ == "__main__":
    for facultad, facultad_id in FACULTADES.items():
        try:
            # Limpiar tabla antes de insertar
            limpiar_tabla_insc_cursada(conexion,facultad_id)
            
            # Insertar datos para el lectivo 37 (puede cambiarse este parámetro)
            insertar_inscripciones_cursada(conexion,facultad, facultad_id, id_lectivo=37)
            
            
        finally:
            if conexion.open:
                conexion.close()
                print("Conexión cerrada")