-- ======================================================================
-- CONSULTAS DE VERIFICACIÓN DE INTEGRIDAD DE DATOS - MIGRACIÓN CALENDARIO ACADÉMICO
 
-- ======================================================================

-- ======================================================================
-- CONSULTA 1: Verificar turnos en mig_llamados que no existen en mig_turnos 
-- ======================================================================
-- OBJETIVO: Identificar llamados que referencian turnos inexistentes
-- RESULTADO ESPERADO: 0 registros. Si hay resultados, faltan turnos en mig_turnos
-- ======================================================================
SELECT DISTINCT 
    'LLAMADOS SIN TURNO' as tipo_error,
    l.turno_examen_nombre,
    l.anio_academico,
    l._idfacultad,
    COUNT(*) as cantidad_llamados_afectados
FROM mig_llamados l
LEFT JOIN mig_turnos t 
    ON l.turno_examen_nombre = t.turno_examen_nombre 
    AND l.anio_academico = t.anio_academico
    AND t._idfacultad = 4
WHERE l._idfacultad = 4
  AND t.turno_examen_nombre IS NULL
GROUP BY l.turno_examen_nombre, l.anio_academico, l._idfacultad
ORDER BY l.anio_academico DESC, l.turno_examen_nombre;

-- ======================================================================
-- CONSULTA 2: Verificar turnos en mig_mesas que no existen en mig_turnos 
-- ======================================================================
-- OBJETIVO: Identificar mesas que referencian turnos inexistentes
-- RESULTADO ESPERADO: 0 registros. Si hay resultados, faltan turnos en mig_turnos
-- ======================================================================
SELECT DISTINCT 
    'MESAS SIN TURNO' as tipo_error,
    m.turno_examen_nombre,
    m.anio_academico,
    m._idfacultad,
    COUNT(*) as cantidad_mesas_afectadas
FROM mig_mesas m
LEFT JOIN mig_turnos t 
    ON m.turno_examen_nombre = t.turno_examen_nombre 
    AND m.anio_academico = t.anio_academico
    AND t._idfacultad = 4
WHERE m._idfacultad = 4
  AND t.turno_examen_nombre IS NULL
GROUP BY m.turno_examen_nombre, m.anio_academico, m._idfacultad
ORDER BY m.anio_academico DESC, m.turno_examen_nombre;

-- ======================================================================
-- CONSULTA 3: Verificar llamados en mig_llamados_mesa que no existen en mig_llamados 
-- ======================================================================
-- OBJETIVO: Identificar registros de mesa-llamado con llamados inexistentes
-- RESULTADO ESPERADO: 0 registros. Si hay resultados, faltan llamados en mig_llamados
-- ======================================================================
SELECT DISTINCT 
    'MESA-LLAMADO SIN LLAMADO' as tipo_error,
    lm.turno_examen_nombre,
    lm.anio_academico,
    lm.llamado_nombre,
    lm._idfacultad,
    COUNT(*) as cantidad_registros_afectados
FROM mig_llamados_mesa lm
LEFT JOIN mig_llamados l 
    ON lm.turno_examen_nombre = l.turno_examen_nombre 
    AND lm.anio_academico = l.anio_academico
    AND lm.llamado_nombre = l.llamado_nombre
    AND l._idfacultad = 4
WHERE lm._idfacultad = 4
  AND lm.llamado_nombre IS NOT NULL
  AND l.llamado_nombre IS NULL
GROUP BY lm.turno_examen_nombre, lm.anio_academico, lm.llamado_nombre, lm._idfacultad
ORDER BY lm.anio_academico DESC, lm.turno_examen_nombre;

-- ======================================================================
-- CONSULTA 4: Verificar períodos lectivos en mig_comisiones que no existen en mig_periodos_lectivos 
-- ======================================================================
-- OBJETIVO: Identificar comisiones con períodos lectivos inexistentes
-- RESULTADO ESPERADO: 0 registros. Si hay resultados, faltan períodos en mig_periodos_lectivos
-- ======================================================================
SELECT DISTINCT 
    'COMISION SIN PERIODO LECTIVO' as tipo_error,
    c.periodo_lectivo_nombre,
    c.anio_academico,
    c._idfacultad,
    COUNT(*) as cantidad_comisiones_afectadas
FROM mig_comisiones c
LEFT JOIN mig_periodos_lectivos p 
    ON c.periodo_lectivo_nombre = p.nombre 
    AND c.anio_academico = p.anio_academico
    AND p._idfacultad = 4
WHERE c._idfacultad = 4
  AND p.nombre IS NULL
GROUP BY c.periodo_lectivo_nombre, c.anio_academico, c._idfacultad
ORDER BY c.anio_academico DESC, c.periodo_lectivo_nombre;

-- ======================================================================
-- CONSULTA 5: Verificar actividades en mig_comisiones que no tienen código válido 
-- ======================================================================
-- OBJETIVO: Identificar comisiones con códigos de actividad nulos o vacíos
-- RESULTADO ESPERADO: 0 registros. Si hay resultados, faltan códigos de actividad
-- ======================================================================
SELECT 
    'COMISION SIN CODIGO ACTIVIDAD' as tipo_error,
    c.actividad_codigo,
    c.anio_academico,
    c._idfacultad,
    c._idmateria,
    COUNT(*) as cantidad_comisiones
FROM mig_comisiones c
WHERE c._idfacultad = 4
  AND (c.actividad_codigo IS NULL 
    OR c.actividad_codigo = '' 
    OR TRIM(c.actividad_codigo) = '')
GROUP BY c.actividad_codigo, c.anio_academico, c._idfacultad, c._idmateria;

-- ======================================================================
-- CONSULTA 6: Verificar actividades en mig_mesas que no tienen código válido 
-- ======================================================================
-- OBJETIVO: Identificar mesas con códigos de actividad nulos o vacíos
-- RESULTADO ESPERADO: 0 registros. Si hay resultados, faltan códigos de actividad
-- ======================================================================
SELECT 
    'MESA SIN CODIGO ACTIVIDAD' as tipo_error,
    m.actividad_codigo,
    m.anio_academico,
    m._idfacultad,
    m.idmateria,
    COUNT(*) as cantidad_mesas
FROM mig_mesas m
WHERE m._idfacultad = 4
  AND (m.actividad_codigo IS NULL 
    OR m.actividad_codigo = '' 
    OR TRIM(m.actividad_codigo) = '')
GROUP BY m.actividad_codigo, m.anio_academico, m._idfacultad, m.idmateria;

-- ======================================================================
-- CONSULTA 7: Verificar actividades en mig_llamados_mesa que no tienen código válido 
-- ======================================================================
-- OBJETIVO: Identificar llamados-mesa con códigos de actividad nulos o vacíos
-- RESULTADO ESPERADO: 0 registros. Si hay resultados, faltan códigos de actividad
-- ======================================================================
SELECT 
    'LLAMADO-MESA SIN CODIGO ACTIVIDAD' as tipo_error,
    lm.actividad_codigo,
    lm.anio_academico,
    lm._idfacultad,
    lm.idmateria,
    COUNT(*) as cantidad_registros
FROM mig_llamados_mesa lm
WHERE lm._idfacultad = 4
  AND (lm.actividad_codigo IS NULL 
    OR lm.actividad_codigo = '' 
    OR TRIM(lm.actividad_codigo) = '')
GROUP BY lm.actividad_codigo, lm.anio_academico, lm._idfacultad, lm.idmateria;

-- ======================================================================
-- CONSULTA 8: Verificar integridad de fechas en mig_llamados 
-- ======================================================================
-- OBJETIVO: Identificar llamados con fechas inválidas (inicio > fin)
-- RESULTADO ESPERADO: 0 registros. Si hay resultados, corregir fechas
-- ======================================================================
SELECT 
    'LLAMADO FECHAS INVALIDAS' as tipo_error,
    l.turno_examen_nombre,
    l.llamado_nombre,
    l.anio_academico,
    l.fecha_inicio,
    l.fecha_fin,
    DATEDIFF(l.fecha_fin, l.fecha_inicio) as dias_diferencia,
    l._idfacultad
FROM mig_llamados l
WHERE l._idfacultad = 4
  AND l.fecha_inicio > l.fecha_fin
ORDER BY l.anio_academico DESC;

-- ======================================================================
-- CONSULTA 9: Verificar integridad de fechas en mig_turnos 
-- ======================================================================
-- OBJETIVO: Identificar turnos con fechas inválidas (inicio > fin)
-- RESULTADO ESPERADO: 0 registros. Si hay resultados, corregir fechas
-- ======================================================================
SELECT 
    'TURNO FECHAS INVALIDAS' as tipo_error,
    t.turno_examen_nombre,
    t.anio_academico,
    t.fecha_inicio,
    t.fecha_fin,
    DATEDIFF(t.fecha_fin, t.fecha_inicio) as dias_diferencia,
    t._idfacultad
FROM mig_turnos t
WHERE t._idfacultad = 4
  AND t.fecha_inicio > t.fecha_fin
ORDER BY t.anio_academico DESC;

-- ======================================================================
-- CONSULTA 10: Verificar integridad de fechas en mig_periodos_lectivos 
-- ======================================================================
-- OBJETIVO: Identificar períodos lectivos con fechas inválidas
-- RESULTADO ESPERADO: 0 registros. Si hay resultados, corregir fechas
-- ======================================================================
SELECT 
    'PERIODO LECTIVO FECHAS INVALIDAS' as tipo_error,
    p.nombre,
    p.anio_academico,
    p.fecha_inicio,
    p.fecha_fin,
    p.fecha_inicio_dictado,
    p.fecha_fin_dictado,
    CASE 
        WHEN p.fecha_inicio > p.fecha_fin THEN 'Inicio > Fin'
        WHEN p.fecha_inicio_dictado > p.fecha_fin_dictado THEN 'Inicio dictado > Fin dictado'
        WHEN p.fecha_inicio > p.fecha_inicio_dictado THEN 'Inicio > Inicio dictado'
        WHEN p.fecha_publicacion_comision > p.fecha_inicio THEN 'Publicación > Inicio'
        ELSE 'Otra inconsistencia'
    END as tipo_inconsistencia,
    p._idfacultad
FROM mig_periodos_lectivos p
WHERE p._idfacultad = 4
  AND (p.fecha_inicio > p.fecha_fin
    OR p.fecha_inicio_dictado > p.fecha_fin_dictado
    OR p.fecha_inicio > p.fecha_inicio_dictado
    OR p.fecha_publicacion_comision > p.fecha_inicio)
ORDER BY p.anio_academico DESC;

-- ======================================================================
-- CONSULTA 11: Verificar integridad de horas en mig_llamados_mesa 
-- ======================================================================
-- OBJETIVO: Identificar llamados-mesa con horas inválidas (inicio > fin)
-- RESULTADO ESPERADO: 0 registros. Si hay resultados, corregir horas
-- ======================================================================
SELECT 
    'LLAMADO-MESA HORAS INVALIDAS' as tipo_error,
    lm.turno_examen_nombre,
    lm.llamado_nombre,
    lm.mesa_examen_nombre,
    lm.anio_academico,
    lm.fecha,
    lm.hora_inicio,
    lm.hora_fin,
    lm._idfacultad
FROM mig_llamados_mesa lm
WHERE lm._idfacultad = 4
  AND lm.hora_inicio > lm.hora_fin
ORDER BY lm.anio_academico DESC, lm.fecha;

-- ======================================================================
-- CONSULTA 12: Verificar duplicados en mig_turnos 
-- ======================================================================
-- OBJETIVO: Identificar turnos duplicados (mismo nombre, año y facultad)
-- RESULTADO ESPERADO: 0 registros. Si hay resultados, eliminar duplicados
-- ======================================================================
SELECT 
    'TURNOS DUPLICADOS' as tipo_error,
    t.turno_examen_nombre,
    t.anio_academico,
    t._idfacultad,
    COUNT(*) as cantidad_duplicados,
    GROUP_CONCAT(t._id) as ids_turnos
FROM mig_turnos t
WHERE t._idfacultad = 4
GROUP BY t.turno_examen_nombre, t.anio_academico, t._idfacultad
HAVING COUNT(*) > 1
ORDER BY cantidad_duplicados DESC;

-- ======================================================================
-- CONSULTA 13: Verificar duplicados en mig_llamados 
-- ======================================================================
-- OBJETIVO: Identificar llamados duplicados (mismo nombre, turno, año y facultad)
-- RESULTADO ESPERADO: 0 registros. Si hay resultados, eliminar duplicados
-- ======================================================================
SELECT 
    'LLAMADOS DUPLICADOS' as tipo_error,
    l.turno_examen_nombre,
    l.anio_academico,
    l.llamado_nombre,
    l._idfacultad,
    COUNT(*) as cantidad_duplicados,
    GROUP_CONCAT(l._id) as ids_llamados
FROM mig_llamados l
WHERE l._idfacultad = 4
GROUP BY l.turno_examen_nombre, l.anio_academico, l.llamado_nombre, l._idfacultad
HAVING COUNT(*) > 1
ORDER BY cantidad_duplicados DESC;

-- ======================================================================
-- CONSULTA 14: Verificar duplicados en mig_periodos_lectivos 
-- ======================================================================
-- OBJETIVO: Identificar períodos lectivos duplicados (mismo nombre, año y facultad)
-- RESULTADO ESPERADO: 0 registros. Si hay resultados, eliminar duplicados
-- ======================================================================
SELECT 
    'PERIODOS LECTIVOS DUPLICADOS' as tipo_error,
    p.nombre,
    p.anio_academico,
    p._idfacultad,
    COUNT(*) as cantidad_duplicados
FROM mig_periodos_lectivos p
WHERE p._idfacultad = 4
GROUP BY p.nombre, p.anio_academico, p._idfacultad
HAVING COUNT(*) > 1;

-- ======================================================================
-- CONSULTA 15: Verificar consistencia de años académicos 
-- ======================================================================
-- OBJETIVO: Identificar registros con años académicos inconsistentes entre tablas
-- RESULTADO ESPERADO: 0 registros. Si hay resultados, revisar relaciones
-- ======================================================================
SELECT 
    'INCONSISTENCIA AÑOS ACADEMICOS' as tipo_error,
    'mig_llamados vs mig_turnos' as relacion,
    l.anio_academico as año_llamado,
    t.anio_academico as año_turno,
    l.turno_examen_nombre,
    COUNT(*) as cantidad
FROM mig_llamados l
JOIN mig_turnos t ON l.turno_examen_nombre = t.turno_examen_nombre
WHERE l._idfacultad = 4 
  AND t._idfacultad = 4
  AND l.anio_academico != t.anio_academico
GROUP BY l.anio_academico, t.anio_academico, l.turno_examen_nombre
UNION ALL
SELECT 
    'INCONSISTENCIA AÑOS ACADEMICOS' as tipo_error,
    'mig_mesas vs mig_turnos' as relacion,
    m.anio_academico as año_mesa,
    t.anio_academico as año_turno,
    m.turno_examen_nombre,
    COUNT(*) as cantidad
FROM mig_mesas m
JOIN mig_turnos t ON m.turno_examen_nombre = t.turno_examen_nombre
WHERE m._idfacultad = 4 
  AND t._idfacultad = 4
  AND m.anio_academico != t.anio_academico
GROUP BY m.anio_academico, t.anio_academico, m.turno_examen_nombre;

-- ======================================================================
-- CONSULTA 16: Verificar valores nulos en campos obligatorios - mig_comisiones 
-- ======================================================================
-- OBJETIVO: Identificar registros con campos obligatorios nulos
-- RESULTADO ESPERADO: 0 registros en cada sección
-- ======================================================================
SELECT 
    'CAMPOS OBLIGATORIOS NULOS - COMISIONES' as tipo_error,
    'nombre' as campo,
    COUNT(*) as cantidad_nulos
FROM mig_comisiones 
WHERE _idfacultad = 4 
  AND (nombre IS NULL OR nombre = '' OR TRIM(nombre) = '')
UNION ALL
SELECT 
    'CAMPOS OBLIGATORIOS NULOS - COMISIONES',
    'anio_academico',
    COUNT(*)
FROM mig_comisiones 
WHERE _idfacultad = 4 
  AND anio_academico IS NULL
UNION ALL
SELECT 
    'CAMPOS OBLIGATORIOS NULOS - COMISIONES',
    'periodo_lectivo_nombre',
    COUNT(*)
FROM mig_comisiones 
WHERE _idfacultad = 4 
  AND (periodo_lectivo_nombre IS NULL OR periodo_lectivo_nombre = '' OR TRIM(periodo_lectivo_nombre) = '');



-- ======================================================================
-- CONSULTA 17: Verificar valores de tipo_de_mesa en mig_mesas 
-- ======================================================================
-- OBJETIVO: Identificar valores inválidos en tipo_de_mesa (debe ser 0,3,4)
-- RESULTADO ESPERADO: 0 registros. Si hay resultados, corregir valores
-- ======================================================================
SELECT 
    'TIPO MESA INVALIDO' as tipo_error,
    m.tipo_de_mesa,
    m.nombre,
    m.anio_academico,
    m._idfacultad,
    COUNT(*) as cantidad
FROM mig_mesas m
WHERE m._idfacultad = 4
  AND m.tipo_de_mesa NOT IN (0, 3, 4)
GROUP BY m.tipo_de_mesa, m.nombre, m.anio_academico, m._idfacultad;

-- ======================================================================
-- CONSULTA 18: Verificar valores de modalidad en mig_mesas 
-- ======================================================================
-- OBJETIVO: Identificar valores inválidos en modalidad (debe ser 'P' o 'D')
-- RESULTADO ESPERADO: 0 registros. Si hay resultados, corregir valores
-- ======================================================================
SELECT 
    'MODALIDAD INVALIDA' as tipo_error,
    m.modalidad,
    m.nombre,
    m.anio_academico,
    m._idfacultad,
    COUNT(*) as cantidad
FROM mig_mesas m
WHERE m._idfacultad = 4
  AND m.modalidad NOT IN ('P', 'D')
GROUP BY m.modalidad, m.nombre, m.anio_academico, m._idfacultad;

-- ======================================================================
-- CONSULTA 19: Verificar valores de instancia_regular en mig_comisiones 
-- ======================================================================
-- OBJETIVO: Identificar valores inválidos en instancia_regular (debe ser 'S' o 'N')
-- RESULTADO ESPERADO: 0 registros. Si hay resultados, corregir valores
-- ======================================================================
SELECT 
    'INSTANCIA REGULAR INVALIDA' as tipo_error,
    c.instancia_regular,
    c.nombre,
    c.anio_academico,
    c._idfacultad,
    COUNT(*) as cantidad
FROM mig_comisiones c
WHERE c._idfacultad = 4
  AND c.instancia_regular NOT IN ('S', 'N')
GROUP BY c.instancia_regular, c.nombre, c.anio_academico, c._idfacultad;

-- ======================================================================
-- CONSULTA 20: Verificar valores de instancia_promocion en mig_comisiones 
-- ======================================================================
-- OBJETIVO: Identificar valores inválidos en instancia_promocion (debe ser 'S' o 'N')
-- RESULTADO ESPERADO: 0 registros. Si hay resultados, corregir valores
-- ======================================================================
SELECT 
    'INSTANCIA PROMOCION INVALIDA' as tipo_error,
    c.instancia_promocion,
    c.nombre,
    c.anio_academico,
    c._idfacultad,
    COUNT(*) as cantidad
FROM mig_comisiones c
WHERE c._idfacultad = 4
  AND c.instancia_promocion NOT IN ('S', 'N')
GROUP BY c.instancia_promocion, c.nombre, c.anio_academico, c._idfacultad;

-- ======================================================================
-- CONSULTA 21: Resumen general de consistencia por tabla 
-- ======================================================================
-- OBJETIVO: Obtener un resumen de la cantidad de registros por tabla y año
-- RESULTADO ESPERADO: Vista general de distribución de datos para facultad 4
-- ======================================================================
SELECT 
    'mig_turnos' as tabla,
    anio_academico,
    COUNT(*) as total_registros
FROM mig_turnos
WHERE _idfacultad = 4
GROUP BY anio_academico WITH ROLLUP
UNION ALL
SELECT 
    'mig_llamados',
    anio_academico,
    COUNT(*)
FROM mig_llamados
WHERE _idfacultad = 4
GROUP BY anio_academico WITH ROLLUP
UNION ALL
SELECT 
    'mig_mesas',
    anio_academico,
    COUNT(*)
FROM mig_mesas
WHERE _idfacultad = 4
GROUP BY anio_academico WITH ROLLUP
UNION ALL
SELECT 
    'mig_llamados_mesa',
    anio_academico,
    COUNT(*)
FROM mig_llamados_mesa
WHERE _idfacultad = 4
GROUP BY anio_academico WITH ROLLUP
UNION ALL
SELECT 
    'mig_comisiones',
    anio_academico,
    COUNT(*)
FROM mig_comisiones
WHERE _idfacultad = 4
GROUP BY anio_academico WITH ROLLUP
UNION ALL
SELECT 
    'mig_periodos_lectivos',
    anio_academico,
    COUNT(*)
FROM mig_periodos_lectivos
WHERE _idfacultad = 4
GROUP BY anio_academico WITH ROLLUP
ORDER BY tabla, anio_academico;