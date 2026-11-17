-- Archivo de alumnos FI - lectivo 37 completo.
-- Vinculados: plan viejo de mig_alumnos/Guarani.
-- No vinculados/no cargados: plan de la inscripcion.
-- Solo escribe en SIU-SIUM.mig_alumnos_FI_nuevo.

DELETE FROM `SIU-SIUM`.mig_alumnos_FI_nuevo;

-- 1) Ya migrados con fila del plan viejo en mig_alumnos.
INSERT INTO `SIU-SIUM`.mig_alumnos_FI_nuevo (
    legajo, tipo_documento, nro_documento, propuesta, plan_version_ingreso,
    plan_version_actual, plan_version_actual_fecha, ubicacion, modalidad,
    regular, calidad, anio_academico, fecha_inscripcion, estado_inscripcion,
    noreg_anio_academico, noreg_fecha, noreg_causa, pasivo_fecha, pasivo_motivo,
    egre_titulo, egre_fecha_egreso, egre_nro_expediente, egre_promedio,
    egre_promedio_sin_aplazos, egre_observaciones, ID_LECTIVO_SIUM,
    ID_LECTIVO_MATRICULACION, _idfacultad, _idplan, _idcarrera,
    orientacion, division, _grupo, _revisar
)
SELECT
    m.legajo, m.tipo_documento, m.nro_documento, c.old_propuesta,
    c.old_plan_siu, c.old_plan_siu, NULL, m.ubicacion, m.modalidad,
    m.regular, m.calidad, m.anio_academico, m.fecha_inscripcion,
    m.estado_inscripcion, m.noreg_anio_academico, m.noreg_fecha,
    m.noreg_causa, m.pasivo_fecha, m.pasivo_motivo, m.egre_titulo,
    m.egre_fecha_egreso, m.egre_nro_expediente, m.egre_promedio,
    m.egre_promedio_sin_aplazos, m.egre_observaciones, m.ID_LECTIVO_SIUM,
    m.ID_LECTIVO_MATRICULACION, m._idfacultad, p_actual.id_plan,
    p_actual.idcarrera, m.orientacion, m.division, 'ya_migrado_fi', 'N'
FROM `SIU-SIUM`.mig_alumnos m
INNER JOIN `SIU-SIUM`.mig_fi_alumnos_clasificacion c
    ON c.nro_documento = m.nro_documento
   AND c.tipo_documento = m.tipo_documento
   AND c.grupo = 'ya_migrado_fi'
   AND (
        m.plan_version_actual = c.old_plan_siu
        OR m.plan_version_ingreso = c.old_plan_siu
   )
INNER JOIN `SIU-SIUM`.propuesta p_actual
    ON p_actual.idfacultad = 1
   AND p_actual.plan_siu = c.old_plan_siu
   AND p_actual.carrera_siu = c.old_propuesta
WHERE m._idfacultad = 1;

-- 2) Ya migrados vinculados sin fila vieja: se construyen desde mig_alumnos_para_SIU.
INSERT INTO `SIU-SIUM`.mig_alumnos_FI_nuevo (
    legajo, tipo_documento, nro_documento, propuesta, plan_version_ingreso,
    plan_version_actual, plan_version_actual_fecha, ubicacion, modalidad,
    regular, calidad, anio_academico, fecha_inscripcion, estado_inscripcion,
    noreg_anio_academico, noreg_fecha, noreg_causa, pasivo_fecha, pasivo_motivo,
    egre_titulo, egre_fecha_egreso, egre_nro_expediente, egre_promedio,
    egre_promedio_sin_aplazos, egre_observaciones, ID_LECTIVO_SIUM,
    ID_LECTIVO_MATRICULACION, _idfacultad, _idplan, _idcarrera,
    orientacion, division, _grupo, _revisar
)
SELECT
    m.legajo, m.tipo_documento, m.nro_documento, c.old_propuesta,
    c.old_plan_siu, c.old_plan_siu, NULL, m.ubicacion, m.modalidad,
    m.regular, m.calidad, m.anio_academico, m.fecha_inscripcion,
    m.estado_inscripcion, m.noreg_anio_academico, m.noreg_fecha,
    m.noreg_causa, m.pasivo_fecha, m.pasivo_motivo, m.egre_titulo,
    m.egre_fecha_egreso, m.egre_nro_expediente, m.egre_promedio,
    m.egre_promedio_sin_aplazos, m.egre_observaciones, m.ID_LECTIVO_SIUM,
    m.ID_LECTIVO_MATRICULACION, m._idfacultad, p_actual.id_plan,
    p_actual.idcarrera, m.orientacion, m.division, 'ya_migrado_fi', 'S'
FROM `SIU-SIUM`.mig_alumnos_para_SIU m
INNER JOIN `SIU-SIUM`.mig_fi_alumnos_clasificacion c
    ON c.nro_documento = m.nro_documento
   AND c.tipo_documento = m.tipo_documento
   AND c.plan_nuevo = m.plan_version_actual
   AND c.grupo = 'ya_migrado_fi'
LEFT JOIN `SIU-SIUM`.mig_alumnos old
    ON old.nro_documento = m.nro_documento
   AND old.tipo_documento = m.tipo_documento
   AND old._idfacultad = 1
   AND old._idplan = c.old_idplan
   AND old._idcarrera = c.old_idcarrera
INNER JOIN `SIU-SIUM`.propuesta p_actual
    ON p_actual.idfacultad = 1
   AND p_actual.plan_siu = c.old_plan_siu
   AND p_actual.carrera_siu = c.old_propuesta
WHERE old.nro_documento IS NULL;

-- 3) No vinculados/no cargados con plan nuevo: desde mig_alumnos_para_SIU.
INSERT INTO `SIU-SIUM`.mig_alumnos_FI_nuevo (
    legajo, tipo_documento, nro_documento, propuesta, plan_version_ingreso,
    plan_version_actual, plan_version_actual_fecha, ubicacion, modalidad,
    regular, calidad, anio_academico, fecha_inscripcion, estado_inscripcion,
    noreg_anio_academico, noreg_fecha, noreg_causa, pasivo_fecha, pasivo_motivo,
    egre_titulo, egre_fecha_egreso, egre_nro_expediente, egre_promedio,
    egre_promedio_sin_aplazos, egre_observaciones, ID_LECTIVO_SIUM,
    ID_LECTIVO_MATRICULACION, _idfacultad, _idplan, _idcarrera,
    orientacion, division, _grupo, _revisar
)
SELECT
    m.legajo, m.tipo_documento, m.nro_documento, m.propuesta,
    m.plan_version_ingreso, c.plan_nuevo, m.plan_version_actual_fecha,
    m.ubicacion, m.modalidad, m.regular, m.calidad, m.anio_academico,
    m.fecha_inscripcion, m.estado_inscripcion, m.noreg_anio_academico,
    m.noreg_fecha, m.noreg_causa, m.pasivo_fecha, m.pasivo_motivo,
    m.egre_titulo, m.egre_fecha_egreso, m.egre_nro_expediente,
    m.egre_promedio, m.egre_promedio_sin_aplazos, m.egre_observaciones,
    m.ID_LECTIVO_SIUM, m.ID_LECTIVO_MATRICULACION, m._idfacultad,
    p_actual.id_plan, p_actual.idcarrera, m.orientacion, m.division, 'nuevo', 'N'
FROM `SIU-SIUM`.mig_alumnos_para_SIU m
INNER JOIN `SIU-SIUM`.mig_fi_alumnos_clasificacion c
    ON c.nro_documento = m.nro_documento
   AND c.tipo_documento = m.tipo_documento
   AND c.plan_nuevo = m.plan_version_actual
   AND c.grupo = 'nuevo'
   AND c.corte_aplica = 'S'
INNER JOIN `SIU-SIUM`.propuesta p_actual
    ON p_actual.idfacultad = 1
   AND p_actual.plan_siu = c.plan_nuevo
   AND p_actual.carrera_siu = m.propuesta;

-- 4) No vinculados con plan viejo: desde mig_alumnos.
INSERT INTO `SIU-SIUM`.mig_alumnos_FI_nuevo (
    legajo, tipo_documento, nro_documento, propuesta, plan_version_ingreso,
    plan_version_actual, plan_version_actual_fecha, ubicacion, modalidad,
    regular, calidad, anio_academico, fecha_inscripcion, estado_inscripcion,
    noreg_anio_academico, noreg_fecha, noreg_causa, pasivo_fecha, pasivo_motivo,
    egre_titulo, egre_fecha_egreso, egre_nro_expediente, egre_promedio,
    egre_promedio_sin_aplazos, egre_observaciones, ID_LECTIVO_SIUM,
    ID_LECTIVO_MATRICULACION, _idfacultad, _idplan, _idcarrera,
    orientacion, division, _grupo, _revisar
)
SELECT
    m.legajo, m.tipo_documento, m.nro_documento, m.propuesta,
    m.plan_version_ingreso, c.plan_nuevo, m.plan_version_actual_fecha,
    m.ubicacion, m.modalidad, m.regular, m.calidad, m.anio_academico,
    m.fecha_inscripcion, m.estado_inscripcion, m.noreg_anio_academico,
    m.noreg_fecha, m.noreg_causa, m.pasivo_fecha, m.pasivo_motivo,
    m.egre_titulo, m.egre_fecha_egreso, m.egre_nro_expediente,
    m.egre_promedio, m.egre_promedio_sin_aplazos, m.egre_observaciones,
    m.ID_LECTIVO_SIUM, m.ID_LECTIVO_MATRICULACION, m._idfacultad,
    p_actual.id_plan, p_actual.idcarrera, m.orientacion, m.division, 'nuevo', 'N'
FROM `SIU-SIUM`.mig_alumnos m
INNER JOIN `SIU-SIUM`.mig_fi_alumnos_clasificacion c
    ON c.nro_documento = m.nro_documento
   AND c.tipo_documento = m.tipo_documento
   AND c.grupo = 'nuevo'
   AND c.corte_aplica = 'N'
   AND c.id_plan_nuevo = m._idplan
   AND c.id_carrera_nueva = m._idcarrera
INNER JOIN `SIU-SIUM`.propuesta p_actual
    ON p_actual.idfacultad = 1
   AND p_actual.plan_siu = c.plan_nuevo
   AND p_actual.carrera_siu = m.propuesta
WHERE m._idfacultad = 1;

-- Deja una sola fila por documento (la de mayor anio academico).
DELETE a
FROM `SIU-SIUM`.mig_alumnos_FI_nuevo a
INNER JOIN `SIU-SIUM`.mig_alumnos_FI_nuevo b
    ON a.nro_documento = b.nro_documento
   AND (
        a.anio_academico < b.anio_academico
        OR (a.anio_academico = b.anio_academico AND a._id < b._id)
   );
