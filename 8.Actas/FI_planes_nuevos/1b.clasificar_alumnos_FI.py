# -*- coding: utf-8 -*-
import argparse

import pymysql
import psycopg2
import psycopg2.extras

MYSQL_CONFIG = {
    'host': 'tales.um.edu.ar',
    'user': 'root',
    'password': 'qmzp1029',
    'database': 'fcsadm',
    'charset': 'utf8mb4',
    'cursorclass': pymysql.cursors.DictCursor,
}

PG_CONFIG = {
    'host': '192.168.11.34',
    'database': 'toba_3_3',
    'user': 'umuser',
    'password': 'qJCiAkXghxpbDW3',
}


def entero(valor):
    try:
        return int(str(valor).strip())
    except (TypeError, ValueError):
        return -1


def cargar_guarani(docs):
    conexion = psycopg2.connect(**PG_CONFIG)
    conexion.set_session(readonly=True)
    try:
        with conexion.cursor(cursor_factory=psycopg2.extras.RealDictCursor) as cur:
            cur.execute("""
                SELECT identificacion, propuesta_codigo, propuesta_nombre,
                       plan_codigo, plan_version, plan_version_codigo,
                       plan_version_nombre, estado_insc_propuesta
                FROM negocio.vw_alumnos
                WHERE identificacion = ANY(%s)
            """, (docs,))
            filas = cur.fetchall()
    finally:
        conexion.close()
    datos = {}
    for fila in filas:
        datos.setdefault(str(fila['identificacion']).strip(), []).append({
            'propuesta_codigo': fila['propuesta_codigo'],
            'propuesta_nombre': fila['propuesta_nombre'],
            'plan_codigo': fila['plan_codigo'],
            'plan_version': fila['plan_version'],
            'plan_version_codigo': fila['plan_version_codigo'],
            'plan_version_nombre': fila['plan_version_nombre'],
            'estado_insc_propuesta': fila['estado_insc_propuesta'],
        })
    return datos


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--idfacultad', type=int, default=1)
    args = parser.parse_args()
    if args.idfacultad != 1:
        raise SystemExit('Este proceso solo esta habilitado para idfacultad = 1')

    conexion = pymysql.connect(**MYSQL_CONFIG)
    try:
        with conexion.cursor() as cur:
            cur.execute("SELECT id_sium, id_siu FROM `SIU-SIUM`.documento")
            documentos = {f['id_sium']: f['id_siu'] for f in cur.fetchall()}

            cur.execute("""
                SELECT id_plan, idcarrera, carrera_siu, plan_siu, vinculo,
                       nombre_carrera
                FROM `SIU-SIUM`.propuesta
                WHERE idfacultad = 1
            """)
            propuestas = cur.fetchall()
            prop_por_id = {}
            prop_por_plan = {}
            for p in propuestas:
                p['plan_siu_int'] = entero(p['plan_siu'])
                p['carrera_siu_int'] = entero(p['carrera_siu'])
                prop_por_id[(p['id_plan'], p['idcarrera'])] = p
                prop_por_plan.setdefault(p['plan_siu_int'], []).append(p)

            cur.execute("""
                SELECT IDDocumento, IDTipoDoc, IDLectivo, Ins_Pla_ID,
                       Ins_Car_ID, Fecha
                FROM `SIU-SIUM`.SIUM_fiadm_inscripcion
                WHERE IDFacultad = 1
                  AND IDLectivo = 37
                  AND Ins_Pla_ID <> 0
                  AND Ins_Car_ID <> 0
            """)
            inscripciones = {}
            for fila in cur.fetchall():
                inscripciones[str(fila['IDDocumento']).strip()] = fila

            docs = sorted(inscripciones.keys())
            guarani = cargar_guarani(docs)

            cur.execute("DELETE FROM `SIU-SIUM`.mig_fi_alumnos_clasificacion")
            cur.execute("DELETE FROM `SIU-SIUM`.mig_fi_cambio_plan")

            filas = []
            sin_propuesta = []
            for doc, ins in inscripciones.items():
                prop_ins = prop_por_id.get((ins['Ins_Pla_ID'], ins['Ins_Car_ID']))
                if not prop_ins:
                    sin_propuesta.append(doc)
                    continue

                vinculo_ins = prop_ins['vinculo']
                plan_ins = prop_ins['plan_siu_int']
                tipo_siu = documentos.get(ins['IDTipoDoc'], -100)
                fecha = ins['Fecha']

                pares = []
                for g in guarani.get(doc, []):
                    plan_version = entero(g['plan_version'])
                    for p in prop_por_plan.get(plan_version, []):
                        pares.append((g, p))

                linked = [
                    (g, p) for g, p in pares
                    if p['vinculo'] == vinculo_ins
                ]

                if linked:
                    g, p = max(linked, key=lambda par: par[1]['plan_siu_int'])
                    filas.append((
                        doc, tipo_siu, plan_ins, ins['Ins_Pla_ID'],
                        ins['Ins_Car_ID'], fecha, 'ya_migrado_fi', 'S',
                        g['propuesta_codigo'], g['plan_codigo'],
                        g['plan_version_codigo'], g['plan_version_nombre'],
                        1, p['id_plan'], p['idcarrera'], p['plan_siu_int'],
                        p['carrera_siu_int'], 'N', 'S', vinculo_ins,
                    ))
                else:
                    es_nuevo = int(ins['Ins_Pla_ID']) in (16, 17)
                    filas.append((
                        doc, tipo_siu, plan_ins, ins['Ins_Pla_ID'],
                        ins['Ins_Car_ID'], fecha, 'nuevo',
                        'S' if guarani.get(doc) else 'N',
                        None, None, None, None,
                        None, None, None, None, None,
                        'S' if es_nuevo else 'N',
                        'N' if es_nuevo else 'S',
                        vinculo_ins,
                    ))

            if filas:
                cur.executemany("""
                    INSERT INTO `SIU-SIUM`.mig_fi_alumnos_clasificacion (
                        nro_documento, tipo_documento, plan_nuevo, id_plan_nuevo,
                        id_carrera_nueva, fecha_cambio, grupo, en_guarani,
                        guarani_propuesta_codigo, guarani_plan_codigo,
                        guarani_plan_version_codigo, guarani_plan_version_nombre,
                        old_idfacultad, old_idplan, old_idcarrera, old_plan_siu,
                        old_propuesta, corte_aplica, lectivo_solo,
                        vinculo_inscripcion
                    ) VALUES (
                        %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s
                    )
                """, filas)

            conexion.commit()
            print('Clasificacion FI:')
            print('  total:', len(filas))
            print('  ya_migrado_fi:', sum(1 for f in filas if f[6] == 'ya_migrado_fi'))
            print('  nuevo:', sum(1 for f in filas if f[6] == 'nuevo'))
            print('  con corte:', sum(1 for f in filas if f[17] == 'S'))
            print('  solo lectivo 37:', sum(1 for f in filas if f[18] == 'S'))
            print('  sin propuesta (excluidos):', len(sin_propuesta))
    finally:
        conexion.close()


if __name__ == '__main__':
    main()
