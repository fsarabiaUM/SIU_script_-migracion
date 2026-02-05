

-- Consulta para obtener los datos  resultantes del script mig_personas.py



SELECT apellido, nombres, usuario, clave, sexo, 
 DATE_FORMAT(fecha_nacimiento, '%d/%m/%Y') AS   fecha_nacimiento, localidad_nacimiento, localidad_nacim_nombre, partido_nacim_nombre, provincia_nacim_nombre, nacionalidad, fecha_ingreso_pais, pais_origen, pais_documento, tipo_documento, nro_documento, cuit_cuil, nivel_estudio, institucion, institucion_otra, colegio, colegio_otro, es_colegio_extranjero, anio_ingreso, anio_egreso, fecha_ingreso, fecha_egreso, titulo, titulo_otro, estado, apellido_p, nombres_p, apellido_m, nombres_m, email, celular_compania, telefono_codigo_area_cel, telefono_numero_cel, telefono_codigo_area_fijo, telefono_numero_fijo, localidad, localidad_nombre, partido_nombre, provincia_nombre, codigo_postal, barrio, calle, numero, piso, departamento, unidad, estado_civil, cantidad_hijos, cobertura_salud, observaciones_salud, trabajo_existe, trabajo_hora_sem, trabajo_tarea_descripcion, proc_localidad_nombre, proc_partido_nombre, proc_provincia_nombre, proc_codigo_postal, proc_barrio, proc_calle, proc_numero, proc_piso, proc_departamento, proc_unidad, turno_preferido_cursada
FROM `SIU-SIUM`.mig_personas;
