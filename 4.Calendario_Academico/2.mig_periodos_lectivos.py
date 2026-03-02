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

# Diccionario de facultades
FACULTADES = {
    'fiadm': {'nombre':'Facultad de Ingeniería', 'migrar':False,'idfacultad':1},
    'fceadm': {'nombre':'Facultad de Ciencias Económicas', 'migrar':False,'idfacultad':5},
    'fcjsadm': {'nombre':'Facultad de Ciencias Jurídicas y Sociales', 'migrar':False,'idfacultad':3},
    'fauadm': {'nombre':'Facultad de Arquitectura y Urbanismo', 'migrar':False,'idfacultad':2},
    'fcsadm': {'nombre':'Facultad de Ciencias de la Salud', 'migrar':True,'idfacultad':4},
    'fcmadm': {'nombre':'Facultad de Ciencias Médicas', 'migrar':False,'idfacultad':14}
}

def limpiar_tabla_periodos_lectivos(conexion,idfacultad):
    """Vacía la tabla mig_periodos_lectivos antes de insertar nuevos datos"""
    try:
        with conexion.cursor() as cursor:
            cursor.execute(f"DELETE FROM `SIU-SIUM`.`mig_periodos_lectivos` where _idfacultad  = {idfacultad}  ")
            conexion.commit()
            print(f"Tabla mig_periodos_lectivos limpiada correctamente para el idfacultad {idfacultad}")
    except Error as e:
        print(f"Se insertaron {cursor.rowcount} registros para la facultad {facultad}")
        print(f"Error al limpiar la tabla mig_periodos_lectivos para el idfacultad {idfacultad}: {e}")
        conexion.rollback()

def generar_periodos_lectivos(conexion,facultad):
    """Genera la consulta SQL para una facultad específica"""
    try:
        with conexion.cursor() as cursor:
            consulta = f"""
                    insert into `SIU-SIUM`.mig_periodos_lectivos(
                    nombre,
                    descripcion,
                    anio_academico,
                    periodo_generico,
                    fecha_inicio,
                    fecha_fin,
                    fecha_inicio_dictado,
                    fecha_fin_dictado,
                    fecha_tope_movimientos,
                    fecha_inactivacion,
                    fecha_publicacion_comision,
                    _idfacultad,
                    _idplan,
                    _idcarrera
                    )
                    SELECT 
                        RTRIM(LTRIM(CONCAT(mpla.nombre, ' ', tabla.carrera, '-', tabla.plan))) as nombre, 
                        mpla.descripcion, 
                        mpla.anio_academico, 
                        mpla.periodo_generico, 
                        mpla.fecha_inicio, 
                        mpla.fecha_fin, 
                        mpla.fecha_inicio_dictado, 
                        mpla.fecha_fin_dictado, 
                        mpla.fecha_tope_movimientos, 
                        mpla.fecha_inactivacion, 
                        DATE_ADD( mpla.fecha_publicacion_comision,interval -1 DAY ) as fecha_publicacion_comision,
                        tabla.idfacultad, 
                        tabla.idplan,
                        tabla.idcarrera 
                    FROM (
                        SELECT DISTINCT 
                            a.IDFacultad, 
                            a.IDPlan, 
                            d.plan_siu, 
                            a.IDCarrera,
                            d.carrera_siu,
                            -- c.nombre as carrera,
                            d.nombre_carrera as carrera,
                            p.nombre as plan  
                        FROM {facultad}.matxcarrera a 
                        INNER JOIN `SIU-SIUM`.propuesta d
                            ON a.IDFacultad = d.idfacultad 
                            AND a.IDPlan = d.id_plan 
                            AND a.IDCarrera = d.idcarrera 
                        LEFT JOIN {facultad}.carrera c
                            ON a.IDFacultad = c.IDFacultad
                            AND a.IDPlan = c.IDPlan
                            AND a.IDCarrera = c.IDCarrera
                        LEFT JOIN {facultad}.plan p
                            ON c.IDFacultad = p.IDFacultad
                            AND c.IDPlan = p.IDPlan
                        WHERE d.carrera_siu IS NOT NULL
                        AND a.idfacultad = (SELECT idfacultad FROM {facultad}.facultad)
                    ) as tabla 
                    INNER JOIN `SIU-SIUM`.mig_periodos_lectivos_años mpla
                """
            cursor.execute(consulta)
            conexion.commit()
            print(f"Registros de calendario academico insertados para facultad: {facultad}")
    except Error as e:
        print(f"Error al insertar periodos lectivos: {e}")
        conexion.rollback()
        
        
# Ejecutar las funciones
if __name__ == "__main__":
    try:
        for facultad, datos in FACULTADES.items():
            if datos['migrar']:
                print(f"Facultad actual: {facultad}")
                
                limpiar_tabla_periodos_lectivos(conexion,datos['idfacultad'])
                generar_periodos_lectivos(conexion,facultad)
                
    finally:
        if conexion.open:
            conexion.close()
            print("Conexión cerrada")