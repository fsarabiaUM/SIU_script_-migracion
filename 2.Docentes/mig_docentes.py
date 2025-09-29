# -*- coding: utf-8 -*-
import pymysql
from pymysql import Error

conexion = pymysql.connect(
    host='tales.um.edu.ar',
    user='root',
    password='qmzp1029',
    database='fcsadm',
    charset='utf8mb4',
    cursorclass=pymysql.cursors.DictCursor
)

FACULTADES = {
    'fiadm': 1,
    'fceadm': 5,
    'fcjsadm': 3,
    'fauadm': 2,
    'fcsadm': 4,
    'fcmadm': 14
}

def quitarDuplicados(conexion):
    try:
        if conexion.open:
            with conexion.cursor() as cursor:
                # Eliminar registros duplicados
                sql = """
                DELETE FROM `SIU-SIUM`.`mig_docentes`
                WHERE (pais_documento, tipo_documento, nro_documento) IN (
                    SELECT pais_documento, tipo_documento, nro_documento
                    FROM `SIU-SIUM`.`CARGADOS_mig_docentes` 
                    WHERE carga = 1
                );
                """
                cursor.execute(sql)
                
                # Eliminar registros sin apellido
                sql = "DELETE FROM `SIU-SIUM`.`mig_docentes` WHERE apellido IS NULL"
                cursor.execute(sql)
                
                  # Eliminar registros sin apellido
                sql = "update `SIU-SIUM`.mig_docentes set email = null where rtrim(ltrim(email)) = ''"
                cursor.execute(sql)    

                sql = "update  `SIU-SIUM`.mig_docentes  set  email = concat(tipo_documento,'_',nro_documento,'@um.edu.ar')  where email  is null "
                cursor.execute(sql)
                
                conexion.commit()
            print("Datos limpiados en la tabla mig_docentes")

    except Error as e:
        print(f"Error al limpiar datos: {e}")
        conexion.rollback()

def insertar(conexion):
    try:
        if conexion.open:
            with conexion.cursor() as cursor:
                 
                sql = """
                CREATE TABLE IF NOT EXISTS `SIU-SIUM`.`mig_docentes` (
                    pais_documento SMALLINT,
                    tipo_documento SMALLINT,
                    nro_documento VARCHAR(15),
                    cuit_cuil VARCHAR(15),
                    apellido VARCHAR(60),
                    nombres VARCHAR(60),
                    docente_legajo VARCHAR(15),
                    docente_estado CHAR(1),
                    usuario VARCHAR(60),
                    clave VARCHAR(255),
                    sexo CHAR(1),
                    fecha_nacimiento DATE,
                    localidad_nacimiento INTEGER,
                    localidad_nacim_nombre VARCHAR(100),
                    partido_nacim_nombre VARCHAR(100),
                    provincia_nacim_nombre VARCHAR(100),
                    nacionalidad SMALLINT,
                    fecha_ingreso_pais DATE,
                    pais_origen INTEGER,
                    email VARCHAR(100),
                    celular_compania SMALLINT,
                    telefono_codigo_area_cel VARCHAR(6),
                    telefono_numero_cel VARCHAR(20),
                    telefono_codigo_area_fijo VARCHAR(6),
                    telefono_numero_fijo VARCHAR(20),
                    localidad INTEGER,
                    localidad_nombre VARCHAR(100),
                    partido_nombre VARCHAR(100),
                    provincia_nombre VARCHAR(100),
                    codigo_postal VARCHAR(15),
                    barrio VARCHAR(60),
                    calle VARCHAR(50),
                    numero VARCHAR(10),
                    piso VARCHAR(3),
                    departamento VARCHAR(5),
                    unidad VARCHAR(5),
                    PRIMARY KEY (pais_documento,tipo_documento, nro_documento)
                );
                """
                cursor.execute(sql)
                
                 
                cursor.execute("DELETE FROM `SIU-SIUM`.`mig_docentes`")
                
                # Plantilla SQL para inserción
                plantilla_sql = """
                INSERT IGNORE INTO `SIU-SIUM`.`mig_docentes` (
                    pais_documento, tipo_documento, nro_documento, cuit_cuil, apellido, nombres,
                    docente_legajo, docente_estado, usuario, clave, sexo, fecha_nacimiento,
                    localidad_nacimiento, localidad_nacim_nombre, partido_nacim_nombre, provincia_nacim_nombre,
                    nacionalidad, fecha_ingreso_pais, pais_origen, email, celular_compania,
                    telefono_codigo_area_cel, telefono_numero_cel, telefono_codigo_area_fijo, telefono_numero_fijo,
                    localidad, localidad_nombre, partido_nombre, provincia_nombre, codigo_postal,
                    barrio, calle, numero, piso, departamento, unidad,idfacultad
                )
                SELECT 
                    '54' AS pais_documento,
                    CASE p.idtipodoc
                        WHEN 1 THEN 0
                        WHEN 2 THEN 19
                        WHEN 3 THEN 18
                        WHEN 4 THEN 90
                        WHEN 5 THEN 2
                        WHEN 6 THEN 0
                        WHEN 7 THEN 20
                        WHEN 8 THEN 90
                        ELSE 0
                    END AS tipo_documento, 
                    p.IDDocumento AS nro_documento,
                    '' AS cuit_cuil,
                    per.Apellido AS apellidos,
                    per.Nombre AS nombres,
                    p.IDDocumento AS docente_legajo,
                    'A' AS docente_estado,
                    '' AS usuario,
                    '' AS clave,
                    IFNULL(per.Sexo, 'F') AS sexo,
                    IFNULL( 
                        (SELECT fecha 
                        FROM {facultad}.nacimiento n 
                        WHERE n.iddocumento = p.IDDocumento 
                        AND n.idtipodoc = p.IDTipoDoc 
                        LIMIT 1), 
                        '1901-01-01') AS fecha_nacimiento,
                    '' AS localidad_nacimiento,
                    '' AS localidad_nacim_nombre,
                    '' AS partido_nacim_nombre,
                    '' AS provincia_nacim_nombre,
                    1 AS nacionalidad,
                    '' AS fecha_ingreso_pais,
                    '' AS pais_origen,
                    (SELECT mail_institucional FROM tesium.domicilio WHERE Dom_Per_ID = p.iddocumento LIMIT 1) AS email,
                    '' AS celular_compania,
                    '' AS telefono_codigo_area_cel,
                    '' AS telefono_numero_cel,
                    '' AS telefono_codigo_area_fijo,
                    '' AS telefono_numero_fijo,
                    '' AS localidad,
                    '' AS localidad_nombre,
                    '' AS partido_nombre,
                    '' AS provincia_nombre,
                    '' AS codigo_postal,
                    '' AS barrio,
                    '' AS calle,
                    '' AS numero,
                    '' AS piso,
                    '' AS departamento,
                    '' AS unidad,
                   {idfacultad} AS idfacultad
                FROM {facultad}.profesor p
                LEFT JOIN {facultad}.persona per
                    ON p.iddocumento = per.iddocumento
                    AND p.idtipodoc = per.idtipodoc
                  WHERE p.Pro_Baja IS NULL  ;
                """
                
              
                # Ejecutar inserción para cada facultad
                for facultad, idfacultad in FACULTADES.items():
                    try:
                        sql_final = plantilla_sql.format(facultad=facultad, idfacultad=idfacultad)
                        cursor.execute(sql_final)
                        print(f"Datos insertados desde {facultad} (ID: {idfacultad})")
                    except Error as e:
                        print(f"Error en {facultad}: {e}")
                        continue
                
                conexion.commit()
            print("Proceso de inserción completado")

    except Error as e:
        print(f"Error general en inserción: {e}")
        conexion.rollback()

# Ejecutar las funciones
insertar(conexion)
quitarDuplicados(conexion)

# Cerrar conexión
if conexion.open:
    conexion.close()
    print("Conexión cerrada")