 

-- ******************************************************************************************
-- Fi


INSERT INTO `SIU-SIUM`.mig_actas_examen
(nro_acta, nro_libro, nro_tomo, renglones_folio, anio_academico, turno_examen_nombre, mesa_examen_nombre, actividad_codigo, fecha, observaciones, escala_nota, estado, `_idfacultad`, `_calificacion_id`, `_libro`, `_folio`,`_idplan`,`_idmateria`,`_idlectivo`,`_idllamado` ,`_iddocumento`,`_idtipodoc`,`_reglon`,`_idtipodocumento_siu`,`_propuesta`,`_plan_version`,`_folio_fisico`,`_nota`,`_resultado`,`_tipo_inscripcion`)
select 
	concat('E_' ,lectivo.lec_reducido, '_', 
							(
							select codigo from `SIU-SIUM`.actividades where 
							actividades._idfacultad = calificacion_raiz.idfacultad and
							actividades._idplan = calificacion_raiz.idplan and 
							actividades._idmateria = calificacion_raiz.idmateria limit 1
							) 
	) as nro_acta, 
	(
		select concat('E_',facultad_raiz.Fac_Acron,'_',geo_raiz.Geo_Iniciales ,'_',calificacion_raiz.libro) 
		 ) as nro_libro,
	null as nro_tomo,
	'20' as renglones_folio,
	 (select lectivo.lec_reducido from 
	 	fiadm.lectivo 
	 	where lectivo.idlectivo = calificacion_raiz.Cal_Lec_ID_Ex ) as anio_academico,
	null as turno_examen_nombre,
	(
select mig_mesas.nombre From mig_mesas where 
mig_mesas.`_idfacultad` = calificacion_raiz.IDFacultad 
and mig_mesas.`_geo_id` = calificacion_raiz.Cal_Geo_ID 
and mig_mesas.`_idlectivo` = calificacion_raiz.Cal_Lec_ID_Ex  
and mig_mesas.`_idllamado` = calificacion_raiz.Cal_Lla_ID_Ex  
and mig_mesas.idmateria = calificacion_raiz.IDMateria  limit 1 
	) as mesa_examen_nombre,
	(select codigo from `SIU-SIUM`.actividades where 
	actividades._idfacultad = calificacion_raiz.idfacultad and
	actividades._idplan = calificacion_raiz.idplan and 
	actividades._idmateria = calificacion_raiz.idmateria limit 1
	) as actividad_codigo,
	fecha as fecha,
	null as observaciones,
	-1 as escala_nota,
	'A' as estado,
	facultad.IDFacultad,
	calificacion_raiz.id  as calificacion_id,
	calificacion_raiz.libro,
	calificacion_raiz.folio,
	calificacion_raiz.IDPlan ,
	calificacion_raiz.IDMateria ,
    calificacion_raiz.Cal_Lec_ID_Ex,
    calificacion_raiz.Cal_Lla_ID_Ex  ,
    calificacion_raiz.IDDocumento ,
    calificacion_raiz.IDTipoDoc ,
   0 as renglon,
   COALESCE((select id_siu from `SIU-SIUM`.documento where  documento.id_sium = calificacion_raiz.IDTipoDoc) ,-100) as idtipodocumento_siu,
   COALESCE((
select carrera_siu from `SIU-SIUM`.propuesta where ltrim(rtrim(codigo_plan_0))  =ltrim(rtrim(
 SUBSTRING_INDEX(
        (SELECT codigo FROM `SIU-SIUM`.actividades 
         WHERE actividades._idfacultad = calificacion_raiz.idfacultad 
         AND actividades._idplan = calificacion_raiz.idplan 
         AND actividades._idmateria = calificacion_raiz.idmateria LIMIT 1), 
        '-', 
        1
    )
   )) limit 1 ) ,-100) as propuesta,
   COALESCE(   ( 
    select plan_siu from `SIU-SIUM`.propuesta where ltrim(rtrim(codigo_plan_0))  =ltrim(rtrim(
 SUBSTRING_INDEX(
        (SELECT codigo FROM `SIU-SIUM`.actividades 
         WHERE actividades._idfacultad = calificacion_raiz.idfacultad 
         AND actividades._idplan = calificacion_raiz.idplan 
         AND actividades._idmateria = calificacion_raiz.idmateria LIMIT 1), 
        '-', 
        1
    )
     )) limit 1) ,-100) as plan_version,
     calificacion_raiz.folio as folio_fisico,
     0 as folio,
     calificacion_raiz.calif as nota ,
     '' as resultado,
     3 as tipo_inscripcion
from  
	fiadm.calificacion  as  calificacion_raiz
left join fiadm.lectivo
	on calificacion_raiz.Cal_Lec_ID_Ex = lectivo.IDLectivo
inner join 	fiadm.facultad
	on calificacion_raiz.idfacultad = facultad.idfacultad
inner JOIN 	`SIU-SIUM`.actividades a 
	on calificacion_raiz.IDFacultad = a._idfacultad
	and calificacion_raiz.IDPlan = a._idplan
	and calificacion_raiz.IDMateria = a._idmateria 
left join fiadm.geografica geo_raiz
	on calificacion_raiz.Cal_Geo_ID = geo_raiz.Geo_ID
left join fiadm.facultad facultad_raiz
	on calificacion_raiz.idfacultad = facultad_raiz.idfacultad
where fiadm.lectivo.Lec_Reducido  >= 2014
	and calificacion_raiz.IDFacultad = (select idfacultad from fiadm.facultad)
	order by calificacion_raiz.fecha, calificacion_raiz.id
	 
	  
 

-- ***********************************************************************************************
-- FCE

INSERT ignore INTO `SIU-SIUM`.mig_actas_examen
(nro_acta, nro_libro, nro_tomo, renglones_folio, anio_academico, turno_examen_nombre, mesa_examen_nombre, actividad_codigo, fecha, observaciones, escala_nota, estado, `_idfacultad`, `_calificacion_id`, `_libro`, `_folio`,`_idplan`,`_idmateria`,`_idlectivo`,`_idllamado` ,`_iddocumento`,`_idtipodoc`,`_reglon`,`_idtipodocumento_siu`,`_propuesta`,`_plan_version`,`_folio_fisico`,`_nota`,`_resultado`,`_tipo_inscripcion`)
select 
	concat('E_' ,lectivo.lec_reducido, '_', 
							(
							select codigo from `SIU-SIUM`.actividades where 
							actividades._idfacultad = calificacion_raiz.idfacultad and
							actividades._idplan = calificacion_raiz.idplan and 
							actividades._idmateria = calificacion_raiz.idmateria limit 1
							) 
	) as nro_acta, 
	(
		select concat('E_',facultad_raiz.Fac_Acron,'_',geo_raiz.Geo_Iniciales ,'_',calificacion_raiz.libro) 
		 ) as nro_libro,
	null as nro_tomo,
	'20' as renglones_folio,
	 (select lectivo.lec_reducido from 
	 	fceadm.lectivo 
	 	where lectivo.idlectivo = calificacion_raiz.Cal_Lec_ID_Ex ) as anio_academico,
	null as turno_examen_nombre,
		 COALESCE(
	(
select mig_mesas.nombre From mig_mesas where 
mig_mesas.`_idfacultad` = calificacion_raiz.IDFacultad 
and mig_mesas.`_geo_id` = calificacion_raiz.Cal_Geo_ID 
and mig_mesas.`_idlectivo` = calificacion_raiz.Cal_Lec_ID_Ex  
and mig_mesas.`_idllamado` = calificacion_raiz.Cal_Lla_ID_Ex  
and mig_mesas.idmateria = calificacion_raiz.IDMateria  limit 1 
	),-100)  as mesa_examen_nombre,
	(select codigo from `SIU-SIUM`.actividades where 
	actividades._idfacultad = calificacion_raiz.idfacultad and
	actividades._idplan = calificacion_raiz.idplan and 
	actividades._idmateria = calificacion_raiz.idmateria limit 1
	) as actividad_codigo,
	fecha as fecha,
	null as observaciones,
	-1 as escala_nota,
	'A' as estado,
	facultad.IDFacultad,
	calificacion_raiz.id  as calificacion_id,
	calificacion_raiz.libro,
	calificacion_raiz.folio,
	calificacion_raiz.IDPlan ,
	calificacion_raiz.IDMateria ,
    calificacion_raiz.Cal_Lec_ID_Ex,
    calificacion_raiz.Cal_Lla_ID_Ex  ,
    calificacion_raiz.IDDocumento ,
    calificacion_raiz.IDTipoDoc ,
   0 as renglon,
   COALESCE((select id_siu from `SIU-SIUM`.documento where  documento.id_sium = calificacion_raiz.IDTipoDoc) ,-100) as idtipodocumento_siu,
   COALESCE((
select carrera_siu from `SIU-SIUM`.propuesta where ltrim(rtrim(codigo_plan_0))  =ltrim(rtrim(
 SUBSTRING_INDEX(
        (SELECT codigo FROM `SIU-SIUM`.actividades 
         WHERE actividades._idfacultad = calificacion_raiz.idfacultad 
         AND actividades._idplan = calificacion_raiz.idplan 
         AND actividades._idmateria = calificacion_raiz.idmateria LIMIT 1), 
        '-', 
        1
    )
   )) limit 1 ) ,-100) as propuesta,
   COALESCE(   ( 
    select plan_siu from `SIU-SIUM`.propuesta where ltrim(rtrim(codigo_plan_0))  =ltrim(rtrim(
 SUBSTRING_INDEX(
        (SELECT codigo FROM `SIU-SIUM`.actividades 
         WHERE actividades._idfacultad = calificacion_raiz.idfacultad 
         AND actividades._idplan = calificacion_raiz.idplan 
         AND actividades._idmateria = calificacion_raiz.idmateria LIMIT 1), 
        '-', 
        1
    )
     )) limit 1) ,-100) as plan_version,
     calificacion_raiz.folio as folio_fisico,
     calificacion_raiz.calif as nota ,
     '' as resultado,
     3 as tipo_inscripcion
from  
	fceadm.calificacion  as  calificacion_raiz
left join fceadm.lectivo
	on calificacion_raiz.Cal_Lec_ID_Ex = lectivo.IDLectivo
inner join 	fceadm.facultad
	on calificacion_raiz.idfacultad = facultad.idfacultad
inner JOIN 	`SIU-SIUM`.actividades a 
	on calificacion_raiz.IDFacultad = a._idfacultad
	and calificacion_raiz.IDPlan = a._idplan
	and calificacion_raiz.IDMateria = a._idmateria 
left join fceadm.geografica geo_raiz
	on calificacion_raiz.Cal_Geo_ID = geo_raiz.Geo_ID
left join fceadm.facultad facultad_raiz
	on calificacion_raiz.idfacultad = facultad_raiz.idfacultad
where fceadm.lectivo.Lec_Reducido  >= 2014
	and calificacion_raiz.IDFacultad = (select idfacultad from fceadm.facultad)
	order by calificacion_raiz.fecha, calificacion_raiz.id
	
	


-- ********************************************************************************************
-- FAUD

INSERT INTO `SIU-SIUM`.mig_actas_examen
(nro_acta, nro_libro, nro_tomo, renglones_folio, anio_academico, turno_examen_nombre, mesa_examen_nombre, actividad_codigo, fecha, observaciones, escala_nota, estado, `_idfacultad`, `_calificacion_id`, `_libro`, `_folio`,`_idplan`,`_idmateria`,`_idlectivo`,`_idllamado` ,`_iddocumento`,`_idtipodoc`,`_reglon`,`_idtipodocumento_siu`,`_propuesta`,`_plan_version`,`_folio_fisico`,`_nota`,`_resultado`,`_tipo_inscripcion`)
select 
	concat('E_' ,lectivo.lec_reducido, '_', 
							(
							select codigo from `SIU-SIUM`.actividades where 
							actividades._idfacultad = calificacion_raiz.idfacultad and
							actividades._idplan = calificacion_raiz.idplan and 
							actividades._idmateria = calificacion_raiz.idmateria limit 1
							) 
	) as nro_acta, 
	(
		select concat('E_',facultad_raiz.Fac_Acron,'_',geo_raiz.Geo_Iniciales ,'_',calificacion_raiz.libro) 
		 ) as nro_libro,
	null as nro_tomo,
	'20' as renglones_folio,
	 (select lectivo.lec_reducido from 
	 	fauadm.lectivo 
	 	where lectivo.idlectivo = calificacion_raiz.Cal_Lec_ID_Ex ) as anio_academico,
	null as turno_examen_nombre,
	(
select mig_mesas.nombre From mig_mesas where 
mig_mesas.`_idfacultad` = calificacion_raiz.IDFacultad 
and mig_mesas.`_geo_id` = calificacion_raiz.Cal_Geo_ID 
and mig_mesas.`_idlectivo` = calificacion_raiz.Cal_Lec_ID_Ex  
and mig_mesas.`_idllamado` = calificacion_raiz.Cal_Lla_ID_Ex  
and mig_mesas.idmateria = calificacion_raiz.IDMateria  limit 1 
	) as mesa_examen_nombre,
	(select codigo from `SIU-SIUM`.actividades where 
	actividades._idfacultad = calificacion_raiz.idfacultad and
	actividades._idplan = calificacion_raiz.idplan and 
	actividades._idmateria = calificacion_raiz.idmateria limit 1
	) as actividad_codigo,
	fecha as fecha,
	null as observaciones,
	-1 as escala_nota,
	'A' as estado,
	facultad.IDFacultad,
	calificacion_raiz.id  as calificacion_id,
	calificacion_raiz.libro,
	calificacion_raiz.folio,
	calificacion_raiz.IDPlan ,
	calificacion_raiz.IDMateria ,
    calificacion_raiz.Cal_Lec_ID_Ex,
    calificacion_raiz.Cal_Lla_ID_Ex  ,
    calificacion_raiz.IDDocumento ,
    calificacion_raiz.IDTipoDoc ,
   0 as renglon,
   COALESCE((select id_siu from `SIU-SIUM`.documento where  documento.id_sium = calificacion_raiz.IDTipoDoc) ,-100) as idtipodocumento_siu,
   COALESCE((
select carrera_siu from `SIU-SIUM`.propuesta where ltrim(rtrim(codigo_plan_0))  =ltrim(rtrim(
 SUBSTRING_INDEX(
        (SELECT codigo FROM `SIU-SIUM`.actividades 
         WHERE actividades._idfacultad = calificacion_raiz.idfacultad 
         AND actividades._idplan = calificacion_raiz.idplan 
         AND actividades._idmateria = calificacion_raiz.idmateria LIMIT 1), 
        '-', 
        1
    )
   )) limit 1 ) ,-100) as propuesta,
   COALESCE(   ( 
    select plan_siu from `SIU-SIUM`.propuesta where ltrim(rtrim(codigo_plan_0))  =ltrim(rtrim(
 SUBSTRING_INDEX(
        (SELECT codigo FROM `SIU-SIUM`.actividades 
         WHERE actividades._idfacultad = calificacion_raiz.idfacultad 
         AND actividades._idplan = calificacion_raiz.idplan 
         AND actividades._idmateria = calificacion_raiz.idmateria LIMIT 1), 
        '-', 
        1
    )
     )) limit 1) ,-100) as plan_version,
     calificacion_raiz.folio as folio_fisico,
     0 as folio,
     calificacion_raiz.calif as nota ,
     '' as resultado,
     3 as tipo_inscripcion
from  
	fauadm.calificacion  as  calificacion_raiz
left join fauadm.lectivo
	on calificacion_raiz.Cal_Lec_ID_Ex = lectivo.IDLectivo
inner join 	fauadm.facultad
	on calificacion_raiz.idfacultad = facultad.idfacultad
inner JOIN 	`SIU-SIUM`.actividades a 
	on calificacion_raiz.IDFacultad = a._idfacultad
	and calificacion_raiz.IDPlan = a._idplan
	and calificacion_raiz.IDMateria = a._idmateria 
left join fauadm.geografica geo_raiz
	on calificacion_raiz.Cal_Geo_ID = geo_raiz.Geo_ID
left join fauadm.facultad facultad_raiz
	on calificacion_raiz.idfacultad = facultad_raiz.idfacultad
where fauadm.lectivo.Lec_Reducido  >= 2014
	and calificacion_raiz.IDFacultad = (select idfacultad from fauadm.facultad)
	order by calificacion_raiz.fecha, calificacion_raiz.id
	

 -- ***********************************************************************************
 -- FCJS

INSERT ignore INTO `SIU-SIUM`.mig_actas_examen
(nro_acta, nro_libro, nro_tomo, renglones_folio, anio_academico, turno_examen_nombre, mesa_examen_nombre, actividad_codigo, fecha, observaciones, escala_nota, estado, `_idfacultad`, `_calificacion_id`, `_libro`, `_folio`,`_idplan`,`_idmateria`,`_idlectivo`,`_idllamado` ,`_iddocumento`,`_idtipodoc`,`_reglon`,`_idtipodocumento_siu`,`_propuesta`,`_plan_version`,`_folio_fisico`,`_nota`,`_resultado`,`_tipo_inscripcion`,`_geo_id`)
select 
    concat('E_' ,lectivo.lec_reducido, '_', 
                            (
                            select codigo from `SIU-SIUM`.actividades where 
                            actividades._idfacultad = calificacion_raiz.idfacultad and
                            actividades._idplan = calificacion_raiz.idplan and 
                            actividades._idmateria = calificacion_raiz.idmateria limit 1
                            ) 
    ) as nro_acta, 
    (
        select concat('E_',facultad_raiz.Fac_Acron,'_',geo_raiz.Geo_Iniciales ,'_',calificacion_raiz.libro) 
         ) as nro_libro,
    null as nro_tomo,
    '20' as renglones_folio,
     (select lectivo.lec_reducido from 
        fcjsadm.lectivo 
        where lectivo.idlectivo = calificacion_raiz.Cal_Lec_ID_Ex ) as anio_academico,
    null as turno_examen_nombre,
         COALESCE(
    (
select mig_mesas.nombre From mig_mesas where 
mig_mesas.`_idfacultad` = calificacion_raiz.IDFacultad 
and mig_mesas.`_geo_id` = calificacion_raiz.Cal_Geo_ID 
and mig_mesas.`_idlectivo` = calificacion_raiz.Cal_Lec_ID_Ex  
and mig_mesas.`_idllamado` = calificacion_raiz.Cal_Lla_ID_Ex  
and mig_mesas.idmateria = calificacion_raiz.IDMateria  limit 1 
    ),-100)  as mesa_examen_nombre,
    (select codigo from `SIU-SIUM`.actividades where 
    actividades._idfacultad = calificacion_raiz.idfacultad and
    actividades._idplan = calificacion_raiz.idplan and 
    actividades._idmateria = calificacion_raiz.idmateria limit 1
    ) as actividad_codigo,
    fecha as fecha,
    null as observaciones,
    -1 as escala_nota,
    'A' as estado,
    facultad.IDFacultad,
    calificacion_raiz.id  as calificacion_id,
    calificacion_raiz.libro,
    calificacion_raiz.folio,
    calificacion_raiz.IDPlan ,
    calificacion_raiz.IDMateria ,
    calificacion_raiz.Cal_Lec_ID_Ex,
    calificacion_raiz.Cal_Lla_ID_Ex  ,
    calificacion_raiz.IDDocumento ,
    calificacion_raiz.IDTipoDoc ,
   0 as renglon,
   COALESCE((select id_siu from `SIU-SIUM`.documento where  documento.id_sium = calificacion_raiz.IDTipoDoc) ,-100) as idtipodocumento_siu,
   COALESCE((
select carrera_siu from `SIU-SIUM`.propuesta where ltrim(rtrim(codigo_plan_0))  =ltrim(rtrim(
 SUBSTRING_INDEX(
        (SELECT codigo FROM `SIU-SIUM`.actividades 
         WHERE actividades._idfacultad = calificacion_raiz.idfacultad 
         AND actividades._idplan = calificacion_raiz.idplan 
         AND actividades._idmateria = calificacion_raiz.idmateria LIMIT 1), 
        '-', 
        1
    )
   )) limit 1 ) ,-100) as propuesta,
   COALESCE(   ( 
    select plan_siu from `SIU-SIUM`.propuesta where ltrim(rtrim(codigo_plan_0))  =ltrim(rtrim(
 SUBSTRING_INDEX(
        (SELECT codigo FROM `SIU-SIUM`.actividades 
         WHERE actividades._idfacultad = calificacion_raiz.idfacultad 
         AND actividades._idplan = calificacion_raiz.idplan 
         AND actividades._idmateria = calificacion_raiz.idmateria LIMIT 1), 
        '-', 
        1
    )
     )) limit 1) ,-100) as plan_version,
     calificacion_raiz.folio as folio_fisico,
     calificacion_raiz.calif as nota ,
     '' as resultado,
     3 as tipo_inscripcion,
     calificacion_raiz.Cal_Geo_ID
from  
    fcjsadm.calificacion  as  calificacion_raiz
left join fcjsadm.lectivo
    on calificacion_raiz.Cal_Lec_ID_Ex = lectivo.IDLectivo
inner join  fcjsadm.facultad
    on calificacion_raiz.idfacultad = facultad.idfacultad
inner JOIN  `SIU-SIUM`.actividades a 
    on calificacion_raiz.IDFacultad = a._idfacultad
    and calificacion_raiz.IDPlan = a._idplan
    and calificacion_raiz.IDMateria = a._idmateria 
left join fcjsadm.geografica geo_raiz
    on calificacion_raiz.Cal_Geo_ID = geo_raiz.Geo_ID
left join fcjsadm.facultad facultad_raiz
    on calificacion_raiz.idfacultad = facultad_raiz.idfacultad
where fcjsadm.lectivo.Lec_Reducido  >= 2014
    and calificacion_raiz.IDFacultad = (select idfacultad from fcjsadm.facultad)
    order by calificacion_raiz.fecha, calificacion_raiz.id
	

-- *********************************************************************************
-- FCM

INSERT INTO `SIU-SIUM`.mig_actas_examen
(nro_acta, nro_libro, nro_tomo, renglones_folio, anio_academico, turno_examen_nombre, mesa_examen_nombre, actividad_codigo, fecha, observaciones, escala_nota, estado, `_idfacultad`, `_calificacion_id`, `_libro`, `_folio`,`_idplan`,`_idmateria`,`_idlectivo`,`_idllamado` ,`_iddocumento`,`_idtipodoc`,`_reglon`,`_idtipodocumento_siu`,`_propuesta`,`_plan_version`,`_folio_fisico`,`_nota`,`_resultado`,`_tipo_inscripcion`)
select 
	concat('E_' ,lectivo.lec_reducido, '_', 
							(
							select codigo from `SIU-SIUM`.actividades where 
							actividades._idfacultad = calificacion_raiz.idfacultad and
							actividades._idplan = calificacion_raiz.idplan and 
							actividades._idmateria = calificacion_raiz.idmateria limit 1
							) 
	) as nro_acta, 
	(
		select concat('E_',facultad_raiz.Fac_Acron,'_',geo_raiz.Geo_Iniciales ,'_',calificacion_raiz.libro) 
		 ) as nro_libro,
	null as nro_tomo,
	'20' as renglones_folio,
	 (select lectivo.lec_reducido from 
	 	fcmadm.lectivo 
	 	where lectivo.idlectivo = calificacion_raiz.Cal_Lec_ID_Ex ) as anio_academico,
	null as turno_examen_nombre,
	(
select mig_mesas.nombre From mig_mesas where 
mig_mesas.`_idfacultad` = calificacion_raiz.IDFacultad 
and mig_mesas.`_geo_id` = calificacion_raiz.Cal_Geo_ID 
and mig_mesas.`_idlectivo` = calificacion_raiz.Cal_Lec_ID_Ex  
and mig_mesas.`_idllamado` = calificacion_raiz.Cal_Lla_ID_Ex  
and mig_mesas.idmateria = calificacion_raiz.IDMateria  limit 1 
	) as mesa_examen_nombre,
	(select codigo from `SIU-SIUM`.actividades where 
	actividades._idfacultad = calificacion_raiz.idfacultad and
	actividades._idplan = calificacion_raiz.idplan and 
	actividades._idmateria = calificacion_raiz.idmateria limit 1
	) as actividad_codigo,
	fecha as fecha,
	null as observaciones,
	-1 as escala_nota,
	'A' as estado,
	facultad.IDFacultad,
	calificacion_raiz.id  as calificacion_id,
	calificacion_raiz.libro,
	calificacion_raiz.folio,
	calificacion_raiz.IDPlan ,
	calificacion_raiz.IDMateria ,
    calificacion_raiz.Cal_Lec_ID_Ex,
    calificacion_raiz.Cal_Lla_ID_Ex  ,
    calificacion_raiz.IDDocumento ,
    calificacion_raiz.IDTipoDoc ,
   0 as renglon,
   COALESCE((select id_siu from `SIU-SIUM`.documento where  documento.id_sium = calificacion_raiz.IDTipoDoc) ,-100) as idtipodocumento_siu,
   COALESCE((
select carrera_siu from `SIU-SIUM`.propuesta where ltrim(rtrim(codigo_plan_0))  =ltrim(rtrim(
 SUBSTRING_INDEX(
        (SELECT codigo FROM `SIU-SIUM`.actividades 
         WHERE actividades._idfacultad = calificacion_raiz.idfacultad 
         AND actividades._idplan = calificacion_raiz.idplan 
         AND actividades._idmateria = calificacion_raiz.idmateria LIMIT 1), 
        '-', 
        1
    )
   )) limit 1 ) ,-100) as propuesta,
   COALESCE(   ( 
    select plan_siu from `SIU-SIUM`.propuesta where ltrim(rtrim(codigo_plan_0))  =ltrim(rtrim(
 SUBSTRING_INDEX(
        (SELECT codigo FROM `SIU-SIUM`.actividades 
         WHERE actividades._idfacultad = calificacion_raiz.idfacultad 
         AND actividades._idplan = calificacion_raiz.idplan 
         AND actividades._idmateria = calificacion_raiz.idmateria LIMIT 1), 
        '-', 
        1
    )
     )) limit 1) ,-100) as plan_version,
     calificacion_raiz.folio as folio_fisico,
     0 as folio,
     calificacion_raiz.calif as nota ,
     '' as resultado,
     3 as tipo_inscripcion
from  
	fcmadm.calificacion  as  calificacion_raiz
left join fcmadm.lectivo
	on calificacion_raiz.Cal_Lec_ID_Ex = lectivo.IDLectivo
inner join 	fcmadm.facultad
	on calificacion_raiz.idfacultad = facultad.idfacultad
inner JOIN 	`SIU-SIUM`.actividades a 
	on calificacion_raiz.IDFacultad = a._idfacultad
	and calificacion_raiz.IDPlan = a._idplan
	and calificacion_raiz.IDMateria = a._idmateria 
left join fcmadm.geografica geo_raiz
	on calificacion_raiz.Cal_Geo_ID = geo_raiz.Geo_ID
left join fcmadm.facultad facultad_raiz
	on calificacion_raiz.idfacultad = facultad_raiz.idfacultad
where fcmadm.lectivo.Lec_Reducido  >= 2014
	and calificacion_raiz.IDFacultad = (select idfacultad from fcmadm.facultad)
	order by calificacion_raiz.fecha, calificacion_raiz.id
	


 -- *************************************************************************
 -- FCS

INSERT INTO `SIU-SIUM`.mig_actas_examen
(nro_acta, nro_libro, nro_tomo, renglones_folio, anio_academico, turno_examen_nombre, mesa_examen_nombre, actividad_codigo, fecha, observaciones, escala_nota, estado, `_idfacultad`, `_calificacion_id`, `_libro`, `_folio`,`_idplan`,`_idmateria`,`_idlectivo`,`_idllamado` ,`_iddocumento`,`_idtipodoc`,`_reglon`,`_idtipodocumento_siu`,`_propuesta`,`_plan_version`,`_folio_fisico`,`_nota`,`_resultado`,`_tipo_inscripcion`)
select 
	concat('E_' ,lectivo.lec_reducido, '_', 
							(
							select codigo from `SIU-SIUM`.actividades where 
							actividades._idfacultad = calificacion_raiz.idfacultad and
							actividades._idplan = calificacion_raiz.idplan and 
							actividades._idmateria = calificacion_raiz.idmateria limit 1
							) 
	) as nro_acta, 
	(
		select concat('E_',facultad_raiz.Fac_Acron,'_',geo_raiz.Geo_Iniciales ,'_',calificacion_raiz.libro) 
		 ) as nro_libro,
	null as nro_tomo,
	'20' as renglones_folio,
	 (select lectivo.lec_reducido from 
	 	fcsadm.lectivo 
	 	where lectivo.idlectivo = calificacion_raiz.Cal_Lec_ID_Ex ) as anio_academico,
	null as turno_examen_nombre,
	(
select mig_mesas.nombre From mig_mesas where 
mig_mesas.`_idfacultad` = calificacion_raiz.IDFacultad 
and mig_mesas.`_geo_id` = calificacion_raiz.Cal_Geo_ID 
and mig_mesas.`_idlectivo` = calificacion_raiz.Cal_Lec_ID_Ex  
and mig_mesas.`_idllamado` = calificacion_raiz.Cal_Lla_ID_Ex  
and mig_mesas.idmateria = calificacion_raiz.IDMateria  limit 1 
	) as mesa_examen_nombre,
	(select codigo from `SIU-SIUM`.actividades where 
	actividades._idfacultad = calificacion_raiz.idfacultad and
	actividades._idplan = calificacion_raiz.idplan and 
	actividades._idmateria = calificacion_raiz.idmateria limit 1
	) as actividad_codigo,
	fecha as fecha,
	null as observaciones,
	-1 as escala_nota,
	'A' as estado,
	facultad.IDFacultad,
	calificacion_raiz.id  as calificacion_id,
	calificacion_raiz.libro,
	calificacion_raiz.folio,
	calificacion_raiz.IDPlan ,
	calificacion_raiz.IDMateria ,
    calificacion_raiz.Cal_Lec_ID_Ex,
    calificacion_raiz.Cal_Lla_ID_Ex  ,
    calificacion_raiz.IDDocumento ,
    calificacion_raiz.IDTipoDoc ,
   0 as renglon,
   COALESCE((select id_siu from `SIU-SIUM`.documento where  documento.id_sium = calificacion_raiz.IDTipoDoc) ,-100) as idtipodocumento_siu,
   COALESCE((
select carrera_siu from `SIU-SIUM`.propuesta where ltrim(rtrim(codigo_plan_0))  =ltrim(rtrim(
 SUBSTRING_INDEX(
        (SELECT codigo FROM `SIU-SIUM`.actividades 
         WHERE actividades._idfacultad = calificacion_raiz.idfacultad 
         AND actividades._idplan = calificacion_raiz.idplan 
         AND actividades._idmateria = calificacion_raiz.idmateria LIMIT 1), 
        '-', 
        1
    )
   )) limit 1 ) ,-100) as propuesta,
   COALESCE(   ( 
    select plan_siu from `SIU-SIUM`.propuesta where ltrim(rtrim(codigo_plan_0))  =ltrim(rtrim(
 SUBSTRING_INDEX(
        (SELECT codigo FROM `SIU-SIUM`.actividades 
         WHERE actividades._idfacultad = calificacion_raiz.idfacultad 
         AND actividades._idplan = calificacion_raiz.idplan 
         AND actividades._idmateria = calificacion_raiz.idmateria LIMIT 1), 
        '-', 
        1
    )
     )) limit 1) ,-100) as plan_version,
     calificacion_raiz.folio as folio_fisico,
     0 as folio,
     calificacion_raiz.calif as nota ,
     '' as resultado,
     3 as tipo_inscripcion
from  
	fcsadm.calificacion  as  calificacion_raiz
left join fcsadm.lectivo
	on calificacion_raiz.Cal_Lec_ID_Ex = lectivo.IDLectivo
inner join 	fcsadm.facultad
	on calificacion_raiz.idfacultad = facultad.idfacultad
inner JOIN 	`SIU-SIUM`.actividades a 
	on calificacion_raiz.IDFacultad = a._idfacultad
	and calificacion_raiz.IDPlan = a._idplan
	and calificacion_raiz.IDMateria = a._idmateria 
left join fcsadm.geografica geo_raiz
	on calificacion_raiz.Cal_Geo_ID = geo_raiz.Geo_ID
left join fcsadm.facultad facultad_raiz
	on calificacion_raiz.idfacultad = facultad_raiz.idfacultad
where fcsadm.lectivo.Lec_Reducido  >= 2014
	and calificacion_raiz.IDFacultad = (select idfacultad from fcsadm.facultad)
	order by calificacion_raiz.fecha, calificacion_raiz.id
	

 -- Modificamos las escalas de notas
 -- FI
UPDATE `SIU-SIUM`.mig_actas_examen set escala_nota = 138   where mig_actas_examen.`_idfacultad`  = 1 and fecha <='2012-09-14';
 
UPDATE `SIU-SIUM`.mig_actas_examen set escala_nota = 108   where mig_actas_examen.`_idfacultad`  = 1 and fecha >='2012-09-15';

-- FCE
UPDATE `SIU-SIUM`.mig_actas_examen set escala_nota = 115 where mig_actas_examen.`_idfacultad`  = 5 and fecha <='2014-10-29';
 
UPDATE `SIU-SIUM`.mig_actas_examen set escala_nota = 116  where mig_actas_examen.`_idfacultad`  = 5 and fecha >='2014-10-30';

-- FAUD
UPDATE `SIU-SIUM`.mig_actas_examen set escala_nota = 117  where mig_actas_examen.`_idfacultad`  = 2;

-- FCM
UPDATE `SIU-SIUM`.mig_actas_examen set escala_nota = 120 where mig_actas_examen.`_idfacultad`  = 14 and fecha <='2012-03-31';
 
UPDATE `SIU-SIUM`.mig_actas_examen set escala_nota = 121  where mig_actas_examen.`_idfacultad`  = 14 and fecha >='2012-04-01';

-- FCS
UPDATE `SIU-SIUM`.mig_actas_examen set escala_nota = 122 where mig_actas_examen.`_idfacultad`  = 4 and fecha <='2012-03-31';
 
UPDATE `SIU-SIUM`.mig_actas_examen set escala_nota = 123  where mig_actas_examen.`_idfacultad`  = 4 and fecha >='2012-04-01';

-- FCJS
UPDATE `SIU-SIUM`.mig_actas_examen set escala_nota = 119 where mig_actas_examen.`_idfacultad`  = 3 and fecha <='2014-10-31';
 
UPDATE `SIU-SIUM`.mig_actas_examen set escala_nota = 118  where mig_actas_examen.`_idfacultad`  = 3 and fecha >='2014-11-01';

 
 update `SIU-SIUM`.mig_actas_examen set _nro_acta = nro_acta

update `SIU-SIUM`.mig_actas_examen set _nro_acta = nro_acta where `_idfacultad`  = 3



UPDATE mig_actas_examen
SET nro_acta = CONCAT(SUBSTRING_INDEX(nro_libro, '_', 3), '_', anio_academico)

UPDATE mig_actas_examen
SET nro_acta = CONCAT(SUBSTRING_INDEX(nro_libro, '_', 3), '_', anio_academico)
where `_idfacultad`  = 3


SET @contador = 0;
SET @nro_acta_ant = '';
SET @_idlectivo_ant = 0;
SET @_idllamado_ant = 0;

SELECT nro_acta, _idlectivo, _idllamado,actividad_codigo,
       @contador := IF(nro_acta != @nro_acta_ant OR _idlectivo != @_idlectivo_ant OR _idllamado != @_idllamado_ant, @contador + 1, @contador) AS contador,
       @nro_acta_ant := nro_acta,
       @_idlectivo_ant := _idlectivo,
       @_idllamado_ant := _idllamado
FROM mig_actas_examen
ORDER BY nro_acta, _idlectivo, _idllamado;


SET @contador = 0;
SET @nro_acta_ant = '';
SET @_idlectivo_ant = 0;
SET @_idllamado_ant = 0;

UPDATE mig_actas_examen
JOIN (
    SELECT 
        id,  
        CONCAT(nro_acta, '_', 
               @contador := IF(nro_acta != @nro_acta_ant OR _idlectivo != @_idlectivo_ant OR _idllamado != @_idllamado_ant, @contador + 1, @contador)) AS nro_acta_con_contador,
        @nro_acta_ant := nro_acta,
        @_idlectivo_ant := _idlectivo,
        @_idllamado_ant := _idllamado
    FROM mig_actas_examen
    ORDER BY nro_acta, _idlectivo, _idllamado
) AS subquery
ON mig_actas_examen.id = subquery.id   
SET mig_actas_examen.nro_acta = subquery.nro_acta_con_contador;



-- copiar los datos de actas de examen a examen detalle

delete from mig_actas_examen_detalle

insert into mig_actas_examen_detalle select * from mig_actas_examen


-- FCJS
delete From mig_actas_examen where `_idfacultad`  = 3

delete from mig_actas_examen_detalle  where _idfacultad = 3

insert into mig_actas_examen_detalle select * from mig_actas_examen a  where _idfacultad = 3




-- 

select
	mig_actas_examen.nro_acta,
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
	mig_actas_examen.estado,
	mig_actas_examen.`_idfacultad`,
	mig_actas_examen.`_calificacion_id`,
	mig_actas_examen.`_libro`,
	mig_actas_examen.`_folio`,
	mig_actas_examen.id,
	mig_actas_examen.`_idplan`,
	mig_actas_examen.`_idmateria`,
	mig_actas_examen.`_idlectivo`,
	mig_actas_examen.`_idllamado`,
	mig_actas_examen.`_iddocumento`,
	mig_actas_examen.`_idtipodoc`,
	mig_actas_examen.`_nro_acta`,
	mig_actas_examen.`_reglon`,
	mig_actas_examen.`_idtipodocumento_siu`,
	mig_actas_examen.`_propuesta`,
	mig_actas_examen.`_plan_version`,
	mig_actas_examen.`_folio_fisico`,
	mig_actas_examen.`_nota`,
	mig_actas_examen.`_resultado`,
	mig_actas_examen.`_tipo_inscripcion`
from
	mig_actas_examen 


