-- `SIU-SIUM`.mig_libros_de_actas definition

-- Este documento genera actas de cursada

-- CREATE TABLE if not exists `SIU-SIUM`.`mig_libros_de_actas`   (
--   `nro_libro` varchar(255) NOT NULL,
--   `nombre` varchar(255) NOT NULL,
--   `descripcion` varchar(255) DEFAULT NULL,
--   `anio_academico` int(11) DEFAULT NULL,
--   `cant_max_folios_x_tomo` int(11) DEFAULT NULL,
--   `alcance_acta_regular` char(1) NOT NULL,
--   `alcance_acta_promocion` char(1) NOT NULL,
--   `alcance_acta_examen` char(1) NOT NULL,
--   `propuesta` int(11) DEFAULT NULL,
--   `elemento` int(11) DEFAULT NULL,
--   `ubicacion` int(11) DEFAULT NULL,
--   `fecha_activacion` date DEFAULT NULL,
--   `fecha_fin_vigencia` date DEFAULT NULL,
--   `es_libro_activo` char(1) NOT NULL DEFAULT 'S'
-- ) ENGINE=InnoDB DEFAULT CHARSET=latin1;


delete from mig_libros_de_actas where _idfacultad = 1;





insert into `SIU-SIUM`.mig_libros_de_actas(
nro_libro,
nombre,
descripcion,
anio_academico,
cant_max_folios_x_tomo,
alcance_acta_regular,
alcance_acta_promocion,
alcance_acta_examen,
propuesta,
elemento,
ubicacion,
fecha_activacion,
fecha_fin_vigencia,
es_libro_activo,
_idfacultad 
)
select 
nro_libro
,nro_libro as nombre
,'' as descripcion
,anio_academico
,null as cant_max_folios_x_tomo 
,'N' as alcance_acta_regular -- Valores: S-Si / N-No. Define si el libro de actas es para actas de exámenes. Para este script solo tenemos actas de examen
,'N' as alcance_acta_promocion -- Valores: S-Si / N-No. Define si el libro de actas es para actas de promociones
,'S' as alcance_acta_examen -- Valores: S-Si / N-No. Define si el libro de actas es para actas de examenes
,null as propuesta
,null as elemento
,( select u.id_siu  from `SIU-SIUM`.ubicaciones u  where u.id_sium   = mig_actas_examen._geo_id   ) as ubicacion 
,null as fecha_activacion
,null as fecha_fin_vigencia
,'S' as es_libro_activo
,_idfacultad 
from mig_actas_examen 
where mig_actas_examen._idfacultad  = 1
group by nro_libro  ;



insert into `SIU-SIUM`.mig_libros_de_actas(
nro_libro,
nombre,
descripcion,
anio_academico,
cant_max_folios_x_tomo,
alcance_acta_regular,
alcance_acta_promocion,
alcance_acta_examen,
propuesta,
elemento,
ubicacion,
fecha_activacion,
fecha_fin_vigencia,
es_libro_activo,
_idfacultad 
)
select 
nro_libro
,nro_libro as nombre
,'' as descripcion
,anio_academico
,null as cant_max_folios_x_tomo 
,'S' as alcance_acta_regular -- Valores: S-Si / N-No. Define si el libro de actas es para actas de exámenes. Para este script solo tenemos actas de examen
,'N' as alcance_acta_promocion -- Valores: S-Si / N-No. Define si el libro de actas es para actas de promociones
,'N' as alcance_acta_examen -- Valores: S-Si / N-No. Define si el libro de actas es para actas de examenes
,null as propuesta
,null as elemento
,(select u.id_siu  from `SIU-SIUM`.ubicaciones u where u.id_sium  = mig_acta_cursada_promocion._geo_id ) as ubicacion 
,null as fecha_activacion
,null as fecha_fin_vigencia
,'S' as es_libro_activo
,_IDFacultad 
from `SIU-SIUM`.mig_acta_cursada_promocion
where mig_acta_cursada_promocion._IDFacultad  = 1
group by nro_libro  
 



UPDATE `SIU-SIUM`.mig_libros_de_actas
SET 
    fecha_activacion = STR_TO_DATE(CONCAT(anio_academico, '-03-31'), '%Y-%m-%d'),
    fecha_fin_vigencia = STR_TO_DATE(CONCAT(anio_academico + 1, '-04-01'), '%Y-%m-%d')
    where _idfacultad  = 1


    SELECT nro_libro, nombre, descripcion, anio_academico, cant_max_folios_x_tomo, alcance_acta_regular, alcance_acta_promocion, alcance_acta_examen, propuesta, elemento, ubicacion,  DATE_FORMAT(fecha_activacion, '%d/%m/%Y') as fecha_activacion, DATE_FORMAT(fecha_fin_vigencia, '%d/%m/%Y') as fecha_fin_vigencia, es_libro_activo
FROM `SIU-SIUM`.mig_libros_de_actas
where _idfacultad  = 1
;
