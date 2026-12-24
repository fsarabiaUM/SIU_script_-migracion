# -*- coding: utf-8 -*-
import pymysql
import psycopg2
from pymysql import Error

class MigradorActasExamen:
    def __init__(self):
        self.conexion = None
        self.conexion_pg = None 
        self.libros_ocupados = None
        self.facultades = {
            'fceadm': {'procesar':False,'id': 5,'escalas': {'fecha_corte': '2014-10-29','antes': 138,'despues': 108,'no_numerica':0},'schema': 'fceadm','tabla_calificacion': '`SIU-SIUM`.SIUM_fceadm_calificacion' },
            'fiadm': {'procesar':True,'id': 1,'escalas': {'fecha_corte': '2012-09-14','antes': 138  ,'despues': 108 ,'no_numerica':0},'schema': 'fiadm','tabla_calificacion': '`SIU-SIUM`.SIUM_fiadm_calificacion' },
            'fauadm': {'procesar':False,'id': 2,'escalas': {'valor_unico': 108,'no_numerica':0},'schema': 'fauadm','tabla_calificacion': '`SIU-SIUM`.SIUM_fauadm_calificacion' },
            'fcmadm': {'procesar':False,'id': 14,'escalas': {'fecha_corte': '2012-03-31','antes': 138,'despues': 108,'no_numerica':0},'schema': 'fcmadm','tabla_calificacion': '`SIU-SIUM`.SIUM_fcmadm_calificacion' },
            'fcsadm': {'procesar':False,'id': 4,'escalas': {'fecha_corte': '2012-03-31','antes': 138,'despues': 108,'no_numerica':0},'schema': 'fcsadm','tabla_calificacion': '`SIU-SIUM`.SIUM_fcsadm_calificacion' },
            'fcjsadm': {'procesar':False,'id': 3,'escalas': {'fecha_corte': '2014-10-31','antes': 138,'despues': 118,'no_numerica':0},'schema': 'fcjsadm','tabla_calificacion': ' `SIU-SIUM`.SIUM_fcjsadm_calificacion'}
         }
        
 

    def asignar_numeros_acta(self, facultad):
        config = self.facultades[facultad]
        facultad_id = config['id']
        
        # valores_iniciales = {
        #         2: 120922, 3: 220217, 14: 310000,
        #         4: 451794, 5: 514117, 1: 635628
        #     }
    
        
        valores_iniciales = {
            2: 121465, 3: 220583, 14: 321718,
            4: 451794, 5: 515226, 1: 637939
        }
        
        valor_inicial = valores_iniciales.get(facultad_id, 0)
        
        try:
            with self.conexion.cursor() as cursor_mysql:
                # Obtener grupos de MySQL
                cursor_mysql.execute(f"""
                    SELECT DISTINCT anio_academico, fecha, _geo_id, actividad_codigo, _libro
                    FROM `SIU-SIUM`.mig_actas_examen
                    WHERE nro_acta = '0'
                    AND _cal_equivalencia = 0
                    AND _idfacultad = {facultad_id}
                    ORDER BY anio_academico, fecha, _geo_id, actividad_codigo
                """)
                
                grupos = cursor_mysql.fetchall()
                contador = valor_inicial
                
                with self.conexion_pg.cursor() as cursor_pg:
                    for grupo in grupos:
                        while True:
                            # Verificar en PostgreSQL
                            cursor_pg.execute(
                                "SELECT COUNT(*) FROM negocio.sga_libros_actas WHERE nro_libro = %s",
                                (str(contador),)
                            )
                            
                            if cursor_pg.fetchone()[0] == 0:
                                # Asignar en MySQL
                                cursor_mysql.execute("""
                                    UPDATE `SIU-SIUM`.mig_actas_examen
                                    SET nro_acta = %s
                                    WHERE nro_acta = '0'
                                    AND _cal_equivalencia = 0
                                    AND _idfacultad = %s
                                    AND anio_academico <=> %s
                                    AND fecha <=> %s
                                    AND _geo_id <=> %s
                                    AND actividad_codigo <=> %s
                                    AND _libro <=> %s
                                """, (str(contador), facultad_id, 
                                      grupo['anio_academico'], grupo['fecha'],
                                      grupo['_geo_id'], grupo['actividad_codigo'], 
                                      grupo['_libro']))
                                
                                filas = cursor_mysql.rowcount
                                if filas == 0:
                                    print(f"Sin filas para grupo {grupo}")
                                print(f"Asignado {contador} ({filas} filas)")
                                contador += 1
                                break
                            else:
                                contador += 1
                        
                        self.conexion.commit()
                
                return True
                
        except Error as e:
            print(f"Error: {e}")
            self.conexion.rollback()
            return False

    def conectar_postgres(self):
        """Establece conexión con PostgreSQL"""
        try:
            self.conexion_pg = psycopg2.connect(
                host='192.168.11.34',
                database='toba_3_3',
                user='umuser',
                password='qJCiAkXghxpbDW3'
            )
            return True
        except Exception as e:
            print(f"Error al conectar a PostgreSQL: {e}")
            return False

    @staticmethod
    def normalizar_nro_libro(valor):
        if valor is None:
            return ''
        texto = str(valor).strip().upper()
        texto = texto.replace('_', ' ').replace('-', ' ')
        return ' '.join(texto.split())

    def cargar_libros_ocupados_postgres(self):
        if self.conexion_pg is None:
            print("No hay conexión a PostgreSQL para verificar libros.")
            return False
        try:
            with self.conexion_pg.cursor() as cursor_pg:
                cursor_pg.execute("SELECT nro_libro FROM negocio.sga_libros_actas")
                self.libros_ocupados = {
                    self.normalizar_nro_libro(fila[0])
                    for fila in cursor_pg.fetchall()
                    if fila[0] is not None and self.normalizar_nro_libro(fila[0])
                }
            print(f"Libros existentes cargados desde PostgreSQL: {len(self.libros_ocupados)}")
            return True
        except psycopg2.Error as e:
            print(f"Error al cargar libros existentes desde PostgreSQL: {e}")
            self.libros_ocupados = None
            return False

    def asegurar_libros_ocupados(self):
        if self.libros_ocupados is None:
            return self.cargar_libros_ocupados_postgres()
        return True

    @staticmethod
    def separar_base_sufijo(nro_libro):
        partes = nro_libro.split()
        if len(partes) > 1 and partes[-1].isdigit():
            return ' '.join(partes[:-1]), int(partes[-1])
        return nro_libro, None

    def siguiente_nro_libro_libre(self, base, usados, sufijo_inicial=1):
        sufijo = sufijo_inicial
        while True:
            candidato = f"{base} {sufijo:03d}"
            normalizado = self.normalizar_nro_libro(candidato)
            if normalizado not in self.libros_ocupados and normalizado not in usados:
                return candidato, normalizado
            sufijo += 1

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
                
              
                
                return True
                
        except Error as e:
            print(f"Error al actualizar escalas para {facultad}: {e}")
            self.conexion.rollback()
            return False

    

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
        

    def eliminar_actas_desde_lectivo(self, lectivo_corte ,facultad):
        config = self.facultades[facultad]
        facultad_id = config['id']
        try:
            with self.conexion.cursor() as cursor:
                 
                # Consulta de eliminación
                delete_query = """
                DELETE FROM `SIU-SIUM`.mig_actas_examen 
                WHERE `_idlectivo` >= %s and `_idfacultad` = %s 
                """
                cursor.execute(delete_query, (lectivo_corte,facultad_id))
                self.conexion.commit()
                
                print(f"Eliminadas {cursor.rowcount} actas con lectivo igual y posterior a {lectivo_corte}")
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

     

    def resolver_colisiones_libros(self, idfacultad):
        """Solo modifica nro_libro de libros que ya existen en PostgreSQL."""
        if not self.asegurar_libros_ocupados():
            print("No se pudieron verificar los libros existentes en PostgreSQL.")
            return False

        for _ in range(1000):
            with self.conexion.cursor() as cursor:
                cursor.execute(
                    "SELECT DISTINCT nro_libro FROM `SIU-SIUM`.mig_actas_examen "
                    "WHERE _idfacultad = %s AND nro_libro IS NOT NULL AND nro_libro <> ''",
                    (idfacultad,)
                )
                actuales = {fila['nro_libro'] for fila in cursor.fetchall()}

            normalizados = {self.normalizar_nro_libro(n) for n in actuales}
            colisiones = [
                n for n in actuales
                if self.normalizar_nro_libro(n) in self.libros_ocupados
            ]

            if not colisiones:
                return True

            for nro_libro in colisiones:
                base, sufijo = self.separar_base_sufijo(
                    self.normalizar_nro_libro(nro_libro)
                )
                usados = normalizados | self.libros_ocupados
                sufijo_inicial = (sufijo + 1) if sufijo is not None else 1
                nuevo, nuevo_norm = self.siguiente_nro_libro_libre(
                    base, usados, sufijo_inicial
                )

                with self.conexion.cursor() as cursor:
                    cursor.execute(
                        "UPDATE `SIU-SIUM`.mig_actas_examen SET nro_libro = %s "
                        "WHERE _idfacultad = %s AND nro_libro = %s",
                        (nuevo, idfacultad, nro_libro)
                    )

                normalizados.discard(self.normalizar_nro_libro(nro_libro))
                normalizados.add(nuevo_norm)
                print(
                    f"Libro '{nro_libro}' ya existe en PostgreSQL. "
                    f"Se reasigna a '{nuevo}'."
                )

        print("No se pudieron resolver todas las colisiones de libros.")
        return False

    def verificar_columnas_calificacion(self, facultad):
        config = self.facultades[facultad]
        tabla = config['tabla_calificacion']
        requeridas = ('inscripcion_plan', 'inscripcion_carrera', 'inscripcion_idlectivo')
        try:
            with self.conexion.cursor() as cursor:
                cursor.execute(f"SHOW COLUMNS FROM {tabla}")
                columnas = {fila['Field'].lower() for fila in cursor.fetchall()}
            faltantes = [c for c in requeridas if c not in columnas]
            if faltantes:
                print(f"Faltan columnas en {tabla}: {', '.join(faltantes)}")
                print("Ejecutar los ALTER TABLE correspondientes de 001.PREPARAR_BD_NUEVA/1.preparar_tablas.sql")
                return False
            return True
        except Error as e:
            print(f"Error al verificar columnas de {tabla}: {e}")
            return False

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
                    
                    # self.eliminar_actas_recientes('2026-04-27',facultad) 

                    # self.eliminar_actas_antiguas('2026-03-30',facultad)
                    
                    # self.eliminar_actas_desde_lectivo(37,facultad)
                    
                    self.asignar_numeros_acta(facultad)

                    self.modificar_nro_libro_para_diferentes_actas(self.facultades[facultad]['id'])


                    self.actualizar_resultado_ausentes(self.facultades[facultad]['id'])

                    self.actualizar_aprobados(facultad)

                    self.quitar_guion_bajo(self.facultades[facultad]['id'])

                    if not self.resolver_colisiones_libros(self.facultades[facultad]['id']):
                        self.conexion.rollback()
                        return False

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
        
        if not self.conectar_postgres():
                print("Error: No se pudo conectar a PostgreSQL")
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





           

 