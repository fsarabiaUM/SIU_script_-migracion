# -*- coding: utf-8 -*-
import datetime

import pymysql

CONEXION_CONFIG = {
    'host': 'tales.um.edu.ar',
    'user': 'root',
    'password': 'qmzp1029',
    'database': 'fcsadm',
    'charset': 'utf8mb4',
    'cursorclass': pymysql.cursors.DictCursor,
}

TABLAS_BACKUP = (
    'mig_actas_examen_FI_nuevo',
    'mig_actas_examen_detalle_FI_nuevo',
    'mig_libros_de_actas_FI_nuevo',
)

TABLAS_LIBROS = (
    'mig_actas_examen_FI_nuevo',
    'mig_actas_examen_detalle_FI_nuevo',
    'mig_acta_cursada_promocion_FI_nuevo',
    'mig_libros_de_actas_FI_nuevo',
)


def _clave_acta(valor):
    texto = str(valor)
    return int(texto) if texto.isdigit() else 0


def normalizar_nro_libro(valor):
    if valor is None:
        return ''
    texto = str(valor).strip().upper().replace('_', ' ').replace('-', ' ')
    return ' '.join(texto.split())


def separar_base_sufijo(nro_libro):
    partes = str(nro_libro).split()
    if len(partes) > 1 and partes[-1].isdigit():
        return ' '.join(partes[:-1]), int(partes[-1])
    return str(nro_libro), None


def siguiente_nro_libro(base, sufijo_inicial, usados):
    sufijo = sufijo_inicial
    while True:
        candidato = '%s %03d' % (base, sufijo)
        normalizado = normalizar_nro_libro(candidato)
        if normalizado not in usados:
            return candidato, normalizado
        sufijo += 1


def respaldar_tablas(cur):
    sufijo = datetime.datetime.now().strftime('%Y%m%d_%H%M%S_%f')
    for tabla in TABLAS_BACKUP:
        destino = 'backup_%s_%s' % (tabla, sufijo)
        cur.execute('SELECT COUNT(*) AS total FROM `SIU-SIUM`.`%s`' % tabla)
        total_origen = cur.fetchone()['total']
        cur.execute(
            'CREATE TABLE `SIU-SIUM`.`%s` LIKE `SIU-SIUM`.`%s`' % (destino, tabla)
        )
        cur.execute(
            'INSERT INTO `SIU-SIUM`.`%s` SELECT * FROM `SIU-SIUM`.`%s`'
            % (destino, tabla)
        )
        cur.execute('SELECT COUNT(*) AS total FROM `SIU-SIUM`.`%s`' % destino)
        total_copia = cur.fetchone()['total']
        if total_copia != total_origen:
            raise RuntimeError(
                'Backup incompleto de %s: origen=%s copia=%s'
                % (tabla, total_origen, total_copia)
            )
        print('Backup: %s -> %s (%s filas)' % (tabla, destino, total_copia))


def cargar_nros_libro_usados(cur):
    usados = set()
    for tabla in TABLAS_LIBROS:
        cur.execute(
            "SELECT DISTINCT nro_libro FROM `SIU-SIUM`.`%s` "
            "WHERE nro_libro IS NOT NULL AND nro_libro <> ''" % tabla
        )
        for fila in cur.fetchall():
            usados.add(normalizar_nro_libro(fila['nro_libro']))
    return usados


def separar_actas_mismo_libro_folio(cur):
    cur.execute("""
        SELECT nro_acta, nro_libro, _folio, anio_academico, _geo_id
        FROM `SIU-SIUM`.mig_actas_examen_FI_nuevo
        WHERE _idfacultad = 1
          AND nro_libro IS NOT NULL
          AND nro_libro <> ''
        ORDER BY nro_libro, _folio, nro_acta
    """)
    filas = cur.fetchall()

    grupos = {}
    acta_libro = {}
    acta_anio = {}
    acta_geo = {}
    for fila in filas:
        acta = fila['nro_acta']
        clave = (fila['nro_libro'], fila['_folio'])
        grupos.setdefault(clave, set()).add(acta)
        acta_libro[acta] = fila['nro_libro']
        if fila['anio_academico'] is not None:
            actual = acta_anio.get(acta)
            if actual is None or fila['anio_academico'] < actual:
                acta_anio[acta] = fila['anio_academico']
        if fila['_geo_id'] is not None and acta not in acta_geo:
            acta_geo[acta] = fila['_geo_id']

    mover = set()
    for actas in grupos.values():
        if len(actas) <= 1:
            continue
        ordenadas = sorted(actas, key=_clave_acta)
        for acta in ordenadas[1:]:
            mover.add(acta)

    if not mover:
        print('Sin actas para desambiguar libro+folio.')
        return

    usados = cargar_nros_libro_usados(cur)
    nuevos = {}
    for acta in sorted(mover, key=_clave_acta):
        base, sufijo = separar_base_sufijo(acta_libro[acta])
        sufijo_inicial = (sufijo + 1) if sufijo is not None else 1
        nuevo, nuevo_norm = siguiente_nro_libro(base, sufijo_inicial, usados)
        nuevos[acta] = nuevo
        usados.add(nuevo_norm)

    filas_movidas = 0
    for acta, nuevo_libro in nuevos.items():
        cur.execute("""
            UPDATE `SIU-SIUM`.mig_actas_examen_FI_nuevo
            SET nro_libro = %s
            WHERE nro_acta = %s
              AND _idfacultad = 1
        """, (nuevo_libro, acta))
        filas_movidas += cur.rowcount
        cur.execute("""
            UPDATE `SIU-SIUM`.mig_actas_examen_detalle_FI_nuevo
            SET nro_libro = %s
            WHERE nro_acta = %s
              AND _idfacultad = 1
        """, (nuevo_libro, acta))

    for acta, nuevo_libro in nuevos.items():
        anio = acta_anio.get(acta)
        geo = acta_geo.get(acta)
        ubicacion = None
        if geo is not None:
            cur.execute(
                "SELECT id_siu FROM `SIU-SIUM`.ubicaciones WHERE id_sium = %s",
                (geo,),
            )
            fila_ubi = cur.fetchone()
            if fila_ubi:
                ubicacion = fila_ubi['id_siu']
        cur.execute("""
            INSERT INTO `SIU-SIUM`.mig_libros_de_actas_FI_nuevo (
                nro_libro, nombre, descripcion, anio_academico,
                cant_max_folios_x_tomo, alcance_acta_regular,
                alcance_acta_promocion, alcance_acta_examen, propuesta,
                elemento, ubicacion, fecha_activacion, fecha_fin_vigencia,
                es_libro_activo, _idfacultad
            ) VALUES (
                %s, %s, '', %s, NULL, 'N', 'N', 'S', NULL, NULL, %s, NULL, NULL,
                'S', 1
            )
        """, (nuevo_libro, nuevo_libro, anio, ubicacion))

    cur.execute("""
        SELECT nro_libro, _folio, COUNT(DISTINCT nro_acta) AS actas
        FROM `SIU-SIUM`.mig_actas_examen_FI_nuevo
        WHERE _idfacultad = 1
        GROUP BY nro_libro, _folio
        HAVING COUNT(DISTINCT nro_acta) > 1
    """)
    pendientes = cur.fetchall()

    print('Actas de examen FI movidas de libro:', len(nuevos), 'filas:', filas_movidas)
    print('Libros nuevos insertados:', len(nuevos))
    print('Grupos libro+folio con >1 acta luego del cambio:', len(pendientes))
    if pendientes:
        raise RuntimeError(
            'Quedan %s grupos libro+folio con mas de un acta.' % len(pendientes)
        )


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
            respaldar_tablas(cur)
            numerar_examen(cur)
            numerar_cursada(cur)
            separar_actas_mismo_libro_folio(cur)
        conexion.commit()
    except (pymysql.Error, RuntimeError) as e:
        conexion.rollback()
        print('Error:', e)
        raise
    finally:
        conexion.close()


if __name__ == '__main__':
    main()
