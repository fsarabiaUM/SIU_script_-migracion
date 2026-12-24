# Registro de validaciones de migracion

Fecha: 2026-12-21
Base: MySQL `SIU-SIUM` (`tales.um.edu.ar`)

Las consultas de este registro se ejecutaron en modo lectura
(`SET SESSION TRANSACTION READ ONLY`). Las altas/actualizaciones puntuales de
`mig_alumnos` y `mig_alumnos_para_SIU` se hicieron aparte, con autorizacion
explicita.

## 1. FCE: actas de examen sin alumno

### Consulta de control

```sql
SELECT a.*
FROM mig_actas_examen_detalle a
LEFT JOIN mig_alumnos_para_SIU al
  ON a._idtipodocumento_siu = al.tipo_documento
 AND a._iddocumento = al.nro_documento
 AND a._propuesta = al.propuesta
WHERE a._idfacultad = 5
  AND al._id IS NULL;
```

Resultado antes de los inserts: **10 detalles sin alumno**.

- `42307103`: 2 actas.
- `42862645`: 1 acta.
- `690117`: 7 actas.

IDs de detalle: `34449815`, `34450404`, `34452377`, `34450689`, `34450833`,
`34451195`, `34451315`, `34451894`, `34451951`, `34452296`.

### Causa

`mig_alumnos` / `mig_alumnos_para_SIU` estaban desactualizados respecto de
`SIU-SIUM.SIUM_fceadm_inscripcion`. El staging tenia 871 filas del lectivo 37 y
`mig_alumnos` 833. Faltaban `42307103` y `42862645`; `690117` tenia la propuesta
anterior (27/carrera 1/plan 214) en lugar de la actual (28/carrera 2/plan 215).

### Registros agregados

En `mig_alumnos` y `mig_alumnos_para_SIU`:

- `42307103`: `_id=846636`, tipo 0, propuesta 28, carrera 2, plan 215,
  fecha 2026-09-10, lectivos 37/37.
- `42862645`: `_id=846637`, tipo 0, propuesta 27, carrera 1, plan 214,
  fecha 2026-09-10, lectivos 37/37.
- `690117`: nuevo `_id=846638`, tipo 90, propuesta 28, carrera 2, plan 215,
  fecha 2026-10-13. El registro original (`_id=737480`, propuesta 27/carrera 1/plan 214)
  se dejo intacto.

Reejecucion posterior a los inserts: **0 detalles FCE sin alumno**.

### Bugs detectados

- `8.Actas/z.validaciones.sql` CONSULTA 20 usa `_idtipodoc`; debe usar
  `_idtipodocumento_siu`.
- Numeracion FCE cursada: `500284` colisiona con `negocio.sga_actas`
  (`id_acta` 44168 y 44204, anio 2020); el valor esperado es `500719`.
  FCE examen `515226` esta libre.

## 2. FCJS: equivalencias (`_idfacultad=3`)

Se adapto `9.Equivalencias/z.verificaciones.sql` a `_idfacultad=3` y se ejecuto
en lectura, omitiendo el `UPDATE` de CONSULTA 13.

Resultado: **74 equivalencias**, **31 alumnos**, todas con resultado `A`.
Fechas: 2026-09-07 a 2026-12-15.

- 52 internas, origen 1: 44 instancia 10 y 8 instancia 11
  (IDs `2298550`-`2298601`).
- 22 externas, origen 6: 22 instancia 10
  (IDs `2298613`-`2298634`).

Observaciones (las demas consultas dieron 0):

- CONSULTA 11: 52 internas con `actividad_int` vacio.
- CONSULTA 12: 22 externas con `origen_int=''`.
- CONSULTA 13: 74 con `resultado_int=''`.
- CONSULTA 15: 22 externas con `institucion` NULL.

Estos campos tambien se dejan vacios/NULL en el generador
(`9.Equivalencias/mig_equivalencia.py:109,133,134,245,250`); revisar si son
esperados o hay que corregirlos.

## 3. Actas de examen sin persona

Definicion usada: `mig_actas_examen` contra `CARGADOS_mig_personas` por
`_idtipodocumento_siu = tipo_documento` y `_iddocumento = nro_documento`.
`CARGADOS_mig_personas` tiene 87118 filas; `mig_personas` solo 2052 y no se uso
como universo completo.

```sql
SELECT a._idfacultad,
       COUNT(*) AS total,
       SUM(p.nro_documento IS NULL) AS sin_persona
FROM mig_actas_examen a
LEFT JOIN CARGADOS_mig_personas p
  ON a._idtipodocumento_siu = p.tipo_documento
 AND a._iddocumento = p.nro_documento
GROUP BY a._idfacultad WITH ROLLUP;
```

Resultado en cabeceras (`mig_actas_examen`):

| Facultad | Total | Sin persona | Personas faltantes |
|---|---:|---:|---:|
| 2 | 4257 | 12 | 3 |
| 3 | 2601 | 817 | 195 |
| 4 | 9169 | 1443 | 324 |
| 5 | 5264 | 162 | 33 |
| 14 | 227047 | 610 | 120 |
| **Total** | **248338** | **3044** | **675** |

- Las 3044 actas sin persona corresponden a 675 documentos unicos.
- Todas las actas sin persona existen en `mig_alumnos_para_SIU`; el faltante
  esta en las tablas de personas (`CARGADOS_mig_personas` y `personas_cargadas`).
- Desglose por tipo de documento: facultad 2 = 12 tipo 0; facultad 3 = 794
  tipo 0 + 23 tipo 90; facultad 4 = 1427 tipo 0 + 16 tipo 90; facultad 5 = 109
  tipo 0 + 53 tipo 90; facultad 14 = 603 tipo 0 + 7 tipo 90.
- En `mig_actas_examen` la columna PK es `id` (no `_id`). El detalle
  (`mig_actas_examen_detalle`) suma 251354 filas, incluye facultad 1 (3016
  filas, 129 sin persona) y da 3173 sin persona; la cabecera no tiene filas de
  facultad 1.

## 4. Actas de examen contra `mig_alumnos_para_SIU`

Join usado:

```sql
LEFT JOIN mig_alumnos_para_SIU al
  ON acta._idtipodocumento_siu = al.tipo_documento
 AND acta._iddocumento = al.nro_documento
 AND acta._propuesta = al.propuesta
```

Resultado en cabeceras (`mig_actas_examen`): **0 sin alumno** en todas las
facultades (248338 filas; F2 4257, F3 2601, F4 9169, F5 5264, F14 227047).
Agregando `acta._idfacultad = al._idfacultad` tambien da 0.

Resultado en detalle (`mig_actas_examen_detalle`):

- F2, F3, F5 y F14: **0 sin alumno**. F4: **5 sin alumno** en la validacion
  posterior por `plan_version` (ver seccion 7).
- Total general: **2728 sin alumno**, todos de facultad 1 (FI): 2728 de 3016
  detalles FI. Corresponden a 813 documentos y 9 propuestas.
- Solo 3 de esos 2728 detalles tienen match por tipo+documento ignorando la
  propuesta.
- `mig_alumnos_para_SIU` de facultad 1 tiene 379 filas (379 documentos, 8
  propuestas).
- `mig_actas_examen` no tiene cabeceras de facultad 1 (0 filas); FI aparece
  solo en `mig_actas_examen_detalle`.

FI faltante por propuesta/plan version:

| Propuesta | Plan version | Actas |
|---:|---:|---:|
| 56 | 199 | 1010 |
| 55 | 126 | 990 |
| 31 | 218 | 231 |
| 52 | 141 | 126 |
| 62 | 93 | 123 |
| 56 | 313 | 119 |
| 31 | 312 | 44 |
| 51 | 196 | 36 |
| 76 | 139 | 30 |
| 50 | 195 | 18 |
| 66 | 123 | 1 |

## 5. FCJS: calificaciones contra `mig_alumnos` (`_idfacultad=3`)

Tabla origen: `SIUM_fcjsadm_calificacion` (2807 filas).

Join por documento:

```sql
LEFT JOIN documento d
  ON d.id_sium = c.IDTipoDoc
LEFT JOIN mig_alumnos a
  ON a.tipo_documento = d.id_siu
 AND a.nro_documento = CAST(c.IDDocumento AS CHAR)
 AND a._idfacultad = c.IDFacultad
```

Resultado: **4 calificaciones de 2 documentos sin registro en `mig_alumnos`**.
`mig_alumnos` y `mig_alumnos_para_SIU` de FCJS tienen 1129 filas cada una.

| Documento | Filas | Detalle |
|---|---:|---|
| 18572603 | 3 | `IDTipoDoc=1`, `Cal_Equivalencia=1`, planes 2/3/4, fecha `9319-05-24` (invalida) |
| 34774478 | 1 | `IDTipoDoc=1`, plan 6, `inscripcion_plan=4`, carrera 3, lectivo 37, fecha 2026-12-09, calif 6 |

Ambos documentos existen en `fcjsadm.inscripcion`, pero no en `mig_alumnos`,
`mig_alumnos_para_SIU` ni `mig_alumnos_FI_nuevo`.

Si se agrega `a._idplan = c.IDPlan` al join (coincidencia exacta de plan legacy),
quedan **134 calificaciones** sin coincidencia; no implica que falte el alumno,
solo que el plan de la calificacion no coincide con el plan de su fila en
`mig_alumnos`.

`mig_actas_examen` de FCJS: 2601 actas, **0 sin alumno** en `mig_alumnos` y en
`mig_alumnos_para_SIU`.

## 6. FCE: `comision_nombre` y `periodo_lectivo_nombre` en `-100`

En `mig_acta_cursada_promocion` con `_IDFacultad=5`:

| Lectivo | Filas | `comision_nombre='-100'` | `periodo_lectivo_nombre='-100'` |
|---:|---:|---:|---:|
| 36 | 2953 | 2953 | 2953 |
| 37 | 3298 | 3298 | 3298 |

Causa: en `2.mig_acta_cursada_promocion.py` ambos campos se buscan en
`mig_comisiones` con `anio_academico = lectivo.lec_reducido` y `COALESCE(...,-100)`.
Para FCE, `lectivo 36 = 2025` y `lectivo 37 = 2026`, pero `mig_comisiones` solo
tiene `anio_academico = 2027` (164 filas FCE). Por eso no hay match y todos los
campos salen `-100`.

`comision_nombre` ademas filtra por `_geo_id`; no es la causa principal, pero
puede seguir generando `-100` si se cargan comisiones de 2025/2026 con otra geo.

Opciones a definir:

1. Cargar/generar `mig_comisiones` para 2025 y 2026 y regenerar las actas.
2. Cambiar la clave de busqueda (por ejemplo, no filtrar por anio) si las
   comisiones de 2027 deben aplicar a esos lectivos.
3. Si no existen comisiones historicas, reemplazar `-100` por un valor valido
   (`''`, `'S/C'`, etc.) en lugar de usar el centinela.

## 7. FCS: actas de examen sin `mig_alumnos` por `plan_version` (`_idfacultad=4`)

Validacion solicitada con `_plan_version = plan_version_actual`:

```sql
SELECT a.*
FROM mig_actas_examen a
LEFT JOIN mig_alumnos_para_SIU s
  ON a._idfacultad = s._idfacultad
 AND a._idtipodocumento_siu = s.tipo_documento
 AND a._iddocumento = s.nro_documento
 AND a._plan_version = s.plan_version_actual
WHERE a._idfacultad = 4
  AND s.nro_documento IS NULL;
```

Resultado: **5 actas de 3 documentos**. Tambien coinciden en
`mig_actas_examen_detalle`.

| Documento | Acta(s) | Propuesta | Plan version | Filas |
|---|---|---:|---:|---:|
| 44138058 | 451966, 452596, 452597 | 24 | 121 | 3 |
| 38017916 | 452128 | 23 | 211 | 1 |
| 33814808 | 452306 | 23 | 211 | 1 |

Los 3 documentos existen en `SIUM_fcsadm_inscripcion` lectivo 37, pero **no
existen en `mig_alumnos` ni `mig_alumnos_para_SIU`**; no es solo un problema de
`plan_version`.

Datos de staging:

- `44138058`: plan 3, carrera 1, geo 1; propuesta 24 / plan 121.
- `38017916`: plan 8, carrera 2, geo 5; propuesta 23 / plan 211.
- `33814808`: plan 8, carrera 2, geo 5; propuesta 23 / plan 211.
