# Handoff FI - 2026-11-17

## Alcance

**Solo FI (`idfacultad = 1`), lectivo 37.** Este tratamiento especial
(planes nuevos/vinculados, `mig_alumnos_FI_nuevo`, actas FI, equivalencias FI y
personas adicionales FI) **no aplica a otras facultades**.

## Regla principal

- Si el alumno ya esta en Guaraní/`mig_alumnos` con plan viejo y en lectivo 37
  aparece en un plan nuevo del **mismo vinculo**, se usa el **plan viejo**.
- Solo los no vinculados usan el plan nuevo de inscripcion.
- Si la materia no existe en el plan usado, no se genera acta. No hay fallback
  entre plan viejo y nuevo.
- El plan actual de `mig_alumnos` puede traer `_idplan`/`_idcarrera` viejos con
  `plan_version_actual` nueva. Por eso el SQL resuelve `_idplan`/`_idcarrera`
  desde `propuesta` con `plan_siu` + `carrera_siu`.

## Estado generado

- `mig_alumnos_FI_nuevo`: **1.627**
  - 1.465 plan viejo / 162 plan nuevo.
  - `ya_migrado_fi`: 1.387, todos plan viejo.
  - `nuevo`: 240 (78 plan viejo / 162 plan nuevo).
  - 55 filas construidas con `_revisar='S'` (plan viejo).
- `mig_actas_examen_FI_nuevo`: **3.995**
- `mig_actas_examen_detalle_FI_nuevo`: **3.995**
- `mig_acta_cursada_promocion_FI_nuevo`: **4.421**
- `mig_libros_de_actas_FI_nuevo`: **12** (52 tras la reparacion libro+folio del
  2026-11-19; ver seccion al final)

### Actas

- Examen: 807 grupos, `nro_acta` 637132-637938, sin ceros, sin huecos.
- Cursada: 543 grupos, `nro_acta` 617717-618259, sin ceros, sin huecos.
- Detalle: 3.995/3.995 coincide con examen.
- 8.verificar y 9.verificar: 0 diferencias con `mig_alumnos_FI_nuevo` y 0 de
  otra carrera.
- Plan viejo: 3.769 examen / 4.018 cursada.
- Plan nuevo: 226 examen / 403 cursada.
- 0 actas viejas asociadas a alumnos de plan nuevo.
- `ya_migrado_fi`: 3.652 examen / 3.856 cursada, todos plan viejo.
- `nuevo`: 117/162 en plan viejo; 226/403 en plan nuevo.
- `comision_nombre='-100'`: 0.

### Libros

- 12 libros (52 tras la reparacion libro+folio del 2026-11-19).
- Formato Guaraní con espacios: `185 FI 001`, `193 FI 001`, `195 FI 001`,
  `198 FI 002`, `199 FI`, etc.
- 0 colisiones contra `negocio.sga_libros_actas`.
- `5b` normaliza `_`/`-` en las 4 tablas de libros.

## Formato de salida

En `8.Actas/FI_planes_nuevos`:

| Archivo | Filas | Columnas |
|---|---:|---:|
| `alumnos_FI_nuevo.csv` | 1.627 | 32 |
| `libros_de_actas_FI_nuevo.csv` | 52 | 14 |
| `actas_examen_FI_nuevo.csv` | 3.995 | 38 |
| `detalle_actas_examen_FI_nuevo.csv` | 3.995 | 34 |
| `actas_cursada_FI_nuevo.csv` | 4.421 | 37 |

- Encabezados y orden exactos al formato pedido.
- `_nro_acta` queda vacio en examen/detalle; `nro_acta` esta completo.
- `existe_en_mig_alumnos` en cursada: 4.421 con `S`.
- Los CSV **no** se copiaron a `Documents/fi_migracion/final`.

## Equivalencias FI desde 2026-03-30

- Generador: `9.Equivalencias/mig_equivalencia_FI_2026.py`.
- Archivo original: `equivalencias_FI_desde_2026-03-30.csv`
  - 1.570 filas (1.286 internas / 284 externas), 59 columnas.
  - `fecha_tramite` 2026-03-31 a 2026-09-30; 0 anteriores.
  - No modifica `SIU-SIUM.mig_equivalencia`; usa tabla temporal.
- Contra `mig_alumnos`: 517 coinciden / 1.053 no.
- Filtro: `filtrar_equivalencias_FI.py`.
  - Mantiene solo coincidentes con `mig_alumnos` **o** con `plan_version` de
    Guaraní.
  - `equivalencias_FI_desde_2026-03-30_filtrado.csv`: **517** (todas por
    `mig_alumnos`).
  - `equivalencias_FI_descartadas.csv`: **1.053** (831 internas / 222 externas).
- Las descartadas no coinciden con `mig_alumnos` ni con `plan_version` de
  Guaraní.

## Personas

- `mdp_personas_documentos` Guaraní: 89.807 documentos.
- FI: **1.619/1.627** tienen persona exacta en Guaraní.
- Faltan **8**, todos en `mig_personas`:

| Documento | Tipo | Plan |
|---|---:|---:|
| 43829992 | 0 | 245 |
| 44625706 | 0 | 313 |
| 44665639 | 0 | 313 |
| 47724381 | 0 | 245 |
| 47876588 | 0 | 245 |
| 48256729 | 0 | 313 |
| 48487572 | 0 | 313 |
| 307704 | 90 | 244 |

- `mig_personas`: 2.052; 1.967 en Guaraní; faltan 85 (8 FI + 77 otros).
- `\\afrodita\DT-DESARROLLO\Migración SIUM SIU\1.Migración 2025 - UNIFICADO\1.Persona\2026\mig_personas_ADICIONAL_FI_20261110.xlsx`
  tiene exactamente esos 8, con tipo y pais correctos; listo para subir.

## Orden de ejecucion FI

1. `1b.clasificar_alumnos_FI.py --idfacultad 1`
2. `mig_alumnos_FI_nuevo.sql`
3. `2.mig_actas_examen_FI.py`
4. `3.mig_acta_cursada_promocion_FI.py`
5. `3b.set_comisiones_FI.sql`
6. `4.mig_actas_examen_detalle_FI.sql`
7. `5.mig_libros_de_actas_FI.sql`
8. `5b.resolver_colisiones_libros_FI.py`
9. `7.exportar_FI.py`

`3c.numerar_actas_FI.py` es opcional: repara tablas ya generadas. `2` y `3`
numeran al generar.

## Verificacion critica antes de regenerar FI

El plan de ingreso 312 fue reemplazado por el plan 322. En `propuesta` ya
existe `plan_siu = 322` (`id_plan = 16`, `idcarrera = 2`, `carrera_siu = 31`)
con 51 actividades, por lo que la clasificacion y las actas deben generarse
en 322.

Antes de ejecutar `1b` / `mig_alumnos_FI_nuevo.sql`:

- Verificar que `SIU-SIUM.mig_alumnos_para_SIU` no tenga filas FI con
  `plan_version_actual = 312`.
- Si quedan filas con 312, no cruzan contra
  `mig_fi_alumnos_clasificacion.plan_nuevo = 322` en
  `mig_alumnos_FI_nuevo.sql` y **se pierden alumnos/actas**.
- Si aparecen filas con 312, regenerar `mig_alumnos_para_SIU` desde
  `5.Matriculas` con la propuesta actualizada antes de correr FI.

Las consultas de control estan al final de `6.verificaciones_FI.sql`
(`PLAN_312_EN_*` y `ALUMNOS_CLASIFICADOS_SIN_FILA_FI`). Todas deben devolver
**0**.

`1.cargar_cambio_plan_FI.sql:65` todavia filtra `IN (312, 313, 318)`; si se
usa, actualizar a `IN (322, 313, 318)`. El `README.md` indica que ese script no
se usa en la corrida actual.

## Pendientes de revision

- 55 filas `_revisar='S'` en `mig_alumnos_FI_nuevo`.
- 17 examen / 28 cursada de `nuevo` con plan viejo donde Guaraní tiene otra
  version (`126 vs 196`, `93 vs 143/210/213`, `313 vs 202/205/253/245/215`).
- 162 alumnos de plan nuevo no estan en Guaraní; sus 226/403 actas requieren los
  planes 322/313/318.
- 199 documentos de actas no estan en Guaraní (162 nuevos + 37 `nuevo` viejos).
- Planes con alumnos pero sin actas: 241 (4), 197 (2), 198 (2), 242 (1).
- 8 personas FI listas para subir.
- 77 personas de `mig_personas` (no FI) sin equivalente en Guaraní.
- Copiar los CSV finales a `Documents/fi_migracion/final` si corresponde.

## Archivos originales

- No se modificaron `mig_actas_examen`, `mig_actas_examen_detalle`,
  `mig_acta_cursada_promocion`, `mig_libros_de_actas`, `mig_alumnos` ni
  `mig_equivalencia` originales.
- Todo el proceso FI escribe en tablas `*_FI_nuevo` o en archivos locales.
- Backup de tablas FI: `backup_*_20261117_183937` en `SIU-SIUM`.

## Cierre 2026-11-18

Estado cerrado de la corrida FI:

- Alumnos: 1.627 (1.465 plan viejo / 162 plan nuevo).
- Examen: 3.995; detalle: 3.995; cursada: 4.421; libros: 12 (52 tras la
  reparacion libro+folio del 2026-11-19).
- Numeracion completa; 0 actas con `nro_acta='0'`.
- 8.verificar y 9.verificar: 0 diferencias.
- Equivalencias: usar `equivalencias_FI_desde_2026-03-30_filtrado.csv`
  (**517** filas). No usar el original de 1.570.
- Personas: los 8 adicionales FI estan en el Excel
  `mig_personas_ADICIONAL_FI_20261110.xlsx`, listo para subir.
- Calendario FI 2026: ver
  `4.Calendario_Academico/HANDOFF_FI_2026.md`.

Pendientes que siguen abiertos (no bloquean el cierre de actas/alumnos):

- 55 filas `_revisar='S'`.
- 17 examen / 28 cursada de `nuevo` con otra version en Guaraní.
- 162 alumnos nuevos 322/313/318 y sus 226/403 actas.
- 199 documentos no cargados en Guaraní.
- 8 personas FI por subir.
- Limpieza de filas vacias/hojas auxiliares en los XLSX de calendario.

Regla vigente: **todo este tratamiento es exclusivo de FI (`idfacultad=1`)**.
No extrapolar a otras facultades.

## Reparacion 2026-11-19: libro+folio repetido

### Sintoma

Al importar las actas de examen, Guaraní rechazó **635 filas de 3.995** con el
error "mismo libro y mismo folio para actas diferentes" (reportado por Paula).

### Causa

`2.mig_actas_examen_FI.py` no replicaba el paso de la base
`8.Actas/mig_actas_examen.py` (`modificar_nro_libro_para_diferentes_actas`).
El folio legacy se reutiliza entre mesas distintas, así que actas diferentes
quedaban con el mismo `nro_libro + _folio`. El problema es por **acta completa**,
no por fila: 17 actas abarcan folios de 2 a 5 libros.

### Que hace ahora `3c.numerar_actas_FI.py`

1. Respalda con verificación de conteo las 3 tablas:
   `mig_actas_examen_FI_nuevo`, `mig_actas_examen_detalle_FI_nuevo` y
   `mig_libros_de_actas_FI_nuevo` (`backup_<tabla>_<timestamp>`).
2. Numera `nro_acta = '0'` (comportamiento previo, sin cambios).
3. Agrupa por `nro_libro + _folio`; conserva el acta de menor `nro_acta` y mueve
   las demás a libros nuevos incrementales, **por acta completa**:
   `198 FI 002` → `198 FI 003`, `199 FI` → `199 FI 001`, etc.
4. Propaga el `nro_libro` a `mig_actas_examen_detalle_FI_nuevo`.
5. Inserta una fila por libro nuevo en `mig_libros_de_actas_FI_nuevo` con los
   mismos campos que `5.mig_libros_de_actas_FI.sql`.
6. Verifica que no queden grupos libro+folio con >1 acta; si queda alguno, hace
   `rollback` y aborta.

No modifica `nro_acta`, `_folio`, `_libro`, `folio`, notas ni documentos.

### Resultado de la corrida (2026-11-19 15:49)

- Actas movidas: **40** (529 filas).
- Libros: **12 → 52** (48 de examen + 4 de cursada).
- Nuevos: `198 FI 003-004`, `199 FI 001-012`, `200 FI 001-017`,
  `201 FI 001-009`.
- Examen/detalle: **3.995 / 3.995** filas.
- Grupos libro+folio con >1 acta: **0**.
- Actas repartidas en más de un libro: **0**.
- Detalle con `nro_libro` distinto al examen: **0**.
- `5b.resolver_colisiones_libros_FI.py`: sin colisiones contra Guaraní.

Backups de la corrida:

- `backup_mig_actas_examen_FI_nuevo_20261119_154923_245379` (3.995)
- `backup_mig_actas_examen_detalle_FI_nuevo_20261119_154923_245379` (3.995)
- `backup_mig_libros_de_actas_FI_nuevo_20261119_154923_245379` (12)

### Secuencia usada

`3c.numerar_actas_FI.py` → `5b.resolver_colisiones_libros_FI.py` →
`7.exportar_FI.py`.

CSV re-exportados en `8.Actas/FI_planes_nuevos/` (2026-11-19 15:49):
`actas_examen_FI_nuevo.csv` (3.995), `detalle_actas_examen_FI_nuevo.csv`
(3.995), `libros_de_actas_FI_nuevo.csv` (52), `actas_cursada_FI_nuevo.csv`
(4.421) y `alumnos_FI_nuevo.csv` (1.627).

### Pendiente para futuras corridas

- Replicar la desambiguación libro+folio en `2.mig_actas_examen_FI.py` para que
  la generación desde cero no repita el problema (hoy solo la repara `3c`).
- Agregar las 3 tablas FI a `0b.backup_tablas_FI.sql`, que hoy no las incluye.
