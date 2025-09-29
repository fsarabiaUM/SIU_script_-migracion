# -*- coding: utf-8 -*-
import csv
import pymysql
from pymysql import Error

facultad_dict = {
    "fiadm": 1,
    "fceadm": 5,
    "fcjsadm": 2,
    "fauadm": 3,
    "fcsadm": 4,
    "fcmadm": 14
}
 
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
            
            # Eliminar todos los registros de la tabla _tmp_mig_personas
            cursor.execute("DELETE FROM `SIU-SIUM`._tmp_mig_personas")
            conexion.commit()
            
            # Eliminar todos los registros de la tabla mig_personas
            cursor.execute("DELETE FROM `SIU-SIUM`.mig_personas")
            conexion.commit()
            
            print("Registros eliminados de las tablas _tmp_mig_personas y mig_personas.")
    
    except pymysql.Error as e:
        print(f"Error al limpiar las tablas: {e}")

def correccionDatos():
    try:
        if conexion.open:
            cursor = conexion.cursor()
            sql ="update  `SIU-SIUM`.mig_personas set pais_origen = nacionalidad where nacionalidad <> 54" 
            cursor.execute(sql)
            conexion.commit()


            sql ="update  `SIU-SIUM`.mig_personas set nacionalidad = 2 where nacionalidad <> 54" 
            cursor.execute(sql)
            conexion.commit()


            sql ="update  `SIU-SIUM`.mig_personas set nacionalidad = 1 where nacionalidad = 54" 
            cursor.execute(sql)
            conexion.commit()



            sql ="""
            update `SIU-SIUM`.mig_personas set email = (select ltrim(rtrim(mail_institucional)) from tesium.domicilio where Dom_Per_ID = mig_personas.nro_documento and Dom_Doc_ID = 1 and not mail_institucional is null limit 1)  
            where email is null
            or ltrim(rtrim(email)) = ''
            and mig_personas.tipo_documento = 0
            """
            cursor.execute(sql)
            conexion.commit()


            sql ="""
            update `SIU-SIUM`.mig_personas set email = (select ltrim(rtrim(dom_e_mail)) from tesium.domicilio where Dom_Per_ID = mig_personas.nro_documento and Dom_Doc_ID = 1 and not mail_institucional is null limit 1)  
            where email is null
            or ltrim(rtrim(email)) = ''
            and mig_personas.tipo_documento = 0
            """
            cursor.execute(sql)
            conexion.commit()


            sql ="""
                update `SIU-SIUM`.mig_personas set email = (select ltrim(rtrim(mail_institucional)) from tesium.domicilio where Dom_Per_ID = mig_personas.nro_documento  and not mail_institucional is null limit 1)  
                where email is null
                or ltrim(rtrim(email)) = ''
                and mig_personas.tipo_documento = 0
            """
            cursor.execute(sql)
            conexion.commit()


            sql ="""
                update `SIU-SIUM`.mig_personas set email = (select ltrim(rtrim(dom_e_mail)) from tesium.domicilio where Dom_Per_ID = mig_personas.nro_documento and not mail_institucional is null limit 1)  
                where email is null
                or ltrim(rtrim(email)) = ''
                and mig_personas.tipo_documento = 0

            """
            cursor.execute(sql)
            conexion.commit()

            sql ="update `SIU-SIUM`.mig_personas set sexo = 'F' where sexo = 'f'" 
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
                INSERT IGNORE INTO `SIU-SIUM`._tmp_mig_personas (tipo_documento, nro_documento, idfacultad, facultad)
                SELECT

                tabla_persona.tipo_documento,
                tabla_persona.nro_documento,
                {idfacultad} as idfacultad,
                '{dbfacultad}' as facultad

                from 
                (SELECT
                doc.id_siu AS tipo_documento,
                persona.IDDocumento AS nro_documento
                FROM
                {dbfacultad}.inscripcion
                INNER JOIN {dbfacultad}.aluleg ON inscripcion.IDFacultad = aluleg.IDFacultad AND inscripcion.IDDocumento = aluleg.IDDocumento AND inscripcion.IDTipoDoc = aluleg.IDTipoDoc
                INNER JOIN {dbfacultad}.persona ON inscripcion.IDDocumento = persona.IDDocumento AND inscripcion.IDTipoDoc = persona.IDTipoDoc
                LEFT JOIN `SIU-SIUM`.documento doc ON persona.IDTipoDoc = doc.id_sium       
                WHERE
                inscripcion.iddocumento   in (
45876029
,37001109
,42795147
,45723449
,13117787
,45257272
,43213631
,43638059
,42863084
,45360361
,43918659
,15564
,60365844
,13118593
,39081682
,94776276
,63883106
,12625968
,11848226
,10993454
,2388477
,2309718
,917161
,388800
,17826838
,13113547
,13113204
,9334878
,470195
,171344
,80905
,902651
,829039
,992024)
                AND inscripcion.idfacultad = (SELECT idfacultad FROM {dbfacultad}.facultad LIMIT 1) 
                ) as tabla_persona
                left join `SIU-SIUM`.mig_personas on 
                tabla_persona.tipo_documento = mig_personas.tipo_documento 
                and tabla_persona.nro_documento = mig_personas.nro_documento 
                where mig_personas.nro_documento  is null

            """ 
             
            cursor.execute(sql2)

            conexion.commit()



            sql1=  f"""
                    INSERT IGNORE INTO `SIU-SIUM`.mig_personas (apellido, nombres, sexo, fecha_nacimiento, nacionalidad, pais_documento, tipo_documento, nro_documento,   es_colegio_extranjero )
                    select  tabla_persona.* from 
                    (SELECT
                    persona.Apellido as apellido,
                    persona.nombre as nombres,
                    persona.Sexo as sexo,
                    COALESCE ( (select fecha from {dbfacultad}.nacimiento where Nci_Fac_ID = inscripcion.idfacultad  and nacimiento.iddocumento  = inscripcion.iddocumento  and  nacimiento.IDTipoDoc = inscripcion.IDTipoDoc  limit 1) ,'1901-01-01') AS fecha_nacimiento,
                    COALESCE( (select Nac_Araucano from {dbfacultad}.nacimiento left join {dbfacultad}.nacionalidad on nacimiento.Nci_Fac_ID  = nacionalidad.Nac_Fac_ID and nacimiento.IDNacionalidad  = nacionalidad.IDNacionalidad  where nacimiento.Nci_Fac_ID = (SELECT idfacultad FROM {dbfacultad}.facultad LIMIT 1)  and nacimiento.IDDocumento  =  persona.IDDocumento and nacimiento.IDTipoDoc = persona.idtipodoc limit 1),'54') AS nacionalidad,
                    '54' AS pais_documento,
                    doc.id_siu AS tipo_documento,
                    persona.IDDocumento AS nro_documento,
                    'N'
                    FROM
                    {dbfacultad}.inscripcion
                    INNER JOIN {dbfacultad}.aluleg ON inscripcion.IDFacultad = aluleg.IDFacultad AND inscripcion.IDDocumento = aluleg.IDDocumento AND inscripcion.IDTipoDoc = aluleg.IDTipoDoc
                    INNER JOIN {dbfacultad}.persona ON inscripcion.IDDocumento = persona.IDDocumento AND inscripcion.IDTipoDoc = persona.IDTipoDoc
                    LEFT JOIN `SIU-SIUM`.documento doc ON persona.IDTipoDoc = doc.id_sium       
                    WHERE
                    inscripcion.iddocumento   in (
45876029
,37001109
,42795147
,45723449
,13117787
,45257272
,43213631
,43638059
,42863084
,45360361
,43918659
,15564
,60365844
,13118593
,39081682
,94776276
,63883106
,12625968
,11848226
,10993454
,2388477
,2309718
,917161
,388800
,17826838
,13113547
,13113204
,9334878
,470195
,171344
,80905
,902651
,829039
,992024)
                    AND inscripcion.idfacultad = (SELECT idfacultad FROM {dbfacultad}.facultad LIMIT 1) 
                    ) as tabla_persona
                    left join `SIU-SIUM`.mig_personas on 
                    tabla_persona.tipo_documento = mig_personas.tipo_documento 
                    and tabla_persona.nro_documento = mig_personas.nro_documento 
                    where mig_personas.nro_documento  is null

            """
             
            cursor.execute(sql1)
            conexion.commit()


            sql1=  "update `SIU-SIUM`.mig_personas set sexo = 'F'  where  not sexo  in ('F','M') "
                      
            cursor.execute(sql1)
            conexion.commit()
           
            sql1 = "UPDATE `SIU-SIUM`.mig_personas SET apellido = REPLACE(apellido, ',', '') WHERE apellido LIKE '%,%';"
            cursor.execute(sql1)
            conexion.commit()
            sql1 = "UPDATE `SIU-SIUM`.mig_personas SET nombres = REPLACE(nombres, ',', '') WHERE nombres LIKE '%,%';"
            cursor.execute(sql1)
            conexion.commit()

            sql1 = "UPDATE `SIU-SIUM`.mig_personas SET fecha_nacimiento = '1901-01-01' WHERE year(fecha_nacimiento) >= 2008;"
            cursor.execute(sql1)
            conexion.commit()

            sql1 = "UPDATE `SIU-SIUM`.mig_personas SET usuario   = nro_documento ;"
            cursor.execute(sql1)
            conexion.commit()

           
            
            
        print("Datos insertados en la tabla mig_personas")

    except Error as e:
        print(f"Error al consultar o insertar datos en la base de datos: {e}")


limpiarTablas(conexion)

for facultad, numero in facultad_dict.items():
    print(f"Facultad: {facultad}, Número: {numero}")
    consultar_insertar(conexion, numero,facultad)

correccionDatos()