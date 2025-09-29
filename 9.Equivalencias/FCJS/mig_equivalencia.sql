CREATE TEMPORARY TABLE temp_calificaciones_completas AS
SELECT 
    cr.*,
(select Ins_Pla_ID from fcjsadm.inscripcion i where  i.IDDocumento = cr.IDDocumento AND i.IDTipoDoc = cr.IDTipoDoc and i.IDFacultad  = cr.IDFacultad  order by i.IDLectivo desc limit 1 ) as inscripcion_plan1,
(select Ins_Car_ID from fcjsadm.inscripcion i where  i.IDDocumento = cr.IDDocumento AND i.IDTipoDoc = cr.IDTipoDoc and i.IDFacultad  = cr.IDFacultad  order by i.IDLectivo desc limit 1  ) as inscripcion_carrera1,
(select IDLectivo from fcjsadm.inscripcion i where  i.IDDocumento = cr.IDDocumento AND i.IDTipoDoc = cr.IDTipoDoc and i.IDFacultad  = cr.IDFacultad   order by i.IDLectivo desc limit 1 ) as inscripcion_idlectivo1 ,
(select Pas_Uni_ID from fcjsadm.pase p left join fcjsadm.universidad u  on p.Pas_Uni_ID  = u.Uni_ID and p.Pas_IDFacultad  = (select idfacultad from fcjsadm.facultad) where  p.Pas_IDDocumento = cr.IDDocumento and p.Pas_IDTipoDoc  =cr.IDTipoDoc order by p.Pas_fecha desc limit 1  ) as Uni_ID,
(select Uni_Nombre from fcjsadm.pase p left join fcjsadm.universidad u  on p.Pas_Uni_ID  = u.Uni_ID and p.Pas_IDFacultad  =  (select idfacultad from fcjsadm.facultad) where  p.Pas_IDDocumento = cr.IDDocumento and p.Pas_IDTipoDoc  = cr.IDTipoDoc order by p.Pas_fecha desc limit 1  ) as Uni_nombre
FROM (
   SELECT 
        s.*,
        a.PEq_FechaOriginal,
        a.Peq_CalifOriginal,
        a.PEq_LibroOriginal,
        a.PEq_FolioOriginal,
        a.PEq_Pla_ID,
        a.PEq_Per_ID,
        a.PEq_Doc_ID,
        a.PEq_Mat_ID,
        a.PEq_Fecha
    FROM fcjsadm.paseequivalencia a
    INNER JOIN SIU_FCJSADM.calificacion s 
        ON a.PEq_Per_ID = s.IDDocumento
        AND a.PEq_Doc_ID = s.IDTipoDoc
        AND a.PEq_Mat_ID = s.IDMateria
        AND a.PEq_Fecha = s.fecha
        and a.PEq_Fac_ID  = s.IDFacultad
    inner join actividades a2 
    	on s.inscripcion_plan = a2._idplan
		and s.inscripcion_carrera = a2._idcarrera
		and s.IDFacultad = a2._idfacultad
		and s.IDMateria = a2.`_idmateria`
	WHERE 
        a.PEq_Fac_ID = 3  
) AS cr
 

ALTER TABLE temp_calificaciones_completas ADD INDEX idx_id (id);
ALTER TABLE temp_calificaciones_completas ADD INDEX idx_fecha (fecha);
ALTER TABLE temp_calificaciones_completas ADD INDEX idx_documento (IDDocumento, IDTipoDoc);

SELECT COUNT(*) AS total_registros FROM temp_calificaciones_completas;
select  * from temp_calificaciones_completas;
select * from fcjsadm.lectivo;


select 
		COALESCE((select id_siu from `SIU-SIUM`.documento where documento.id_sium = calificacion_raiz.IDTipoDoc) ,-100) as idtipodocumento_siu,
		calificacion_raiz.IDDocumento ,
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
     calificacion_raiz.fecha as fecha_tramite,
     6 as origen,
     '' as documento_numero,
     '' as documento_fecha,
     '' as documento_tipo,
     '' as institucion,
     '' as responsable_academica,  
     '' as convenio,
     '' as propuesta_origen,
     '' as plan_origen,
     '' as observaciones,
     a.codigo as elemento,
     10  as instancia, -- 10 = Equivalencia total
     calificacion_raiz.fecha as fecha_otorgada,
     CASE 
        WHEN fecha <= '2014-10-31' THEN 119
        WHEN fecha >= '2014-11-01' THEN 118
    END AS escala_nota,
     calificacion_raiz.calif as nota ,
     'A' as resultado, -- A (Aprobado) / R (Desaprobado)
     '' as fecha_vigencia,
     '' as temas_a_rendir,
     'Materia externa S/N' as actividad_ext, -- Equivalencias externas (origen = 4/5/6)
     PEq_FechaOriginal as fecha_ext, -- Equivalencias externas (origen = 4/5/6)
     Peq_CalifOriginal as nota_ext, -- Equivalencias externas (origen = 4/5/6)
     Peq_LibroOriginal as libro_ext, -- Equivalencias externas (origen = 4/5/6)
     concat(Peq_LibroOriginal,'_',PEq_FolioOriginal) as acta_ext, -- Equivalencias externas (origen = 4/5/6)
     PEq_FolioOriginal as folio_ext, -- Equivalencias externas (origen = 4/5/6)
     '' as actividad_int,
     '' as fecha_int,
     '' as nota_int,
     '' as origen_int,
     '' as resultado_int ,
        Uni_ID,uni_nombre
from  
	temp_calificaciones_completas as calificacion_raiz
inner  join SIU_FCJSADM.lectivo
	on   calificacion_raiz.fecha BETWEEN lectivo.fecini AND lectivo.fecfin
inner join SIU_FCJSADM.facultad
	on
	calificacion_raiz.idfacultad = facultad.idfacultad
inner JOIN `SIU-SIUM`.actividades a 
	on
	calificacion_raiz.IDFacultad = a._idfacultad
	and calificacion_raiz.inscripcion_plan = a._idplan
	and calificacion_raiz.inscripcion_carrera = a.`_idcarrera`
	and calificacion_raiz.IDMateria = a._idmateria
left join SIU_FCJSADM.geografica geo_raiz
	on
	calificacion_raiz.Cal_Geo_ID = geo_raiz.Geo_ID
left join SIU_FCJSADM.facultad facultad_raiz
	on
	calificacion_raiz.idfacultad = facultad_raiz.idfacultad
where
	SIU_FCJSADM.lectivo.Lec_Reducido >= 2014
	and calificacion_raiz.IDFacultad = (
	select
		idfacultad
	from
		SIU_FCJSADM.facultad)
order by
	calificacion_raiz.fecha,
	calificacion_raiz.id
	
	 




select * from fcjsadm.paseequivalencia p 

DROP TEMPORARY TABLE IF EXISTS temp_calificaciones_completas;


IMPORTANTE!!!!!!!
Reemplazar los codigos de actividad de los elementos SGA!


/******************************** INTERNAS ********************************/





CREATE TEMPORARY TABLE temp_calificaciones_completas AS
SELECT 
    cr.*,
(select Ins_Pla_ID from fcjsadm.inscripcion i where  i.IDDocumento = cr.IDDocumento AND i.IDTipoDoc = cr.IDTipoDoc and i.IDFacultad  = cr.IDFacultad  order by i.IDLectivo desc limit 1 ) as inscripcion_plan1,
(select Ins_Car_ID from fcjsadm.inscripcion i where  i.IDDocumento = cr.IDDocumento AND i.IDTipoDoc = cr.IDTipoDoc and i.IDFacultad  = cr.IDFacultad  order by i.IDLectivo desc limit 1  ) as inscripcion_carrera1,
(select IDLectivo from fcjsadm.inscripcion i where  i.IDDocumento = cr.IDDocumento AND i.IDTipoDoc = cr.IDTipoDoc and i.IDFacultad  = cr.IDFacultad   order by i.IDLectivo desc limit 1 ) as inscripcion_idlectivo1 ,
(select Pas_Uni_ID from fcjsadm.pase p left join fcjsadm.universidad u  on p.Pas_Uni_ID  = u.Uni_ID and p.Pas_IDFacultad  = (select idfacultad from fcjsadm.facultad) where  p.Pas_IDDocumento = cr.IDDocumento and p.Pas_IDTipoDoc  =cr.IDTipoDoc order by p.Pas_fecha desc limit 1  ) as Uni_ID,
(select Uni_Nombre from fcjsadm.pase p left join fcjsadm.universidad u  on p.Pas_Uni_ID  = u.Uni_ID and p.Pas_IDFacultad  =  (select idfacultad from fcjsadm.facultad) where  p.Pas_IDDocumento = cr.IDDocumento and p.Pas_IDTipoDoc  = cr.IDTipoDoc order by p.Pas_fecha desc limit 1  ) as Uni_nombre
FROM (
   SELECT 
        s.*
    FROM   SIU_FCJSADM.calificacion s 
    inner join actividades a2 
    	on s.inscripcion_plan = (select Ins_Pla_ID from fcjsadm.inscripcion i where  i.IDDocumento = s.IDDocumento AND i.IDTipoDoc = s.IDTipoDoc and i.IDFacultad  = s.IDFacultad  order by i.IDLectivo desc limit 1 )
		and s.inscripcion_carrera = (select Ins_Car_ID from fcjsadm.inscripcion i where  i.IDDocumento = s.IDDocumento AND i.IDTipoDoc = s.IDTipoDoc and i.IDFacultad  = s.IDFacultad  order by i.IDLectivo desc limit 1  )
		and s.IDFacultad = a2._idfacultad
		and s.IDMateria = a2.`_idmateria`
	WHERE 
        s.IDFacultad  = 3  
         and s.Cal_Equivalencia = 1
        and year(s.fecha )>=2014
) AS cr
 

-- Índices para mejorar el rendimiento de consultas posteriores
ALTER TABLE temp_calificaciones_completas ADD INDEX idx_id (id);
ALTER TABLE temp_calificaciones_completas ADD INDEX idx_fecha (fecha);
ALTER TABLE temp_calificaciones_completas ADD INDEX idx_documento (IDDocumento, IDTipoDoc);

-- Verificar los datos
SELECT COUNT(*) AS total_registros FROM temp_calificaciones_completas;
 
select  * from temp_calificaciones_completas;

select * from fcjsadm.lectivo


select 
		COALESCE((select id_siu from `SIU-SIUM`.documento where documento.id_sium = calificacion_raiz.IDTipoDoc) ,-100) as idtipodocumento_siu,
		calificacion_raiz.IDDocumento ,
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
     calificacion_raiz.fecha as fecha_tramite,
     1 as origen,
     '' as documento_numero,
     '' as documento_fecha,
     '' as documento_tipo,
     '' as institucion,
     '' as responsable_academica,  
     '' as convenio,
     '' as propuesta_origen,
     '' as plan_origen,
     concat('Libro:',calificacion_raiz.libro,'-Folio:', calificacion_raiz.folio) as observaciones,
     a.codigo as elemento,
     10  as instancia, -- 10 = Equivalencia total
     calificacion_raiz.fecha as fecha_otorgada,
     CASE 
        WHEN fecha <= '2014-10-31' THEN 119
        WHEN fecha >= '2014-11-01' THEN 118
    END AS escala_nota,
     calificacion_raiz.calif as nota ,
     'A' as resultado, -- A (Aprobado) / R (Desaprobado)
     '' as fecha_vigencia,
     '' as temas_a_rendir,
     '' as actividad_ext,  
     '' as fecha_ext,  
     '' as nota_ext, 
     '' as libro_ext, 
     '' as acta_ext, 
     '' as folio_ext,  
     '' as actividad_int, -- Equivalencias internas (origen = 1 / 2 / 3 /4)
     '' as fecha_int, -- Equivalencias internas (origen = 1 / 2 / 3 /4)
     '' as nota_int, -- Equivalencias internas (origen = 1 / 2 / 3 /4)
     '' as origen_int, -- Equivalencias internas (origen = 1 / 2 / 3 /4)
     '' as resultado_int -- Equivalencias internas (origen = 1 / 2 / 3 /4)
      ,        Uni_ID,uni_nombre
from  
	temp_calificaciones_completas as calificacion_raiz
inner  join SIU_FCJSADM.lectivo
	on   calificacion_raiz.fecha BETWEEN lectivo.fecini AND lectivo.fecfin
inner join SIU_FCJSADM.facultad
	on
	calificacion_raiz.idfacultad = facultad.idfacultad
inner JOIN `SIU-SIUM`.actividades a 
	on
	calificacion_raiz.IDFacultad = a._idfacultad
	and calificacion_raiz.inscripcion_plan = a._idplan
	and calificacion_raiz.inscripcion_carrera = a.`_idcarrera`
	and calificacion_raiz.IDMateria = a._idmateria
left join SIU_FCJSADM.geografica geo_raiz
	on
	calificacion_raiz.Cal_Geo_ID = geo_raiz.Geo_ID
left join SIU_FCJSADM.facultad facultad_raiz
	on
	calificacion_raiz.idfacultad = facultad_raiz.idfacultad
where
	SIU_FCJSADM.lectivo.Lec_Reducido >= 2014
	and calificacion_raiz.IDFacultad = (
	select
		idfacultad
	from
		SIU_FCJSADM.facultad)
order by
	calificacion_raiz.fecha,
	calificacion_raiz.id;

    




DROP TEMPORARY TABLE IF EXISTS temp_calificaciones_completas;
