import pymysql
from pymysql import Error

# Configuración de conexión
conexion = pymysql.connect(
    host='tales.um.edu.ar',
    user='root',
    password='qmzp1029',
    database='SIU-SIUM',
    charset='utf8mb4',
    cursorclass=pymysql.cursors.DictCursor
)

facultades = ['fiadm', 'fceadm', 'fcjsadm', 'fauadm', 'fcmadm', 'fcsadm']
tablas = ['regularidad', 'inscripcion', 'calificacion']

def truncate_tables(cursor):
    for fac in facultades:
        for tabla in tablas:
            destino = f"SIU-SIUM`.`SIUM_{fac}_{tabla}"
            sql = f"TRUNCATE TABLE `{destino}`;"
            print(f"Ejecutando: {sql}")
            cursor.execute(sql)

def insert_data(cursor):
    for fac in facultades:
        # Regularidad
        sql_reg = (
            f"INSERT INTO `SIU-SIUM`.SIUM_{fac}_regularidad "
            "(IDDocumento, IDTipoDoc, IDLectivo, IDFacultad, IDPlan, IDMateria, fecha, "
            "Reg_Externa, Reg_Observ, Reg_Impresa, Reg_Vencimiento, Reg_ID) "
            f"SELECT IDDocumento, IDTipoDoc, IDLectivo, IDFacultad, IDPlan, IDMateria, fecha, "
            "Reg_Externa, Reg_Observ, Reg_Impresa, Reg_Vencimiento, Reg_ID "
            f"FROM {fac}.regularidad;"
        )
        print(f"Ejecutando: {sql_reg}")
        cursor.execute(sql_reg)

        # Inscripcion
        sql_ins = (
            f"INSERT INTO `SIU-SIUM`.SIUM_{fac}_inscripcion "
            "(IDFacultad, IDDocumento, IDTipoDoc, IDLectivo, Fecha, Chequera, Matricula, Factura, "
            "Curso, Ins_Pla_ID, Ins_Car_ID, Ins_Geo_ID, Ins_Asentado, Ins_Provisoria, Ins_Barras, "
            "Ins_Cohorte, Ins_Remota, Ins_Imprimir, Ins_Edad, Ins_Observaciones, Ins_OffsetPago, "
            "Ins_Libre, Ins_Div_ID, Ins_Debe_Matricula, Ins_ID, created, updated) "
            f"SELECT IDFacultad, IDDocumento, IDTipoDoc, IDLectivo, Fecha, Chequera, Matricula, Factura, "
            "Curso, Ins_Pla_ID, Ins_Car_ID, Ins_Geo_ID, Ins_Asentado, Ins_Provisoria, Ins_Barras, "
            "Ins_Cohorte, Ins_Remota, Ins_Imprimir, Ins_Edad, Ins_Observaciones, Ins_OffsetPago, "
            "Ins_Libre, Ins_Div_ID, Ins_Debe_Matricula, Ins_ID, created, updated "
            f"FROM {fac}.inscripcion;"
        )
        print(f"Ejecutando: {sql_ins}")
        cursor.execute(sql_ins)

        # Calificacion
        sql_cal = (
            f"INSERT INTO `SIU-SIUM`.SIUM_{fac}_calificacion "
            "(IDDocumento, IDTipoDoc, IDFacultad, IDPlan, IDMateria, fecha, calif, libro, folio, "
            "Cal_Promociona, Cal_Equivalencia, automatica, Cal_Pase, Cal_Geo_ID, "
            "Cal_Lec_ID_Rg, Cal_Lec_ID_Ex, Cal_Lla_ID_Ex, Cal_Calif_Esc, id) "
            f"SELECT IDDocumento, IDTipoDoc, IDFacultad, IDPlan, IDMateria, fecha, calif, libro, folio, "
            "Cal_Promociona, Cal_Equivalencia, automatica, Cal_Pase, Cal_Geo_ID, "
            "Cal_Lec_ID_Rg, Cal_Lec_ID_Ex, Cal_Lla_ID_Ex, Cal_Calif_Esc, id "
            f"FROM {fac}.calificacion;"
        )
        print(f"Ejecutando: {sql_cal}")
        cursor.execute(sql_cal)

def update_regularidad_data(cursor):
    for fac in facultades:
        sql_update = f"""UPDATE `SIU-SIUM`.SIUM_{fac}_regularidad  c
        SET 
          c._idplan_inscripcion = (
            SELECT i1.Ins_Pla_ID
            FROM `SIU-SIUM`.SIUM_{fac}_inscripcion i1
            INNER JOIN (
                SELECT IDDocumento, IDTipoDoc, MAX(IDLectivo) AS max_lectivo
                FROM `SIU-SIUM`.SIUM_{fac}_inscripcion
                WHERE Ins_Pla_ID != 0
                  AND Ins_Car_ID != 0
                  AND IDLectivo <= 36
                GROUP BY IDDocumento, IDTipoDoc
            ) ult ON i1.IDDocumento = ult.IDDocumento AND i1.IDTipoDoc = ult.IDTipoDoc AND i1.IDLectivo = ult.max_lectivo
            WHERE i1.IDDocumento = c.IDDocumento AND i1.IDTipoDoc = c.IDTipoDoc
            LIMIT 1
          ),
          c._idcarrera_inscripcion = (
            SELECT i1.Ins_Car_ID
            FROM `SIU-SIUM`.SIUM_{fac}_inscripcion i1
            INNER JOIN (
                SELECT IDDocumento, IDTipoDoc, MAX(IDLectivo) AS max_lectivo
                FROM `SIU-SIUM`.SIUM_{fac}_inscripcion
                WHERE Ins_Pla_ID != 0
                  AND Ins_Car_ID != 0
                  AND IDLectivo <= 36
                GROUP BY IDDocumento, IDTipoDoc
            ) ult ON i1.IDDocumento = ult.IDDocumento AND i1.IDTipoDoc = ult.IDTipoDoc AND i1.IDLectivo = ult.max_lectivo
            WHERE i1.IDDocumento = c.IDDocumento AND i1.IDTipoDoc = c.IDTipoDoc
            LIMIT 1
          ),
          c._inscripcion_idlectivo = (
            SELECT i1.IDLectivo
            FROM `SIU-SIUM`.SIUM_{fac}_inscripcion i1
            INNER JOIN (
                SELECT IDDocumento, IDTipoDoc, MAX(IDLectivo) AS max_lectivo
                FROM `SIU-SIUM`.SIUM_{fac}_inscripcion
                WHERE Ins_Pla_ID != 0
                  AND Ins_Car_ID != 0
                  AND IDLectivo <= 36
                GROUP BY IDDocumento, IDTipoDoc
            ) ult ON i1.IDDocumento = ult.IDDocumento AND i1.IDTipoDoc = ult.IDTipoDoc AND i1.IDLectivo = ult.max_lectivo
            WHERE i1.IDDocumento = c.IDDocumento AND i1.IDTipoDoc = c.IDTipoDoc
            LIMIT 1
          )
        WHERE YEAR(c.fecha) >= 2014;
        """
        print(f"Ejecutando actualización de regularidades para {fac}...")
        cursor.execute(sql_update)

def update_inscripcion_data(cursor):
    for fac in facultades:
        sql_update = f"""
        UPDATE `SIU-SIUM`.SIUM_{fac}_calificacion c
        SET 
          c.inscripcion_plan = (
            SELECT i1.Ins_Pla_ID
            FROM `SIU-SIUM`.SIUM_{fac}_inscripcion i1
            INNER JOIN (
                SELECT IDDocumento, IDTipoDoc, MAX(IDLectivo) AS max_lectivo
                FROM `SIU-SIUM`.SIUM_{fac}_inscripcion
                WHERE Ins_Pla_ID != 0
                  AND Ins_Car_ID != 0
                  AND IDLectivo <= 36
                GROUP BY IDDocumento, IDTipoDoc
            ) ult ON i1.IDDocumento = ult.IDDocumento AND i1.IDTipoDoc = ult.IDTipoDoc AND i1.IDLectivo = ult.max_lectivo
            WHERE i1.IDDocumento = c.IDDocumento AND i1.IDTipoDoc = c.IDTipoDoc
            LIMIT 1
          ),
          c.inscripcion_carrera = (
            SELECT i1.Ins_Car_ID
            FROM `SIU-SIUM`.SIUM_{fac}_inscripcion i1
            INNER JOIN (
                SELECT IDDocumento, IDTipoDoc, MAX(IDLectivo) AS max_lectivo
                FROM `SIU-SIUM`.SIUM_{fac}_inscripcion
                WHERE Ins_Pla_ID != 0
                  AND Ins_Car_ID != 0
                  AND IDLectivo <= 36
                GROUP BY IDDocumento, IDTipoDoc
            ) ult ON i1.IDDocumento = ult.IDDocumento AND i1.IDTipoDoc = ult.IDTipoDoc AND i1.IDLectivo = ult.max_lectivo
            WHERE i1.IDDocumento = c.IDDocumento AND i1.IDTipoDoc = c.IDTipoDoc
            LIMIT 1
          ),
          c.inscripcion_idlectivo = (
            SELECT i1.IDLectivo
            FROM `SIU-SIUM`.SIUM_{fac}_inscripcion i1
            INNER JOIN (
                SELECT IDDocumento, IDTipoDoc, MAX(IDLectivo) AS max_lectivo
                FROM `SIU-SIUM`.SIUM_{fac}_inscripcion
                WHERE Ins_Pla_ID != 0
                  AND Ins_Car_ID != 0
                  AND IDLectivo <= 36
                GROUP BY IDDocumento, IDTipoDoc
            ) ult ON i1.IDDocumento = ult.IDDocumento AND i1.IDTipoDoc = ult.IDTipoDoc AND i1.IDLectivo = ult.max_lectivo
            WHERE i1.IDDocumento = c.IDDocumento AND i1.IDTipoDoc = c.IDTipoDoc
            LIMIT 1
          )
        WHERE YEAR(c.fecha) >= 2014;
        """
        print(f"Ejecutando actualización de calificaciones para {fac}...")
        cursor.execute(sql_update)

def main():
    try:
        with conexion.cursor() as cursor:
            truncate_tables(cursor)
            insert_data(cursor)
            update_inscripcion_data(cursor)
            update_regularidad_data(cursor)
        conexion.commit()
    except Error as e:
        print(f"Error: {e}")
        conexion.rollback()
    finally:
        conexion.close()

if __name__ == "__main__":
    main()
