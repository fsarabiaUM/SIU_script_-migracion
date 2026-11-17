# -*- coding: utf-8 -*-
import argparse
import csv
import os
from collections import Counter

DEFAULT_DIR = r'C:\Users\Administrador\Documents\fi_migracion\final'


def leer(ruta):
    with open(ruta, encoding='utf-8-sig', newline='') as archivo:
        return list(csv.DictReader(archivo, delimiter=';'))


def doc(valor):
    return str(valor).strip()


def entero(valor):
    try:
        return int(str(valor).strip())
    except (TypeError, ValueError):
        return None


def verificar(rows, campos, alumnos, etiqueta):
    conteo = Counter()
    ejemplos = []
    planes = Counter()
    for fila in rows:
        clave = (doc(fila[campos['documento']]), entero(fila[campos['tipo']]))
        alumno = alumnos.get(clave)
        if not alumno:
            conteo['sin_alumno'] += 1
            if len(ejemplos) < 10:
                ejemplos.append(('SIN ALUMNO', clave))
            continue

        plan_acta = entero(fila[campos['plan']])
        version_acta = entero(fila[campos['version']])
        propuesta_acta = entero(fila[campos['propuesta']])
        plan_alumno = entero(alumno['_idplan'])
        version_alumno = entero(alumno['plan_version_actual'])
        propuesta_alumno = entero(alumno['propuesta'])

        if (
            plan_acta == plan_alumno
            and version_acta == version_alumno
            and propuesta_acta == propuesta_alumno
        ):
            conteo['coincide'] += 1
        else:
            conteo['no_coincide'] += 1
            planes[(plan_acta, plan_alumno)] += 1
            if len(ejemplos) < 10:
                ejemplos.append((
                    'NO COINCIDE',
                    clave,
                    'acta', (plan_acta, version_acta, propuesta_acta),
                    'alumno', (plan_alumno, version_alumno, propuesta_alumno),
                ))

    print('===', etiqueta, '===')
    print('  filas:', len(rows))
    print('  coincide:', conteo['coincide'])
    print('  no_coincide:', conteo['no_coincide'])
    print('  sin_alumno:', conteo['sin_alumno'])
    if planes:
        print('  planes (acta vs alumno):')
        for (pa, pb), cantidad in planes.most_common(15):
            print('    acta', pa, 'alumno', pb, '->', cantidad)
    for ejemplo in ejemplos:
        print('  ', ejemplo)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--dir', default=DEFAULT_DIR)
    args = parser.parse_args()

    alumnos_rows = leer(os.path.join(args.dir, 'alumnos_FI_nuevo.csv'))
    examenes = leer(os.path.join(args.dir, 'actas_examen_FI_nuevo.csv'))
    detalle = leer(os.path.join(args.dir, 'detalle_actas_examen_FI_nuevo.csv'))
    cursada = leer(os.path.join(args.dir, 'actas_cursada_FI_nuevo.csv'))

    alumnos = {}
    for fila in alumnos_rows:
        clave = (doc(fila['nro_documento']), entero(fila['tipo_documento']))
        alumnos[clave] = fila

    print('alumnos:', len(alumnos_rows))
    print('grupos:', dict(Counter(fila.get('_grupo', '') for fila in alumnos_rows)))

    verificar(examenes, {
        'documento': '_iddocumento',
        'tipo': '_idtipodocumento_siu',
        'plan': '_idplan',
        'version': '_plan_version',
        'propuesta': '_propuesta',
    }, alumnos, 'ACTAS DE EXAMEN')

    verificar(cursada, {
        'documento': '_IDDocumento',
        'tipo': 'tipo_documento',
        'plan': '_IDPlan',
        'version': 'plan_version',
        'propuesta': 'propuesta',
    }, alumnos, 'ACTAS DE CURSADA/PROMOCION')

    clave_examen = {
        (
            entero(f['_calificacion_id']),
            doc(f['_iddocumento']),
            entero(f['_idplan']),
            entero(f['_plan_version']),
            entero(f['_propuesta']),
        )
        for f in examenes
    }
    clave_detalle = {
        (
            entero(f['_calificacion_id']),
            doc(f['_iddocumento']),
            entero(f['_idplan']),
            entero(f['_plan_version']),
            entero(f['_propuesta']),
        )
        for f in detalle
    }
    print('=== DETALLE VS EXAMEN ===')
    print('  filas examen:', len(examenes))
    print('  filas detalle:', len(detalle))
    print('  solo en examen:', len(clave_examen - clave_detalle))
    print('  solo en detalle:', len(clave_detalle - clave_examen))


if __name__ == '__main__':
    main()
