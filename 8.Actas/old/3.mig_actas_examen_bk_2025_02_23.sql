
CREATE TABLE  if not exists `SIU-SIUM`.`mig_actas_examen`   (
  `nro_acta` varchar(30) NOT NULL,
  `nro_libro` varchar(255) NOT NULL,
  `nro_tomo` int(11) DEFAULT NULL,
  `renglones_folio` int(11) NOT NULL,
  `anio_academico` int(11) NOT NULL,
  `turno_examen_nombre` varchar(255) DEFAULT NULL,
  `mesa_examen_nombre` varchar(255) NOT NULL,
  `actividad_codigo` varchar(255) NOT NULL,
  `fecha` date NOT NULL,
  `observaciones` varchar(255) DEFAULT NULL,
  `escala_nota` int(11) NOT NULL,
  `estado` char(1) NOT NULL,
  `_idfacultad` smallint(6) DEFAULT NULL,
  `_calificacion_id` int(11) DEFAULT NULL,
  `_libro` varchar(5) DEFAULT NULL,
  `_folio` int(4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ******************************************************************************************
-- Fvi

INSERT INTO `SIU-SIUM`.mig_actas_examen
(nro_acta, nro_libro, nro_tomo, renglones_folio, anio_academico, turno_examen_nombre, mesa_examen_nombre, actividad_codigo, fecha, observaciones, escala_nota, estado, `_idfacultad`, `_calificacion_id`, `_libro`, `_folio`,`_idplan`,`_idmateria`,`_idlectivo`,`_idllamado` ,iddocumento,idtipodoc,reglon,idtipodocumento_siu,propuesta,plan_version,folio_fisico,folio,nota,resultado,tipo_inscripcion)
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
	'X' as escala_nota,
	'A' as estado,
	facultad.IDFacultad,
	calificacion_raiz.id  as calificacion_id,
	calificacion_raiz.libro,
	calificacion_raiz.folio,
	calificacion_raiz.IDPlan ,
	calificacion_raiz.IDMateria ,
    calificacion_raiz.Cal_Lec_ID_Ex,
    calificacion_raiz.Cal_Lla_ID_Ex  ,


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
INSERT INTO `SIU-SIUM`.mig_actas_examen
(nro_acta, nro_libro, nro_tomo, renglones_folio, anio_academico, turno_examen_nombre, mesa_examen_nombre, actividad_codigo, fecha, observaciones, escala_nota, estado, `_idfacultad`, `_calificacion_id`, `_libro`, `_folio`,`_idplan`,`_idmateria`,`_idlectivo`,`_idllamado` )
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
	'X' as escala_nota,
	'A' as estado,
	facultad.IDFacultad,
	calificacion_raiz.id  as calificacion_id,
	calificacion_raiz.libro,
	calificacion_raiz.folio,
	calificacion_raiz.IDPlan ,
	calificacion_raiz.IDMateria ,
    calificacion_raiz.Cal_Lec_ID_Ex,
    calificacion_raiz.Cal_Lla_ID_Ex  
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
(nro_acta, nro_libro, nro_tomo, renglones_folio, anio_academico, turno_examen_nombre, mesa_examen_nombre, actividad_codigo, fecha, observaciones, escala_nota, estado, `_idfacultad`, `_calificacion_id`, `_libro`, `_folio`,`_idplan`,`_idmateria`,`_idlectivo`,`_idllamado` )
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
	'X' as escala_nota,
	'A' as estado,
	facultad.IDFacultad,
	calificacion_raiz.id  as calificacion_id,
	calificacion_raiz.libro,
	calificacion_raiz.folio,
	calificacion_raiz.IDPlan ,
	calificacion_raiz.IDMateria ,
    calificacion_raiz.Cal_Lec_ID_Ex,
    calificacion_raiz.Cal_Lla_ID_Ex  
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
INSERT INTO `SIU-SIUM`.mig_actas_examen
(nro_acta, nro_libro, nro_tomo, renglones_folio, anio_academico, turno_examen_nombre, mesa_examen_nombre, actividad_codigo, fecha, observaciones, escala_nota, estado, `_idfacultad`, `_calificacion_id`, `_libro`, `_folio`,`_idplan`,`_idmateria`,`_idlectivo`,`_idllamado` )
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
	'X' as escala_nota,
	'A' as estado,
	facultad.IDFacultad,
	calificacion_raiz.id  as calificacion_id,
	calificacion_raiz.libro,
	calificacion_raiz.folio,
	calificacion_raiz.IDPlan ,
	calificacion_raiz.IDMateria ,
    calificacion_raiz.Cal_Lec_ID_Ex,
    calificacion_raiz.Cal_Lla_ID_Ex  
from  
	fcjsadm.calificacion  as  calificacion_raiz
left join fcjsadm.lectivo
	on calificacion_raiz.Cal_Lec_ID_Ex = lectivo.IDLectivo
inner join 	fcjsadm.facultad
	on calificacion_raiz.idfacultad = facultad.idfacultad
inner JOIN 	`SIU-SIUM`.actividades a 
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
(nro_acta, nro_libro, nro_tomo, renglones_folio, anio_academico, turno_examen_nombre, mesa_examen_nombre, actividad_codigo, fecha, observaciones, escala_nota, estado, `_idfacultad`, `_calificacion_id`, `_libro`, `_folio`,`_idplan`,`_idmateria`,`_idlectivo`,`_idllamado` )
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
	'X' as escala_nota,
	'A' as estado,
	facultad.IDFacultad,
	calificacion_raiz.id  as calificacion_id,
	calificacion_raiz.libro,
	calificacion_raiz.folio,
	calificacion_raiz.IDPlan ,
	calificacion_raiz.IDMateria ,
    calificacion_raiz.Cal_Lec_ID_Ex,
    calificacion_raiz.Cal_Lla_ID_Ex  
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
(nro_acta, nro_libro, nro_tomo, renglones_folio, anio_academico, turno_examen_nombre, mesa_examen_nombre, actividad_codigo, fecha, observaciones, escala_nota, estado, `_idfacultad`, `_calificacion_id`, `_libro`, `_folio`,`_idplan`,`_idmateria`,`_idlectivo`,`_idllamado` )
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
	'X' as escala_nota,
	'A' as estado,
	facultad.IDFacultad,
	calificacion_raiz.id  as calificacion_id,
	calificacion_raiz.libro,
	calificacion_raiz.folio,
	calificacion_raiz.IDPlan ,
	calificacion_raiz.IDMateria ,
    calificacion_raiz.Cal_Lec_ID_Ex,
    calificacion_raiz.Cal_Lla_ID_Ex  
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


-- Actualizamos las mesas de examen
-- FI
/*
UPDATE mig_actas_examen a
INNER JOIN fiadm.calificacion c
    ON a.`_calificacion_id` = c.id
LEFT JOIN fiadm.llamado l
    ON l.IDFacultad = a.`_idfacultad` 
    AND c.Cal_Lec_ID_Ex = l.IDLectivo 
    AND c.Cal_Lla_ID_Ex = l.IDLlamado
LEFT JOIN fiadm.geografica g
    ON l.Lla_Geo_ID = g.Geo_ID
LEFT JOIN fiadm.facultad f
    ON l.IDFacultad = f.IDFacultad
SET a.mesa_examen_nombre = CONCAT(
    COALESCE(f.Fac_Acron, '-1'), '_',
    COALESCE(g.Geo_Iniciales, '-1'), '_',
    COALESCE(l.nombre, '-1'), '_',
    COALESCE(l.IDLectivo, -1), '_',
    COALESCE(l.IDLlamado, -1)
)
WHERE a.`_idfacultad` = 1;

--FAUD
UPDATE mig_actas_examen a
INNER JOIN fauadm.calificacion c
    ON a.`_calificacion_id` = c.id
LEFT JOIN fauadm.llamado l
    ON l.IDFacultad = a.`_idfacultad` 
    AND c.Cal_Lec_ID_Ex = l.IDLectivo 
    AND c.Cal_Lla_ID_Ex = l.IDLlamado
LEFT JOIN fauadm.geografica g
    ON l.Lla_Geo_ID = g.Geo_ID
LEFT JOIN fauadm.facultad f
    ON l.IDFacultad = f.IDFacultad
SET a.mesa_examen_nombre = CONCAT(
    COALESCE(f.Fac_Acron, '-1'), '_',
    COALESCE(g.Geo_Iniciales, '-1'), '_',
    COALESCE(l.nombre, '-1'), '_',
    COALESCE(l.IDLectivo, -1), '_',
    COALESCE(l.IDLlamado, -1)
)
WHERE a.`_idfacultad` = 2;

-- FCJS
UPDATE mig_actas_examen a
INNER JOIN fcjsadm.calificacion c
    ON a.`_calificacion_id` = c.id
LEFT JOIN fcjsadm.llamado l
    ON l.IDFacultad = a.`_idfacultad` 
    AND c.Cal_Lec_ID_Ex = l.IDLectivo 
    AND c.Cal_Lla_ID_Ex = l.IDLlamado
LEFT JOIN fcjsadm.geografica g
    ON l.Lla_Geo_ID = g.Geo_ID
LEFT JOIN fcjsadm.facultad f
    ON l.IDFacultad = f.IDFacultad
SET a.mesa_examen_nombre = CONCAT(
    COALESCE(f.Fac_Acron, '-1'), '_',
    COALESCE(g.Geo_Iniciales, '-1'), '_',
    COALESCE(l.nombre, '-1'), '_',
    COALESCE(l.IDLectivo, -1), '_',
    COALESCE(l.IDLlamado, -1)
)
WHERE a.`_idfacultad` = 3;

-- FCS
UPDATE mig_actas_examen a
INNER JOIN fcsadm.calificacion c
    ON a.`_calificacion_id` = c.id
LEFT JOIN fcsadm.llamado l
    ON l.IDFacultad = a.`_idfacultad` 
    AND c.Cal_Lec_ID_Ex = l.IDLectivo 
    AND c.Cal_Lla_ID_Ex = l.IDLlamado
LEFT JOIN fcsadm.geografica g
    ON l.Lla_Geo_ID = g.Geo_ID
LEFT JOIN fcsadm.facultad f
    ON l.IDFacultad = f.IDFacultad
SET a.mesa_examen_nombre = CONCAT(
    COALESCE(f.Fac_Acron, '-1'), '_',
    COALESCE(g.Geo_Iniciales, '-1'), '_',
    COALESCE(l.nombre, '-1'), '_',
    COALESCE(l.IDLectivo, -1), '_',
    COALESCE(l.IDLlamado, -1)
)
WHERE a.`_idfacultad` = 4;

-- FCE
UPDATE mig_actas_examen a
INNER JOIN fceadm.calificacion c
    ON a.`_calificacion_id` = c.id
LEFT JOIN fceadm.llamado l
    ON l.IDFacultad = a.`_idfacultad` 
    AND c.Cal_Lec_ID_Ex = l.IDLectivo 
    AND c.Cal_Lla_ID_Ex = l.IDLlamado
LEFT JOIN fceadm.geografica g
    ON l.Lla_Geo_ID = g.Geo_ID
LEFT JOIN fceadm.facultad f
    ON l.IDFacultad = f.IDFacultad
SET a.mesa_examen_nombre = CONCAT(
    COALESCE(f.Fac_Acron, '-1'), '_',
    COALESCE(g.Geo_Iniciales, '-1'), '_',
    COALESCE(l.nombre, '-1'), '_',
    COALESCE(l.IDLectivo, -1), '_',
    COALESCE(l.IDLlamado, -1)
)
WHERE a.`_idfacultad` = 5;

-- FCM
UPDATE mig_actas_examen a
INNER JOIN fcmadm.calificacion c
    ON a.`_calificacion_id` = c.id
LEFT JOIN fcmadm.llamado l
    ON l.IDFacultad = a.`_idfacultad` 
    AND c.Cal_Lec_ID_Ex = l.IDLectivo 
    AND c.Cal_Lla_ID_Ex = l.IDLlamado
LEFT JOIN fcmadm.geografica g
    ON l.Lla_Geo_ID = g.Geo_ID
LEFT JOIN fcmadm.facultad f
    ON l.IDFacultad = f.IDFacultad
SET a.mesa_examen_nombre = CONCAT(
    COALESCE(f.Fac_Acron, '-1'), '_',
    COALESCE(g.Geo_Iniciales, '-1'), '_',
    COALESCE(l.nombre, '-1'), '_',
    COALESCE(l.IDLectivo, -1), '_',
    COALESCE(l.IDLlamado, -1)
)
WHERE a.`_idfacultad` = 14;

*/


 


SELECT nro_acta, nro_libro, nro_tomo, renglones_folio, anio_academico, turno_examen_nombre, mesa_examen_nombre, actividad_codigo, DATE_FORMAT(fecha, '%d/%m/%Y') AS fecha, observaciones, escala_nota, estado 
FROM `SIU-SIUM`.mig_actas_examen
where `_idfacultad`  = 1;



SELECT nro_acta, nro_libro, nro_tomo, renglones_folio, anio_academico, turno_examen_nombre, mesa_examen_nombre, actividad_codigo, DATE_FORMAT(fecha, '%d/%m/%Y') AS fecha, observaciones, escala_nota, estado 
FROM `SIU-SIUM`.mig_actas_examen
where `_idfacultad`  = 1;

update `SIU-SIUM`.mig_actas_examen set _nro_acta = nro_acta

select nro_acta,concat(nro_acta , '_' , iddocumento ,'_', idtipodoc )  from `SIU-SIUM`.mig_actas_examen

update `SIU-SIUM`.mig_actas_examen set nro_acta = concat(nro_acta , '_' , iddocumento)


UPDATE mig_actas_examen
SET nro_acta = CONCAT(SUBSTRING_INDEX(nro_libro, '_', 3), '_', anio_academico)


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
        id,  -- Asegúrate de tener una columna única (como id) para identificar las filas
        CONCAT(nro_acta, '_', 
               @contador := IF(nro_acta != @nro_acta_ant OR _idlectivo != @_idlectivo_ant OR _idllamado != @_idllamado_ant, @contador + 1, @contador)) AS nro_acta_con_contador,
        @nro_acta_ant := nro_acta,
        @_idlectivo_ant := _idlectivo,
        @_idllamado_ant := _idllamado
    FROM mig_actas_examen
    ORDER BY nro_acta, _idlectivo, _idllamado
) AS subquery
ON mig_actas_examen.id = subquery.id  -- Asegúrate de hacer la unión por la columna única (id)
SET mig_actas_examen.nro_acta = subquery.nro_acta_con_contador;

