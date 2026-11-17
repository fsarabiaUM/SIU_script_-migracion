# -*- coding: utf-8 -*-
import psycopg2
import pymysql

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

TABLAS_LIBRO = [
    'mig_actas_examen_FI_nuevo',
    'mig_actas_examen_detalle_FI_nuevo',
    'mig_acta_cursada_promocion_FI_nuevo',
    'mig_libros_de_actas_FI_nuevo',
]


def normalizar(valor):
    if valor is None:
        return ''
    texto = str(valor).strip().upper().replace('_', ' ').replace('-', ' ')
    return ' '.join(texto.split())


def separar_base_sufijo(nro_libro):
    partes = nro_libro.split()
    if len(partes) > 1 and partes[-1].isdigit():
        return ' '.join(partes[:-1]), int(partes[-1])
    return nro_libro, None


def cargar_ocupados():
    conexion = psycopg2.connect(**PG_CONFIG)
    conexion.set_session(readonly=True)
    try:
        with conexion.cursor() as cur:
            cur.execute("SELECT nro_libro FROM negocio.sga_libros_actas")
            return {normalizar(fila[0]) for fila in cur.fetchall() if fila[0]}
    finally:
        conexion.close()


def normalizar_libros(cur):
    cur.execute(
        "UPDATE `SIU-SIUM`.mig_actas_examen_FI_nuevo "
        "SET nro_libro = TRIM(REPLACE(REPLACE(nro_libro, '_', ' '), '-', ' ')) "
        "WHERE nro_libro IS NOT NULL"
    )
    cur.execute(
        "UPDATE `SIU-SIUM`.mig_actas_examen_detalle_FI_nuevo "
        "SET nro_libro = TRIM(REPLACE(REPLACE(nro_libro, '_', ' '), '-', ' ')) "
        "WHERE nro_libro IS NOT NULL"
    )
    cur.execute(
        "UPDATE `SIU-SIUM`.mig_acta_cursada_promocion_FI_nuevo "
        "SET nro_libro = TRIM(REPLACE(REPLACE(nro_libro, '_', ' '), '-', ' ')) "
        "WHERE nro_libro IS NOT NULL"
    )
    cur.execute(
        "UPDATE `SIU-SIUM`.mig_libros_de_actas_FI_nuevo "
        "SET nro_libro = TRIM(REPLACE(REPLACE(nro_libro, '_', ' '), '-', ' ')), "
        "    nombre = TRIM(REPLACE(REPLACE(nombre, '_', ' '), '-', ' ')) "
        "WHERE nro_libro IS NOT NULL"
    )


def cargar_libros_nuevos(cur):
    libros = set()
    for tabla in TABLAS_LIBRO:
        cur.execute(
            "SELECT DISTINCT nro_libro FROM `SIU-SIUM`.`%s` "
            "WHERE nro_libro IS NOT NULL AND nro_libro <> ''" % tabla
        )
        libros.update(fila['nro_libro'] for fila in cur.fetchall())
    return libros


def siguiente_libre(base, sufijo_inicial, ocupados, usados):
    sufijo = sufijo_inicial
    while True:
        candidato = '%s %03d' % (base, sufijo)
        normalizado = normalizar(candidato)
        if normalizado not in ocupados and normalizado not in usados:
            return candidato, normalizado
        sufijo += 1


def main():
    ocupados = cargar_ocupados()
    conexion = pymysql.connect(**MYSQL_CONFIG)
    try:
        with conexion.cursor() as cur:
            normalizar_libros(cur)
            libros = cargar_libros_nuevos(cur)
            usados = {normalizar(libro) for libro in libros}
            cambios = []

            for libro in sorted(libros):
                actual = normalizar(libro)
                if actual not in ocupados:
                    continue

                base, sufijo = separar_base_sufijo(actual)
                sufijo_inicial = (sufijo + 1) if sufijo is not None else 1
                nuevo, nuevo_norm = siguiente_libre(base, sufijo_inicial, ocupados, usados)

                cur.execute(
                    "UPDATE `SIU-SIUM`.mig_actas_examen_FI_nuevo SET nro_libro = %s "
                    "WHERE nro_libro = %s AND _idfacultad = 1",
                    (nuevo, libro),
                )
                cur.execute(
                    "UPDATE `SIU-SIUM`.mig_actas_examen_detalle_FI_nuevo SET nro_libro = %s "
                    "WHERE nro_libro = %s AND _idfacultad = 1",
                    (nuevo, libro),
                )
                cur.execute(
                    "UPDATE `SIU-SIUM`.mig_acta_cursada_promocion_FI_nuevo SET nro_libro = %s "
                    "WHERE nro_libro = %s AND _IDFacultad = 1",
                    (nuevo, libro),
                )
                cur.execute(
                    "UPDATE `SIU-SIUM`.mig_libros_de_actas_FI_nuevo SET nro_libro = %s, nombre = %s "
                    "WHERE nro_libro = %s AND _idfacultad = 1",
                    (nuevo, nuevo, libro),
                )

                usados.discard(actual)
                usados.add(nuevo_norm)
                cambios.append((libro, nuevo))

            conexion.commit()

            if cambios:
                for anterior, nuevo in cambios:
                    print('Libro reasignado: %s -> %s' % (anterior, nuevo))
            else:
                print('Sin colisiones de libros.')
    finally:
        conexion.close()


if __name__ == '__main__':
    main()
