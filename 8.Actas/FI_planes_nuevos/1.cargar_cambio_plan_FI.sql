-- Carga el mapa de cambio de plan por alumno para FI planes nuevos.
-- Escribe solo en SIU-SIUM.mig_fi_cambio_plan.

DELETE FROM `SIU-SIUM`.mig_fi_cambio_plan;

INSERT IGNORE INTO `SIU-SIUM`.mig_fi_cambio_plan (
  nro_documento,
  tipo_documento,
  id_sium,
  plan_nuevo,
  id_plan_nuevo,
  id_carrera_nueva,
  fecha_cambio,
  plan_anterior_id,
  plan_anterior_carrera,
  plan_anterior_version
)
SELECT
  m.nro_documento,
  m.tipo_documento,
  d.id_sium,
  m.plan_version_actual,
  m._idplan,
  m._idcarrera,
  x.fecha_cambio,
  prev.Ins_Pla_ID,
  prev.Ins_Car_ID,
  pp.plan_siu
FROM `SIU-SIUM`.mig_alumnos_para_SIU m
INNER JOIN `SIU-SIUM`.documento d
  ON d.id_siu = m.tipo_documento
INNER JOIN (
  SELECT
    i.IDDocumento,
    i.IDTipoDoc,
    i.Ins_Pla_ID,
    i.Ins_Car_ID,
    MIN(i.Fecha) AS fecha_cambio
  FROM `SIU-SIUM`.SIUM_fiadm_inscripcion i
  WHERE i.IDLectivo = 37
  GROUP BY i.IDDocumento, i.IDTipoDoc, i.Ins_Pla_ID, i.Ins_Car_ID
) x
  ON x.IDDocumento = m.nro_documento
 AND x.IDTipoDoc = d.id_sium
 AND x.Ins_Pla_ID = m._idplan
 AND x.Ins_Car_ID = m._idcarrera
LEFT JOIN `SIU-SIUM`.SIUM_fiadm_inscripcion prev
  ON prev.IDDocumento = m.nro_documento
 AND prev.IDTipoDoc = d.id_sium
 AND prev.Fecha = (
   SELECT MAX(p2.Fecha)
   FROM `SIU-SIUM`.SIUM_fiadm_inscripcion p2
   WHERE p2.IDDocumento = m.nro_documento
     AND p2.IDTipoDoc = d.id_sium
     AND p2.Fecha < x.fecha_cambio
     AND p2.Ins_Pla_ID <> 0
     AND p2.Ins_Car_ID <> 0
     AND NOT (p2.Ins_Pla_ID = m._idplan AND p2.Ins_Car_ID = m._idcarrera)
 )
LEFT JOIN `SIU-SIUM`.propuesta pp
  ON pp.idfacultad = 1
 AND pp.id_plan = prev.Ins_Pla_ID
 AND pp.idcarrera = prev.Ins_Car_ID
WHERE m._idfacultad = 1
  AND m.plan_version_actual IN (312, 313, 318);
