-- ======================================================================
-- VALIDACIONES COMPLETAS DE MIG_ALUMNOS_PARA_SIU - FACULTAD 4
-- ======================================================================

-- ======================================================================
-- 1. VALIDACIÓN DE CAMPOS CON VALORES PERMITIDOS
-- ======================================================================
SELECT '1.1 - MODALIDAD INVALIDA' as tipo_control, 
       _id, legajo, tipo_documento, nro_documento, modalidad,
       'Debe ser P (Presencial) o D (Distancia)' as detalle
FROM mig_alumnos_para_SIU
WHERE _idfacultad = 4 AND modalidad NOT IN ('P', 'D')
UNION ALL
SELECT '1.2 - REGULAR INVALIDO', 
       _id, legajo, tipo_documento, nro_documento, regular,
       'Debe ser S (Regular) o N (No Regular)'
FROM mig_alumnos_para_SIU
WHERE _idfacultad = 4 AND regular NOT IN ('S', 'N')
UNION ALL
SELECT '1.3 - CALIDAD INVALIDA', 
       _id, legajo, tipo_documento, nro_documento, calidad,
       'Debe ser A (Activo) o P (Pasivo)'
FROM mig_alumnos_para_SIU
WHERE _idfacultad = 4 AND calidad NOT IN ('A', 'P')
UNION ALL
SELECT '1.4 - ESTADO INSCRIPCION INVALIDO', 
       _id, legajo, tipo_documento, nro_documento, estado_inscripcion,
       'Debe ser P (Pendiente), A (Aceptado) o R (Rechazado)'
FROM mig_alumnos_para_SIU
WHERE _idfacultad = 4 AND estado_inscripcion NOT IN ('P', 'A', 'R');

-- ======================================================================
-- 2. VALIDACIÓN DE FECHAS FUTURAS
-- ======================================================================
SELECT '2.1 - FECHA INSCRIPCION FUTURA' as tipo_control,
       _id, legajo, tipo_documento, nro_documento, fecha_inscripcion,
       'Fecha de inscripción no puede ser futura' as detalle
FROM mig_alumnos_para_SIU
WHERE _idfacultad = 4 AND fecha_inscripcion > CURDATE()
UNION ALL
SELECT '2.2 - FECHA NO REGULAR FUTURA',
       _id, legajo, tipo_documento, nro_documento, noreg_fecha,
       'Fecha de pérdida de regularidad no puede ser futura'
FROM mig_alumnos_para_SIU
WHERE _idfacultad = 4 AND noreg_fecha IS NOT NULL AND noreg_fecha > CURDATE()
UNION ALL
SELECT '2.3 - FECHA PASIVO FUTURA',
       _id, legajo, tipo_documento, nro_documento, pasivo_fecha,
       'Fecha de pasividad no puede ser futura'
FROM mig_alumnos_para_SIU
WHERE _idfacultad = 4 AND pasivo_fecha IS NOT NULL AND pasivo_fecha > CURDATE()
UNION ALL
SELECT '2.4 - FECHA EGRESO FUTURA',
       _id, legajo, tipo_documento, nro_documento, egre_fecha_egreso,
       'Fecha de egreso no puede ser futura'
FROM mig_alumnos_para_SIU
WHERE _idfacultad = 4 AND egre_fecha_egreso IS NOT NULL AND egre_fecha_egreso > CURDATE();

-- ======================================================================
-- 3. ALUMNOS NO REGULARES - DATOS OBLIGATORIOS
-- ======================================================================
SELECT '3.1 - NO REGULAR SIN ANIO ACADEMICO' as tipo_control,
       _id, legajo, tipo_documento, nro_documento,
       'Alumno no regular sin noreg_anio_academico' as detalle
FROM mig_alumnos_para_SIU
WHERE _idfacultad = 4 AND regular = 'N' AND noreg_anio_academico IS NULL
UNION ALL
SELECT '3.2 - NO REGULAR SIN FECHA',
       _id, legajo, tipo_documento, nro_documento,
       'Alumno no regular sin noreg_fecha'
FROM mig_alumnos_para_SIU
WHERE _idfacultad = 4 AND regular = 'N' AND noreg_fecha IS NULL
UNION ALL
SELECT '3.3 - NO REGULAR SIN CAUSA',
       _id, legajo, tipo_documento, nro_documento,
       'Alumno no regular sin noreg_causa'
FROM mig_alumnos_para_SIU
WHERE _idfacultad = 4 AND regular = 'N' AND noreg_causa IS NULL;

-- ======================================================================
-- 4. ALUMNOS PASIVOS - DATOS OBLIGATORIOS
-- ======================================================================
SELECT '4.1 - PASIVO SIN FECHA' as tipo_control,
       _id, legajo, tipo_documento, nro_documento,
       'Alumno pasivo sin pasivo_fecha' as detalle
FROM mig_alumnos_para_SIU
WHERE _idfacultad = 4 AND calidad = 'P' AND pasivo_fecha IS NULL
UNION ALL
SELECT '4.2 - PASIVO SIN MOTIVO',
       _id, legajo, tipo_documento, nro_documento,
       'Alumno pasivo sin pasivo_motivo'
FROM mig_alumnos_para_SIU
WHERE _idfacultad = 4 AND calidad = 'P' AND pasivo_motivo IS NULL;

-- ======================================================================
-- 5. EGRESADOS - DATOS OBLIGATORIOS
-- ======================================================================
SELECT '5.1 - EGRESADO SIN FECHA EGRESO' as tipo_control,
       _id, legajo, tipo_documento, nro_documento,
       'Egresado sin egre_fecha_egreso' as detalle
FROM mig_alumnos_para_SIU
WHERE _idfacultad = 4 AND egre_titulo IS NOT NULL AND egre_fecha_egreso IS NULL
UNION ALL
SELECT '5.2 - EGRESADO SIN PROMEDIO',
       _id, legajo, tipo_documento, nro_documento,
       'Egresado sin egre_promedio'
FROM mig_alumnos_para_SIU
WHERE _idfacultad = 4 AND egre_titulo IS NOT NULL AND egre_promedio IS NULL
UNION ALL
SELECT '5.3 - EGRESADO SIN PROMEDIO SIN APLAZOS',
       _id, legajo, tipo_documento, nro_documento,
       'Egresado sin egre_promedio_sin_aplazos'
FROM mig_alumnos_para_SIU
WHERE _idfacultad = 4 AND egre_titulo IS NOT NULL AND egre_promedio_sin_aplazos IS NULL;

-- ======================================================================
-- 6. CONSISTENCIAS
-- ======================================================================
SELECT '6.1 - REGULAR NO PUEDE SER PASIVO' as tipo_control,
       _id, legajo, tipo_documento, nro_documento,
       CONCAT('regular=', regular, ', calidad=', calidad) as valores,
       'Un alumno Regular (S) no puede ser Pasivo (P)' as detalle
FROM mig_alumnos_para_SIU
WHERE _idfacultad = 4 AND regular = 'S' AND calidad = 'P'
UNION ALL
SELECT '6.2 - CAMBIO PLAN SIN FECHA',
       _id, legajo, tipo_documento, nro_documento,
       CONCAT('ingreso=', plan_version_ingreso, ', actual=', plan_version_actual),
       'Cambio de plan sin fecha de actualización'
FROM mig_alumnos_para_SIU
WHERE _idfacultad = 4 
  AND plan_version_ingreso != plan_version_actual 
  AND plan_version_actual_fecha IS NULL
UNION ALL
SELECT '6.3 - PROMEDIO INCONSISTENTE',
       _id, legajo, tipo_documento, nro_documento,
       CONCAT('prom=', egre_promedio, ', sin_aplazos=', egre_promedio_sin_aplazos),
       'Promedio sin aplazos no puede ser mayor al promedio general'
FROM mig_alumnos_para_SIU
WHERE _idfacultad = 4 
  AND egre_promedio IS NOT NULL 
  AND egre_promedio_sin_aplazos IS NOT NULL
  AND egre_promedio_sin_aplazos > egre_promedio;

-- ======================================================================
-- 7. DUPLICADOS
-- ======================================================================
SELECT '7.1 - ALUMNO DUPLICADO' as tipo_control,
       tipo_documento, nro_documento, propuesta,
       COUNT(*) as cantidad_duplicados,
       GROUP_CONCAT(_id) as ids_duplicados,
       'Mismo documento y propuesta' as detalle
FROM mig_alumnos_para_SIU
WHERE _idfacultad = 4
GROUP BY tipo_documento, nro_documento, propuesta
HAVING COUNT(*) > 1
UNION ALL
SELECT '7.2 - LEGAJO DUPLICADO',
       NULL, NULL, NULL,
       COUNT(*) as cantidad_duplicados,
       GROUP_CONCAT(_id) as ids_duplicados,
       CONCAT('Legajo ', legajo, ' duplicado') as detalle
FROM mig_alumnos_para_SIU
WHERE _idfacultad = 4 AND legajo IS NOT NULL AND legajo != ''
GROUP BY legajo
HAVING COUNT(*) > 1;

-- ======================================================================
-- 8. RELACIONES
-- ======================================================================
SELECT '8.1 - ALUMNO SIN PERSONA' as tipo_control,
       a._id, a.legajo, a.tipo_documento, a.nro_documento,
       'No existe en mig_personas' as detalle
FROM mig_alumnos_para_SIU a
LEFT JOIN (
select mp.tipo_documento , mp.nro_documento  from mig_personas mp 
union select cmp.tipo_documento , cmp.nro_documento  from CARGADOS_mig_personas cmp 
) p 
    ON a.tipo_documento = p.tipo_documento 
    AND a.nro_documento = p.nro_documento
WHERE a._idfacultad = 4 AND p.nro_documento IS NULL;

-- ======================================================================
-- 9. RESUMEN GENERAL DE ERRORES
-- ======================================================================
SELECT 'RESUMEN TOTAL ERRORES' as tipo_reporte,
       COUNT(*) as total_errores
FROM (
    SELECT _id FROM mig_alumnos_para_SIU WHERE _idfacultad = 4 AND modalidad NOT IN ('P', 'D')
    UNION ALL
    SELECT _id FROM mig_alumnos_para_SIU WHERE _idfacultad = 4 AND regular NOT IN ('S', 'N')
    UNION ALL
    SELECT _id FROM mig_alumnos_para_SIU WHERE _idfacultad = 4 AND calidad NOT IN ('A', 'P')
    UNION ALL
    SELECT _id FROM mig_alumnos_para_SIU WHERE _idfacultad = 4 AND estado_inscripcion NOT IN ('P', 'A', 'R')
    UNION ALL
    SELECT _id FROM mig_alumnos_para_SIU WHERE _idfacultad = 4 AND fecha_inscripcion > CURDATE()
    UNION ALL
    SELECT _id FROM mig_alumnos_para_SIU WHERE _idfacultad = 4 AND noreg_fecha > CURDATE()
    UNION ALL
    SELECT _id FROM mig_alumnos_para_SIU WHERE _idfacultad = 4 AND pasivo_fecha > CURDATE()
    UNION ALL
    SELECT _id FROM mig_alumnos_para_SIU WHERE _idfacultad = 4 AND egre_fecha_egreso > CURDATE()
    UNION ALL
    SELECT _id FROM mig_alumnos_para_SIU WHERE _idfacultad = 4 AND regular = 'N' AND noreg_anio_academico IS NULL
    UNION ALL
    SELECT _id FROM mig_alumnos_para_SIU WHERE _idfacultad = 4 AND regular = 'N' AND noreg_fecha IS NULL
    UNION ALL
    SELECT _id FROM mig_alumnos_para_SIU WHERE _idfacultad = 4 AND regular = 'N' AND noreg_causa IS NULL
    UNION ALL
    SELECT _id FROM mig_alumnos_para_SIU WHERE _idfacultad = 4 AND calidad = 'P' AND pasivo_fecha IS NULL
    UNION ALL
    SELECT _id FROM mig_alumnos_para_SIU WHERE _idfacultad = 4 AND calidad = 'P' AND pasivo_motivo IS NULL
    UNION ALL
    SELECT _id FROM mig_alumnos_para_SIU WHERE _idfacultad = 4 AND egre_titulo IS NOT NULL AND egre_fecha_egreso IS NULL
    UNION ALL
    SELECT _id FROM mig_alumnos_para_SIU WHERE _idfacultad = 4 AND egre_titulo IS NOT NULL AND egre_promedio IS NULL
    UNION ALL
    SELECT _id FROM mig_alumnos_para_SIU WHERE _idfacultad = 4 AND egre_titulo IS NOT NULL AND egre_promedio_sin_aplazos IS NULL
    UNION ALL
    SELECT _id FROM mig_alumnos_para_SIU WHERE _idfacultad = 4 AND regular = 'S' AND calidad = 'P'
    UNION ALL
    SELECT _id FROM mig_alumnos_para_SIU WHERE _idfacultad = 4 AND plan_version_ingreso != plan_version_actual AND plan_version_actual_fecha IS NULL
) errores;