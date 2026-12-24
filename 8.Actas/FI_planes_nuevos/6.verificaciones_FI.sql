-- Verificaciones del proceso FI planes nuevos.
-- Solo lectura.

SELECT 'ACTAS_EXAMEN' AS control, COUNT(*) AS total
FROM `SIU-SIUM`.mig_actas_examen_FI_nuevo;

SELECT 'ACTAS_CURSADA' AS control, COUNT(*) AS total
FROM `SIU-SIUM`.mig_acta_cursada_promocion_FI_nuevo;

SELECT 'ALUMNOS_FI_NUEVO' AS control, COUNT(*) AS total
FROM `SIU-SIUM`.mig_alumnos_FI_nuevo;

SELECT 'EXAMEN_POR_ESTRATEGIA' AS control, _plan_strategy, COUNT(*) AS total
FROM `SIU-SIUM`.mig_actas_examen_FI_nuevo
GROUP BY _plan_strategy;

SELECT 'CURSADA_POR_ESTRATEGIA' AS control, _plan_strategy, _revisar, COUNT(*) AS total
FROM `SIU-SIUM`.mig_acta_cursada_promocion_FI_nuevo
GROUP BY _plan_strategy, _revisar;

SELECT 'CURSADA_COMISION_100' AS control, COUNT(*) AS total
FROM `SIU-SIUM`.mig_acta_cursada_promocion_FI_nuevo
WHERE comision_nombre IS NULL
   OR comision_nombre = '-100'
   OR periodo_lectivo_nombre IS NULL
   OR periodo_lectivo_nombre = '-100';

SELECT 'EXAMEN_DESPUES_CAMBIO' AS control, COUNT(*) AS total
FROM `SIU-SIUM`.mig_actas_examen_FI_nuevo e
INNER JOIN `SIU-SIUM`.mig_fi_alumnos_clasificacion c
    ON c.nro_documento = e._iddocumento
   AND c.corte_aplica = 'S'
WHERE e.fecha >= e._fecha_cambio_plan;

SELECT 'CURSADA_DESPUES_CAMBIO' AS control, COUNT(*) AS total
FROM `SIU-SIUM`.mig_acta_cursada_promocion_FI_nuevo a
INNER JOIN `SIU-SIUM`.mig_fi_alumnos_clasificacion c
    ON c.nro_documento = a._IDDocumento
   AND c.corte_aplica = 'S'
WHERE a.fecha >= a._fecha_cambio_plan;

SELECT 'EXAMEN_PLAN_NO_PROPUESTA' AS control, COUNT(*) AS total
FROM `SIU-SIUM`.mig_actas_examen_FI_nuevo e
LEFT JOIN `SIU-SIUM`.propuesta p
    ON p.idfacultad = 1
   AND p.id_plan = e._idplan
   AND p.idcarrera = e.inscripcion_carrera
WHERE p.id_plan IS NULL;

SELECT 'CURSADA_PLAN_NO_PROPUESTA' AS control, COUNT(*) AS total
FROM `SIU-SIUM`.mig_acta_cursada_promocion_FI_nuevo a
LEFT JOIN `SIU-SIUM`.propuesta p
    ON p.idfacultad = 1
   AND p.id_plan = a._IDPlan
   AND p.idcarrera = a._idcarrera_actividad
WHERE p.id_plan IS NULL;

SELECT 'EXAMEN_SIN_ACTIVIDAD' AS control, COUNT(*) AS total
FROM `SIU-SIUM`.mig_actas_examen_FI_nuevo e
LEFT JOIN `SIU-SIUM`.actividades a
  ON a._idfacultad = 1
 AND a._idplan = e._idplan
 AND a._idcarrera = e.inscripcion_carrera
 AND a._idmateria = e._idmateria
WHERE a.codigo IS NULL;

SELECT 'CURSADA_SIN_ACTIVIDAD' AS control, COUNT(*) AS total
FROM `SIU-SIUM`.mig_acta_cursada_promocion_FI_nuevo c
LEFT JOIN `SIU-SIUM`.actividades a
  ON a._idfacultad = 1
 AND a._idplan = c._IDPlan
 AND a._idcarrera = c._idcarrera_actividad
 AND a._idmateria = c._IDMateria
WHERE a.codigo IS NULL;

SELECT 'EXAMEN_DUPLICADO' AS control, _calificacion_id, COUNT(*) AS total
FROM `SIU-SIUM`.mig_actas_examen_FI_nuevo
GROUP BY _calificacion_id
HAVING COUNT(*) > 1;

SELECT 'CURSADA_DUPLICADA' AS control, _IDDocumento, _IDTipoDoc, _IDLectivo, _IDMateria, _IDPlan, COUNT(*) AS total
FROM `SIU-SIUM`.mig_acta_cursada_promocion_FI_nuevo
GROUP BY _IDDocumento, _IDTipoDoc, _IDLectivo, _IDMateria, _IDPlan
HAVING COUNT(*) > 1;

SELECT 'REVISAR_MATERIA_5002' AS control, _IDDocumento, _IDMateria, _IDPlan, _plan_strategy, fecha
FROM `SIU-SIUM`.mig_acta_cursada_promocion_FI_nuevo
WHERE _revisar = 'S' AND _IDMateria = '5002'
ORDER BY _IDDocumento;

SELECT 'EXAMEN_FALLBACK' AS control, COUNT(*) AS total
FROM `SIU-SIUM`.mig_actas_examen_FI_nuevo
WHERE _plan_strategy = 'F';

SELECT 'CURSADA_FALLBACK' AS control, COUNT(*) AS total
FROM `SIU-SIUM`.mig_acta_cursada_promocion_FI_nuevo
WHERE _plan_strategy = 'F';

SELECT 'TDS_PLAN_10_3_EXAMEN' AS control, COUNT(*) AS total
FROM `SIU-SIUM`.mig_actas_examen_FI_nuevo
WHERE _idplan = 10 AND inscripcion_carrera = 3;

SELECT 'TDS_PLAN_10_3_CURSADA' AS control, COUNT(*) AS total
FROM `SIU-SIUM`.mig_acta_cursada_promocion_FI_nuevo
WHERE _IDPlan = 10 AND _idcarrera_actividad = 3;

SELECT 'ALUMNOS_POR_GRUPO' AS control, _grupo, COUNT(*) AS total
FROM `SIU-SIUM`.mig_alumnos_FI_nuevo
GROUP BY _grupo;

SELECT 'ALUMNOS_POR_IDPLAN' AS control, _idplan, _idcarrera, plan_version_actual, COUNT(*) AS total
FROM `SIU-SIUM`.mig_alumnos_FI_nuevo
GROUP BY _idplan, _idcarrera, plan_version_actual;

-- ======================================================================
-- VERIFICACIONES PLAN 322 / RESIDUOS 312
-- Si aparece cualquier fila con 312, NO continuar: esos alumnos no
-- cruzan contra mig_fi_alumnos_clasificacion.plan_nuevo = 322 y se
-- perderian alumnos/actas.
-- Resultado esperado: 0 en todas.
-- ======================================================================

SELECT 'PLAN_312_EN_MIG_ALUMNOS_PARA_SIU' AS control, COUNT(*) AS total
FROM `SIU-SIUM`.mig_alumnos_para_SIU
WHERE _idfacultad = 1
  AND plan_version_actual = 312;

SELECT 'PLAN_312_EN_ALUMNOS_FI_NUEVO' AS control, COUNT(*) AS total
FROM `SIU-SIUM`.mig_alumnos_FI_nuevo
WHERE plan_version_actual = 312;

SELECT 'PLAN_312_EN_ACTAS_EXAMEN_FI' AS control, COUNT(*) AS total
FROM `SIU-SIUM`.mig_actas_examen_FI_nuevo
WHERE _plan_version = 312;

SELECT 'PLAN_312_EN_ACTAS_CURSADA_FI' AS control, COUNT(*) AS total
FROM `SIU-SIUM`.mig_acta_cursada_promocion_FI_nuevo
WHERE plan_version = 312;

SELECT 'ALUMNOS_CLASIFICADOS_SIN_FILA_FI' AS control, COUNT(*) AS total
FROM `SIU-SIUM`.mig_fi_alumnos_clasificacion c
LEFT JOIN `SIU-SIUM`.mig_alumnos_FI_nuevo a
  ON a.nro_documento = c.nro_documento
 AND a.tipo_documento = c.tipo_documento
WHERE c.grupo IN ('ya_migrado_fi', 'nuevo')
  AND a.nro_documento IS NULL;
