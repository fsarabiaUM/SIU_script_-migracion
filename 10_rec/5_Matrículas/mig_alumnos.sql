
select * from `SIU-SIUM`.documento d 


select 
'' as legajo,
id_siu as tipo_documento,
PCl_Per_ID as nro_documento,
carrera_siu as propuesta,
plan_siu as plan_version_ingreso,
plan_siu as plan_version_actual,
null as plan_version_actual_fecha,
1 as ubicacion,
'P' as modalidad,
'S' as regular,
'A' as calidad,
2024 as anio_academico,
/*(select PCl_Fecha from recadm.posinscripcion p where p.PIn_Fac_ID  = 6 and p.PIn_PCa_ID  = 4 
and p.PIn_Per_ID  = t.PCl_Per_ID
and p.PIn_Doc_ID  = t.PCl_Doc_ID
order by PCl_Fecha
limit 1
) as fecha_inscripcion,*/
null as fecha_inscripcion,
'A' as estado_inscripcion,
null as noreg_anio_academico,
null as noreg_fecha,
null as noreg_causa,
null as pasivo_fecha,
null as pasivo_motivo,
null as egre_titulo,
null as egre_fecha_egreso,
null as egre_nro_expediente,
null as egre_promedio,
null as egre_promedio_sin_aplazos,
null as egre_observaciones,
null as orientacion,
null as division
from (
SELECT 
d.id_siu,
cd.plan_siu,
cd.carrera_siu,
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
  concat('Rec_Lectivo_',2024,'_MZ_',MONTH(a.PCl_Fecha),'_',year(a.PCl_Fecha)) as llamado_nombre ,
 CONCAT("REC_", cd.vinculo, '_', a.PCl_PCa_ID, '_',month(a.PCl_Fecha),'_',year(a.PCl_Fecha),'_', s.codigo) AS mesa_examen_nombre,
   2024 as anio_academico,
  s.codigo,
  1 as x1,
  3 as x2,
  0 as x3,
  NULL as x4,
  'P' as x5,
  6 as x6,
  0 as x7,
  0 as x8,
  NULL as x9,
  1 as x10,
  a.PCl_Fecha,
  NULL as x11,
  NULL as x12,
  0 as x13,
  s.`_idmateria`,
  a.PCl_Per_ID,
  a.PCl_Doc_ID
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
inner join `SIU-SIUM`.documento d 
on a.PCl_Doc_ID = d.id_sium
WHERE YEAR(a.PCl_Fecha) = 2024
and cd.idfacultad = 6
and cd.id_plan  = 0
and cd.idcarrera  = 4
) as t
