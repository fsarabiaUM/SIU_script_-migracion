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
    'fiadm': {'idfacultad':1,'migrar':True} ,
    'fceadm': {'idfacultad':5,'migrar':False},
    'fcjsadm': {'idfacultad':3,'migrar':False},
    'fauadm': {'idfacultad':2,'migrar':False},
    'fcsadm': {'idfacultad':4,'migrar':False},
    'fcmadm': {'idfacultad':14,'migrar':False}
}

def limpiar_tabla_turnos(conexion,idfacultad,facultad):
    """Vacía la tabla mig_turnos antes de insertar nuevos datos"""
    try:
        with conexion.cursor() as cursor:
            cursor.execute(f"delete from  `SIU-SIUM`.`mig_turnos` where  `_idfacultad` =  {idfacultad}")
            conexion.commit()
            print(f"Tabla mig_turnos limpiada correctamente para facultad {facultad}")
    except Error as e:
        print(f"Error al limpiar la tabla mig_turnos: {e}")
        conexion.rollback()

def generar_turnos(facultad):
    """insertar turnos de una facultad"""
    sql=  f"""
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
    try:
        with conexion.cursor() as cursor:
            cursor.execute(sql)
            conexion.commit()
            print(f"Turnos insertados para {facultad} ")
    except Error as e:
        print(f"Error al insertar turnos de la  tabla mig_turnos: {e}")
        conexion.rollback()
   
def insertar_turnos_facultades(conexion):
    """Inserta datos de turnos de examen para todas las facultades"""
    try:
        with conexion.cursor() as cursor:
            # Procesar cada facultad
            for facultad, datos in FACULTADES.items():
                if datos['migrar']:
                    try:
                        limpiar_tabla_turnos(conexion,datos['idfacultad'],facultad)
                        generar_turnos(facultad)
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