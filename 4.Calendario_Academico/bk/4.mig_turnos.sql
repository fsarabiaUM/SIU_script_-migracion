select * from mig_turnos   
 
-- FI
insert into mig_turnos (turno_examen_nombre,anio_academico,turno_tipo,fecha_inicio,fecha_fin ,`_idfacultad`,`_idlectivo`,`_idllamado`,`_geo_id`)
select turno_examen_nombre,anio_academico, 1 as tipo_turno ,MIN(fecha_inicio) AS fecha_inicio_minima,
    MAX(fecha_fin) AS fecha_fin_maxima, (select idfacultad from fiadm.facultad),ml.`_idlectivo` ,ml.`_idllamado` ,ml.`_geo_id`
from mig_llamados ml where `_idfacultad`  = (select idfacultad from fiadm.facultad)
group by turno_examen_nombre, anio_academico;

-- FCE
insert into mig_turnos (turno_examen_nombre,anio_academico,turno_tipo,fecha_inicio,fecha_fin ,`_idfacultad`,`_idlectivo`,`_idllamado`,`_geo_id`)
select turno_examen_nombre,anio_academico, 1 as tipo_turno ,MIN(fecha_inicio) AS fecha_inicio_minima,
    MAX(fecha_fin) AS fecha_fin_maxima, (select idfacultad from fceadm.facultad),ml.`_idlectivo` ,ml.`_idllamado` ,ml.`_geo_id`
from mig_llamados ml where `_idfacultad`  = (select idfacultad from fceadm.facultad)
group by turno_examen_nombre, anio_academico;

 -- FCJS
insert into mig_turnos (turno_examen_nombre,anio_academico,turno_tipo,fecha_inicio,fecha_fin ,`_idfacultad`,`_idlectivo`,`_idllamado`,`_geo_id`)
select turno_examen_nombre,anio_academico, 1 as tipo_turno ,MIN(fecha_inicio) AS fecha_inicio_minima,
    MAX(fecha_fin) AS fecha_fin_maxima, (select idfacultad from fcjsadm.facultad),ml.`_idlectivo` ,ml.`_idllamado` ,ml.`_geo_id`
from mig_llamados ml where `_idfacultad`  = (select idfacultad from fcjsadm.facultad)
group by turno_examen_nombre, anio_academico;

 -- FAUD
insert into mig_turnos (turno_examen_nombre,anio_academico,turno_tipo,fecha_inicio,fecha_fin ,`_idfacultad`,`_idlectivo`,`_idllamado`,`_geo_id`)
select turno_examen_nombre,anio_academico, 1 as tipo_turno ,MIN(fecha_inicio) AS fecha_inicio_minima,
    MAX(fecha_fin) AS fecha_fin_maxima, (select idfacultad from fauadm.facultad),ml.`_idlectivo` ,ml.`_idllamado` ,ml.`_geo_id`
from mig_llamados ml where `_idfacultad`  = (select idfacultad from fauadm.facultad)
group by turno_examen_nombre, anio_academico;

 -- FCS
insert into mig_turnos (turno_examen_nombre,anio_academico,turno_tipo,fecha_inicio,fecha_fin ,`_idfacultad`,`_idlectivo`,`_idllamado`,`_geo_id`)
select turno_examen_nombre,anio_academico, 1 as tipo_turno ,MIN(fecha_inicio) AS fecha_inicio_minima,
    MAX(fecha_fin) AS fecha_fin_maxima, (select idfacultad from fcsadm.facultad),ml.`_idlectivo` ,ml.`_idllamado` ,ml.`_geo_id`
from mig_llamados ml where `_idfacultad`  = (select idfacultad from fcsadm.facultad)
group by turno_examen_nombre, anio_academico;

 -- FCM
insert into mig_turnos (turno_examen_nombre,anio_academico,turno_tipo,fecha_inicio,fecha_fin ,`_idfacultad`,`_idlectivo`,`_idllamado`,`_geo_id`)
select turno_examen_nombre,anio_academico, 1 as tipo_turno ,MIN(fecha_inicio) AS fecha_inicio_minima,
    MAX(fecha_fin) AS fecha_fin_maxima, (select idfacultad from fcmadm.facultad),ml.`_idlectivo` ,ml.`_idllamado` ,ml.`_geo_id`
from mig_llamados ml where `_idfacultad`  = (select idfacultad from fcmadm.facultad)
group by turno_examen_nombre, anio_academico;





SELECT 
    mig_llamados.turno_examen_nombre,
    anio_academico,
    '1' AS tipo_turno,
    DATE_FORMAT(MIN(mig_llamados.fecha_inicio), '%d/%m/%Y') AS fecha_inicio,
    DATE_FORMAT(MAX(mig_llamados.fecha_fin), '%d/%m/%Y') AS fecha_fin
FROM mig_llamados 
GROUP BY mig_llamados.turno_examen_nombre, anio_academico;






SELECT 
    REPLACE(
        REPLACE(
            REPLACE(
                REPLACE(
                    REPLACE(
                        REPLACE(
                            REPLACE(
                                REPLACE(
                                    REPLACE(
                                        REPLACE(
                                            REPLACE(
                                                turno_examen_nombre,
                                                'April', 'Abril'
                                            ),
                                            'August', 'Agosto'
                                        ),
                                        'December', 'Diciembre'
                                    ),
                                    'February', 'Febrero'
                                ),
                                'July', 'Julio'
                            ),
                            'June', 'Junio'
                        ),
                        'March', 'Marzo'
                    ),
                    'May', 'Mayo'
                ),
                'November', 'Noviembre'
            ),
            'October', 'Octubre'
        ),
        'September', 'Septiembre'
    ) AS turno_examen_nombre_espanol
FROM mig_turnos mt 
WHERE mt.`_idfacultad` = 14
ORDER BY `_idllamado`

/********************************** NUEVO **********************************************/
select  a.turno_examen_nombre , anio_academico , 1 as tipo_turno, min(fecha) as fecha_inicio , max(fecha) as fecha_fin  from mig_actas_examen a where a.`_idfacultad`  =5 
and a.`_cal_equivalencia`  = 0
group by a.turno_examen_nombre


-- FCJS

select  a.turno_examen_nombre , anio_academico , 1 as tipo_turno, min(fecha) as fecha_inicio , max(fecha) as fecha_fin  from mig_actas_examen a where a.`_idfacultad`   = 3
and a.`_cal_equivalencia`  = 0
group by a.turno_examen_nombre