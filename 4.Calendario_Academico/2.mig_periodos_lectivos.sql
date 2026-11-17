SELECT 
    nombre, 
    descripcion, 
    anio_academico, 
    periodo_generico, 
    DATE_FORMAT(fecha_inicio, '%d/%m/%Y') AS fecha_inicio, 
    DATE_FORMAT(fecha_fin, '%d/%m/%Y') AS fecha_fin, 
    DATE_FORMAT(fecha_inicio_dictado, '%d/%m/%Y') AS fecha_inicio_dictado, 
    DATE_FORMAT(fecha_fin_dictado, '%d/%m/%Y') AS fecha_fin_dictado, 
    DATE_FORMAT(fecha_tope_movimientos, '%d/%m/%Y') AS fecha_tope_movimientos, 
    DATE_FORMAT(fecha_inactivacion, '%d/%m/%Y') AS fecha_inactivacion, 
    DATE_FORMAT(fecha_publicacion_comision, '%d/%m/%Y') AS fecha_publicacion_comision, 
    _idfacultad, 
    _idplan, 
    _idcarrera
FROM mig_periodos_lectivos a
where a._idfacultad   = 1


