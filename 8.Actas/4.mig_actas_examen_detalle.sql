 


--  FI
-- UPDATE mig_actas_examen_detalle 
-- INNER JOIN fiadm.calificacion  ON mig_actas_examen_detalle.`_calificacion_id` = calificacion.id
-- LEFT JOIN `SIU-SIUM`.escala_notas ON escala_notas.`_idfacultad` = 1
--     AND escala_notas.escala_nota = 138  
--     AND RTRIM(LTRIM(calificacion.calif)) = RTRIM(LTRIM(escala_notas.nota))
-- SET mig_actas_examen_detalle.resultado = escala_notas.escala_nota_resultado,
-- 	mig_actas_examen_detalle.nota  = escala_notas.nota 
-- WHERE mig_actas_examen_detalle.`_idfacultad` = 1
--     AND mig_actas_examen_detalle.fecha <='2012-09-14';

   
-- UPDATE mig_actas_examen_detalle 
-- INNER JOIN fiadm.calificacion  ON mig_actas_examen_detalle.`_calificacion_id` = calificacion.id
-- LEFT JOIN `SIU-SIUM`.escala_notas ON escala_notas.`_idfacultad` = 1
--     AND escala_notas.escala_nota = 108 
--     AND RTRIM(LTRIM(calificacion.calif)) = RTRIM(LTRIM(escala_notas.nota))
-- SET mig_actas_examen_detalle.resultado = escala_notas.escala_nota_resultado,
-- 	mig_actas_examen_detalle.nota  = escala_notas.nota 
-- WHERE mig_actas_examen_detalle.`_idfacultad` = 1
--     AND mig_actas_examen_detalle.fecha >='2012-09-15';
-- -- **************************************************************************************************

 
-- -- FCE
-- UPDATE mig_actas_examen_detalle 
-- INNER JOIN fceadm.calificacion  
--     ON mig_actas_examen_detalle.`_calificacion_id` = calificacion.id
-- LEFT JOIN `SIU-SIUM`.escala_notas 
--     ON escala_notas.`_idfacultad` = 5
--     AND escala_notas.escala_nota = 115
--     AND RTRIM(LTRIM(calificacion.calif)) = RTRIM(LTRIM(escala_notas.nota))
-- SET mig_actas_examen_detalle.resultado = escala_notas.escala_nota_resultado,
--     mig_actas_examen_detalle._nota = escala_notas.nota
-- WHERE mig_actas_examen_detalle.`_idfacultad` = 5
--     AND mig_actas_examen_detalle._nota <> escala_notas.nota;



-- UPDATE mig_actas_examen_detalle 
-- INNER JOIN fceadm.calificacion  ON mig_actas_examen_detalle.`_calificacion_id` = calificacion.id
-- LEFT JOIN `SIU-SIUM`.escala_notas ON escala_notas.`_idfacultad` = 5
--     AND escala_notas.escala_nota = 115
--     AND RTRIM(LTRIM(calificacion.calif)) = RTRIM(LTRIM(escala_notas.nota))
-- SET mig_actas_examen_detalle.resultado = escala_notas.escala_nota_resultado,
-- 	mig_actas_examen_detalle._nota  = escala_notas.nota 
-- WHERE mig_actas_examen_detalle.`_idfacultad` = 5
--     AND mig_actas_examen_detalle.fecha <'2014-10-30';

   
-- UPDATE mig_actas_examen_detalle 
-- INNER JOIN fceadm.calificacion  ON mig_actas_examen_detalle.`_calificacion_id` = calificacion.id
-- LEFT JOIN `SIU-SIUM`.escala_notas ON escala_notas.`_idfacultad` = 5
--     AND escala_notas.escala_nota = 116
--     AND RTRIM(LTRIM(calificacion.calif)) = RTRIM(LTRIM(escala_notas.nota))
-- SET mig_actas_examen_detalle.resultado = escala_notas.escala_nota_resultado,
-- 	mig_actas_examen_detalle._nota  = escala_notas.nota 
-- WHERE mig_actas_examen_detalle.`_idfacultad` = 5
--     AND mig_actas_examen_detalle.fecha >='2014-10-30';

-- -- **************************************************************************************************
   
-- -- FAUD
-- UPDATE mig_actas_examen_detalle 
-- INNER JOIN fauadm.calificacion  ON mig_actas_examen_detalle.`_calificacion_id` = calificacion.id
-- LEFT JOIN `SIU-SIUM`.escala_notas ON escala_notas.`_idfacultad` = 2
--     AND escala_notas.escala_nota = 117
--     AND RTRIM(LTRIM(calificacion.calif)) = RTRIM(LTRIM(escala_notas.nota))
-- SET mig_actas_examen_detalle.resultado = escala_notas.escala_nota_resultado,
-- 	mig_actas_examen_detalle.nota  = escala_notas.nota 
-- WHERE mig_actas_examen_detalle.`_idfacultad` = 2
 
-- -- **************************************************************************************************

-- -- FCM
-- UPDATE mig_actas_examen_detalle 
-- INNER JOIN fcmadm.calificacion  ON mig_actas_examen_detalle.`_calificacion_id` = calificacion.id
-- LEFT JOIN `SIU-SIUM`.escala_notas ON escala_notas.`_idfacultad` = 14
--     AND escala_notas.escala_nota = 120
--     AND RTRIM(LTRIM(calificacion.calif)) = RTRIM(LTRIM(escala_notas.nota))
-- SET mig_actas_examen_detalle.resultado = escala_notas.escala_nota_resultado,
-- 	mig_actas_examen_detalle.nota  = escala_notas.nota 
-- WHERE mig_actas_examen_detalle.`_idfacultad` = 14
--     AND mig_actas_examen_detalle.fecha <='2012-03-31';

 
-- UPDATE mig_actas_examen_detalle 
-- INNER JOIN fcmadm.calificacion  ON mig_actas_examen_detalle.`_calificacion_id` = calificacion.id
-- LEFT JOIN `SIU-SIUM`.escala_notas ON escala_notas.`_idfacultad` = 14
--     AND escala_notas.escala_nota = 121
--     AND RTRIM(LTRIM(calificacion.calif)) = RTRIM(LTRIM(escala_notas.nota))
-- SET mig_actas_examen_detalle.resultado = escala_notas.escala_nota_resultado,
-- 	mig_actas_examen_detalle.nota  = escala_notas.nota 
-- WHERE mig_actas_examen_detalle.`_idfacultad` = 14
--     AND mig_actas_examen_detalle.fecha >='2012-04-01';

-- -- **************************************************************************************************
-- -- FCS
-- UPDATE mig_actas_examen_detalle 
-- INNER JOIN fcsadm.calificacion  ON mig_actas_examen_detalle.`_calificacion_id` = calificacion.id
-- LEFT JOIN `SIU-SIUM`.escala_notas ON escala_notas.`_idfacultad` = 4 
--     AND escala_notas.escala_nota = 122
--     AND RTRIM(LTRIM(calificacion.calif)) = RTRIM(LTRIM(escala_notas.nota))
-- SET mig_actas_examen_detalle.resultado = escala_notas.escala_nota_resultado,
-- 	mig_actas_examen_detalle.nota  = escala_notas.nota 
-- WHERE mig_actas_examen_detalle.`_idfacultad` =  4 
--     AND mig_actas_examen_detalle.fecha <='2012-03-31';

   
-- UPDATE mig_actas_examen_detalle 
-- 	INNER JOIN fcsadm.calificacion  ON mig_actas_examen_detalle.`_calificacion_id` = calificacion.id
-- 	LEFT JOIN `SIU-SIUM`.escala_notas ON escala_notas.`_idfacultad` = 4 
--     AND escala_notas.escala_nota = 123
--     AND RTRIM(LTRIM(calificacion.calif)) = RTRIM(LTRIM(escala_notas.nota))
-- SET mig_actas_examen_detalle.resultado = escala_notas.escala_nota_resultado,
-- 	mig_actas_examen_detalle.nota  = escala_notas.nota 
-- WHERE mig_actas_examen_detalle.`_idfacultad` =  4 
--     AND mig_actas_examen_detalle.fecha >='2012-04-01';

-- -- **************************************************************************************************
 
-- -- FCJS
-- UPDATE mig_actas_examen_detalle 
-- INNER JOIN fcjsadm.calificacion  
--     ON mig_actas_examen_detalle.`_calificacion_id` = calificacion.id
-- LEFT JOIN `SIU-SIUM`.escala_notas 
--     ON escala_notas.`_idfacultad` = 3
--     AND escala_notas.escala_nota = 119
--     AND RTRIM(LTRIM(calificacion.calif)) = RTRIM(LTRIM(escala_notas.nota))
-- SET mig_actas_examen_detalle.resultado = escala_notas.escala_nota_resultado,
--     mig_actas_examen_detalle._nota = escala_notas.nota
-- WHERE mig_actas_examen_detalle.`_idfacultad` = 3
--     AND mig_actas_examen_detalle._nota <> escala_notas.nota;



--     UPDATE mig_actas_examen_detalle 
-- INNER JOIN fcjsadm.calificacion  
--     ON mig_actas_examen_detalle.`_calificacion_id` = calificacion.id
-- LEFT JOIN `SIU-SIUM`.escala_notas 
--     ON escala_notas.`_idfacultad` = 3
--     AND escala_notas.escala_nota = 118
--     AND RTRIM(LTRIM(calificacion.calif)) = RTRIM(LTRIM(escala_notas.nota))
-- SET mig_actas_examen_detalle.resultado = escala_notas.escala_nota_resultado,
--     mig_actas_examen_detalle._nota = escala_notas.nota
-- WHERE mig_actas_examen_detalle.`_idfacultad` = 3
--     AND mig_actas_examen_detalle._nota <> escala_notas.nota;



-- UPDATE mig_actas_examen_detalle 
-- INNER JOIN fcjsadm.calificacion  ON mig_actas_examen_detalle.`_calificacion_id` = calificacion.id
-- LEFT JOIN `SIU-SIUM`.escala_notas ON escala_notas.`_idfacultad` = 3
--     AND escala_notas.escala_nota = 119
--     AND RTRIM(LTRIM(calificacion.calif)) = RTRIM(LTRIM(escala_notas.nota))
-- SET mig_actas_examen_detalle.resultado = escala_notas.escala_nota_resultado,
--     mig_actas_examen_detalle._nota  = escala_notas.nota 
-- WHERE mig_actas_examen_detalle.`_idfacultad` = 3
--     AND mig_actas_examen_detalle.fecha <='2014-10-31';




-- UPDATE mig_actas_examen_detalle 
-- INNER JOIN fcjsadm.calificacion  ON mig_actas_examen_detalle.`_calificacion_id` = calificacion.id
-- LEFT JOIN `SIU-SIUM`.escala_notas ON escala_notas.`_idfacultad` = 3
--     AND escala_notas.escala_nota = 118
--     AND RTRIM(LTRIM(calificacion.calif)) = RTRIM(LTRIM(escala_notas.nota))
-- SET mig_actas_examen_detalle.resultado = escala_notas.escala_nota_resultado,
--     mig_actas_examen_detalle._nota  = escala_notas.nota 
-- WHERE mig_actas_examen_detalle.`_idfacultad` = 3
--     AND mig_actas_examen_detalle.fecha >='2014-11-01';

-- -- **************************************************************************************************

-- -- Modificamos los libros y folios
        
-- -- FI 
-- /*
-- SET @renglon = 0, @folio = 1, @prev_nro_libro = '';   
  
-- UPDATE mig_actas_examen_detalle AS t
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
--         mig_actas_examen_detalle
--     WHERE 
--         `_idfacultad` = 1
--     ORDER BY 
--         nro_libro, fecha, _id
-- ) AS subquery ON t._id = subquery._id
-- SET 
--     t.folio = subquery.new_folio,
--     t.reglon = subquery.new_renglon;
   
-- -- FAUD
-- SET @renglon = 0, @folio = 1, @prev_nro_libro = '';   
  
-- UPDATE mig_actas_examen_detalle AS t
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
--         mig_actas_examen_detalle
--     WHERE 
--         `_idfacultad` = 2
--     ORDER BY 
--         nro_libro, fecha, _id
-- ) AS subquery ON t._id = subquery._id
-- SET 
--     t.folio = subquery.new_folio,
--     t.reglon = subquery.new_renglon;
   
-- -- FCJS
-- SET @renglon = 0, @folio = 1, @prev_nro_libro = '';   
  
-- UPDATE mig_actas_examen_detalle AS t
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
--         mig_actas_examen_detalle
--     WHERE 
--         `_idfacultad` = 3
--     ORDER BY 
--         nro_libro, fecha, _id
-- ) AS subquery ON t._id = subquery._id
-- SET 
--     t.folio = subquery.new_folio,
--     t.reglon = subquery.new_renglon;
    
-- -- FCS
-- SET @renglon = 0, @folio = 1, @prev_nro_libro = '';   
  
-- UPDATE mig_actas_examen_detalle AS t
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
--         mig_actas_examen_detalle
--     WHERE 
--         `_idfacultad` = 4
--     ORDER BY 
--         nro_libro, fecha, _id
-- ) AS subquery ON t._id = subquery._id
-- SET 
--     t.folio = subquery.new_folio,
--     t.reglon = subquery.new_renglon;
   
-- -- FCE
-- SET @renglon = 0, @folio = 1, @prev_nro_libro = '';   
  
-- UPDATE mig_actas_examen_detalle AS t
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
--         mig_actas_examen_detalle
--     WHERE 
--         `_idfacultad` = 5
--     ORDER BY 
--         nro_libro, fecha, _id
-- ) AS subquery ON t._id = subquery._id
-- SET 
--     t.folio = subquery.new_folio,
--     t.reglon = subquery.new_renglon;
   
--  -- FCM
-- SET @renglon = 0, @folio = 1, @prev_nro_libro = '';   
  
-- UPDATE mig_actas_examen_detalle AS t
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
--         mig_actas_examen_detalle
--     WHERE 
--         `_idfacultad` = 14
--     ORDER BY 
--         nro_libro, fecha, _id
-- ) AS subquery ON t._id = subquery._id
-- SET 
--     t.folio = subquery.new_folio,
--     t.reglon = subquery.new_renglon;
   
-- */


   
--   select
-- 	mig_actas_examen_detalle.nro_acta,
-- 	mig_actas_examen_detalle.nro_libro,
-- 	mig_actas_examen_detalle.`_idtipodocumento_siu` as tipo_documento,
-- 	mig_actas_examen_detalle.`_iddocumento` as nro_documento,
-- 	mig_actas_examen_detalle.`_propuesta` as propuesta,
-- 	mig_actas_examen_detalle.`_plan_version` as plan_version,
-- 	'3' as tipo_inscripcion,
-- 	DATE_FORMAT(fecha, '%d/%m/%Y') AS fecha,
-- 	mig_actas_examen_detalle.`_folio_fisico` as folio_fisico,
-- 	mig_actas_examen_detalle.`folio` as folio,
-- 	-- mig_actas_examen_detalle.`reglon` as renglon,
--     null as renglon,
-- 	mig_actas_examen_detalle.`_nota` as nota,
-- 	mig_actas_examen_detalle.`resultado` as resultado,
-- 	mig_actas_examen_detalle.observaciones
-- from
-- 	mig_actas_examen_detalle  where `_idfacultad`  = 5 
-- and `_cal_equivalencia`  = 0





-- FCJS
select
	mig_actas_examen_detalle.nro_acta,
	mig_actas_examen_detalle.nro_libro,
	mig_actas_examen_detalle.`_idtipodocumento_siu` as tipo_documento,
	mig_actas_examen_detalle.`_iddocumento` as nro_documento,
	mig_actas_examen_detalle.`_propuesta` as propuesta,
	mig_actas_examen_detalle.`_plan_version` as plan_version,
	'3' as tipo_inscripcion,
	DATE_FORMAT(fecha, '%d/%m/%Y') AS fecha,
	mig_actas_examen_detalle.`_folio_fisico` as folio_fisico,
	mig_actas_examen_detalle.`folio` as folio,
	-- mig_actas_examen_detalle.`reglon` as renglon,
    null as renglon,
	mig_actas_examen_detalle.`_nota` as nota,
	mig_actas_examen_detalle.`resultado` as resultado,
	mig_actas_examen_detalle.observaciones,
	mig_actas_examen_detalle.nro_tomo as _nro_tomo,
	mig_actas_examen_detalle.renglones_folio as _renglones_folio,
	mig_actas_examen_detalle.anio_academico as _anio_academico,
	mig_actas_examen_detalle.turno_examen_nombre as _turno_examen_nombre,
	mig_actas_examen_detalle.mesa_examen_nombre as _mesa_examen_nombre ,
	mig_actas_examen_detalle.actividad_codigo  ,
	mig_actas_examen_detalle._escala_nota  ,
	mig_actas_examen_detalle._estado ,
	mig_actas_examen_detalle.`_idfacultad`,
	mig_actas_examen_detalle.`_calificacion_id`,
	mig_actas_examen_detalle.`_libro`,
	mig_actas_examen_detalle._id  ,
	mig_actas_examen_detalle.`_idplan`,
	mig_actas_examen_detalle.`_idmateria`,
	mig_actas_examen_detalle.`_idlectivo`,
	mig_actas_examen_detalle.`_idllamado`,
	mig_actas_examen_detalle.`_idtipodoc`,
	mig_actas_examen_detalle.`_nro_acta`,
	mig_actas_examen_detalle.`_tipo_inscripcion`,
	mig_actas_examen_detalle.`_cal_equivalencia`
from
	mig_actas_examen_detalle 
	where _idfacultad = 3
	and  mig_actas_examen_detalle.`_cal_equivalencia` = 0