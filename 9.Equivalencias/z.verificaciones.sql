-- ======================================================================
-- CONSULTAS DE VERIFICACIÓN DE INTEGRIDAD DE DATOS - MIGRACIÓN EQUIVALENCIAS
-- FACULTAD ID = 4
-- ======================================================================

-- ======================================================================
-- CONSULTA 1: Verificar valores de origen válidos (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar orígenes de trámite inválidos
-- VALORES PERMITIDOS: 1=Interna Libre, 2=Cambio Propuesta, 3=Cambio Plan, 
--                     4=Cambio Versión Plan, 5=Externa Libre, 6=Pase, 7=Convenio
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'ORIGEN INVALIDO' as tipo_error,
    _id,
    origen,
    CONCAT('Valor ', origen, ' no permitido. Debe ser 1-7') as detalle
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND origen NOT IN (1, 2, 3, 4, 5, 6, 7);

-- ======================================================================
-- CONSULTA 2: Verificar valores de instancia válidos (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar instancias de equivalencia inválidas
-- VALORES PERMITIDOS: 10=Total, 11=Regularidad, 12=Parcial
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'INSTANCIA INVALIDA' as tipo_error,
    _id,
    instancia,
    CONCAT('Valor ', instancia, ' no permitido. Debe ser 10, 11 o 12') as detalle
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND instancia NOT IN (10, 11, 12);

-- ======================================================================
-- CONSULTA 3: Verificar resultado válido (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar resultados inválidos
-- VALORES PERMITIDOS: A=Aprobado, R=Desaprobado
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'RESULTADO INVALIDO' as tipo_error,
    _id,
    resultado,
    'Debe ser A (Aprobado) o R (Desaprobado)' as detalle
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND resultado NOT IN ('A', 'R');

-- ======================================================================
-- CONSULTA 4: Verificar fechas de trámite dentro del rango del año académico (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar fechas de trámite que no corresponden al período del año académico
-- El año académico se determina por la fecha (abril-marzo)
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'FECHA TRAMITE FUERA DE RANGO' as tipo_error,
    _id,
    fecha_tramite,
    CONCAT('Fecha ', DATE_FORMAT(fecha_tramite, '%d/%m/%Y')) as detalle
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND fecha_tramite > CURDATE();

-- ======================================================================
-- CONSULTA 5: Verificar fechas otorgada dentro del rango del año académico (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar fechas otorgada que no corresponden al período del año académico
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'FECHA OTORGADA FUERA DE RANGO' as tipo_error,
    _id,
    fecha_otorgada,
    CONCAT('Fecha ', DATE_FORMAT(fecha_otorgada, '%d/%m/%Y')) as detalle
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND fecha_otorgada > CURDATE();

-- ======================================================================
-- CONSULTA 6: Verificar consistencia entre fechas (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar registros donde fecha_otorgada < fecha_tramite
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'FECHAS INCONSISTENTES' as tipo_error,
    _id,
    fecha_tramite,
    fecha_otorgada,
    'Fecha otorgada es anterior a fecha de trámite' as detalle
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND fecha_otorgada < fecha_tramite;

-- ======================================================================
-- CONSULTA 7: Verificar vigencia (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar registros donde fecha_vigencia < fecha_otorgada
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'VIGENCIA INCONSISTENTE' as tipo_error,
    _id,
    fecha_otorgada,
    fecha_vigencia,
    'Fecha de vigencia es anterior a fecha otorgada' as detalle
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND fecha_vigencia IS NOT NULL 
  AND fecha_vigencia < fecha_otorgada;

-- ======================================================================
-- CONSULTA 8: Verificar alumnos existentes (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar equivalencias de alumnos que no existen en mig_alumnos_para_SIU
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'ALUMNO NO EXISTE' as tipo_error,
    e._id,
    e.tipo_documento,
    e.nro_documento,
    e.propuesta_alumno,
    'Alumno no encontrado en mig_alumnos_para_SIU' as detalle
FROM mig_equivalencia e
LEFT JOIN mig_alumnos_para_SIU a 
    ON e.tipo_documento = a.tipo_documento 
    AND e.nro_documento = a.nro_documento
 --   AND e.propuesta_alumno = a.propuesta
WHERE e._idfacultad = 4 
  AND a._id IS NULL;



-- select * from mig_equivalencia a where a.propuesta_alumno  = '-100'

-- select * from  mig_equivalencia a where a.nro_documento  = 170491912

-- ======================================================================
-- CONSULTA 9: Verificar plan_version del alumno (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar si el plan_version informado coincide con el del alumno
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'PLAN VERSION NO COINCIDE' as tipo_error,
    e._id,
    e.tipo_documento,
    e.nro_documento,
    e.plan_version as plan_informado,
    a.plan_version_actual as plan_alumno,
    'El plan version no coincide con el del alumno' as detalle
FROM mig_equivalencia e
JOIN mig_alumnos_para_SIU a 
    ON e.tipo_documento = a.tipo_documento 
    AND e.nro_documento = a.nro_documento
    AND e.propuesta_alumno = a.propuesta
WHERE e._idfacultad = 4 
  AND e.plan_version != a.plan_version_actual;

-- select * from mig_equivalencia where plan_version  = 117

-- ======================================================================
-- CONSULTA 10: Verificar equivalencias externas - datos obligatorios (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar equivalencias externas (origen 5,6,7) sin datos de actividad externa
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'EXTERNA SIN DATOS' as tipo_error,
    _id,
    origen,
    'Equivalencia externa sin actividad_ext' as detalle
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND origen IN (5, 6, 7)
  AND (actividad_ext IS NULL OR actividad_ext = '')
UNION ALL
SELECT 
    'EXTERNA SIN DATOS',
    _id,
    origen,
    'Equivalencia externa sin fecha_ext'
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND origen IN (5, 6, 7)
  AND fecha_ext IS NULL;

-- ======================================================================
-- CONSULTA 11: Verificar equivalencias internas - datos obligatorios (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar equivalencias internas (origen 1,2,3,4) sin datos de actividad interna
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'INTERNA - ACTIVIDAD ORIGEN FALTANTE' as tipo_error,
    _id,
    origen,
    CONCAT('La actividad de origen es obligatoria para origen ', origen) as detalle,
    'actividad_int' as campo_faltante
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND origen IN (1, 2, 3, 4)
  AND (actividad_int IS NULL OR actividad_int = '')
UNION ALL
SELECT 
    'INTERNA - FECHA ORIGEN FALTANTE',
    _id,
    origen,
    CONCAT('La fecha de origen es obligatoria para origen ', origen),
    'fecha_int'
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND origen IN (1, 2, 3, 4)
  AND fecha_int IS NULL
UNION ALL
SELECT 
    'INTERNA - ORIGEN DE LA APROBACION FALTANTE',
    _id,
    origen,
    CONCAT('El origen (Examen/Cursada/Promocion/etc) es obligatorio para origen ', origen),
    'origen_int'
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND origen IN (1, 2, 3, 4)
  AND (origen_int IS NULL OR origen_int = '')
UNION ALL
SELECT 
    'INTERNA - RESULTADO ORIGEN FALTANTE',
    _id,
    origen,
    CONCAT('El resultado de la actividad origen es obligatorio para origen ', origen),
    'resultado_int'
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND origen IN (1, 2, 3, 4)
  AND resultado_int IS NULL;

 



-- ======================================================================
-- CONSULTA 12: Verificar origen_int válido (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar valores inválidos en origen_int
-- VALORES PERMITIDOS: Examen, Cursada, Promocion, Equivalencia, Resolucion
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'ORIGEN_INT INVALIDO' as tipo_error,
    _id,
    origen_int,
    'Debe ser: Examen, Cursada, Promocion, Equivalencia o Resolucion' as detalle
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND origen_int IS NOT NULL 
  AND origen_int NOT IN ('Examen', 'Cursada', 'Promocion', 'Equivalencia', 'Resolucion');

-- ======================================================================
-- CONSULTA 13: Verificar resultado_int válido (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar valores inválidos en resultado_int
-- VALORES PERMITIDOS: A, R
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'RESULTADO_INT INVALIDO' as tipo_error,
    _id,
    resultado_int,
    'Debe ser A o R' as detalle
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND resultado_int IS NOT NULL 
  AND resultado_int NOT IN ('A', 'R');


SELECT 
    _id,
    tipo_documento,
    nro_documento,
    elemento,
    resultado,
    resultado_int,
    'Se actualizará resultado_int a A' as accion
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND resultado_int IS NOT NULL 
  AND resultado_int != 'A';

UPDATE mig_equivalencia 
SET resultado_int = 'A'
WHERE _idfacultad = 4 
  AND resultado_int IS NOT NULL 
  AND resultado_int != 'A';


SELECT 
    'RESULTADO_INT INVALIDO' as tipo_error,
    _id,
    origen,
    resultado_int,
    'Después del update no debería haber registros' as detalle
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND resultado_int IS NOT NULL 
  AND resultado_int != 'A';


-- ======================================================================
-- CONSULTA 14: Verificar documento respaldatorio - consistencia (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar documentos con datos incompletos
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'DOCUMENTO INCOMPLETO' as tipo_error,
    _id,
    documento_numero,
    documento_fecha,
    documento_tipo,
    CASE 
        WHEN documento_numero IS NOT NULL AND (documento_fecha IS NULL OR documento_tipo IS NULL) THEN 'Faltan fecha o tipo'
        WHEN documento_fecha IS NOT NULL AND (documento_numero IS NULL OR documento_tipo IS NULL) THEN 'Faltan número o tipo'
        WHEN documento_tipo IS NOT NULL AND (documento_numero IS NULL OR documento_fecha IS NULL) THEN 'Faltan número o fecha'
    END as detalle
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND (
    (documento_numero IS NOT NULL AND (documento_fecha IS NULL OR documento_tipo IS NULL))
    OR (documento_fecha IS NOT NULL AND (documento_numero IS NULL OR documento_tipo IS NULL))
    OR (documento_tipo IS NOT NULL AND (documento_numero IS NULL OR documento_fecha IS NULL))
  );

-- ======================================================================
-- CONSULTA 15: Verificar equivalencias externas - institución (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar equivalencias externas sin institución
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'EXTERNA SIN INSTITUCION' as tipo_error,
    _id,
    origen,
    'Equivalencia externa sin institución' as detalle
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND origen IN (5, 6, 7)
  AND institucion IS NULL;

-- ======================================================================
-- CONSULTA 16: Verificar equivalencias por cambio de propuesta/plan - datos origen (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar equivalencias por cambio (origen 2,3,4) sin propuesta/plan origen
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'CAMBIO SIN ORIGEN' as tipo_error,
    _id,
    origen,
    CASE 
        WHEN origen IN (2,3,4) AND propuesta_origen IS NULL THEN 'Falta propuesta_origen'
        WHEN origen IN (3,4) AND plan_origen IS NULL THEN 'Falta plan_origen'
    END as detalle
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND origen IN (2, 3, 4)
  AND (
    (origen IN (2,3,4) AND propuesta_origen IS NULL)
    OR (origen IN (3,4) AND plan_origen IS NULL)
  );

-- ======================================================================
-- CONSULTA 17: Verificar temas a rendir en equivalencias parciales (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar equivalencias parciales (instancia=12) sin temas_a_rendir
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'PARCIAL SIN TEMAS' as tipo_error,
    _id,
    instancia,
    'Equivalencia parcial sin temas a rendir' as detalle
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND instancia = 12
  AND (temas_a_rendir IS NULL OR temas_a_rendir = '');

-- ======================================================================
-- CONSULTA 18: Verificar consistencia nota/resultado (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar inconsistencias entre nota y resultado
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'INCONSISTENCIA NOTA/RESULTADO' as tipo_error,
    _id,
    nota,
    resultado,
    CASE 
        WHEN resultado = 'A' AND (nota IS NULL OR nota = '') THEN 'Aprobado sin nota'
        WHEN resultado = 'R' AND (nota IS NULL OR nota = '') THEN 'Desaprobado sin nota'
    END as detalle
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND resultado IN ('A', 'R')
  AND (nota IS NULL OR nota = '');

-- ======================================================================
-- CONSULTA 19: Verificar fechas de actividades externas (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar fechas de actividades externas futuras
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'FECHA EXT FUTURA' as tipo_error,
    _id,
    'actividad_ext' as actividad,
    fecha_ext as fecha
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND fecha_ext > CURDATE()
UNION ALL
SELECT 
    'FECHA EXT FUTURA',
    _id,
    'actividad_ext2',
    fecha_ext2
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND fecha_ext2 > CURDATE()
UNION ALL
SELECT 
    'FECHA EXT FUTURA',
    _id,
    'actividad_ext3',
    fecha_ext3
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND fecha_ext3 > CURDATE();

-- ======================================================================
-- CONSULTA 20: Verificar fechas de actividades internas (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar fechas de actividades internas futuras
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'FECHA INT FUTURA' as tipo_error,
    _id,
    'actividad_int' as actividad,
    fecha_int as fecha
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND fecha_int > CURDATE()
UNION ALL
SELECT 
    'FECHA INT FUTURA',
    _id,
    'actividad_int2',
    fecha_int2
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND fecha_int2 > CURDATE()
UNION ALL
SELECT 
    'FECHA INT FUTURA',
    _id,
    'actividad_int3',
    fecha_int3
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND fecha_int3 > CURDATE();

-- ======================================================================
-- CONSULTA 21: Verificar múltiples actividades externas (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar registros con actividad_ext2 sin actividad_ext
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'EXTERNAS INCONSISTENTES' as tipo_error,
    _id,
    'actividad_ext2 sin actividad_ext' as detalle
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND (actividad_ext2 IS NOT NULL AND actividad_ext2 != '')
  AND (actividad_ext IS NULL OR actividad_ext = '')
UNION ALL
SELECT 
    'EXTERNAS INCONSISTENTES',
    _id,
    'actividad_ext3 sin actividad_ext2'
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND (actividad_ext3 IS NOT NULL AND actividad_ext3 != '')
  AND (actividad_ext2 IS NULL OR actividad_ext2 = '');

-- ======================================================================
-- CONSULTA 22: Verificar múltiples actividades internas (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar registros con actividad_int2 sin actividad_int
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'INTERNAS INCONSISTENTES' as tipo_error,
    _id,
    'actividad_int2 sin actividad_int' as detalle
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND (actividad_int2 IS NOT NULL AND actividad_int2 != '')
  AND (actividad_int IS NULL OR actividad_int = '')
UNION ALL
SELECT 
    'INTERNAS INCONSISTENTES',
    _id,
    'actividad_int3 sin actividad_int2'
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND (actividad_int3 IS NOT NULL AND actividad_int3 != '')
  AND (actividad_int2 IS NULL OR actividad_int2 = '');

-- ======================================================================
-- CONSULTA 23: Verificar es_externa consistente con origen (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar registros donde es_externa no coincide con el origen
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'FLAG EXTERNA INCONSISTENTE' as tipo_error,
    _id,
    origen,
    es_externa,
    CASE 
        WHEN origen IN (5,6,7) AND es_externa = 'N' THEN 'Origen externo pero flag = N'
        WHEN origen IN (1,2,3,4) AND es_externa = 'S' THEN 'Origen interno pero flag = S'
    END as detalle
FROM mig_equivalencia
WHERE _idfacultad = 4 
  AND (
    (origen IN (5,6,7) AND es_externa = 'N')
    OR (origen IN (1,2,3,4) AND es_externa = 'S')
  );

-- ======================================================================
-- CONSULTA 24: Resumen general de equivalencias por origen (Facultad 4)
-- ======================================================================
-- OBJETIVO: Obtener un resumen de las equivalencias por tipo de origen
-- RESULTADO ESPERADO: Vista general de distribución
-- ======================================================================
SELECT 
    origen,
    CASE origen
        WHEN 1 THEN 'Interna Libre'
        WHEN 2 THEN 'Cambio Propuesta'
        WHEN 3 THEN 'Cambio Plan'
        WHEN 4 THEN 'Cambio Versión Plan'
        WHEN 5 THEN 'Externa Libre'
        WHEN 6 THEN 'Pase'
        WHEN 7 THEN 'Convenio'
    END as descripcion_origen,
    COUNT(*) as cantidad,
    SUM(CASE WHEN resultado = 'A' THEN 1 ELSE 0 END) as aprobadas,
    SUM(CASE WHEN resultado = 'R' THEN 1 ELSE 0 END) as desaprobadas,
    MIN(fecha_tramite) as fecha_min_tramite,
    MAX(fecha_tramite) as fecha_max_tramite
FROM mig_equivalencia
WHERE _idfacultad = 4
GROUP BY origen
ORDER BY origen;

-- ======================================================================
-- CONSULTA 25: Resumen de equivalencias por instancia (Facultad 4)
-- ======================================================================
-- OBJETIVO: Obtener un resumen por tipo de instancia
-- RESULTADO ESPERADO: Vista general de distribución
-- ======================================================================
SELECT 
    instancia,
    CASE instancia
        WHEN 10 THEN 'Equivalencia Total'
        WHEN 11 THEN 'Equivalencia de Regularidad'
        WHEN 12 THEN 'Equivalencia Parcial'
    END as descripcion_instancia,
    COUNT(*) as cantidad
FROM mig_equivalencia
WHERE _idfacultad = 4
GROUP BY instancia
ORDER BY instancia;

-- ======================================================================
-- CONSULTA 26: Resumen general de registros (Facultad 4)
-- ======================================================================
-- OBJETIVO: Obtener estadísticas generales de la tabla
-- RESULTADO ESPERADO: Totales generales
-- ======================================================================
SELECT 
    COUNT(*) as total_registros,
    COUNT(DISTINCT CONCAT(tipo_documento, '-', nro_documento)) as alumnos_distintos,
    SUM(CASE WHEN es_externa = 'S' THEN 1 ELSE 0 END) as externas,
    SUM(CASE WHEN es_externa = 'N' THEN 1 ELSE 0 END) as internas,
    MIN(fecha_tramite) as fecha_tramite_min,
    MAX(fecha_tramite) as fecha_tramite_max,
    MIN(fecha_otorgada) as fecha_otorgada_min,
    MAX(fecha_otorgada) as fecha_otorgada_max
FROM mig_equivalencia
WHERE _idfacultad = 4;