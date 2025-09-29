# -*- coding: utf-8 -*-
import csv
import pymysql
import sys
import os


def obtenerPrimeraFechaInscripcion(conexion,facultad,idfacultad,iddocumento,idtipodoc,idplan,idcarrera):
    cursor = conexion.cursor()
    consulta = """
        select  DATE_FORMAT(inscripcion.fecha, '%d/%m/%Y') as fecha_inscripcion 
        from """ + facultad + """.inscripcion
        where inscripcion.IDFacultad = """ + str(idfacultad) + """ and inscripcion.IDDocumento = """+str(iddocumento) +""" and inscripcion.idtipodoc = """+str(idtipodoc) +"""
        and Ins_Pla_ID = """+str(idplan) +""" and Ins_Car_ID = """+str(idcarrera)+"""
        order by inscripcion.fecha asc limit 1"""

    cursor.execute(consulta)
    resultado = cursor.fetchone()
    fecha_inscripcion = ""

    if resultado:
        fecha_inscripcion = resultado['fecha_inscripcion']

    return fecha_inscripcion

def obtenerPlanSiu(conexion,facultad,idfacultad,iddocumento,idtipodoc,idplan,idcarrera):
    cursor = conexion.cursor()
    
    consulta = """
        select Lec_Reducido, carrera_siu, plan_siu, nombre_carrera, vinculo,DATE_FORMAT(inscripcion.fecha, '%d/%m/%Y') as fecha_inscripcion,inscripcion.ins_car_id
        from """ + facultad + """.inscripcion
        inner join `SIU-SIUM`.carreras_sium on inscripcion.IDFacultad = carreras_sium.idfacultad
        and inscripcion.Ins_Pla_ID = carreras_sium.idplan and inscripcion.Ins_Car_ID = carreras_sium.idcarrera
        inner join """ + facultad + """.lectivo on inscripcion.IDLectivo = lectivo.IDLectivo
        inner join `SIU-SIUM`.propuesta on inscripcion.IDFacultad = propuesta.idfacultad
        and inscripcion.Ins_Pla_ID = propuesta.id_plan and inscripcion.Ins_Car_ID = propuesta.idcarrera
        where inscripcion.IDFacultad = """ + str(idfacultad) + """ and inscripcion.IDDocumento = """+str(iddocumento) +""" and inscripcion.idtipodoc = """+str(idtipodoc) +"""
        and vinculo = (select vinculo from `SIU-SIUM`.carreras_sium s where s.IDFacultad =  """+ str(idfacultad) +""" and s.idplan = """+str(idplan) +""" and s.idcarrera = """+str(idcarrera)+""")
        order by inscripcion.fecha asc"""
    
    cursor.execute(consulta)
    
    primera_fila = None
    ultima_fila = None
    fecha_cambio_plan = ""
    # Recorrer los resultados y obtener la primera y la última fila
    filas = cursor.fetchall()
    if filas:
        primera_fila = filas[0]
        ultima_fila = filas[-1]

       
          

    return primera_fila, ultima_fila


class Alumno:
    def __init__(self, legajo, tipo_documento, nro_documento,propuesta, plan_version_ingreso,
                 plan_version_actual, plan_version_actual_fecha, ubicacion, modalidad,
                 regular, calidad, anio_academico, fecha_inscripcion, estado_inscripcion,
                 noreg_anio_academico, noreg_fecha, noreg_causa, pasivo_fecha,
                 pasivo_motivos, egre_titulo, egre_fecha_egreso, egre_nro_expediente,
                 egre_promedio, egre_promedio_sin_aplazos, egre_observaciones  ):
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
         

# Obtener el valor de idfacultad desde los argumentos de la línea de comandos
if len(sys.argv) < 3:
    print("Por favor, proporcione el valor de idfacultad como argumento de la línea de comandos y el idlectivo actual.")
    sys.exit(1)

dbfacultad = sys.argv[1]
lectivo_actual = sys.argv[2]

output_folder = os.path.join(os.getcwd(), 'output')
 
if not os.path.exists(output_folder):
    os.makedirs(output_folder)



conexion = pymysql.connect(
    host='tales.um.edu.ar',
    user='USUARIO',
    password='CLAVE',
    database='fcsadm',
    charset='utf8mb4',
    cursorclass=pymysql.cursors.DictCursor
)

try:
    with conexion.cursor() as cursor:
        sql_query_1 ="""
            SELECT 
            Ins_Pla_ID ,Ins_Car_ID 
            FROM """ + dbfacultad + """.inscripcion 
            inner join """ + dbfacultad + """.aluleg on inscripcion.IDFacultad  = aluleg.IDFacultad  and inscripcion.IDDocumento  = aluleg.IDDocumento  and inscripcion.IDTipoDoc  = aluleg.IDTipoDoc 
            where inscripcion.IDLectivo  = """+ lectivo_actual+""" and  inscripcion.idfacultad = 
            (select idfacultad 
            from """+ dbfacultad +""".facultad 
            limit 1 )   group by Ins_Pla_ID ,Ins_Car_ID 
        """
        cursor.execute(sql_query_1)
        resultados_agrupado = cursor.fetchall()
        for item in resultados_agrupado:
            xCarrera = item["Ins_Car_ID"]
            xPlan = item["Ins_Pla_ID"]

            sql_query_2 = """
                SELECT 
                inscripcion.IDFacultad ,inscripcion.IDDocumento ,  inscripcion.IDTipoDoc , (select id_siu from `SIU-SIUM`.documento WHERE id_sium = inscripcion.IDTipoDoc )  as IDTipoDocSIU ,inscripcion.IDLectivo ,inscripcion.Ins_Pla_ID ,inscripcion.Ins_Car_ID, aluleg.IDLegajo , YEAR(inscripcion.fecha) as anio_academico,DATE_FORMAT(inscripcion.fecha, '%d/%m/%Y') as fecha_inscripcion,  (SELECT id_siu FROM `SIU-SIUM`.ubicaciones where id_sium = Ins_Geo_ID  )  as ubicacion
                FROM """ + dbfacultad + """.inscripcion 
                inner join """ + dbfacultad + """.aluleg on inscripcion.IDFacultad  = aluleg.IDFacultad  and inscripcion.IDDocumento  = aluleg.IDDocumento  and inscripcion.IDTipoDoc  = aluleg.IDTipoDoc 
                where inscripcion.IDLectivo  = """+ lectivo_actual+""" and  inscripcion.idfacultad = 
                (select idfacultad from """+ dbfacultad +""".facultad limit 1 ) 
                and  Ins_Pla_ID = """+ str(xPlan) +""" and Ins_Car_ID = """ + str(xCarrera) + """
                order by aluleg.idlegajo desc 
            """
            
            cursor.execute(sql_query_2)
            resultados_2 = cursor.fetchall()
            valores_csv = []
            total_resultados_2 = len(resultados_2)
            progreso_actual = 0

            for resultado_2 in resultados_2:
                progreso_actual += 1
                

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
                
                # print ( f"XX {dbfacultad},{IDFacultad},{IDDocumento},{IDTipoDoc},{xPlan},{xCarrera}")
                primera_fila , ultima_fila  = obtenerPlanSiu(conexion,dbfacultad,IDFacultad,IDDocumento,IDTipoDoc,xPlan,xCarrera)
        
                try:
                    plan_version_ingresoX= primera_fila["plan_siu"]
                except Exception as e:
                    print(f"Error al ejecutar la consulta1: {IDDocumento} {IDTipoDoc}  {xPlan} {xCarrera} ")
                    plan_version_ingresoX = "XXX"


                try:
                    plan_version_actualX=ultima_fila["plan_siu"]
                except Exception as e:
                    print(f"Error al ejecutar la consulta2: {IDDocumento} {IDTipoDoc}  {xPlan} {xCarrera} ")
                    plan_version_actualX = "XXX"


                try:
                    propuestaX= ultima_fila["carrera_siu"]
                except Exception as e:
                    print(f"Error al ejecutar la consulta3: {IDDocumento} {IDTipoDoc}  {xPlan} {xCarrera} ")
                    propuestaX = "XXX"
            
                plan_version_actual_fechaX = ""
                if plan_version_actualX != plan_version_ingresoX:
                    plan_version_actual_fechaX=obtenerPrimeraFechaInscripcion(conexion,dbfacultad,IDFacultad,IDDocumento,IDTipoDoc,xPlan,xCarrera)
                
                alumno = Alumno(
                    legajo= IDLegajo,
                    tipo_documento= IDTipoDocSIU ,
                    nro_documento=IDDocumento ,
                    propuesta= propuestaX,
                    plan_version_ingreso=plan_version_ingresoX ,
                    plan_version_actual=plan_version_actualX,
                    plan_version_actual_fecha=plan_version_actual_fechaX,
                    ubicacion=ubicacion,
                    modalidad="P",
                    regular="S",
                    calidad="A",
                    anio_academico=anio_academico,
                    fecha_inscripcion=fecha_inscripcion,
                    estado_inscripcion="A",
                    noreg_anio_academico="",
                    noreg_fecha="",
                    noreg_causa="",
                    pasivo_fecha="",
                    pasivo_motivos="",
                    egre_titulo="",
                    egre_fecha_egreso="",
                    egre_nro_expediente="",
                    egre_promedio="",
                    egre_promedio_sin_aplazos="",
                    egre_observaciones="",
                )



                valores_csv.append([
                        alumno.legajo, alumno.tipo_documento, alumno.nro_documento, alumno.propuesta,
                        alumno.plan_version_ingreso, alumno.plan_version_actual, alumno.plan_version_actual_fecha,
                        alumno.ubicacion, alumno.modalidad, alumno.regular, alumno.calidad,
                        alumno.anio_academico, alumno.fecha_inscripcion, alumno.estado_inscripcion,
                        alumno.noreg_anio_academico, alumno.noreg_fecha, alumno.noreg_causa,
                        alumno.pasivo_fecha, alumno.pasivo_motivos, alumno.egre_titulo,
                        alumno.egre_fecha_egreso, alumno.egre_nro_expediente, alumno.egre_promedio,
                        alumno.egre_promedio_sin_aplazos, alumno.egre_observaciones 
                    ])

            
            nombre_archivo = os.path.join(output_folder, f"matriculacion_{dbfacultad}_Carrera_{xCarrera}_Plan_{xPlan}.csv")
            # nombre_archivo = os.path.join(output_folder, "matriculacion_"+dbfacultad+".csv")

            print("---- Nombre del archivo:", nombre_archivo)
            with open(nombre_archivo, mode='w', newline='', encoding='utf-8') as archivo_csv:
                escritor_csv = csv.writer(archivo_csv, delimiter='|')

                escritor_csv.writerow([
                    "legajo", "tipo_documento", "nro_documento", "propuesta",
                    "plan_version_ingreso", "plan_version_actual", "plan_version_actual_fecha",
                    "ubicacion", "modalidad", "regular", "calidad", "anio_academico",
                    "fecha_inscripcion", "estado_inscripcion", "noreg_anio_academico",
                    "noreg_fecha", "noreg_causa", "pasivo_fecha", "pasivo_motivos",
                    "egre_titulo", "egre_fecha_egreso", "egre_nro_expediente",
                    "egre_promedio", "egre_promedio_sin_aplazos", "egre_observaciones" 
                ])

                for fila in valores_csv:
                    escritor_csv.writerow(fila)

        print("Se han guardado los resultados en el archivo '"+ nombre_archivo +".")

finally:
    conexion.close()