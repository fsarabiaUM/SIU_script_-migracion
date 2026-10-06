-- `SIU-SIUM`.mig_acta_cursada_promocion definition

-- CREATE TABLE `SIU-SIUM`.`mig_acta_cursada_promocion` (
--   `origen` varchar(255) NOT NULL,
--   `nro_acta` varchar(255) DEFAULT NULL,
--   `fecha` date NOT NULL,
--   `renglones_folio` int(11) NOT NULL,
--   `nro_libro` varchar(100) NOT NULL,
--   `nro_tomo` int(11) DEFAULT NULL,
--   `comision_nombre` varchar(255) NOT NULL,
--   `anio_academico` int(11) NOT NULL,
--   `periodo_lectivo_nombre` varchar(255) NOT NULL,
--   `actividad_codigo` varchar(255) NOT NULL,
--   `tipo_documento` int(11) NOT NULL,
--   `nro_documento` varchar(255) NOT NULL,
--   `propuesta` int(11) NOT NULL,
--   `plan_version` int(11) DEFAULT NULL,
--   `folio_fisico` int(11) DEFAULT NULL,
--   `folio` int(11) DEFAULT NULL,
--   `renglon` int(11) DEFAULT NULL,
--   `pct_asistencia` int(11) NOT NULL,
--   `cond_regularidad` int(11) DEFAULT NULL,
--   `fecha_vigencia` date DEFAULT NULL,
--   `escala_nota` int(11) NOT NULL,
--   `nota` varchar(255) DEFAULT NULL,
--   `resultado` varchar(255) NOT NULL,
--   `observaciones` varchar(500) DEFAULT NULL,
--   `_IDDocumento` decimal(11,0) NOT NULL DEFAULT '0',
--   `_IDTipoDoc` smallint(2) NOT NULL DEFAULT '0',
--   `_IDLectivo` smallint(2) NOT NULL DEFAULT '0',
--   `_IDFacultad` smallint(2) NOT NULL DEFAULT '0',
--   `_IDPlan` smallint(2) NOT NULL DEFAULT '0',
--   `_IDMateria` varchar(10) NOT NULL DEFAULT '',
--   `_nro_libro` varchar(100) DEFAULT NULL,
--   `_id` int(11) NOT NULL AUTO_INCREMENT,
--     `_plan_inscripcion` int(11) DEFAULT NULL,
--   `_carrera_inscripcion` varchar(45) DEFAULT NULL,
--   PRIMARY KEY (`_id`)
-- ) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=latin1;



-- UPDATE mig_comisiones  
-- SET `_codigo_plan` = SUBSTRING_INDEX(actividad_codigo, '-', 1);


-- delete from mig_acta_cursada_promocion



-- -- FI
-- insert into `SIU-SIUM`.mig_acta_cursada_promocion( `origen`,`nro_acta` ,`fecha`  ,`renglones_folio` ,`nro_libro`  ,`nro_tomo`  ,`comision_nombre`  ,`anio_academico`  ,`periodo_lectivo_nombre` ,`actividad_codigo` ,`tipo_documento`  ,`nro_documento` ,`propuesta`   ,`plan_version`  ,`folio_fisico`  ,`folio`  ,`renglon`  ,`pct_asistencia`  ,`cond_regularidad`  ,`fecha_vigencia`  ,`escala_nota`  ,`nota`  ,`resultado`  ,`observaciones` ,`_IDDocumento`  ,`_IDTipoDoc`  ,`_IDLectivo` ,`_IDFacultad`  ,`_IDPlan` ,`_IDMateria`,`_nro_libro`,`_idcarrera_actividad`)
-- select 
-- 'R' as origen
-- ,concat(year(r.fecha ),'_',a.codigo ) as nro_acta
-- ,r.fecha 
-- ,20 as reglones_folio
-- ,concat(facultad_raiz.Fac_Acron,'_',lectivo.lec_reducido) as nro_libro
-- ,1 as nro_tomo
-- , COALESCE((SELECT nombre FROM `SIU-SIUM`.mig_comisiones  
-- 	WHERE mig_comisiones.`_idfacultad`  = a.`_idfacultad` 
-- 	and   `SIU-SIUM`.mig_comisiones.`_codigo_plan`  =  a.codigo_plan
-- 	and mig_comisiones.anio_academico =  lectivo.lec_reducido
-- 	and mig_comisiones.`_idmateria`  = r.IDMateria   
-- 	LIMIT 1),-100)  AS comision_nombre
-- ,year(r.fecha)
-- ,COALESCE((SELECT periodo_lectivo_nombre FROM `SIU-SIUM`.mig_comisiones  
-- 	WHERE mig_comisiones.`_idfacultad`  = a.`_idfacultad` 
-- 	and   `SIU-SIUM`.mig_comisiones.`_codigo_plan`  =  a.codigo_plan
-- 	and mig_comisiones.anio_academico =  lectivo.lec_reducido
-- 	and mig_comisiones.`_idmateria`  = r.IDMateria   
-- 	LIMIT 1  ),-100) AS    periodo_lectivo_nombre
-- ,a.codigo as actividad_codigo
-- , COALESCE((select id_siu from `SIU-SIUM`.documento where  documento.id_sium = r.IDTipoDoc) ,-100) as tipo_documento
-- ,r.IDDocumento  as nro_documento
-- ,COALESCE(
-- (select carrera_siu 
-- 	from `SIU-SIUM`.propuesta 
-- 	where ltrim(rtrim(codigo_plan_0))  =ltrim(rtrim(  SUBSTRING_INDEX(
-- 						(SELECT codigo 
-- 							FROM `SIU-SIUM`.actividades 
-- 							WHERE actividades._idfacultad = r.idfacultad 
--          					AND actividades._idplan = r.idplan 
-- 					        AND actividades._idmateria = r.idmateria LIMIT 1), 
--    					 '-', 
--    					 1
--    					 )
--     			)) 
--     limit 1 ) ,-100) as propuesta
--    , COALESCE(
--     ( 
--     select plan_siu from `SIU-SIUM`.propuesta where codigo_plan_0  = 
--         (SELECT actividades.codigo_plan  FROM `SIU-SIUM`.actividades 
--          WHERE actividades._idfacultad = r.idfacultad 
--          AND actividades._idplan = r.idplan 
--          AND actividades._idmateria = r.idmateria LIMIT 1) 
--           limit 1) ,-100) as plan_version
--     ,null as folio_fisico
--     ,-1 as folio
--     ,-1 as renglon
--     ,100 as pct_asistencia
--     ,'4' cond_regularidad
--     ,r.Reg_Vencimiento 
--     ,114 as escala_nota
--     ,'AP' as nota
--     ,'A' as resultado
--     ,'' as observaciones ,
--     r.IDDocumento,
--   r.IDTipoDoc,
--   r.IDLectivo,
--   r.IDFacultad,
--   r.IDPlan,
--   r.IDMateria,
-- (select concat('R_',facultad_raiz.Fac_Acron,'_',lectivo.lec_reducido) ) as nro_libro,
-- a.`_idcarrera`
-- from fiadm.regularidad  r
-- inner join `SIU-SIUM`.actividades  a on
-- r.IDFacultad  = a.`_idfacultad` 
-- and r.IDPlan  = a.`_idplan` 
-- and r.IDMateria  = a.`_idmateria` 
-- left join fiadm.facultad facultad_raiz
-- on r.idfacultad = facultad_raiz.idfacultad
-- left join fiadm.lectivo
-- on r.IDLectivo = lectivo.IDLectivo
-- where r.IDFacultad  = (select `_idfacultad` from fiadm.facultad)
-- and not r.fecha is null
-- and lectivo.lec_reducido >= 2014



-- -- FAUD
--  insert into `SIU-SIUM`.mig_acta_cursada_promocion( `origen`,`nro_acta` ,`fecha`  ,`renglones_folio` ,`nro_libro`  ,`nro_tomo`  ,`comision_nombre`  ,`anio_academico`  ,`periodo_lectivo_nombre` ,`actividad_codigo` ,`tipo_documento`  ,`nro_documento` ,`propuesta`   ,`plan_version`  ,`folio_fisico`  ,`folio`  ,`renglon`  ,`pct_asistencia`  ,`cond_regularidad`  ,`fecha_vigencia`  ,`escala_nota`  ,`nota`  ,`resultado`  ,`observaciones` ,`_IDDocumento`  ,`_IDTipoDoc`  ,`_IDLectivo` ,`_IDFacultad`  ,`_IDPlan` ,`_IDMateria`,`_nro_libro`,`_idcarrera_actividad`)
-- select 
-- 'R' as origen
-- ,concat(year(r.fecha ),'_',a.codigo ) as nro_acta
-- ,r.fecha 
-- ,20 as reglones_folio
-- ,concat(facultad_raiz.Fac_Acron,'_',lectivo.lec_reducido) as nro_libro
-- ,1 as nro_tomo
-- , COALESCE((SELECT nombre FROM `SIU-SIUM`.mig_comisiones  
-- 	WHERE mig_comisiones.`_idfacultad`  = a.`_idfacultad` 
-- 	and   `SIU-SIUM`.mig_comisiones.`_codigo_plan`  =  a.codigo_plan
-- 	and mig_comisiones.anio_academico =  lectivo.lec_reducido
-- 	and mig_comisiones.`_idmateria`  = r.IDMateria   
-- 	LIMIT 1),-100)  AS comision_nombre
-- ,year(r.fecha)
-- ,COALESCE((SELECT periodo_lectivo_nombre FROM `SIU-SIUM`.mig_comisiones  
-- 	WHERE mig_comisiones.`_idfacultad`  = a.`_idfacultad` 
-- 	and   `SIU-SIUM`.mig_comisiones.`_codigo_plan`  =  a.codigo_plan
-- 	and mig_comisiones.anio_academico =  lectivo.lec_reducido
-- 	and mig_comisiones.`_idmateria`  = r.IDMateria   
-- 	LIMIT 1  ),-100) AS    periodo_lectivo_nombre
-- ,a.codigo as actividad_codigo
-- , COALESCE((select id_siu from `SIU-SIUM`.documento where  documento.id_sium = r.IDTipoDoc) ,-100) as tipo_documento
-- ,r.IDDocumento  as nro_documento
-- ,COALESCE(
-- (select carrera_siu 
-- 	from `SIU-SIUM`.propuesta 
-- 	where ltrim(rtrim(codigo_plan_0))  =ltrim(rtrim(  SUBSTRING_INDEX(
-- 						(SELECT codigo 
-- 							FROM `SIU-SIUM`.actividades 
-- 							WHERE actividades._idfacultad = r.idfacultad 
--          					AND actividades._idplan = r.idplan 
-- 					        AND actividades._idmateria = r.idmateria LIMIT 1), 
--    					 '-', 
--    					 1
--    					 )
--     			)) 
--     limit 1 ) ,-100) as propuesta
--    , COALESCE(
--     ( 
--     select plan_siu from `SIU-SIUM`.propuesta where codigo_plan_0  = 
--         (SELECT actividades.codigo_plan  FROM `SIU-SIUM`.actividades 
--          WHERE actividades._idfacultad = r.idfacultad 
--          AND actividades._idplan = r.idplan 
--          AND actividades._idmateria = r.idmateria LIMIT 1) 
--           limit 1) ,-100) as plan_version
--     ,null as folio_fisico
--     ,-1 as folio
--     ,-1 as renglon
--     ,100 as pct_asistencia
--     ,'4' cond_regularidad
--     ,r.Reg_Vencimiento 
--     ,114 as escala_nota
--     ,'AP' as nota
--     ,'A' as resultado
--     ,'' as observaciones ,
--     r.IDDocumento,
--   r.IDTipoDoc,
--   r.IDLectivo,
--   r.IDFacultad,
--   r.IDPlan,
--   r.IDMateria,
-- (select concat('R_',facultad_raiz.Fac_Acron,'_',lectivo.lec_reducido) ) as nro_libro,
-- a.`_idcarrera`
-- from fauadm.regularidad  r
-- inner join `SIU-SIUM`.actividades  a on
-- r.IDFacultad  = a.`_idfacultad` 
-- and r.IDPlan  = a.`_idplan` 
-- and r.IDMateria  = a.`_idmateria` 
-- left join fauadm.facultad facultad_raiz
-- on r.idfacultad = facultad_raiz.idfacultad
-- left join fauadm.lectivo
-- on r.IDLectivo = lectivo.IDLectivo
-- where r.IDFacultad  = (select `_idfacultad` from fauadm.facultad)
-- and not r.fecha is null
-- and lectivo.lec_reducido >= 2014


-- -- FCJS
-- insert into `SIU-SIUM`.mig_acta_cursada_promocion( `origen`,`nro_acta` ,`fecha`  ,`renglones_folio` ,`nro_libro`  ,`nro_tomo`  ,`comision_nombre`  ,`anio_academico`  ,`periodo_lectivo_nombre` ,`actividad_codigo` ,`tipo_documento`  ,`nro_documento` ,`propuesta`   ,`plan_version`  ,`folio_fisico`  ,`folio`  ,`renglon`  ,`pct_asistencia`  ,`cond_regularidad`  ,`fecha_vigencia`  ,`escala_nota`  ,`nota`  ,`resultado`  ,`observaciones` ,`_IDDocumento`  ,`_IDTipoDoc`  ,`_IDLectivo` ,`_IDFacultad`  ,`_IDPlan` ,`_IDMateria`,`_nro_libro`,`_idcarrera_actividad`,`_geo_id`)
-- select
-- 	'R' as origen
-- ,	concat(year(r.fecha), '_', a.codigo ) as nro_acta
-- , case 	
-- 	when  not fecha between fecini and fecfin  THEN date_add(fecfin , interval -1 DAY)
-- 	when fecha between fecini and fecfin then fecha
-- end as fecha,
-- 	20 as reglones_folio
-- ,	concat(  facultad_raiz.Fac_Acron, '_',(select geografica.Geo_Iniciales from fcjsadm.geografica where geografica.Geo_ID = COALESCE((select i.Ins_Geo_ID from fcjsadm.inscripcion i where i.IDDocumento = r.IDDocumento and i.IDTipoDoc = r.IDTipoDoc and i.IDLectivo = r.IDLectivo limit 1 ), 1) limit 1), '_', lectivo.lec_reducido) as nro_libro
-- ,	1 as nro_tomo
-- ,	COALESCE((SELECT nombre FROM `SIU-SIUM`.mig_comisiones  
-- 	WHERE mig_comisiones.`_idfacultad` = a.`_idfacultad` 
-- 	and `SIU-SIUM`.mig_comisiones.`_codigo_plan` = a.codigo_plan
-- 	and mig_comisiones.anio_academico = lectivo.lec_reducido
-- 	and mig_comisiones.`_idmateria` = r.IDMateria   
-- 	and mig_comisiones.`_geo_id` = COALESCE((select i.Ins_Geo_ID from fcjsadm.inscripcion i where i.IDDocumento = r.IDDocumento and i.IDTipoDoc = r.IDTipoDoc and i.IDLectivo = r.IDLectivo limit 1 ), 1)  
-- 	LIMIT 1),-100) AS comision_nombre
-- ,	lectivo.lec_reducido
-- ,	COALESCE((SELECT periodo_lectivo_nombre FROM `SIU-SIUM`.mig_comisiones  
-- 	WHERE mig_comisiones.`_idfacultad` = a.`_idfacultad` 
-- 	and `SIU-SIUM`.mig_comisiones.`_codigo_plan` = a.codigo_plan
-- 	and mig_comisiones.anio_academico = lectivo.lec_reducido
-- 	and mig_comisiones.`_idmateria` = r.IDMateria   
-- 	LIMIT 1 ),-100) AS periodo_lectivo_nombre
-- ,	a.codigo as actividad_codigo
-- ,	COALESCE((select id_siu from `SIU-SIUM`.documento where documento.id_sium = r.IDTipoDoc) ,-100) as tipo_documento
-- ,	r.IDDocumento as nro_documento
-- ,	COALESCE(
-- (select carrera_siu 
-- 	from `SIU-SIUM`.propuesta 
-- 	where ltrim(rtrim(codigo_plan_0)) = ltrim(rtrim( SUBSTRING_INDEX(
-- 						(SELECT codigo 
-- 							FROM `SIU-SIUM`.actividades 
-- 							WHERE actividades._idfacultad = r.idfacultad 
-- 							AND actividades._idplan = r.`_idplan_inscripcion`
-- 							and actividades.`_idcarrera` = r.`_idcarrera_inscripcion` 
-- 					        AND actividades._idmateria = r.idmateria LIMIT 1), 
--    					 '-', 
--    					 1
--    					 )
--     			)) 
--     limit 1 ) ,-100) as propuesta
--    ,
-- 	COALESCE(
--     ( 
--     select plan_siu from `SIU-SIUM`.propuesta where codigo_plan_0 = 
--         (SELECT actividades.codigo_plan FROM `SIU-SIUM`.actividades 
--          WHERE actividades._idfacultad = r.idfacultad 
--          AND actividades._idplan = r.`_idplan_inscripcion`
--          and actividades.`_idcarrera` = r.`_idcarrera_inscripcion` 
--          AND actividades._idmateria = r.idmateria LIMIT 1) 
--           limit 1) ,-100) as plan_version
--     ,	null as folio_fisico
--     ,	-1 as folio
--     ,	-1 as renglon
--     ,	100 as pct_asistencia
--     ,	'4' cond_regularidad
--     ,	r.Reg_Vencimiento 
--     ,	114 as escala_nota
--     ,	'AP' as nota
--     ,	'A' as resultado
--     ,	'' as observaciones ,
-- 	r.IDDocumento,
-- 	r.IDTipoDoc,
-- 	r.IDLectivo,
-- 	r.IDFacultad,
-- 	r.IDPlan,
-- 	r.IDMateria,
-- 	(
-- 	select
-- 		concat('R_', facultad_raiz.Fac_Acron, '_', lectivo.lec_reducido) ) as nro_libro,
-- 	a.`_idcarrera`,
-- 	COALESCE((select i.Ins_Geo_ID from fcjsadm.inscripcion i where i.IDDocumento = r.IDDocumento and i.IDTipoDoc = r.IDTipoDoc and i.IDLectivo = r.IDLectivo limit 1 ), 1) as geo_id
-- from
-- 	SIU_FCJSADM.regularidad r
-- inner join `SIU-SIUM`.actividades a on
-- 	r.IDFacultad = a.`_idfacultad`
-- AND a._idplan = r.`_idplan_inscripcion`
-- and a.`_idcarrera` = r.`_idcarrera_inscripcion` 
-- and r.IDMateria = a.`_idmateria`
-- left join SIU_FCJSADM.facultad facultad_raiz
-- on
-- 	r.idfacultad = facultad_raiz.idfacultad
-- left join SIU_FCJSADM.lectivo
-- on
-- 	r.IDLectivo = lectivo.IDLectivo
-- where
-- 	r.IDFacultad = (
-- 	select
-- 		`_idfacultad`
-- 	from
-- 		fcjsadm.facultad)
-- 		and not r.fecha is null
-- 	and lectivo.lec_reducido >= 2014



-- -- FCS
--  insert into `SIU-SIUM`.mig_acta_cursada_promocion( `origen`,`nro_acta` ,`fecha`  ,`renglones_folio` ,`nro_libro`  ,`nro_tomo`  ,`comision_nombre`  ,`anio_academico`  ,`periodo_lectivo_nombre` ,`actividad_codigo` ,`tipo_documento`  ,`nro_documento` ,`propuesta`   ,`plan_version`  ,`folio_fisico`  ,`folio`  ,`renglon`  ,`pct_asistencia`  ,`cond_regularidad`  ,`fecha_vigencia`  ,`escala_nota`  ,`nota`  ,`resultado`  ,`observaciones` ,`_IDDocumento`  ,`_IDTipoDoc`  ,`_IDLectivo` ,`_IDFacultad`  ,`_IDPlan` ,`_IDMateria`,`_nro_libro`,`_idcarrera_actividad`)
-- select 
-- 'R' as origen
-- ,concat(year(r.fecha ),'_',a.codigo ) as nro_acta
-- ,r.fecha 
-- ,20 as reglones_folio
-- ,concat(facultad_raiz.Fac_Acron,'_',lectivo.lec_reducido) as nro_libro
-- ,1 as nro_tomo
-- , COALESCE((SELECT nombre FROM `SIU-SIUM`.mig_comisiones  
-- 	WHERE mig_comisiones.`_idfacultad`  = a.`_idfacultad` 
-- 	and   `SIU-SIUM`.mig_comisiones.`_codigo_plan`  =  a.codigo_plan
-- 	and mig_comisiones.anio_academico =  lectivo.lec_reducido
-- 	and mig_comisiones.`_idmateria`  = r.IDMateria   
-- 	LIMIT 1),-100)  AS comision_nombre
-- ,year(r.fecha)
-- ,COALESCE((SELECT periodo_lectivo_nombre FROM `SIU-SIUM`.mig_comisiones  
-- 	WHERE mig_comisiones.`_idfacultad`  = a.`_idfacultad` 
-- 	and   `SIU-SIUM`.mig_comisiones.`_codigo_plan`  =  a.codigo_plan
-- 	and mig_comisiones.anio_academico =  lectivo.lec_reducido
-- 	and mig_comisiones.`_idmateria`  = r.IDMateria   
-- 	LIMIT 1  ),-100) AS    periodo_lectivo_nombre
-- ,a.codigo as actividad_codigo
-- , COALESCE((select id_siu from `SIU-SIUM`.documento where  documento.id_sium = r.IDTipoDoc) ,-100) as tipo_documento
-- ,r.IDDocumento  as nro_documento
-- ,COALESCE(
-- (select carrera_siu 
-- 	from `SIU-SIUM`.propuesta 
-- 	where ltrim(rtrim(codigo_plan_0))  =ltrim(rtrim(  SUBSTRING_INDEX(
-- 						(SELECT codigo 
-- 							FROM `SIU-SIUM`.actividades 
-- 							WHERE actividades._idfacultad = r.idfacultad 
--          					AND actividades._idplan = r.idplan 
-- 					        AND actividades._idmateria = r.idmateria LIMIT 1), 
--    					 '-', 
--    					 1
--    					 )
--     			)) 
--     limit 1 ) ,-100) as propuesta
--    , COALESCE(
--     ( 
--     select plan_siu from `SIU-SIUM`.propuesta where codigo_plan_0  = 
--         (SELECT actividades.codigo_plan  FROM `SIU-SIUM`.actividades 
--          WHERE actividades._idfacultad = r.idfacultad 
--          AND actividades._idplan = r.idplan 
--          AND actividades._idmateria = r.idmateria LIMIT 1) 
--           limit 1) ,-100) as plan_version
--     ,null as folio_fisico
--     ,-1 as folio
--     ,-1 as renglon
--     ,100 as pct_asistencia
--     ,'4' cond_regularidad
--     ,r.Reg_Vencimiento 
--     ,114 as escala_nota
--     ,'AP' as nota
--     ,'A' as resultado
--     ,'' as observaciones ,
--     r.IDDocumento,
--   r.IDTipoDoc,
--   r.IDLectivo,
--   r.IDFacultad,
--   r.IDPlan,
--   r.IDMateria,
-- (select concat('R_',facultad_raiz.Fac_Acron,'_',lectivo.lec_reducido) ) as nro_libro,
-- a.`_idcarrera`
-- from fcsadm.regularidad  r
-- inner join `SIU-SIUM`.actividades  a on
-- r.IDFacultad  = a.`_idfacultad` 
-- and r.IDPlan  = a.`_idplan` 
-- and r.IDMateria  = a.`_idmateria` 
-- left join fcsadm.facultad facultad_raiz
-- on r.idfacultad = facultad_raiz.idfacultad
-- left join fcsadm.lectivo
-- on r.IDLectivo = lectivo.IDLectivo
-- where r.IDFacultad  = (select `_idfacultad` from fcsadm.facultad)
-- and not r.fecha is null
-- and lectivo.lec_reducido >= 2014


-- -- FCE
-- insert into `SIU-SIUM`.mig_acta_cursada_promocion( `origen`,`nro_acta` ,`fecha`  ,`renglones_folio` ,`nro_libro`  ,`nro_tomo`  ,`comision_nombre`  ,`anio_academico`  ,`periodo_lectivo_nombre` ,`actividad_codigo` ,`tipo_documento`  ,`nro_documento` ,`propuesta`   ,`plan_version`  ,`folio_fisico`  ,`folio`  ,`renglon`  ,`pct_asistencia`  ,`cond_regularidad`  ,`fecha_vigencia`  ,`escala_nota`  ,`nota`  ,`resultado`  ,`observaciones` ,`_IDDocumento`  ,`_IDTipoDoc`  ,`_IDLectivo` ,`_IDFacultad`  ,`_IDPlan` ,`_IDMateria`,`_nro_libro`,`_idcarrera_actividad`,`_geo_id`)
-- select
-- 	'R' as origen
-- ,	concat(year(r.fecha), '_', a.codigo ) as nro_acta
-- , case 	
-- 	when  not fecha between fecini and fecfin  THEN date_add(fecfin , interval -1 DAY)
-- 	when fecha between fecini and fecfin then fecha
-- end as fecha,
-- 	20 as reglones_folio
-- ,	concat(  facultad_raiz.Fac_Acron, '_',(select geografica.Geo_Iniciales from fceadm.geografica where geografica.Geo_ID = COALESCE((select i.Ins_Geo_ID from fceadm.inscripcion i where i.IDDocumento = r.IDDocumento and i.IDTipoDoc = r.IDTipoDoc and i.IDLectivo = r.IDLectivo limit 1 ), 1) limit 1), '_', lectivo.lec_reducido) as nro_libro
-- ,	1 as nro_tomo
-- ,	COALESCE((SELECT nombre FROM `SIU-SIUM`.mig_comisiones  
-- 	WHERE mig_comisiones.`_idfacultad` = a.`_idfacultad` 
-- 	and `SIU-SIUM`.mig_comisiones.`_codigo_plan` = a.codigo_plan
-- 	and mig_comisiones.anio_academico = lectivo.lec_reducido
-- 	and mig_comisiones.`_idmateria` = r.IDMateria   
-- 	and mig_comisiones.`_geo_id` = COALESCE((select i.Ins_Geo_ID from fceadm.inscripcion i where i.IDDocumento = r.IDDocumento and i.IDTipoDoc = r.IDTipoDoc and i.IDLectivo = r.IDLectivo limit 1 ), 1)  
-- 	LIMIT 1),-100) AS comision_nombre
-- ,	lectivo.lec_reducido
-- ,	COALESCE((SELECT periodo_lectivo_nombre FROM `SIU-SIUM`.mig_comisiones  
-- 	WHERE mig_comisiones.`_idfacultad` = a.`_idfacultad` 
-- 	and `SIU-SIUM`.mig_comisiones.`_codigo_plan` = a.codigo_plan
-- 	and mig_comisiones.anio_academico = lectivo.lec_reducido
-- 	and mig_comisiones.`_idmateria` = r.IDMateria   
-- 	LIMIT 1 ),-100) AS periodo_lectivo_nombre
-- ,	a.codigo as actividad_codigo
-- ,	COALESCE((select id_siu from `SIU-SIUM`.documento where documento.id_sium = r.IDTipoDoc) ,-100) as tipo_documento
-- ,	r.IDDocumento as nro_documento
-- ,	COALESCE(
-- (select carrera_siu 
-- 	from `SIU-SIUM`.propuesta 
-- 	where ltrim(rtrim(codigo_plan_0)) = ltrim(rtrim( SUBSTRING_INDEX(
-- 						(SELECT codigo 
-- 							FROM `SIU-SIUM`.actividades 
-- 							WHERE actividades._idfacultad = r.idfacultad 
-- 							AND actividades._idplan = r.`_idplan_inscripcion`
-- 							and actividades.`_idcarrera` = r.`_idcarrera_inscripcion` 
-- 					        AND actividades._idmateria = r.idmateria LIMIT 1), 
--    					 '-', 
--    					 1
--    					 )
--     			)) 
--     limit 1 ) ,-100) as propuesta
--    ,
-- 	COALESCE(
--     ( 
--     select plan_siu from `SIU-SIUM`.propuesta where codigo_plan_0 = 
--         (SELECT actividades.codigo_plan FROM `SIU-SIUM`.actividades 
--          WHERE actividades._idfacultad = r.idfacultad 
--          AND actividades._idplan = r.`_idplan_inscripcion`
--          and actividades.`_idcarrera` = r.`_idcarrera_inscripcion` 
--          AND actividades._idmateria = r.idmateria LIMIT 1) 
--           limit 1) ,-100) as plan_version
--     ,	null as folio_fisico
--     ,	-1 as folio
--     ,	-1 as renglon
--     ,	100 as pct_asistencia
--     ,	'4' cond_regularidad
--     ,	r.Reg_Vencimiento 
--     ,	114 as escala_nota
--     ,	'AP' as nota
--     ,	'A' as resultado
--     ,	'' as observaciones ,
-- 	r.IDDocumento,
-- 	r.IDTipoDoc,
-- 	r.IDLectivo,
-- 	r.IDFacultad,
-- 	r.IDPlan,
-- 	r.IDMateria,
-- 	(
-- 	select
-- 		concat('R_', facultad_raiz.Fac_Acron, '_', lectivo.lec_reducido) ) as nro_libro,
-- 	a.`_idcarrera`,
-- 	COALESCE((select i.Ins_Geo_ID from fceadm.inscripcion i where i.IDDocumento = r.IDDocumento and i.IDTipoDoc = r.IDTipoDoc and i.IDLectivo = r.IDLectivo limit 1 ), 1) as geo_id
-- from
-- 	SIU_FCEADM.regularidad r
-- inner join `SIU-SIUM`.actividades a on
-- 	r.IDFacultad = a.`_idfacultad`
-- AND a._idplan = r.`_idplan_inscripcion`
-- and a.`_idcarrera` = r.`_idcarrera_inscripcion` 
-- and r.IDMateria = a.`_idmateria`
-- left join SIU_FCEADM.facultad facultad_raiz
-- on
-- 	r.idfacultad = facultad_raiz.idfacultad
-- left join SIU_FCEADM.lectivo
-- on
-- 	r.IDLectivo = lectivo.IDLectivo
-- where
-- 	r.IDFacultad = (
-- 	select
-- 		`_idfacultad`
-- 	from
-- 		fceadm.facultad)
-- 		and not r.fecha is null
-- 	and lectivo.lec_reducido >= 2014
	


-- -- FCM
--  insert into `SIU-SIUM`.mig_acta_cursada_promocion( `origen`,`nro_acta` ,`fecha`  ,`renglones_folio` ,`nro_libro`  ,`nro_tomo`  ,`comision_nombre`  ,`anio_academico`  ,`periodo_lectivo_nombre` ,`actividad_codigo` ,`tipo_documento`  ,`nro_documento` ,`propuesta`   ,`plan_version`  ,`folio_fisico`  ,`folio`  ,`renglon`  ,`pct_asistencia`  ,`cond_regularidad`  ,`fecha_vigencia`  ,`escala_nota`  ,`nota`  ,`resultado`  ,`observaciones` ,`_IDDocumento`  ,`_IDTipoDoc`  ,`_IDLectivo` ,`_IDFacultad`  ,`_IDPlan` ,`_IDMateria`,`_nro_libro`,`_idcarrera_actividad`)
-- select 'R' as origen
-- ,concat(year(r.fecha ),'_',a.codigo ) as nro_acta
-- ,r.fecha 
-- ,20 as reglones_folio
-- ,concat(facultad_raiz.Fac_Acron,'_',lectivo.lec_reducido) as nro_libro
-- ,1 as nro_tomo
-- , COALESCE((SELECT nombre FROM `SIU-SIUM`.mig_comisiones  
-- 	WHERE mig_comisiones.`_idfacultad`  = a.`_idfacultad` 
-- 	and   `SIU-SIUM`.mig_comisiones.`_codigo_plan`  =  a.codigo_plan
-- 	and mig_comisiones.anio_academico =  lectivo.lec_reducido
-- 	and mig_comisiones.`_idmateria`  = r.IDMateria   
-- 	LIMIT 1),-100)  AS comision_nombre
-- ,year(r.fecha)
-- ,COALESCE((SELECT periodo_lectivo_nombre FROM `SIU-SIUM`.mig_comisiones  
-- 	WHERE mig_comisiones.`_idfacultad`  = a.`_idfacultad` 
-- 	and   `SIU-SIUM`.mig_comisiones.`_codigo_plan`  =  a.codigo_plan
-- 	and mig_comisiones.anio_academico =  lectivo.lec_reducido
-- 	and mig_comisiones.`_idmateria`  = r.IDMateria   
-- 	LIMIT 1  ),-100) AS    periodo_lectivo_nombre
-- ,a.codigo as actividad_codigo
-- , COALESCE((select id_siu from `SIU-SIUM`.documento where  documento.id_sium = r.IDTipoDoc) ,-100) as tipo_documento
-- ,r.IDDocumento  as nro_documento
-- ,COALESCE(
-- (select carrera_siu 
-- 	from `SIU-SIUM`.propuesta 
-- 	where ltrim(rtrim(codigo_plan_0))  =ltrim(rtrim(  SUBSTRING_INDEX(
-- 						(SELECT codigo 
-- 							FROM `SIU-SIUM`.actividades 
-- 							WHERE actividades._idfacultad = r.idfacultad 
--          					AND actividades._idplan = r.idplan 
-- 					        AND actividades._idmateria = r.idmateria LIMIT 1), 
--    					 '-', 
--    					 1
--    					 )
--     			)) 
--     limit 1 ) ,-100) as propuesta
--    , COALESCE(
--     ( 
--     select plan_siu from `SIU-SIUM`.propuesta where codigo_plan_0  = 
--         (SELECT actividades.codigo_plan  FROM `SIU-SIUM`.actividades 
--          WHERE actividades._idfacultad = r.idfacultad 
--          AND actividades._idplan = r.idplan 
--          AND actividades._idmateria = r.idmateria LIMIT 1) 
--           limit 1) ,-100) as plan_version
--     ,null as folio_fisico
--     ,-1 as folio
--     ,-1 as renglon
--     ,100 as pct_asistencia
--     ,'4' cond_regularidad
--     ,r.Reg_Vencimiento 
--     ,114 as escala_nota
--     ,'AP' as nota
--     ,'A' as resultado
--     ,'' as observaciones ,
--     r.IDDocumento,
--   r.IDTipoDoc,
--   r.IDLectivo,
--   r.IDFacultad,
--   r.IDPlan,
--   r.IDMateria,
-- (select concat('R_',facultad_raiz.Fac_Acron,'_',lectivo.lec_reducido) ) as nro_libro,
-- a.`_idcarrera`
-- from fcmadm.regularidad  r
-- inner join `SIU-SIUM`.actividades  a on
-- r.IDFacultad  = a.`_idfacultad` 
-- and r.IDPlan  = a.`_idplan` 
-- and r.IDMateria  = a.`_idmateria` 
-- left join fcmadm.facultad facultad_raiz
-- on r.idfacultad = facultad_raiz.idfacultad
-- left join fcmadm.lectivo
-- on r.IDLectivo = lectivo.IDLectivo
-- where r.IDFacultad  = (select `_idfacultad` from fcmadm.facultad)
-- and not r.fecha is null
-- and lectivo.lec_reducido >= 2014

-- -- **************************************************************************************************
--  -- FI 

--  /*
-- SET @renglon = 0, @folio = 1, @prev_nro_libro = '';   
  
-- UPDATE `SIU-SIUM`.mig_acta_cursada_promocion AS t
-- JOIN (
--     SELECT 
--         _id,
--         nro_libro,
--         @folio := IF(@prev_nro_libro = nro_libro AND @renglon = 20, @folio + 1, 
--                      IF(@prev_nro_libro = nro_libro, @folio, 1)) AS new_folio,
--         @renglon := IF(@prev_nro_libro = nro_libro, 
--                        IF(@renglon < 20, @renglon + 1, 1), 
--                        1) AS new_renglon,
--         @prev_nro_libro := nro_libro
--     FROM 
--         mig_acta_cursada_promocion
--     WHERE 
--         _IDFacultad = 1
--     ORDER BY 
--         nro_libro, fecha, _id
-- ) AS subquery ON t._id = subquery._id
-- SET 
--     t.folio = subquery.new_folio,
--     t.renglon = subquery.new_renglon;


-- -- FAUD
-- SET @renglon = 0, @folio = 1, @prev_nro_libro = '';   
  
-- UPDATE `SIU-SIUM`.mig_acta_cursada_promocion AS t
-- JOIN (
--     SELECT 
--         _id,
--         nro_libro,
--         @folio := IF(@prev_nro_libro = nro_libro AND @renglon = 25, @folio + 1, 
--                      IF(@prev_nro_libro = nro_libro, @folio, 1)) AS new_folio,
--         @renglon := IF(@prev_nro_libro = nro_libro, 
--                        IF(@renglon < 25, @renglon + 1, 1), 
--                        1) AS new_renglon,
--         @prev_nro_libro := nro_libro
--     FROM 
--         mig_acta_cursada_promocion
--     WHERE 
--         _IDFacultad = 2
--     ORDER BY 
--         nro_libro, fecha, _id
-- ) AS subquery ON t._id = subquery._id
-- SET 
--     t.folio = subquery.new_folio,
--     t.renglon = subquery.new_renglon;


-- -- FCJS
-- SET @renglon = 0, @folio = 1, @prev_nro_libro = '';   
  
-- UPDATE `SIU-SIUM`.mig_acta_cursada_promocion AS t
-- JOIN (
--     SELECT 
--         _id,
--         nro_libro,
--         @folio := IF(@prev_nro_libro = nro_libro AND @renglon = 25, @folio + 1, 
--                      IF(@prev_nro_libro = nro_libro, @folio, 1)) AS new_folio,
--         @renglon := IF(@prev_nro_libro = nro_libro, 
--                        IF(@renglon < 25, @renglon + 1, 1), 
--                        1) AS new_renglon,
--         @prev_nro_libro := nro_libro
--     FROM 
--         mig_acta_cursada_promocion
--     WHERE 
--         _IDFacultad = 3
--     ORDER BY 
--         nro_libro, fecha, _id
-- ) AS subquery ON t._id = subquery._id
-- SET 
--     t.folio = subquery.new_folio,
--     t.renglon = subquery.new_renglon;




-- -- FCS
-- SET @renglon = 0, @folio = 1, @prev_nro_libro = '';   
  
-- UPDATE `SIU-SIUM`.mig_acta_cursada_promocion AS t
-- JOIN (
--     SELECT 
--         _id,
--         nro_libro,
--         @folio := IF(@prev_nro_libro = nro_libro AND @renglon = 25, @folio + 1, 
--                      IF(@prev_nro_libro = nro_libro, @folio, 1)) AS new_folio,
--         @renglon := IF(@prev_nro_libro = nro_libro, 
--                        IF(@renglon < 25, @renglon + 1, 1), 
--                        1) AS new_renglon,
--         @prev_nro_libro := nro_libro
--     FROM 
--         mig_acta_cursada_promocion
--     WHERE 
--         _IDFacultad = 4
--     ORDER BY 
--         nro_libro, fecha, _id
-- ) AS subquery ON t._id = subquery._id
-- SET 
--     t.folio = subquery.new_folio,
--     t.renglon = subquery.new_renglon;



-- -- FCE
-- SET @renglon = 0, @folio = 1, @prev_nro_libro = '';   
  
-- UPDATE `SIU-SIUM`.mig_acta_cursada_promocion AS t
-- JOIN (
--     SELECT 
--         _id,
--         nro_libro,
--         @folio := IF(@prev_nro_libro = nro_libro AND @renglon = 25, @folio + 1, 
--                      IF(@prev_nro_libro = nro_libro, @folio, 1)) AS new_folio,
--         @renglon := IF(@prev_nro_libro = nro_libro, 
--                        IF(@renglon < 25, @renglon + 1, 1), 
--                        1) AS new_renglon,
--         @prev_nro_libro := nro_libro
--     FROM 
--         mig_acta_cursada_promocion
--     WHERE 
--         _IDFacultad = 5
--     ORDER BY 
--         nro_libro, fecha, _id
-- ) AS subquery ON t._id = subquery._id
-- SET 
--     t.folio = subquery.new_folio,
--     t.renglon = subquery.new_renglon;


--  -- FCM
-- SET @renglon = 0, @folio = 1, @prev_nro_libro = '';   
  
-- UPDATE `SIU-SIUM`.mig_acta_cursada_promocion AS t
-- JOIN (
--     SELECT 
--         _id,
--         nro_libro,
--         @folio := IF(@prev_nro_libro = nro_libro AND @renglon = 25, @folio + 1, 
--                      IF(@prev_nro_libro = nro_libro, @folio, 1)) AS new_folio,
--         @renglon := IF(@prev_nro_libro = nro_libro, 
--                        IF(@renglon < 25, @renglon + 1, 1), 
--                        1) AS new_renglon,
--         @prev_nro_libro := nro_libro
--     FROM 
--         mig_acta_cursada_promocion
--     WHERE 
--         _IDFacultad = 14
--     ORDER BY 
--         nro_libro, fecha, _id
-- ) AS subquery ON t._id = subquery._id
-- SET 
--     t.folio = subquery.new_folio,
--     t.renglon = subquery.new_renglon;


   
-- */



-- -- Modificamos las escalas de notas
--  -- FI
-- UPDATE `SIU-SIUM`.mig_acta_cursada_promocion set escala_nota = 138   where mig_acta_cursada_promocion.`_idfacultad`  = 1 and fecha <='2012-09-14';
 
-- UPDATE `SIU-SIUM`.mig_acta_cursada_promocion set escala_nota = 108   where mig_acta_cursada_promocion.`_idfacultad`  = 1 and fecha >='2012-09-15';

-- -- FCE
-- UPDATE `SIU-SIUM`.mig_acta_cursada_promocion set escala_nota = 115 where mig_acta_cursada_promocion.`_idfacultad`  = 5 and fecha <='2014-10-29';
 
-- UPDATE `SIU-SIUM`.mig_acta_cursada_promocion set escala_nota = 116  where mig_acta_cursada_promocion.`_idfacultad`  = 5 and fecha >='2014-10-30';

-- -- FAUD
-- UPDATE `SIU-SIUM`.mig_acta_cursada_promocion set escala_nota = 117  where mig_acta_cursada_promocion.`_idfacultad`  = 2;

-- -- FCM
-- UPDATE `SIU-SIUM`.mig_acta_cursada_promocion set escala_nota = 120 where mig_acta_cursada_promocion.`_idfacultad`  = 14 and fecha <='2012-03-31';
 
-- UPDATE `SIU-SIUM`.mig_acta_cursada_promocion set escala_nota = 121  where mig_acta_cursada_promocion.`_idfacultad`  = 14 and fecha >='2012-04-01';

-- -- FCS
-- UPDATE `SIU-SIUM`.mig_acta_cursada_promocion set escala_nota = 122 where mig_acta_cursada_promocion.`_idfacultad`  = 4 and fecha <='2012-03-31';
 
-- UPDATE `SIU-SIUM`.mig_acta_cursada_promocion set escala_nota = 123  where mig_acta_cursada_promocion.`_idfacultad`  = 4 and fecha >='2012-04-01';

-- -- FCJS
-- UPDATE `SIU-SIUM`.mig_acta_cursada_promocion set escala_nota = 119 where mig_acta_cursada_promocion.`_idfacultad`  = 3 and fecha <='2014-10-31';
 
-- UPDATE `SIU-SIUM`.mig_acta_cursada_promocion set escala_nota = 118  where mig_acta_cursada_promocion.`_idfacultad`  = 3 and fecha >='2014-11-01';










-- -- Insertamos los valores que no tienen relacion entre las tablas mig_acta_cursada_promocion y mig_alumnos
-- -- quitamos todos los valores que estan en mig_acta_cursada_promocion y no estan en mig_alumnos
-- -- mig_acta_cursada_promocion_eliminados_fce_2025 queda como copia de seguridad de los valores eliminados
-- /*
-- insert into mig_acta_cursada_promocion_eliminados_fce_2025
-- select * from mig_acta_cursada_promocion s    where not  s.`_id`  in ( 
-- select a.`_id`  from `SIU-SIUM`.mig_acta_cursada_promocion a
-- inner join mig_alumnos s
-- on a.`_IDFacultad`  = s.`_idfacultad` 
-- and a.`_IDDocumento`  = s.nro_documento 
-- and a.tipo_documento =  s.tipo_documento 
-- and a.propuesta  = s.propuesta 
-- where a.`_IDFacultad`  = 5
-- ) and s.`_IDFacultad`  = 5
-- */




-- -- Eliminamos los registros, en la tabla mig_acta_cursada_promocion, que no se encuentra en mig_alumnos
 
-- delete from mig_acta_cursada_promocion where `_id` in (
-- select `_id` from mig_acta_cursada_promocion_eliminados_fce_2025 a where a.`_IDFacultad` = 5
-- )



  
-- delete from mig_acta_cursada_promocion where comision_nombre  = '-100'




-- -- FCE
-- UPDATE mig_acta_cursada_promocion a
-- JOIN (
--     SELECT 
-- 		`_IDFacultad`, `_IDLectivo`, `_nro_libro`, actividad_codigo,
--         (1000000 + (@rownum := @rownum + 1) - 1) as group_number
--     FROM 
--         (SELECT DISTINCT `_IDFacultad`, `_IDLectivo`, `_nro_libro`, actividad_codigo
--          FROM mig_acta_cursada_promocion 
--          ORDER BY `_IDFacultad`, `_IDLectivo`, `_nro_libro`, `actividad_codigo`) t,
--         (SELECT @rownum := 0) r
-- ) g ON 
--     a.`_IDFacultad` = g.`_IDFacultad` AND 
--     a.`_IDLectivo` = g.`_IDLectivo` AND 
--     a.`_nro_libro` = g.`_nro_libro` AND
--     a.`actividad_codigo` = g.actividad_codigo
-- SET 
--     a.nro_acta = g.group_number
-- WHERE 
--     a.`_IDFacultad`  = 5




--     -- FCJS
-- UPDATE mig_acta_cursada_promocion a
-- JOIN (
--     SELECT 
-- 		`_IDFacultad`, `_IDLectivo`, `_nro_libro`, actividad_codigo,
--         (200000 + (@rownum := @rownum + 1) - 1) as group_number
--     FROM 
--         (SELECT DISTINCT `_IDFacultad`, `_IDLectivo`, `_nro_libro`, actividad_codigo
--          FROM mig_acta_cursada_promocion 
--          ORDER BY `_IDFacultad`, `_IDLectivo`, `_nro_libro`, `actividad_codigo`) t,
--         (SELECT @rownum := 0) r
-- ) g ON 
--     a.`_IDFacultad` = g.`_IDFacultad` AND 
--     a.`_IDLectivo` = g.`_IDLectivo` AND 
--     a.`_nro_libro` = g.`_nro_libro` AND
--     a.`actividad_codigo` = g.actividad_codigo
-- SET 
--     a.nro_acta = g.group_number
-- WHERE 
--     a.`_IDFacultad`  = 3


/*

UPDATE mig_acta_cursada_promocion a
JOIN (
    SELECT 
        anio_academico,
        comision_nombre,
        (1000000 + (@rownum := @rownum + 1) - 1) as group_number
    FROM 
        (SELECT DISTINCT anio_academico, comision_nombre ,fecha
         FROM mig_acta_cursada_promocion 
         WHERE nro_acta = '0'
         ORDER BY anio_academico, comision_nombre) t,
        (SELECT @rownum := 0) r
) g ON 
    a.anio_academico = g.anio_academico AND 
    a.comision_nombre = g.comision_nombre
SET 
    a.nro_acta = g.group_number
WHERE 
    a.nro_acta = '0';
    */







   -- Consulta final
select
	mig_acta_cursada_promocion.origen,
	mig_acta_cursada_promocion.nro_acta,
	DATE_FORMAT(mig_acta_cursada_promocion.fecha, '%d/%m/%Y') as fecha,
	mig_acta_cursada_promocion.renglones_folio,
	mig_acta_cursada_promocion.nro_libro ,
	mig_acta_cursada_promocion.nro_tomo,
	mig_acta_cursada_promocion.comision_nombre,
	mig_acta_cursada_promocion.anio_academico,
	mig_acta_cursada_promocion.periodo_lectivo_nombre,
	mig_acta_cursada_promocion.actividad_codigo,
	mig_acta_cursada_promocion.tipo_documento,
	mig_acta_cursada_promocion.nro_documento,
	mig_acta_cursada_promocion.propuesta,
	mig_acta_cursada_promocion.plan_version,
	'' as folio_fisico,
	'' as folio,
	'' as renglon,
	mig_acta_cursada_promocion.pct_asistencia,
	mig_acta_cursada_promocion.cond_regularidad,
	mig_acta_cursada_promocion.fecha_vigencia,
	mig_acta_cursada_promocion.escala_nota,
	mig_acta_cursada_promocion.nota,
	mig_acta_cursada_promocion.resultado,
	mig_acta_cursada_promocion.observaciones,
	mig_acta_cursada_promocion.`_IDDocumento`,
	mig_acta_cursada_promocion.`_IDTipoDoc`,
	mig_acta_cursada_promocion.`_IDLectivo`,
	mig_acta_cursada_promocion.`_IDFacultad`,
	mig_acta_cursada_promocion.`_IDPlan`,
	mig_acta_cursada_promocion.`_IDMateria`,
	mig_acta_cursada_promocion.`_nro_libro`,
	mig_acta_cursada_promocion.`_id`,
	mig_acta_cursada_promocion.`_plan_inscripcion`,
	mig_acta_cursada_promocion.`_carrera_inscripcion`,
	mig_acta_cursada_promocion.`_idcarrera_actividad`,
	mig_acta_cursada_promocion.`_geo_id` ,
	(select count(*) from  `SIU-SIUM`.mig_alumnos x 
	where x._idfacultad = mig_acta_cursada_promocion._IDFacultad and
	x.tipo_documento = mig_acta_cursada_promocion.tipo_documento and
	x.nro_documento = mig_acta_cursada_promocion.nro_documento and 
	x.propuesta = mig_acta_cursada_promocion.propuesta ) as existe_en_mig_alumnos
from
	`SIU-SIUM`.mig_acta_cursada_promocion
	where _IDFacultad  = 3
	
