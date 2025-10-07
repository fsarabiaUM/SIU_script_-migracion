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

def limpiar_tabla_llamados(conexion):
    """Vacía la tabla mig_llamados antes de insertar nuevos datos"""
    try:
        with conexion.cursor() as cursor:
            cursor.execute("TRUNCATE TABLE `SIU-SIUM`.`mig_llamados`")
            conexion.commit()
            print("Tabla mig_llamados limpiada correctamente")
    except Error as e:
        print(f"Error al limpiar la tabla mig_llamados: {e}")
        conexion.rollback()

def insertar_llamados_facultades(conexion):
    """Inserta datos de llamados de examen para todas las facultades"""
    try:
        with conexion.cursor() as cursor:
            # Limpiar tabla antes de comenzar
            limpiar_tabla_llamados(conexion)
            
            # Procesar cada facultad
            try:
                sql = """
                INSERT INTO `SIU-SIUM`.mig_llamados
                (turno_examen_nombre, anio_academico, llamado_nombre, fecha_inicio, fecha_fin, `_idfacultad`, `_idlectivo`, `_idllamado`,`_geo_id`)
                select
                a.turno_examen_nombre ,
                anio_academico ,
                a.llamado_nombre ,
                min(fecha) as fecha_inicio ,
                 max(fecha)  as fecha_fin,
                a._idfacultad ,
                a._idlectivo ,
                a._idllamado ,
                a._geo_id
                from
                `SIU-SIUM`.mig_actas_examen a
                where
                a.`_idfacultad` = 1
                and a.`_cal_equivalencia` = 0
                group by
                a.llamado_nombre;
                """
                cursor.execute(sql)
                sql = """
                INSERT INTO `SIU-SIUM`.mig_llamados
                (turno_examen_nombre, anio_academico, llamado_nombre, fecha_inicio, fecha_fin, `_idfacultad`, `_idlectivo`, `_idllamado`,`_geo_id`)
                select
                a.turno_examen_nombre ,
                anio_academico ,
                a.llamado_nombre ,
                 min(fecha)  as fecha_inicio ,
                  max(fecha)   as fecha_fin,
                a._idfacultad ,
                a._idlectivo ,
                a._idllamado ,
                a._geo_id
                from
                `SIU-SIUM`.mig_actas_examen a
                where
                a.`_idfacultad` = 2
                and a.`_cal_equivalencia` = 0
                group by
                a.llamado_nombre;
                """
                cursor.execute(sql)
                sql = """
                INSERT INTO `SIU-SIUM`.mig_llamados
                (turno_examen_nombre, anio_academico, llamado_nombre, fecha_inicio, fecha_fin, `_idfacultad`, `_idlectivo`, `_idllamado`,`_geo_id`)
                select
                a.turno_examen_nombre ,
                anio_academico ,
                a.llamado_nombre ,
                min(fecha) as fecha_inicio ,
                  max(fecha)  as fecha_fin,
                a._idfacultad ,
                a._idlectivo ,
                a._idllamado ,
                a._geo_id
                from
                `SIU-SIUM`.mig_actas_examen a
                where
                a.`_idfacultad` = 3
                and a.`_cal_equivalencia` = 0
                group by
                a.llamado_nombre;
                """
                cursor.execute(sql)
                sql = """
                INSERT INTO `SIU-SIUM`.mig_llamados
                (turno_examen_nombre, anio_academico, llamado_nombre, fecha_inicio, fecha_fin, `_idfacultad`, `_idlectivo`, `_idllamado`,`_geo_id`)
                select
                a.turno_examen_nombre ,
                anio_academico ,
                a.llamado_nombre ,
                 min(fecha)  as fecha_inicio ,
                 max(fecha)  as fecha_fin,
                a._idfacultad ,
                a._idlectivo ,
                a._idllamado ,
                a._geo_id
                from
                `SIU-SIUM`.mig_actas_examen a
                where
                a.`_idfacultad` = 4
                and a.`_cal_equivalencia` = 0
                group by
                a.llamado_nombre;
                """
                cursor.execute(sql)
                sql = """
                INSERT INTO `SIU-SIUM`.mig_llamados
                (turno_examen_nombre, anio_academico, llamado_nombre, fecha_inicio, fecha_fin, `_idfacultad`, `_idlectivo`, `_idllamado`,`_geo_id`)
                select
                a.turno_examen_nombre ,
                anio_academico ,
                a.llamado_nombre ,
                  min(fecha) as fecha_inicio ,
                  max(fecha)  as fecha_fin,
                a._idfacultad ,
                a._idlectivo ,
                a._idllamado ,
                a._geo_id
                from
                `SIU-SIUM`.mig_actas_examen a
                where
                a.`_idfacultad` = 5
                and a.`_cal_equivalencia` = 0
                group by
                a.llamado_nombre;
                """
                cursor.execute(sql)
                sql = """
                INSERT INTO `SIU-SIUM`.mig_llamados
                (turno_examen_nombre, anio_academico, llamado_nombre, fecha_inicio, fecha_fin, `_idfacultad`, `_idlectivo`, `_idllamado`,`_geo_id`)
                select
                a.turno_examen_nombre ,
                anio_academico ,
                a.llamado_nombre ,
                  min(fecha)  as fecha_inicio ,
                 max(fecha)  as fecha_fin,
                a._idfacultad ,
                a._idlectivo ,
                a._idllamado ,
                a._geo_id
                from
                `SIU-SIUM`.mig_actas_examen a
                where
                a.`_idfacultad` = 14
                and a.`_cal_equivalencia` = 0
                group by
                a.llamado_nombre;
                """
                cursor.execute(sql)
                conexion.commit()
            except Error as e:
                print(f"Error al insertar llamados {e}")
            
          
            print("Proceso de inserción de llamados completado")
            
    except Error as e:
        print(f"Error general en inserción de llamados: {e}")
        conexion.rollback()

# Ejecutar las funciones
if __name__ == "__main__":
    try:
        # Insertar datos de turnos de examen
        insertar_llamados_facultades(conexion)
        
    finally:
        if conexion.open:
            conexion.close()
            print("Conexión cerrada")



#      select
# 	a.turno_examen_nombre,
# 	a.anio_academico,
# 	a.llamado_nombre,
# 	 DATE_FORMAT(a.fecha_inicio, '%d/%m/%Y') as fecha_inicio,
# 	 DATE_FORMAT(a.fecha_fin, '%d/%m/%Y') as fecha_fin,
# 	a._idfacultad,
# 	a._idlectivo,
# 	a._idllamado,
# 	a._id,
# 	a._es_especial,
# 	a._geo_id,
# 	a._turno_examen_nombre_original,
# 	a._llamado_nombre_original
# from
# 	mig_llamados a
# 	where a._idfacultad  = 1