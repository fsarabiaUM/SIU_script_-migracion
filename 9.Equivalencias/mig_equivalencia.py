# -*- coding: utf-8 -*-
import pymysql
from pymysql import Error

class MigradorEquivalencias:
    def __init__(self):
        self.conexion = None
        self.facultades = {
              'fceadm': {
                  'id': 5,
                  'escalas': {
                      'fecha_corte': '2014-10-29',
                      'antes': 115,
                      'despues': 116
                  },
                  'schema': 'fceadm',
                  'tabla_calificacion': '`SIU-SIUM`.SIUM_fceadm_calificacion',
                  'para_migrar': True 
              },
             'fiadm': {
                 'id': 1,
                 'escalas': {
                     'fecha_corte': '2012-09-14',
                     'antes': 113,
                     'despues': 114
                 },
                 'schema': 'fiadm',
                 'tabla_calificacion': '`SIU-SIUM`.SIUM_fiadm_calificacion' ,
                  'para_migrar': True 
             }
              ,
              'fauadm': {
                  'id': 2,
                  'escalas': {
                      'valor_unico': 117
                  },
                  'schema': 'fauadm',
                  'tabla_calificacion': '`SIU-SIUM`.SIUM_fauadm_calificacion' ,
                  'para_migrar': False 
              },
              'fcmadm': {
                  'id': 14,
                  'escalas': {
                      'fecha_corte': '2012-03-31',
                      'antes': 120,
                      'despues': 121
                  },
                  'schema': 'fcmadm',
                  'tabla_calificacion': '`SIU-SIUM`.SIUM_fcmadm_calificacion' ,
                  'para_migrar': False 
              },
             'fcsadm': {
                 'id': 4,
                 'escalas': {
                     'fecha_corte': '2012-03-31',
                     'antes': 122,
                     'despues': 123
                 },
                 'schema': 'fcsadm',
                 'tabla_calificacion': '`SIU-SIUM`.SIUM_fcsadm_calificacion' ,
                  'para_migrar': False 
             },
              'fcjsadm': {
                  'id': 3,
                  'escalas': {
                      'fecha_corte': '2014-10-31',
                      'antes': 119,
                      'despues': 118
                  },
                  'schema': 'fcjsadm',
                  'tabla_calificacion': ' `SIU-SIUM`.SIUM_fcjsadm_calificacion',
                  'para_migrar': False    
              }
        }

    def conectar(self):
        """Establece conexión con la base de datos"""
        try:
            self.conexion = pymysql.connect(
                host='tales.um.edu.ar',
                user='root',
                password='qmzp1029',
                database='fcsadm',
                charset='utf8mb4',
                cursorclass=pymysql.cursors.DictCursor
            )
            return True
        except Error as e:
            print(f"Error al conectar: {e}")
            return False

    def generar_consulta_equivalencias_externas(self, facultad):
        """Genera la consulta SQL para equivalencias externas"""
        config = self.facultades[facultad]
        schema = config['schema']
        facultad_id = config['id']
        tabla_calificacion = config['tabla_calificacion']
        return f"""
        INSERT INTO `SIU-SIUM`.mig_equivalencia (
            tipo_documento, nro_documento, propuesta_alumno, plan_version, fecha_tramite,
            origen, documento_numero, documento_fecha, documento_tipo, institucion,
            responsable_academica, convenio, propuesta_origen, plan_origen, observaciones,
            elemento, instancia, fecha_otorgada, escala_nota, nota, resultado,
            fecha_vigencia, temas_a_rendir, actividad_ext, fecha_ext, nota_ext,
            libro_ext, acta_ext, folio_ext, actividad_int, fecha_int, nota_int,
            origen_int, resultado_int, _idfacultad, es_externa,calificacion_id
        )
        SELECT 
            COALESCE((SELECT id_siu FROM `SIU-SIUM`.documento 
                     WHERE documento.id_sium = calificacion_raiz.IDTipoDoc), -100) as tipo_documento,
            calificacion_raiz.IDDocumento as nro_documento,
            COALESCE((
                SELECT carrera_siu FROM `SIU-SIUM`.propuesta 
                WHERE LTRIM(RTRIM(codigo_plan_0)) = LTRIM(RTRIM(
                    SUBSTRING_INDEX(
                        (SELECT codigo FROM `SIU-SIUM`.actividades 
                         WHERE actividades._idfacultad = calificacion_raiz.idfacultad 
                         AND actividades._idplan = calificacion_raiz.idplan 
                         AND actividades.`_idcarrera` = calificacion_raiz.inscripcion_carrera
                         AND actividades._idmateria = calificacion_raiz.idmateria LIMIT 1), 
                        '-', 
                        1
                    )
                )) LIMIT 1), -100) as propuesta_alumno,
            COALESCE(( 
                SELECT plan_siu FROM `SIU-SIUM`.propuesta 
                WHERE LTRIM(RTRIM(codigo_plan_0)) = LTRIM(RTRIM(
                    SUBSTRING_INDEX(
                        (SELECT codigo FROM `SIU-SIUM`.actividades 
                         WHERE actividades._idfacultad = calificacion_raiz.idfacultad 
                         AND actividades._idplan = calificacion_raiz.idplan 
                         AND actividades.`_idcarrera` = calificacion_raiz.inscripcion_carrera
                         AND actividades._idmateria = calificacion_raiz.idmateria LIMIT 1), 
                        '-', 
                        1
                    )
                )) LIMIT 1), -100) as plan_version,
            calificacion_raiz.fecha as fecha_tramite,
            6 as origen,  -- 6 = Externa
            '' as documento_numero,
            NULL as documento_fecha,
            NULL as documento_tipo,
            NULL as institucion,
            NULL as responsable_academica,  
            NULL as convenio,
            NULL as propuesta_origen,
            NULL as plan_origen,
            '' as observaciones,
            IFNULL((SELECT elemento FROM `SIU-SIUM`.sga_elementos 
             WHERE codigo = a.codigo LIMIT 1),  -100)  as  elemento,
            10 as instancia,  -- 10 = Equivalencia total
            calificacion_raiz.fecha as fecha_otorgada,
            -100 as escala_nota,
            calificacion_raiz.calif as nota,
            'A' as resultado,  -- A (Aprobado)
            NULL as fecha_vigencia,
            '' as temas_a_rendir,
            'Materia externa S/N' as actividad_ext,
            pase_eq.PEq_FechaOriginal as fecha_ext,
            pase_eq.Peq_CalifOriginal as nota_ext,
            pase_eq.PEq_LibroOriginal as libro_ext,
            CONCAT(pase_eq.PEq_LibroOriginal, '_', pase_eq.PEq_FolioOriginal) as acta_ext,
            pase_eq.PEq_FolioOriginal as folio_ext,
            '' as actividad_int,
            NULL as fecha_int,
            '' as nota_int,
            '' as origen_int,
            '' as resultado_int,
            {facultad_id} as _idfacultad,
            'S' as es_externa,
            calificacion_raiz.id
        FROM {tabla_calificacion} as calificacion_raiz
        INNER JOIN {schema}.paseequivalencia pase_eq
            ON pase_eq.PEq_Per_ID = calificacion_raiz.IDDocumento
            AND pase_eq.PEq_Doc_ID = calificacion_raiz.IDTipoDoc
            AND pase_eq.PEq_Mat_ID = calificacion_raiz.IDMateria
            AND pase_eq.PEq_Fecha = calificacion_raiz.fecha
        INNER JOIN {schema}.lectivo
            ON calificacion_raiz.fecha BETWEEN lectivo.fecini AND lectivo.fecfin
        INNER JOIN {schema}.facultad
            ON calificacion_raiz.idfacultad = facultad.idfacultad
        INNER JOIN `SIU-SIUM`.actividades a 
            ON calificacion_raiz.IDFacultad = a._idfacultad
            AND calificacion_raiz.IDPlan = a._idplan
            AND calificacion_raiz.IDMateria = a._idmateria
        LEFT JOIN (
            SELECT i1.* FROM {schema}.inscripcion i1
            INNER JOIN (
                SELECT IDDocumento, IDTipoDoc, IDFacultad, MAX(IDLectivo) as max_lectivo
                FROM {schema}.inscripcion
                GROUP BY IDDocumento, IDTipoDoc, IDFacultad
            ) i2 ON i1.IDDocumento = i2.IDDocumento 
                AND i1.IDTipoDoc = i2.IDTipoDoc 
                AND i1.IDFacultad = i2.IDFacultad 
                AND i1.IDLectivo = i2.max_lectivo
        ) ins ON ins.IDDocumento = calificacion_raiz.IDDocumento 
            AND ins.IDTipoDoc = calificacion_raiz.IDTipoDoc 
            AND ins.IDFacultad = calificacion_raiz.IDFacultad
        WHERE
            pase_eq.PEq_Fac_ID = {facultad_id}
            AND calificacion_raiz.IDFacultad = {facultad_id}
            AND {schema}.lectivo.Lec_Reducido >= 2014
        ORDER BY calificacion_raiz.fecha, calificacion_raiz.id
        """

    # def generar_consulta_equivalencias_internas(self, facultad):
    #     """Genera la consulta SQL para equivalencias internas"""
    #     config = self.facultades[facultad]
    #     schema = config['schema']
    #     facultad_id = config['id']
        
    #     return f"""
    #     INSERT INTO `SIU-SIUM`.mig_equivalencia (
    #         tipo_documento, nro_documento, propuesta_alumno, plan_version, fecha_tramite,
    #         origen, documento_numero, documento_fecha, documento_tipo, institucion,
    #         responsable_academica, convenio, propuesta_origen, plan_origen, observaciones,
    #         elemento, instancia, fecha_otorgada, escala_nota, nota, resultado,
    #         fecha_vigencia, temas_a_rendir, actividad_ext, fecha_ext, nota_ext,
    #         libro_ext, acta_ext, folio_ext, actividad_int, fecha_int, nota_int,
    #         origen_int, resultado_int, _idfacultad, es_externa
    #     )
    #     SELECT 
    #         COALESCE((SELECT id_siu FROM `SIU-SIUM`.documento 
    #                  WHERE documento.id_sium = calificacion_raiz.IDTipoDoc), -100) as tipo_documento,
    #         calificacion_raiz.IDDocumento as nro_documento,
    #         COALESCE((
    #             SELECT carrera_siu FROM `SIU-SIUM`.propuesta 
    #             WHERE LTRIM(RTRIM(codigo_plan_0)) = LTRIM(RTRIM(
    #                 SUBSTRING_INDEX(
    #                     (SELECT codigo FROM `SIU-SIUM`.actividades 
    #                      WHERE actividades._idfacultad = calificacion_raiz.idfacultad 
    #                      AND actividades._idplan = calificacion_raiz.idplan 
    #                      AND actividades.`_idcarrera` = calificacion_raiz.inscripcion_carrera
    #                      AND actividades._idmateria = calificacion_raiz.idmateria LIMIT 1), 
    #                     '-', 
    #                     1
    #                 )
    #             )) LIMIT 1), -100) as propuesta_alumno,
    #         COALESCE(( 
    #             SELECT plan_siu FROM `SIU-SIUM`.propuesta 
    #             WHERE LTRIM(RTRIM(codigo_plan_0)) = LTRIM(RTRIM(
    #                 SUBSTRING_INDEX(
    #                     (SELECT codigo FROM `SIU-SIUM`.actividades 
    #                      WHERE actividades._idfacultad = calificacion_raiz.idfacultad 
    #                      AND actividades._idplan = calificacion_raiz.idplan 
    #                      AND actividades.`_idcarrera` = calificacion_raiz.inscripcion_carrera
    #                      AND actividades._idmateria = calificacion_raiz.idmateria LIMIT 1), 
    #                     '-', 
    #                     1
    #                 )
    #             )) LIMIT 1), -100) as plan_version,
    #         calificacion_raiz.fecha as fecha_tramite,
    #         1 as origen,  -- 1 = Interna
    #         '' as documento_numero,
    #         NULL as documento_fecha,
    #         NULL as documento_tipo,
    #         NULL as institucion,
    #         NULL as responsable_academica,  
    #         NULL as convenio,
    #         NULL as propuesta_origen,
    #         NULL as plan_origen,
    #         CONCAT('Libro:', calificacion_raiz.libro, '-Folio:', calificacion_raiz.folio) as observaciones,
    #         a._id as elemento,
    #         10 as instancia,  -- 10 = Equivalencia total
    #         calificacion_raiz.fecha as fecha_otorgada,
    #         -100 as escala_nota,
    #         calificacion_raiz.calif as nota,
    #         'A' as resultado,  -- A (Aprobado)
    #         NULL as fecha_vigencia,
    #         '' as temas_a_rendir,
    #         '' as actividad_ext,
    #         NULL as fecha_ext,
    #         '' as nota_ext,
    #         '' as libro_ext,
    #         '' as acta_ext,
    #         NULL as folio_ext,
    #         '' as actividad_int,
    #         NULL as fecha_int,
    #         '' as nota_int,
    #         '' as origen_int,
    #         '' as resultado_int,
    #         {facultad_id} as _idfacultad,
    #         'N' as es_externa
    #     FROM {schema}.calificacion as calificacion_raiz
    #     INNER JOIN {schema}.lectivo
    #         ON calificacion_raiz.fecha BETWEEN lectivo.fecini AND lectivo.fecfin
    #     INNER JOIN {schema}.facultad
    #         ON calificacion_raiz.idfacultad = facultad.idfacultad
    #     INNER JOIN `SIU-SIUM`.actividades a 
    #         ON calificacion_raiz.IDFacultad = a._idfacultad
    #         AND calificacion_raiz.IDPlan = a._idplan
    #         AND calificacion_raiz.IDMateria = a._idmateria
    #     LEFT JOIN (
    #         SELECT i1.* FROM {schema}.inscripcion i1
    #         INNER JOIN (
    #             SELECT IDDocumento, IDTipoDoc, IDFacultad, MAX(IDLectivo) as max_lectivo
    #             FROM {schema}.inscripcion
    #             GROUP BY IDDocumento, IDTipoDoc, IDFacultad
    #         ) i2 ON i1.IDDocumento = i2.IDDocumento 
    #             AND i1.IDTipoDoc = i2.IDTipoDoc 
    #             AND i1.IDFacultad = i2.IDFacultad 
    #             AND i1.IDLectivo = i2.max_lectivo
    #     ) ins ON ins.IDDocumento = calificacion_raiz.IDDocumento 
    #         AND ins.IDTipoDoc = calificacion_raiz.IDTipoDoc 
    #         AND ins.IDFacultad = calificacion_raiz.IDFacultad
    #     WHERE
    #         calificacion_raiz.IDFacultad = {facultad_id}
    #         AND calificacion_raiz.Cal_Equivalencia = 1
    #         AND YEAR(calificacion_raiz.fecha) >= 2014
    #         AND {schema}.lectivo.Lec_Reducido >= 2014
    #     ORDER BY calificacion_raiz.fecha, calificacion_raiz.id
    #     """

    def generar_consulta_equivalencias_internas(self, facultad):
        """Genera la consulta SQL para equivalencias internas desde mig_actas_examen"""
        config = self.facultades[facultad]
        facultad_id = config['id']
        schema = config['schema']
        tabla_calificacion = config['tabla_calificacion']

        return f"""
        INSERT INTO `SIU-SIUM`.mig_equivalencia (
            tipo_documento, nro_documento, propuesta_alumno, plan_version, fecha_tramite,
            origen, documento_numero, documento_fecha, documento_tipo, institucion,
            responsable_academica, convenio, propuesta_origen, plan_origen, observaciones,
            elemento, instancia, fecha_otorgada, escala_nota, nota, resultado,
            fecha_vigencia, temas_a_rendir, actividad_ext, fecha_ext, nota_ext,
            libro_ext, acta_ext, folio_ext, actividad_int, fecha_int, nota_int,
            origen_int, resultado_int, _idfacultad, es_externa,calificacion_id
        )
        SELECT
	COALESCE((select id_siu from `SIU-SIUM`.documento where documento.id_sium = calificacion_raiz.IDTipoDoc) ,-100) as idtipodocumento_siu,
		calificacion_raiz.IDDocumento ,
		COALESCE(
        (
        select carrera_siu  
			 from `SIU-SIUM`.propuesta x 
			where x.idfacultad   = calificacion_raiz.IDFacultad 
			and x.id_plan   = calificacion_raiz.inscripcion_plan 
			and x.idcarrera  = calificacion_raiz.inscripcion_carrera 
        )
     ,-100) as propuesta,
	COALESCE(
        (
        select plan_siu  
			 from `SIU-SIUM`.propuesta x 
			where x.idfacultad   = calificacion_raiz.IDFacultad 
			and x.id_plan   = calificacion_raiz.inscripcion_plan 
			and x.idcarrera  = calificacion_raiz.inscripcion_carrera 
        )
     ,-100) as  plan_version,
	calificacion_raiz.fecha as fecha_tramite,
	1 as origen,
	'' as documento_numero,
	'1901-01-01' as documento_fecha,
	'-100' as documento_tipo,
	'-100' as institucion,
	'-100' as responsable_academica,
	'-100' as convenio,
	'-100' as propuesta_origen,
	'-100' as plan_origen,
	concat('Libro:', calificacion_raiz.libro, '-Folio:', calificacion_raiz.folio) as observaciones,
	a.elemento as elemento,
	10 as instancia,
	calificacion_raiz.fecha as fecha_otorgada,
	'-100' as escala_nota,
	calificacion_raiz.calif as nota ,
	'A' as resultado,
	'1901-01-01' as fecha_vigencia,
	'' as temas_a_rendir,
	'' as actividad_ext,
	'1901-01-01' as fecha_ext,
	'' as nota_ext,
	'' as libro_ext,
	'' as acta_ext,
	'-100' as folio_ext,
	'' as actividad_int,
	'1901-01-01' as fecha_int,
	'' as nota_int,
	'' as origen_int,
	'' as resultado_int,
	calificacion_raiz.IDFacultad  as _idfacultad,
	'N' as es_externa,
    calificacion_raiz.id
from  
    {tabla_calificacion}  as calificacion_raiz
inner  join {schema}.lectivo
	on   calificacion_raiz.fecha BETWEEN lectivo.fecini AND lectivo.fecfin
inner join {schema}.facultad
	on
	calificacion_raiz.idfacultad = facultad.idfacultad
inner JOIN `SIU-SIUM`.actividades a 
	on
	calificacion_raiz.IDFacultad = a._idfacultad
	and calificacion_raiz.inscripcion_plan = a._idplan
	and calificacion_raiz.inscripcion_carrera = a.`_idcarrera`
	and calificacion_raiz.IDMateria = a._idmateria
left join {schema}.geografica geo_raiz
	on
	calificacion_raiz.Cal_Geo_ID = geo_raiz.Geo_ID
left join {schema}.facultad facultad_raiz
	on
	calificacion_raiz.idfacultad = facultad_raiz.idfacultad
where
	lectivo.Lec_Reducido >= 2014
	and calificacion_raiz.IDFacultad =  {facultad_id}
    and calificacion_raiz.Cal_Equivalencia  = 1
order by
	calificacion_raiz.fecha,
	calificacion_raiz.id;
        """


    def limpiar_tabla_equivalencias(self, facultad_id=None):
        """Limpia la tabla de equivalencias para una facultad específica"""
        try:
            with self.conexion.cursor() as cursor:
                if facultad_id:
                    cursor.execute(
                        "DELETE FROM `SIU-SIUM`.`mig_equivalencia` WHERE `_idfacultad` = %s",
                        (facultad_id,)
                    )
                    print(f"Tabla mig_equivalencia limpiada para facultad ID: {facultad_id}")
                else:
                    cursor.execute("TRUNCATE TABLE `SIU-SIUM`.`mig_equivalencia`")
                    print("Tabla mig_equivalencia limpiada completamente")
                self.conexion.commit()
                return True
        except Error as e:
            print(f"Error al limpiar tabla de equivalencias: {e}")
            self.conexion.rollback()
            return False

    def actualizar_escala_notas(self, facultad):
        """Actualiza la escala de notas según la configuración de la facultad"""
        config = self.facultades[facultad]
        facultad_id = config['id']
        escalas = config['escalas']
        
        try:
            with self.conexion.cursor() as cursor:
                if 'valor_unico' in escalas:  # Caso para FAUD
                    sql = f"""
                    UPDATE `SIU-SIUM`.mig_equivalencia 
                    SET escala_nota = {escalas['valor_unico']} 
                    WHERE `_idfacultad` = {facultad_id}
                    """
                    cursor.execute(sql)
                    print(f"Escala actualizada para {facultad} a {escalas['valor_unico']}")
                else:  # Caso con fecha de corte
                    # Actualizar registros <= fecha corte
                    sql_antes = f"""
                    UPDATE `SIU-SIUM`.mig_equivalencia
                    SET escala_nota = {escalas['antes']} 
                    WHERE `_idfacultad` = {facultad_id} AND fecha_otorgada <= '{escalas['fecha_corte']}'
                    """
                    cursor.execute(sql_antes)
                    
                    # Actualizar registros >= fecha corte
                    sql_despues = f"""
                    UPDATE `SIU-SIUM`.mig_equivalencia
                    SET escala_nota = {escalas['despues']} 
                    WHERE `_idfacultad` = {facultad_id} AND fecha_otorgada >= '{escalas['fecha_corte']}'
                    """
                    cursor.execute(sql_despues)
                    
                    print(f"Escalas actualizadas para {facultad}: "
                          f"<= {escalas['fecha_corte']}:{escalas['antes']}, "
                          f">= {escalas['fecha_corte']}:{escalas['despues']}")
                
                self.conexion.commit()
                return True
        except Error as e:
            print(f"Error al actualizar escalas para {facultad}: {e}")
            self.conexion.rollback()
            return False

    def migrar_equivalencias_facultad(self, facultad):
        """Migra todas las equivalencias (internas y externas) para una facultad"""
        config = self.facultades[facultad]
        facultad_id = config['id']
        
        if not config.get('para_migrar', True):
            print(f"Saltando migración para {facultad} (para_migrar = False)")
            return True

        try:
            with self.conexion.cursor() as cursor:
                # Limpiar tabla para esta facultad
                self.limpiar_tabla_equivalencias(facultad_id)
                
                # Migrar equivalencias internas
                consulta_internas = self.generar_consulta_equivalencias_internas(facultad)
                try:
                    cursor.execute(consulta_internas)
                    print(consulta_internas)
                    print(f"Equivalencias internas migradas para {facultad}: {cursor.rowcount} registros")
                except Error as e:
                    print(f"Error al migrar equivalencias Internas para {facultad}: {e}")
                    print(f"Consulta que falló: {consulta_internas}")
                    # Puedes decidir si hacer rollback o continuar
                except Exception as e:
                    print(f"Error inesperado al migrar equivalencias internas para {facultad}: {e}")
                # Migrar equivalencias externas





                consulta_externas = self.generar_consulta_equivalencias_externas(facultad)
                
                try:
                    consulta_externas = self.generar_consulta_equivalencias_externas(facultad)
                    cursor.execute(consulta_externas)
                    print(f"Equivalencias externas migradas para {facultad}: {cursor.rowcount} registros")
                except Error as e:
                    print(f"Error al migrar equivalencias externas para {facultad}: {e}")
                    print(f"Consulta que falló: {consulta_externas}")
                    # Puedes decidir si hacer rollback o continuar
                except Exception as e:
                    print(f"Error inesperado al migrar equivalencias externas para {facultad}: {e}")
                
                self.conexion.commit()

                
                self.actualizar_escala_notas(facultad)

                return True
                
        except Error as e:
            print(f"Error al migrar equivalencias para {facultad}: {e}")
            self.conexion.rollback()
            return False

    def migrar_todas_equivalencias(self):
        """Migra equivalencias para todas las facultades"""
        if not self.conectar():
            return False

        try:
            for facultad in self.facultades.keys():
                print(f"\nProcesando equivalencias para: {facultad}")
                self.migrar_equivalencias_facultad(facultad)
            
            print("\nProceso de migración de equivalencias completado")
            return True
        finally:
            if self.conexion and self.conexion.open:
                self.conexion.close()

if __name__ == "__main__":
    migrador = MigradorEquivalencias()
    migrador.migrar_todas_equivalencias()



#     select me._id, me.tipo_documento, me.nro_documento, me.propuesta_alumno, me.plan_version, DATE_FORMAT(me.fecha_tramite, '%d/%m/%Y'), me.origen, me.documento_numero,DATE_FORMAT( me.documento_fecha, '%d/%m/%Y'), me.documento_tipo, me.institucion, me.responsable_academica, me.convenio, me.propuesta_origen, me.plan_origen, me.observaciones, me.elemento, me.instancia, DATE_FORMAT(me.fecha_otorgada, '%d/%m/%Y'), me.escala_nota, me.nota, me.resultado, me.fecha_vigencia, me.temas_a_rendir, me.actividad_ext, me.fecha_ext, me.nota_ext, me.libro_ext, me.acta_ext, me.folio_ext, me.actividad_int, me.fecha_int, me.nota_int, me.origen_int, me.resultado_int, me._idfacultad, me.es_externa from mig_equivalencia me 
# where me._idfacultad   = 5