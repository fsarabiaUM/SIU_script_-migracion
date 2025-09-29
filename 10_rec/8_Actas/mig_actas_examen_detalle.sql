
select 
'' as nro_acta,
concat('REC_EAD_',year(PCl_Fecha)) nro_libro,
id_siu as tipo_documento,
PCl_Per_ID as nro_documento,
carrera_siu as propuesta,
plan_siu as plan_version,
3 as tipo_inscripcion,
PCl_Fecha as fecha,
PCl_Folio as folio_fisico,
0 as folio,
null as reglon,
PCl_Calif as nota,
'' as resultado,
'' as observaciones,
codigo/*
1 as nro_tomo,
20 as renglones_folio,
2024 as anio_academico ,
turno_examen_nombre ,
mesa_examen_nombre ,
codigo as actividad_codigo,

'' as observaciones,
127 as escala_nota,
'C' as estado,
'periodo_lectivo_nombre' as periodo_lectivo_nombre,



0 as renglon,
100 as pct_asistencia,
null as cond_regularidad,
null as fecha_vigencia,

  ,
-- 
 '' as observaciones,
'C' as estado ,
*/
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
  a.PCl_Doc_ID,
  PCl_Libro,
  PCl_Folio,
  a.PCl_Calif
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

 