-- FI
insert into mig_llamados_mesa (
turno_examen_nombre
,anio_academico
,llamado_nombre
,mesa_examen_nombre
,actividad_codigo
,fecha
,hora_inicio
,hora_fin
,espacio
,legajo_pre
,legajo_voc
,legajo_sup
,`_idfacultad`
,`_idlectivo`
,`_idllamado`
,`_geo_id`
,idmateria
,`_idplan`
)
SELECT
a.turno_examen_nombre  AS turno_examen_nombre,
  a.anio_academico,
  a.llamado_nombre,
      concat( a.llamado_nombre , '_',tabla_actividad.IDPlan,'_',tabla_actividad.codigo)   AS nombre,
tabla_actividad.codigo   as actividad_codigo,
tabla_actividad.fecha,
'08:00' as hora_inicio,
'22:00' as hora_fin,
null as espacio,
null as legajo_pre,
null as legajo_voc,
null as legajo_sup,
   a.`_idfacultad`  ,
a.`_idlectivo`  ,
a.`_idllamado`  ,
a.`_geo_id`  ,
tabla_actividad.IDMateria,
    tabla_actividad.idplan
FROM `SIU-SIUM`.mig_llamados a
LEFT JOIN fiadm.geografica g
    ON a.`_geo_id` = g.Geo_ID
LEFT JOIN fiadm.facultad f
    ON a.`_idfacultad` = f.IDFacultad
INNER join (
select z.IDFacultad , z.IDLectivo ,z.IDLlamado , x.codigo ,z.IDPlan,z.fecha,z.IDMateria   from fiadm.mesaexa z
inner join actividades  x
on z.IDFacultad  = x.`_idfacultad` 
and z.IDPlan  = x.`_idplan` 
and rtrim(ltrim(z.IDMateria))  = rtrim(ltrim(x.`_idmateria` ))
) as tabla_actividad on
a.`_idfacultad`  = tabla_actividad.IDFacultad 
and a.`_idlectivo`  = tabla_actividad.IDLectivo 
and a.`_idllamado`  = tabla_actividad.IDLlamado 
WHERE a._idfacultad = (select idfacultad from fiadm.facultad) 



-- fce

insert into mig_llamados_mesa (
turno_examen_nombre
,anio_academico
,llamado_nombre
,mesa_examen_nombre
,actividad_codigo
,fecha
,hora_inicio
,hora_fin
,espacio
,legajo_pre
,legajo_voc
,legajo_sup
,`_idfacultad`
,`_idlectivo`
,`_idllamado`
,`_geo_id`
,idmateria
,`_idplan`
)
SELECT
a.turno_examen_nombre  AS turno_examen_nombre,
  a.anio_academico,
  a.llamado_nombre,
      concat( a.llamado_nombre , '_',tabla_actividad.IDPlan,'_',tabla_actividad.codigo)   AS nombre,
tabla_actividad.codigo   as actividad_codigo,
tabla_actividad.fecha,
'08:00' as hora_inicio,
'22:00' as hora_fin,
null as espacio,
null as legajo_pre,
null as legajo_voc,
null as legajo_sup,
   a.`_idfacultad`  ,
a.`_idlectivo`  ,
a.`_idllamado`  ,
a.`_geo_id`  ,
tabla_actividad.IDMateria,
    tabla_actividad.idplan
FROM `SIU-SIUM`.mig_llamados a
LEFT JOIN fceadm.geografica g
    ON a.`_geo_id` = g.Geo_ID
LEFT JOIN fceadm.facultad f
    ON a.`_idfacultad` = f.IDFacultad
INNER join (
select z.IDFacultad , z.IDLectivo ,z.IDLlamado , x.codigo ,z.IDPlan,z.fecha,z.IDMateria   from fceadm.mesaexa z
inner join actividades  x
on z.IDFacultad  = x.`_idfacultad` 
and z.IDPlan  = x.`_idplan` 
and rtrim(ltrim(z.IDMateria))  = rtrim(ltrim(x.`_idmateria` ))
) as tabla_actividad on
a.`_idfacultad`  = tabla_actividad.IDFacultad 
and a.`_idlectivo`  = tabla_actividad.IDLectivo 
and a.`_idllamado`  = tabla_actividad.IDLlamado 
WHERE a._idfacultad = (select idfacultad from fceadm.facultad) 

 
-- fcjs
insert into mig_llamados_mesa (
turno_examen_nombre
,anio_academico
,llamado_nombre
,mesa_examen_nombre
,actividad_codigo
,fecha
,hora_inicio
,hora_fin
,espacio
,legajo_pre
,legajo_voc
,legajo_sup
,`_idfacultad`
,`_idlectivo`
,`_idllamado`
,`_geo_id`
,idmateria
,`_idplan`
)
SELECT
a.turno_examen_nombre  AS turno_examen_nombre,
  a.anio_academico,
  a.llamado_nombre,
      concat( a.llamado_nombre , '_',tabla_actividad.IDPlan,'_',tabla_actividad.codigo)   AS nombre,
tabla_actividad.codigo   as actividad_codigo,
tabla_actividad.fecha,
'08:00' as hora_inicio,
'22:00' as hora_fin,
null as espacio,
null as legajo_pre,
null as legajo_voc,
null as legajo_sup,
a.`_idfacultad`  ,
a.`_idlectivo`  ,
a.`_idllamado`  ,
a.`_geo_id`  ,
tabla_actividad.IDMateria,
    tabla_actividad.idplan
FROM `SIU-SIUM`.mig_llamados a
LEFT JOIN fcjsadm.geografica g
    ON a.`_geo_id` = g.Geo_ID
LEFT JOIN fcjsadm.facultad f
    ON a.`_idfacultad` = f.IDFacultad
INNER join (
            select 
            z.IDFacultad , z.Cal_Lec_ID_Ex as IDLectivo ,z.Cal_Lla_ID_Ex as IDLlamado , x.codigo ,z.IDPlan,z.fecha,m.Mat_ID_Real  as IDMateria 
            from fcjsadm.calificacion z
            inner join fcjsadm.materia m 
            on z.IDFacultad  = m.IDFacultad 
            and z.IDPlan  = m.IDPlan 
            and z.IDMateria  = m.IDMateria
            inner join actividades  x
            on z.IDFacultad  = x.`_idfacultad` 
            and z.IDPlan  = x.`_idplan` 
            and rtrim(ltrim(m.Mat_ID_Real))  = rtrim(ltrim(x.`_idmateria` ))
) as tabla_actividad on
a.`_idfacultad`  = tabla_actividad.IDFacultad 
and a.`_idlectivo`  = tabla_actividad.IDLectivo 
and a.`_idllamado`  = tabla_actividad.IDLlamado 
WHERE a._idfacultad = (select idfacultad from fcjsadm.facultad) 

 
-- Faud
insert into mig_llamados_mesa (
turno_examen_nombre
,anio_academico
,llamado_nombre
,mesa_examen_nombre
,actividad_codigo
,fecha
,hora_inicio
,hora_fin
,espacio
,legajo_pre
,legajo_voc
,legajo_sup
,`_idfacultad`
,`_idlectivo`
,`_idllamado`
,`_geo_id`
,idmateria
,`_idplan`
)
SELECT
a.turno_examen_nombre  AS turno_examen_nombre,
  a.anio_academico,
  a.llamado_nombre,
      concat( a.llamado_nombre , '_',tabla_actividad.IDPlan,'_',tabla_actividad.codigo)   AS nombre,
tabla_actividad.codigo   as actividad_codigo,
tabla_actividad.fecha,
'08:00' as hora_inicio,
'22:00' as hora_fin,
null as espacio,
null as legajo_pre,
null as legajo_voc,
null as legajo_sup,
   a.`_idfacultad`  ,
a.`_idlectivo`  ,
a.`_idllamado`  ,
a.`_geo_id`  ,
tabla_actividad.IDMateria,
    tabla_actividad.idplan
FROM `SIU-SIUM`.mig_llamados a
LEFT JOIN fauadm.geografica g
    ON a.`_geo_id` = g.Geo_ID
LEFT JOIN fauadm.facultad f
    ON a.`_idfacultad` = f.IDFacultad
INNER join (
select z.IDFacultad , z.IDLectivo ,z.IDLlamado , x.codigo ,z.IDPlan,z.fecha,z.IDMateria   from fauadm.mesaexa z
inner join actividades  x
on z.IDFacultad  = x.`_idfacultad` 
and z.IDPlan  = x.`_idplan` 
and rtrim(ltrim(z.IDMateria))  = rtrim(ltrim(x.`_idmateria` ))
) as tabla_actividad on
a.`_idfacultad`  = tabla_actividad.IDFacultad 
and a.`_idlectivo`  = tabla_actividad.IDLectivo 
and a.`_idllamado`  = tabla_actividad.IDLlamado 
WHERE a._idfacultad = (select idfacultad from fauadm.facultad) 

 
-- fcs
insert into mig_llamados_mesa (
turno_examen_nombre
,anio_academico
,llamado_nombre
,mesa_examen_nombre
,actividad_codigo
,fecha
,hora_inicio
,hora_fin
,espacio
,legajo_pre
,legajo_voc
,legajo_sup
,`_idfacultad`
,`_idlectivo`
,`_idllamado`
,`_geo_id`
,idmateria
,`_idplan`
)
SELECT
a.turno_examen_nombre  AS turno_examen_nombre,
  a.anio_academico,
  a.llamado_nombre,
      concat( a.llamado_nombre , '_',tabla_actividad.IDPlan,'_',tabla_actividad.codigo)   AS nombre,
tabla_actividad.codigo   as actividad_codigo,
tabla_actividad.fecha,
'08:00' as hora_inicio,
'22:00' as hora_fin,
null as espacio,
null as legajo_pre,
null as legajo_voc,
null as legajo_sup,
   a.`_idfacultad`  ,
a.`_idlectivo`  ,
a.`_idllamado`  ,
a.`_geo_id`  ,
tabla_actividad.IDMateria,
    tabla_actividad.idplan
FROM `SIU-SIUM`.mig_llamados a
LEFT JOIN fcsadm.geografica g
    ON a.`_geo_id` = g.Geo_ID
LEFT JOIN fcsadm.facultad f
    ON a.`_idfacultad` = f.IDFacultad
INNER join (
select z.IDFacultad , z.IDLectivo ,z.IDLlamado , x.codigo ,z.IDPlan,z.fecha,z.IDMateria   from fcsadm.mesaexa z
inner join actividades  x
on z.IDFacultad  = x.`_idfacultad` 
and z.IDPlan  = x.`_idplan` 
and rtrim(ltrim(z.IDMateria))  = rtrim(ltrim(x.`_idmateria` ))
) as tabla_actividad on
a.`_idfacultad`  = tabla_actividad.IDFacultad 
and a.`_idlectivo`  = tabla_actividad.IDLectivo 
and a.`_idllamado`  = tabla_actividad.IDLlamado 
WHERE a._idfacultad = (select idfacultad from fcsadm.facultad) 

 
-- fcm
insert into mig_llamados_mesa (
turno_examen_nombre
,anio_academico
,llamado_nombre
,mesa_examen_nombre
,actividad_codigo
,fecha
,hora_inicio
,hora_fin
,espacio
,legajo_pre
,legajo_voc
,legajo_sup
,`_idfacultad`
,`_idlectivo`
,`_idllamado`
,`_geo_id`
,idmateria
,`_idplan`
)
SELECT
a.turno_examen_nombre  AS turno_examen_nombre,
  a.anio_academico,
  a.llamado_nombre,
      concat( a.llamado_nombre , '_',tabla_actividad.IDPlan,'_',tabla_actividad.codigo)   AS nombre,
tabla_actividad.codigo   as actividad_codigo,
tabla_actividad.fecha,
'08:00' as hora_inicio,
'22:00' as hora_fin,
null as espacio,
null as legajo_pre,
null as legajo_voc,
null as legajo_sup,
   a.`_idfacultad`  ,
a.`_idlectivo`  ,
a.`_idllamado`  ,
a.`_geo_id`  ,
tabla_actividad.IDMateria,
    tabla_actividad.idplan
FROM `SIU-SIUM`.mig_llamados a
LEFT JOIN fcmadm.geografica g
    ON a.`_geo_id` = g.Geo_ID
LEFT JOIN fcmadm.facultad f
    ON a.`_idfacultad` = f.IDFacultad
left join (
select z.IDFacultad , z.IDLectivo ,z.IDLlamado , x.codigo ,z.IDPlan,z.fecha,z.IDMateria   from fcmadm.mesaexa z
inner join actividades  x
on z.IDFacultad  = x.`_idfacultad` 
and z.IDPlan  = x.`_idplan` 
and rtrim(ltrim(z.IDMateria))  = rtrim(ltrim(x.`_idmateria` ))
) as tabla_actividad on
a.`_idfacultad`  = tabla_actividad.IDFacultad 
and a.`_idlectivo`  = tabla_actividad.IDLectivo 
and a.`_idllamado`  = tabla_actividad.IDLlamado 
WHERE a._idfacultad = (select idfacultad from fcmadm.facultad) 

 

 

 /********************************** NUEVO ******************************************/

 select turno_examen_nombre, anio_academico , llamado_nombre , mesa_examen_nombre , actividad_codigo ,fecha,'08:00' as hora_inicio, '22:00' as hora_fin,null as espacio, '' as legajo_pre,  '' as legajo_voc, '' as legajo_sup
  from mig_actas_examen a where a.`_idfacultad`  =5 
and a.`_cal_equivalencia`  = 0
group by a.llamado_nombre,a.mesa_examen_nombre 
 

 -- FCJS

  select turno_examen_nombre, anio_academico , llamado_nombre , mesa_examen_nombre , actividad_codigo ,fecha,'08:00' as hora_inicio, '22:00' as hora_fin,null as espacio, '' as legajo_pre,  '' as legajo_voc, '' as legajo_sup
  from mig_actas_examen a where a.`_idfacultad`  = 3 
and a.`_cal_equivalencia`  = 0
group by a.llamado_nombre,a.mesa_examen_nombre 