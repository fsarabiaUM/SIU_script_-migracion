# -*- coding: utf-8 -*-
import csv
import pymysql
import sys
import os
import traceback
from datetime import datetime

def eliminarRegistros(idlectivo , idfacultad):
    cursor = conexion.cursor()
    sql = "delete from `SIU-SIUM`.mig_alumnos  where  ID_LECTIVO_SIUM = '"+ str(idlectivo) + "' and `_idfacultad` = %s  "
    cursor.execute(sql,(idfacultad))
    print("--- Eliminar mig_alumnos !!!! ")

def obtenerPrimeraFechaInscripcionCarreraActual(conexion, facultad, idfacultad, iddocumento, idtipodoc, idplan, idcarrera,idlectivo):
    cursor = conexion.cursor()
    consulta = """
        SELECT  inscripcion.fecha  as fecha_inscripcion 
        FROM """ + facultad + """.inscripcion
        WHERE inscripcion.IDFacultad = """ + str(idfacultad) + """ 
        AND inscripcion.IDDocumento = """ + str(iddocumento) + """ 
        AND inscripcion.idtipodoc = """ + str(idtipodoc) + """
        AND Ins_Pla_ID = """ + str(idplan) + """ 
        AND Ins_Car_ID = """ + str(idcarrera) + """
        and inscripcion.idlectivo <= """+ idlectivo +"""
        and inscripcion.idlectivo >= 25 
        ORDER BY inscripcion.fecha ASC LIMIT 1"""
    # print(consulta)
    cursor.execute(consulta)
    resultado = cursor.fetchone()
    fecha_inscripcion = ""

    if resultado:
        fecha_inscripcion = resultado['fecha_inscripcion']

    return fecha_inscripcion

# def obtenerPrimeraOcurrenciaCambioDePlan(conexion, facultad, idfacultad, iddocumento, idtipodoc, idplan, idcarrera,idlectivo):
#     cursor = conexion.cursor()
#     consulta ="""
#                 SELECT  inscripcion.idlectivo,Lec_Reducido, carrera_siu, plan_siu  , carreras_sium.nombre_carrera, vinculo, 
#                 DATE_FORMAT(inscripcion.fecha, '%Y-%m-%d') as fecha_inscripcion, inscripcion.ins_car_id
#                 FROM """ + facultad + """.inscripcion
#                 INNER JOIN `SIU-SIUM`.carreras_sium ON inscripcion.IDFacultad = carreras_sium.idfacultad
#                 AND inscripcion.Ins_Pla_ID = carreras_sium.idplan AND inscripcion.Ins_Car_ID = carreras_sium.idcarrera
#                 INNER JOIN """ + facultad + """.lectivo ON inscripcion.IDLectivo = lectivo.IDLectivo
#                 INNER JOIN `SIU-SIUM`.propuesta ON inscripcion.IDFacultad = propuesta.idfacultad
#                 AND inscripcion.Ins_Pla_ID = propuesta.id_plan AND inscripcion.Ins_Car_ID = propuesta.idcarrera
#                 WHERE inscripcion.IDFacultad = """ + str(idfacultad) + """ AND inscripcion.IDDocumento = """ + str(iddocumento) + """ AND inscripcion.idtipodoc = """ + str(idtipodoc) + """
#                 AND vinculo = (SELECT vinculo FROM `SIU-SIUM`.carreras_sium s WHERE s.IDFacultad =  """ + str(idfacultad) + """ 
#                 AND s.idplan = """ + str(idplan) + """ AND s.idcarrera = """ + str(idcarrera) + """)
#                 and inscripcion.idlectivo >= """ + str(idlectivo) + """
#                 ORDER BY inscripcion.idlectivo 
#                 """

#     cursor.execute(consulta)
#     resultado = cursor.fetchall()
#     idCambioDePlan = ""

#     nuevo_plan = ""
#     nuevo_plan_fecha = ""

#     for fila in resultado:
#         aux = fila["plan_siu"]
#         if idCambioDePlan == "":
#            idCambioDePlan = aux
#         if idCambioDePlan !=aux:
#             nuevo_plan = aux
#             nuevo_plan_fecha = fila["fecha_inscripcion"] 
#             break

#     return nuevo_plan, nuevo_plan_fecha


def obtenerPrimeraOcurrenciaCambioDePlan(conexion, facultad, idfacultad, iddocumento, idtipodoc, idplan, idcarrera,idlectivo):
    cursor = conexion.cursor()
    consulta ="""
                SELECT  inscripcion.idlectivo,Lec_Reducido, carrera_siu, plan_siu  , carreras_sium.nombre_carrera, vinculo, 
                DATE_FORMAT(inscripcion.fecha, '%Y-%m-%d') as fecha_inscripcion, inscripcion.ins_car_id
                FROM """ + facultad + """.inscripcion
                INNER JOIN """ + facultad + """.lectivo 
                    ON inscripcion.IDLectivo = lectivo.IDLectivo
                INNER JOIN `SIU-SIUM`.propuesta 
                    ON inscripcion.IDFacultad = propuesta.idfacultad
                    AND inscripcion.Ins_Pla_ID = propuesta.id_plan 
                    AND inscripcion.Ins_Car_ID = propuesta.idcarrera
                WHERE 
                    inscripcion.IDFacultad = """ + str(idfacultad) + """ 
                    AND inscripcion.IDDocumento = """ + str(iddocumento) + """ 
                    AND inscripcion.idtipodoc = """ + str(idtipodoc) + """
                    AND vinculo = 
                        (SELECT vinculo FROM `SIU-SIUM`.carreras_sium s WHERE s.IDFacultad =  """ + str(idfacultad) + """ 
                        AND s.id_plan = """ + str(idplan) + """ AND s.idcarrera = """ + str(idcarrera) + """)
                and inscripcion.idlectivo >= """ + str(idlectivo) + """
                ORDER BY inscripcion.idlectivo 
                """

    cursor.execute(consulta)
    resultado = cursor.fetchall()
    idCambioDePlan = ""

    nuevo_plan = ""
    nuevo_plan_fecha = ""

    for fila in resultado:
        aux = fila["plan_siu"]
        if idCambioDePlan == "":
           idCambioDePlan = aux
        if idCambioDePlan !=aux:
            nuevo_plan = aux
            nuevo_plan_fecha = fila["fecha_inscripcion"] 
            break

    return nuevo_plan, nuevo_plan_fecha
    


def obtenerfechaPrimeraInscripcionCarreraLectivo(conexion, facultad, idfacultad, iddocumento, idtipodoc, idplan, idcarrera,idlectivo):
    cursor = conexion.cursor()
    consulta = """
        SELECT  inscripcion.idlectivo , (select Lec_Reducido from """ + facultad + """.lectivo where IDLectivo  = inscripcion.idlectivo ) as fecha
        FROM """ + facultad + """.inscripcion
        INNER JOIN `SIU-SIUM`.carreras_sium ON inscripcion.IDFacultad = carreras_sium.idfacultad
        AND inscripcion.Ins_Pla_ID = carreras_sium.idplan AND inscripcion.Ins_Car_ID = carreras_sium.idcarrera
        INNER JOIN """ + facultad + """.lectivo ON inscripcion.IDLectivo = lectivo.IDLectivo
        INNER JOIN `SIU-SIUM`.propuesta ON inscripcion.IDFacultad = propuesta.idfacultad
        AND inscripcion.Ins_Pla_ID = propuesta.id_plan AND inscripcion.Ins_Car_ID = propuesta.idcarrera
        WHERE inscripcion.IDFacultad = """ + str(idfacultad) + """ AND inscripcion.IDDocumento = """ + str(iddocumento) + """ AND inscripcion.idtipodoc = """ + str(idtipodoc) + """
        AND vinculo = (SELECT vinculo FROM `SIU-SIUM`.carreras_sium s WHERE s.IDFacultad =  """ + str(idfacultad) + """ AND s.idplan = """ + str(idplan) + """ AND s.idcarrera = """ + str(idcarrera) + """)
        and inscripcion.idlectivo <= """ + str(idlectivo) + """
        ORDER BY inscripcion.fecha ASC limit 1"""
     
    cursor.execute(consulta)
    resultado = cursor.fetchone()
    idlectivo = ""
    fecha = ""
    if resultado:
        idlectivo = resultado['idlectivo']
        fecha =  resultado['fecha']
     
    if idlectivo == "":
        idlectivo = -100
    if fecha == "":
        fecha = -100

    return idlectivo , fecha


# def obtenerfechaPrimeraInscripcionCarrera(conexion, facultad, idfacultad, iddocumento, idtipodoc, idplan, idcarrera,idlectivo):
#     cursor = conexion.cursor()
#     consulta = """
#         SELECT  DATE_FORMAT(inscripcion.fecha, '%Y-%m-%d') as fecha_inscripcion 
#         FROM """ + facultad + """.inscripcion
#         INNER JOIN `SIU-SIUM`.carreras_sium ON inscripcion.IDFacultad = carreras_sium.idfacultad
#         AND inscripcion.Ins_Pla_ID = carreras_sium.idplan AND inscripcion.Ins_Car_ID = carreras_sium.idcarrera
#         INNER JOIN """ + facultad + """.lectivo ON inscripcion.IDLectivo = lectivo.IDLectivo
#         INNER JOIN `SIU-SIUM`.propuesta ON inscripcion.IDFacultad = propuesta.idfacultad
#         AND inscripcion.Ins_Pla_ID = propuesta.id_plan AND inscripcion.Ins_Car_ID = propuesta.idcarrera
#         WHERE inscripcion.IDFacultad = """ + str(idfacultad) + """ AND inscripcion.IDDocumento = """ + str(iddocumento) + """ AND inscripcion.idtipodoc = """ + str(idtipodoc) + """
#         AND vinculo = (SELECT vinculo FROM `SIU-SIUM`.carreras_sium s WHERE s.IDFacultad =  """ + str(idfacultad) + """ AND s.idplan = """ + str(idplan) + """ AND s.idcarrera = """ + str(idcarrera) + """)
#         and inscripcion.idlectivo <= """ + str(idlectivo) + """
#         ORDER BY inscripcion.fecha ASC limit 1"""
#     cursor.execute(consulta)
#     resultado = cursor.fetchone()
#     fecha_inscripcion = ""

#     if resultado:
#         fecha_inscripcion = resultado['fecha_inscripcion']

#     if fecha_inscripcion == "":
#         fecha_inscripcion = '1901-01-01'

#     return fecha_inscripcion


def obtenerfechaPrimeraInscripcionCarrera(conexion, facultad, idfacultad, iddocumento, idtipodoc, idplan, idcarrera,idlectivo):
    cursor = conexion.cursor()
    consulta = """
        SELECT  DATE_FORMAT(inscripcion.fecha, '%Y-%m-%d') as fecha_inscripcion 
        FROM """ + facultad + """.inscripcion
        INNER JOIN """ + facultad + """.lectivo ON inscripcion.IDLectivo = lectivo.IDLectivo
        INNER JOIN `SIU-SIUM`.propuesta ON inscripcion.IDFacultad = propuesta.idfacultad
        AND inscripcion.Ins_Pla_ID = propuesta.id_plan AND inscripcion.Ins_Car_ID = propuesta.idcarrera
        WHERE inscripcion.IDFacultad = """ + str(idfacultad) + """ AND inscripcion.IDDocumento = """ + str(iddocumento) + """ AND inscripcion.idtipodoc = """ + str(idtipodoc) + """
        AND vinculo = (SELECT vinculo FROM `SIU-SIUM`.propuesta s WHERE s.IDFacultad =  """ + str(idfacultad) + """ AND s.id_plan = """ + str(idplan) + """ AND s.idcarrera = """ + str(idcarrera) + """)
        and inscripcion.idlectivo <= """ + str(idlectivo) + """
        and inscripcion.idlectivo >= 25
        ORDER BY inscripcion.fecha ASC limit 1"""
    cursor.execute(consulta)
    resultado = cursor.fetchone()
    fecha_inscripcion = ""

    if resultado:
        fecha_inscripcion = resultado['fecha_inscripcion']

    if fecha_inscripcion == "":
        fecha_inscripcion = '1901-01-01'

    return fecha_inscripcion

def copiarRegistrosUnicosATablaParaSiu(conexion,idfacultad):
    cursor = conexion.cursor()
    cursor.execute("DELETE FROM `SIU-SIUM`.mig_alumnos_para_SIU WHERE `_idfacultad` = %s;", (idfacultad))

    consulta = """
                insert into `SIU-SIUM`.mig_alumnos_para_SIU 
                select * from `SIU-SIUM`.mig_alumnos where `_idfacultad` = %s
                group by tipo_documento, nro_documento, propuesta;  
               """
    cursor.execute(consulta,(idfacultad))

    consulta = """
                    update `SIU-SIUM`.mig_alumnos_para_SIU set 
                    plan_version_actual = plan_version_ingreso , 
                    plan_version_actual_fecha = null 
                    where plan_version_actual = -1000
               """
    cursor.execute(consulta)

def eliminarRegistrosQueNoSonPrimerAño(conexion,idfacultad):
    cursor = conexion.cursor()
    consulta = """
               delete  from `SIU-SIUM`.mig_alumnos where ID_LECTIVO_SIUM  <> ID_LECTIVO_MATRICULACION  and `_idfacultad` = %s
               """
    cursor.execute(consulta,(idfacultad))
 
def actualizarFechaPlanActual(conexion,idfacultad):
    cursor = conexion.cursor()
    consulta = """
                update `SIU-SIUM`.mig_alumnos set plan_version_actual_fecha = '1901-01-01'  where plan_version_ingreso  <> -100  
                and plan_version_actual_fecha  = fecha_inscripcion  and `_idfacultad` = %s
 
    """
    cursor.execute(consulta,(idfacultad))


def obtenerPlanSiuDesdePropuesta(conexion,  idfacultad, idplan, idcarrera):
    cursor = conexion.cursor()
    consulta = """
        select carrera_siu,plan_siu from `SIU-SIUM`.propuesta 
        where idfacultad  = '""" + str(idfacultad) + """'
        and id_plan   = '""" + str(idplan) + """' 
        and idcarrera = '""" + str(idcarrera) + """'

        """
    print(consulta)
    cursor.execute(consulta)
    filas = cursor.fetchall()
    primera_fila = None
     
    if filas:
        primera_fila = filas[0]
         
    return primera_fila


def obtenerPlanSiuLectivoActual(conexion, facultad, idfacultad, iddocumento, idtipodoc, idplan, idcarrera,idlectivo):
    cursor = conexion.cursor()
    consulta = """
        SELECT Lec_Reducido, carrera_siu, plan_siu  , carreras_sium.nombre_carrera, vinculo, 
        DATE_FORMAT(inscripcion.fecha, '%Y-%m-%d') as fecha_inscripcion,
        inscripcion.ins_car_id
        FROM """ + facultad + """.inscripcion
        INNER JOIN `SIU-SIUM`.carreras_sium ON inscripcion.IDFacultad = carreras_sium.idfacultad
        AND inscripcion.Ins_Pla_ID = carreras_sium.idplan AND inscripcion.Ins_Car_ID = carreras_sium.idcarrera
        INNER JOIN """ + facultad + """.lectivo ON inscripcion.IDLectivo = lectivo.IDLectivo
        INNER JOIN `SIU-SIUM`.propuesta ON inscripcion.IDFacultad = propuesta.idfacultad
        AND inscripcion.Ins_Pla_ID = propuesta.id_plan AND inscripcion.Ins_Car_ID = propuesta.idcarrera
        WHERE inscripcion.IDFacultad = """ + str(idfacultad) + """ 
        AND inscripcion.IDDocumento = """ + str(iddocumento) + """ 
        AND inscripcion.idtipodoc = """ + str(idtipodoc) + """
        and inscripcion.idlectivo  = """ + str(idlectivo) + """
        ORDER BY inscripcion.fecha ASC 
        """
    print(consulta)
    exit()
    cursor.execute(consulta)
    filas = cursor.fetchall()
    primera_fila = None
     

    if filas:
        primera_fila = filas[0]
         


    return primera_fila 


def obtenerPlanSiu(conexion, facultad, idfacultad, iddocumento, idtipodoc, idplan, idcarrera):
    cursor = conexion.cursor()
    consulta = """
        SELECT Lec_Reducido, carrera_siu, plan_siu  , carreras_sium.nombre_carrera, vinculo, DATE_FORMAT(inscripcion.fecha, '%Y-%m-%d') as fecha_inscripcion, inscripcion.ins_car_id
        FROM """ + facultad + """.inscripcion
        INNER JOIN `SIU-SIUM`.carreras_sium ON inscripcion.IDFacultad = carreras_sium.idfacultad
        AND inscripcion.Ins_Pla_ID = carreras_sium.idplan AND inscripcion.Ins_Car_ID = carreras_sium.idcarrera
        INNER JOIN """ + facultad + """.lectivo ON inscripcion.IDLectivo = lectivo.IDLectivo
        INNER JOIN `SIU-SIUM`.propuesta ON inscripcion.IDFacultad = propuesta.idfacultad
        AND inscripcion.Ins_Pla_ID = propuesta.id_plan AND inscripcion.Ins_Car_ID = propuesta.idcarrera
        WHERE inscripcion.IDFacultad = """ + str(idfacultad) + """ AND inscripcion.IDDocumento = """ + str(iddocumento) + """ AND inscripcion.idtipodoc = """ + str(idtipodoc) + """
        AND vinculo = (SELECT vinculo FROM `SIU-SIUM`.carreras_sium s WHERE s.IDFacultad =  """ + str(idfacultad) + """ AND s.idplan = """ + str(idplan) + """ AND s.idcarrera = """ + str(idcarrera) + """)
        ORDER BY inscripcion.fecha ASC 
        """
    cursor.execute(consulta)
    filas = cursor.fetchall()
    primera_fila = None
    ultima_fila = None

    if filas:
        primera_fila = filas[0]
        ultima_fila = filas[-1]


    return primera_fila, ultima_fila

class Alumno:
    def __init__(self, legajo, tipo_documento, nro_documento, propuesta, plan_version_ingreso,
                 plan_version_actual, plan_version_actual_fecha, ubicacion, modalidad,
                 regular, calidad, anio_academico, fecha_inscripcion, estado_inscripcion,
                 noreg_anio_academico, noreg_fecha, noreg_causa, pasivo_fecha,
                 pasivo_motivos, egre_titulo, egre_fecha_egreso, egre_nro_expediente,
                 egre_promedio, egre_promedio_sin_aplazos, egre_observaciones):
        self.legajo = legajo
        self.tipo_documento = tipo_documento
        self.nro_documento = nro_documento
        self.propuesta = propuesta
        self.plan_version_ingreso = plan_version_ingreso
        self.plan_version_actual = plan_version_actual
        self.plan_version_actual_fecha = plan_version_actual_fecha
        self.ubicacion = ubicacion
        self.modalidad = modalidad
        self.regular = regular
        self.calidad = calidad
        self.anio_academico = anio_academico
        self.fecha_inscripcion = fecha_inscripcion
        self.estado_inscripcion = estado_inscripcion
        self.noreg_anio_academico = noreg_anio_academico
        self.noreg_fecha = noreg_fecha
        self.noreg_causa = noreg_causa
        self.pasivo_fecha = pasivo_fecha
        self.pasivo_motivos = pasivo_motivos
        self.egre_titulo = egre_titulo
        self.egre_fecha_egreso = egre_fecha_egreso
        self.egre_nro_expediente = egre_nro_expediente
        self.egre_promedio = egre_promedio
        self.egre_promedio_sin_aplazos = egre_promedio_sin_aplazos
        self.egre_observaciones = egre_observaciones

 

conexion = pymysql.connect(
    host='tales.um.edu.ar',
    user='root',
    password='qmzp1029',
    database='fcsadm',
    charset='utf8mb4',
    cursorclass=pymysql.cursors.DictCursor
)
inicio = datetime.now()
listafacultades = [  4] 
for _idfacultad in listafacultades:

    if _idfacultad==1:
        facultades = [ 'fiadm' ]
        carreras = """     
    (inscripcion.IDFacultad =1 and inscripcion.Ins_Pla_ID = 3 and inscripcion.Ins_Car_ID = 12) or      
    (inscripcion.IDFacultad =1 and inscripcion.Ins_Pla_ID = 3 and inscripcion.Ins_Car_ID = 13) or     
    (inscripcion.IDFacultad =1 and inscripcion.Ins_Pla_ID = 4 and inscripcion.Ins_Car_ID = 4) or
                    (inscripcion.IDFacultad =1 and inscripcion.Ins_Pla_ID = 4 and inscripcion.Ins_Car_ID = 5) or
                    (inscripcion.IDFacultad =1 and inscripcion.Ins_Pla_ID = 4 and inscripcion.Ins_Car_ID = 10 ) or
                    (inscripcion.IDFacultad =1 and inscripcion.Ins_Pla_ID = 6 and inscripcion.Ins_Car_ID = 1 ) or
                    (inscripcion.IDFacultad =1 and inscripcion.Ins_Pla_ID = 6 and inscripcion.Ins_Car_ID = 2 ) or
                    (inscripcion.IDFacultad =1 and inscripcion.Ins_Pla_ID = 7 and inscripcion.Ins_Car_ID = 1 ) or
                    (inscripcion.IDFacultad =1 and inscripcion.Ins_Pla_ID = 8 and inscripcion.Ins_Car_ID = 1) or
                    (inscripcion.IDFacultad =1 and inscripcion.Ins_Pla_ID = 9 and inscripcion.Ins_Car_ID = 1 ) or
                    (inscripcion.IDFacultad =1 and inscripcion.Ins_Pla_ID = 9 and inscripcion.Ins_Car_ID = 2 ) or
                    (inscripcion.IDFacultad =1 and inscripcion.Ins_Pla_ID = 10 and inscripcion.Ins_Car_ID = 1 ) or
                    (inscripcion.IDFacultad =1 and inscripcion.Ins_Pla_ID = 10 and inscripcion.Ins_Car_ID = 2 ) or
                    (inscripcion.IDFacultad =1 and inscripcion.Ins_Pla_ID = 10 and inscripcion.Ins_Car_ID = 4 ) or
    (inscripcion.IDFacultad =1 and inscripcion.Ins_Pla_ID = 12 and inscripcion.Ins_Car_ID = 1 ) or
    (inscripcion.IDFacultad =1 and inscripcion.Ins_Pla_ID = 13 and inscripcion.Ins_Car_ID = 1 ) or
    (inscripcion.IDFacultad =1 and inscripcion.Ins_Pla_ID = 13 and inscripcion.Ins_Car_ID = 2 ) or
    (inscripcion.IDFacultad =1 and inscripcion.Ins_Pla_ID = 14 and inscripcion.Ins_Car_ID = 1 ) or
    (inscripcion.IDFacultad =1 and inscripcion.Ins_Pla_ID = 14 and inscripcion.Ins_Car_ID = 2 ) or
    (inscripcion.IDFacultad =1 and inscripcion.Ins_Pla_ID = 15 and inscripcion.Ins_Car_ID = 1 )  
                    """

    if _idfacultad==2:
        facultades = [ 'fauadm' ]
        carreras = """
                    (inscripcion.IDFacultad =2 and inscripcion.Ins_Pla_ID = 4 and inscripcion.Ins_Car_ID = 1) or
    (inscripcion.IDFacultad =2 and inscripcion.Ins_Pla_ID = 5 and inscripcion.Ins_Car_ID = 1) or  
                    (inscripcion.IDFacultad =2 and inscripcion.Ins_Pla_ID = 5 and inscripcion.Ins_Car_ID = 2) or  
                    (inscripcion.IDFacultad =2 and inscripcion.Ins_Pla_ID = 5 and inscripcion.Ins_Car_ID = 3) or
                    (inscripcion.IDFacultad =2 and inscripcion.Ins_Pla_ID = 5 and inscripcion.Ins_Car_ID = 4) 
                    """
        

    if _idfacultad==3:
        facultades = [ 'fcjsadm' ]
        carreras = """
                    (inscripcion.IDFacultad = 3 and inscripcion.Ins_Pla_ID = 4 and inscripcion.Ins_Car_ID = 2) or
                    (inscripcion.IDFacultad = 3 and inscripcion.Ins_Pla_ID = 4 and inscripcion.Ins_Car_ID = 3) or
                    (inscripcion.IDFacultad = 3 and inscripcion.Ins_Pla_ID = 6 and inscripcion.Ins_Car_ID = 1) or
                    (inscripcion.IDFacultad = 3 and inscripcion.Ins_Pla_ID = 7 and inscripcion.Ins_Car_ID = 1) or
    (inscripcion.IDFacultad = 3 and inscripcion.Ins_Pla_ID = 8 and inscripcion.Ins_Car_ID = 1)           
                    """
        
    if _idfacultad==4:
        facultades = [ 'fcsadm' ]
        carreras = """
                    (inscripcion.IDFacultad = 4 and inscripcion.Ins_Pla_ID = 1 and inscripcion.Ins_Car_ID = 3) or
                    (inscripcion.IDFacultad = 4 and inscripcion.Ins_Pla_ID = 1 and inscripcion.Ins_Car_ID = 4) or
                    (inscripcion.IDFacultad = 4 and inscripcion.Ins_Pla_ID = 3 and inscripcion.Ins_Car_ID = 1) or
                    (inscripcion.IDFacultad = 4 and inscripcion.Ins_Pla_ID = 5 and inscripcion.Ins_Car_ID = 1) or
                    (inscripcion.IDFacultad = 4 and inscripcion.Ins_Pla_ID = 6 and inscripcion.Ins_Car_ID = 1) or
                    (inscripcion.IDFacultad = 4 and inscripcion.Ins_Pla_ID = 6 and inscripcion.Ins_Car_ID = 2) or
                    (inscripcion.IDFacultad = 4 and inscripcion.Ins_Pla_ID = 7 and inscripcion.Ins_Car_ID = 1) or
                    (inscripcion.IDFacultad = 4 and inscripcion.Ins_Pla_ID = 8 and inscripcion.Ins_Car_ID = 2) or
     (inscripcion.IDFacultad = 4 and inscripcion.Ins_Pla_ID = 9 and inscripcion.Ins_Car_ID = 1) 
                    """
        

    if _idfacultad==5:
        facultades = [ 'fceadm' ]
        carreras = """
                    (inscripcion.IDFacultad = 5 and inscripcion.Ins_Pla_ID = 3 and inscripcion.Ins_Car_ID = 1) or
                    (inscripcion.IDFacultad = 5 and inscripcion.Ins_Pla_ID = 3 and inscripcion.Ins_Car_ID = 2)
                    """
        

    if _idfacultad==14:
        facultades = [ 'fcmadm' ]
        carreras = """
                    (inscripcion.IDFacultad =14 and inscripcion.Ins_Pla_ID = 1 and inscripcion.Ins_Car_ID = 1 ) or
                    (inscripcion.IDFacultad =14 and inscripcion.Ins_Pla_ID = 2 and inscripcion.Ins_Car_ID = 2 ) or
                    (inscripcion.IDFacultad =14 and inscripcion.Ins_Pla_ID = 5 and inscripcion.Ins_Car_ID = 1 )                  
                    """


    try:

        for lectivo_actual in range(36, 24, -1):  # Recorre desde 36 hasta 25, decrementando en 1    
       #for lectivo_actual in [36]:  # Recorre desde 35 hasta 25, decrementando en 1    
            # Lista de facultades
        
            eliminarRegistros(lectivo_actual,_idfacultad)
            with conexion.cursor() as cursor:
                for dbfacultad in facultades:
                    sql_query_2 = f"""
                        SELECT 
                        inscripcion.IDFacultad, inscripcion.IDDocumento, inscripcion.IDTipoDoc, 
                        (SELECT id_siu FROM `SIU-SIUM`.documento WHERE id_sium = inscripcion.IDTipoDoc) AS IDTipoDocSIU,
                        inscripcion.IDLectivo, inscripcion.Ins_Pla_ID, inscripcion.Ins_Car_ID,'' AS  IDLegajo, 
                        (select Lec_Reducido from {dbfacultad}.lectivo where IDLectivo  = {lectivo_actual}) 
                        AS anio_academico, DATE_FORMAT(inscripcion.fecha, '%Y-%m-%d') AS fecha_inscripcion,  
                        (SELECT id_siu FROM `SIU-SIUM`.ubicaciones WHERE id_sium = Ins_Geo_ID) AS ubicacion
                        FROM {dbfacultad}.inscripcion 
                        WHERE inscripcion.IDLectivo = {lectivo_actual} AND inscripcion.idfacultad = 
                        (SELECT idfacultad FROM {dbfacultad}.facultad LIMIT 1) 
                        and inscripcion.idlectivo = {lectivo_actual} and
                        (
                        {carreras}
                        )
                         
                    """
                    print(sql_query_2)
                    
                    cursor.execute(sql_query_2)
                    resultados_2 = cursor.fetchall()

                    for resultado_2 in resultados_2:
                        ALe_Car_ID = resultado_2["Ins_Car_ID"]
                        ALe_Pla_ID = resultado_2["Ins_Pla_ID"]
                        IDLectivo = resultado_2["IDLectivo"]
                        IDTipoDoc = resultado_2["IDTipoDoc"]
                        IDTipoDocSIU = resultado_2["IDTipoDocSIU"]
                        IDDocumento = resultado_2["IDDocumento"]
                        IDFacultad = resultado_2["IDFacultad"]
                        IDLegajo = resultado_2["IDLegajo"]
                        anio_academico = resultado_2["anio_academico"]
                        fecha_inscripcion = resultado_2["fecha_inscripcion"]
                        ubicacion = resultado_2["ubicacion"]

                        # primera_fila, ultima_fila = obtenerPlanSiu(conexion, dbfacultad, IDFacultad, IDDocumento, IDTipoDoc, ALe_Pla_ID, ALe_Car_ID)
                        # como eliminamos todos los registros que no sean el primero, buscar el primer registro no tiene mucho sentido  
                        # Procedemos a obtener  la carrera y plan siu de la matriculacion actual
                        #datosPlanCarreraSiu =  obtenerPlanSiuLectivoActual(conexion, dbfacultad, IDFacultad, IDDocumento, IDTipoDoc, ALe_Pla_ID, ALe_Car_ID,lectivo_actual)
                        
                        
                        datosPlanCarreraSiu =  obtenerPlanSiuDesdePropuesta(conexion,  IDFacultad,ALe_Pla_ID , ALe_Car_ID)

                        try:
                            plan_version_ingresoX = datosPlanCarreraSiu["plan_siu"]
                        except Exception as e:
                            print(f"Error al ejecutar la consulta1: {IDDocumento} {IDTipoDoc} {IDFacultad} {ALe_Pla_ID} {ALe_Car_ID}")
                            plan_version_ingresoX = "-100"


                        try:
                            propuestaX = datosPlanCarreraSiu["carrera_siu"]
                        except Exception as e:
                            print(f"Error al ejecutar la consulta3: {IDDocumento} {IDTipoDoc} {IDFacultad} {ALe_Pla_ID} {ALe_Car_ID}")
                            propuestaX = "-" + str(ALe_Car_ID) + ""


                        # try:
                        #     plan_version_actualX = ultima_fila["plan_siu"]
                        # except Exception as e:
                        #     # print(f"Error al ejecutar la consulta2: {IDDocumento} {IDTipoDoc} {IDFacultad} {ALe_Pla_ID} {ALe_Car_ID}")
                        #     plan_version_actualX = "-" + str(ALe_Pla_ID) + ""

                        # try:
                        #     plan_version_actual_fechaX = obtenerPrimeraFechaInscripcionCarreraActual(conexion, dbfacultad, IDFacultad, IDDocumento, IDTipoDoc, ALe_Pla_ID, ALe_Car_ID,lectivo_actual)
                        # except Exception as e:
                        #     # print(f"Error al ejecutar la consulta4: {IDDocumento} {IDTipoDoc}  {IDFacultad} {ALe_Pla_ID} {ALe_Car_ID}")
                        #     plan_version_actual_fechaX = obtenerfechaPrimeraInscripcionCarrera(conexion, dbfacultad, IDFacultad, IDDocumento, IDTipoDoc, ALe_Pla_ID, ALe_Car_ID,lectivo_actual)

                        # buscamos el proximo cambio de plan 


                        try:                                                             
                            nuevo_plan, nuevo_plan_fecha =  obtenerPrimeraOcurrenciaCambioDePlan(conexion, dbfacultad, IDFacultad, IDDocumento, IDTipoDoc, ALe_Pla_ID, ALe_Car_ID,lectivo_actual)
                            plan_version_actualX = nuevo_plan
                            plan_version_actual_fechaX = nuevo_plan_fecha
                    
                        except Exception as e:
                            print("Se ha producido una excepción:")
                            traceback.print_exc()
                            plan_version_actualX = ""
                            plan_version_actual_fechaX = ""

                        if(plan_version_actualX ==""):
                            plan_version_actualX = -1000
                            plan_version_actual_fechaX = "1901-01-01"
                        xxidlectivo , xxfecha = obtenerfechaPrimeraInscripcionCarreraLectivo(conexion, dbfacultad, IDFacultad, IDDocumento, IDTipoDoc, ALe_Pla_ID, ALe_Car_ID,lectivo_actual)

                        print(f" IDDocumento {IDDocumento} xxidlectivo {xxidlectivo}  xxfecha {xxfecha} " )

                        alumno = Alumno(
                            legajo=IDLegajo,
                            tipo_documento=IDTipoDocSIU,
                            nro_documento=IDDocumento,
                            propuesta=propuestaX,
                            plan_version_ingreso=plan_version_ingresoX,
                            plan_version_actual=plan_version_actualX,
                            plan_version_actual_fecha=plan_version_actual_fechaX,
                            ubicacion=ubicacion,
                            modalidad="P",
                            regular="S",
                            calidad="A",
                            # anio_academico=anio_academico,
                            anio_academico=xxfecha,
                            # fecha_inscripcion=fecha_inscripcion,
                            fecha_inscripcion=obtenerfechaPrimeraInscripcionCarrera(conexion, dbfacultad, IDFacultad, IDDocumento, IDTipoDoc, ALe_Pla_ID, ALe_Car_ID,lectivo_actual),
                            estado_inscripcion="A",
                            noreg_anio_academico=None,
                            noreg_fecha=None,
                            noreg_causa=None,
                            pasivo_fecha=None,
                            pasivo_motivos=None,
                            egre_titulo=None,
                            egre_fecha_egreso=None,
                            egre_nro_expediente=None,
                            egre_promedio=None,
                            egre_promedio_sin_aplazos=None,
                            egre_observaciones=None
                        )

                        insert_query = """
                            INSERT INTO `SIU-SIUM`.mig_alumnos (
                                legajo, tipo_documento, nro_documento, propuesta,
                                plan_version_ingreso, plan_version_actual, plan_version_actual_fecha,
                                ubicacion, modalidad, regular, calidad, anio_academico,
                                fecha_inscripcion, estado_inscripcion, noreg_anio_academico,
                                noreg_fecha, noreg_causa, pasivo_fecha, pasivo_motivo,
                                egre_titulo, egre_fecha_egreso, egre_nro_expediente,
                                egre_promedio, egre_promedio_sin_aplazos, egre_observaciones,ID_LECTIVO_SIUM,ID_LECTIVO_MATRICULACION,`_idfacultad`,`_idplan`,`_idcarrera`) VALUES (
                                %s, %s, %s, %s, IFNULL(%s, -1000), %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s,%s,%s,%s,%s,%s
                            )
                        """
                        cursor.execute(insert_query, (
                            alumno.legajo, alumno.tipo_documento, alumno.nro_documento, alumno.propuesta,
                            alumno.plan_version_ingreso, alumno.plan_version_actual, alumno.plan_version_actual_fecha,
                            alumno.ubicacion, alumno.modalidad, alumno.regular, alumno.calidad,
                            alumno.anio_academico, alumno.fecha_inscripcion, alumno.estado_inscripcion,
                            alumno.noreg_anio_academico, alumno.noreg_fecha, alumno.noreg_causa,
                            alumno.pasivo_fecha, alumno.pasivo_motivos, alumno.egre_titulo,
                            alumno.egre_fecha_egreso, alumno.egre_nro_expediente, alumno.egre_promedio,
                            alumno.egre_promedio_sin_aplazos, alumno.egre_observaciones,lectivo_actual,xxidlectivo
                            ,IDFacultad, ALe_Pla_ID, ALe_Car_ID
                        ))

            print("Datos insertados en la tabla mig_alumnos correctamente.")

            actualizarFechaPlanActual(conexion,_idfacultad)
            eliminarRegistrosQueNoSonPrimerAño(conexion,_idfacultad,)
            copiarRegistrosUnicosATablaParaSiu(conexion,_idfacultad)
            conexion.commit()
            print("actualizar fecha plan actual")
    except Exception as e:  # Captura cualquier otro tipo de excepción
        print(f"Ocurrió un error inesperado: {e}")   
    
conexion.close()
fin = datetime.now()

print(f"Inicio: {inicio}")
print(f"Fin: {fin}")
print(f"Duración: {fin - inicio}")   