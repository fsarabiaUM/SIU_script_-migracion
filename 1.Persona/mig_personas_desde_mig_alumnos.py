# -*- coding: utf-8 -*-
import csv
import re
import pymysql
from pymysql import Error
from typing import Dict, List, Union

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
   user='root',
    password='qmzp1029',
    database='fcsadm',
    charset='utf8mb4',
    cursorclass=pymysql.cursors.DictCursor
)


def eliminar_ya_cargados(conexion):
    try:
        if conexion.open:
            cursor = conexion.cursor()
            
            # Consulta para eliminar registros ya cargados
            sql = """
                DELETE a FROM `SIU-SIUM`.mig_personas a
                INNER JOIN `SIU-SIUM`.CARGADOS_mig_personas s
                ON a.pais_documento = s.pais_documento
                AND a.tipo_documento = s.tipo_documento
                AND a.nro_documento = s.nro_documento
            """
            
            cursor.execute(sql)
            conexion.commit()
            
            print(f"Registros eliminados de mig_personas que ya existían en CARGADOS_mig_personas. Filas afectadas: {cursor.rowcount}")
    
    except Error as e:
        print(f"Error al eliminar registros ya cargados: {e}")
        conexion.rollback()

def limpiarTablas(conexion):
    try:
        if conexion.open:
            cursor = conexion.cursor()
            
           
            
            # Eliminar todos los registros de la tabla mig_personas
            cursor.execute("DELETE FROM `SIU-SIUM`.mig_personas")
            conexion.commit()
            
            print("Registros eliminados de la  tabla  mig_personas.")
    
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


            sql1 = "update `SIU-SIUM`.mig_personas set email = null where rtrim(ltrim(email))  = '' "
            cursor.execute(sql1)
            conexion.commit()


            sql1 = "update `SIU-SIUM`.mig_personas set email = concat(tipo_documento,'_',nro_documento,'@um.edu.ar') where   email  is null "
            cursor.execute(sql1)
            conexion.commit()

    except Error as e:
        print(f"Error al consultar o insertar datos en la base de datos: {e}")




def validar_emails(conexion) -> Dict[str, Union[int, List[Dict]]]:
    """
    Valida los emails en la tabla mig_personas y devuelve estadísticas.
    
    Returns:
        Dict con:
        - total_emails: Total de emails no nulos
        - emails_validos: Cantidad de emails válidos
        - emails_invalidos: Cantidad de emails inválidos
        - emails_vacios: Emails que son solo espacios
        - emails_nulos: Registros con email NULL
        - ejemplos_invalidos: Lista con ejemplos de emails inválidos
    """
    patron_email = re.compile(
        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'
    )
    
    resultados = {
        'total_emails': 0,
        'emails_validos': 0,
        'emails_invalidos': 0,
        'emails_vacios': 0,
        'emails_nulos': 0,
        'ejemplos_invalidos': []
    }
    
    try:
        if conexion.open:
            cursor = conexion.cursor()
            
            # Consulta emails no nulos
            cursor.execute("""
                SELECT email, tipo_documento, nro_documento 
                FROM `SIU-SIUM`.mig_personas 
                WHERE email IS NOT NULL
            """)
            
            emails = cursor.fetchall()
            resultados['total_emails'] = len(emails)
            
            for email_row in emails:
                email = email_row['email'].strip() if email_row['email'] else ''
                
                if not email:
                    resultados['emails_vacios'] += 1
                elif patron_email.fullmatch(email):
                    resultados['emails_validos'] += 1
                else:
                    resultados['emails_invalidos'] += 1
                    if len(resultados['ejemplos_invalidos']) < 5:
                        resultados['ejemplos_invalidos'].append({
                            'email': email_row['email'],
                            'tipo_documento': email_row['tipo_documento'],
                            'nro_documento': email_row['nro_documento']
                        })
            
            # Cuenta emails nulos
            cursor.execute("""
                SELECT COUNT(*) AS total_nulos 
                FROM `SIU-SIUM`.mig_personas 
                WHERE email IS NULL
            """)
            total_nulos = cursor.fetchone()['total_nulos']
            resultados['emails_nulos'] = total_nulos
            
    except Error as e:
        print(f"Error al validar emails: {e}")
        return None
    
    return resultados

def normalizar_textos_completo(conexion):
    try:
        if conexion.open:
            cursor = conexion.cursor()
            
            # Primero: Normalizar caracteres especiales
            sql = """
            UPDATE `SIU-SIUM`.mig_personas 
            SET email = LOWER(
                REPLACE(
                    REPLACE(
                        REPLACE(
                            REPLACE(
                                REPLACE(
                                    REPLACE(
                                        REPLACE(
                                            REPLACE(
                                                REPLACE(
                                                    REPLACE(
                                                        REPLACE(
                                                            REPLACE(email, 'Á', 'A'),
                                                        'É', 'E'),
                                                    'Í', 'I'),
                                                'Ó', 'O'),
                                            'Ú', 'U'),
                                        'Ñ', 'N'),
                                    'á', 'a'),
                                'é', 'e'),
                            'í', 'i'),
                        'ó', 'o'),
                    'ú', 'u'),
                'ñ', 'n')
            )
            WHERE email IS NOT NULL
             
            """
            cursor.execute(sql)
            print(f"Emails normalizados (caracteres especiales): {cursor.rowcount} registros afectados")
            
            # Segundo: Verificar específicamente casos como "martínlovatop@gmail.com"
            sql = """
            UPDATE `SIU-SIUM`.mig_personas 
            SET email = LOWER(
                REPLACE(
                    REPLACE(
                        REPLACE(
                            REPLACE(
                                REPLACE(email, 'í', 'i'),
                            'á', 'a'),
                        'é', 'e'),
                    'ó', 'o'),
                'ú', 'u')
            )
            WHERE email IS NOT NULL
             
            """
            cursor.execute(sql)
            print(f"Emails con 'í' normalizados: {cursor.rowcount} registros afectados")
            
            conexion.commit()
            print("Normalización de textos completada correctamente")
            
    except Error as e:
        print(f"Error al normalizar textos: {e}")
        conexion.rollback()

def establecer_fecha_ingreso_pais(conexion):
    """
    Establece la fecha_ingreso_pais para nacionalidad = 2:
    1. Primero normaliza fecha_nacimiento (NULL/vacío -> '1901-01-01')
    2. Luego calcula fecha_ingreso_pais como 1 año después de fecha_nacimiento
    """
    try:
        if conexion.open:
            cursor = conexion.cursor()
            
            print("Iniciando normalización de fechas...")
            
            # 1. Normalizar fechas de nacimiento inválidas
            sql_normalizar = """
                UPDATE `SIU-SIUM`.mig_personas 
                SET fecha_nacimiento = '1901-01-01'
                WHERE (fecha_nacimiento IS NULL 
                OR DATE(fecha_nacimiento) IS NULL)
            """
            cursor.execute(sql_normalizar)
            norm_count = cursor.rowcount
            conexion.commit()
            print(f"Fechas de nacimiento normalizadas: {norm_count} registros")
            
            # 2. Establecer fechas de ingreso al país
            sql_ingreso = """
            UPDATE `SIU-SIUM`.mig_personas 
            SET fecha_ingreso_pais = 
                CASE 
                    WHEN fecha_nacimiento = '1901-01-01' THEN '1902-01-01'
                    ELSE DATE_ADD(fecha_nacimiento, INTERVAL 1 YEAR)
                END
            WHERE nacionalidad = 2
            """
            cursor.execute(sql_ingreso)
            ingreso_count = cursor.rowcount
            conexion.commit()
            print(f"Fechas de ingreso al país actualizadas: {ingreso_count} registros")
            
    except Error as e:
        print(f"Error en el proceso de fechas: {e}")
        conexion.rollback()

def consultar_insertar(conexion, idfacultad, dbfacultad):
    try:
        if conexion.open:
            cursor = conexion.cursor()
            # Realizar la consulta

            # sql1=  f"""
            #         INSERT IGNORE INTO `SIU-SIUM`.mig_personas (apellido, nombres, sexo, fecha_nacimiento, nacionalidad, pais_documento, tipo_documento, nro_documento,   es_colegio_extranjero )
            #         select  tabla_persona.* from 
            #         (SELECT
            #         persona.Apellido as apellido,
            #         persona.nombre as nombres,
            #         persona.Sexo as sexo,
            #         COALESCE ( (select fecha from {dbfacultad}.nacimiento where Nci_Fac_ID = inscripcion.idfacultad  and nacimiento.iddocumento  = inscripcion.iddocumento  and  nacimiento.IDTipoDoc = inscripcion.IDTipoDoc  limit 1) ,'1901-01-01') AS fecha_nacimiento,
            #         COALESCE( (select Nac_Araucano from {dbfacultad}.nacimiento left join {dbfacultad}.nacionalidad on nacimiento.Nci_Fac_ID  = nacionalidad.Nac_Fac_ID and nacimiento.IDNacionalidad  = nacionalidad.IDNacionalidad  where nacimiento.Nci_Fac_ID = (SELECT idfacultad FROM {dbfacultad}.facultad LIMIT 1)  and nacimiento.IDDocumento  =  persona.IDDocumento and nacimiento.IDTipoDoc = persona.idtipodoc limit 1),'54') AS nacionalidad,
            #         '54' AS pais_documento,
            #         doc.id_siu AS tipo_documento,
            #         persona.IDDocumento AS nro_documento,
            #         'N'
            #         FROM
            #         {dbfacultad}.inscripcion
            #         left JOIN {dbfacultad}.persona ON inscripcion.IDDocumento = persona.IDDocumento AND inscripcion.IDTipoDoc = persona.IDTipoDoc
            #         LEFT JOIN `SIU-SIUM`.documento doc ON inscripcion.IDTipoDoc = doc.id_sium       
            #         WHERE
            #         inscripcion.IDLectivo in (37,36,35,34,33,32,31,30,29,28,27,26,25,24,23,22,21,20,19,18,17,16,15,14,13,12,11)
            #         AND inscripcion.idfacultad = (SELECT idfacultad FROM {dbfacultad}.facultad LIMIT 1)
            #           order by inscripcion.IDLectivo  desc  
            #         ) as tabla_persona
            #         left join `SIU-SIUM`.mig_personas on 
            #         tabla_persona.tipo_documento = mig_personas.tipo_documento 
            #         and tabla_persona.nro_documento = mig_personas.nro_documento 
            #         where mig_personas.nro_documento  is null
                  
            # """

            sql1=  f"""
                    INSERT IGNORE INTO `SIU-SIUM`.mig_personas (apellido, nombres, sexo, fecha_nacimiento, nacionalidad, pais_documento, tipo_documento, nro_documento, es_colegio_extranjero )
                    select  tabla_persona.* from 
                    (
                    SELECT
                    persona.Apellido as apellido,
                    persona.nombre as nombres,
                    persona.Sexo as sexo,
                    COALESCE ( (select fecha from {dbfacultad}.nacimiento where Nci_Fac_ID = inscripcion.idfacultad  and nacimiento.iddocumento  = inscripcion.iddocumento  and  nacimiento.IDTipoDoc = inscripcion.IDTipoDoc  limit 1) ,'1901-01-01') AS fecha_nacimiento,
                    COALESCE( (select Nac_Araucano from {dbfacultad}.nacimiento left join {dbfacultad}.nacionalidad on nacimiento.Nci_Fac_ID  = nacionalidad.Nac_Fac_ID and nacimiento.IDNacionalidad  = nacionalidad.IDNacionalidad  where nacimiento.Nci_Fac_ID = (SELECT idfacultad FROM {dbfacultad}.facultad LIMIT 1)  and nacimiento.IDDocumento  =  inscripcion.IDDocumento and nacimiento.IDTipoDoc = inscripcion.IDTipoDoc limit 1),'54') AS nacionalidad,  -- CAMBIO: persona -> inscripcion
                    '54' AS pais_documento,
                    doc.id_siu AS tipo_documento,
                    inscripcion.IDDocumento AS nro_documento,  -- CAMBIO: persona -> inscripcion
                    'N' as es_colegio_extranjero  -- Nota: el campo en la tabla se llama 'es_colegio_extranjero', no 'N'
                    FROM
                    {dbfacultad}.inscripcion
                    left JOIN {dbfacultad}.persona ON inscripcion.IDDocumento = persona.IDDocumento AND inscripcion.IDTipoDoc = persona.IDTipoDoc
                    LEFT JOIN `SIU-SIUM`.documento doc ON inscripcion.IDTipoDoc = doc.id_sium       
                    WHERE
                    inscripcion.IDLectivo in (37,36,35,34,33,32,31,30,29,28,27,26,25,24,23,22,21,20,19,18,17,16,15,14,13,12,11)
                    AND inscripcion.idfacultad = (SELECT idfacultad FROM {dbfacultad}.facultad LIMIT 1)
                    order by inscripcion.IDLectivo desc  
                    ) as tabla_persona
                    left join `SIU-SIUM`.mig_personas on 
                    tabla_persona.tipo_documento = mig_personas.tipo_documento 
                    and tabla_persona.nro_documento = mig_personas.nro_documento 
                    where mig_personas.nro_documento is null
                  
            """
             
            cursor.execute(sql1)
            conexion.commit()


            # eliminar_ya_cargados(conexion) 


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

def mostrar_resultados_emails(resultados: Dict):
    """Muestra los resultados de la validación de emails"""
    if not resultados:
        print("No se pudieron obtener resultados de validación")
        return
    
    print("\n=== VALIDACIÓN DE EMAILS ===")
    print(f"Total registros con email: {resultados['total_emails']}")
    print(f"Emails válidos: {resultados['emails_validos']}")
    print(f"Emails inválidos: {resultados['emails_invalidos']}")
    print(f"Emails vacíos (solo espacios): {resultados['emails_vacios']}")
    print(f"Registros sin email (NULL): {resultados['emails_nulos']}")
    
    if resultados['emails_invalidos'] > 0:
        print("\nEjemplos de emails inválidos:")
        for ejemplo in resultados['ejemplos_invalidos']:
            print(f"Documento: {ejemplo['tipo_documento']}-{ejemplo['nro_documento']} | Email: {ejemplo['email']}")




limpiarTablas(conexion)

for facultad, numero in facultad_dict.items():
    print(f"Facultad: {facultad}, Número: {numero}")
    consultar_insertar(conexion, numero,facultad)

correccionDatos()
establecer_fecha_ingreso_pais(conexion)
normalizar_textos_completo(conexion)
resultados_validacion = validar_emails(conexion)
mostrar_resultados_emails(resultados_validacion)