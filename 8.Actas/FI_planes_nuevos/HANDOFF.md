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
- `mig_libros_de_actas_FI_nuevo`: **12**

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

- 12 libros.
- Formato Guaraní con espacios: `185 FI 001`, `193 FI 001`, `195 FI 001`,
  `198 FI 002`, `199 FI`, etc.
- 0 colisiones contra `negocio.sga_libros_actas`.
- `5b` normaliza `_`/`-` en las 4 tablas de libros.

## Formato de salida

En `8.Actas/FI_planes_nuevos`:

| Archivo | Filas | Columnas |
|---|---:|---:|
| `alumnos_FI_nuevo.csv` | 1.627 | 32 |
| `libros_de_actas_FI_nuevo.csv` | 12 | 14 |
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

## Pendientes de revision

- 55 filas `_revisar='S'` en `mig_alumnos_FI_nuevo`.
- 17 examen / 28 cursada de `nuevo` con plan viejo donde Guaraní tiene otra
  version (`126 vs 196`, `93 vs 143/210/213`, `313 vs 202/205/253/245/215`).
- 162 alumnos de plan nuevo no estan en Guaraní; sus 226/403 actas requieren los
  planes 312/313/318.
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
