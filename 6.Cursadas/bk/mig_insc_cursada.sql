-- `SIU-SIUM`.mig_insc_cursada definition

CREATE TABLE `mig_insc_cursada` (
  `comision_nombre` varchar(100) NOT NULL,
  `anio_academico` int(11) NOT NULL,
  `periodo_lectivo_nombre` varchar(100) NOT NULL,
  `actividad_codigo` varchar(10) NOT NULL,
  `tipo_documento` smallint(6) NOT NULL,
  `nro_documento` varchar(15) NOT NULL,
  `propuesta` int(11) NOT NULL,
  `plan_version` int(11) DEFAULT NULL,
  `fecha_inscripcion` datetime NOT NULL,
  `estado` char(1) NOT NULL,
  `instancia_regular` char(1) NOT NULL,
  `instancia_promocion` char(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- FCE
select 
(select nombre from mig_comisiones m 
where m.`_idfacultad`  = a.IDFacultad 
and m.`_idplan`   = a.Ins_Pla_ID 
and m.`_idcarrera`  = a.Ins_Car_ID 
and m.actividad_codigo  = d.codigo 
and m.anio_academico  = l.Lec_Reducido 
limit 1) as comision_nombre,
l.Lec_Reducido  as anio_academico,
(select nombre from mig_periodos_lectivos z
where z.anio_academico  = l.Lec_Reducido 
and z.`_idfacultad`  = a.IDFacultad 
and z.`_idplan`  = a.Ins_Pla_ID 
and z.`_idcarrera`   = a.Ins_Car_ID 
) as periodo_lectivo_nombre,
d.codigo as actividad_codigo,
(select id_siu from `SIU-SIUM`.documento x where x.id_sium =  a.IDTipoDoc  )    as tipo_documento,
a.IDDocumento  as nro_documento,
(select p.carrera_siu  from propuesta p 
where p.idfacultad  = a.IDFacultad 
and p.id_plan  = a.Ins_Pla_ID  
and p.idcarrera  = a.Ins_Car_ID 
) as propuesta,
'' as plan_version,
a.Fecha ,
'A' as estado,
'N' as instancia_regular,
d.es_promocional ,
d.`_idfacultad` ,
d.`_idplan` ,
d.`_idcarrera` ,
d.`_idmateria` ,
a.IDLectivo,
a.IDDocumento ,
a.IDTipoDoc  ,
a.Ins_Geo_ID 
from fceadm.inscripcion a
inner join fceadm.detinscripcion s
on a.IDFacultad  = s.IDFacultad 
and a.Ins_Pla_ID  = s.IDPlan 
and a.IDDocumento  = s.IDDocumento 
and a.IDTipoDoc  = s.IDTipoDoc 
and a.IDLectivo  = s.IDLectivo 
inner join `SIU-SIUM`.actividades d
on a.IDFacultad  = d.`_idfacultad` 
and a.Ins_Pla_ID  = d.`_idplan` 
and a.Ins_Car_ID  = d.`_idcarrera` 
and s.IDMateria  = d.`_idmateria` 
inner join fceadm.lectivo l 
on a.IDLectivo  = l.IDLectivo 
where a.idlectivo = 36




-- FCJS
select 
(select nombre from mig_comisiones m 
where m.`_idfacultad`  = a.IDFacultad 
and m.`_idplan`   = a.Ins_Pla_ID 
and m.`_idcarrera`  = a.Ins_Car_ID 
and m.actividad_codigo  = d.codigo 
and m.anio_academico  = l.Lec_Reducido 
limit 1) as comision_nombre,
l.Lec_Reducido  as anio_academico,
(select nombre from mig_periodos_lectivos z
where z.anio_academico  = l.Lec_Reducido 
and z.`_idfacultad`  = a.IDFacultad 
and z.`_idplan`  = a.Ins_Pla_ID 
and z.`_idcarrera`   = a.Ins_Car_ID 
) as periodo_lectivo_nombre,
d.codigo as actividad_codigo,
(select id_siu from `SIU-SIUM`.documento x where x.id_sium =  a.IDTipoDoc  )    as tipo_documento,
a.IDDocumento  as nro_documento,
(select p.carrera_siu  from propuesta p 
where p.idfacultad  = a.IDFacultad 
and p.id_plan  = a.Ins_Pla_ID  
and p.idcarrera  = a.Ins_Car_ID 
) as propuesta,
'' as plan_version,
a.Fecha ,
'A' as estado,
'N' as instancia_regular,
d.es_promocional ,
d.`_idfacultad` ,
d.`_idplan` ,
d.`_idcarrera` ,
d.`_idmateria` ,
a.IDLectivo,
a.IDDocumento ,
a.IDTipoDoc ,
a.Ins_Geo_ID 
from fcjsadm.inscripcion a
inner join fcjsadm.detinscripcion s
on a.IDFacultad  = s.IDFacultad 
and a.Ins_Pla_ID  = s.IDPlan 
and a.IDDocumento  = s.IDDocumento 
and a.IDTipoDoc  = s.IDTipoDoc 
and a.IDLectivo  = s.IDLectivo 
inner join `SIU-SIUM`.actividades d
on a.IDFacultad  = d.`_idfacultad` 
and a.Ins_Pla_ID  = d.`_idplan` 
and a.Ins_Car_ID  = d.`_idcarrera` 
and s.IDMateria  = d.`_idmateria` 
inner join fcjsadm.lectivo l 
on a.IDLectivo  = l.IDLectivo 
where a.idlectivo = 36

-- FCM
select 
(select nombre from mig_comisiones m 
where m.`_idfacultad`  = a.IDFacultad 
and m.`_idplan`   = a.Ins_Pla_ID 
and m.`_idcarrera`  = a.Ins_Car_ID 
and m.actividad_codigo  = d.codigo 
and m.anio_academico  = l.Lec_Reducido 
limit 1) as comision_nombre,
l.Lec_Reducido  as anio_academico,
(select nombre from mig_periodos_lectivos z
where z.anio_academico  = l.Lec_Reducido 
and z.`_idfacultad`  = a.IDFacultad 
and z.`_idplan`  = a.Ins_Pla_ID 
and z.`_idcarrera`   = a.Ins_Car_ID 
) as periodo_lectivo_nombre,
d.codigo as actividad_codigo,
(select id_siu from `SIU-SIUM`.documento x where x.id_sium =  a.IDTipoDoc  )    as tipo_documento,
a.IDDocumento  as nro_documento,
(select p.carrera_siu  from propuesta p 
where p.idfacultad  = a.IDFacultad 
and p.id_plan  = a.Ins_Pla_ID  
and p.idcarrera  = a.Ins_Car_ID 
) as propuesta,
'' as plan_version,
a.Fecha ,
'A' as estado,
'N' as instancia_regular,
d.es_promocional ,
d.`_idfacultad` ,
d.`_idplan` ,
d.`_idcarrera` ,
d.`_idmateria` ,
a.IDLectivo,
a.IDDocumento ,
a.IDTipoDoc ,
a.Ins_Geo_ID 
from fcmadm.inscripcion a
inner join fcmadm.detinscripcion s
on a.IDFacultad  = s.IDFacultad 
and a.Ins_Pla_ID  = s.IDPlan 
and a.IDDocumento  = s.IDDocumento 
and a.IDTipoDoc  = s.IDTipoDoc 
and a.IDLectivo  = s.IDLectivo 
inner join `SIU-SIUM`.actividades d
on a.IDFacultad  = d.`_idfacultad` 
and a.Ins_Pla_ID  = d.`_idplan` 
and a.Ins_Car_ID  = d.`_idcarrera` 
and s.IDMateria  = d.`_idmateria` 
inner join fcmadm.lectivo l 
on a.IDLectivo  = l.IDLectivo 
where a.idlectivo = 36


select 
(select nombre from mig_comisiones m 
where m.`_idfacultad`  = a.IDFacultad 
and m.`_idplan`   = a.Ins_Pla_ID 
and m.`_idcarrera`  = a.Ins_Car_ID 
and m.actividad_codigo  = d.codigo 
and m.anio_academico  = l.Lec_Reducido 
limit 1) as comision_nombre,
l.Lec_Reducido  as anio_academico,
(select nombre from mig_periodos_lectivos z
where z.anio_academico  = l.Lec_Reducido 
and z.`_idfacultad`  = a.IDFacultad 
and z.`_idplan`  = a.Ins_Pla_ID 
and z.`_idcarrera`   = a.Ins_Car_ID 
) as periodo_lectivo_nombre,
d.codigo as actividad_codigo,
(select id_siu from `SIU-SIUM`.documento x where x.id_sium =  a.IDTipoDoc  )    as tipo_documento,
a.IDDocumento  as nro_documento,
(select p.carrera_siu  from propuesta p 
where p.idfacultad  = a.IDFacultad 
and p.id_plan  = a.Ins_Pla_ID  
and p.idcarrera  = a.Ins_Car_ID 
) as propuesta,
'' as plan_version,
a.Fecha ,
'A' as estado,
'N' as instancia_regular,
d.es_promocional ,
d.`_idfacultad` ,
d.`_idplan` ,
d.`_idcarrera` ,
d.`_idmateria` ,
a.IDLectivo,
a.IDDocumento ,
a.IDTipoDoc 
from fcjsadm.inscripcion a
inner join fcjsadm.detinscripcion s
on a.IDFacultad  = s.IDFacultad 
and a.Ins_Pla_ID  = s.IDPlan 
and a.IDDocumento  = s.IDDocumento 
and a.IDTipoDoc  = s.IDTipoDoc 
and a.IDLectivo  = s.IDLectivo 
inner join `SIU-SIUM`.actividades d
on a.IDFacultad  = d.`_idfacultad` 
and a.Ins_Pla_ID  = d.`_idplan` 
and a.Ins_Car_ID  = d.`_idcarrera` 
and s.IDMateria  = d.`_idmateria` 
inner join fcjsadm.lectivo l 
on a.IDLectivo  = l.IDLectivo 
where a.idlectivo = 35