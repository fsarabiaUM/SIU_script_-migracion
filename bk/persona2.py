# -*- coding: utf-8 -*-
import csv
import pymysql
from pymysql import Error

 
 
conexion = pymysql.connect(
    host='tales.um.edu.ar',
   user='usuarioDB',
    password='claveDB',
    database='fcsadm',
    charset='utf8mb4',
    cursorclass=pymysql.cursors.DictCursor
)


def limpiarTablas(conexion):
    try:
        if conexion.open:
            cursor = conexion.cursor()
            
            # Eliminar todos los registros de la tabla _tmp_mig_personas2
            cursor.execute("DELETE FROM `SIU-SIUM`._tmp_mig_personas2")
            conexion.commit()
            
            # Eliminar todos los registros de la tabla mig_personas
            cursor.execute("DELETE FROM `SIU-SIUM`.mig_personas2")
            conexion.commit()
            
            print("Registros eliminados de las tablas _tmp_mig_personas2 y mig_personas2.")
    
    except pymysql.Error as e:
        print(f"Error al limpiar las tablas: {e}")

def correccionDatos():
    try:
        if conexion.open:
            cursor = conexion.cursor()
            sql ="update  `SIU-SIUM`.mig_personas2 set pais_origen = nacionalidad where nacionalidad <> 54" 
            cursor.execute(sql)
            conexion.commit()


            sql ="update  `SIU-SIUM`.mig_personas2 set nacionalidad = 2 where nacionalidad <> 54" 
            cursor.execute(sql)
            conexion.commit()


            sql ="update  `SIU-SIUM`.mig_personas2 set nacionalidad = 1 where nacionalidad = 54" 
            cursor.execute(sql)
            conexion.commit()



            sql ="""
            update `SIU-SIUM`.mig_personas2 set email = (select ltrim(rtrim(mail_institucional)) from tesium.domicilio where Dom_Per_ID = mig_personas2.nro_documento and Dom_Doc_ID = 1 and not mail_institucional is null limit 1)  
            where email is null
            or ltrim(rtrim(email)) = ''
            and mig_personas2.tipo_documento = 0
            """
            cursor.execute(sql)
            conexion.commit()


            sql ="""
            update `SIU-SIUM`.mig_personas2 set email = (select ltrim(rtrim(dom_e_mail)) from tesium.domicilio where Dom_Per_ID = mig_personas2.nro_documento and Dom_Doc_ID = 1 and not mail_institucional is null limit 1)  
            where email is null
            or ltrim(rtrim(email)) = ''
            and mig_personas2.tipo_documento = 0
            """
            cursor.execute(sql)
            conexion.commit()


            sql ="""
                update `SIU-SIUM`.mig_personas2 set email = (select ltrim(rtrim(mail_institucional)) from tesium.domicilio where Dom_Per_ID = mig_personas2.nro_documento  and not mail_institucional is null limit 1)  
                where email is null
                or ltrim(rtrim(email)) = ''
                and mig_personas2.tipo_documento = 0
            """
            cursor.execute(sql)
            conexion.commit()


            sql ="""
                update `SIU-SIUM`.mig_personas2 set email = (select ltrim(rtrim(dom_e_mail)) from tesium.domicilio where Dom_Per_ID = mig_personas2.nro_documento and not mail_institucional is null limit 1)  
                where email is null
                or ltrim(rtrim(email)) = ''
                and mig_personas2.tipo_documento = 0

            """
            cursor.execute(sql)
            conexion.commit()

            sql ="update `SIU-SIUM`.mig_personas2 set sexo = 'F' where sexo = 'f'" 
            cursor.execute(sql)
            conexion.commit()




    except Error as e:
        print(f"Error al consultar o insertar datos en la base de datos: {e}")


def consultar_insertar(conexion, idfacultad, dbfacultad):
    try:
        if conexion.open:
            cursor = conexion.cursor()
            # Realizar la consulta
           
            sql2=f"""
                INSERT IGNORE INTO `SIU-SIUM`._tmp_mig_personas2 (tipo_documento, nro_documento, idfacultad, facultad)
                select  tipo_documento , nro_documento , 6, 'tesium' from `SIU-SIUM`.personas_cargadas 
            """ 
             
            cursor.execute(sql2)

            conexion.commit()



            sql1=  f"""
                    INSERT IGNORE INTO `SIU-SIUM`.mig_personas2 (apellido, nombres, sexo, fecha_nacimiento, nacionalidad, pais_documento, tipo_documento, nro_documento,   es_colegio_extranjero )
                    select 
                    p.Per_Apellido as apellido,
                    p.Per_Nombre  as nombres,
                    p.Per_Sexo  as sexo,
                    COALESCE ( (select nci_fecha from tesium.nacimiento where  nacimiento.nci_per_id  = pf.nro_doc   and  nacimiento.nci_doc_id = p.Per_Doc_ID  limit 1) ,'1901-01-01') AS fecha_nacimiento,
                    '54' AS nacionalidad,
                    '54' AS pais_documento,
                    pf.tipo_doc ,
                    pf.nro_doc ,
                    'N'
                    from `SIU-SIUM`.`_persona_falta_cargar` pf inner join tesium.persona p  on pf.nro_doc  = p.Per_ID  and p.Per_Doc_ID  = 1  where pf.tipo_doc  = 0
                """
             
            cursor.execute(sql1)
            conexion.commit()

            sql1=  f"""

                    INSERT IGNORE INTO `SIU-SIUM`.mig_personas2 (apellido, nombres, sexo, fecha_nacimiento, nacionalidad, pais_documento, tipo_documento, nro_documento,   es_colegio_extranjero )
                    
                    select 
                    p.Per_Apellido as apellido,
                    p.Per_Nombre  as nombres,
                    p.Per_Sexo  as sexo,
                    COALESCE ( (select nci_fecha from tesium.nacimiento where  nacimiento.nci_per_id  = pf.nro_doc   and  nacimiento.nci_doc_id = p.Per_Doc_ID  limit 1) ,'1901-01-01') AS fecha_nacimiento,
                    '54' AS nacionalidad,
                    '54' AS pais_documento,
                    pf.tipo_doc ,
                    pf.nro_doc ,
                    'N'
                    from `SIU-SIUM`.`_persona_falta_cargar` pf inner join tesium.persona p  on pf.nro_doc  = p.Per_ID  and p.Per_Doc_ID  <> 1  where pf.tipo_doc  <> 0
                """
             
            cursor.execute(sql1)
            conexion.commit()


            sql1=  "update `SIU-SIUM`.mig_personas2 set sexo = 'F'  where  not sexo  in ('F','M') "
                      
            cursor.execute(sql1)
            conexion.commit()
           
            sql1 = "UPDATE `SIU-SIUM`.mig_personas2 SET apellido = REPLACE(apellido, ',', '') WHERE apellido LIKE '%,%';"
            cursor.execute(sql1)
            conexion.commit()
            sql1 = "UPDATE `SIU-SIUM`.mig_personas2 SET nombres = REPLACE(nombres, ',', '') WHERE nombres LIKE '%,%';"
            cursor.execute(sql1)
            conexion.commit()

            sql1 = "UPDATE `SIU-SIUM`.mig_personas2 SET fecha_nacimiento = '1901-01-01' WHERE year(fecha_nacimiento) >= 2008;"
            cursor.execute(sql1)
            conexion.commit()

            sql1 = "UPDATE `SIU-SIUM`.mig_personas2 SET usuario   = nro_documento ;"
            cursor.execute(sql1)
            conexion.commit()

           
            
            
        print("Datos insertados en la tabla mig_personas2")

    except Error as e:
        print(f"Error al consultar o insertar datos en la base de datos: {e}")


limpiarTablas(conexion)
 
consultar_insertar(conexion, 6,"tesium")

correccionDatos()