delete from `SIU-SIUM`.mig_comisiones

 -- FI
 INSERT IGNORE INTO `SIU-SIUM`.mig_comisiones
(nombre, anio_academico, periodo_lectivo_nombre, actividad_codigo, turno, cupo, ubicacion, observaciones, instancia_regular, escala_nota_regular, instancia_promocion, escala_nota_promocion,id,_idfacultad,`_idplan`,`_idcarrera`,`_geo_id`,`_idmateria`)
 SELECT 
    rtrim(ltrim(concat(   rtrim(ltrim(  p.nombre )), ' ', rtrim(ltrim( c.Nombre)), '-',   rtrim(ltrim( m.nombre  ))   )))  AS nombre,
    mig_periodos_lectivos.anio_academico,
    mig_periodos_lectivos.nombre,
    a.codigo AS actividad_codigo,
    NULL AS turno,
    NULL AS cupo,
    '0' AS ubicacion, -- sede central
     rtrim(ltrim(concat(   rtrim(ltrim(  p.nombre )), ' ', rtrim(ltrim( c.Nombre)), '-',   rtrim(ltrim( m.nombre  ))   )))   AS observaciones,
    'S' AS instancia_regular,
    NULL AS escala_nota_regular,
    '' AS instancia_promocion,
    NULL AS escala_nota_promocion,
    a.id,
    a.`_idfacultad`,
    a.`_idplan`,
    a.`_idcarrera`,
    0 -- geografica raiz
    ,a.`_idmateria`
FROM actividades  a
LEFT JOIN fiadm.carrera c
    ON a.`_idfacultad` = c.IDFacultad
    AND a.`_idplan` = c.IDPlan
    AND a.`_idcarrera` = c.IDCarrera
INNER JOIN fiadm.plan p
    ON a.`_idfacultad` = p.IDFacultad
    AND a.`_idplan` = p.IDPlan
INNER JOIN mig_periodos_lectivos
    ON a.`_idfacultad` = mig_periodos_lectivos._idfacultad
    AND a.`_idplan` = mig_periodos_lectivos._idplan
    AND a.`_idcarrera` = mig_periodos_lectivos._idcarrera
INNER JOIN (
    SELECT IDFacultad, IDPlan, Mat_ID_Real, nombre
    FROM fiadm.materia
    WHERE CHAR_LENGTH(nombre) = (
        SELECT MIN(CHAR_LENGTH(nombre))
        FROM fiadm.materia AS m2
        WHERE m2.IDFacultad = fiadm.materia.IDFacultad
          AND m2.IDPlan = fiadm.materia.IDPlan
          AND m2.Mat_ID_Real = fiadm.materia.Mat_ID_Real
    )
) m
    ON a.`_idfacultad` = m.IDFacultad
    AND a.`_idplan` = m.IDPlan
    AND a.`_idmateria` = m.Mat_ID_Real
WHERE a.`_idfacultad` = (SELECT idfacultad FROM fiadm.facultad); 


 -- FCE
    INSERT IGNORE INTO `SIU-SIUM`.mig_comisiones
(nombre, anio_academico, periodo_lectivo_nombre, actividad_codigo, turno, cupo, ubicacion, observaciones, instancia_regular, escala_nota_regular, instancia_promocion, escala_nota_promocion,id,_idfacultad,`_idplan`,`_idcarrera`,`_geo_id`,`_idmateria`)
 SELECT 
    rtrim(ltrim(concat(   rtrim(ltrim(  p.nombre )), ' ', rtrim(ltrim( c.Nombre)), '-',   rtrim(ltrim( m.nombre  ))   )))  AS nombre,
    mig_periodos_lectivos.anio_academico,
    mig_periodos_lectivos.nombre,
    a.codigo AS actividad_codigo,
    NULL AS turno,
    NULL AS cupo,
    '0' AS ubicacion, -- sede central
     rtrim(ltrim(concat(   rtrim(ltrim(  p.nombre )), ' ', rtrim(ltrim( c.Nombre)), '-',   rtrim(ltrim( m.nombre  ))   )))   AS observaciones,
    'S' AS instancia_regular,
    NULL AS escala_nota_regular,
    '' AS instancia_promocion,
    NULL AS escala_nota_promocion,
    a.id,
    a.`_idfacultad`,
    a.`_idplan`,
    a.`_idcarrera`,
    0 -- geografica raiz
    ,a.`_idmateria`
FROM actividades  a
LEFT JOIN fceadm.carrera c
    ON a.`_idfacultad` = c.IDFacultad
    AND a.`_idplan` = c.IDPlan
    AND a.`_idcarrera` = c.IDCarrera
INNER JOIN fceadm.plan p
    ON a.`_idfacultad` = p.IDFacultad
    AND a.`_idplan` = p.IDPlan
INNER JOIN mig_periodos_lectivos
    ON a.`_idfacultad` = mig_periodos_lectivos._idfacultad
    AND a.`_idplan` = mig_periodos_lectivos._idplan
    AND a.`_idcarrera` = mig_periodos_lectivos._idcarrera
INNER JOIN (
    SELECT IDFacultad, IDPlan, Mat_ID_Real, nombre
    FROM fceadm.materia
    WHERE CHAR_LENGTH(nombre) = (
        SELECT MIN(CHAR_LENGTH(nombre))
        FROM fceadm.materia AS m2
        WHERE m2.IDFacultad = fceadm.materia.IDFacultad
          AND m2.IDPlan = fceadm.materia.IDPlan
          AND m2.Mat_ID_Real = fceadm.materia.Mat_ID_Real
    )
) m
    ON a.`_idfacultad` = m.IDFacultad
    AND a.`_idplan` = m.IDPlan
    AND a.`_idmateria` = m.Mat_ID_Real
WHERE a.`_idfacultad` = (SELECT idfacultad FROM fceadm.facultad);
 


-- FCJS 
  INSERT IGNORE INTO `SIU-SIUM`.mig_comisiones
(nombre, anio_academico, periodo_lectivo_nombre, actividad_codigo, turno, cupo, ubicacion, observaciones, instancia_regular, escala_nota_regular, instancia_promocion, escala_nota_promocion,id,_idfacultad,`_idplan`,`_idcarrera`,`_geo_id`,`_idmateria`)
 SELECT 
    rtrim(ltrim(concat(   rtrim(ltrim(  p.nombre )), ' ', rtrim(ltrim( c.Nombre)), '-',   rtrim(ltrim( m.nombre  ))   )))  AS nombre,
    mig_periodos_lectivos.anio_academico,
    mig_periodos_lectivos.nombre,
    a.codigo AS actividad_codigo,
    NULL AS turno,
    NULL AS cupo,
    '0' AS ubicacion, -- sede central
     rtrim(ltrim(concat(   rtrim(ltrim(  p.nombre )), ' ', rtrim(ltrim( c.Nombre)), '-',   rtrim(ltrim( m.nombre  ))   )))   AS observaciones,
    'S' AS instancia_regular,
    NULL AS escala_nota_regular,
    '' AS instancia_promocion,
    NULL AS escala_nota_promocion,
    a.id,
    a.`_idfacultad`,
    a.`_idplan`,
    a.`_idcarrera`,
    0 -- geografica raiz
    ,a.`_idmateria`
FROM actividades  a
LEFT JOIN fcjsadm.carrera c
    ON a.`_idfacultad` = c.IDFacultad
    AND a.`_idplan` = c.IDPlan
    AND a.`_idcarrera` = c.IDCarrera
INNER JOIN fcjsadm.plan p
    ON a.`_idfacultad` = p.IDFacultad
    AND a.`_idplan` = p.IDPlan
INNER JOIN mig_periodos_lectivos
    ON a.`_idfacultad` = mig_periodos_lectivos._idfacultad
    AND a.`_idplan` = mig_periodos_lectivos._idplan
    AND a.`_idcarrera` = mig_periodos_lectivos._idcarrera
INNER JOIN (
    SELECT IDFacultad, IDPlan, Mat_ID_Real, nombre
    FROM fcjsadm.materia
    WHERE CHAR_LENGTH(nombre) = (
        SELECT MIN(CHAR_LENGTH(nombre))
        FROM fcjsadm.materia AS m2
        WHERE m2.IDFacultad = fcjsadm.materia.IDFacultad
          AND m2.IDPlan = fcjsadm.materia.IDPlan
          AND m2.Mat_ID_Real = fcjsadm.materia.Mat_ID_Real
    )
) m
    ON a.`_idfacultad` = m.IDFacultad
    AND a.`_idplan` = m.IDPlan
    AND a.`_idmateria` = m.Mat_ID_Real
WHERE a.`_idfacultad` = (SELECT idfacultad FROM fcjsadm.facultad);
 

--  FAUD
    INSERT IGNORE INTO `SIU-SIUM`.mig_comisiones
(nombre, anio_academico, periodo_lectivo_nombre, actividad_codigo, turno, cupo, ubicacion, observaciones, instancia_regular, escala_nota_regular, instancia_promocion, escala_nota_promocion,id,_idfacultad,`_idplan`,`_idcarrera`,`_geo_id`,`_idmateria`)
 SELECT 
    rtrim(ltrim(concat(   rtrim(ltrim(  p.nombre )), ' ', rtrim(ltrim( c.Nombre)), '-',   rtrim(ltrim( m.nombre  ))   )))  AS nombre,
    mig_periodos_lectivos.anio_academico,
    mig_periodos_lectivos.nombre,
    a.codigo AS actividad_codigo,
    NULL AS turno,
    NULL AS cupo,
    '0' AS ubicacion, -- sede central
     rtrim(ltrim(concat(   rtrim(ltrim(  p.nombre )), ' ', rtrim(ltrim( c.Nombre)), '-',   rtrim(ltrim( m.nombre  ))   )))   AS observaciones,
    'S' AS instancia_regular,
    NULL AS escala_nota_regular,
    '' AS instancia_promocion,
    NULL AS escala_nota_promocion,
    a.id,
    a.`_idfacultad`,
    a.`_idplan`,
    a.`_idcarrera`,
    0 -- geografica raiz
    ,a.`_idmateria`
FROM actividades  a
LEFT JOIN fauadm.carrera c
    ON a.`_idfacultad` = c.IDFacultad
    AND a.`_idplan` = c.IDPlan
    AND a.`_idcarrera` = c.IDCarrera
INNER JOIN fauadm.plan p
    ON a.`_idfacultad` = p.IDFacultad
    AND a.`_idplan` = p.IDPlan
INNER JOIN mig_periodos_lectivos
    ON a.`_idfacultad` = mig_periodos_lectivos._idfacultad
    AND a.`_idplan` = mig_periodos_lectivos._idplan
    AND a.`_idcarrera` = mig_periodos_lectivos._idcarrera
INNER JOIN (
    SELECT IDFacultad, IDPlan, Mat_ID_Real, nombre
    FROM fauadm.materia
    WHERE CHAR_LENGTH(nombre) = (
        SELECT MIN(CHAR_LENGTH(nombre))
        FROM fauadm.materia AS m2
        WHERE m2.IDFacultad = fauadm.materia.IDFacultad
          AND m2.IDPlan = fauadm.materia.IDPlan
          AND m2.Mat_ID_Real = fauadm.materia.Mat_ID_Real
    )
) m
    ON a.`_idfacultad` = m.IDFacultad
    AND a.`_idplan` = m.IDPlan
    AND a.`_idmateria` = m.Mat_ID_Real
WHERE a.`_idfacultad` = (SELECT idfacultad FROM fauadm.facultad);
 



-- FCS
INSERT IGNORE INTO `SIU-SIUM`.mig_comisiones
(nombre, anio_academico, periodo_lectivo_nombre, actividad_codigo, turno, cupo, ubicacion, observaciones, instancia_regular, escala_nota_regular, instancia_promocion, escala_nota_promocion,id,_idfacultad,`_idplan`,`_idcarrera`,`_geo_id`,`_idmateria`)
 SELECT 
    rtrim(ltrim(concat(   rtrim(ltrim(  p.nombre )), ' ', rtrim(ltrim( c.Nombre)), '-',   rtrim(ltrim( m.nombre  ))   )))  AS nombre,
    mig_periodos_lectivos.anio_academico,
    mig_periodos_lectivos.nombre,
    a.codigo AS actividad_codigo,
    NULL AS turno,
    NULL AS cupo,
    '0' AS ubicacion, -- sede central
     rtrim(ltrim(concat(   rtrim(ltrim(  p.nombre )), ' ', rtrim(ltrim( c.Nombre)), '-',   rtrim(ltrim( m.nombre  ))   )))   AS observaciones,
    'S' AS instancia_regular,
    NULL AS escala_nota_regular,
    '' AS instancia_promocion,
    NULL AS escala_nota_promocion,
    a.id,
    a.`_idfacultad`,
    a.`_idplan`,
    a.`_idcarrera`,
    0 -- geografica raiz
    ,a.`_idmateria`
FROM actividades  a
LEFT JOIN fcsadm.carrera c
    ON a.`_idfacultad` = c.IDFacultad
    AND a.`_idplan` = c.IDPlan
    AND a.`_idcarrera` = c.IDCarrera
INNER JOIN fcsadm.plan p
    ON a.`_idfacultad` = p.IDFacultad
    AND a.`_idplan` = p.IDPlan
INNER JOIN mig_periodos_lectivos
    ON a.`_idfacultad` = mig_periodos_lectivos._idfacultad
    AND a.`_idplan` = mig_periodos_lectivos._idplan
    AND a.`_idcarrera` = mig_periodos_lectivos._idcarrera
INNER JOIN (
    SELECT IDFacultad, IDPlan, Mat_ID_Real, nombre
    FROM fcsadm.materia
    WHERE CHAR_LENGTH(nombre) = (
        SELECT MIN(CHAR_LENGTH(nombre))
        FROM fcsadm.materia AS m2
        WHERE m2.IDFacultad = fcsadm.materia.IDFacultad
          AND m2.IDPlan = fcsadm.materia.IDPlan
          AND m2.Mat_ID_Real = fcsadm.materia.Mat_ID_Real
    )
) m
    ON a.`_idfacultad` = m.IDFacultad
    AND a.`_idplan` = m.IDPlan
    AND a.`_idmateria` = m.Mat_ID_Real
WHERE a.`_idfacultad` = (SELECT idfacultad FROM fcsadm.facultad);
 
-- FCM
  
INSERT IGNORE INTO `SIU-SIUM`.mig_comisiones
(nombre, anio_academico, periodo_lectivo_nombre, actividad_codigo, turno, cupo, ubicacion, observaciones, instancia_regular, escala_nota_regular, instancia_promocion, escala_nota_promocion,id,_idfacultad,`_idplan`,`_idcarrera`,`_geo_id`,`_idmateria`)
 SELECT 
    rtrim(ltrim(concat(   rtrim(ltrim(  p.nombre )), ' ', rtrim(ltrim( c.Nombre)), '-',   rtrim(ltrim( m.nombre  ))   )))  AS nombre,
    mig_periodos_lectivos.anio_academico,
    mig_periodos_lectivos.nombre,
    a.codigo AS actividad_codigo,
    NULL AS turno,
    NULL AS cupo,
    '0' AS ubicacion, -- sede central
     rtrim(ltrim(concat(   rtrim(ltrim(  p.nombre )), ' ', rtrim(ltrim( c.Nombre)), '-',   rtrim(ltrim( m.nombre  ))   )))   AS observaciones,
    'S' AS instancia_regular,
    NULL AS escala_nota_regular,
    '' AS instancia_promocion,
    NULL AS escala_nota_promocion,
    a.id,
    a.`_idfacultad`,
    a.`_idplan`,
    a.`_idcarrera`,
    0 -- geografica raiz
    ,a.`_idmateria`
FROM actividades  a
LEFT JOIN fcmadm.carrera c
    ON a.`_idfacultad` = c.IDFacultad
    AND a.`_idplan` = c.IDPlan
    AND a.`_idcarrera` = c.IDCarrera
INNER JOIN fcmadm.plan p
    ON a.`_idfacultad` = p.IDFacultad
    AND a.`_idplan` = p.IDPlan
INNER JOIN mig_periodos_lectivos
    ON a.`_idfacultad` = mig_periodos_lectivos._idfacultad
    AND a.`_idplan` = mig_periodos_lectivos._idplan
    AND a.`_idcarrera` = mig_periodos_lectivos._idcarrera
INNER JOIN (
    SELECT IDFacultad, IDPlan, Mat_ID_Real, nombre
    FROM fcmadm.materia
    WHERE CHAR_LENGTH(nombre) = (
        SELECT MIN(CHAR_LENGTH(nombre))
        FROM fcmadm.materia AS m2
        WHERE m2.IDFacultad = fcmadm.materia.IDFacultad
          AND m2.IDPlan = fcmadm.materia.IDPlan
          AND m2.Mat_ID_Real = fcmadm.materia.Mat_ID_Real
    )
) m
    ON a.`_idfacultad` = m.IDFacultad
    AND a.`_idplan` = m.IDPlan
    AND a.`_idmateria` = m.Mat_ID_Real
WHERE a.`_idfacultad` = (SELECT idfacultad FROM fcmadm.facultad);
 



 -- Mendoza
INSERT INTO mig_comisiones
(nombre, anio_academico, periodo_lectivo_nombre, actividad_codigo, turno, cupo, ubicacion, observaciones, instancia_regular, escala_nota_regular, instancia_promocion, escala_nota_promocion, id, actividad_codigo_id, `_idfacultad`, `_idplan`, `_idcarrera`, `_geo_id`, `_idmateria`)
SELECT  
    CONCAT('MZ_', LEFT(nombre, 97)) AS nombre, 
    anio_academico, 
    periodo_lectivo_nombre, 
    actividad_codigo, 
    turno, 
    cupo, 
    1 AS ubicacion, 
    observaciones, 
    instancia_regular, 
    escala_nota_regular, 
    instancia_promocion, 
    escala_nota_promocion, 
    id, 
    actividad_codigo_id, 
    `_idfacultad`, 
    `_idplan`, 
    `_idcarrera`, 
    1 AS `_geo_id`, 
    `_idmateria` 
FROM mig_comisiones
where (
 ( `_idfacultad` = 3 and `_idplan` = 6 and `_idcarrera` = 1 ) or 
 ( `_idfacultad` = 3 and `_idplan` = 4 and `_idcarrera` = 2 ) or 
 ( `_idfacultad` = 3 and `_idplan` = 4 and `_idcarrera` = 3 ) or 
 ( `_idfacultad` = 14 and `_idplan` = 1 and `_idcarrera` = 1 ) or 
 ( `_idfacultad` = 14 and `_idplan` = 2 and `_idcarrera` = 2 ) or 
 ( `_idfacultad` = 14 and `_idplan` = 5 and `_idcarrera` = 1 ) or 
 ( `_idfacultad` = 4 and `_idplan` = 1 and `_idcarrera` = 4 ) or 
 ( `_idfacultad` = 4 and `_idplan` = 1 and `_idcarrera` = 3 ) or 
 ( `_idfacultad` = 4 and `_idplan` = 5 and `_idcarrera` = 1 ) or 
 ( `_idfacultad` = 4 and `_idplan` = 8 and `_idcarrera` = 2 ) or 
 ( `_idfacultad` = 4 and `_idplan` = 3 and `_idcarrera` = 1 ) or 
 ( `_idfacultad` = 5 and `_idplan` = 3 and `_idcarrera` = 1 ) or 
 ( `_idfacultad` = 5 and `_idplan` = 3 and `_idcarrera` = 2 ) or 
 ( `_idfacultad` = 1 and `_idplan` = 4 and `_idcarrera` = 4 ) or 
 ( `_idfacultad` = 1 and `_idplan` = 4 and `_idcarrera` = 5 ) or 
 ( `_idfacultad` = 1 and `_idplan` = 4 and `_idcarrera` = 10 ) or 
 ( `_idfacultad` = 1 and `_idplan` = 6 and `_idcarrera` = 1 ) or 
 ( `_idfacultad` = 1 and `_idplan` = 6 and `_idcarrera` = 2 ) or 
 ( `_idfacultad` = 1 and `_idplan` = 7 and `_idcarrera` = 1 ) or 
 ( `_idfacultad` = 1 and `_idplan` = 8 and `_idcarrera` = 1 ) or 
 ( `_idfacultad` = 1 and `_idplan` = 9 and `_idcarrera` = 1 ) or 
 ( `_idfacultad` = 1 and `_idplan` = 9 and `_idcarrera` = 2 ) or 
 ( `_idfacultad` = 1 and `_idplan` = 10 and `_idcarrera` = 1 ) or 
 ( `_idfacultad` = 1 and `_idplan` = 10 and `_idcarrera` = 2 ) or 
 ( `_idfacultad` = 1 and `_idplan` = 10 and `_idcarrera` = 4 ) or 
 ( `_idfacultad` = 2 and `_idplan` = 4 and `_idcarrera` = 1 ) or 
 ( `_idfacultad` = 2 and `_idplan` = 5 and `_idcarrera` = 1 ) or 
 ( `_idfacultad` = 2 and `_idplan` = 5 and `_idcarrera` = 2 ) or 
 ( `_idfacultad` = 2 and `_idplan` = 5 and `_idcarrera` = 3 ) or 
 ( `_idfacultad` = 2 and `_idplan` = 5 and `_idcarrera` = 4 ) )
and ubicacion = 0

-- San Rafael
INSERT INTO mig_comisiones
(nombre, anio_academico, periodo_lectivo_nombre, actividad_codigo, turno, cupo, ubicacion, observaciones, instancia_regular, escala_nota_regular, instancia_promocion, escala_nota_promocion, id, actividad_codigo_id, `_idfacultad`, `_idplan`, `_idcarrera`, `_geo_id`, `_idmateria`)
select   CONCAT('SR_', LEFT(nombre, 97)) AS nombre, anio_academico, periodo_lectivo_nombre, actividad_codigo, turno, cupo, 3 ubicacion, observaciones, instancia_regular, escala_nota_regular, instancia_promocion, escala_nota_promocion, id, actividad_codigo_id, `_idfacultad`, `_idplan`, `_idcarrera`, 2 `_geo_id`, `_idmateria` from mig_comisiones
where (
  ( `_idfacultad` = 3 and `_idplan` = 6 and `_idcarrera` = 1 ) or 
 ( `_idfacultad` = 3 and `_idplan` = 4 and `_idcarrera` = 2 ) or 
 ( `_idfacultad` = 3 and `_idplan` = 4 and `_idcarrera` = 3 ) or 
 ( `_idfacultad` = 14 and `_idplan` = 2 and `_idcarrera` = 2 ) or 
 ( `_idfacultad` = 14 and `_idplan` = 5 and `_idcarrera` = 1 ) or 
 ( `_idfacultad` = 4 and `_idplan` = 1 and `_idcarrera` = 4 ) or 
 ( `_idfacultad` = 4 and `_idplan` = 1 and `_idcarrera` = 3 ) or 
 ( `_idfacultad` = 4 and `_idplan` = 5 and `_idcarrera` = 1 ) or 
 ( `_idfacultad` = 4 and `_idplan` = 8 and `_idcarrera` = 2 ) or 
 ( `_idfacultad` = 5 and `_idplan` = 3 and `_idcarrera` = 1 ) or 
 ( `_idfacultad` = 5 and `_idplan` = 3 and `_idcarrera` = 2 ) or 
 ( `_idfacultad` = 1 and `_idplan` = 6 and `_idcarrera` = 1 ) or 
 ( `_idfacultad` = 1 and `_idplan` = 9 and `_idcarrera` = 2 ) or 
 ( `_idfacultad` = 2 and `_idplan` = 4 and `_idcarrera` = 1 ) or 
 ( `_idfacultad` = 2 and `_idplan` = 5 and `_idcarrera` = 1 ) or 
 ( `_idfacultad` = 2 and `_idplan` = 5 and `_idcarrera` = 2 ) or 
 ( `_idfacultad` = 2 and `_idplan` = 5 and `_idcarrera` = 3 ) or 
 ( `_idfacultad` = 2 and `_idplan` = 5 and `_idcarrera` = 4 ) 
 )
and ubicacion = 0

INSERT INTO mig_comisiones
(nombre, anio_academico, periodo_lectivo_nombre, actividad_codigo, turno, cupo, ubicacion, observaciones, instancia_regular, escala_nota_regular, instancia_promocion, escala_nota_promocion, id, actividad_codigo_id, `_idfacultad`, `_idplan`, `_idcarrera`, `_geo_id`, `_idmateria`)
select   CONCAT('RC_', LEFT(nombre, 97)) AS nombre, anio_academico, periodo_lectivo_nombre, actividad_codigo, turno, cupo, 2 ubicacion, observaciones, instancia_regular, escala_nota_regular, instancia_promocion, escala_nota_promocion, id, actividad_codigo_id, `_idfacultad`, `_idplan`, `_idcarrera`, 5 `_geo_id`, `_idmateria` from mig_comisiones
where (
 ( `_idfacultad` = 4 and `_idplan` = 6 and `_idcarrera` = 2 ) or 
 ( `_idfacultad` = 4 and `_idplan` = 1 and `_idcarrera` = 4 ) or 
 ( `_idfacultad` = 4 and `_idplan` = 1 and `_idcarrera` = 3 ) or 
 ( `_idfacultad` = 4 and `_idplan` = 5 and `_idcarrera` = 1 ) or 
 ( `_idfacultad` = 4 and `_idplan` = 8 and `_idcarrera` = 2 ) or 
 ( `_idfacultad` = 4 and `_idplan` = 7 and `_idcarrera` = 1 ) or 
 ( `_idfacultad` = 4 and `_idplan` = 6 and `_idcarrera` = 1 ) or 
 ( `_idfacultad` = 4 and `_idplan` = 9 and `_idcarrera` = 1 ) or 
 ( `_idfacultad` = 2 and `_idplan` = 4 and `_idcarrera` = 1 ) or 
 ( `_idfacultad` = 2 and `_idplan` = 5 and `_idcarrera` = 1 ) or 
 ( `_idfacultad` = 2 and `_idplan` = 5 and `_idcarrera` = 2 ) or 
 ( `_idfacultad` = 2 and `_idplan` = 5 and `_idcarrera` = 3 ) 
 )
and ubicacion = 0

delete  from mig_comisiones where mig_comisiones.ubicacion  = 0


	
UPDATE mig_comisiones
SET `_codigo_plan` = SUBSTRING_INDEX(actividad_codigo, '-', 1)
WHERE actividad_codigo LIKE '%-%';



-- Para el caso donde no encontremos comisiones
/*
select
concat(d.nombre,' ',p.nombre_carrera,'-',z.nombre) as nombre , a.anio_academico,x.nombre as periodo_lectivo_nombre, a.actividad_codigo ,'' as turno, '' as cupo, -1 as ubicacion,
concat(d.nombre,' ',p.nombre_carrera,'-',z.nombre) as observaciones,'S' as instancia_regular,'' as escala_nota_regular, '' as instancia_promocion,'' as escala_nota_promocion,
null as id, null as actividad_codigo_id,  a.`_IDFacultad` ,a.`_IDPlan` ,a.`_idcarrera_actividad`,-1 as geo_id,a.`_IDMateria` ,  SUBSTRING_INDEX(a.actividad_codigo, '-', 1) as codigo_plan,null as fecha_creacion   
from mig_acta_cursada_promocion a
inner join propuesta p 
on a.propuesta  = p.carrera_siu
and a.plan_version  = p.plan_siu
INNER JOIN fceadm.plan d
    ON a.`_idfacultad` = d.IDFacultad
    AND a.`_idplan` = d.IDPlan
inner join actividades z
on a.`_IDFacultad`  = z.`_idfacultad`
and a.`_IDPlan`  = z.`_idplan`
and a.`_IDMateria`  = z.`_idmateria`
and a.`_idcarrera_actividad`  =z.`_idcarrera`
INNER JOIN mig_periodos_lectivos x
    ON a.`_idfacultad` = x._idfacultad
    AND a.`_idplan` = x._idplan
    AND a.`_idcarrera_actividad`  = x._idcarrera
    and a.anio_academico  = x.anio_academico
where a.`_IDFacultad`  = 5  and a.comision_nombre = '-100'
*/