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
FACULTADES = {
    'fiadm': {'idfacultad':1,'migrar':False} ,
    'fceadm': {'idfacultad':5,'migrar':False},
    'fcjsadm': {'idfacultad':3,'migrar':True},
    'fauadm': {'idfacultad':2,'migrar':False},
    'fcsadm': {'idfacultad':4,'migrar':False},
    'fcmadm': {'idfacultad':14,'migrar':False}
}


def limpiar_comisiones(conexion,idfacultad):
    """Vacía la tabla mig_comisiones antes de insertar nuevos datos"""
    try:
        with conexion.cursor() as cursor:
            cursor.execute(f"delete from `SIU-SIUM`.`mig_comisiones` where `_idfacultad` = {idfacultad}")
            conexion.commit()
            print("Tabla mig_comisiones limpiada correctamente")
    except Error as e:
        print(f"Error al limpiar la tabla mig_comisiones: {e}")
        conexion.rollback()

def insertar_comisiones_facultades(conexion,facultad):
    """Inserta datos de comisiones desde todas las facultades"""
    try:
        with conexion.cursor() as cursor:
            # Plantilla SQL común para todas las facultades
            plantilla_sql = f"""
            INSERT IGNORE INTO `SIU-SIUM`.mig_comisiones
            (nombre, anio_academico, periodo_lectivo_nombre, actividad_codigo, turno, cupo, 
             ubicacion, observaciones, instancia_regular, escala_nota_regular, 
             instancia_promocion, escala_nota_promocion, id, `_idfacultad`, 
             `_idplan`, `_idcarrera`, `_geo_id`, `_idmateria`)
            SELECT 
                TRIM(CONCAT(TRIM(p.nombre), '-', TRIM(c.codigo_propuesta1), '-', TRIM(m.nombre))) AS nombre,
                mig_periodos_lectivos.anio_academico,
                mig_periodos_lectivos.nombre,
                a.codigo AS actividad_codigo,
                NULL AS turno,
                NULL AS cupo,
                '0' AS ubicacion,
                TRIM(CONCAT(TRIM(p.nombre), ' ', TRIM(c.nombre_carrera), '-', TRIM(m.nombre))) AS observaciones,
                'S' AS instancia_regular,
                NULL AS escala_nota_regular,
                es_promocional AS instancia_promocion,
                NULL AS escala_nota_promocion,
                a.id,
                a.`_idfacultad`,
                a.`_idplan`,
                a.`_idcarrera`,
                0 AS `_geo_id`,
                a.`_idmateria`
            FROM `SIU-SIUM`.actividades a
            LEFT JOIN `SIU-SIUM`.propuesta c
                ON a.`_idfacultad` = c.IDFacultad
                AND a.`_idplan` = c.id_plan
                AND a.`_idcarrera` = c.IDCarrera
            INNER JOIN {{facultad}}.plan p
                ON a.`_idfacultad` = p.IDFacultad
                AND a.`_idplan` = p.IDPlan
            INNER JOIN `SIU-SIUM`.mig_periodos_lectivos
                ON a.`_idfacultad` = mig_periodos_lectivos._idfacultad
                AND a.`_idplan` = mig_periodos_lectivos._idplan
                AND a.`_idcarrera` = mig_periodos_lectivos._idcarrera
            INNER JOIN (
                SELECT IDFacultad, IDPlan, Mat_ID_Real, nombre
                FROM {{facultad}}.materia
                WHERE CHAR_LENGTH(nombre) = (
                    SELECT MIN(CHAR_LENGTH(nombre))
                    FROM {{facultad}}.materia AS m2
                    WHERE m2.IDFacultad = {{facultad}}.materia.IDFacultad
                      AND m2.IDPlan = {{facultad}}.materia.IDPlan
                      AND m2.Mat_ID_Real = {{facultad}}.materia.Mat_ID_Real
                )
            ) m
                ON a.`_idfacultad` = m.IDFacultad
                AND a.`_idplan` = m.IDPlan
                AND a.`_idmateria` = m.Mat_ID_Real
            WHERE a.`_idfacultad` = (SELECT idfacultad FROM {{facultad}}.facultad)
            """
            
            sql_final = plantilla_sql.format(facultad=facultad)
            cursor.execute(sql_final)
            conexion.commit()
            print(f"Comisiones insertadas desde {facultad}")
            print("Proceso de inserción de comisiones por facultad completado")
             
    except Error as e:
        print(f"Error general en inserción de comisiones: {e}")
        conexion.rollback()

def insertar_comisiones_sedes(conexion,idfacultad):
    """Inserta comisiones para las sedes regionales (Mendoza, San Rafael, etc.)"""
    try:
        with conexion.cursor() as cursor:
            # Comisiones para Mendoza
            cursor.execute(f"""
            INSERT INTO `SIU-SIUM`.mig_comisiones
            (nombre, anio_academico, periodo_lectivo_nombre, actividad_codigo, turno, cupo, 
             ubicacion, observaciones, instancia_regular, escala_nota_regular, 
             instancia_promocion, escala_nota_promocion, id, `_idfacultad`, 
             `_idplan`, `_idcarrera`, `_geo_id`, `_idmateria`)
            SELECT  
                CONCAT('MZ_', LEFT(nombre, 97)) AS nombre, 
                anio_academico, 
                periodo_lectivo_nombre, 
                actividad_codigo, 
                turno, 
                cupo, 
                1 AS ubicacion, 
                observaciones, 
                instancia_regular, 
                escala_nota_regular, 
                instancia_promocion, 
                escala_nota_promocion, 
                id, 
                `_idfacultad`, 
                `_idplan`, 
                `_idcarrera`, 
                1 AS `_geo_id`, 
                `_idmateria` 
            FROM `SIU-SIUM`.mig_comisiones
            WHERE (
                (`_idfacultad` = 1 AND `_idplan` = 4 AND `_idcarrera` = 4) OR 
                (`_idfacultad` = 1 AND `_idplan` = 14 AND `_idcarrera` = 1) OR 

                (`_idfacultad` = 1 AND `_idplan` = 16 AND `_idcarrera` = 2) OR 

                (`_idfacultad` = 1 AND `_idplan` = 6 AND `_idcarrera` = 2) OR 
                (`_idfacultad` = 1 AND `_idplan` = 10 AND `_idcarrera` = 1) OR 
                (`_idfacultad` = 1 AND `_idplan` = 13 AND `_idcarrera` = 2) OR 
                (`_idfacultad` = 1 AND `_idplan` = 8 AND `_idcarrera` = 1) OR 
                (`_idfacultad` = 1 AND `_idplan` = 15 AND `_idcarrera` = 1) OR 
                (`_idfacultad` = 1 AND `_idplan` = 4 AND `_idcarrera` = 10) OR 
                (`_idfacultad` = 1 AND `_idplan` = 4 AND `_idcarrera` = 1) OR 
                (`_idfacultad` = 1 AND `_idplan` = 10 AND `_idcarrera` = 2) OR 
                (`_idfacultad` = 1 AND `_idplan` = 13 AND `_idcarrera` = 1) OR
                (`_idfacultad` = 1 AND `_idplan` = 6 AND `_idcarrera` = 1) OR 
                (`_idfacultad` = 1 AND `_idplan` = 9 AND `_idcarrera` = 2) OR
                (`_idfacultad` = 1 AND `_idplan` = 12 AND `_idcarrera` = 1) OR 
                (`_idfacultad` = 1 AND `_idplan` = 4 AND `_idcarrera` = 5) OR 
                (`_idfacultad` = 1 AND `_idplan` = 14 AND `_idcarrera` = 2) OR 

                (`_idfacultad` = 1 AND `_idplan` = 16 AND `_idcarrera` = 1) OR 

                (`_idfacultad` = 1 AND `_idplan` = 3 AND `_idcarrera` = 13) OR 
                (`_idfacultad` = 1 AND `_idplan` = 7 AND `_idcarrera` = 1) OR
                (`_idfacultad` = 1 AND `_idplan` = 9 AND `_idcarrera` = 1) OR  
                (`_idfacultad` = 1 AND `_idplan` = 10 AND `_idcarrera` = 4) OR      
                (`_idfacultad` = 2 AND `_idplan` = 4 AND `_idcarrera` = 1) OR 
                (`_idfacultad` = 2 AND `_idplan` = 6 AND `_idcarrera` = 2) OR 

                (`_idfacultad` = 2 AND `_idplan` = 5 AND `_idcarrera` = 3) OR 
                (`_idfacultad` = 2 AND `_idplan` = 5 AND `_idcarrera` = 4) OR 
                (`_idfacultad` = 2 AND `_idplan` = 5 AND `_idcarrera` = 2) OR
                           
                (`_idfacultad` = 2 AND `_idplan` = 12 AND `_idcarrera` = 3) OR 
                (`_idfacultad` = 2 AND `_idplan` = 12 AND `_idcarrera` = 4) OR 
                (`_idfacultad` = 2 AND `_idplan` = 12 AND `_idcarrera` = 2) OR
                           
                (`_idfacultad` = 2 AND `_idplan` = 5 AND `_idcarrera` = 1) OR
                (`_idfacultad` = 3 AND `_idplan` = 6 AND `_idcarrera` = 1) OR 
                (`_idfacultad` = 3 AND `_idplan` = 4 AND `_idcarrera` = 2) OR 
                (`_idfacultad` = 3 AND `_idplan` = 4 AND `_idcarrera` = 3) OR 
                (`_idfacultad` = 4 AND `_idplan` = 1 AND `_idcarrera` = 3) OR 
                (`_idfacultad` = 4 AND `_idplan` = 5 AND `_idcarrera` = 1) OR 
                (`_idfacultad` = 4 AND `_idplan` = 8 AND `_idcarrera` = 2) OR 
                (`_idfacultad` = 4 AND `_idplan` = 3 AND `_idcarrera` = 1) OR 
                (`_idfacultad` = 5 AND `_idplan` = 3 AND `_idcarrera` = 1) OR 
                (`_idfacultad` = 5 AND `_idplan` = 3 AND `_idcarrera` = 2) OR 
                (`_idfacultad` = 14 AND `_idplan` = 1 AND `_idcarrera` = 1) OR 
                (`_idfacultad` = 14 AND `_idplan` = 2 AND `_idcarrera` = 2) OR 
                (`_idfacultad` = 14 AND `_idplan` = 5 AND `_idcarrera` = 1) OR
                (`_idfacultad` = 4 AND `_idplan` = 1 AND `_idcarrera` = 4)  OR
                (`_idfacultad` = 4 AND `_idplan` = 6 AND `_idcarrera` = 1)  OR
                (`_idfacultad` = 4 AND `_idplan` = 7 AND `_idcarrera` = 1)  OR
                (`_idfacultad` = 4 AND `_idplan` = 9 AND `_idcarrera` = 1)   
            )
            AND ubicacion = 0
            and `_idfacultad` = {idfacultad}            
            """)
            print("Comisiones para Mendoza insertadas")

            # Comisiones para San Rafael
            cursor.execute(f"""
            INSERT INTO `SIU-SIUM`.mig_comisiones
            (nombre, anio_academico, periodo_lectivo_nombre, actividad_codigo, turno, cupo, 
             ubicacion, observaciones, instancia_regular, escala_nota_regular, 
             instancia_promocion, escala_nota_promocion, id, `_idfacultad`, 
             `_idplan`, `_idcarrera`, `_geo_id`, `_idmateria`)
            SELECT  
                CONCAT('SR_', LEFT(nombre, 97)) AS nombre, 
                anio_academico, 
                periodo_lectivo_nombre, 
                actividad_codigo, 
                turno, 
                cupo, 
                3 AS ubicacion, 
                observaciones, 
                instancia_regular, 
                escala_nota_regular, 
                instancia_promocion, 
                escala_nota_promocion, 
                id, 
                `_idfacultad`, 
                `_idplan`, 
                `_idcarrera`, 
                2 AS `_geo_id`, 
                `_idmateria` 
            FROM `SIU-SIUM`.mig_comisiones
            WHERE (                       
                (`_idfacultad` = 1 AND `_idplan` = 4 AND `_idcarrera` = 1) OR 
                (`_idfacultad` = 1 AND `_idplan` = 4 AND `_idcarrera` = 4) OR 
                (`_idfacultad` = 1 AND `_idplan` = 14 AND `_idcarrera` = 1) OR 

                (`_idfacultad` = 1 AND `_idplan` = 16 AND `_idcarrera` = 2) OR 

                (`_idfacultad` = 1 AND `_idplan` = 6 AND `_idcarrera` = 1) OR 
                (`_idfacultad` = 1 AND `_idplan` = 9 AND `_idcarrera` = 2) OR 
                (`_idfacultad` = 1 AND `_idplan` = 12 AND `_idcarrera` = 1) OR 
                (`_idfacultad` = 1 AND `_idplan` = 3 AND `_idcarrera` = 13) OR 
                (`_idfacultad` = 2 AND `_idplan` = 4 AND `_idcarrera` = 1) OR 
                           
                (`_idfacultad` = 2 AND `_idplan` = 5 AND `_idcarrera` = 3) OR 
                (`_idfacultad` = 2 AND `_idplan` = 5 AND `_idcarrera` = 4) OR 
                (`_idfacultad` = 2 AND `_idplan` = 5 AND `_idcarrera` = 2) OR 

                (`_idfacultad` = 2 AND `_idplan` = 12 AND `_idcarrera` = 3) OR 
                (`_idfacultad` = 2 AND `_idplan` = 12 AND `_idcarrera` = 4) OR 
                (`_idfacultad` = 2 AND `_idplan` = 12 AND `_idcarrera` = 2) OR 
                           


                (`_idfacultad` = 2 AND `_idplan` = 5 AND `_idcarrera` = 1) OR
                (`_idfacultad` = 3 AND `_idplan` = 6 AND `_idcarrera` = 1) OR 
                (`_idfacultad` = 3 AND `_idplan` = 4 AND `_idcarrera` = 2) OR 
                (`_idfacultad` = 3 AND `_idplan` = 4 AND `_idcarrera` = 3) OR 
                (`_idfacultad` = 4 AND `_idplan` = 1 AND `_idcarrera` = 3) OR 
                (`_idfacultad` = 4 AND `_idplan` = 1 AND `_idcarrera` = 4) OR 
                (`_idfacultad` = 4 AND `_idplan` = 5 AND `_idcarrera` = 1) OR 
                (`_idfacultad` = 4 AND `_idplan` = 8 AND `_idcarrera` = 2) OR              
                (`_idfacultad` = 5 AND `_idplan` = 3 AND `_idcarrera` = 1) OR 
                (`_idfacultad` = 5 AND `_idplan` = 3 AND `_idcarrera` = 2) OR              
                (`_idfacultad` = 14 AND `_idplan` = 1 AND `_idcarrera` = 1) OR 
                (`_idfacultad` = 14 AND `_idplan` = 2 AND `_idcarrera` = 2) OR 
                (`_idfacultad` = 14 AND `_idplan` = 5 AND `_idcarrera` = 1)  
            )
            AND ubicacion = 0
            and `_idfacultad` = {idfacultad}     
            """)
            print("Comisiones para San Rafael insertadas")

            # Comisiones para RC  
            cursor.execute(f"""
            INSERT INTO `SIU-SIUM`.mig_comisiones
            (nombre, anio_academico, periodo_lectivo_nombre, actividad_codigo, turno, cupo, 
             ubicacion, observaciones, instancia_regular, escala_nota_regular, 
             instancia_promocion, escala_nota_promocion, id, `_idfacultad`, 
             `_idplan`, `_idcarrera`, `_geo_id`, `_idmateria`)
            SELECT  
                CONCAT('RC_', LEFT(nombre, 97)) AS nombre, 
                anio_academico, 
                periodo_lectivo_nombre, 
                actividad_codigo, 
                turno, 
                cupo, 
                2 AS ubicacion, 
                observaciones, 
                instancia_regular, 
                escala_nota_regular, 
                instancia_promocion, 
                escala_nota_promocion, 
                id, 
                `_idfacultad`, 
                `_idplan`, 
                `_idcarrera`, 
                5 AS `_geo_id`, 
                `_idmateria` 
            FROM `SIU-SIUM`.mig_comisiones
            WHERE (
                (`_idfacultad` = 1 AND `_idplan` = 3 AND `_idcarrera` = 13) OR 
                (`_idfacultad` = 2 AND `_idplan` = 4 AND `_idcarrera` = 1) OR 
                (`_idfacultad` = 2 AND `_idplan` = 5 AND `_idcarrera` = 1) OR 

                (`_idfacultad` = 2 AND `_idplan` = 5 AND `_idcarrera` = 2) OR 
                (`_idfacultad` = 2 AND `_idplan` = 5 AND `_idcarrera` = 3) OR                                        

                (`_idfacultad` = 2 AND `_idplan` = 12 AND `_idcarrera` = 2) OR 
                (`_idfacultad` = 2 AND `_idplan` = 12 AND `_idcarrera` = 3) OR
                (`_idfacultad` = 4 AND `_idplan` = 1 AND `_idcarrera` = 3) OR 
                (`_idfacultad` = 4 AND `_idplan` = 5 AND `_idcarrera` = 1) OR 
                (`_idfacultad` = 4 AND `_idplan` = 8 AND `_idcarrera` = 2)  OR
                    (`_idfacultad` = 4 AND `_idplan` = 1 AND `_idcarrera` = 4)  OR
                    (`_idfacultad` = 4 AND `_idplan` = 6 AND `_idcarrera` = 1)  OR
                    (`_idfacultad` = 4 AND `_idplan` = 7 AND `_idcarrera` = 1)  OR
                    (`_idfacultad` = 4 AND `_idplan` = 9 AND `_idcarrera` = 1)  OR
                             (`_idfacultad` = 3 AND `_idplan` = 7 AND `_idcarrera` = 1) 
            )
            AND ubicacion = 0
            and `_idfacultad` = {idfacultad}     
            """)
            print("Comisiones para RC insertadas")


            # Comisiones para SJ  
            cursor.execute(f"""
            INSERT INTO `SIU-SIUM`.mig_comisiones
            (nombre, anio_academico, periodo_lectivo_nombre, actividad_codigo, turno, cupo, 
             ubicacion, observaciones, instancia_regular, escala_nota_regular, 
             instancia_promocion, escala_nota_promocion, id, `_idfacultad`, 
             `_idplan`, `_idcarrera`, `_geo_id`, `_idmateria`)
             SELECT  
                CONCAT('SJ_', LEFT(nombre, 97)) AS nombre, 
                anio_academico, 
                periodo_lectivo_nombre, 
                actividad_codigo, 
                turno, 
                cupo, 
                5 AS ubicacion, 
                observaciones, 
                instancia_regular, 
                escala_nota_regular, 
                instancia_promocion, 
                escala_nota_promocion, 
                id, 
                `_idfacultad`, 
                `_idplan`, 
                `_idcarrera`, 
                3 AS `_geo_id`, 
                `_idmateria` 
            FROM `SIU-SIUM`.mig_comisiones
            WHERE (
                (`_idfacultad` = 1 AND `_idplan` = 3 AND `_idcarrera` = 12) OR 
                (`_idfacultad` = 1 AND `_idplan` = 3 AND `_idcarrera` = 13) 
            )
            AND ubicacion = 0
            and `_idfacultad` = {idfacultad}     
            """)
            print("Comisiones para SJ insertadas")



                # Comisiones para CIPOLLETTI  
            cursor.execute(f"""
            INSERT INTO `SIU-SIUM`.mig_comisiones
            (nombre, anio_academico, periodo_lectivo_nombre, actividad_codigo, turno, cupo, 
             ubicacion, observaciones, instancia_regular, escala_nota_regular, 
             instancia_promocion, escala_nota_promocion, id, `_idfacultad`, 
             `_idplan`, `_idcarrera`, `_geo_id`, `_idmateria`)
             SELECT  
                CONCAT('CP_', LEFT(nombre, 97)) AS nombre, 
                anio_academico, 
                periodo_lectivo_nombre, 
                actividad_codigo, 
                turno, 
                cupo, 
                4 AS ubicacion, 
                observaciones, 
                instancia_regular, 
                escala_nota_regular, 
                instancia_promocion, 
                escala_nota_promocion, 
                id, 
                `_idfacultad`, 
                `_idplan`, 
                `_idcarrera`, 
                6 AS `_geo_id`, 
                `_idmateria` 
            FROM `SIU-SIUM`.mig_comisiones
            WHERE (
                    (`_idfacultad` = 4 AND `_idplan` = 1 AND `_idcarrera` = 3) OR 
                    (`_idfacultad` = 4 AND `_idplan` = 5 AND `_idcarrera` = 1) OR 
                    (`_idfacultad` = 4 AND `_idplan` = 8 AND `_idcarrera` = 2) OR
                    (`_idfacultad` = 4 AND `_idplan` = 1 AND `_idcarrera` = 3) OR 
                    (`_idfacultad` = 4 AND `_idplan` = 5 AND `_idcarrera` = 1) OR 
                    (`_idfacultad` = 4 AND `_idplan` = 8 AND `_idcarrera` = 2) OR 
                    (`_idfacultad` = 4 AND `_idplan` = 3 AND `_idcarrera` = 1) OR 
                    (`_idfacultad` = 4 AND `_idplan` = 1 AND `_idcarrera` = 3) OR 
                    (`_idfacultad` = 4 AND `_idplan` = 1 AND `_idcarrera` = 4) OR 
                    (`_idfacultad` = 4 AND `_idplan` = 5 AND `_idcarrera` = 1) OR 
                    (`_idfacultad` = 4 AND `_idplan` = 8 AND `_idcarrera` = 2)   
            )
            AND ubicacion = 0
            and `_idfacultad` = {idfacultad}     
            """)
            print("Comisiones para CP insertadas")

            # Eliminar comisiones con ubicación 0 (originales)
            cursor.execute(f"DELETE FROM `SIU-SIUM`.mig_comisiones WHERE ubicacion = 0  and `_idfacultad` = {idfacultad}     ")
            print("Comisiones originales eliminadas")

            # Actualizar código de plan
            cursor.execute(f"""
            UPDATE `SIU-SIUM`.mig_comisiones
            SET `_codigo_plan` = SUBSTRING_INDEX(actividad_codigo, '-', 1)
            WHERE actividad_codigo LIKE '%-%'
            and `_idfacultad` = {idfacultad}     
            """)
            print("Códigos de plan actualizados")

            conexion.commit()
            print("Proceso de inserción de comisiones para sedes completado")
            
    except Error as e:
        print(f"Error al insertar comisiones para sedes: {e}")
        conexion.rollback()

# Ejecutar las funciones
if __name__ == "__main__":
    try:
        # Procesar cada facultad
        for facultad, datos in FACULTADES.items():
            print(f"Procesando facultad {facultad} , valor se migra {datos['migrar']}")
            if datos['migrar']:
                # Limpiar tabla antes de insertar
                limpiar_comisiones(conexion,datos['idfacultad'])
                
                # Insertar comisiones por facultad
                insertar_comisiones_facultades(conexion,facultad)
                
                # Insertar comisiones para sedes regionales
                insertar_comisiones_sedes(conexion,datos['idfacultad'])
    finally:
        if conexion.open:
            conexion.close()
            print("Conexión cerrada")






