# -*- coding: utf-8 -*-
import pymysql
from pymysql import Error

def configurar_conexion():
    """Configura y retorna la conexión a la base de datos"""
    try:
        conexion = pymysql.connect(
            host='tales.um.edu.ar',
            user='root',
            password='qmzp1029',
            database='fcsadm',
            charset='utf8mb4',
            cursorclass=pymysql.cursors.DictCursor
        )
        return conexion
    except Error as e:
        print(f"Error al conectar a la base de datos: {e}")
        return None

def limpiar_tabla(conexion,id_facultad):
    """Vacía la tabla mig_llamados_mesa"""
    try:
        with conexion.cursor() as cursor:
            cursor.execute(f"delete from `SIU-SIUM`.`mig_llamados_mesa` where _idfacultad = {id_facultad}")
            conexion.commit()
            print(f"Tabla mig_llamados_mesa limpiada correctamente para idfacultad {id_facultad}")
            return True
    except Error as e:
        print(f"Error al limpiar la tabla para idfacultad {id_facultad}: {e}")
        conexion.rollback()
        return False

def obtener_consulta_por_facultad(id_facultad):
    """Genera la consulta SQL para una facultad específica"""
    return f"""
    INSERT INTO `SIU-SIUM`.`mig_llamados_mesa` (
        turno_examen_nombre, anio_academico, llamado_nombre, mesa_examen_nombre,
        actividad_codigo, fecha, hora_inicio, hora_fin, espacio,
        legajo_pre, legajo_voc, legajo_sup, _idfacultad,
        _idlectivo, _idllamado, _geo_id, idmateria, _idplan
    )
    select
	turno_examen_nombre,
	anio_academico ,
	llamado_nombre ,
	mesa_examen_nombre ,
	actividad_codigo ,
	fecha,
	'08:00' as hora_inicio,
	'22:00' as hora_fin,
	null as espacio,
	'' as legajo_pre,
	'' as legajo_voc,
	'' as legajo_sup,
	 _idfacultad,
	_idlectivo,
	_idllamado,
	_geo_id,
	a._idmateria ,
	_idplan
from
	`SIU-SIUM`.mig_actas_examen a
where
	a.`_idfacultad` = {id_facultad}
	and a.`_cal_equivalencia` = 0
group by
	a.llamado_nombre,
	a.mesa_examen_nombre
    """

def insertar_datos_llamados_mesa(conexion):
    """Inserta los datos de llamados a mesa para todas las facultades"""
    # Diccionario de facultades con sus IDs
    # FACULTADES = {
    #     'fiadm': 1,
    #     'fceadm': 5,
    #     'fcjsadm': 3,
    #     'fauadm': 2,
    #     'fcsadm': 4,
    #     'fcmadm': 14
    # }
    FACULTADES = {
          'fceadm': 5       
    }

    try:
        with conexion.cursor() as cursor:
            for facultad, id_facultad in FACULTADES.items():
                try:
                    limpiar_tabla(conexion,id_facultad)
                    consulta = obtener_consulta_por_facultad(id_facultad)
                    cursor.execute(consulta)
                    print(f"Datos insertados para {facultad} (ID: {id_facultad}) - Filas afectadas: {cursor.rowcount}")
                except Error as e:
                    print(f"Error al insertar datos para {facultad}: {e}")
                    continue
            
            conexion.commit()
            print("Proceso de inserción completado exitosamente")
            return True
    except Error as e:
        print(f"Error general durante la inserción: {e}")
        conexion.rollback()
        return False

def main():
    """Función principal del script"""
    conexion = None
    try:
        # 1. Establecer conexión
        conexion = configurar_conexion()
        if not conexion:
            return

        # 2. Insertar datos
        insertar_datos_llamados_mesa(conexion)
        
    finally:
        # 3. Cerrar conexión
        if conexion and conexion.open:
            conexion.close()
            print("Conexión cerrada")

if __name__ == "__main__":
    main()




#     select
# 	a.turno_examen_nombre,
# 	a.anio_academico,
# 	a.llamado_nombre,
# 	a.mesa_examen_nombre,
# 	a.actividad_codigo,
# 	DATE_FORMAT(a.fecha, '%d/%m/%Y') as fecha,
# 	a.hora_inicio,
# 	a.hora_fin,
# 	a.espacio,
# 	a.legajo_pre,
# 	a.legajo_voc,
# 	a.legajo_sup,
# 	a._idfacultad,
# 	a._idlectivo,
# 	a._idllamado,
# 	a._id,
# 	a._geo_id,
# 	a.idmateria,
# 	a._idplan
# from
# 	mig_llamados_mesa a
# where
# 	a._idfacultad = 1