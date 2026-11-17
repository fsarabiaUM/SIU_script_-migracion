-- Completa comision_nombre y periodo_lectivo_nombre en las actas de cursada/promocion FI.
-- Usa las comisiones cargadas (2027) y genera el periodo 2026-2027.
-- Solo modifica SIU-SIUM.mig_acta_cursada_promocion_FI_nuevo.

UPDATE `SIU-SIUM`.mig_acta_cursada_promocion_FI_nuevo a
INNER JOIN `SIU-SIUM`.mig_comisiones c
  ON c._idfacultad = 1
 AND c._idplan = a._IDPlan
 AND c._idcarrera = a._idcarrera_actividad
 AND c._idmateria = a._IDMateria
 AND c._geo_id = a._geo_id
SET
  a.comision_nombre = c.nombre,
  a.periodo_lectivo_nombre = REPLACE(c.periodo_lectivo_nombre, '2027-2028', '2026-2027');

UPDATE `SIU-SIUM`.mig_acta_cursada_promocion_FI_nuevo a
INNER JOIN `SIU-SIUM`.mig_comisiones c
  ON c._idfacultad = 1
 AND c.actividad_codigo = a.actividad_codigo
 AND c._idmateria = a._IDMateria
 AND c._geo_id = a._geo_id
SET
  a.comision_nombre = c.nombre,
  a.periodo_lectivo_nombre = REPLACE(c.periodo_lectivo_nombre, '2027-2028', '2026-2027'),
  a._revisar = 'S'
WHERE a.comision_nombre = '-100';
