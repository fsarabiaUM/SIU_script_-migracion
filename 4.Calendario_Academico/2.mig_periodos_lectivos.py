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
    'fiadm': 'Facultad de Ingeniería',
    'fceadm': 'Facultad de Ciencias Económicas',
    'fcjsadm': 'Facultad de Ciencias Jurídicas y Sociales',
    'fauadm': 'Facultad de Arquitectura y Urbanismo',
    'fcsadm': 'Facultad de Ciencias de la Salud',
    'fcmadm': 'Facultad de Ciencias Médicas'
}

def limpiar_tabla_periodos_lectivos(conexion):
    """Vacía la tabla mig_periodos_lectivos antes de insertar nuevos datos"""
    try:
        with conexion.cursor() as cursor:
            cursor.execute("DELETE FROM `SIU-SIUM`.`mig_periodos_lectivos`")
            conexion.commit()
            print("Tabla mig_periodos_lectivos limpiada correctamente")
    except Error as e:
        print(f"Error al limpiar la tabla mig_periodos_lectivos: {e}")
        conexion.rollback()

def generar_consulta_periodos_lectivos(facultad):
    """Genera la consulta SQL para una facultad específica"""
    return f"""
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

def insertar_periodos_lectivos(conexion):
    """Inserta datos de periodos lectivos desde todas las facultades"""
    try:
        with conexion.cursor() as cursor:
            # Primero limpiar la tabla
            limpiar_tabla_periodos_lectivos(conexion)
            
            # Construir la consulta completa con UNION entre facultades
            consultas = []
            for facultad in FACULTADES.keys():
                consultas.append(generar_consulta_periodos_lectivos(facultad))
            
            consulta_final = "INSERT INTO `SIU-SIUM`.`mig_periodos_lectivos`\n"
            consulta_final += "SELECT * FROM (\n"
            consulta_final += "\nUNION\n".join(consultas)
            consulta_final += "\n) AS periodos_combined"
            
            # Ejecutar la consulta
            cursor.execute(consulta_final)
            conexion.commit()
            
            print(f"Se insertaron {cursor.rowcount} registros en mig_periodos_lectivos")
            
    except Error as e:
        print(f"Error al insertar periodos lectivos: {e}")
        conexion.rollback()

# Ejecutar las funciones
if __name__ == "__main__":
    try:
        # Insertar datos de periodos lectivos
        insertar_periodos_lectivos(conexion)
        
    finally:
        if conexion.open:
            conexion.close()
            print("Conexión cerrada")