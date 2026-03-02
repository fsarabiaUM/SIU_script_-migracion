-- ======================================================================
-- CONSULTAS DE VERIFICACIÓN DE INTEGRIDAD DE DATOS - MIGRACIÓN ACTAS
-- FACULTAD ID = 4
-- ======================================================================

-- ======================================================================
-- CONSULTA 1: Verificar libros de actas duplicados (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar libros de actas con mismo número
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'LIBROS DUPLICADOS' as tipo_error,
    nro_libro,
    COUNT(*) as cantidad_duplicados,
    GROUP_CONCAT(id) as ids_libros
FROM mig_libros_de_actas
WHERE _idfacultad = 4
GROUP BY nro_libro
HAVING COUNT(*) > 1;

-- ======================================================================
-- CONSULTA 2: Verificar alcances válidos en libros de actas (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar libros sin ningún alcance definido
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'LIBRO SIN ALCANCE' as tipo_error,
    nro_libro,
    nombre,
    alcance_acta_regular,
    alcance_acta_promocion,
    alcance_acta_examen
FROM mig_libros_de_actas
WHERE _idfacultad = 4
  AND alcance_acta_regular = 'N' 
  AND alcance_acta_promocion = 'N' 
  AND alcance_acta_examen = 'N';

-- ======================================================================
-- CONSULTA 3: Verificar valores de alcance válidos (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar valores inválidos en campos de alcance (deben ser 'S' o 'N')
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'ALCANCE INVALIDO' as tipo_error,
    nro_libro,
    'alcance_acta_regular' as campo,
    alcance_acta_regular as valor
FROM mig_libros_de_actas
WHERE _idfacultad = 4 AND alcance_acta_regular NOT IN ('S', 'N')
UNION ALL
SELECT 
    'ALCANCE INVALIDO',
    nro_libro,
    'alcance_acta_promocion',
    alcance_acta_promocion
FROM mig_libros_de_actas
WHERE _idfacultad = 4 AND alcance_acta_promocion NOT IN ('S', 'N')
UNION ALL
SELECT 
    'ALCANCE INVALIDO',
    nro_libro,
    'alcance_acta_examen',
    alcance_acta_examen
FROM mig_libros_de_actas
WHERE _idfacultad = 4 AND alcance_acta_examen NOT IN ('S', 'N');

-- ======================================================================
-- CONSULTA 4: Verificar fechas de activación y vigencia (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar libros con fechas inconsistentes
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'FECHAS INCONSISTENTES' as tipo_error,
    nro_libro,
    fecha_activacion,
    fecha_fin_vigencia
FROM mig_libros_de_actas
WHERE _idfacultad = 4
  AND fecha_activacion IS NOT NULL 
  AND fecha_fin_vigencia IS NOT NULL
  AND fecha_activacion > fecha_fin_vigencia;

-- ======================================================================
-- CONSULTA 5: Verificar libros activos/inactivos (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar valores inválidos en es_libro_activo (debe ser 'S' o 'N')
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'ESTADO LIBRO INVALIDO' as tipo_error,
    nro_libro,
    es_libro_activo
FROM mig_libros_de_actas
WHERE _idfacultad = 4 AND es_libro_activo NOT IN ('S', 'N');

-- ======================================================================
-- CONSULTA 6: Verificar actas de cursada/promoción - origen válido (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar valores inválidos en origen (debe ser 'R' o 'P')
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'ORIGEN INVALIDO' as tipo_error,
    _id,
    origen,
    nro_acta
FROM mig_acta_cursada_promocion
WHERE _IDFacultad = 4 AND origen NOT IN ('R', 'P');

-- ======================================================================
-- CONSULTA 7: Verificar actas de cursada/promoción - fechas (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar fechas inválidas o futuras
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'FECHA FUERA DE RANGO ACADEMICO' as tipo_error,
    _id,
    nro_acta,
    fecha,
    anio_academico,
    CONCAT('La fecha ', DATE_FORMAT(fecha, '%d/%m/%Y'), 
           ' no corresponde al año académico ', anio_academico,
           ' (desde 01/04/', anio_academico, ' hasta 30/03/', anio_academico+1, ')') as detalle,
    -- Mostrar la fecha sugerida para corrección
    STR_TO_DATE(CONCAT('01/03/', anio_academico+1), '%d/%m/%Y') as fecha_sugerida
FROM mig_acta_cursada_promocion 
WHERE _IDFacultad = 4 
  AND NOT (
      -- Fechas entre el 1 de abril del año académico y el 30 de marzo del año siguiente
      (fecha >= STR_TO_DATE(CONCAT('01/04/', anio_academico), '%d/%m/%Y') 
       AND fecha <= STR_TO_DATE(CONCAT('30/03/', anio_academico+1), '%d/%m/%Y'))
  )
ORDER BY fecha;


									
			UPDATE mig_acta_cursada_promocion 
			SET fecha = STR_TO_DATE(CONCAT('01/03/', anio_academico+1), '%d/%m/%Y')
			WHERE _id IN (
			    SELECT _id FROM (
			        SELECT _id
			        FROM mig_acta_cursada_promocion
			        WHERE _IDFacultad = 4 
			          AND NOT (
			              (fecha >= STR_TO_DATE(CONCAT('01/04/', anio_academico), '%d/%m/%Y') 
			               AND fecha <= STR_TO_DATE(CONCAT('30/03/', anio_academico+1), '%d/%m/%Y'))
			          )
			    ) AS ids_a_actualizar
			);

-- ======================================================================
-- CONSULTA 8: Verificar actas de cursada/promoción - renglones_folio (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar renglones_folio inválidos (debe ser > 0)
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'RENGLONES FOLIO INVALIDO' as tipo_error,
    _id,
    nro_acta,
    renglones_folio
FROM mig_acta_cursada_promocion
WHERE _IDFacultad = 4 AND (renglones_folio IS NULL OR renglones_folio <= 0);

-- ======================================================================
-- CONSULTA 9: Verificar actas de cursada/promoción - resultado válido (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar resultados inválidos
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'RESULTADO INVALIDO' as tipo_error,
    _id,
    nro_acta,
    resultado
FROM mig_acta_cursada_promocion
WHERE _IDFacultad = 4 AND resultado NOT IN ('A', 'R', 'U');

-- ======================================================================
-- CONSULTA 10: Verificar actas de cursada/promoción - alumnos sin documento válido (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar registros con documento nulo o vacío
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'ALUMNO SIN DOCUMENTO' as tipo_error,
    _id,
    nro_acta,
    tipo_documento,
    nro_documento
FROM mig_acta_cursada_promocion
WHERE _IDFacultad = 4 
  AND (nro_documento IS NULL OR nro_documento = '' OR TRIM(nro_documento) = '');

-- ======================================================================
-- CONSULTA 11: Verificar actas de cursada/promoción - consistencia de folios (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar registros con folio_fisico pero sin folio o renglon
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'FOLIO INCONSISTENTE' as tipo_error,
    _id,
    nro_acta,
    folio_fisico,
    folio,
    renglon
FROM mig_acta_cursada_promocion
WHERE _IDFacultad = 4 
  AND folio_fisico IS NOT NULL 
  AND (folio IS NULL OR renglon IS NULL);

-- ======================================================================
-- CONSULTA 12: Verificar actas de examen - cabeceras duplicadas (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar actas de examen duplicadas
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'ACTAS EXAMEN DUPLICADAS' as tipo_error,
    nro_acta,
    anio_academico,
    turno_examen_nombre,
    mesa_examen_nombre,
    fecha,
    COUNT(*) as cantidad_duplicados
FROM mig_actas_examen
WHERE _idfacultad = 4
GROUP BY nro_acta, anio_academico, turno_examen_nombre, mesa_examen_nombre, fecha,_iddocumento 
HAVING COUNT(*) > 1;

-- ======================================================================
-- CONSULTA 13: Verificar actas de examen - estado válido (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar estados inválidos (debe ser 'A' o 'C')
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'ESTADO ACTA INVALIDO' as tipo_error,
    id,
    nro_acta,
    estado
FROM mig_actas_examen
WHERE _idfacultad = 4 AND estado NOT IN ('A', 'C');

-- ======================================================================
-- CONSULTA 14: Verificar actas de examen - fechas (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar fechas inválidas o futuras
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'FECHA FUERA DE RANGO ACADEMICO' as tipo_error,
    id,
    nro_acta,
    fecha,
    anio_academico,
    CONCAT('La fecha ', DATE_FORMAT(fecha, '%d/%m/%Y'), 
           ' no corresponde al año académico ', anio_academico,
           ' (desde 01/04/', anio_academico, ' hasta 30/03/', anio_academico+1, ')') as detalle,
    -- Mostrar la fecha sugerida para corrección
    STR_TO_DATE(CONCAT('01/03/', anio_academico+1), '%d/%m/%Y') as fecha_sugerida
FROM mig_actas_examen mae 
WHERE _IDFacultad = 4 
  AND NOT (
      -- Fechas entre el 1 de abril del año académico y el 30 de marzo del año siguiente
      (fecha >= STR_TO_DATE(CONCAT('01/04/', anio_academico), '%d/%m/%Y') 
       AND fecha <= STR_TO_DATE(CONCAT('30/03/', anio_academico+1), '%d/%m/%Y'))
  )
ORDER BY fecha;


									
			UPDATE mig_actas_examen 
			SET fecha = STR_TO_DATE(CONCAT('01/03/', anio_academico+1), '%d/%m/%Y')
			WHERE id IN (
			    SELECT id FROM (
			        SELECT id
			        FROM mig_actas_examen
			        WHERE _IDFacultad = 4 
			          AND NOT (
			              (fecha >= STR_TO_DATE(CONCAT('01/04/', anio_academico), '%d/%m/%Y') 
			               AND fecha <= STR_TO_DATE(CONCAT('30/03/', anio_academico+1), '%d/%m/%Y'))
			          )
			    ) AS ids_a_actualizar
			);

-- ======================================================================
-- CONSULTA 15: Verificar actas de examen - renglones_folio (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar renglones_folio inválidos (debe ser > 0)
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'RENGLONES FOLIO INVALIDO' as tipo_error,
    id,
    nro_acta,
    renglones_folio
FROM mig_actas_examen
WHERE _idfacultad = 4 AND (renglones_folio IS NULL OR renglones_folio <= 0);

-- ======================================================================
-- CONSULTA 16: Verificar actas de examen detalle - registros sin cabecera (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar detalles de acta que no tienen cabecera correspondiente
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT DISTINCT
    'DETALLE SIN CABECERA' as tipo_error,
    d.nro_acta,
    d.anio_academico,
    d.turno_examen_nombre,
    d.mesa_examen_nombre,
    d.fecha,
    COUNT(*) as cantidad_detalles
FROM mig_actas_examen_detalle d
LEFT JOIN mig_actas_examen c 
    ON d.nro_acta = c.nro_acta 
    AND d.anio_academico = c.anio_academico
    AND d.fecha = c.fecha
WHERE d._idfacultad = 4 AND c.id IS NULL
GROUP BY d.nro_acta, d.anio_academico, d.turno_examen_nombre, d.mesa_examen_nombre, d.fecha;

-- ======================================================================
-- CONSULTA 17: Verificar actas de examen detalle - tipo_inscripcion válido (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar tipos de inscripción inválidos (debe ser 3 o 4)
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'TIPO INSCRIPCION INVALIDO' as tipo_error,
    d._id,
    d.nro_acta,
    d._tipo_inscripcion
FROM mig_actas_examen_detalle d
WHERE d._idfacultad = 4 AND d._tipo_inscripcion NOT IN (3, 4);

-- ======================================================================
-- CONSULTA 18: Verificar actas de examen detalle - resultado válido (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar resultados inválidos
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'RESULTADO INVALIDO' as tipo_error,
    d._id,
    d.nro_acta,
    d.resultado
FROM mig_actas_examen_detalle d
WHERE d._idfacultad = 4 AND d.resultado NOT IN ('A', 'R', 'U');

-- ======================================================================
-- CONSULTA 19: Verificar actas de examen detalle - consistencia nota/resultado (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar inconsistencias entre nota y resultado
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'INCONSISTENCIA NOTA/RESULTADO' as tipo_error,
    d._id,
    d.nro_acta,
    d._nota,
    d.resultado,
    CASE 
        WHEN d.resultado = 'U' AND d._nota IS NOT NULL AND d._nota != '' THEN 'Ausente con nota'
        WHEN d.resultado IN ('A', 'R') AND (d._nota IS NULL OR d._nota = '') THEN 'Aprobado/Reprobado sin nota'
    END as detalle
FROM mig_actas_examen_detalle d
WHERE d._idfacultad = 4
  AND ((d.resultado = 'U' AND d._nota IS NOT NULL AND d._nota != '')
    OR (d.resultado IN ('A', 'R') AND (d._nota IS NULL OR d._nota = '')));

-- ======================================================================
-- CONSULTA 20: Verificar alumnos existentes en mig_alumnos_para_SIU (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar alumnos en actas que no existen en la tabla de alumnos
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'ALUMNO NO EXISTE' as tipo_error,
    'Acta Cursada' as origen,
    a._id,
    a.nro_acta,
    a.tipo_documento,
    a.nro_documento,
    a.propuesta
FROM mig_acta_cursada_promocion a
LEFT JOIN mig_alumnos_para_SIU al 
    ON a.tipo_documento = al.tipo_documento 
    AND a.nro_documento = al.nro_documento
    AND a.propuesta = al.propuesta
WHERE a._IDFacultad = 4 AND al._id IS NULL
UNION ALL
SELECT 
    'ALUMNO NO EXISTE',
    'Acta Examen',
    d._id,
    d.nro_acta,
    d._idtipodoc,
    d._iddocumento,
    d._propuesta
FROM mig_actas_examen_detalle d
LEFT JOIN mig_alumnos_para_SIU al 
    ON d._idtipodoc = al.tipo_documento 
    AND d._iddocumento = al.nro_documento
    AND d._propuesta = al.propuesta
WHERE d._idfacultad = 4 AND al._id IS NULL;

-- ======================================================================
-- CONSULTA 21: Verificar personas existentes para los alumnos (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar alumnos sin registro en mig_personas
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'PERSONA NO EXISTE' as tipo_error,
    'Alumno' as origen,
    a._id,
    a.tipo_documento,
    a.nro_documento
FROM mig_alumnos_para_SIU a
LEFT JOIN CARGADOS_mig_personas  p 
    ON a.tipo_documento = p.tipo_documento 
    AND a.nro_documento = p.nro_documento
WHERE a._idfacultad = 4 AND p.nro_documento IS NULL;

-- ======================================================================
-- CONSULTA 22: Verificar consistencia de libros entre actas (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar actas que referencian libros inexistentes
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'LIBRO NO EXISTE' as tipo_error,
    'Acta Cursada' as origen,
    a._id,
    a.nro_acta,
    a.nro_libro
FROM mig_acta_cursada_promocion a
LEFT JOIN mig_libros_de_actas l 
    ON a.nro_libro = l.nro_libro 
    AND a._IDFacultad = l._idfacultad
WHERE a._IDFacultad = 4 AND l.id IS NULL
UNION ALL
SELECT 
    'LIBRO NO EXISTE',
    'Acta Examen',
    c.id,
    c.nro_acta,
    c.nro_libro
FROM mig_actas_examen c
LEFT JOIN mig_libros_de_actas l 
    ON c.nro_libro = l.nro_libro 
    AND c._idfacultad = l._idfacultad
WHERE c._idfacultad = 4 AND l.id IS NULL;

-- ======================================================================
-- CONSULTA 23: Verificar alcance de libros según tipo de acta (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar actas en libros que no corresponden al tipo
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'LIBRO SIN ALCANCE ADECUADO' as tipo_error,
    'Acta Regular' as tipo_acta,
    a._id,
    a.nro_acta,
    a.nro_libro
FROM mig_acta_cursada_promocion a
JOIN mig_libros_de_actas l ON a.nro_libro = l.nro_libro AND a._IDFacultad = l._idfacultad
WHERE a._IDFacultad = 4 
  AND a.origen = 'R' 
  AND l.alcance_acta_regular = 'N'
UNION ALL
SELECT 
    'LIBRO SIN ALCANCE ADECUADO',
    'Acta Promocion',
    a._id,
    a.nro_acta,
    a.nro_libro
FROM mig_acta_cursada_promocion a
JOIN mig_libros_de_actas l ON a.nro_libro = l.nro_libro AND a._IDFacultad = l._idfacultad
WHERE a._IDFacultad = 4 
  AND a.origen = 'P' 
  AND l.alcance_acta_promocion = 'N'
UNION ALL
SELECT 
    'LIBRO SIN ALCANCE ADECUADO',
    'Acta Examen',
    c.id,
    c.nro_acta,
    c.nro_libro
FROM mig_actas_examen c
JOIN mig_libros_de_actas l ON c.nro_libro = l.nro_libro AND c._idfacultad = l._idfacultad
WHERE c._idfacultad = 4 AND l.alcance_acta_examen = 'N';

-- ======================================================================
-- CONSULTA 24: Verificar folios físicos consistentes por acta (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar actas con mezcla de folio_fisico informado y no informado
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'FOLIOS INCONSISTENTES POR ACTA' as tipo_error,
    'Acta Cursada' as origen,
    nro_acta,
    SUM(CASE WHEN folio_fisico IS NOT NULL THEN 1 ELSE 0 END) as con_folio,
    SUM(CASE WHEN folio_fisico IS NULL THEN 1 ELSE 0 END) as sin_folio
FROM mig_acta_cursada_promocion
WHERE _IDFacultad = 4
GROUP BY nro_acta
HAVING SUM(CASE WHEN folio_fisico IS NOT NULL THEN 1 ELSE 0 END) > 0 AND SUM(CASE WHEN folio_fisico IS NULL THEN 1 ELSE 0 END) > 0
UNION ALL
SELECT 
    'FOLIOS INCONSISTENTES POR ACTA',
    'Acta Examen',
    nro_acta,
    SUM(CASE WHEN _folio_fisico IS NOT NULL THEN 1 ELSE 0 END),
    SUM(CASE WHEN _folio_fisico IS NULL THEN 1 ELSE 0 END)
FROM mig_actas_examen_detalle
WHERE _idfacultad = 4
GROUP BY nro_acta
HAVING   SUM(CASE WHEN _folio_fisico IS NOT NULL THEN 1 ELSE 0 END) > 0 AND SUM(CASE WHEN _folio_fisico IS NULL THEN 1 ELSE 0 END) > 0;

-- ======================================================================
-- CONSULTA 25: Resumen general de datos por tabla (Facultad 4)
-- ======================================================================
-- OBJETIVO: Obtener un resumen de la cantidad de registros por tabla
-- RESULTADO ESPERADO: Vista general de distribución de datos
-- ======================================================================
SELECT 
    'mig_libros_de_actas' as tabla,
    COUNT(*) as total_registros,
    SUM(CASE WHEN es_libro_activo = 'S' THEN 1 ELSE 0 END) as activos,
    SUM(CASE WHEN es_libro_activo = 'N' THEN 1 ELSE 0 END) as inactivos
FROM mig_libros_de_actas
WHERE _idfacultad = 4
UNION ALL
SELECT 
    'mig_acta_cursada_promocion',
    COUNT(*),
    SUM(CASE WHEN origen = 'R' THEN 1 ELSE 0 END),
    SUM(CASE WHEN origen = 'P' THEN 1 ELSE 0 END)
FROM mig_acta_cursada_promocion
WHERE _IDFacultad = 4
UNION ALL
SELECT 
    'mig_actas_examen',
    COUNT(*),
    SUM(CASE WHEN estado = 'A' THEN 1 ELSE 0 END),
    SUM(CASE WHEN estado = 'C' THEN 1 ELSE 0 END)
FROM mig_actas_examen
WHERE _idfacultad = 4
UNION ALL
SELECT 
    'mig_actas_examen_detalle',
    COUNT(*),
    SUM(CASE WHEN resultado = 'A' THEN 1 ELSE 0 END),
    SUM(CASE WHEN resultado = 'R' THEN 1 ELSE 0 END)
FROM mig_actas_examen_detalle
WHERE _idfacultad = 4
UNION ALL
SELECT 
    'mig_alumnos_para_SIU',
    COUNT(*),
    NULL,
    NULL
FROM mig_alumnos_para_SIU
WHERE _idfacultad = 4;

-- ======================================================================
-- CONSULTA 26: Verificar alumnos duplicados en mig_alumnos_para_SIU (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar alumnos duplicados (mismo documento y propuesta)
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'ALUMNOS DUPLICADOS' as tipo_error,
    tipo_documento,
    nro_documento,
    propuesta,
    COUNT(*) as cantidad_duplicados,
    GROUP_CONCAT(_id) as ids_alumnos
FROM mig_alumnos_para_SIU
WHERE _idfacultad = 4
GROUP BY tipo_documento, nro_documento, propuesta
HAVING COUNT(*) > 1;

-- ======================================================================
-- CONSULTA 27: Verificar valores de calidad y regular en alumnos (Facultad 4)
-- ======================================================================
-- OBJETIVO: Identificar valores inválidos en campos calidad y regular
-- RESULTADO ESPERADO: 0 registros
-- ======================================================================
SELECT 
    'VALOR INVALIDO EN ALUMNO' as tipo_error,
    _id,
    'calidad' as campo,
    calidad as valor
FROM mig_alumnos_para_SIU
WHERE _idfacultad = 4 AND calidad NOT IN ('R', 'L', 'E')
UNION ALL
SELECT 
    'VALOR INVALIDO EN ALUMNO',
    _id,
    'regular',
    regular
FROM mig_alumnos_para_SIU
WHERE _idfacultad = 4 AND regular NOT IN ('S', 'N');