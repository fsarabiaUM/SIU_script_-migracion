import mysql.connector
from mysql.connector import Error

class MigradorActas:
    def __init__(self, host, user, password, database):
        # self.facultades = {
        #     'FAUD': {'id': 2, 'tabla_regularidad': '`SIU-SIUM`.SIUM_fauadm_regularidad','schema':'fauadm', 'tabla_inscripcion': '`SIU-SIUM`.SIUM_fauadm_inscripcion'},
        #     'FCJS': {'id': 3, 'tabla_regularidad': '`SIU-SIUM`.SIUM_fcjsadm_regularidad','schema':'fcjsadm', 'tabla_inscripcion': '`SIU-SIUM`.SIUM_fcjsadm_inscripcion'},
        #     'FCM': {'id': 14, 'tabla_regularidad': '`SIU-SIUM`.SIUM_fcmadm_regularidad','schema':'fcmadm', 'tabla_inscripcion': '`SIU-SIUM`.SIUM_fcmadm_inscripcion'},
        #     'FCS': {'id': 4, 'tabla_regularidad': '`SIU-SIUM`.SIUM_fcsadm_regularidad','schema':'fcsadm', 'tabla_inscripcion': '`SIU-SIUM`.SIUM_fcsadm_inscripcion'},
        #     'FCE': {'id': 5, 'tabla_regularidad': '`SIU-SIUM`.SIUM_fceadm_regularidad','schema':'fceadm', 'tabla_inscripcion': '`SIU-SIUM`.SIUM_fceadm_inscripcion'},
        #     'FI': {'id': 1, 'tabla_regularidad': '`SIU-SIUM`.SIUM_fiadm_regularidad','schema':'fiadm', 'tabla_inscripcion': '`SIU-SIUM`.SIUM_fiadm_inscripcion'}
        # }

        self.facultades = {
        #'FAUD': {'id': 2, 'tabla_regularidad': '`SIU-SIUM`.SIUM_fauadm_regularidad','schema':'fauadm', 'tabla_inscripcion': '`SIU-SIUM`.SIUM_fauadm_inscripcion'},,
         'FCS': {'id': 4, 'tabla_regularidad': '`SIU-SIUM`.SIUM_fcsadm_regularidad','schema':'fcsadm', 'tabla_inscripcion': '`SIU-SIUM`.SIUM_fcsadm_inscripcion'},
       }

        try:
            self.conexion = mysql.connector.connect(
                host="192.168.1.3",
                user="root",
                password="qmzp1029",
                database="fcsadm"
            )
            if self.conexion.is_connected():
                print("Conexión exitosa a la base de datos")
        except Error as e:
            print(f"Error al conectar a la base de datos: {e}")
            self.conexion = None

    def actualizar_escala_notas(self, facultad):
        """Actualiza la escala de notas según la facultad y fechas"""
        if not self.conexion:
            print("No hay conexión a la base de datos.")
            return
        config = self.facultades[facultad]
        facultad_id = config['id']
        cursor = self.conexion.cursor()
        try:
            if facultad_id == 1:  # FI
                cursor.execute("UPDATE `SIU-SIUM`.mig_acta_cursada_promocion SET escala_nota = 133   WHERE _idfacultad = 1 AND fecha <= '2012-09-14'")
                cursor.execute("UPDATE `SIU-SIUM`.mig_acta_cursada_promocion SET escala_nota = 133  WHERE _idfacultad = 1 AND fecha >= '2012-09-15'")
            elif facultad_id == 5:  # FCE
                cursor.execute("UPDATE `SIU-SIUM`.mig_acta_cursada_promocion SET escala_nota = 133 WHERE _idfacultad = 5 AND fecha <= '2014-10-29'")
                cursor.execute("UPDATE `SIU-SIUM`.mig_acta_cursada_promocion SET escala_nota = 133 WHERE _idfacultad = 5 AND fecha >= '2014-10-30'")
            elif facultad_id == 2:  # FAUD
                cursor.execute("UPDATE `SIU-SIUM`.mig_acta_cursada_promocion SET escala_nota = 133  WHERE _idfacultad = 2")
            elif facultad_id == 14:  # FCM
                cursor.execute("UPDATE `SIU-SIUM`.mig_acta_cursada_promocion SET escala_nota = 133 WHERE _idfacultad = 14 AND fecha <= '2012-03-31'")
                cursor.execute("UPDATE `SIU-SIUM`.mig_acta_cursada_promocion SET escala_nota = 133 WHERE _idfacultad = 14 AND fecha >= '2012-04-01'")
            elif facultad_id == 4:  # FCS
                cursor.execute("UPDATE `SIU-SIUM`.mig_acta_cursada_promocion SET escala_nota = 133 WHERE _idfacultad = 4 AND fecha <= '2012-03-31'")
                cursor.execute("UPDATE `SIU-SIUM`.mig_acta_cursada_promocion SET escala_nota = 133 WHERE _idfacultad = 4 AND fecha >= '2012-04-01'")
            elif facultad_id == 3:  # FCJS
                cursor.execute("UPDATE `SIU-SIUM`.mig_acta_cursada_promocion SET escala_nota = 133 WHERE _idfacultad = 3 AND fecha <= '2014-10-31'")
                cursor.execute("UPDATE `SIU-SIUM`.mig_acta_cursada_promocion SET escala_nota = 133 WHERE _idfacultad = 3 AND fecha >= '2014-11-01'")

            self.conexion.commit()  

            print(f"Escala de notas actualizada para {facultad} (ID: {facultad_id})")
        except Error as e:
            print(f"Error al actualizar escala de notas para {facultad}: {e}")
            self.conexion.rollback()
        finally:
            cursor.close()


    def verificar_fechas_vigencia(self, facultad):
        """Verifica fechas de vigencia, caso de encontrar insconsistencias calcula la fecha de vigencia correcta"""
        if not self.conexion:
            print("No hay conexión a la base de datos.")
            return
        config = self.facultades[facultad]
        facultad_id = config['id']

        cursor = self.conexion.cursor()
        try:
            update_query = f"""
            UPDATE `SIU-SIUM`.mig_acta_cursada_promocion 
            SET fecha_vigencia = CASE 
                                    WHEN MONTH(fecha) <= 6 THEN DATE_ADD(fecha, INTERVAL 2 YEAR)
                                    ELSE DATE_ADD(fecha, INTERVAL 3 YEAR)
                                END
            WHERE _IDFacultad = {facultad_id}
            AND fecha > fecha_vigencia;
            """
            cursor.execute(update_query)
            self.conexion.commit()
            print(f"Corregida las fechas de regularidad para {facultad}")
        except Error as e:
            print(f"Error al corregir las fechas para {facultad}: {e}")
            self.conexion.rollback()
        finally:
            cursor.close()





    def asignar_numeros_acta(self, facultad):
        """Asigna números de acta consecutivos según facultad"""
        if not self.conexion:
            print("No hay conexión a la base de datos.")
            return
        config = self.facultades[facultad]
        facultad_id = config['id']
        # valores_iniciales = {2: 100000, 3: 200000, 14: 300000, 4: 400000, 5: 500719, 1: 600000}
        valores_iniciales = {2: 107588, 3: 203207, 14: 300000, 4: 407623, 5: 500719, 1: 600000}
        valor_inicial = valores_iniciales.get(facultad_id, 0)
        if valor_inicial == 0:
            print(f"No hay valor inicial para facultad {facultad}")
            return

        cursor = self.conexion.cursor()
        try:
            update_query = f"""
            UPDATE `SIU-SIUM`.mig_acta_cursada_promocion a
            JOIN (
                SELECT anio_academico, fecha, _geo_id, actividad_codigo,
                    ({valor_inicial} + (@rownum := @rownum + 1) - 1) AS nro_acta_generado
                FROM (
                    SELECT DISTINCT anio_academico, fecha, _geo_id, actividad_codigo
                    FROM `SIU-SIUM`.mig_acta_cursada_promocion
                    WHERE nro_acta = '0'
                    AND _idfacultad = {facultad_id}
                    ORDER BY anio_academico, fecha, _geo_id, actividad_codigo
                ) t, (SELECT @rownum := 0) r
            ) g
            ON a.anio_academico = g.anio_academico
            AND a.fecha = g.fecha
            AND a._geo_id = g._geo_id
            AND a.actividad_codigo = g.actividad_codigo
            SET a.nro_acta = g.nro_acta_generado
            WHERE a.nro_acta = '0' AND a._idfacultad = {facultad_id}
            """
            cursor.execute(update_query)
            self.conexion.commit()
            print(f"Números de acta asignados para {facultad}")
        except Error as e:
            print(f"Error al asignar números de acta para {facultad}: {e}")
            self.conexion.rollback()
        finally:
            cursor.close()

    def eliminar_actas_existentes(self, facultad):
        """Elimina actas existentes para la facultad y a partir de un año lectivo mínimo"""
        if not self.conexion:
            print("No hay conexión a la base de datos.")
            return
        config = self.facultades[facultad]
        facultad_id = config['id']
        cursor = self.conexion.cursor()
        try:
            delete_query = f"""
            DELETE FROM `SIU-SIUM`.mig_acta_cursada_promocion
            WHERE _IDFacultad = {facultad_id}
            """
            cursor.execute(delete_query)
            self.conexion.commit()
            print(f"Registros existentes eliminados para {facultad}")
        except Error as e:
            print(f"Error al eliminar actas existentes para {facultad}: {e}")
            self.conexion.rollback()
        finally:
            cursor.close()

    def insertar_actas_desde_regularidad(self, facultad):
        """Inserta actas desde la tabla de regularidad de la facultad"""
        if not self.conexion:
            print("No hay conexión a la base de datos.")
            return
        config = self.facultades[facultad]
        tabla_regularidad = config['tabla_regularidad']
        tabla_inscripcion = config['tabla_inscripcion']
        schema = config['schema']
        cursor = self.conexion.cursor()
        try:
            insert_query = f"""
                insert ignore into `SIU-SIUM`.mig_acta_cursada_promocion( 
                `origen`,`nro_acta` ,`fecha`  ,`renglones_folio` ,`nro_libro` 
                ,`nro_tomo`  ,`comision_nombre`  ,`anio_academico`  ,`periodo_lectivo_nombre` ,`actividad_codigo`
                ,`tipo_documento`  ,`nro_documento` ,`propuesta`   ,`plan_version`  ,`folio_fisico`  ,`folio`  ,`renglon` 
                 ,`pct_asistencia`  ,`cond_regularidad`  ,`fecha_vigencia`  ,`escala_nota`  ,`nota`  ,`resultado`  ,`observaciones` ,`_IDDocumento`  ,`_IDTipoDoc`  ,`_IDLectivo` ,`_IDFacultad`  ,`_IDPlan` ,`_IDMateria`,`_nro_libro`,`_idcarrera_actividad`,`_geo_id`,`_plan_inscripcion`,`_carrera_inscripcion`)
                select
                'R' as origen
               -- ,	concat(year(r.fecha), '_', a.codigo ) as nro_acta
               , 0 as nro_acta
                , case 	
                when  not fecha between fecini and fecfin  THEN date_add(fecfin , interval -1 DAY)
                when fecha between fecini and fecfin then fecha
                end as fecha,
                20 as reglones_folio,
                concat( 'R_' ,facultad_raiz.Fac_Acron, '_',(select geografica.Geo_Iniciales from {schema}.geografica where geografica.Geo_ID = COALESCE((select i.Ins_Geo_ID from {tabla_inscripcion} i where i.IDDocumento = r.IDDocumento and i.IDTipoDoc = r.IDTipoDoc and i.IDLectivo = r.IDLectivo limit 1 ), 1) limit 1), '_', lectivo.lec_reducido) as nro_libro
                ,	1 as nro_tomo
                ,	COALESCE((SELECT nombre FROM `SIU-SIUM`.mig_comisiones  
                WHERE mig_comisiones.`_idfacultad` = a.`_idfacultad` 
                and `SIU-SIUM`.mig_comisiones.`_codigo_plan` = a.codigo_plan
                and mig_comisiones.anio_academico = lectivo.lec_reducido
                and mig_comisiones.`_idmateria` = r.IDMateria   
                 and mig_comisiones.`_geo_id` = COALESCE((select i.Ins_Geo_ID from {tabla_inscripcion} i where i.IDDocumento = r.IDDocumento and i.IDTipoDoc = r.IDTipoDoc and i.IDLectivo = r.IDLectivo limit 1 ), 1)  
                LIMIT 1),-100) AS comision_nombre
                ,	lectivo.lec_reducido
                ,	COALESCE((SELECT periodo_lectivo_nombre FROM `SIU-SIUM`.mig_comisiones  
                WHERE mig_comisiones.`_idfacultad` = a.`_idfacultad` 
                and `SIU-SIUM`.mig_comisiones.`_codigo_plan` = a.codigo_plan
                and mig_comisiones.anio_academico = lectivo.lec_reducido
                and mig_comisiones.`_idmateria` = r.IDMateria   
                LIMIT 1 ),-100) AS periodo_lectivo_nombre
                ,	a.codigo as actividad_codigo
                ,	COALESCE((select id_siu from `SIU-SIUM`.documento where documento.id_sium = r.IDTipoDoc) ,-100) as tipo_documento
                ,	r.IDDocumento as nro_documento
                ,	COALESCE(
                (select carrera_siu 
                from `SIU-SIUM`.propuesta 
                where ltrim(rtrim(codigo_plan_0)) = ltrim(rtrim( SUBSTRING_INDEX(
                (SELECT codigo 
                FROM `SIU-SIUM`.actividades 
                WHERE actividades._idfacultad = r.idfacultad 
                AND actividades._idplan = r.`_idplan_inscripcion`
                and actividades.`_idcarrera` = r.`_idcarrera_inscripcion` 
                AND actividades._idmateria = r.idmateria LIMIT 1), 
                '-', 
                1
                )
                )) 
                limit 1 ) ,-100) as propuesta
                ,
                COALESCE(
( 
select plan_siu from `SIU-SIUM`.propuesta where 
propuesta.idfacultad = a._idfacultad
and propuesta.id_plan= a._idplan
and propuesta.idcarrera= a._idcarrera
 limit 1) ,-100) as plan_version
                ,	null as folio_fisico
                ,	-1 as folio
                ,	-1 as renglon
                ,	100 as pct_asistencia
                ,	'4' cond_regularidad
                ,	r.Reg_Vencimiento 
                ,	114 as escala_nota
                ,	'AP' as nota
                ,	'A' as resultado
                ,	'' as observaciones ,
                r.IDDocumento,
                r.IDTipoDoc,
                r.IDLectivo,
                r.IDFacultad,
                r.IDPlan,
                r.IDMateria,
                (
                select
                concat('R_', facultad_raiz.Fac_Acron, '_', lectivo.lec_reducido) ) as nro_libro,
                a.`_idcarrera`,
                COALESCE((select i.Ins_Geo_ID from {tabla_inscripcion} i where i.IDDocumento = r.IDDocumento and i.IDTipoDoc = r.IDTipoDoc and i.IDLectivo = r.IDLectivo limit 1 ), 1) as geo_id,_idplan_inscripcion,_idcarrera_inscripcion
                from
                {tabla_regularidad} r
                inner join `SIU-SIUM`.actividades a on
                r.IDFacultad = a.`_idfacultad`
                AND a._idplan = r.`_idplan_inscripcion`
                and a.`_idcarrera` = r.`_idcarrera_inscripcion` 
                and r.IDMateria = a.`_idmateria`
inner join `SIU-SIUM`.propuesta pp
on a._idfacultad   = pp.idfacultad  
and a._idplan  =  pp.id_plan 
and a._idcarrera  = pp.idcarrera 
                left join {schema}.facultad facultad_raiz
                on
                r.idfacultad = facultad_raiz.idfacultad
                left join {schema}.lectivo
                on
                r.IDLectivo = lectivo.IDLectivo
                where
                r.IDFacultad = (
                select
                `_idfacultad`
                from
                {schema}.facultad)
                and not r.fecha is null
         
            """
            print(insert_query)
            cursor.execute(insert_query)
            self.conexion.commit()
            print(f"Actas insertadas desde regularidad para {facultad}")
        except Error as e:
            print(f"Error al insertar actas para {facultad}: {e}")
            self.conexion.rollback()
        finally:
            cursor.close()


    def cerrar_conexion(self):
        if self.conexion and self.conexion.is_connected():
            self.conexion.close()
            print("Conexión cerrada")


if __name__ == "__main__":
    try:
        migrador = MigradorActas(
            host='tales.um.edu.ar',
            user='root',
            password='qmzp1029',
            database='fcsadm'
        )

        if migrador.conexion:
            for facultad in migrador.facultades.keys():
                print(f"Procesando facultad: {facultad}")
                migrador.eliminar_actas_existentes(facultad)
                migrador.insertar_actas_desde_regularidad(facultad)
                migrador.actualizar_escala_notas(facultad)
                migrador.asignar_numeros_acta(facultad)
                migrador.verificar_fechas_vigencia(facultad)

            migrador.cerrar_conexion()
    except Exception as e:
        print(f"Ocurrió un error inesperado: {e}")