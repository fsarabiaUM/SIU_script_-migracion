# -*- coding: utf-8 -*-
import pymysql
from pymysql import Error

class MigradorActasExamen:
    def __init__(self):
        self.conexion = None
        self.facultades = {
            'fceadm': {'procesar':False,'id': 5,'escalas': {'fecha_corte': '2014-10-29','antes': 138,'despues': 108,'no_numerica':0},'schema': 'fceadm','tabla_calificacion': '`SIU-SIUM`.SIUM_fceadm_calificacion' },
            'fiadm': {'procesar':False,'id': 1,'escalas': {'fecha_corte': '2012-09-14','antes': 138  ,'despues': 108 ,'no_numerica':0},'schema': 'fiadm','tabla_calificacion': '`SIU-SIUM`.SIUM_fiadm_calificacion' },
            'fauadm': {'procesar':False,'id': 2,'escalas': {'valor_unico': 108,'no_numerica':0},'schema': 'fauadm','tabla_calificacion': '`SIU-SIUM`.SIUM_fauadm_calificacion' },
            'fcmadm': {'procesar':False,'id': 14,'escalas': {'fecha_corte': '2012-03-31','antes': 138,'despues': 108,'no_numerica':0},'schema': 'fcmadm','tabla_calificacion': '`SIU-SIUM`.SIUM_fcmadm_calificacion' },
            'fcsadm': {'procesar':True,'id': 4,'escalas': {'fecha_corte': '2012-03-31','antes': 138,'despues': 108,'no_numerica':0},'schema': 'fcsadm','tabla_calificacion': '`SIU-SIUM`.SIUM_fcsadm_calificacion' },
            'fcjsadm': {'procesar':False,'id': 3,'escalas': {'fecha_corte': '2014-10-31','antes': 138,'despues': 118,'no_numerica':0},'schema': 'fcjsadm','tabla_calificacion': ' `SIU-SIUM`.SIUM_fcjsadm_calificacion'}
         }
        


    # def asignar_numeros_acta(self, facultad):
         
    #     config = self.facultades[facultad]
    #     facultad_id = config['id']



        
    #     valores_iniciales = {
    #         2: 110000,  # FAUD
    #         3: 210000,  # FCJS
    #         14: 310000, # FCM
    #         4: 410000,  # FCS
    #         5: 510000,  # FCE
    #         1: 610000   # FI
    #     }
        
    #     valor_inicial = valores_iniciales.get(facultad_id, 0)
        
    #     if valor_inicial == 0:
    #         print(f"Facultad ID {facultad_id} no tiene valor inicial configurado")
    #         return False
        
    #     try:
    #         with self.conexion.cursor() as cursor:
    #             # Ejecutar el UPDATE con numeración incremental
    #             update_query = f"""
    #             UPDATE `SIU-SIUM`.mig_actas_examen a
    #             JOIN (
    #                 SELECT 
    #                     anio_academico,
    #                     fecha,
    #                     _geo_id,
    #                     actividad_codigo,_libro,escala_nota,
    #                     ({valor_inicial} + (@rownum := @rownum + 1) - 1) AS group_number
    #                 FROM 
    #                     (
    #                         SELECT DISTINCT anio_academico, fecha, _geo_id, actividad_codigo,_libro,escala_nota
    #                         FROM `SIU-SIUM`.mig_actas_examen
    #                         WHERE nro_acta = '0'
    #                         AND (_cal_equivalencia = 0)
    #                         AND _idfacultad = {facultad_id}
    #                         ORDER BY anio_academico, fecha, _geo_id, actividad_codigo,escala_nota
    #                     ) t,
    #                     (SELECT @rownum := 0) r
    #             ) g ON 
    #                 a.anio_academico = g.anio_academico AND 
    #                 a.fecha = g.fecha AND 
    #                 a._geo_id = g._geo_id AND 
    #                 a.actividad_codigo = g.actividad_codigo and 
    #                  a._libro = g._libro and 
    #                  a.escala_nota = g.escala_nota
    #             SET 
    #                 a.nro_acta = g.group_number
    #             WHERE 
    #                 a.nro_acta = '0'
    #                 AND (_cal_equivalencia = 0)
    #                 AND a._idfacultad = {facultad_id}
    #             """

    #             cursor.execute(update_query)
    #             print(f"Números de acta asignados para {facultad} (ID: {facultad_id}) "
    #                 f"con valor inicial: {valor_inicial}")
                
    #             self.conexion.commit()
    #             return True
    #     except Error as e:
    #         print(f"Error al asignar números de acta para {facultad}: {e}")
    #         self.conexion.rollback()
    #         return False

        

    def asignar_numeros_acta(self, facultad):
         
        config = self.facultades[facultad]
        facultad_id = config['id']

        valores_iniciales = {
            2: 110000,  # FAUD
            3: 210000,  # FCJS
            14: 310000, # FCM
            4: 410000,  # FCS
            5: 510000,  # FCE
            1: 610000   # FI
        }
        
        valor_inicial = valores_iniciales.get(facultad_id, 0)
        
        if valor_inicial == 0:
            print(f"Facultad ID {facultad_id} no tiene valor inicial configurado")
            return False
        
        try:
            with self.conexion.cursor() as cursor:
                # Ejecutar el UPDATE con numeración incremental
                update_query = f"""
                UPDATE `SIU-SIUM`.mig_actas_examen a
                JOIN (
                    SELECT 
                        anio_academico,
                        fecha,
                        _geo_id,
                        actividad_codigo,_libro,
                        ({valor_inicial} + (@rownum := @rownum + 1) - 1) AS group_number
                    FROM 
                        (
                            SELECT DISTINCT anio_academico, fecha, _geo_id, actividad_codigo,_libro
                            FROM `SIU-SIUM`.mig_actas_examen
                            WHERE nro_acta = '0'
                            AND (_cal_equivalencia = 0)
                            AND _idfacultad = {facultad_id}
                            ORDER BY anio_academico, fecha, _geo_id, actividad_codigo
                        ) t,
                        (SELECT @rownum := 0) r
                ) g ON 
                    a.anio_academico = g.anio_academico AND 
                    a.fecha = g.fecha AND 
                    a._geo_id = g._geo_id AND 
                    a.actividad_codigo = g.actividad_codigo and 
                     a._libro = g._libro
                SET 
                    a.nro_acta = g.group_number
                WHERE 
                    a.nro_acta = '0'
                    AND (_cal_equivalencia = 0)
                    AND a._idfacultad = {facultad_id}
                """

                cursor.execute(update_query)
                print(f"Números de acta asignados para {facultad} (ID: {facultad_id}) "
                    f"con valor inicial: {valor_inicial}")
                
                self.conexion.commit()
                return True
        except Error as e:
            print(f"Error al asignar números de acta para {facultad}: {e}")
            self.conexion.rollback()
            return False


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

    def limpiar_tabla(self, facultad_id=None):
        """Limpia la tabla de actas de examen para una facultad específica"""
        try:
            with self.conexion.cursor() as cursor:
                if facultad_id:
                    cursor.execute(
                        "DELETE FROM `SIU-SIUM`.`mig_actas_examen` WHERE `_idfacultad` = %s",
                        (facultad_id,)
                    )
                    print(f"Tabla mig_actas_examen limpiada para facultad ID: {facultad_id}")
                else:
                    cursor.execute("TRUNCATE TABLE `SIU-SIUM`.`mig_actas_examen`")
                    print("Tabla mig_actas_examen limpiada completamente")
                self.conexion.commit()
                return True
        except Error as e:
            print(f"Error al limpiar tabla: {e}")
            self.conexion.rollback()
            return False

    def generar_consulta_actas(self, facultad):
        """Genera la consulta SQL para migrar actas de examen"""
        config = self.facultades[facultad]
        schema = config['schema']
        facultad_id = config['id']
        tabla_calificacion = config['tabla_calificacion']

        return f"""
      
        INSERT IGNORE INTO `SIU-SIUM`.mig_actas_examen
        (nro_acta, nro_libro, nro_tomo, renglones_folio, anio_academico,
         turno_examen_nombre, mesa_examen_nombre, llamado_nombre, actividad_codigo, 
         fecha, observaciones, escala_nota, estado, `_idfacultad`, `_calificacion_id`, `_libro`,
         `_folio`,`_idplan`,`_idmateria`,`_idlectivo`,`_idllamado`,`_iddocumento`,`_idtipodoc`,`_reglon`,
         `_idtipodocumento_siu`,`_propuesta`,`_plan_version`,`_folio_fisico`,`_nota`,`_resultado`,`_tipo_inscripcion`,
         `_geo_id`,`_cal_equivalencia`,inscripcion_plan,inscripcion_carrera,inscripcion_idlectivo)
        SELECT 
          '0' as nro_acta, 
            (SELECT CONCAT(calificacion_raiz.libro , '_', facultad_raiz.Fac_Acron )) as nro_libro,
            1 as nro_tomo,
            '25' as renglones_folio,
             (SELECT lectivo.lec_reducido FROM {schema}.lectivo WHERE lectivo.idlectivo = calificacion_raiz.Cal_Lec_ID_Ex) as anio_academico,
            CONCAT(
                CONVERT(facultad_raiz.Fac_Acron USING latin1),
              '_Lec_',
              CONVERT((SELECT lectivo.lec_reducido FROM {schema}.lectivo WHERE lectivo.idlectivo = calificacion_raiz.Cal_Lec_ID_Ex) USING latin1),
              '_',
              CASE 
                WHEN MONTH(calificacion_raiz.fecha) IN (4,5) THEN 'Turno 1'
                WHEN MONTH(calificacion_raiz.fecha) IN (6,7) THEN 'Turno 2'
                WHEN MONTH(calificacion_raiz.fecha) IN (8,9) THEN 'Turno 3'
                WHEN MONTH(calificacion_raiz.fecha) IN (10,11) THEN 'Turno 4'
                WHEN MONTH(calificacion_raiz.fecha) IN (12,1) THEN 'Turno 5'
                WHEN MONTH(calificacion_raiz.fecha) IN (2,3) THEN 'Turno 6'
                ELSE ''
              END
            )  as turno_examen_nombre,
            (
              CONCAT(
              rtrim(ltrim(geo_raiz.geo_iniciales))
              ,'_',
                (SELECT codigo
                 FROM `SIU-SIUM`.actividades
                 WHERE actividades._idfacultad = calificacion_raiz.idfacultad
                    AND actividades._idplan = calificacion_raiz.idplan
                    AND actividades._idplan = calificacion_raiz.inscripcion_plan
                   AND actividades._idcarrera = calificacion_raiz.inscripcion_carrera
                   AND actividades._idmateria = calificacion_raiz.idmateria
                 LIMIT 1),'_',year(fecha),'_',
                CONVERT(
                  CONCAT(
                    UPPER(LEFT(MONTHNAME(calificacion_raiz.fecha), 1)),
                    LOWER(SUBSTRING(MONTHNAME(calificacion_raiz.fecha), 2))
                  ) USING latin1
                ),'_',lpad(DAY(fecha),2,'0')
              )
            ) as mesa_examen_nombre,
            CONCAT(
              CONVERT(facultad_raiz.Fac_Acron USING latin1),
              '_Lec_',
              CONVERT((SELECT lectivo.lec_reducido FROM {schema}.lectivo WHERE lectivo.idlectivo = calificacion_raiz.Cal_Lec_ID_Ex) USING latin1),
              '_',
              CASE 
                WHEN MONTH(calificacion_raiz.fecha) IN (4,5) THEN 'Llamado 1'
                WHEN MONTH(calificacion_raiz.fecha) IN (6,7) THEN 'Llamado 2'
                WHEN MONTH(calificacion_raiz.fecha) IN (8,9) THEN 'Llamado 3'
                WHEN MONTH(calificacion_raiz.fecha) IN (10,11) THEN 'Llamado 4'
                WHEN MONTH(calificacion_raiz.fecha) IN (12,1) THEN 'Llamado 5'
                WHEN MONTH(calificacion_raiz.fecha) IN (2,3) THEN 'Llamado 6'
                ELSE ''
              END
            )  as llamado_nombre,
            (
                SELECT codigo
                FROM `SIU-SIUM`.actividades
                WHERE actividades._idfacultad = calificacion_raiz.idfacultad
                 AND actividades.`_idplan` = calificacion_raiz.idplan
                 AND actividades.`_idplan` = calificacion_raiz.inscripcion_plan
                AND actividades.`_idcarrera` = calificacion_raiz.inscripcion_carrera
                AND actividades.`_idmateria` = calificacion_raiz.idmateria
                LIMIT 1
            ) as actividad_codigo,
            fecha as fecha,
            NULL as observaciones,
            -1 as escala_nota,  -- Valor temporal que se actualizará después
            'C' as estado,
            {facultad_id} as _idfacultad,
            calificacion_raiz.id as calificacion_id,
            calificacion_raiz.libro,
            calificacion_raiz.folio,
            calificacion_raiz.IDPlan,
            calificacion_raiz.IDMateria,
            calificacion_raiz.Cal_Lec_ID_Ex,
            calificacion_raiz.Cal_Lla_ID_Ex,
            calificacion_raiz.IDDocumento,
            calificacion_raiz.IDTipoDoc,
            25 as renglon,
            COALESCE((SELECT id_siu FROM `SIU-SIUM`.documento WHERE documento.id_sium = calificacion_raiz.IDTipoDoc), -100) as idtipodocumento_siu,
            COALESCE((
                SELECT carrera_siu FROM `SIU-SIUM`.propuesta WHERE LTRIM(RTRIM(codigo_plan_0)) = LTRIM(RTRIM(
                 SUBSTRING_INDEX(
                        (SELECT codigo FROM `SIU-SIUM`.actividades 
                         WHERE actividades._idfacultad = calificacion_raiz.idfacultad 
                          AND actividades._idplan = calificacion_raiz.idplan 
                          AND actividades._idplan = calificacion_raiz.inscripcion_plan 
                         AND actividades.`_idcarrera` = calificacion_raiz.inscripcion_carrera
                         AND actividades._idmateria = calificacion_raiz.idmateria LIMIT 1), 
                        '-', 
                        1
                    )
                )) LIMIT 1), -100) as propuesta,
            COALESCE(( 
                SELECT plan_siu FROM `SIU-SIUM`.propuesta WHERE LTRIM(RTRIM(codigo_plan_0)) = LTRIM(RTRIM(
                 SUBSTRING_INDEX(
                        (SELECT codigo FROM `SIU-SIUM`.actividades 
                         WHERE actividades._idfacultad = calificacion_raiz.idfacultad 
                          AND actividades._idplan = calificacion_raiz.idplan 
                          AND actividades._idplan = calificacion_raiz.inscripcion_plan 
                         AND actividades.`_idcarrera` = calificacion_raiz.inscripcion_carrera
                         AND actividades._idmateria = calificacion_raiz.idmateria LIMIT 1), 
                        '-', 
                        1
                    )
                )) LIMIT 1), -100) as plan_version,
            calificacion_raiz.folio as folio_fisico,
            calificacion_raiz.calif as nota,
            'R' as resultado,
            3 as tipo_inscripcion,
            calificacion_raiz.Cal_Geo_ID,
            calificacion_raiz.Cal_Equivalencia,
            calificacion_raiz.inscripcion_plan,
            calificacion_raiz.inscripcion_carrera,
            calificacion_raiz.inscripcion_idlectivo
        FROM  
            {tabla_calificacion} as calificacion_raiz
        LEFT JOIN {schema}.lectivo
            ON calificacion_raiz.Cal_Lec_ID_Ex = lectivo.IDLectivo
        INNER JOIN {schema}.facultad
            ON calificacion_raiz.idfacultad = facultad.idfacultad
        INNER JOIN `SIU-SIUM`.actividades a 
            ON calificacion_raiz.IDFacultad = a._idfacultad
            AND calificacion_raiz.inscripcion_plan = a._idplan
            AND calificacion_raiz.idplan = a._idplan
            AND calificacion_raiz.inscripcion_carrera = a.`_idcarrera`
            AND calificacion_raiz.IDMateria = a._idmateria
        LEFT JOIN {schema}.geografica geo_raiz
            ON calificacion_raiz.Cal_Geo_ID = geo_raiz.Geo_ID
        LEFT JOIN {schema}.facultad facultad_raiz
            ON calificacion_raiz.idfacultad = facultad_raiz.idfacultad
        WHERE
            {schema}.lectivo.Lec_Reducido >= 2000 and Cal_Pase = 0 and Cal_Equivalencia = 0 and not calif in ('AP','COL','NA')
            AND calificacion_raiz.IDFacultad = (SELECT idfacultad FROM {schema}.facultad)
        ORDER BY
            calificacion_raiz.fecha,
            calificacion_raiz.id
        """

    def actualizar_aprobados(self, facultad):
        """Actualiza las materias aprobadas en SIUM"""
        config = self.facultades[facultad]
        schema = config['schema']
        facultad_id = config['id']
        
        try:
            with self.conexion.cursor() as cursor:
                # Consulta para actualizar los resultados a 'A' cuando se cumple la condición
                update_query = f"""
                UPDATE `SIU-SIUM`.mig_actas_examen 
                INNER JOIN {schema}.calificacion c ON mig_actas_examen._calificacion_id = c.id 
                INNER JOIN {schema}.escala e ON e.Esc_Fac_ID = c.IDFacultad 
                    AND c.fecha BETWEEN e.Esc_Desde AND e.Esc_Hasta
                INNER JOIN {schema}.escalanota en ON e.Esc_Fac_ID = en.ENo_Fac_ID 
                    AND e.Esc_ID = en.ENo_Esc_ID 
                    AND en.ENo_Calif = c.calif
                SET mig_actas_examen._resultado = 'A'
                WHERE mig_actas_examen._idfacultad = {facultad_id}
                    AND en.ENo_EMa_ID = 1
                """
                
                cursor.execute(update_query )
                filas_afectadas = cursor.rowcount
                
                print(f"Resultados actualizados a 'A' para facultad {facultad}: {filas_afectadas} registros")
                
                self.conexion.commit()
                return True
                
        except Error as e:
            print(f"Error al actualizar aprobados para {facultad}: {e}")
            print(update_query)
            self.conexion.rollback()
            return False
      
 
    # def actualizar_escala_nota_no_numerica(self, facultad):
    #     """Actualiza la escala de nota para calificaciones no numéricas (ej. 'AP')"""
    #     config = self.facultades[facultad]
    #     facultad_id = config['id']
    #     escalas = config['escalas']


        
    #     try:
    #         with self.conexion.cursor() as cursor:
    #             # Consulta para actualizar los resultados a 'A' cuando se cumple la condición
    #             update_query = """                                                                                
    #                UPDATE `SIU-SIUM`.mig_actas_examen                                                             
    #                 SET escala_nota = %s                                                                            
    #                 WHERE _idfacultad = %s                                                                          
    #                and _nota = 'AP'                                                                                
    #                """                     
    #             cursor.execute(update_query, (escalas['no_numerica'], facultad_id))  
    #             filas_afectadas = cursor.rowcount
                    
    #             print(f"Resultados de escalas no numericas para facultad {facultad}: {filas_afectadas} registros")
                    
    #             self.conexion.commit()
    #             return True
                
    #     except Error as e:
    #         print(f"Error al actualizar aprobados para {facultad}: {e}")
    #         self.conexion.rollback()
    #         return False    
        



    def actualizar_escala_notas(self, facultad):
        """Actualiza la escala de notas según la configuración de la facultad"""
        config = self.facultades[facultad]
        facultad_id = config['id']
        escalas = config['escalas']
        
        try:
            with self.conexion.cursor() as cursor:
                if 'valor_unico' in escalas:  # Caso para FAUD
                    sql = f"""
                    UPDATE `SIU-SIUM`.mig_actas_examen 
                    SET escala_nota = {escalas['valor_unico']} 
                    WHERE `_idfacultad` = {facultad_id}
                    """
                    cursor.execute(sql)
                    print(f"  - Registros base actualizados: {cursor.rowcount}")

                    sql = f"""
                    UPDATE `SIU-SIUM`.mig_actas_examen 
                    SET escala_nota = 133, `_mejora__otra_escala` = 'S'
                    WHERE `_idfacultad` = {facultad_id}
                    AND UPPER(RTRIM(LTRIM(`_nota`))) IN ('AP', 'NA', 'COL')
                    """
                    cursor.execute(sql)
                    print(f"  - Registros con notas alfanuméricas actualizados a escala 133: {cursor.rowcount}")

                    self.conexion.commit()
                    print(f"✓ Escala actualizada para {facultad}")

                else:  # Caso con fecha de corte
                    # Actualizar registros <= fecha corte
                    sql_antes = f"""
                    UPDATE `SIU-SIUM`.mig_actas_examen 
                    SET escala_nota = {escalas['antes']} 
                    WHERE `_idfacultad` = {facultad_id} 
                    AND fecha <= '{escalas['fecha_corte']}'
                    """
                    cursor.execute(sql_antes)
                    print(f"  - Registros <= {escalas['fecha_corte']} actualizados a {escalas['antes']}: {cursor.rowcount}")
                    
                    # Actualizar registros >= fecha corte
                    sql_despues = f"""
                    UPDATE `SIU-SIUM`.mig_actas_examen 
                    SET escala_nota = {escalas['despues']} 
                    WHERE `_idfacultad` = {facultad_id} 
                    AND fecha >= '{escalas['fecha_corte']}'
                    """
                    cursor.execute(sql_despues)
                    print(f"  - Registros >= {escalas['fecha_corte']} actualizados a {escalas['despues']}: {cursor.rowcount}")
                    
                    # AHORA actualizar las notas alfanuméricas (ESTAS SOBREESCRIBEN LAS ANTERIORES)
                    sql = f"""
                    UPDATE `SIU-SIUM`.mig_actas_examen 
                    SET escala_nota = 133, `_mejora__otra_escala` = 'S'
                    WHERE `_idfacultad` = {facultad_id}
                    AND UPPER(RTRIM(LTRIM(`_nota`))) IN ('AP', 'NA', 'COL')
                    """
                    cursor.execute(sql)
                    print(f"  - Registros con notas alfanuméricas actualizados a escala 133: {cursor.rowcount}")

                    self.conexion.commit()
                    print(f"✓ Escalas actualizadas para {facultad}: "
                        f"<= {escalas['fecha_corte']}:{escalas['antes']}, "
                        f">= {escalas['fecha_corte']}:{escalas['despues']}, "
                        f"alfanuméricas: 133")
                
                # # Verificación final
                # cursor.execute(f"""
                #     SELECT 
                #         SUM(CASE WHEN escala_nota = 133 THEN 1 ELSE 0 END) as escala_133,
                #         SUM(CASE WHEN _mejora__otra_escala = 'S' THEN 1 ELSE 0 END) as mejora_s
                #     FROM `SIU-SIUM`.mig_actas_examen 
                #     WHERE _idfacultad = {facultad_id}
                #     AND UPPER(RTRIM(LTRIM(_nota))) IN ('AP', 'NA', 'COL')
                # """)
                # verif = cursor.fetchone()
                # print(f"  - Verificación: {verif['escala_133']} registros con escala 133, "
                #     f"{verif['mejora_s']} con mejora_otra_escala='S'")
                
                return True
                
        except Error as e:
            print(f"Error al actualizar escalas para {facultad}: {e}")
            self.conexion.rollback()
            return False

    # def actualizar_escala_notas(self, facultad):
    #     """Actualiza la escala de notas según la configuración de la facultad"""
    #     config = self.facultades[facultad]
    #     facultad_id = config['id']
    #     escalas = config['escalas']
        
    #     try:
    #         with self.conexion.cursor() as cursor:
    #             if 'valor_unico' in escalas:  # Caso para FAUD
    #                 sql = f"""
    #                 UPDATE `SIU-SIUM`.mig_actas_examen 
    #                 SET escala_nota = {escalas['valor_unico']} 
    #                 WHERE `_idfacultad` = {facultad_id}
    #                 """
    #                 cursor.execute(sql)

    #                 sql = f"""
    #                 UPDATE `SIU-SIUM`.mig_actas_examen 
    #                 SET escala_nota = 133 ,`_mejora__otra_escala` = 'S'
    #                 WHERE `_idfacultad` = {facultad_id}
    #                and UPPER(rtrim(ltrim(`_nota`))) in ( 'AP', 'NA' ,'COL')
    #                 """
    #                 cursor.execute(sql)

    #                 self.conexion.commit()

    #                 print(f"Escala actualizada para {facultad} a {escalas['valor_unico']}")
    #             else:  # Caso con fecha de corte
    #                 # Actualizar registros <= fecha corte
    #                 sql_antes = f"""
    #                 UPDATE `SIU-SIUM`.mig_actas_examen 
    #                 SET escala_nota = {escalas['antes']} 
    #                 WHERE `_idfacultad` = {facultad_id} AND fecha <= '{escalas['fecha_corte']}'
    #                 """
    #                 cursor.execute(sql_antes)
                    
    #                 # Actualizar registros >= fecha corte
    #                 sql_despues = f"""
    #                 UPDATE `SIU-SIUM`.mig_actas_examen 
    #                 SET escala_nota = {escalas['despues']} 
    #                 WHERE `_idfacultad` = {facultad_id} AND fecha >= '{escalas['fecha_corte']}'
    #                 """
    #                 cursor.execute(sql_despues)
                    

    #                 sql = f"""
    #                 UPDATE `SIU-SIUM`.mig_actas_examen 
    #                 SET escala_nota = 133 ,`_mejora__otra_escala` = 'S'
    #                 WHERE `_idfacultad` = {facultad_id}
    #                 and UPPER(rtrim(ltrim(`_nota`))) in ( 'AP', 'NA' ,'COL')
    #                 """
    #                 cursor.execute(sql)

    #                 self.conexion.commit()
    #                 print(f"Escalas actualizadas para {facultad}: "
    #                       f"<= {escalas['fecha_corte']}:{escalas['antes']}, "
    #                       f">= {escalas['fecha_corte']}:{escalas['despues']}")
                
                    
    #             return True
    #     except Error as e:
    #         print(f"Error al actualizar escalas para {facultad}: {e}")
    #         self.conexion.rollback()
    #         return False

    def eliminar_actas_recientes(self, fecha_corte ,facultad):
        config = self.facultades[facultad]
        facultad_id = config['id']
        try:
            with self.conexion.cursor() as cursor:
                 
                # Consulta de eliminación
                delete_query = """
                DELETE FROM `SIU-SIUM`.mig_actas_examen 
                WHERE fecha > %s and `_idfacultad` = %s 
                """
                cursor.execute(delete_query, (fecha_corte,facultad_id))
                self.conexion.commit()
                
                print(f"Eliminadas {cursor.rowcount} actas con fecha posterior a {fecha_corte}")
                return True
                
        except Error as e:
            print(f"Error al eliminar actas recientes: {e}")
            self.conexion.rollback()
            return False
        
    def eliminar_actas_antiguas(self, fecha_corte ,facultad):
        config = self.facultades[facultad]
        facultad_id = config['id']
        try:
            with self.conexion.cursor() as cursor:
                 
                # Consulta de eliminación
                delete_query = """
                DELETE FROM `SIU-SIUM`.mig_actas_examen 
                WHERE fecha < %s and _idfacultad = %s
                """
                cursor.execute(delete_query, (fecha_corte,facultad_id))
                self.conexion.commit()
                
                print(f"Eliminadas {cursor.rowcount} actas con fecha anterior a {fecha_corte}")
                return True
                
        except Error as e:
            print(f"Error al eliminar actas antiguas: {e}")
            self.conexion.rollback()
            return False
        

    def quitar_guion_bajo(self, facultad_id):
        try:
            with self.conexion.cursor() as cursor:
                update_query = """
                update `SIU-SIUM`.mig_actas_examen  set
                nro_libro   = replace(nro_libro ,'_',' ') where _idfacultad  =   %s
                """
                cursor.execute(update_query, (facultad_id,))
                print(f"Se quitaron los guiones bajos de nùmeros de libros facultad ID: {facultad_id} - Filas afectadas: {cursor.rowcount}")
                
                self.conexion.commit()
                return True
        except Error as e:
            print(f"Error al actualizar guion bajo: {e}")
            self.conexion.rollback()
            return False
        

    def actualizar_resultado_ausentes(self, facultad_id):
        """Actualiza el resultado a 'U' cuando la nota es 'AUS'"""
        try:
            with self.conexion.cursor() as cursor:
                update_query = """
                UPDATE `SIU-SIUM`.mig_actas_examen 
                SET _resultado = 'U' 
                WHERE _nota = 'AUS' 
                AND _idfacultad = %s
                """
                cursor.execute(update_query, (facultad_id,))
                print(f"Resultados actualizados para ausentes en facultad ID: {facultad_id} - Filas afectadas: {cursor.rowcount}")
                
                self.conexion.commit()
                return True
        except Error as e:
            print(f"Error al actualizar resultados de ausentes: {e}")
            self.conexion.rollback()
            return False


    def modificar_nro_libro_para_diferentes_actas(self,idfacultad):
         print(f"Actualizamos valor de nro_libro para igual libro folio con distinta actividad o fecha en facultad {idfacultad}")
         try:
             with self.conexion.cursor() as cursor:
                 # 1. Limpiar completamente la tabla detalle
                 cursor.execute("SET @prev_libro := NULL, @prev_folio := NULL, @prev_act := NULL, @prev_fecha := NULL, @rn := 0;")
                    # 2. Insertar TODOS los datos sin filtrar
                 insert_query = f"""
                 UPDATE `SIU-SIUM`.mig_actas_examen m
                 JOIN (
                     SELECT
                         a.id,
                         CONCAT(a.nro_libro, '-', LPAD(a.seq, 3, '0')) AS nro_libro_seq
                     FROM (
                         SELECT 
                             x.*,
                             @rn := IF(
                                 @prev_libro = x.nro_libro AND @prev_folio = x._folio,
                                     IF(@prev_act = x.actividad_codigo AND @prev_fecha = x.fecha, @rn, @rn + 1),
                                     0
                             ) AS seq,
                             @prev_libro := x.nro_libro AS _pv1,
                             @prev_folio := x._folio AS _pv2,
                             @prev_act := x.actividad_codigo AS _pv3,
                             @prev_fecha := x.fecha AS _pv4
                         FROM (
                             SELECT a.id, a.nro_libro, a._folio, a.actividad_codigo, a.fecha
                             FROM `SIU-SIUM`.mig_actas_examen a
                             JOIN (
                                 SELECT nro_libro, _folio
                                 FROM `SIU-SIUM`.mig_actas_examen
                                 WHERE _idfacultad = {idfacultad}
                                 GROUP BY nro_libro, _folio
                                 HAVING COUNT(DISTINCT actividad_codigo) > 1
                                 OR COUNT(DISTINCT fecha) > 1
                             ) t ON a.nro_libro = t.nro_libro AND a._folio = t._folio
                             WHERE a._idfacultad = {idfacultad}
                             ORDER BY a.nro_libro, a._folio, a.fecha, a.actividad_codigo
                         ) x
                         CROSS JOIN (SELECT @prev_libro := NULL, @prev_folio := NULL, @prev_act := NULL, @prev_fecha := NULL, @rn := 0) vars
                     ) a
                 ) seq_calc ON m.id = seq_calc.id
                 SET m.nro_libro = seq_calc.nro_libro_seq;
                 """
                 cursor.execute(insert_query)
                 self.conexion.commit()

                 # 3. Limpiamos -000
                 cursor.execute(f"""
                                 update `SIU-SIUM`.mig_actas_examen set 
                                 nro_libro = REPLACE(nro_libro , '-000','')
                                 where _idfacultad  = {idfacultad}
                                 and nro_libro like '%-000'
                                 """)
                 self.conexion.commit()

                 # 4. quitamos -
                 cursor.execute(f"""
                                 update `SIU-SIUM`.mig_actas_examen set 
                                 nro_libro = REPLACE(nro_libro , '-',' ')
                                 where _idfacultad  = {idfacultad}
                                 and nro_libro like '%-%'
                                 """)
                 self.conexion.commit()

                 # 5. quitamos _
                 cursor.execute(f"""
                                 update `SIU-SIUM`.mig_actas_examen set 
                                 nro_libro = REPLACE(nro_libro , '_',' ')
                                 where _idfacultad  = {idfacultad}
                                 """)
                 self.conexion.commit()
                
                 print(f"Datos insertados en mig_actas_examen_detalle: {cursor.rowcount} registros para el idfacultad  {idfacultad}")
                 return True
            
         except Error as e:
             print(f"Error al cargar datos detalle completos: {e}")
             return False
         except Exception as e:
             print(f"Error inesperado: {e}")
             return False

    # def modificar_nro_libro_para_diferentes_actas(self, idfacultad):
    #     print(f"Actualizamos valor de nro_libro agregando sufijos para igual libro con distinta ESCALA en facultad {idfacultad}")
    #     try:
    #         with self.conexion.cursor() as cursor:
    #             # PASO 1: Normalizar el separador temporalmente para facilitar el procesamiento
    #             cursor.execute(f"""
    #                 UPDATE `SIU-SIUM`.mig_actas_examen
    #                 SET nro_libro_temp = REPLACE(nro_libro, '_', ' ')
    #                 WHERE _idfacultad = {idfacultad}
    #             """)
    #             self.conexion.commit()

    #             # PASO 2: Extraer la base del libro (primeras dos partes)
    #             cursor.execute(f"""
    #                 UPDATE `SIU-SIUM`.mig_actas_examen
    #                 SET nro_libro_base =
    #                     CONCAT(
    #                         SUBSTRING_INDEX(nro_libro_temp, ' ', 1),
    #                         ' ',
    #                         SUBSTRING_INDEX(SUBSTRING_INDEX(nro_libro_temp, ' ', 2), ' ', -1)
    #                     )
    #                 WHERE _idfacultad = {idfacultad}
    #             """)
    #             self.conexion.commit()

    #             # PASO 3: Identificar libros con múltiples escalas (sin importar folio/actividad/fecha)
    #             cursor.execute(f"""
    #                 DROP TEMPORARY TABLE IF EXISTS tmp_grupos_multiples_escalas
    #             """)

    #             cursor.execute(f"""
    #                 CREATE TEMPORARY TABLE tmp_grupos_multiples_escalas AS
    #                 SELECT
    #                     a.nro_libro_base,
    #                     a.escala_nota,
    #                     MIN(a.id) as min_id
    #                 FROM `SIU-SIUM`.mig_actas_examen a
    #                 INNER JOIN (
    #                     SELECT
    #                         nro_libro_base,
    #                         COUNT(DISTINCT escala_nota) as total_escalas
    #                     FROM `SIU-SIUM`.mig_actas_examen
    #                     WHERE _idfacultad = {idfacultad}
    #                     GROUP BY nro_libro_base
    #                     HAVING COUNT(DISTINCT escala_nota) > 1
    #                 ) b ON a.nro_libro_base = b.nro_libro_base
    #                 WHERE a._idfacultad = {idfacultad}
    #                 GROUP BY a.nro_libro_base, a.escala_nota
    #                 ORDER BY a.nro_libro_base, a.escala_nota
    #             """)

    #             # PASO 4: Crear tabla para identificar cuál es la primera escala de cada libro (no necesita sufijo)
    #             cursor.execute(f"""
    #                 DROP TEMPORARY TABLE IF EXISTS tmp_primera_escala
    #             """)

    #             cursor.execute(f"""
    #                 CREATE TEMPORARY TABLE tmp_primera_escala AS
    #                 SELECT
    #                     nro_libro_base,
    #                     MIN(escala_nota) as primera_escala
    #                 FROM tmp_grupos_multiples_escalas
    #                 GROUP BY nro_libro_base
    #             """)

    #             cursor.execute(f"""
    #                 SELECT COUNT(*) as total
    #                 FROM tmp_grupos_multiples_escalas t
    #                 INNER JOIN tmp_primera_escala p ON
    #                     t.nro_libro_base = p.nro_libro_base
    #                 WHERE t.escala_nota != p.primera_escala
    #             """)
    #             result = cursor.fetchone()
    #             print(f"\n  Escalas que necesitan sufijo: {result['total']}")

    #             # PASO 5: Para cada escala que necesita sufijo, encontrar el próximo sufijo disponible
    #             # Crear tabla temporal para almacenar los sufijos calculados
    #             cursor.execute(f"""
    #                 DROP TEMPORARY TABLE IF EXISTS tmp_sufijos_disponibles
    #             """)

    #             cursor.execute(f"""
    #                 CREATE TEMPORARY TABLE tmp_sufijos_disponibles (
    #                     nro_libro_base VARCHAR(50),
    #                     escala_nota INT,
    #                     sufijo_disponible INT
    #                 )
    #             """)

    #             # Obtener todas las escalas que necesitan sufijo (todas excepto la primera de cada libro)
    #             cursor.execute(f"""
    #                 SELECT DISTINCT
    #                     t.nro_libro_base,
    #                     t.escala_nota
    #                 FROM tmp_grupos_multiples_escalas t
    #                 INNER JOIN tmp_primera_escala p ON
    #                     t.nro_libro_base = p.nro_libro_base
    #                 WHERE t.escala_nota != p.primera_escala
    #                 ORDER BY t.nro_libro_base, t.escala_nota
    #             """)

    #             escalas_necesitan_sufijo = cursor.fetchall()
    #             total_escalas = len(escalas_necesitan_sufijo)
    #             print(f"  Calculando sufijos disponibles para {total_escalas} escalas...")

    #             # Para cada escala, encontrar el próximo sufijo disponible
    #             for idx, escala in enumerate(escalas_necesitan_sufijo):
    #                 if idx % 100 == 0 and idx > 0:
    #                     print(f"    Procesando escala {idx}/{total_escalas}...")

    #                 base = escala['nro_libro_base']
    #                 base_con_espacio = base.replace('_', ' ')
    #                 base_con_guion = base.replace(' ', '_')

    #                 # Buscar el máximo sufijo existente para esta base de libro
    #                 # Buscar patrones como "152 FCS 001", "152_FCS_001", etc.
    #                 cursor.execute(f"""
    #                     SELECT
    #                         COALESCE(MAX(
    #                             CASE
    #                                 WHEN nro_libro LIKE CONCAT('{base_con_espacio}', ' %') THEN
    #                                     CAST(TRIM(SUBSTRING_INDEX(nro_libro, ' ', -1)) AS UNSIGNED)
    #                                 WHEN nro_libro LIKE CONCAT('{base_con_guion}', '_%') THEN
    #                                     CAST(TRIM(SUBSTRING_INDEX(nro_libro, '_', -1)) AS UNSIGNED)
    #                                 ELSE 0
    #                             END
    #                         ), 0) as max_sufijo
    #                     FROM `SIU-SIUM`.mig_actas_examen
    #                     WHERE _idfacultad = {idfacultad}
    #                     AND (
    #                         nro_libro LIKE CONCAT('{base_con_espacio}', ' %')
    #                         OR nro_libro LIKE CONCAT('{base_con_guion}', '_%')
    #                     )
    #                 """)

    #                 result = cursor.fetchone()
    #                 max_sufijo = result['max_sufijo'] if result and result['max_sufijo'] else 0
    #                 sufijo_disponible = max_sufijo + 1

    #                 # Insertar en la tabla temporal
    #                 cursor.execute("""
    #                     INSERT INTO tmp_sufijos_disponibles
    #                     VALUES (%s, %s, %s)
    #                 """, (
    #                     escala['nro_libro_base'],
    #                     escala['escala_nota'],
    #                     sufijo_disponible
    #                 ))

    #             self.conexion.commit()
    #             print(f"  Sufijos calculados para todas las escalas.")

    #             # PASO 6: Actualizar todos los registros que coincidan con libro_base y escala
    #             cursor.execute(f"""
    #                 UPDATE `SIU-SIUM`.mig_actas_examen a
    #                 JOIN tmp_sufijos_disponibles s ON
    #                     a.nro_libro_base = s.nro_libro_base
    #                     AND a.escala_nota = s.escala_nota
    #                 SET a.nro_libro_nuevo = CONCAT(
    #                     s.nro_libro_base,
    #                     ' ',
    #                     LPAD(s.sufijo_disponible, 3, '0')
    #                 )
    #                 WHERE a._idfacultad = {idfacultad}
    #             """)

    #             filas_afectadas = cursor.rowcount
    #             self.conexion.commit()

    #             # PASO 7: Aplicar los nuevos números de libro manteniendo el separador original
    #             cursor.execute(f"""
    #                 UPDATE `SIU-SIUM`.mig_actas_examen
    #                 SET nro_libro =
    #                     CASE
    #                         WHEN nro_libro LIKE '%\\_%' THEN REPLACE(nro_libro_nuevo, ' ', '_')
    #                         ELSE nro_libro_nuevo
    #                     END
    #                 WHERE _idfacultad = {idfacultad}
    #                 AND nro_libro_nuevo IS NOT NULL
    #             """)
    #             self.conexion.commit()

    #             # PASO 8: Limpiar columnas temporales
    #             cursor.execute(f"""
    #                 UPDATE `SIU-SIUM`.mig_actas_examen
    #                 SET nro_libro_temp = NULL, nro_libro_base = NULL, nro_libro_nuevo = NULL
    #                 WHERE _idfacultad = {idfacultad}
    #             """)
    #             self.conexion.commit()

    #             print(f"  - Sufijos agregados a nro_libro: {filas_afectadas} registros actualizados")

    #             # PASO 9: VERIFICACIÓN - Mostrar ejemplos de libros con múltiples escalas
    #             cursor.execute(f"""
    #                 SELECT
    #                     nro_acta,
    #                     nro_libro,
    #                     _libro,
    #                     _folio,
    #                     actividad_codigo,
    #                     fecha,
    #                     escala_nota,
    #                     _nota,
    #                     _mejora__otra_escala
    #                 FROM `SIU-SIUM`.mig_actas_examen
    #                 WHERE _idfacultad = {idfacultad}
    #                 AND REPLACE(nro_libro, '_', ' ') IN (
    #                     SELECT DISTINCT nro_libro_base
    #                     FROM tmp_grupos_multiples_escalas
    #                 )
    #                 ORDER BY _libro, escala_nota, fecha
    #                 LIMIT 40
    #             """)

    #             ejemplos = cursor.fetchall()
    #             if ejemplos:
    #                 print("\n  Ejemplos de actas con múltiples escalas:")
    #                 for e in ejemplos:
    #                     print(f"    Acta {e['nro_acta']}: '{e['nro_libro']}' (Libro orig: {e['_libro']}, Folio: {e['_folio']}, Escala: {e['escala_nota']}, Nota: {e['_nota']}, Fecha: {e['fecha']})")

    #             return True

    #     except Error as e:
    #         print(f"Error al modificar nro_libro: {e}")
    #         return False

    def cargar_datos_detalle_completo(self,idfacultad):
        """Carga TODOS los datos desde mig_actas_examen a mig_actas_examen_detalle sin filtrar por facultad"""
        try:
            with self.conexion.cursor() as cursor:
                # 1. Limpiar completamente la tabla detalle
                cursor.execute(f"delete from  `SIU-SIUM`.`mig_actas_examen_detalle` where _idfacultad = {idfacultad}")
                print("Tabla mig_actas_examen_detalle limpiada completamente")

                # 2. Insertar TODOS los datos sin filtrar
                insert_query = f"""
                INSERT INTO `SIU-SIUM`.mig_actas_examen_detalle (
                    nro_acta,
                    nro_libro,
                    nro_tomo,
                    renglones_folio,
                    anio_academico,
                    turno_examen_nombre,
                    mesa_examen_nombre,
                    llamado_nombre,
                    actividad_codigo,
                    fecha,
                    observaciones,
                    _escala_nota,
                    _estado,
                    _idfacultad,
                    _calificacion_id,
                    _libro,
                    folio,
                    _id,
                    _idplan,
                    _idmateria,
                    _idlectivo,
                    _idllamado,
                    _iddocumento,
                    _idtipodoc,
                    _nro_acta,
                    reglon,
                    _idtipodocumento_siu,
                    _propuesta,
                    _plan_version,
                    _folio_fisico,
                    _nota,
                    resultado,
                    _tipo_inscripcion,
                    _geo_id,
                    _cal_equivalencia,
                    inscripcion_plan,
                    inscripcion_carrera,
                    inscripcion_idlectivo
                )
                SELECT
                    nro_acta,
                    nro_libro,
                    nro_tomo,
                    renglones_folio,
                    anio_academico,
                    turno_examen_nombre,
                    mesa_examen_nombre,
                    llamado_nombre,
                    actividad_codigo,
                    fecha,
                    observaciones,
                    escala_nota,
                    estado,
                    _idfacultad,
                    _calificacion_id,
                    _libro,
                    _folio,
                    id,
                    _idplan,
                    _idmateria,
                    _idlectivo,
                    _idllamado,
                    _iddocumento,
                    _idtipodoc,
                    _nro_acta,
                    _reglon,
                    _idtipodocumento_siu,
                    _propuesta,
                    _plan_version,
                    _folio_fisico,
                    _nota,
                    _resultado,
                    _tipo_inscripcion,
                    _geo_id,
                    _cal_equivalencia,
                    inscripcion_plan,
                    inscripcion_carrera,
                    inscripcion_idlectivo
                FROM `SIU-SIUM`.mig_actas_examen
                where _idfacultad = {idfacultad}
                """
                # print(insert_query)
                cursor.execute(insert_query)
                self.conexion.commit()
                
                print(f"Datos insertados en mig_actas_examen_detalle: {cursor.rowcount} registros para el idfacultad  {idfacultad}")
                return True
                
        except Error as e:
            print(f"Error al cargar datos detalle completos: {e}")
            self.conexion.rollback()
            return False
        except Exception as e:
            print(f"Error inesperado: {e}")
            self.conexion.rollback()
            return False


    def migrar_actas_facultad(self, facultad):
        
        try:
            if(self.facultades[facultad]['procesar']):
                print(f"Comienza proceso para facultad id {self.facultades[facultad]['procesar']}")
                with self.conexion.cursor() as cursor:
                    cursor.execute("SET lc_time_names = 'es_ES'") 

                    self.limpiar_tabla(self.facultades[facultad]['id'])

                    consulta = self.generar_consulta_actas(facultad)

                    cursor.execute(consulta)
                    
                    print(f"Actas insertadas para {facultad} - Filas afectadas: {cursor.rowcount}")
                    
                    self.actualizar_escala_notas(facultad)

                    self.eliminar_actas_recientes('2025-07-01',facultad)

                                            # self.eliminar_actas_antiguas('2025-07-01',facultad)

                    self.asignar_numeros_acta(facultad)

                    self.modificar_nro_libro_para_diferentes_actas(self.facultades[facultad]['id'])

                   

                    self.actualizar_resultado_ausentes(self.facultades[facultad]['id'])

                    self.actualizar_aprobados(facultad)

                    self.quitar_guion_bajo(self.facultades[facultad]['id'])

                    # self.actualizar_escala_nota_no_numerica(facultad)

                    self.cargar_datos_detalle_completo(self.facultades[facultad]['id'])

                    self.conexion.commit()
                    return True
            else:
                print(f"Facultad {self.facultades[facultad]['schema']} está excluida del proceso")
        except Error as e:
            print(f"Error al migrar actas para {facultad}: {e}")
            self.conexion.rollback()
            return False

    def migrar_todas_actas(self):
        """Migra actas de examen para todas las facultades"""
        if not self.conectar():
            return False

        try:
            for facultad in self.facultades.keys():
                print(f"\nProcesando facultad: {facultad}")
                self.migrar_actas_facultad(facultad)
            
            print("\nProceso de migración de actas completado")
            return True
        finally:
            if self.conexion and self.conexion.open:
                self.conexion.close()

if __name__ == "__main__":
    migrador = MigradorActasExamen()
    migrador.migrar_todas_actas()





           

 