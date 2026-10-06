-- Ejecutar luego de matriculacion_x_facultad_a_db.py

update mig_alumnos  a set a.plan_version_actual = plan_version_ingreso  where a.plan_version_actual_fecha  = '1901-01-01'


     update `SIU-SIUM`.mig_alumnos_para_SIU set 
                    plan_version_actual = plan_version_ingreso , 
                    plan_version_actual_fecha = null 
                    where plan_version_actual = -1000


SELECT
	legajo,
	tipo_documento,
	nro_documento,
	propuesta,
	plan_version_ingreso,
	plan_version_actual,
	DATE_FORMAT(plan_version_actual_fecha, '%d/%m/%Y') AS plan_version_actual_fecha,
	ubicacion,
	modalidad,
	regular,
	calidad,
	anio_academico,
	DATE_FORMAT(fecha_inscripcion, '%d/%m/%Y') AS fecha_inscripcion,
	estado_inscripcion,
	noreg_anio_academico,
	noreg_fecha,
	noreg_causa,
	pasivo_fecha,
	pasivo_motivo,
	egre_titulo,
	egre_fecha_egreso,
	egre_nro_expediente,
	egre_promedio,
	egre_promedio_sin_aplazos,
	egre_observaciones,
	orientacion,
	division
FROM
	`SIU-SIUM`.mig_alumnos_para_SIU where _idfacultad  = 2;



/*

-- verifica si todos mig_alumnos se encuentran en mig_personas
	 select * from mig_alumnos  a
 left join mig_personas s
 on a.tipo_documento  = s.tipo_documento 
 and a.nro_documento  = s.nro_documento
 where s.nro_documento is null

 */