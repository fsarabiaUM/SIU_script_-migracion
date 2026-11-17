# -*- coding: utf-8 -*-
import csv
import os

import pymysql

from mig_equivalencia import MigradorEquivalencias

DESDE = '2026-03-30'
FACULTAD = 'fiadm'
FACULTAD_ID = 1
TABLA_TMP = '`SIU-SIUM`.tmp_mig_equivalencia_FI_2026'
DIRECTORIO = os.path.dirname(os.path.abspath(__file__))
SALIDA = os.path.join(DIRECTORIO, 'equivalencias_FI_desde_2026-03-30.csv')

COLUMNAS = [
    'tipo_documento', 'nro_documento', 'propuesta_alumno', 'plan_version',
    'fecha_tramite', 'origen', 'documento_numero', 'documento_fecha',
    'documento_tipo', 'institucion', 'responsable_academica', 'convenio',
    'propuesta_origen', 'plan_origen', 'observaciones', 'elemento',
    'instancia', 'fecha_otorgada', 'escala_nota', 'nota', 'resultado',
    'fecha_vigencia', 'temas_a_rendir', 'actividad_ext', 'fecha_ext',
    'nota_ext', 'libro_ext', 'acta_ext', 'folio_ext', 'actividad_ext2',
    'fecha_ext2', 'nota_ext2', 'libro_ext2', 'acta_ext2', 'folio_ext2',
    'actividad_ext3', 'fecha_ext3', 'nota_ext3', 'libro_ext3', 'acta_ext3',
    'folio_ext3', 'actividad_int', 'fecha_int', 'nota_int', 'origen_int',
    'resultado_int', 'actividad_int2', 'fecha_int2', 'nota_int2',
    'origen_int2', 'resultado_int2', 'actividad_int3', 'fecha_int3',
    'nota_int3', 'origen_int3', 'resultado_int3', '_id', 'es_externa',
    'calificacion_id',
]


def preparar_consulta(sql):
    sql = sql.replace(
        'INSERT INTO `SIU-SIUM`.mig_equivalencia',
        'INSERT INTO %s' % TABLA_TMP,
    )
    sql = sql.strip().rstrip(';')
    pos = max(sql.rfind('ORDER BY'), sql.rfind('order by'))
    if pos < 0:
        raise ValueError('No se encontro ORDER BY en la consulta base')
    sql = sql[:pos] + "AND calificacion_raiz.fecha >= '%s'\n" % DESDE + sql[pos:]
    return sql


def escalas(cur):
    cur.execute("UPDATE %s SET nota = 'AP' WHERE nota = 'Ap'" % TABLA_TMP)
    cur.execute("UPDATE %s SET nota = '' WHERE nota = 'EQV'" % TABLA_TMP)
    cur.execute(
        "UPDATE %s SET nota_ext = SUBSTRING(nota_ext, 1, 10) "
        "WHERE LENGTH(nota_ext) >= 10" % TABLA_TMP
    )
    cur.execute(
        "UPDATE %s SET escala_nota = 138 "
        "WHERE fecha_otorgada <= '2012-09-14'" % TABLA_TMP
    )
    cur.execute(
        "UPDATE %s SET escala_nota = 108 "
        "WHERE fecha_otorgada >= '2012-09-14'" % TABLA_TMP
    )


def limpieza(cur, tabla_calificacion, tabla_regularidad):
    cur.execute(
        "UPDATE %s SET instancia = 11, origen_int = 'Cursada' "
        "WHERE origen = 1 AND escala_nota = 108 "
        "AND nota IN ('0','1','2','3','4','5')" % TABLA_TMP
    )
    cur.execute(
        "UPDATE %s SET instancia = 11, origen_int = 'Cursada' "
        "WHERE origen = 1 AND escala_nota = 138 "
        "AND nota IN ('0','1','2','3')" % TABLA_TMP
    )
    cur.execute(
        "UPDATE %s SET origen_int = 'Equivalencia' "
        "WHERE origen = 1 AND instancia <> 11" % TABLA_TMP
    )
    cur.execute(
        "DELETE FROM %s WHERE origen = 1 AND nota = 'AUS'" % TABLA_TMP
    )
    cur.execute(
        """
        UPDATE %s a
        INNER JOIN %s s ON a.calificacion_id = s.id
        INNER JOIN %s d
            ON s.IDDocumento = d.IDDocumento
           AND s.IDTipoDoc = d.IDTipoDoc
           AND s.IDFacultad = d.IDFacultad
           AND s.IDPlan = d.IDPlan
           AND s.IDMateria = d.IDMateria
           AND d.fecha = (
               SELECT MAX(d2.fecha)
               FROM %s d2
               WHERE d2.IDDocumento = s.IDDocumento
                 AND d2.IDTipoDoc = s.IDTipoDoc
                 AND d2.IDFacultad = s.IDFacultad
                 AND d2.IDPlan = s.IDPlan
                 AND d2.IDMateria = s.IDMateria
           )
        SET a.fecha_otorgada = d.fecha,
            a.fecha_vigencia = d.Reg_Vencimiento
        WHERE a.origen = 1 AND a.instancia = 11
        """ % (TABLA_TMP, tabla_calificacion, tabla_regularidad, tabla_regularidad)
    )


def exportar(cur):
    cur.execute(
        'SELECT %s FROM %s ORDER BY _id' % (
            ', '.join('`%s`' % c for c in COLUMNAS), TABLA_TMP,
        )
    )
    filas = cur.fetchall()
    with open(SALIDA, 'w', newline='', encoding='utf-8-sig') as archivo:
        escritor = csv.DictWriter(archivo, fieldnames=COLUMNAS, delimiter=';')
        escritor.writeheader()
        escritor.writerows(filas)
    print('Archivo generado:', SALIDA)
    print('Filas:', len(filas), 'Columnas:', len(COLUMNAS))
    return filas


def main():
    migrador = MigradorEquivalencias()
    if not migrador.conectar():
        return 1
    config = migrador.facultades[FACULTAD]
    try:
        with migrador.conexion.cursor() as cur:
            cur.execute('DROP TEMPORARY TABLE IF EXISTS %s' % TABLA_TMP)
            cur.execute('CREATE TEMPORARY TABLE %s LIKE `SIU-SIUM`.mig_equivalencia' % TABLA_TMP)

            internas = preparar_consulta(
                migrador.generar_consulta_equivalencias_internas(FACULTAD)
            )
            cur.execute(internas)
            print('Internas insertadas:', cur.rowcount)

            externas = preparar_consulta(
                migrador.generar_consulta_equivalencias_externas(FACULTAD)
            )
            cur.execute(externas)
            print('Externas insertadas:', cur.rowcount)

            escalas(cur)
            limpieza(cur, config['tabla_calificacion'], config['tabla_regularidad'])
            migrador.conexion.commit()

            exportar(cur)
            cur.execute('DROP TEMPORARY TABLE IF EXISTS %s' % TABLA_TMP)
        return 0
    except Exception as error:
        migrador.conexion.rollback()
        print('Error:', error)
        return 1
    finally:
        migrador.conexion.close()


if __name__ == '__main__':
    raise SystemExit(main())
