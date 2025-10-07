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

# Diccionario de facultades con sus códigos
FACULTADES = {
    'fiadm': 'Facultad de Ingeniería',
    'fceadm': 'Facultad de Ciencias Económicas',
    'fcjsadm': 'Facultad de Ciencias Jurídicas y Sociales',
    'fauadm': 'Facultad de Arquitectura y Urbanismo',
    'fcsadm': 'Facultad de Ciencias de la Salud',
    'fcmadm': 'Facultad de Ciencias Médicas'
}

def limpiar_tabla_turnos(conexion):
    """Vacía la tabla mig_turnos antes de insertar nuevos datos"""
    try:
        with conexion.cursor() as cursor:
            cursor.execute("TRUNCATE TABLE `SIU-SIUM`.`mig_turnos`")
            conexion.commit()
            print("Tabla mig_turnos limpiada correctamente")
    except Error as e:
        print(f"Error al limpiar la tabla mig_turnos: {e}")
        conexion.rollback()

def generar_consulta_turnos(facultad):
    """Genera la consulta SQL para insertar turnos de una facultad"""
    return f"""
    INSERT INTO `SIU-SIUM`.`mig_turnos` (
        turno_examen_nombre,
        anio_academico,
        turno_tipo,
        fecha_inicio,
        fecha_fin, 
        `_idfacultad`,
        `_idlectivo`,
        `_idllamado`,
        `_geo_id`
    )
    SELECT 
        turno_examen_nombre,
        anio_academico ,
        1 as turno_tipo ,
        MIN(fecha) AS fecha_inicio_minima,
        MAX(fecha) AS fecha_fin_maxima, 
        (SELECT idfacultad FROM {facultad}.facultad),
        a._idlectivo ,
        a._idllamado ,
        a._geo_id 
    from
	`SIU-SIUM`.mig_actas_examen a
    where 
        a.`_idfacultad` =   (SELECT idfacultad FROM {facultad}.facultad)
        and a.`_cal_equivalencia` = 0
    group by
        a.turno_examen_nombre
    """

def insertar_turnos_facultades(conexion):
    """Inserta datos de turnos de examen para todas las facultades"""
    try:
        with conexion.cursor() as cursor:
            # Limpiar tabla antes de comenzar
            limpiar_tabla_turnos(conexion)
            
            # Procesar cada facultad
            for facultad, nombre in FACULTADES.items():
                try:
                    sql = generar_consulta_turnos(facultad)
                    cursor.execute(sql)
                    print(f"Turnos insertados para {nombre} ({facultad})")
                except Error as e:
                    print(f"Error al insertar turnos para {facultad}: {e}")
                    continue
            
            conexion.commit()
            print("Proceso de inserción de turnos completado")
            
    except Error as e:
        print(f"Error general en inserción de turnos: {e}")
        conexion.rollback()

# Ejecutar las funciones
if __name__ == "__main__":
    try:
        # Insertar datos de turnos de examen
        insertar_turnos_facultades(conexion)
        
    finally:
        if conexion.open:
            conexion.close()
            print("Conexión cerrada")






# select
# 	a.turno_examen_nombre,
# 	a.anio_academico,
# 	a.turno_tipo,
# 	 DATE_FORMAT(a.fecha_inicio, '%d/%m/%Y') as Fecha_inicio,
# 	 DATE_FORMAT(a.fecha_fin, '%d/%m/%Y') as fecha_fin,
# 	a._idfacultad,
# 	a._idcalificacion,
# 	a._id,
# 	a._geo_id,
# 	a._idlectivo,
# 	a._idllamado
# from
# 	mig_turnos a
# 	where a._idfacultad  = 1