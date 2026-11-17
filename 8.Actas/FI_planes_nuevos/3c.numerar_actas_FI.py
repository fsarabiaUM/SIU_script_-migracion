# -*- coding: utf-8 -*-
import pymysql

CONEXION_CONFIG = {
    'host': 'tales.um.edu.ar',
    'user': 'root',
    'password': 'qmzp1029',
    'database': 'fcsadm',
    'charset': 'utf8mb4',
    'cursorclass': pymysql.cursors.DictCursor,
}


def numerar_examen(cur):
    cur.execute("""
        SELECT anio_academico, fecha, _geo_id, actividad_codigo, _libro
        FROM `SIU-SIUM`.mig_actas_examen_FI_nuevo
        WHERE nro_acta = '0'
          AND _cal_equivalencia = 0
        GROUP BY anio_academico, fecha, _geo_id, actividad_codigo, _libro
        ORDER BY anio_academico, fecha, _geo_id, actividad_codigo, _libro
    """)
    grupos = cur.fetchall()
    contador = 637132
    asignados = 0
    for grupo in grupos:
        cur.execute("""
            UPDATE `SIU-SIUM`.mig_actas_examen_FI_nuevo
            SET nro_acta = %s
            WHERE nro_acta = '0'
              AND _cal_equivalencia = 0
              AND anio_academico <=> %s
              AND fecha <=> %s
              AND _geo_id <=> %s
              AND actividad_codigo <=> %s
              AND _libro <=> %s
        """, (
            str(contador), grupo['anio_academico'], grupo['fecha'],
            grupo['_geo_id'], grupo['actividad_codigo'], grupo['_libro'],
        ))
        asignados += cur.rowcount
        contador += 1
    print('Actas de examen FI numeradas:', asignados, 'grupos:', len(grupos))


def numerar_cursada(cur):
    cur.execute("""
        SELECT anio_academico, fecha, _geo_id, actividad_codigo
        FROM `SIU-SIUM`.mig_acta_cursada_promocion_FI_nuevo
        WHERE nro_acta = '0'
        GROUP BY anio_academico, fecha, _geo_id, actividad_codigo
        ORDER BY anio_academico, fecha, _geo_id, actividad_codigo
    """)
    grupos = cur.fetchall()
    contador = 617717
    asignados = 0
    for grupo in grupos:
        cur.execute("""
            UPDATE `SIU-SIUM`.mig_acta_cursada_promocion_FI_nuevo
            SET nro_acta = %s
            WHERE nro_acta = '0'
              AND anio_academico <=> %s
              AND fecha <=> %s
              AND _geo_id <=> %s
              AND actividad_codigo <=> %s
        """, (
            str(contador), grupo['anio_academico'], grupo['fecha'],
            grupo['_geo_id'], grupo['actividad_codigo'],
        ))
        asignados += cur.rowcount
        contador += 1
    print('Actas de cursada FI numeradas:', asignados, 'grupos:', len(grupos))


def main():
    conexion = pymysql.connect(**CONEXION_CONFIG)
    try:
        with conexion.cursor() as cur:
            numerar_examen(cur)
            numerar_cursada(cur)
        conexion.commit()
    finally:
        conexion.close()


if __name__ == '__main__':
    main()
