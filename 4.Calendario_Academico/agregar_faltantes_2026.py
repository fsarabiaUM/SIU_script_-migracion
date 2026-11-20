# -*- coding: utf-8 -*-
import csv
import os
import pymysql
import openpyxl

BASE = r'\\afrodita\DT-DESARROLLO\Migración SIUM SIU\1.Migración 2025 - UNIFICADO\4.Calendario_Academico\FI\2026'

MYSQL_CONFIG = {
    'host': 'tales.um.edu.ar',
    'user': 'root',
    'password': 'qmzp1029',
    'database': 'fcsadm',
    'charset': 'utf8mb4',
    'cursorclass': pymysql.cursors.DictCursor,
}


def leer_workbook(nombre):
    ruta = os.path.join(BASE, nombre)
    wb = openpyxl.load_workbook(ruta)
    return ruta, wb, wb[wb.sheetnames[0]]


def guardar(ruta, wb):
    wb.save(ruta)


def max_id(ws, col):
    maximo = 0
    for fila in ws.iter_rows(min_row=2, values_only=True):
        valor = fila[col] if len(fila) > col else None
        try:
            maximo = max(maximo, int(float(valor)))
        except (TypeError, ValueError):
            pass
    return maximo


def fecha_ddmmyyyy(valor):
    if hasattr(valor, 'strftime'):
        return valor.strftime('%d/%m/%Y')
    return str(valor)


def fecha_iso(valor):
    if hasattr(valor, 'strftime'):
        return valor.strftime('%Y-%m-%d')
    return str(valor)


def main():
    conexion = pymysql.connect(**MYSQL_CONFIG)
    try:
        with conexion.cursor() as cur:
            cur.execute("""
                SELECT turno_examen_nombre, anio_academico, MIN(fecha) inicio, MAX(fecha) fin,
                       _idlectivo, _idllamado, _geo_id
                FROM `SIU-SIUM`.mig_actas_examen_FI_nuevo
                WHERE _idfacultad = 1 AND _cal_equivalencia = 0
                GROUP BY turno_examen_nombre, anio_academico, _idlectivo, _idllamado, _geo_id
                ORDER BY turno_examen_nombre
            """)
            turnos = cur.fetchall()
            cur.execute("""
                SELECT MIN(turno_examen_nombre) turno_examen_nombre,
                       llamado_nombre, anio_academico, MIN(fecha) inicio, MAX(fecha) fin,
                       _idlectivo, _idllamado, _geo_id
                FROM `SIU-SIUM`.mig_actas_examen_FI_nuevo
                WHERE _idfacultad = 1 AND _cal_equivalencia = 0
                GROUP BY llamado_nombre, anio_academico, _idlectivo, _idllamado, _geo_id
                ORDER BY llamado_nombre
            """)
            llamados = cur.fetchall()
            cur.execute("""
                SELECT mesa_examen_nombre, turno_examen_nombre, anio_academico,
                       actividad_codigo, _geo_id, fecha, _idfacultad
                FROM `SIU-SIUM`.mig_actas_examen_FI_nuevo
                WHERE _idfacultad = 1 AND _cal_equivalencia = 0
                GROUP BY mesa_examen_nombre, turno_examen_nombre, anio_academico,
                         actividad_codigo, _geo_id, fecha, _idfacultad
            """)
            mesas = cur.fetchall()
            cur.execute("""
                SELECT MIN(turno_examen_nombre) turno_examen_nombre,
                       MIN(anio_academico) anio_academico,
                       llamado_nombre,
                       mesa_examen_nombre,
                       MIN(actividad_codigo) actividad_codigo,
                       MIN(fecha) fecha,
                       MIN(_idfacultad) _idfacultad,
                       MIN(_idlectivo) _idlectivo,
                       MIN(_idllamado) _idllamado,
                       MIN(_geo_id) _geo_id,
                       MIN(_idmateria) _idmateria,
                       MIN(_idplan) _idplan
                FROM `SIU-SIUM`.mig_actas_examen_FI_nuevo
                WHERE _idfacultad = 1 AND _cal_equivalencia = 0
                GROUP BY llamado_nombre, mesa_examen_nombre
            """)
            llamados_mesa = cur.fetchall()
            cur.execute("SELECT id_sium, id_siu FROM `SIU-SIUM`.ubicaciones")
            ubicaciones = {f['id_sium']: f['id_siu'] for f in cur.fetchall()}
    finally:
        conexion.close()

    # Turnos
    ruta, wb, ws = leer_workbook('mig_turnos_20261102.xlsx')
    existentes = {str(f[0]).strip() for f in ws.iter_rows(min_row=2, values_only=True) if f and f[0]}
    nuevo_id = max_id(ws, 7) + 1
    agregados = 0
    for t in turnos:
        if t['turno_examen_nombre'] in existentes:
            continue
        ws.append([
            t['turno_examen_nombre'], int(t['anio_academico']), 1,
            fecha_ddmmyyyy(t['inicio']), fecha_ddmmyyyy(t['fin']),
            1, '', nuevo_id, int(t['_geo_id']), int(t['_idlectivo']), int(t['_idllamado']),
        ])
        nuevo_id += 1
        agregados += 1
    if agregados:
        guardar(ruta, wb)
    print('Turnos agregados:', agregados)

    # Llamados
    ruta, wb, ws = leer_workbook('mig_llamados_20261102.xlsx')
    existentes = {str(f[2]).strip() for f in ws.iter_rows(min_row=2, values_only=True) if f and f[2]}
    nuevo_id = max_id(ws, 8) + 1
    agregados = 0
    for ll in llamados:
        if ll['llamado_nombre'] in existentes:
            continue
        ws.append([
            ll['turno_examen_nombre'], int(ll['anio_academico']), ll['llamado_nombre'],
            fecha_ddmmyyyy(ll['inicio']), fecha_ddmmyyyy(ll['fin']),
            1, int(ll['_idlectivo']), int(ll['_idllamado']), nuevo_id, 'N',
            int(ll['_geo_id']), '', '',
        ])
        nuevo_id += 1
        agregados += 1
    if agregados:
        guardar(ruta, wb)
    print('Llamados agregados:', agregados)

    # Mesas
    ruta, wb, ws = leer_workbook('mig_mesas_20261102.xlsx')
    existentes = set()
    for f in ws.iter_rows(min_row=2, values_only=True):
        if not f or not f[0]:
            continue
        existentes.add((str(f[0]).strip(), str(f[1]).strip(), int(float(f[2])), str(f[3]).strip(), int(float(f[13])), fecha_iso(f[14])))
    nuevo_id = max_id(ws, 12) + 1
    agregados = 0
    for m in mesas:
        clave = (m['mesa_examen_nombre'], m['turno_examen_nombre'], int(m['anio_academico']), str(m['actividad_codigo']).strip(), int(m['_geo_id']), fecha_iso(m['fecha']))
        if clave in existentes:
            continue
        ws.append([
            m['mesa_examen_nombre'], m['turno_examen_nombre'], int(m['anio_academico']),
            m['actividad_codigo'], ubicaciones.get(m['_geo_id'], ''), 3, 108, '', 'P',
            1, '', '', nuevo_id, int(m['_geo_id']), fecha_iso(m['fecha']),
            m['mesa_examen_nombre'], m['turno_examen_nombre'], '', '',
        ])
        existentes.add(clave)
        nuevo_id += 1
        agregados += 1
    if agregados:
        guardar(ruta, wb)
    print('Mesas agregadas:', agregados)

    # Llamados mesa
    ruta, wb, ws = leer_workbook('mig_llamados_mesa_20261102.xlsx')
    existentes = {(str(f[2]).strip(), str(f[3]).strip()) for f in ws.iter_rows(min_row=2, values_only=True) if f and f[2]}
    nuevo_id = max_id(ws, 15) + 1
    agregados = 0
    for lm in llamados_mesa:
        clave = (lm['llamado_nombre'], lm['mesa_examen_nombre'])
        if clave in existentes:
            continue
        ws.append([
            lm['turno_examen_nombre'], int(lm['anio_academico']), lm['llamado_nombre'],
            lm['mesa_examen_nombre'], lm['actividad_codigo'], fecha_ddmmyyyy(lm['fecha']),
            '08:00:00', '22:00:00', '', '', '', '', 1,
            int(lm['_idlectivo']), int(lm['_idllamado']), nuevo_id,
            int(lm['_geo_id']), lm['_idmateria'], int(lm['_idplan']),
        ])
        existentes.add(clave)
        nuevo_id += 1
        agregados += 1
    if agregados:
        guardar(ruta, wb)
    print('Llamados_mesa agregados:', agregados)


if __name__ == '__main__':
    main()
