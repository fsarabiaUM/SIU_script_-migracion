select * from (
SELECT 
 CONCAT("REC_", cd.vinculo, '_', a.PCl_PCa_ID, '_',month(a.PCl_Fecha),'_',year(a.PCl_Fecha),'_', s.codigo) AS mesa_examen_nombre,
CONCAT( 'REC_MZ_Turno_',
   CASE MONTH(a.PCl_Fecha)
    WHEN 1 THEN 'Enero'
    WHEN 2 THEN 'Febrero'
    WHEN 3 THEN 'Marzo'
    WHEN 4 THEN 'Abril'
    WHEN 5 THEN 'Mayo'
    WHEN 6 THEN 'Junio'
    WHEN 7 THEN 'Julio'
    WHEN 8 THEN 'Agosto'
    WHEN 9 THEN 'Septiembre'
    WHEN 10 THEN 'Octubre'
    WHEN 11 THEN 'Noviembre'
    WHEN 12 THEN 'Diciembre'
    ELSE NULL
  END , '_',2024) AS turno_examen_nombre,
      2024 as anio_academico,
  s.codigo,
  1 as x1,
  3 as x2,
  -1110 as x3,
  NULL as x4,
  'P' as x5
FROM recadm.poscalif a
INNER JOIN `SIU-SIUM`.actividades s
  ON a.PCl_Fac_ID = s.`_idfacultad`
  AND a.PCl_PCa_ID = s.`_idcarrera`
  AND a.PCl_PMa_ID = s.`_idmateria`
INNER JOIN `SIU-SIUM`.propuesta c
  ON a.PCl_Fac_ID = c.idfacultad
  AND 0 = c.id_plan
  AND a.PCl_PCa_ID = c.idcarrera
 INNER JOIN `SIU-SIUM`.propuesta cd
  ON a.PCl_Fac_ID = c.idfacultad
  AND 0 = c.id_plan
  AND a.PCl_PCa_ID = c.idcarrera
WHERE YEAR(a.PCl_Fecha) = 2024
and cd.idfacultad = 6
and cd.id_plan  = 0
and cd.idcarrera  = 4
) as t
group by mesa_examen_nombre , turno_examen_nombre , anio_academico 