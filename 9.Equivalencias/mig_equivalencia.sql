/******************************** EXTERNAS ********************************/

CREATE TEMPORARY TABLE temp_calificaciones_completas AS
SELECT 
    cr.*,
(select Ins_Pla_ID from fceadm.inscripcion i where  i.IDDocumento = cr.IDDocumento AND i.IDTipoDoc = cr.IDTipoDoc and i.IDFacultad  = cr.IDFacultad  order by i.IDLectivo desc limit 1 ) as inscripcion_plan,
(select Ins_Car_ID from fceadm.inscripcion i where  i.IDDocumento = cr.IDDocumento AND i.IDTipoDoc = cr.IDTipoDoc and i.IDFacultad  = cr.IDFacultad  order by i.IDLectivo desc limit 1  ) as inscripcion_carrera,
(select IDLectivo from fceadm.inscripcion i where  i.IDDocumento = cr.IDDocumento AND i.IDTipoDoc = cr.IDTipoDoc and i.IDFacultad  = cr.IDFacultad   order by i.IDLectivo desc limit 1 ) as inscripcion_idlectivo ,
(select Pas_Uni_ID from fceadm.pase p left join fceadm.universidad u  on p.Pas_Uni_ID  = u.Uni_ID and p.Pas_IDFacultad  = (select idfacultad from fceadm.facultad) where  p.Pas_IDDocumento = cr.IDDocumento and p.Pas_IDTipoDoc  =cr.IDTipoDoc order by p.Pas_fecha desc limit 1  ) as Uni_ID,
(select Uni_Nombre from fceadm.pase p left join fceadm.universidad u  on p.Pas_Uni_ID  = u.Uni_ID and p.Pas_IDFacultad  =  (select idfacultad from fceadm.facultad) where  p.Pas_IDDocumento = cr.IDDocumento and p.Pas_IDTipoDoc  = cr.IDTipoDoc order by p.Pas_fecha desc limit 1  ) as Uni_nombre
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
    FROM fceadm.paseequivalencia a
    INNER JOIN fceadm.calificacion s 
        ON a.PEq_Per_ID = s.IDDocumento
        AND a.PEq_Doc_ID = s.IDTipoDoc
        AND a.PEq_Mat_ID = s.IDMateria
        AND a.PEq_Fecha = s.fecha
    WHERE 
        a.PEq_Fac_ID = 5 
        AND a.PEq_Pla_ID = 3
        AND s.IDFacultad = 5 
        AND s.IDPlan = 3
) AS cr
 

ALTER TABLE temp_calificaciones_completas ADD INDEX idx_id (id);
ALTER TABLE temp_calificaciones_completas ADD INDEX idx_fecha (fecha);
ALTER TABLE temp_calificaciones_completas ADD INDEX idx_documento (IDDocumento, IDTipoDoc);

SELECT COUNT(*) AS total_registros FROM temp_calificaciones_completas;
select  * from temp_calificaciones_completas;
select * from fceadm.lectivo;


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
     '-100' as  escala_nota,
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
inner  join SIU_FCEADM.lectivo
	on   calificacion_raiz.fecha BETWEEN lectivo.fecini AND lectivo.fecfin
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
	
	 




select * from fceadm.paseequivalencia p 

DROP TEMPORARY TABLE IF EXISTS temp_calificaciones_completas;


IMPORTANTE!!!!!!!
Reemplazar los codigos de actividad de los elementos SGA!


/******************************** INTERNAS ********************************/





CREATE TEMPORARY TABLE temp_calificaciones_completas AS
 SELECT 
    cr.*,
(select Ins_Pla_ID from fceadm.inscripcion i where  i.IDDocumento = cr.IDDocumento AND i.IDTipoDoc = cr.IDTipoDoc and i.IDFacultad  = cr.IDFacultad  order by i.IDLectivo desc limit 1 ) as inscripcion_plan,
(select Ins_Car_ID from fceadm.inscripcion i where  i.IDDocumento = cr.IDDocumento AND i.IDTipoDoc = cr.IDTipoDoc and i.IDFacultad  = cr.IDFacultad  order by i.IDLectivo desc limit 1  ) as inscripcion_carrera,
(select IDLectivo from fceadm.inscripcion i where  i.IDDocumento = cr.IDDocumento AND i.IDTipoDoc = cr.IDTipoDoc and i.IDFacultad  = cr.IDFacultad   order by i.IDLectivo desc limit 1 ) as inscripcion_idlectivo ,
(select Pas_Uni_ID from fceadm.pase p left join fceadm.universidad u  on p.Pas_Uni_ID  = u.Uni_ID and p.Pas_IDFacultad  = (select idfacultad from fceadm.facultad) where  p.Pas_IDDocumento = cr.IDDocumento and p.Pas_IDTipoDoc  =cr.IDTipoDoc order by p.Pas_fecha desc limit 1  ) as Uni_ID,
(select Uni_Nombre from fceadm.pase p left join fceadm.universidad u  on p.Pas_Uni_ID  = u.Uni_ID and p.Pas_IDFacultad  =  (select idfacultad from fceadm.facultad) where  p.Pas_IDDocumento = cr.IDDocumento and p.Pas_IDTipoDoc  = cr.IDTipoDoc order by p.Pas_fecha desc limit 1  ) as Uni_nombre
FROM (
   SELECT 
        s.*
    FROM  fceadm.calificacion s 
    WHERE 
        s.IDFacultad  = 5 
        AND s.IDPlan = 3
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

select * from fceadm.lectivo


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
     '-100' as  escala_nota,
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
      , Uni_ID,uni_nombre
from  
	temp_calificaciones_completas as calificacion_raiz
inner  join SIU_FCEADM.lectivo
	on   calificacion_raiz.fecha BETWEEN lectivo.fecini AND lectivo.fecfin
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
	calificacion_raiz.id;

DROP TEMPORARY TABLE IF EXISTS temp_calificaciones_completas;









































 SELECT 
    a.tipo_documento,
    a.nro_documento,
    a.propuesta_alumno,
    a.plan_version,
    a.fecha_tramite,
    a.origen,
    -- Campos de documento respaldatorio (NULL para internas, necesario para pase)
    CASE 
        WHEN a.origen = 6 THEN a.documento_numero  -- Pase necesita documento
        ELSE NULL 
    END as documento_numero,
    CASE 
        WHEN a.origen = 6 THEN NULLIF(a.documento_fecha, '1901-01-01')
        ELSE NULL 
    END as documento_fecha,
    CASE 
        WHEN a.origen = 6 THEN NULLIF(a.documento_tipo, -100)
        ELSE NULL 
    END as documento_tipo,
    -- Campos de institución externa (NULL para internas, necesario para pase)
    CASE 
        WHEN a.origen = 6 THEN NULLIF(a.institucion, -100)  -- Pase necesita institución
        ELSE NULL 
    END as institucion,
    CASE 
        WHEN a.origen = 6 THEN NULLIF(a.responsable_academica, -100)  -- Pase necesita responsable
        ELSE NULL 
    END as responsable_academica,
    NULL as convenio,  -- Convenio es para origen 7 específicamente
    -- Campos de propuesta/plan origen (para cambio de propuesta/plan y pase)
    CASE 
        WHEN a.origen IN (2, 3, 4, 6) THEN NULLIF(a.propuesta_origen, -100) 
        ELSE NULL 
    END as propuesta_origen,
    CASE 
        WHEN a.origen IN (2, 3, 4, 6) THEN NULLIF(a.plan_origen, -100)
        ELSE NULL 
    END as plan_origen,
    a.observaciones,
    a.elemento,
    a.instancia,
    a.fecha_otorgada,
    a.escala_nota,
    a.nota,
    a.resultado,
    -- Fecha vigencia
    NULLIF(a.fecha_vigencia, '1901-01-01') as fecha_vigencia,
    -- Campos para equivalencias parciales
    CASE WHEN a.instancia = 12 THEN a.temas_a_rendir ELSE NULL END as temas_a_rendir,
    -- Campos de actividad externa (para pase - origen 6)
    CASE 
        WHEN a.origen = 6 THEN a.actividad_ext  -- Pase necesita actividad externa
        ELSE NULL 
    END as actividad_ext,
    CASE 
        WHEN a.origen = 6 THEN NULLIF(a.fecha_ext, '1901-01-01')
        ELSE NULL 
    END as fecha_ext,
    CASE 
        WHEN a.origen = 6 THEN a.nota_ext
        ELSE NULL 
    END as nota_ext,
    CASE 
        WHEN a.origen = 6 THEN a.libro_ext
        ELSE NULL 
    END as libro_ext,
    CASE 
        WHEN a.origen = 6 THEN a.acta_ext
        ELSE NULL 
    END as acta_ext,
    CASE 
        WHEN a.origen = 6 THEN a.folio_ext
        ELSE NULL 
    END as folio_ext,
    -- Campos de actividad interna (para origen 1 - Interna Libre)
    CASE 
        WHEN a.origen = 1 THEN a.elemento  -- Para internas usar el elemento
        ELSE NULL 
    END as actividad_int,
    CASE 
        WHEN a.origen = 1 THEN COALESCE(NULLIF(a.fecha_int, '1901-01-01'), a.fecha_otorgada)
        ELSE NULL 
    END as fecha_int,
    CASE 
        WHEN a.origen = 1 THEN a.nota  -- Usar la misma nota para internas
        ELSE NULL 
    END as nota_int,
    CASE 
        WHEN a.origen = 1 THEN COALESCE(NULLIF(a.origen_int, ''), 'Examen')
        ELSE NULL 
    END as origen_int,
    CASE 
        WHEN a.origen = 1 THEN COALESCE(NULLIF(a.resultado_int, ''), a.resultado)
        ELSE NULL 
    END as resultado_int,
    -- Campos adicionales para múltiples actividades
    NULL as actividad_int2,
    NULL as fecha_int2,
    NULL as nota_int2,
    NULL as origen_int2,
    NULL as resultado_int2,
    NULL as actividad_int3,
    NULL as fecha_int3,
    NULL as nota_int3,
    NULL as origen_int3,
    NULL as resultado_int3
FROM mig_equivalencia a
WHERE a._idfacultad  = 1
AND a.origen IN (1, 6)   
   

   