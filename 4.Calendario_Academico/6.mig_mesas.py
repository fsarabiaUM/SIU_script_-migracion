# -*- coding: utf-8 -*-
import pymysql
from pymysql import Error

# Configuración de conexión
conexion = pymysql.connect(
    host='tales.um.edu.ar',
    user='root',
    password='qmzp1029',
    database='SIU-SIUM',
    charset='utf8mb4',
    cursorclass=pymysql.cursors.DictCursor
)

# Diccionario de facultades con sus códigos y parámetros para la escala
FACULTADES = {
    'fiadm': {'procesar':False, 'nombre': 'Facultad de Ingeniería', 'id': 1, 'fecha_corte_antes': '2012-09-14', 'escala_antes': 138 , 'escala_despues': 108},
    'fceadm': {'procesar': False, 'nombre': 'Facultad de Ciencias Económicas', 'id': 5, 'fecha_corte_antes': '2014-10-29', 'escala_antes': 138, 'escala_despues': 108},
    'fcjsadm': {'procesar':False, 'nombre': 'Facultad de Ciencias Jurídicas y Sociales', 'id': 3, 'fecha_corte_antes': '2014-10-31', 'escala_antes': 138, 'escala_despues': 108},
    'fauadm': {'procesar':False, 'nombre': 'Facultad de Arquitectura y Urbanismo', 'id': 2, 'escala_unica': 108},
    'fcmadm': {'procesar':True, 'nombre': 'Facultad de Ciencias Médicas', 'id': 14, 'fecha_corte_antes': '2012-03-31', 'escala_antes': 138, 'escala_despues': 108},
    'fcsadm': {'procesar':False, 'nombre': 'Facultad de Ciencias de la Salud', 'id': 4, 'fecha_corte_antes': '2012-03-31', 'escala_antes': 138, 'escala_despues': 108}
}

def limpiar_tabla_mesas(conexion,facultad_id):
    """Vacía la tabla mig_mesas antes de insertar nuevos datos"""
    try:
        with conexion.cursor() as cursor:
            cursor.execute(f"delete from  `SIU-SIUM`.`mig_mesas` where _idfacultad = {facultad_id} ")
            conexion.commit()
            print("Tabla mig_mesas limpiada correctamente")
    except Error as e:
        print(f"Error al limpiar la tabla mig_mesas: {e}")
        conexion.rollback()

def generar_consulta_insertar_mesas(facultad_id):
    """Genera la consulta SQL para insertar mesas de examen según facultad"""
    return f"""
    INSERT INTO `SIU-SIUM`.`mig_mesas` (
        nombre,
        turno_examen_nombre,
        anio_academico,
        actividad_codigo,
        ubicacion,
        tipo_de_mesa,
        escala_nota,
        observaciones,
        modalidad,
        _idfacultad,
        _geo_id,
        _fecha,
        _nombre,
        _turno_examen_nombre
    )
    select
	mesa_examen_nombre as nombre ,
	turno_examen_nombre ,
	anio_academico ,
	actividad_codigo ,
	(SELECT u.id_siu FROM ubicaciones u WHERE u.id_sium = a._geo_id) AS ubicacion,
	3 as tipo_de_mesa,
	-100 AS escala_nota, -- se actualizará luego
	'' as observaciones,
	'P' as modalidad,
	a._idfacultad,
        a._geo_id,
        a.fecha,
        a.mesa_examen_nombre,
        a.turno_examen_nombre
from
	`SIU-SIUM`.mig_actas_examen a
where
	a.`_idfacultad` = {facultad_id}
	and a.`_cal_equivalencia` = 0
GROUP BY a.mesa_examen_nombre  , a.turno_examen_nombre   , a.anio_academico , a.actividad_codigo  , a._geo_id , a.fecha, a._idfacultad
    """

def actualizar_escala_mesas(conexion, facultad_data):
    """Actualiza la escala_nota según la facultad y fecha corte"""
    try:
        with conexion.cursor() as cursor:
            id_facultad = facultad_data['id']
            if 'escala_unica' in facultad_data:
                # Escala única sin fecha corte
                sql_update = f"""
                    UPDATE `SIU-SIUM`.mig_mesas
                    SET escala_nota = {facultad_data['escala_unica']}
                    WHERE _idfacultad = {id_facultad}
                """
                cursor.execute(sql_update)
                print(f"Escala única aplicada para facultad {facultad_data['nombre']}")
            else:
                fecha_corte = facultad_data['fecha_corte_antes']
                escala_antes = facultad_data['escala_antes']
                escala_despues = facultad_data['escala_despues']

                sql_update_antes = f"""
                    UPDATE `SIU-SIUM`.mig_mesas
                    SET escala_nota = {escala_antes}
                    WHERE _idfacultad = {id_facultad} AND _fecha <= '{fecha_corte}'
                """
                sql_update_despues = f"""
                    UPDATE `SIU-SIUM`.mig_mesas
                    SET escala_nota = {escala_despues}
                    WHERE _idfacultad = {id_facultad} AND _fecha >= DATE_ADD('{fecha_corte}', INTERVAL 1 DAY)
                """
                cursor.execute(sql_update_antes)
                cursor.execute(sql_update_despues)
                print(f"Escalas aplicadas para facultad {facultad_data['nombre']} con fecha corte {fecha_corte}")
            conexion.commit()
    except Error as e:
        print(f"Error actualizando escala para facultad {facultad_data['nombre']}: {e}")
        conexion.rollback()

def insertar_mesas_facultades(conexion):
    """Inserta mesas y actualiza escalas para todas las facultades"""
    try:
        
        with conexion.cursor() as cursor:
            for facultad_key, facultad_data in FACULTADES.items():
                try:
                    if facultad_data['procesar']:
                        limpiar_tabla_mesas(conexion,facultad_data['id'])
                        sql_insert = generar_consulta_insertar_mesas(facultad_data['id'])
                        cursor.execute(sql_insert)
                        print(f"Mesas insertadas para {facultad_data['nombre']} ({facultad_key})")
                        conexion.commit()
                    else:
                        print(f"{facultad_data['nombre']} marcado como no se procesa")
                except Error as e:
                    print(f"Error insertando mesas para {facultad_key}: {e}")
                    conexion.rollback()
                # Actualizar escalas después de insertar
                actualizar_escala_mesas(conexion, facultad_data)
        print("Proceso de inserción y actualización de mesas completado")
    except Error as e:
        print(f"Error general en inserción de mesas: {e}")
        conexion.rollback()

if __name__ == "__main__":
    try:
        insertar_mesas_facultades(conexion)
    finally:
        if conexion.open:
            conexion.close()
            print("Conexión cerrada")






# select
# 	nombre,
# 	turno_examen_nombre,
# 	anio_academico,
# 	actividad_codigo,
# 	ubicacion,
# 	tipo_de_mesa,
# 	escala_nota,
# 	observaciones,
# 	modalidad,
# 	_idfacultad,
# 	_idlectivo,
# 	_idllamado,
# 	_id,
# 	_geo_id,
# 	_fecha,
# 	_nombre,
# 	_turno_examen_nombre,
# 	plan,
# 	idmateria
# from
# 	mig_mesas
# 	where _idfacultad  = 1