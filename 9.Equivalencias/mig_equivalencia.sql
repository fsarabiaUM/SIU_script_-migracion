/******************************** EXTERNAS ********************************/

-- CREATE TEMPORARY TABLE temp_calificaciones_completas AS
-- SELECT 
--     cr.*,
-- (select Ins_Pla_ID from fceadm.inscripcion i where  i.IDDocumento = cr.IDDocumento AND i.IDTipoDoc = cr.IDTipoDoc and i.IDFacultad  = cr.IDFacultad  order by i.IDLectivo desc limit 1 ) as inscripcion_plan,
-- (select Ins_Car_ID from fceadm.inscripcion i where  i.IDDocumento = cr.IDDocumento AND i.IDTipoDoc = cr.IDTipoDoc and i.IDFacultad  = cr.IDFacultad  order by i.IDLectivo desc limit 1  ) as inscripcion_carrera,
-- (select IDLectivo from fceadm.inscripcion i where  i.IDDocumento = cr.IDDocumento AND i.IDTipoDoc = cr.IDTipoDoc and i.IDFacultad  = cr.IDFacultad   order by i.IDLectivo desc limit 1 ) as inscripcion_idlectivo ,
-- (select Pas_Uni_ID from fceadm.pase p left join fceadm.universidad u  on p.Pas_Uni_ID  = u.Uni_ID and p.Pas_IDFacultad  = (select idfacultad from fceadm.facultad) where  p.Pas_IDDocumento = cr.IDDocumento and p.Pas_IDTipoDoc  =cr.IDTipoDoc order by p.Pas_fecha desc limit 1  ) as Uni_ID,
-- (select Uni_Nombre from fceadm.pase p left join fceadm.universidad u  on p.Pas_Uni_ID  = u.Uni_ID and p.Pas_IDFacultad  =  (select idfacultad from fceadm.facultad) where  p.Pas_IDDocumento = cr.IDDocumento and p.Pas_IDTipoDoc  = cr.IDTipoDoc order by p.Pas_fecha desc limit 1  ) as Uni_nombre
-- FROM (
--    SELECT 
--         s.*,
--         a.PEq_FechaOriginal,
--         a.Peq_CalifOriginal,
--         a.PEq_LibroOriginal,
--         a.PEq_FolioOriginal,
--         a.PEq_Pla_ID,
--         a.PEq_Per_ID,
--         a.PEq_Doc_ID,
--         a.PEq_Mat_ID,
--         a.PEq_Fecha
--     FROM fceadm.paseequivalencia a
--     INNER JOIN fceadm.calificacion s 
--         ON a.PEq_Per_ID = s.IDDocumento
--         AND a.PEq_Doc_ID = s.IDTipoDoc
--         AND a.PEq_Mat_ID = s.IDMateria
--         AND a.PEq_Fecha = s.fecha
--     WHERE 
--         a.PEq_Fac_ID = 5 
--         AND a.PEq_Pla_ID = 3
--         AND s.IDFacultad = 5 
--         AND s.IDPlan = 3
-- ) AS cr
 

-- ALTER TABLE temp_calificaciones_completas ADD INDEX idx_id (id);
-- ALTER TABLE temp_calificaciones_completas ADD INDEX idx_fecha (fecha);
-- ALTER TABLE temp_calificaciones_completas ADD INDEX idx_documento (IDDocumento, IDTipoDoc);

-- SELECT COUNT(*) AS total_registros FROM temp_calificaciones_completas;
-- select  * from temp_calificaciones_completas;
-- select * from fceadm.lectivo;


-- select 
-- 		COALESCE((select id_siu from `SIU-SIUM`.documento where documento.id_sium = calificacion_raiz.IDTipoDoc) ,-100) as idtipodocumento_siu,
-- 		calificacion_raiz.IDDocumento ,
-- 		COALESCE((
-- select carrera_siu from `SIU-SIUM`.propuesta where ltrim(rtrim(codigo_plan_0)) = ltrim(rtrim(
--  SUBSTRING_INDEX(
--         (SELECT codigo FROM `SIU-SIUM`.actividades 
--          WHERE actividades._idfacultad = calificacion_raiz.idfacultad 
--          AND actividades._idplan = calificacion_raiz.idplan 
--        	 and actividades.`_idcarrera` = calificacion_raiz.inscripcion_carrera
--          AND actividades._idmateria = calificacion_raiz.idmateria LIMIT 1), 
--         '-', 
--         1
--     )
--    )) limit 1 ) ,-100) as propuesta,
-- 	COALESCE( ( 
--     select plan_siu from `SIU-SIUM`.propuesta where ltrim(rtrim(codigo_plan_0)) = ltrim(rtrim(
--  SUBSTRING_INDEX(
--         (SELECT codigo FROM `SIU-SIUM`.actividades 
--          WHERE actividades._idfacultad = calificacion_raiz.idfacultad 
--          AND actividades._idplan = calificacion_raiz.idplan 
--          and actividades.`_idcarrera` = calificacion_raiz.inscripcion_carrera
--          AND actividades._idmateria = calificacion_raiz.idmateria LIMIT 1), 
--         '-', 
--         1
--     )
--      )) limit 1) ,-100) as plan_version,
--      calificacion_raiz.fecha as fecha_tramite,
--      6 as origen,
--      '' as documento_numero,
--      '' as documento_fecha,
--      '' as documento_tipo,
--      '' as institucion,
--      '' as responsable_academica,  
--      '' as convenio,
--      '' as propuesta_origen,
--      '' as plan_origen,
--      '' as observaciones,
--      a.codigo as elemento,
--      10  as instancia, -- 10 = Equivalencia total
--      calificacion_raiz.fecha as fecha_otorgada,
--      '-100' as  escala_nota,
--      calificacion_raiz.calif as nota ,
--      'A' as resultado, -- A (Aprobado) / R (Desaprobado)
--      '' as fecha_vigencia,
--      '' as temas_a_rendir,
--      'Materia externa S/N' as actividad_ext, -- Equivalencias externas (origen = 4/5/6)
--      PEq_FechaOriginal as fecha_ext, -- Equivalencias externas (origen = 4/5/6)
--      Peq_CalifOriginal as nota_ext, -- Equivalencias externas (origen = 4/5/6)
--      Peq_LibroOriginal as libro_ext, -- Equivalencias externas (origen = 4/5/6)
--      concat(Peq_LibroOriginal,'_',PEq_FolioOriginal) as acta_ext, -- Equivalencias externas (origen = 4/5/6)
--      PEq_FolioOriginal as folio_ext, -- Equivalencias externas (origen = 4/5/6)
--      '' as actividad_int,
--      '' as fecha_int,
--      '' as nota_int,
--      '' as origen_int,
--      '' as resultado_int ,
--         Uni_ID,uni_nombre
-- from  
-- 	temp_calificaciones_completas as calificacion_raiz
-- inner  join SIU_FCEADM.lectivo
-- 	on   calificacion_raiz.fecha BETWEEN lectivo.fecini AND lectivo.fecfin
-- inner join SIU_FCEADM.facultad
-- 	on
-- 	calificacion_raiz.idfacultad = facultad.idfacultad
-- inner JOIN `SIU-SIUM`.actividades a 
-- 	on
-- 	calificacion_raiz.IDFacultad = a._idfacultad
-- 	and calificacion_raiz.inscripcion_plan = a._idplan
-- 	and calificacion_raiz.inscripcion_carrera = a.`_idcarrera`
-- 	and calificacion_raiz.IDMateria = a._idmateria
-- left join SIU_FCEADM.geografica geo_raiz
-- 	on
-- 	calificacion_raiz.Cal_Geo_ID = geo_raiz.Geo_ID
-- left join SIU_FCEADM.facultad facultad_raiz
-- 	on
-- 	calificacion_raiz.idfacultad = facultad_raiz.idfacultad
-- where
-- 	SIU_FCEADM.lectivo.Lec_Reducido >= 2014
-- 	and calificacion_raiz.IDFacultad = (
-- 	select
-- 		idfacultad
-- 	from
-- 		SIU_FCEADM.facultad)
-- order by
-- 	calificacion_raiz.fecha,
-- 	calificacion_raiz.id
	
	 




-- select * from fceadm.paseequivalencia p 

-- DROP TEMPORARY TABLE IF EXISTS temp_calificaciones_completas;


-- IMPORTANTE!!!!!!!
-- Reemplazar los codigos de actividad de los elementos SGA!


-- /******************************** INTERNAS ********************************/





-- CREATE TEMPORARY TABLE temp_calificaciones_completas AS
--  SELECT 
--     cr.*,
-- (select Ins_Pla_ID from fceadm.inscripcion i where  i.IDDocumento = cr.IDDocumento AND i.IDTipoDoc = cr.IDTipoDoc and i.IDFacultad  = cr.IDFacultad  order by i.IDLectivo desc limit 1 ) as inscripcion_plan,
-- (select Ins_Car_ID from fceadm.inscripcion i where  i.IDDocumento = cr.IDDocumento AND i.IDTipoDoc = cr.IDTipoDoc and i.IDFacultad  = cr.IDFacultad  order by i.IDLectivo desc limit 1  ) as inscripcion_carrera,
-- (select IDLectivo from fceadm.inscripcion i where  i.IDDocumento = cr.IDDocumento AND i.IDTipoDoc = cr.IDTipoDoc and i.IDFacultad  = cr.IDFacultad   order by i.IDLectivo desc limit 1 ) as inscripcion_idlectivo ,
-- (select Pas_Uni_ID from fceadm.pase p left join fceadm.universidad u  on p.Pas_Uni_ID  = u.Uni_ID and p.Pas_IDFacultad  = (select idfacultad from fceadm.facultad) where  p.Pas_IDDocumento = cr.IDDocumento and p.Pas_IDTipoDoc  =cr.IDTipoDoc order by p.Pas_fecha desc limit 1  ) as Uni_ID,
-- (select Uni_Nombre from fceadm.pase p left join fceadm.universidad u  on p.Pas_Uni_ID  = u.Uni_ID and p.Pas_IDFacultad  =  (select idfacultad from fceadm.facultad) where  p.Pas_IDDocumento = cr.IDDocumento and p.Pas_IDTipoDoc  = cr.IDTipoDoc order by p.Pas_fecha desc limit 1  ) as Uni_nombre
-- FROM (
--    SELECT 
--         s.*
--     FROM  fceadm.calificacion s 
--     WHERE 
--         s.IDFacultad  = 5 
--         AND s.IDPlan = 3
--         and s.Cal_Equivalencia = 1
--         and year(s.fecha )>=2014
-- ) AS cr
 

-- -- Índices para mejorar el rendimiento de consultas posteriores
-- ALTER TABLE temp_calificaciones_completas ADD INDEX idx_id (id);
-- ALTER TABLE temp_calificaciones_completas ADD INDEX idx_fecha (fecha);
-- ALTER TABLE temp_calificaciones_completas ADD INDEX idx_documento (IDDocumento, IDTipoDoc);

-- -- Verificar los datos
-- SELECT COUNT(*) AS total_registros FROM temp_calificaciones_completas;
 
-- select  * from temp_calificaciones_completas;

-- select * from fceadm.lectivo


-- select 
-- 		COALESCE((select id_siu from `SIU-SIUM`.documento where documento.id_sium = calificacion_raiz.IDTipoDoc) ,-100) as idtipodocumento_siu,
-- 		calificacion_raiz.IDDocumento ,
-- 		COALESCE((
-- select carrera_siu from `SIU-SIUM`.propuesta where ltrim(rtrim(codigo_plan_0)) = ltrim(rtrim(
--  SUBSTRING_INDEX(
--         (SELECT codigo FROM `SIU-SIUM`.actividades 
--          WHERE actividades._idfacultad = calificacion_raiz.idfacultad 
--          AND actividades._idplan = calificacion_raiz.idplan 
--        	 and actividades.`_idcarrera` = calificacion_raiz.inscripcion_carrera
--          AND actividades._idmateria = calificacion_raiz.idmateria LIMIT 1), 
--         '-', 
--         1
--     )
--    )) limit 1 ) ,-100) as propuesta,
-- 	COALESCE( ( 
--     select plan_siu from `SIU-SIUM`.propuesta where ltrim(rtrim(codigo_plan_0)) = ltrim(rtrim(
--  SUBSTRING_INDEX(
--         (SELECT codigo FROM `SIU-SIUM`.actividades 
--          WHERE actividades._idfacultad = calificacion_raiz.idfacultad 
--          AND actividades._idplan = calificacion_raiz.idplan 
--          and actividades.`_idcarrera` = calificacion_raiz.inscripcion_carrera
--          AND actividades._idmateria = calificacion_raiz.idmateria LIMIT 1), 
--         '-', 
--         1
--     )
--      )) limit 1) ,-100) as plan_version,
--      calificacion_raiz.fecha as fecha_tramite,
--      1 as origen,
--      '' as documento_numero,
--      '' as documento_fecha,
--      '' as documento_tipo,
--      '' as institucion,
--      '' as responsable_academica,  
--      '' as convenio,
--      '' as propuesta_origen,
--      '' as plan_origen,
--      concat('Libro:',calificacion_raiz.libro,'-Folio:', calificacion_raiz.folio) as observaciones,
--      a.codigo as elemento,
--      10  as instancia, -- 10 = Equivalencia total
--      calificacion_raiz.fecha as fecha_otorgada,
--      '-100' as  escala_nota,
--      calificacion_raiz.calif as nota ,
--      'A' as resultado, -- A (Aprobado) / R (Desaprobado)
--      '' as fecha_vigencia,
--      '' as temas_a_rendir,
--      '' as actividad_ext,  
--      '' as fecha_ext,  
--      '' as nota_ext, 
--      '' as libro_ext, 
--      '' as acta_ext, 
--      '' as folio_ext,  
--      '' as actividad_int, -- Equivalencias internas (origen = 1 / 2 / 3 /4)
--      '' as fecha_int, -- Equivalencias internas (origen = 1 / 2 / 3 /4)
--      '' as nota_int, -- Equivalencias internas (origen = 1 / 2 / 3 /4)
--      '' as origen_int, -- Equivalencias internas (origen = 1 / 2 / 3 /4)
--      '' as resultado_int -- Equivalencias internas (origen = 1 / 2 / 3 /4)
--       , Uni_ID,uni_nombre
-- from  
-- 	temp_calificaciones_completas as calificacion_raiz
-- inner  join SIU_FCEADM.lectivo
-- 	on   calificacion_raiz.fecha BETWEEN lectivo.fecini AND lectivo.fecfin
-- inner join SIU_FCEADM.facultad
-- 	on
-- 	calificacion_raiz.idfacultad = facultad.idfacultad
-- inner JOIN `SIU-SIUM`.actividades a 
-- 	on
-- 	calificacion_raiz.IDFacultad = a._idfacultad
-- 	and calificacion_raiz.inscripcion_plan = a._idplan
-- 	and calificacion_raiz.inscripcion_carrera = a.`_idcarrera`
-- 	and calificacion_raiz.IDMateria = a._idmateria
-- left join SIU_FCEADM.geografica geo_raiz
-- 	on
-- 	calificacion_raiz.Cal_Geo_ID = geo_raiz.Geo_ID
-- left join SIU_FCEADM.facultad facultad_raiz
-- 	on
-- 	calificacion_raiz.idfacultad = facultad_raiz.idfacultad
-- where
-- 	SIU_FCEADM.lectivo.Lec_Reducido >= 2014
-- 	and calificacion_raiz.IDFacultad = (
-- 	select
-- 		idfacultad
-- 	from
-- 		SIU_FCEADM.facultad)
-- order by
-- 	calificacion_raiz.fecha,
-- 	calificacion_raiz.id;

-- DROP TEMPORARY TABLE IF EXISTS temp_calificaciones_completas;




































-- delete from mig_equivalencia 
-- where _idfacultad  = 1
-- and elemento  = -100

--  -- Paso 1: Hacer backup (IMPORTANTE)

-- -- Paso 2: Crear tabla temporal con ranking
-- CREATE TEMPORARY TABLE temp_ranking AS
-- SELECT 
--     _id,
--     @row_number := CASE 
--         WHEN @tipo_doc = tipo_documento AND @nro_doc = nro_documento AND @elem = elemento 
--         THEN @row_number + 1 
--         ELSE 1 
--     END AS row_num,
--     @tipo_doc := tipo_documento,
--     @nro_doc := nro_documento,
--     @elem := elemento
-- FROM mig_equivalencia 
-- CROSS JOIN (SELECT @tipo_doc := '', @nro_doc := '', @elem := '', @row_number := 0) r
-- WHERE _idfacultad = 1
-- ORDER BY tipo_documento, nro_documento, elemento, origen, instancia, fecha_otorgada;

-- -- Paso 3: Eliminar los registros que no son la primera ocurrencia
-- DELETE a 
-- FROM mig_equivalencia a
-- INNER JOIN temp_ranking tr ON a._id = tr._id
-- WHERE a._idfacultad = 1 
-- AND tr.row_num > 1;

-- -- Paso 4: Limpiar tabla temporal
-- DROP TEMPORARY TABLE temp_ranking;





   SELECT
    tipo_documento,        -- 1
    nro_documento,         -- 2
    propuesta_alumno,      -- 3
    plan_version,          -- 4
    DATE_FORMAT(fecha_tramite, '%d/%m/%Y') as fecha_tramite,         -- 5
    origen,                -- 6
    documento_numero,      -- 7
    DATE_FORMAT(documento_fecha, '%d/%m/%Y') as documento_fecha,       -- 8
    documento_tipo,        -- 9
    institucion,           -- 10
    '' AS responsable_academica, -- 11
    convenio,              -- 12
    propuesta_origen,      -- 13
    plan_origen,           -- 14
    observaciones,         -- 15
    elemento,              -- 16
    instancia,             -- 17
    DATE_FORMAT(fecha_otorgada, '%d/%m/%Y') as fecha_otorgada,        -- 18
    escala_nota,           -- 19
    nota,                  -- 20
    resultado,             -- 21
    DATE_FORMAT(fecha_vigencia, '%d/%m/%Y') as fecha_vigencia ,        -- 22
    temas_a_rendir,        -- 23
    actividad_ext,         -- 24
    '' as  fecha_ext,             -- 25
    nota_ext,              -- 26
    libro_ext,             -- 27
    acta_ext,              -- 28
    '' as folio_ext,             -- 29
    actividad_ext2,        -- 30
    fecha_ext2,            -- 31
    nota_ext2,             -- 32
    libro_ext2,            -- 33
    acta_ext2,             -- 34
    folio_ext2,            -- 35
    actividad_ext3,        -- 36
    fecha_ext3,            -- 37
    nota_ext3,             -- 38
    libro_ext3,            -- 39
    acta_ext3,             -- 40
    folio_ext3,            -- 41
    actividad_int,         -- 42
    DATE_FORMAT(fecha_int, '%d/%m/%Y') as fecha_int,             -- 43
    nota_int,              -- 44
      origen_int,            -- 45
    resultado_int,         -- 46
    actividad_int2,        -- 47
    fecha_int2,            -- 48
    nota_int2,             -- 49
    origen_int2,           -- 50
    resultado_int2,        -- 51
    actividad_int3,        -- 52
    fecha_int3,            -- 53
    nota_int3,             -- 54
    origen_int3,           -- 55
    resultado_int3,        -- 56
    _id,
    es_externa,
    calificacion_id
FROM mig_equivalencia a
where a._idfacultad  = 1
and a.origen  = 1
and propuesta_alumno <> -100
union 
SELECT
    tipo_documento,        -- 1
    nro_documento,         -- 2
    propuesta_alumno,      -- 3
    plan_version,          -- 4
    DATE_FORMAT(fecha_tramite, '%d/%m/%Y') as fecha_tramite,         -- 5
    origen,                -- 6
    documento_numero,      -- 7
    DATE_FORMAT(documento_fecha, '%d/%m/%Y') as documento_fecha,       -- 8
    documento_tipo,        -- 9
    institucion,           -- 10
    '' AS  responsable_academica, -- 11
    convenio,              -- 12
    propuesta_origen,      -- 13
    plan_origen,           -- 14
    observaciones,         -- 15
    elemento,              -- 16
    instancia,             -- 17
    DATE_FORMAT(fecha_otorgada, '%d/%m/%Y') as fecha_otorgada,        -- 18
    escala_nota,           -- 19
    nota,                  -- 20
    resultado,             -- 21
    DATE_FORMAT(fecha_vigencia, '%d/%m/%Y') as fecha_vigencia ,        -- 22
    temas_a_rendir,        -- 23
    actividad_ext,         -- 24
    DATE_FORMAT(  fecha_ext, '%d/%m/%Y') as fecha_ext,             -- 25
    nota_ext,              -- 26
    libro_ext,             -- 27
    acta_ext,              -- 28
    '' as folio_ext,             -- 29
    actividad_ext2,        -- 30
    fecha_ext2,            -- 31
    nota_ext2,             -- 32
    libro_ext2,            -- 33
    acta_ext2,             -- 34
    folio_ext2,            -- 35
    actividad_ext3,        -- 36
    fecha_ext3,            -- 37
    nota_ext3,             -- 38
    libro_ext3,            -- 39
    acta_ext3,             -- 40
    folio_ext3,            -- 41
    actividad_int,         -- 42
    DATE_FORMAT(fecha_int, '%d/%m/%Y') as fecha_int,             -- 43
    nota_int,              -- 44
      origen_int,            -- 45
    resultado_int,         -- 46
    actividad_int2,        -- 47
    fecha_int2,            -- 48
    nota_int2,             -- 49
    origen_int2,           -- 50
    resultado_int2,        -- 51
    actividad_int3,        -- 52
    fecha_int3,            -- 53
    nota_int3,             -- 54
    origen_int3,           -- 55
    resultado_int3,        -- 56
    _id,
    es_externa,
    calificacion_id
FROM mig_equivalencia a
where a._idfacultad  = 1
and a.origen  = 6
and propuesta_alumno <> -100



 