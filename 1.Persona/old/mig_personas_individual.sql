SELECT 
    a.Apellido,
    a.Nombre,
    a.IDDocumento AS usuario,
    '' AS clave,
    a.Sexo,
    CASE 
        WHEN YEAR(n.fecha) > 2007 THEN '01/01/1900' -- Formato dd/mm/yyyy
        ELSE DATE_FORMAT(n.fecha, '%d/%m/%Y') -- Formato dd/mm/yyyy
    END AS fecha_nacimiento,
    '' AS localidad_nacimiento,
    '' AS localidad_nacim_nombre,
    '' AS partido_nacim_nombre,
    '' AS provincia_nacim_nombre,
    1 AS nacionalidad,
    '' AS fecha_ingreso_pais,
    '' AS pais_origen,
    '54' AS pais_documento,
    d.id_siu AS tipo_documento,
    a.IDDocumento AS nro_documento,
    '' AS cuit_cuil,
    '' AS nivel_estudio,
    '' AS institucion,
    '' AS institucion_otra,
    '' AS colegio,
    '' AS colegio_otro,
    '' AS es_colegio_extranjero,
    '' AS anio_ingreso,
    '' AS anio_egreso,
    '' AS fecha_ingreso,
    '' AS fecha_egreso,
    '' AS titulo,
    '' AS titulo_otro,
    '' AS estado,
    '' AS apellido_p,
    '' AS nombres_p,
    '' AS apellido_m,
    '' AS nombres_m,
    dm.mail_institucional,
    '' AS celular_compania,
    '' AS telefono_codigo_area_cel,
    '' AS telefono_numero_cel,
    '' AS telefono_codigo_area_fijo,
    '' AS telefono_numero_fijo,
    '' AS localidad,
    '' AS localidad_nombre,
    '' AS partido_nombre,
    '' AS provincia_nombre,
    '' AS codigo_postal,
    '' AS barrio,
    '' AS calle,
    '' AS numero,
    '' AS piso,
    '' AS departamento,
    '' AS unidad,
    '' AS estado_civil,
    '' AS cantidad_hijos,
    '' AS cobertura_salud,
    '' AS observaciones_salud,
    '' AS trabajo_existe,
    '' AS trabajo_hora_sem,
    '' AS trabajo_tarea_descripcion,
    '' AS proc_localidad_nombre,
    '' AS proc_partido_nombre,
    '' AS proc_provincia_nombre,
    '' AS proc_codigo_postal,
    '' AS proc_barrio,
    '' AS proc_calle,
    '' AS proc_numero,
    '' AS proc_piso,
    '' AS proc_departamento,
    '' AS proc_unidad,
    '' AS turno_preferido_cursada
FROM 
    fiadm.persona a
LEFT JOIN 
    fiadm.nacimiento n 
    ON a.IDDocumento = n.IDDocumento 
    AND a.IDTipoDoc = n.IDTipoDoc
LEFT JOIN 
    `SIU-SIUM`.documento d 
    ON a.IDTipoDoc = d.id_sium
LEFT JOIN 
    fiadm.domicilio dm
    ON a.IDDocumento = dm.IDDocumento 
    AND a.IDTipoDoc = dm.IDTipoDoc
WHERE 
    a.IDDocumento IN (
,96397600
,38307474
,40372126
,40465294
,40465876
,40731204
,40877324
,41365426
,41967680
,42063246
,43131055
,43213622
,43830028
,44317500
,44878670
,45139538
,45531478
,45532128
,45715838
,46235081
,46398904
,46805791
,47268859
,47269898
,47610518
,47611163
,47697786
,47726796
,47807887
,47809979
,47810641
,47966197
,47966800
,48050689
,48812666
,94187936
,94187944
,95988072
,25260000
,27765971
,28416708
,182298138
,42095513
,46768240
,46660702
,47363368
,39736327
,46890459
,46378254
,45592040
,46131091
,47911067
,22648329
,47711641
,46721898
,47251131
,46224788
,46769800
,45593897
,46850464
,46511771
,37177627
,46038419
,47580906
,46849203
    );
    