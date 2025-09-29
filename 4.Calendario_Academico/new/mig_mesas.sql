-- `SIU-SIUM`.mig_mesas definition

CREATE TABLE `mig_mesas` (
  `nombre` varchar(100) NOT NULL COMMENT 'Nombre de la mesa',
  `turno_examen_nombre` varchar(100) NOT NULL COMMENT 'Nombre del turno de examen',
  `anio_academico` int(11) NOT NULL COMMENT 'Año académico',
  `actividad_codigo` varchar(50) NOT NULL COMMENT 'Código de actividad',
  `ubicacion` int(11) NOT NULL COMMENT 'Ubicación de la mesa',
  `tipo_de_mesa` smallint(6) NOT NULL COMMENT 'Tipo de mesa de examen: 0 - Libres y regulares, 3 - Regulares, 4 - Libres',
  `escala_nota` int(11) NOT NULL COMMENT 'Escala de notas de la mesa de examen',
  `observaciones` varchar(255) DEFAULT NULL COMMENT 'Observaciones',
  `modalidad` char(1) NOT NULL DEFAULT 'P' COMMENT 'Modalidad: P - Presencial, D - A distancia',
  `_idfacultad` int(11) DEFAULT NULL,
  `_idlectivo` int(11) DEFAULT NULL,
  `_idllamado` int(11) DEFAULT NULL,
  `_id` int(11) NOT NULL AUTO_INCREMENT,
  `_geo_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`_id`)
) ENGINE=InnoDB AUTO_INCREMENT=262148 DEFAULT CHARSET=latin1;

 

 -- FI
 INSERT INTO `SIU-SIUM`.mig_mesas
(nombre, turno_examen_nombre, anio_academico, actividad_codigo, ubicacion, tipo_de_mesa, escala_nota, observaciones, modalidad, `_idfacultad`, `_idlectivo`, `_idllamado`,`_geo_id`)
SELECT
       CONCAT(
        COALESCE(f.Fac_Acron, '-1'), '_',
        COALESCE(g.Geo_Iniciales, '-1'), '_',
        COALESCE(l.nombre, '-1'), '_',
        COALESCE(l.IDLectivo, -1), '_',
        COALESCE(l.IDLlamado, -1)
    ) AS nombre,
    CONCAT(
        COALESCE(f.Fac_Acron, '-1'), '_',
        COALESCE(g.Geo_Iniciales, '-1'), '_',
        COALESCE(l.nombre, '-1'), '_',
        COALESCE(l.IDLectivo, -1), '_',
        COALESCE(l.IDLlamado, -1)
    ) AS turno_examen_nombre,
    a.anio_academico,
    a.actividad_codigo,
    (SELECT id_siu FROM `SIU-SIUM`.ubicaciones where id_sium = g.GEO_id ) as ubicacion,
    3 as tipo_de_mesa,
    a.escala_nota,
    '' as observaciones,
    'P' as modalidad,
    l.IDFacultad ,
    l.IDLectivo ,
    l.IDLlamado ,
    l.Lla_Geo_ID 
FROM `SIU-SIUM`.mig_actas_examen a
INNER JOIN fiadm.calificacion c
    ON a._calificacion_id = c.id
	and a.`_idfacultad`  = (select idfacultad from fiadm.facultad)
LEFT JOIN fiadm.llamado l
    ON l.IDFacultad = a._idfacultad
    AND c.Cal_Lec_ID_Ex = l.IDLectivo
    AND c.Cal_Lla_ID_Ex = l.IDLlamado
LEFT JOIN fiadm.geografica g
    ON l.Lla_Geo_ID = g.Geo_ID
LEFT JOIN fiadm.facultad f
    ON l.IDFacultad = f.IDFacultad
WHERE a._idfacultad = (select idfacultad from fiadm.facultad)
and l.IDLectivo  >=24



-- FCE
INSERT INTO `SIU-SIUM`.mig_mesas
(nombre, turno_examen_nombre, anio_academico, actividad_codigo, ubicacion, tipo_de_mesa, escala_nota, observaciones, modalidad, `_idfacultad`, `_idlectivo`, `_idllamado`,`_geo_id`)
SELECT
       CONCAT(
        COALESCE(f.Fac_Acron, '-1'), '_',
        COALESCE(g.Geo_Iniciales, '-1'), '_',
        COALESCE(l.nombre, '-1'), '_',
        COALESCE(l.IDLectivo, -1), '_',
        COALESCE(l.IDLlamado, -1)
    ) AS nombre,
    CONCAT(
        COALESCE(f.Fac_Acron, '-1'), '_',
        COALESCE(g.Geo_Iniciales, '-1'), '_',
        COALESCE(l.nombre, '-1'), '_',
        COALESCE(l.IDLectivo, -1), '_',
        COALESCE(l.IDLlamado, -1)
    ) AS turno_examen_nombre,
    a.anio_academico,
    a.actividad_codigo,
    (SELECT id_siu FROM `SIU-SIUM`.ubicaciones where id_sium = g.GEO_id ) as ubicacion,
    3 as tipo_de_mesa,
    a.escala_nota,
    '' as observaciones,
    'P' as modalidad,
    l.IDFacultad ,
    l.IDLectivo ,
    l.IDLlamado ,
    l.Lla_Geo_ID 
FROM `SIU-SIUM`.mig_actas_examen a
INNER JOIN fceadm.calificacion c
    ON a._calificacion_id = c.id
	and a.`_idfacultad`  = (select idfacultad from fceadm.facultad)
LEFT JOIN fceadm.llamado l
    ON l.IDFacultad = a._idfacultad
    AND c.Cal_Lec_ID_Ex = l.IDLectivo
    AND c.Cal_Lla_ID_Ex = l.IDLlamado
LEFT JOIN fceadm.geografica g
    ON l.Lla_Geo_ID = g.Geo_ID
LEFT JOIN fceadm.facultad f
    ON l.IDFacultad = f.IDFacultad
WHERE a._idfacultad = (select idfacultad from fceadm.facultad)
and l.IDLectivo  >=24

-- FCJS
INSERT INTO `SIU-SIUM`.mig_mesas
(nombre, turno_examen_nombre, anio_academico, actividad_codigo, ubicacion, tipo_de_mesa, escala_nota, observaciones, modalidad, `_idfacultad`, `_idlectivo`, `_idllamado`,`_geo_id`)
SELECT
       CONCAT(
        COALESCE(f.Fac_Acron, '-1'), '_',
        COALESCE(g.Geo_Iniciales, '-1'), '_',
        COALESCE(l.nombre, '-1'), '_',
        COALESCE(l.IDLectivo, -1), '_',
        COALESCE(l.IDLlamado, -1)
    ) AS nombre,
    CONCAT(
        COALESCE(f.Fac_Acron, '-1'), '_',
        COALESCE(g.Geo_Iniciales, '-1'), '_',
        COALESCE(l.nombre, '-1'), '_',
        COALESCE(l.IDLectivo, -1), '_',
        COALESCE(l.IDLlamado, -1)
    ) AS turno_examen_nombre,
    a.anio_academico,
    a.actividad_codigo,
    (SELECT id_siu FROM `SIU-SIUM`.ubicaciones where id_sium = g.GEO_id ) as ubicacion,
    3 as tipo_de_mesa,
    a.escala_nota,
    '' as observaciones,
    'P' as modalidad,
    l.IDFacultad ,
    l.IDLectivo ,
    l.IDLlamado ,
    l.Lla_Geo_ID 
FROM `SIU-SIUM`.mig_actas_examen a
INNER JOIN fcjsadm.calificacion c
    ON a._calificacion_id = c.id
	and a.`_idfacultad`  = (select idfacultad from fcjsadm.facultad)
LEFT JOIN fcjsadm.llamado l
    ON l.IDFacultad = a._idfacultad
    AND c.Cal_Lec_ID_Ex = l.IDLectivo
    AND c.Cal_Lla_ID_Ex = l.IDLlamado
LEFT JOIN fcjsadm.geografica g
    ON l.Lla_Geo_ID = g.Geo_ID
LEFT JOIN fcjsadm.facultad f
    ON l.IDFacultad = f.IDFacultad
WHERE a._idfacultad = (select idfacultad from fcjsadm.facultad)
and l.IDLectivo  >=24

-- FAUD
INSERT INTO `SIU-SIUM`.mig_mesas
(nombre, turno_examen_nombre, anio_academico, actividad_codigo, ubicacion, tipo_de_mesa, escala_nota, observaciones, modalidad, `_idfacultad`, `_idlectivo`, `_idllamado`,`_geo_id`)
SELECT
       CONCAT(
        COALESCE(f.Fac_Acron, '-1'), '_',
        COALESCE(g.Geo_Iniciales, '-1'), '_',
        COALESCE(l.nombre, '-1'), '_',
        COALESCE(l.IDLectivo, -1), '_',
        COALESCE(l.IDLlamado, -1)
    ) AS nombre,
    CONCAT(
        COALESCE(f.Fac_Acron, '-1'), '_',
        COALESCE(g.Geo_Iniciales, '-1'), '_',
        COALESCE(l.nombre, '-1'), '_',
        COALESCE(l.IDLectivo, -1), '_',
        COALESCE(l.IDLlamado, -1)
    ) AS turno_examen_nombre,
    a.anio_academico,
    a.actividad_codigo,
    (SELECT id_siu FROM `SIU-SIUM`.ubicaciones where id_sium = g.GEO_id ) as ubicacion,
    3 as tipo_de_mesa,
    a.escala_nota,
    '' as observaciones,
    'P' as modalidad,
    l.IDFacultad ,
    l.IDLectivo ,
    l.IDLlamado ,
    l.Lla_Geo_ID 
FROM `SIU-SIUM`.mig_actas_examen a
INNER JOIN fauadm.calificacion c
    ON a._calificacion_id = c.id
	and a.`_idfacultad`  = (select idfacultad from fauadm.facultad)
LEFT JOIN fauadm.llamado l
    ON l.IDFacultad = a._idfacultad
    AND c.Cal_Lec_ID_Ex = l.IDLectivo
    AND c.Cal_Lla_ID_Ex = l.IDLlamado
LEFT JOIN fauadm.geografica g
    ON l.Lla_Geo_ID = g.Geo_ID
LEFT JOIN fauadm.facultad f
    ON l.IDFacultad = f.IDFacultad
WHERE a._idfacultad = (select idfacultad from fauadm.facultad)
and l.IDLectivo  >=24


-- FCS
INSERT INTO `SIU-SIUM`.mig_mesas
(nombre, turno_examen_nombre, anio_academico, actividad_codigo, ubicacion, tipo_de_mesa, escala_nota, observaciones, modalidad, `_idfacultad`, `_idlectivo`, `_idllamado`,`_geo_id`)
 SELECT
       CONCAT(
        COALESCE(f.Fac_Acron, '-1'), '_',
        COALESCE(g.Geo_Iniciales, '-1'), '_',
        COALESCE(l.nombre, '-1'), '_',
        COALESCE(l.IDLectivo, -1), '_',
        COALESCE(l.IDLlamado, -1)
    ) AS nombre,
    CONCAT(
        COALESCE(f.Fac_Acron, '-1'), '_',
        COALESCE(g.Geo_Iniciales, '-1'), '_',
        COALESCE(l.nombre, '-1'), '_',
        COALESCE(l.IDLectivo, -1), '_',
        COALESCE(l.IDLlamado, -1)
    ) AS turno_examen_nombre,
    a.anio_academico,
    a.actividad_codigo,
    (SELECT id_siu FROM `SIU-SIUM`.ubicaciones where id_sium = g.GEO_id ) as ubicacion,
    3 as tipo_de_mesa,
    a.escala_nota,
    '' as observaciones,
    'P' as modalidad,
    l.IDFacultad ,
    l.IDLectivo ,
    l.IDLlamado ,
    l.Lla_Geo_ID 
FROM `SIU-SIUM`.mig_actas_examen a
INNER JOIN fcsadm.calificacion c
    ON a._calificacion_id = c.id
	and a.`_idfacultad`  = (select idfacultad from fcsadm.facultad)
LEFT JOIN fcsadm.llamado l
    ON l.IDFacultad = a._idfacultad
    AND c.Cal_Lec_ID_Ex = l.IDLectivo
    AND c.Cal_Lla_ID_Ex = l.IDLlamado
LEFT JOIN fcsadm.geografica g
    ON l.Lla_Geo_ID = g.Geo_ID
LEFT JOIN fcsadm.facultad f
    ON l.IDFacultad = f.IDFacultad
WHERE a._idfacultad = (select idfacultad from fcsadm.facultad)
and l.IDLectivo  >=24


-- FCM
INSERT INTO `SIU-SIUM`.mig_mesas
(nombre, turno_examen_nombre, anio_academico, actividad_codigo, ubicacion, tipo_de_mesa, escala_nota, observaciones, modalidad, `_idfacultad`, `_idlectivo`, `_idllamado`,`_geo_id`)
SELECT
       CONCAT(
        COALESCE(f.Fac_Acron, '-1'), '_',
        COALESCE(g.Geo_Iniciales, '-1'), '_',
        COALESCE(l.nombre, '-1'), '_',
        COALESCE(l.IDLectivo, -1), '_',
        COALESCE(l.IDLlamado, -1)
    ) AS nombre,
    CONCAT(
        COALESCE(f.Fac_Acron, '-1'), '_',
        COALESCE(g.Geo_Iniciales, '-1'), '_',
        COALESCE(l.nombre, '-1'), '_',
        COALESCE(l.IDLectivo, -1), '_',
        COALESCE(l.IDLlamado, -1)
    ) AS turno_examen_nombre,
    a.anio_academico,
    a.actividad_codigo,
    (SELECT id_siu FROM `SIU-SIUM`.ubicaciones where id_sium = g.GEO_id ) as ubicacion,
    3 as tipo_de_mesa,
    a.escala_nota,
    '' as observaciones,
    'P' as modalidad,
    l.IDFacultad ,
    l.IDLectivo ,
    l.IDLlamado ,
    l.Lla_Geo_ID 
FROM `SIU-SIUM`.mig_actas_examen a
INNER JOIN fcmadm.calificacion c
    ON a._calificacion_id = c.id
LEFT JOIN fcmadm.llamado l
    ON l.IDFacultad = a._idfacultad
    AND c.Cal_Lec_ID_Ex = l.IDLectivo
    AND c.Cal_Lla_ID_Ex = l.IDLlamado
LEFT JOIN fcmadm.geografica g
    ON l.Lla_Geo_ID = g.Geo_ID
LEFT JOIN fcmadm.facultad f
    ON l.IDFacultad = f.IDFacultad
WHERE a._idfacultad = (select idfacultad from fcmadm.facultad)
and l.IDLectivo  >=24

