CREATE TABLE if not exists `SIU-SIUM`.mig_actas_examen_detalle  (
  `nro_acta` varchar(30) NOT NULL,
  `nro_libro` varchar(255) NOT NULL,
  `tipo_documento` int(11) NOT NULL,
  `nro_documento` varchar(255) NOT NULL,
  `propuesta` int(11) NOT NULL,
  `plan_version` int(11) DEFAULT NULL,
  `tipo_inscripcion` int(11) NOT NULL,
  `fecha` date DEFAULT NULL,
  `folio_fisico` int(11) DEFAULT NULL,
  `folio` int(11) DEFAULT NULL,
  `renglon` int(11) DEFAULT NULL,
  `nota` varchar(10) NOT NULL,
  `resultado` char(1) NOT NULL,
  `observaciones` varchar(255) DEFAULT NULL,
  `idfacultad` int(11) DEFAULT NULL,
  `calificacion_id` int(11) DEFAULT NULL
);

INSERT into `SIU-SIUM`.mig_actas_examen_detalle 
(nro_acta, nro_libro, tipo_documento, nro_documento, propuesta, plan_version, tipo_inscripcion, fecha, folio_fisico, folio, renglon, nota, resultado, observaciones, idfacultad, calificacion_id)

select concat('E_' ,lectivo.lec_reducido, '_', 
						(
						select codigo from `SIU-SIUM`.actividades where 
						actividades._idfacultad = calificacion_raiz.idfacultad and
						actividades._idplan = calificacion_raiz.idplan and 
						actividades._idmateria = calificacion_raiz.idmateria limit 1
						) 
) as nro_acta, 
(select concat('E_',facultad_raiz.Fac_Acron,'_',geo_raiz.Geo_Iniciales ,'_',calificacion_raiz.libro) ) as nro_libro,
 COALESCE((select id_siu from `SIU-SIUM`.documento where  documento.id_sium = calificacion_raiz.IDTipoDoc) ,-100) as tipodoc,	
calificacion_raiz.IDDocumento,
COALESCE(
(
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
   COALESCE(
    ( 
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
3 as tipo_inscripcion,
fecha,
calificacion_raiz.folio as folio_fisico,
-1 as folio,
-1 as renglon,
'' as nota,
'' as resultado,
'' as observaciones ,
calificacion_raiz.idfacultad,
calificacion_raiz.id   
from  fiadm.calificacion  as  calificacion_raiz
left join fiadm.lectivo
on calificacion_raiz.Cal_Lec_ID_Ex = lectivo.IDLectivo
inner join fiadm.facultad
on calificacion_raiz.idfacultad = facultad.idfacultad
inner JOIN `SIU-SIUM`.actividades a 
on calificacion_raiz.IDFacultad = a._idfacultad
and calificacion_raiz.IDPlan = a._idplan
and calificacion_raiz.IDMateria = a._idmateria 
left join fiadm.geografica geo_raiz
on calificacion_raiz.Cal_Geo_ID = geo_raiz.Geo_ID
left join fiadm.facultad facultad_raiz
on calificacion_raiz.idfacultad = facultad_raiz.idfacultad
where calificacion_raiz.Cal_Lec_ID_Ex >= 24
and calificacion_raiz.IDFacultad = (select idfacultad from fiadm.facultad)
 
 

UNION ALL

select concat('E_' ,lectivo.lec_reducido, '_', 
						(
						select codigo from `SIU-SIUM`.actividades where 
						actividades._idfacultad = calificacion_raiz.idfacultad and
						actividades._idplan = calificacion_raiz.idplan and 
						actividades._idmateria = calificacion_raiz.idmateria limit 1
						) 
) as nro_acta, 
(select concat('E_',facultad_raiz.Fac_Acron,'_',geo_raiz.Geo_Iniciales ,'_',calificacion_raiz.libro) ) as nro_libro,
 COALESCE((select id_siu from `SIU-SIUM`.documento where  documento.id_sium = calificacion_raiz.IDTipoDoc) ,-100) as tipodoc,		
calificacion_raiz.IDDocumento,	 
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
3 as tipo_inscripcion,
fecha,
calificacion_raiz.folio as folio_fisico,
-1 as folio,
-1 as renglon,
'' as nota,
'' as resultado,
'' as observaciones ,
calificacion_raiz.idfacultad,
calificacion_raiz.id   
from  fceadm.calificacion  as  calificacion_raiz
left join fceadm.lectivo
on calificacion_raiz.Cal_Lec_ID_Ex = lectivo.IDLectivo
inner join fceadm.facultad
on calificacion_raiz.idfacultad = facultad.idfacultad
inner JOIN `SIU-SIUM`.actividades a 
on calificacion_raiz.IDFacultad = a._idfacultad
and calificacion_raiz.IDPlan = a._idplan
and calificacion_raiz.IDMateria = a._idmateria 
left join fceadm.geografica geo_raiz
on calificacion_raiz.Cal_Geo_ID = geo_raiz.Geo_ID
left join fceadm.facultad facultad_raiz
on calificacion_raiz.idfacultad = facultad_raiz.idfacultad
where calificacion_raiz.Cal_Lec_ID_Ex >= 24
and calificacion_raiz.IDFacultad = (select idfacultad from fceadm.facultad)
 
 

 UNION ALL
 
 select concat('E_' ,lectivo.lec_reducido, '_', 
						(
						select codigo from `SIU-SIUM`.actividades where 
						actividades._idfacultad = calificacion_raiz.idfacultad and
						actividades._idplan = calificacion_raiz.idplan and 
						actividades._idmateria = calificacion_raiz.idmateria limit 1
						) 
) as nro_acta, 
(select concat('E_',facultad_raiz.Fac_Acron,'_',geo_raiz.Geo_Iniciales ,'_',calificacion_raiz.libro) ) as nro_libro,
 COALESCE((select id_siu from `SIU-SIUM`.documento where  documento.id_sium = calificacion_raiz.IDTipoDoc) ,-100) as tipodoc,		
calificacion_raiz.IDDocumento,	 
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
  COALESCE( ( 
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
3 as tipo_inscripcion,
fecha,
calificacion_raiz.folio as folio_fisico,
-1 as folio,
-1 as renglon,
'' as nota,
'' as resultado,
'' as observaciones ,
calificacion_raiz.idfacultad,
calificacion_raiz.id   
from  fcjsadm.calificacion  as  calificacion_raiz
left join fcjsadm.lectivo
on calificacion_raiz.Cal_Lec_ID_Ex = lectivo.IDLectivo
inner join fcjsadm.facultad
on calificacion_raiz.idfacultad = facultad.idfacultad
inner JOIN `SIU-SIUM`.actividades a 
on calificacion_raiz.IDFacultad = a._idfacultad
and calificacion_raiz.IDPlan = a._idplan
and calificacion_raiz.IDMateria = a._idmateria 
left join fcjsadm.geografica geo_raiz
on calificacion_raiz.Cal_Geo_ID = geo_raiz.Geo_ID
left join fcjsadm.facultad facultad_raiz
on calificacion_raiz.idfacultad = facultad_raiz.idfacultad
where calificacion_raiz.Cal_Lec_ID_Ex >= 24
and calificacion_raiz.IDFacultad = (select idfacultad from fcjsadm.facultad)
 
 
UNION ALL

select concat('E_' ,lectivo.lec_reducido, '_', 
						(
						select codigo from `SIU-SIUM`.actividades where 
						actividades._idfacultad = calificacion_raiz.idfacultad and
						actividades._idplan = calificacion_raiz.idplan and 
						actividades._idmateria = calificacion_raiz.idmateria limit 1
						) 
) as nro_acta, 
(select concat('E_',facultad_raiz.Fac_Acron,'_',geo_raiz.Geo_Iniciales ,'_',calificacion_raiz.libro) ) as nro_libro,
 COALESCE((select id_siu from `SIU-SIUM`.documento where  documento.id_sium = calificacion_raiz.IDTipoDoc) ,-100) as tipodoc,	
calificacion_raiz.IDDocumento, 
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
  COALESCE( ( 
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
3 as tipo_inscripcion,
fecha,
calificacion_raiz.folio as folio_fisico,
-1 as folio,
-1 as renglon,
'' as nota,
'' as resultado,
'' as observaciones ,
calificacion_raiz.idfacultad,
calificacion_raiz.id   
from  fauadm.calificacion  as  calificacion_raiz
left join fauadm.lectivo
on calificacion_raiz.Cal_Lec_ID_Ex = lectivo.IDLectivo
inner join fauadm.facultad
on calificacion_raiz.idfacultad = facultad.idfacultad
inner JOIN `SIU-SIUM`.actividades a 
on calificacion_raiz.IDFacultad = a._idfacultad
and calificacion_raiz.IDPlan = a._idplan
and calificacion_raiz.IDMateria = a._idmateria 
left join fauadm.geografica geo_raiz
on calificacion_raiz.Cal_Geo_ID = geo_raiz.Geo_ID
left join fauadm.facultad facultad_raiz
on calificacion_raiz.idfacultad = facultad_raiz.idfacultad
where calificacion_raiz.Cal_Lec_ID_Ex >= 24
and calificacion_raiz.IDFacultad = (select idfacultad from fauadm.facultad)
 
 
UNION ALL

select concat('E_' ,lectivo.lec_reducido, '_', 
						(
						select codigo from `SIU-SIUM`.actividades where 
						actividades._idfacultad = calificacion_raiz.idfacultad and
						actividades._idplan = calificacion_raiz.idplan and 
						actividades._idmateria = calificacion_raiz.idmateria limit 1
						) 
) as nro_acta, 
(select concat('E_',facultad_raiz.Fac_Acron,'_',geo_raiz.Geo_Iniciales ,'_',calificacion_raiz.libro) ) as nro_libro,
 COALESCE((select id_siu from `SIU-SIUM`.documento where  documento.id_sium = calificacion_raiz.IDTipoDoc) ,-100) as tipodoc,	
calificacion_raiz.IDDocumento, 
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
 COALESCE(  ( 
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
3 as tipo_inscripcion,
fecha,
calificacion_raiz.folio as folio_fisico,
-1 as folio,
-1 as renglon,
'' as nota,
'' as resultado,
'' as observaciones ,
calificacion_raiz.idfacultad,
calificacion_raiz.id   
from  fcsadm.calificacion  as  calificacion_raiz
left join fcsadm.lectivo
on calificacion_raiz.Cal_Lec_ID_Ex = lectivo.IDLectivo
inner join fcsadm.facultad
on calificacion_raiz.idfacultad = facultad.idfacultad
inner JOIN `SIU-SIUM`.actividades a 
on calificacion_raiz.IDFacultad = a._idfacultad
and calificacion_raiz.IDPlan = a._idplan
and calificacion_raiz.IDMateria = a._idmateria 
left join fcsadm.geografica geo_raiz
on calificacion_raiz.Cal_Geo_ID = geo_raiz.Geo_ID
left join fcsadm.facultad facultad_raiz
on calificacion_raiz.idfacultad = facultad_raiz.idfacultad
where calificacion_raiz.Cal_Lec_ID_Ex >= 24
and calificacion_raiz.IDFacultad = (select idfacultad from fcsadm.facultad)
 
 

UNION ALL

select concat('E_' ,lectivo.lec_reducido, '_', 
						(
						select codigo from `SIU-SIUM`.actividades where 
						actividades._idfacultad = calificacion_raiz.idfacultad and
						actividades._idplan = calificacion_raiz.idplan and 
						actividades._idmateria = calificacion_raiz.idmateria limit 1
						) 
) as nro_acta, 
(select concat('E_',facultad_raiz.Fac_Acron,'_',geo_raiz.Geo_Iniciales ,'_',calificacion_raiz.libro) ) as nro_libro,
 COALESCE((select id_siu from `SIU-SIUM`.documento where  documento.id_sium = calificacion_raiz.IDTipoDoc) ,-100) as tipodoc,		
calificacion_raiz.IDDocumento, 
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
   )) limit 1) ,-100) as plan_version,
  COALESCE( ( 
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
3 as tipo_inscripcion,
fecha,
calificacion_raiz.folio as folio_fisico,
-1 as folio,
-1 as renglon,
'' as nota,
'' as resultado,
'' as observaciones ,
calificacion_raiz.idfacultad,
calificacion_raiz.id   
from  fcmadm.calificacion  as  calificacion_raiz
left join fcmadm.lectivo
on calificacion_raiz.Cal_Lec_ID_Ex = lectivo.IDLectivo
inner join fcmadm.facultad
on calificacion_raiz.idfacultad = facultad.idfacultad
inner JOIN `SIU-SIUM`.actividades a 
on calificacion_raiz.IDFacultad = a._idfacultad
and calificacion_raiz.IDPlan = a._idplan
and calificacion_raiz.IDMateria = a._idmateria 
left join fcmadm.geografica geo_raiz
on calificacion_raiz.Cal_Geo_ID = geo_raiz.Geo_ID
left join fcmadm.facultad facultad_raiz
on calificacion_raiz.idfacultad = facultad_raiz.idfacultad
where calificacion_raiz.Cal_Lec_ID_Ex >= 24
and calificacion_raiz.IDFacultad = (select idfacultad from fcmadm.facultad);


 FI
UPDATE mig_actas_examen_detalle 
INNER JOIN fiadm.calificacion  ON mig_actas_examen_detalle.calificacion_id = calificacion.id
LEFT JOIN `SIU-SIUM`.escala_notas ON escala_notas.`_idfacultad` = 1
    AND escala_notas.escala_nota = 138  
    AND RTRIM(LTRIM(calificacion.calif)) = RTRIM(LTRIM(escala_notas.nota))
SET mig_actas_examen_detalle.resultado = escala_notas.escala_nota_resultado,
	mig_actas_examen_detalle.nota  = escala_notas.nota 
WHERE mig_actas_examen_detalle.idfacultad = 1
    AND mig_actas_examen_detalle.fecha <='2012-09-14';

   
UPDATE mig_actas_examen_detalle 
INNER JOIN fiadm.calificacion  ON mig_actas_examen_detalle.calificacion_id = calificacion.id
LEFT JOIN `SIU-SIUM`.escala_notas ON escala_notas.`_idfacultad` = 1
    AND escala_notas.escala_nota = 108 
    AND RTRIM(LTRIM(calificacion.calif)) = RTRIM(LTRIM(escala_notas.nota))
SET mig_actas_examen_detalle.resultado = escala_notas.escala_nota_resultado,
	mig_actas_examen_detalle.nota  = escala_notas.nota 
WHERE mig_actas_examen_detalle.idfacultad = 1
    AND mig_actas_examen_detalle.fecha >='2012-09-15';
-- **************************************************************************************************

 
-- FCE
UPDATE mig_actas_examen_detalle 
INNER JOIN fceadm.calificacion  ON mig_actas_examen_detalle.calificacion_id = calificacion.id
LEFT JOIN `SIU-SIUM`.escala_notas ON escala_notas.`_idfacultad` = 5
    AND escala_notas.escala_nota = 115
    AND RTRIM(LTRIM(calificacion.calif)) = RTRIM(LTRIM(escala_notas.nota))
SET mig_actas_examen_detalle.resultado = escala_notas.escala_nota_resultado,
	mig_actas_examen_detalle.nota  = escala_notas.nota 
WHERE mig_actas_examen_detalle.idfacultad = 5
    AND mig_actas_examen_detalle.fecha <='2014-10-29';

   
UPDATE mig_actas_examen_detalle 
INNER JOIN fceadm.calificacion  ON mig_actas_examen_detalle.calificacion_id = calificacion.id
LEFT JOIN `SIU-SIUM`.escala_notas ON escala_notas.`_idfacultad` = 5
    AND escala_notas.escala_nota = 116
    AND RTRIM(LTRIM(calificacion.calif)) = RTRIM(LTRIM(escala_notas.nota))
SET mig_actas_examen_detalle.resultado = escala_notas.escala_nota_resultado,
	mig_actas_examen_detalle.nota  = escala_notas.nota 
WHERE mig_actas_examen_detalle.idfacultad = 5
    AND mig_actas_examen_detalle.fecha >='2014-10-30';

-- **************************************************************************************************
   
-- FAUD
UPDATE mig_actas_examen_detalle 
INNER JOIN fauadm.calificacion  ON mig_actas_examen_detalle.calificacion_id = calificacion.id
LEFT JOIN `SIU-SIUM`.escala_notas ON escala_notas.`_idfacultad` = 2
    AND escala_notas.escala_nota = 117
    AND RTRIM(LTRIM(calificacion.calif)) = RTRIM(LTRIM(escala_notas.nota))
SET mig_actas_examen_detalle.resultado = escala_notas.escala_nota_resultado,
	mig_actas_examen_detalle.nota  = escala_notas.nota 
WHERE mig_actas_examen_detalle.idfacultad = 2
 
-- **************************************************************************************************

-- FCM
UPDATE mig_actas_examen_detalle 
INNER JOIN fcmadm.calificacion  ON mig_actas_examen_detalle.calificacion_id = calificacion.id
LEFT JOIN `SIU-SIUM`.escala_notas ON escala_notas.`_idfacultad` = 14
    AND escala_notas.escala_nota = 120
    AND RTRIM(LTRIM(calificacion.calif)) = RTRIM(LTRIM(escala_notas.nota))
SET mig_actas_examen_detalle.resultado = escala_notas.escala_nota_resultado,
	mig_actas_examen_detalle.nota  = escala_notas.nota 
WHERE mig_actas_examen_detalle.idfacultad = 14
    AND mig_actas_examen_detalle.fecha <='2012-03-31';

 
UPDATE mig_actas_examen_detalle 
INNER JOIN fcmadm.calificacion  ON mig_actas_examen_detalle.calificacion_id = calificacion.id
LEFT JOIN `SIU-SIUM`.escala_notas ON escala_notas.`_idfacultad` = 14
    AND escala_notas.escala_nota = 121
    AND RTRIM(LTRIM(calificacion.calif)) = RTRIM(LTRIM(escala_notas.nota))
SET mig_actas_examen_detalle.resultado = escala_notas.escala_nota_resultado,
	mig_actas_examen_detalle.nota  = escala_notas.nota 
WHERE mig_actas_examen_detalle.idfacultad = 14
    AND mig_actas_examen_detalle.fecha >='2012-04-01';

-- **************************************************************************************************
-- FCS
UPDATE mig_actas_examen_detalle 
INNER JOIN fcsadm.calificacion  ON mig_actas_examen_detalle.calificacion_id = calificacion.id
LEFT JOIN `SIU-SIUM`.escala_notas ON escala_notas.`_idfacultad` = 4 
    AND escala_notas.escala_nota = 122
    AND RTRIM(LTRIM(calificacion.calif)) = RTRIM(LTRIM(escala_notas.nota))
SET mig_actas_examen_detalle.resultado = escala_notas.escala_nota_resultado,
	mig_actas_examen_detalle.nota  = escala_notas.nota 
WHERE mig_actas_examen_detalle.idfacultad =  4 
    AND mig_actas_examen_detalle.fecha <='2012-03-31';

   
UPDATE mig_actas_examen_detalle 
	INNER JOIN fcsadm.calificacion  ON mig_actas_examen_detalle.calificacion_id = calificacion.id
	LEFT JOIN `SIU-SIUM`.escala_notas ON escala_notas.`_idfacultad` = 4 
    AND escala_notas.escala_nota = 123
    AND RTRIM(LTRIM(calificacion.calif)) = RTRIM(LTRIM(escala_notas.nota))
SET mig_actas_examen_detalle.resultado = escala_notas.escala_nota_resultado,
	mig_actas_examen_detalle.nota  = escala_notas.nota 
WHERE mig_actas_examen_detalle.idfacultad =  4 
    AND mig_actas_examen_detalle.fecha >='2012-04-01';

-- **************************************************************************************************
 
-- FCJS
UPDATE mig_actas_examen_detalle 
INNER JOIN fcjsadm.calificacion  ON mig_actas_examen_detalle.calificacion_id = calificacion.id
LEFT JOIN `SIU-SIUM`.escala_notas ON escala_notas.`_idfacultad` = 3 
    AND escala_notas.escala_nota = 119
    AND RTRIM(LTRIM(calificacion.calif)) = RTRIM(LTRIM(escala_notas.nota))
SET mig_actas_examen_detalle.resultado = escala_notas.escala_nota_resultado,
	mig_actas_examen_detalle.nota  = escala_notas.nota 
WHERE mig_actas_examen_detalle.idfacultad = 3 
    AND mig_actas_examen_detalle.fecha <='2014-10-31';

   
UPDATE mig_actas_examen_detalle 
INNER JOIN fcjsadm.calificacion  ON mig_actas_examen_detalle.calificacion_id = calificacion.id
LEFT JOIN `SIU-SIUM`.escala_notas ON escala_notas.`_idfacultad` = 3 
    AND escala_notas.escala_nota = 118
    AND RTRIM(LTRIM(calificacion.calif)) = RTRIM(LTRIM(escala_notas.nota))
SET mig_actas_examen_detalle.resultado = escala_notas.escala_nota_resultado,
	mig_actas_examen_detalle.nota  = escala_notas.nota 
WHERE mig_actas_examen_detalle.idfacultad = 3 
    AND mig_actas_examen_detalle.fecha >='2014-11-01';

-- **************************************************************************************************

-- Modificamos los libros y folios
        
-- FI 
SET @renglon = 0, @folio = 1, @prev_nro_libro = '';   
  
UPDATE mig_actas_examen_detalle AS t
JOIN (
    SELECT 
        id,
        nro_libro,
        @folio := IF(@prev_nro_libro = nro_libro AND @renglon = 20, @folio + 1, 
                     IF(@prev_nro_libro = nro_libro, @folio, 1)) AS new_folio,
        @renglon := IF(@prev_nro_libro = nro_libro, 
                       IF(@renglon < 20, @renglon + 1, 1), 
                       1) AS new_renglon,
        @prev_nro_libro := nro_libro
    FROM 
        mig_actas_examen_detalle
    WHERE 
        idfacultad = 1
    ORDER BY 
        nro_libro, fecha, id
) AS subquery ON t.id = subquery.id
SET 
    t.folio = subquery.new_folio,
    t.renglon = subquery.new_renglon;
   
-- FAUD
SET @renglon = 0, @folio = 1, @prev_nro_libro = '';   
  
UPDATE mig_actas_examen_detalle AS t
JOIN (
    SELECT 
        id,
        nro_libro,
        @folio := IF(@prev_nro_libro = nro_libro AND @renglon = 25, @folio + 1, 
                     IF(@prev_nro_libro = nro_libro, @folio, 1)) AS new_folio,
        @renglon := IF(@prev_nro_libro = nro_libro, 
                       IF(@renglon < 25, @renglon + 1, 1), 
                       1) AS new_renglon,
        @prev_nro_libro := nro_libro
    FROM 
        mig_actas_examen_detalle
    WHERE 
        idfacultad = 2
    ORDER BY 
        nro_libro, fecha, id
) AS subquery ON t.id = subquery.id
SET 
    t.folio = subquery.new_folio,
    t.renglon = subquery.new_renglon;
   
-- FCJS
SET @renglon = 0, @folio = 1, @prev_nro_libro = '';   
  
UPDATE mig_actas_examen_detalle AS t
JOIN (
    SELECT 
        id,
        nro_libro,
        @folio := IF(@prev_nro_libro = nro_libro AND @renglon = 25, @folio + 1, 
                     IF(@prev_nro_libro = nro_libro, @folio, 1)) AS new_folio,
        @renglon := IF(@prev_nro_libro = nro_libro, 
                       IF(@renglon < 25, @renglon + 1, 1), 
                       1) AS new_renglon,
        @prev_nro_libro := nro_libro
    FROM 
        mig_actas_examen_detalle
    WHERE 
        idfacultad = 3
    ORDER BY 
        nro_libro, fecha, id
) AS subquery ON t.id = subquery.id
SET 
    t.folio = subquery.new_folio,
    t.renglon = subquery.new_renglon;
    
-- FCS
SET @renglon = 0, @folio = 1, @prev_nro_libro = '';   
  
UPDATE mig_actas_examen_detalle AS t
JOIN (
    SELECT 
        id,
        nro_libro,
        @folio := IF(@prev_nro_libro = nro_libro AND @renglon = 25, @folio + 1, 
                     IF(@prev_nro_libro = nro_libro, @folio, 1)) AS new_folio,
        @renglon := IF(@prev_nro_libro = nro_libro, 
                       IF(@renglon < 25, @renglon + 1, 1), 
                       1) AS new_renglon,
        @prev_nro_libro := nro_libro
    FROM 
        mig_actas_examen_detalle
    WHERE 
        idfacultad = 4
    ORDER BY 
        nro_libro, fecha, id
) AS subquery ON t.id = subquery.id
SET 
    t.folio = subquery.new_folio,
    t.renglon = subquery.new_renglon;
   
-- FCE
SET @renglon = 0, @folio = 1, @prev_nro_libro = '';   
  
UPDATE mig_actas_examen_detalle AS t
JOIN (
    SELECT 
        id,
        nro_libro,
        @folio := IF(@prev_nro_libro = nro_libro AND @renglon = 25, @folio + 1, 
                     IF(@prev_nro_libro = nro_libro, @folio, 1)) AS new_folio,
        @renglon := IF(@prev_nro_libro = nro_libro, 
                       IF(@renglon < 25, @renglon + 1, 1), 
                       1) AS new_renglon,
        @prev_nro_libro := nro_libro
    FROM 
        mig_actas_examen_detalle
    WHERE 
        idfacultad = 5
    ORDER BY 
        nro_libro, fecha, id
) AS subquery ON t.id = subquery.id
SET 
    t.folio = subquery.new_folio,
    t.renglon = subquery.new_renglon;
   
 -- FCM
SET @renglon = 0, @folio = 1, @prev_nro_libro = '';   
  
UPDATE mig_actas_examen_detalle AS t
JOIN (
    SELECT 
        id,
        nro_libro,
        @folio := IF(@prev_nro_libro = nro_libro AND @renglon = 25, @folio + 1, 
                     IF(@prev_nro_libro = nro_libro, @folio, 1)) AS new_folio,
        @renglon := IF(@prev_nro_libro = nro_libro, 
                       IF(@renglon < 25, @renglon + 1, 1), 
                       1) AS new_renglon,
        @prev_nro_libro := nro_libro
    FROM 
        mig_actas_examen_detalle
    WHERE 
        idfacultad = 14
    ORDER BY 
        nro_libro, fecha, id
) AS subquery ON t.id = subquery.id
SET 
    t.folio = subquery.new_folio,
    t.renglon = subquery.new_renglon;
   