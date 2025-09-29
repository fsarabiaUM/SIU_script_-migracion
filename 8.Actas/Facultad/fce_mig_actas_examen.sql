SET lc_time_names = 'es_ES';

----------------------------------------------------------- FCE

INSERT ignore INTO `SIU-SIUM`.mig_actas_examen
(nro_acta, nro_libro, nro_tomo, renglones_folio, anio_academico, turno_examen_nombre, mesa_examen_nombre,llamado_nombre, actividad_codigo, fecha, observaciones, escala_nota, estado, `_idfacultad`, `_calificacion_id`, `_libro`, `_folio`,`_idplan`,`_idmateria`,`_idlectivo`,`_idllamado` ,`_iddocumento`,`_idtipodoc`,`_reglon`,`_idtipodocumento_siu`,`_propuesta`,`_plan_version`,`_folio_fisico`,`_nota`,`_resultado`,`_tipo_inscripcion`,`_geo_id`,`_cal_equivalencia`,inscripcion_plan,inscripcion_carrera,inscripcion_idlectivo)
select 
	 '0' as nro_acta, 
	(	select 	concat( facultad_raiz.Fac_Acron, '_', calificacion_raiz.libro)   ) as nro_libro,
	1 as nro_tomo,
	'20' as renglones_folio,
	 (	select 	lectivo.lec_reducido from 	SIU_FCEADM.lectivo	where 		lectivo.idlectivo = calificacion_raiz.Cal_Lec_ID_Ex ) as anio_academico,
	concat(
  convert(facultad_raiz.Fac_Acron using latin1),
  '_Lec_',
  convert((select lectivo.lec_reducido from SIU_FCEADM.lectivo where lectivo.idlectivo = calificacion_raiz.Cal_Lec_ID_Ex) using latin1),
  '_',
  CASE 
    WHEN MONTH(calificacion_raiz.fecha) IN (4,5) THEN 'Llamado 1'
    WHEN MONTH(calificacion_raiz.fecha) IN (6,7) THEN 'Llamado 2'
    WHEN MONTH(calificacion_raiz.fecha) IN (8,9) THEN 'Llamado 3'
    WHEN MONTH(calificacion_raiz.fecha) IN (10,11) THEN 'Llamado 4'
    WHEN MONTH(calificacion_raiz.fecha) IN (12,1) THEN 'Llamado 5'
    WHEN MONTH(calificacion_raiz.fecha) IN (2,3) THEN 'Llamado 6'
    ELSE ''
  END
) as turno_examen_nombre,
(
  concat(
    convert(facultad_raiz.Fac_Acron using latin1),
    '_Lec_',
    convert((select lectivo.lec_reducido from SIU_FCEADM.lectivo where lectivo.idlectivo = calificacion_raiz.Cal_Lec_ID_Ex) using latin1),
    '_',
    convert(geo_raiz.Geo_Iniciales using latin1),
    '_',
    convert(
      concat(
        upper(left(monthname(calificacion_raiz.fecha), 1)),
        lower(substring(monthname(calificacion_raiz.fecha), 2))
      ) using latin1
    ),
    '_',
    (select codigo
     from `SIU-SIUM`.actividades
     where actividades._idfacultad = calificacion_raiz.idfacultad
       and actividades._idplan = calificacion_raiz.idplan
       and actividades._idcarrera = calificacion_raiz.inscripcion_carrera
       and actividades._idmateria = calificacion_raiz.idmateria
     limit 1)
  )
) as mesa_examen_nombre,
(
  concat(
    convert(facultad_raiz.Fac_Acron using latin1),
    '_Lec_',
    convert((select lectivo.lec_reducido from SIU_FCEADM.lectivo where lectivo.idlectivo = calificacion_raiz.Cal_Lec_ID_Ex) using latin1),
    '_',
    convert(geo_raiz.Geo_Iniciales using latin1),
    '_',
    convert(
      concat(
        upper(left(monthname(calificacion_raiz.fecha), 1)),
        lower(substring(monthname(calificacion_raiz.fecha), 2))
      ) using latin1
    )  
  )
) as llamado_nombre,
(
	select
		codigo
	from
		`SIU-SIUM`.actividades
	where
		actividades._idfacultad = calificacion_raiz.idfacultad
		and actividades.`_idplan` = calificacion_raiz.idplan
		and actividades.`_idcarrera` = calificacion_raiz.inscripcion_carrera
		and actividades.`_idmateria` = calificacion_raiz.idmateria
	limit 1
	) as actividad_codigo,
	fecha as fecha,
	null as observaciones,
	-1 as escala_nota,
	'C' as estado,
	facultad.IDFacultad,
	calificacion_raiz.id as calificacion_id,
	calificacion_raiz.libro,
	calificacion_raiz.folio,
	calificacion_raiz.IDPlan ,
	calificacion_raiz.IDMateria ,
	calificacion_raiz.Cal_Lec_ID_Ex,
	calificacion_raiz.Cal_Lla_ID_Ex ,
	calificacion_raiz.IDDocumento ,
	calificacion_raiz.IDTipoDoc ,
	0 as renglon,
	COALESCE((select id_siu from `SIU-SIUM`.documento where documento.id_sium = calificacion_raiz.IDTipoDoc) ,-100) as idtipodocumento_siu,
	COALESCE((
select carrera_siu from `SIU-SIUM`.propuesta where ltrim(rtrim(codigo_plan_0)) = ltrim(rtrim(
 SUBSTRING_INDEX(
        (SELECT codigo FROM `SIU-SIUM`.actividades 
         WHERE actividades._idfacultad = calificacion_raiz.idfacultad 
         AND actividades._idplan = calificacion_raiz.idplan 
       	 and actividades.`_idcarrera` = calificacion_raiz.inscripcion_carrera
         AND actividades._idmateria = calificacion_raiz.idmateria LIMIT 1), 
        '-', 
        1
    )
   )) limit 1 ) ,-100) as propuesta,
	COALESCE( ( 
    select plan_siu from `SIU-SIUM`.propuesta where ltrim(rtrim(codigo_plan_0)) = ltrim(rtrim(
 SUBSTRING_INDEX(
        (SELECT codigo FROM `SIU-SIUM`.actividades 
         WHERE actividades._idfacultad = calificacion_raiz.idfacultad 
         AND actividades._idplan = calificacion_raiz.idplan 
         and actividades.`_idcarrera` = calificacion_raiz.inscripcion_carrera
         AND actividades._idmateria = calificacion_raiz.idmateria LIMIT 1), 
        '-', 
        1
    )
     )) limit 1) ,-100) as plan_version,
	calificacion_raiz.folio as folio_fisico,
	calificacion_raiz.calif as nota ,
	'' as resultado,
	3 as tipo_inscripcion,
	calificacion_raiz.Cal_Geo_ID,
	calificacion_raiz.Cal_Equivalencia,
calificacion_raiz.inscripcion_plan,
calificacion_raiz.inscripcion_carrera,
calificacion_raiz.inscripcion_idlectivo
from  
	SIU_FCEADM.calificacion as calificacion_raiz
left join SIU_FCEADM.lectivo
	on
	calificacion_raiz.Cal_Lec_ID_Ex = lectivo.IDLectivo
inner join SIU_FCEADM.facultad
	on
	calificacion_raiz.idfacultad = facultad.idfacultad
inner JOIN `SIU-SIUM`.actividades a 
	on
	calificacion_raiz.IDFacultad = a._idfacultad
	and calificacion_raiz.inscripcion_plan = a._idplan
	and calificacion_raiz.inscripcion_carrera = a.`_idcarrera`
	and calificacion_raiz.IDMateria = a._idmateria
left join SIU_FCEADM.geografica geo_raiz
	on
	calificacion_raiz.Cal_Geo_ID = geo_raiz.Geo_ID
left join SIU_FCEADM.facultad facultad_raiz
	on
	calificacion_raiz.idfacultad = facultad_raiz.idfacultad
where
	SIU_FCEADM.lectivo.Lec_Reducido >= 2014
	and calificacion_raiz.IDFacultad = (
	select
		idfacultad
	from
		SIU_FCEADM.facultad)
order by
	calificacion_raiz.fecha,
	calificacion_raiz.id
	 



    -- Borramos las actas que no tienene relacion con los planes
    
	delete from    mig_actas_examen   where mesa_examen_nombre = ''


    -- FCE Generamos las escalas de notas
UPDATE `SIU-SIUM`.mig_actas_examen set escala_nota = 115 where mig_actas_examen.`_idfacultad`  = 5 and fecha <='2014-10-29';
 
UPDATE `SIU-SIUM`.mig_actas_examen set escala_nota = 116  where mig_actas_examen.`_idfacultad`  = 5 and fecha >='2014-10-30';


-- coloca las actas

UPDATE mig_actas_examen a
JOIN (
    SELECT 
        anio_academico,
        fecha,
        _geo_id,
        actividad_codigo,
        (1000000 + (@rownum := @rownum + 1) - 1) AS group_number
    FROM 
        (
            SELECT DISTINCT anio_academico, fecha, _geo_id, actividad_codigo
            FROM mig_actas_examen
            WHERE nro_acta = '0'
              AND (_cal_equivalencia = 0)
            ORDER BY anio_academico, fecha, _geo_id, actividad_codigo
        ) t,
        (SELECT @rownum := 0) r
) g ON 
    a.anio_academico = g.anio_academico AND 
    a.fecha = g.fecha AND 
    a._geo_id = g._geo_id AND 
    a.actividad_codigo = g.actividad_codigo
SET 
    a.nro_acta = g.group_number
WHERE 
    a.nro_acta = '0'
    AND (a._cal_equivalencia = 0);



insert into mig_actas_examen_detalle select * from mig_actas_examen




ALTER TABLE `SIU-SIUM`.mig_actas_examen_detalle ADD inscripcion_plan int NULL;

ALTER TABLE `SIU-SIUM`.mig_actas_examen_detalle ADD inscripcion_carrera int NULL;

ALTER TABLE `SIU-SIUM`.mig_actas_examen_detalle ADD inscripcion_idlectivo int NULL;

 
/****************************************************** NUEVO *****************************************************/



SET lc_time_names = 'es_ES';

INSERT ignore INTO `SIU-SIUM`.mig_actas_examen
(nro_acta, nro_libro, nro_tomo, renglones_folio, anio_academico, turno_examen_nombre, mesa_examen_nombre,llamado_nombre, actividad_codigo, fecha, observaciones, escala_nota, estado, `_idfacultad`, `_calificacion_id`, `_libro`, `_folio`,`_idplan`,`_idmateria`,`_idlectivo`,`_idllamado` ,`_iddocumento`,`_idtipodoc`,`_reglon`,`_idtipodocumento_siu`,`_propuesta`,`_plan_version`,`_folio_fisico`,`_nota`,`_resultado`,`_tipo_inscripcion`,`_geo_id`,`_cal_equivalencia`,inscripcion_plan,inscripcion_carrera,inscripcion_idlectivo)
select 
	 '0' as nro_acta, 
	(	select 	concat( facultad_raiz.Fac_Acron, '_', calificacion_raiz.libro)   ) as nro_libro,
	1 as nro_tomo,
	'20' as renglones_folio,
	 (	select 	lectivo.lec_reducido from 	SIU_FCEADM.lectivo	where 		lectivo.idlectivo = calificacion_raiz.Cal_Lec_ID_Ex ) as anio_academico,
	concat(
  convert(facultad_raiz.Fac_Acron using latin1),
  '_Lec_',
  convert((select lectivo.lec_reducido from SIU_FCEADM.lectivo where lectivo.idlectivo = calificacion_raiz.Cal_Lec_ID_Ex) using latin1),
  '_',
  CASE 
    WHEN MONTH(calificacion_raiz.fecha) IN (4,5) THEN 'Llamado 1'
    WHEN MONTH(calificacion_raiz.fecha) IN (6,7) THEN 'Llamado 2'
    WHEN MONTH(calificacion_raiz.fecha) IN (8,9) THEN 'Llamado 3'
    WHEN MONTH(calificacion_raiz.fecha) IN (10,11) THEN 'Llamado 4'
    WHEN MONTH(calificacion_raiz.fecha) IN (12,1) THEN 'Llamado 5'
    WHEN MONTH(calificacion_raiz.fecha) IN (2,3) THEN 'Llamado 6'
    ELSE ''
  END
) as turno_examen_nombre,
(
  concat(
    convert(facultad_raiz.Fac_Acron using latin1),
    '_Lec_',
    convert((select lectivo.lec_reducido from SIU_FCEADM.lectivo where lectivo.idlectivo = calificacion_raiz.Cal_Lec_ID_Ex) using latin1),
    '_',
    convert(geo_raiz.Geo_Iniciales using latin1),
    '_',
    convert(
      concat(
        upper(left(monthname(calificacion_raiz.fecha), 1)),
        lower(substring(monthname(calificacion_raiz.fecha), 2))
      ) using latin1
    ),
     '_',day(fecha),'_',calificacion_raiz.IDPlan,'_',
    (select codigo
     from `SIU-SIUM`.actividades
     where actividades._idfacultad = calificacion_raiz.idfacultad
       and actividades._idplan = calificacion_raiz.idplan
       and actividades._idcarrera = calificacion_raiz.inscripcion_carrera
       and actividades._idmateria = calificacion_raiz.idmateria
     limit 1)
  )
) as mesa_examen_nombre,
(
  concat(
    convert(facultad_raiz.Fac_Acron using latin1),
    '_Lec_',
    convert((select lectivo.lec_reducido from SIU_FCEADM.lectivo where lectivo.idlectivo = calificacion_raiz.Cal_Lec_ID_Ex) using latin1),
    '_',
    convert(geo_raiz.Geo_Iniciales using latin1),
    '_',
    convert(
      concat(
        upper(left(monthname(calificacion_raiz.fecha), 1)),
        lower(substring(monthname(calificacion_raiz.fecha), 2))
      ) using latin1
    )  
  )
) as llamado_nombre,
(
	select
		codigo
	from
		`SIU-SIUM`.actividades
	where
		actividades._idfacultad = calificacion_raiz.idfacultad
		and actividades.`_idplan` = calificacion_raiz.idplan
		and actividades.`_idcarrera` = calificacion_raiz.inscripcion_carrera
		and actividades.`_idmateria` = calificacion_raiz.idmateria
	limit 1
	) as actividad_codigo,
	fecha as fecha,
	null as observaciones,
	-1 as escala_nota,
	'C' as estado,
	facultad.IDFacultad,
	calificacion_raiz.id as calificacion_id,
	calificacion_raiz.libro,
	calificacion_raiz.folio,
	calificacion_raiz.IDPlan ,
	calificacion_raiz.IDMateria ,
	calificacion_raiz.Cal_Lec_ID_Ex,
	calificacion_raiz.Cal_Lla_ID_Ex ,
	calificacion_raiz.IDDocumento ,
	calificacion_raiz.IDTipoDoc ,
	0 as renglon,
	COALESCE((select id_siu from `SIU-SIUM`.documento where documento.id_sium = calificacion_raiz.IDTipoDoc) ,-100) as idtipodocumento_siu,
	COALESCE((
select carrera_siu from `SIU-SIUM`.propuesta where ltrim(rtrim(codigo_plan_0)) = ltrim(rtrim(
 SUBSTRING_INDEX(
        (SELECT codigo FROM `SIU-SIUM`.actividades 
         WHERE actividades._idfacultad = calificacion_raiz.idfacultad 
         AND actividades._idplan = calificacion_raiz.idplan 
       	 and actividades.`_idcarrera` = calificacion_raiz.inscripcion_carrera
         AND actividades._idmateria = calificacion_raiz.idmateria LIMIT 1), 
        '-', 
        1
    )
   )) limit 1 ) ,-100) as propuesta,
	COALESCE( ( 
    select plan_siu from `SIU-SIUM`.propuesta where ltrim(rtrim(codigo_plan_0)) = ltrim(rtrim(
 SUBSTRING_INDEX(
        (SELECT codigo FROM `SIU-SIUM`.actividades 
         WHERE actividades._idfacultad = calificacion_raiz.idfacultad 
         AND actividades._idplan = calificacion_raiz.idplan 
         and actividades.`_idcarrera` = calificacion_raiz.inscripcion_carrera
         AND actividades._idmateria = calificacion_raiz.idmateria LIMIT 1), 
        '-', 
        1
    )
     )) limit 1) ,-100) as plan_version,
	calificacion_raiz.folio as folio_fisico,
	calificacion_raiz.calif as nota ,
	'' as resultado,
	3 as tipo_inscripcion,
	calificacion_raiz.Cal_Geo_ID,
	calificacion_raiz.Cal_Equivalencia,
calificacion_raiz.inscripcion_plan,
calificacion_raiz.inscripcion_carrera,
calificacion_raiz.inscripcion_idlectivo
from  
	SIU_FCEADM.calificacion as calificacion_raiz
left join SIU_FCEADM.lectivo
	on
	calificacion_raiz.Cal_Lec_ID_Ex = lectivo.IDLectivo
inner join SIU_FCEADM.facultad
	on
	calificacion_raiz.idfacultad = facultad.idfacultad
inner JOIN `SIU-SIUM`.actividades a 
	on
	calificacion_raiz.IDFacultad = a._idfacultad
	and calificacion_raiz.inscripcion_plan = a._idplan
	and calificacion_raiz.inscripcion_carrera = a.`_idcarrera`
	and calificacion_raiz.IDMateria = a._idmateria
left join SIU_FCEADM.geografica geo_raiz
	on
	calificacion_raiz.Cal_Geo_ID = geo_raiz.Geo_ID
left join SIU_FCEADM.facultad facultad_raiz
	on
	calificacion_raiz.idfacultad = facultad_raiz.idfacultad
where
	SIU_FCEADM.lectivo.Lec_Reducido >= 2014
	and calificacion_raiz.IDFacultad = (
	select
		idfacultad
	from
		SIU_FCEADM.facultad)
order by
	calificacion_raiz.fecha,
	calificacion_raiz.id
	 
-- FCE
UPDATE `SIU-SIUM`.mig_actas_examen set escala_nota = 115 where mig_actas_examen.`_idfacultad`  = 5 and fecha <='2014-10-29';
 
UPDATE `SIU-SIUM`.mig_actas_examen set escala_nota = 116  where mig_actas_examen.`_idfacultad`  = 5 and fecha >='2014-10-30';

	
	
	


insert into mig_actas_examen_detalle select * from mig_actas_examen



UPDATE mig_actas_examen a
JOIN (
    SELECT 
        anio_academico,
        fecha,
        _geo_id,
        actividad_codigo,
        (510000 + (@rownum := @rownum + 1) - 1) AS group_number
    FROM 
        (
            SELECT DISTINCT anio_academico, fecha, _geo_id, actividad_codigo
            FROM mig_actas_examen
            WHERE nro_acta = '0'
              AND (_cal_equivalencia = 0)
            ORDER BY anio_academico, fecha, _geo_id, actividad_codigo
        ) t,
        (SELECT @rownum := 0) r
) g ON 
    a.anio_academico = g.anio_academico AND 
    a.fecha = g.fecha AND 
    a._geo_id = g._geo_id AND 
    a.actividad_codigo = g.actividad_codigo
SET 
    a.nro_acta = g.group_number
WHERE 
    a.nro_acta = '0'
    AND (a._cal_equivalencia = 0);




select * From mig_actas_examen 



select
	mig_actas_examen.nro_acta ,
	mig_actas_examen.nro_libro,
	mig_actas_examen.nro_tomo,
	mig_actas_examen.renglones_folio,
	mig_actas_examen.anio_academico,
	mig_actas_examen.turno_examen_nombre,
	mig_actas_examen.mesa_examen_nombre,
	mig_actas_examen.actividad_codigo,
	DATE_FORMAT(fecha, '%d/%m/%Y') AS fecha,
	mig_actas_examen.observaciones,
	mig_actas_examen.escala_nota,
	mig_actas_examen.estado
from
	mig_actas_examen where `_idfacultad`  = 5
	and `_cal_equivalencia`  = 0



