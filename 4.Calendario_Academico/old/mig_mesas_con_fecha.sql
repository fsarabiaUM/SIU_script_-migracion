-- FI
insert into mig_mesas(
nombre
,turno_examen_nombre
,anio_academico
,actividad_codigo
,ubicacion
,tipo_de_mesa
,escala_nota
,observaciones
,modalidad
,`_idfacultad`
,`_idlectivo`
,`_idllamado`
,`_geo_id`
,`_fecha`
,plan
,idmateria
)
SELECT
      concat( a.llamado_nombre , '_',tabla_actividad.IDPlan,'_',tabla_actividad.codigo)   AS nombre,
   a.turno_examen_nombre  AS turno_examen_nombre,
    a.anio_academico,
    tabla_actividad.codigo   as actividad_codigo,
    (SELECT id_siu FROM `SIU-SIUM`.ubicaciones where id_sium = g.GEO_id ) as ubicacion,
    3 as tipo_de_mesa,
    '-100' as  escala_nota,
    '' as observaciones,
    'P' as modalidad,
   a.`_idfacultad`  ,
    a.`_idlectivo`  ,
    a.`_idllamado`  ,
    a.`_geo_id`  ,
    tabla_actividad.fecha ,
    tabla_actividad.idplan,
    tabla_actividad.IDMateria
FROM `SIU-SIUM`.mig_llamados a
LEFT JOIN fiadm.geografica g
    ON a.`_geo_id` = g.Geo_ID
LEFT JOIN fiadm.facultad f
    ON a.`_idfacultad` = f.IDFacultad
left join (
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
insert into mig_mesas(
nombre
,turno_examen_nombre
,anio_academico
,actividad_codigo
,ubicacion
,tipo_de_mesa
,escala_nota
,observaciones
,modalidad
,`_idfacultad`
,`_idlectivo`
,`_idllamado`
,`_geo_id`
,`_fecha`
,plan
,idmateria
)
SELECT
      concat( a.llamado_nombre , '_',tabla_actividad.IDPlan,'_',tabla_actividad.codigo)   AS nombre,
   a.turno_examen_nombre  AS turno_examen_nombre,
    a.anio_academico,
    tabla_actividad.codigo   as actividad_codigo,
    (SELECT id_siu FROM `SIU-SIUM`.ubicaciones where id_sium = g.GEO_id ) as ubicacion,
    3 as tipo_de_mesa,
    '-100' as  escala_nota,
    '' as observaciones,
    'P' as modalidad,
   a.`_idfacultad`  ,
    a.`_idlectivo`  ,
    a.`_idllamado`  ,
    a.`_geo_id`  ,
    tabla_actividad.fecha ,
    tabla_actividad.idplan,
    tabla_actividad.IDMateria
FROM `SIU-SIUM`.mig_llamados a
LEFT JOIN fceadm.geografica g
    ON a.`_geo_id` = g.Geo_ID
LEFT JOIN fceadm.facultad f
    ON a.`_idfacultad` = f.IDFacultad
inner join (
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
insert into mig_mesas(
nombre
,turno_examen_nombre
,anio_academico
,actividad_codigo
,ubicacion
,tipo_de_mesa
,escala_nota
,observaciones
,modalidad
,`_idfacultad`
,`_idlectivo`
,`_idllamado`
,`_geo_id`
,`_fecha`
,plan
,idmateria
)
SELECT
      concat( a.llamado_nombre , '_',tabla_actividad.IDPlan,'_',tabla_actividad.codigo)   AS nombre,
   a.turno_examen_nombre  AS turno_examen_nombre,
    a.anio_academico,
    tabla_actividad.codigo   as actividad_codigo,
    (SELECT id_siu FROM `SIU-SIUM`.ubicaciones where id_sium = g.GEO_id ) as ubicacion,
    3 as tipo_de_mesa,
    '-100' as  escala_nota,
    '' as observaciones,
    'P' as modalidad,
   a.`_idfacultad`  ,
    a.`_idlectivo`  ,
    a.`_idllamado`  ,
    a.`_geo_id`  ,
    tabla_actividad.fecha ,
    tabla_actividad.idplan,
    tabla_actividad.IDMateria
FROM `SIU-SIUM`.mig_llamados a
LEFT JOIN fcjsadm.geografica g
    ON a.`_geo_id` = g.Geo_ID
LEFT JOIN fcjsadm.facultad f
    ON a.`_idfacultad` = f.IDFacultad
inner join (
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
insert into mig_mesas(
nombre
,turno_examen_nombre
,anio_academico
,actividad_codigo
,ubicacion
,tipo_de_mesa
,escala_nota
,observaciones
,modalidad
,`_idfacultad`
,`_idlectivo`
,`_idllamado`
,`_geo_id`
,`_fecha`
,plan
,idmateria
)
SELECT
      concat( a.llamado_nombre , '_',tabla_actividad.IDPlan,'_',tabla_actividad.codigo)   AS nombre,
   a.turno_examen_nombre  AS turno_examen_nombre,
    a.anio_academico,
    tabla_actividad.codigo   as actividad_codigo,
    (SELECT id_siu FROM `SIU-SIUM`.ubicaciones where id_sium = g.GEO_id ) as ubicacion,
    3 as tipo_de_mesa,
    '-100' as  escala_nota,
    '' as observaciones,
    'P' as modalidad,
   a.`_idfacultad`  ,
    a.`_idlectivo`  ,
    a.`_idllamado`  ,
    a.`_geo_id`  ,
    tabla_actividad.fecha ,
    tabla_actividad.idplan,
    tabla_actividad.IDMateria
FROM `SIU-SIUM`.mig_llamados a
LEFT JOIN fauadm.geografica g
    ON a.`_geo_id` = g.Geo_ID
LEFT JOIN fauadm.facultad f
    ON a.`_idfacultad` = f.IDFacultad
left join (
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
insert into mig_mesas(
nombre
,turno_examen_nombre
,anio_academico
,actividad_codigo
,ubicacion
,tipo_de_mesa
,escala_nota
,observaciones
,modalidad
,`_idfacultad`
,`_idlectivo`
,`_idllamado`
,`_geo_id`
,`_fecha`
,plan
,idmateria
)
SELECT
      concat( a.llamado_nombre , '_',tabla_actividad.IDPlan,'_',tabla_actividad.codigo)   AS nombre,
   a.turno_examen_nombre  AS turno_examen_nombre,
    a.anio_academico,
    tabla_actividad.codigo   as actividad_codigo,
    (SELECT id_siu FROM `SIU-SIUM`.ubicaciones where id_sium = g.GEO_id ) as ubicacion,
    3 as tipo_de_mesa,
    '-100' as  escala_nota,
    '' as observaciones,
    'P' as modalidad,
   a.`_idfacultad`  ,
    a.`_idlectivo`  ,
    a.`_idllamado`  ,
    a.`_geo_id`  ,
    tabla_actividad.fecha ,
    tabla_actividad.idplan,
    tabla_actividad.IDMateria
FROM `SIU-SIUM`.mig_llamados a
LEFT JOIN fcsadm.geografica g
    ON a.`_geo_id` = g.Geo_ID
LEFT JOIN fcsadm.facultad f
    ON a.`_idfacultad` = f.IDFacultad
left join (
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
insert into mig_mesas(
nombre
,turno_examen_nombre
,anio_academico
,actividad_codigo
,ubicacion
,tipo_de_mesa
,escala_nota
,observaciones
,modalidad
,`_idfacultad`
,`_idlectivo`
,`_idllamado`
,`_geo_id`
,`_fecha`
,plan
,idmateria
)
SELECT
      concat( a.llamado_nombre , '_',tabla_actividad.IDPlan,'_',tabla_actividad.codigo)   AS nombre,
   a.turno_examen_nombre  AS turno_examen_nombre,
    a.anio_academico,
    tabla_actividad.codigo   as actividad_codigo,
    (SELECT id_siu FROM `SIU-SIUM`.ubicaciones where id_sium = g.GEO_id ) as ubicacion,
    3 as tipo_de_mesa,
    '-100' as  escala_nota,
    '' as observaciones,
    'P' as modalidad,
   a.`_idfacultad`  ,
    a.`_idlectivo`  ,
    a.`_idllamado`  ,
    a.`_geo_id`  ,
    tabla_actividad.fecha ,
    tabla_actividad.idplan,
    tabla_actividad.IDMateria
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

 

 


 
 -- Modificamos las escalas de notas
 -- FI
UPDATE `SIU-SIUM`.mig_mesas set escala_nota = 138   where mig_mesas.`_idfacultad`  = 1 and `_fecha` <='2012-09-14';
 
UPDATE `SIU-SIUM`.mig_mesas set escala_nota = 108   where mig_mesas.`_idfacultad`  = 1 and `_fecha` >='2012-09-15';

-- FCE
UPDATE `SIU-SIUM`.mig_mesas set escala_nota = 115 where mig_mesas.`_idfacultad`  = 5 and `_fecha` <='2014-10-29';
 
UPDATE `SIU-SIUM`.mig_mesas set escala_nota = 116  where mig_mesas.`_idfacultad`  = 5 and `_fecha` >='2014-10-30';

-- FAUD
UPDATE `SIU-SIUM`.mig_mesas set escala_nota = 117  where mig_mesas.`_idfacultad`  = 2;

-- FCM
UPDATE `SIU-SIUM`.mig_mesas set escala_nota = 120 where mig_mesas.`_idfacultad`  = 14 and `_fecha` <='2012-03-31';
 
UPDATE `SIU-SIUM`.mig_mesas set escala_nota = 121  where mig_mesas.`_idfacultad`  = 14 and `_fecha` >='2012-04-01';

-- FCS
UPDATE `SIU-SIUM`.mig_mesas set escala_nota = 122 where mig_mesas.`_idfacultad`  = 4 and `_fecha` <='2012-03-31';
 
UPDATE `SIU-SIUM`.mig_mesas set escala_nota = 123  where mig_mesas.`_idfacultad`  = 4 and `_fecha` >='2012-04-01';

-- FCJS
UPDATE `SIU-SIUM`.mig_mesas set escala_nota = 119 where mig_mesas.`_idfacultad`  = 3 and `_fecha` <='2014-10-31';
 
UPDATE `SIU-SIUM`.mig_mesas set escala_nota = 118  where mig_mesas.`_idfacultad`  = 3 and `_fecha` >='2014-11-01';







/*************************************************** NUEVO ***************************************************/
-- FCE
select  mesa_examen_nombre , turno_examen_nombre , anio_academico , actividad_codigo , (select u.id_siu from ubicaciones u where u.id_sium  = a.`_geo_id` ) as ubicacion, 3 as tipo_de_mesa,escala_nota ,'' as observaciones, 'P' as modalidad   from mig_actas_examen a where a.`_idfacultad`  =5 
and a.`_cal_equivalencia`  = 0
group by a.mesa_examen_nombre 




-- FCJS
select  mesa_examen_nombre as nombre , turno_examen_nombre , anio_academico , actividad_codigo ,
(select u.id_siu from ubicaciones u where u.id_sium  = a.`_geo_id` ) as ubicacion, 3 as tipo_de_mesa,  CASE 
        WHEN fecha <= '2014-10-31' THEN 119
        WHEN fecha >= '2014-11-01' THEN 118
    END AS escala_nota,'' as observaciones, 'P' as modalidad   
from mig_actas_examen a where a.`_idfacultad`  = 3
and a.`_cal_equivalencia`  = 0
group by a.mesa_examen_nombre 








select  mesa_examen_nombre as nombre , turno_examen_nombre , anio_academico , actividad_codigo ,
(select u.id_siu from ubicaciones u where u.id_sium  = a.`_geo_id` ) as ubicacion, 3 as tipo_de_mesa,   escala_nota,'' as observaciones, 'P' as modalidad   
from mig_actas_examen a where a.`_idfacultad`  = 1
and a.`_cal_equivalencia`  = 0
group by a.mesa_examen_nombre 