-- Libros de actas FI desde las tablas nuevas.
-- No toca mig_libros_de_actas original.

DELETE FROM `SIU-SIUM`.mig_libros_de_actas_FI_nuevo;

INSERT INTO `SIU-SIUM`.mig_libros_de_actas_FI_nuevo (
    nro_libro,
    nombre,
    descripcion,
    anio_academico,
    cant_max_folios_x_tomo,
    alcance_acta_regular,
    alcance_acta_promocion,
    alcance_acta_examen,
    propuesta,
    elemento,
    ubicacion,
    fecha_activacion,
    fecha_fin_vigencia,
    es_libro_activo,
    _idfacultad
)
SELECT
    e.nro_libro,
    e.nro_libro,
    '',
    e.anio_academico,
    NULL,
    'N',
    'N',
    'S',
    NULL,
    NULL,
    (SELECT u.id_siu FROM `SIU-SIUM`.ubicaciones u WHERE u.id_sium = e.geo_id),
    NULL,
    NULL,
    'S',
    e._idfacultad
FROM (
    SELECT
        nro_libro,
        MIN(anio_academico) AS anio_academico,
        MIN(_geo_id) AS geo_id,
        MIN(_idfacultad) AS _idfacultad
    FROM `SIU-SIUM`.mig_actas_examen_FI_nuevo
    WHERE _idfacultad = 1
      AND nro_libro IS NOT NULL
    GROUP BY nro_libro
) e;

INSERT INTO `SIU-SIUM`.mig_libros_de_actas_FI_nuevo (
    nro_libro,
    nombre,
    descripcion,
    anio_academico,
    cant_max_folios_x_tomo,
    alcance_acta_regular,
    alcance_acta_promocion,
    alcance_acta_examen,
    propuesta,
    elemento,
    ubicacion,
    fecha_activacion,
    fecha_fin_vigencia,
    es_libro_activo,
    _idfacultad
)
SELECT
    c.nro_libro,
    c.nro_libro,
    '',
    c.anio_academico,
    NULL,
    'S',
    'N',
    'N',
    NULL,
    NULL,
    (SELECT u.id_siu FROM `SIU-SIUM`.ubicaciones u WHERE u.id_sium = c.geo_id),
    NULL,
    NULL,
    'S',
    c._idfacultad
FROM (
    SELECT
        nro_libro,
        MIN(anio_academico) AS anio_academico,
        MIN(_geo_id) AS geo_id,
        MIN(_IDFacultad) AS _idfacultad
    FROM `SIU-SIUM`.mig_acta_cursada_promocion_FI_nuevo
    WHERE _IDFacultad = 1
      AND nro_libro IS NOT NULL
    GROUP BY nro_libro
) c;

UPDATE `SIU-SIUM`.mig_libros_de_actas_FI_nuevo
SET
    fecha_activacion = STR_TO_DATE(CONCAT(anio_academico, '-03-31'), '%Y-%m-%d'),
    fecha_fin_vigencia = STR_TO_DATE(CONCAT(anio_academico + 1, '-04-01'), '%Y-%m-%d')
WHERE _idfacultad = 1;
