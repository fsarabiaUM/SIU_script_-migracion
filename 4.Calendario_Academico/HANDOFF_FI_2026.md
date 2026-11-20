# Handoff Calendario Academico FI 2026

## Alcance

**Solo FI (`idfacultad = 1`), año 2026.** Se conservan periodos historicos
necesarios para integridad. No se modificaron los XLSX historicos de la raiz
`4.Calendario_Academico/FI`.

## Archivos

Ruta:

`\\afrodita\DT-DESARROLLO\Migración SIUM SIU\1.Migración 2025 - UNIFICADO\4.Calendario_Academico\FI\2026`

| Archivo | Filas | Estado |
|---|---:|---|
| `mig_turnos_20261102.xlsx` | 6 | incluye `FI_Lec_2026_Turno 6` |
| `mig_llamados_20261102.xlsx` | 6 | incluye `FI_Lec_2026_Llamado 6` |
| `mig_mesas_20261102.xlsx` | 805 | coincide con actas FI_nuevo |
| `mig_llamados_mesa_20261102.xlsx` | 805 | coincide con actas FI_nuevo |
| `mig_periodos_lectivos_20261102.xlsx` | 23 de 2026 + 87 historicos | integridad |
| `mig_comisiones_20261102.xlsx` | 1.487 de 2026 + historicos | integridad |

## Cambios aplicados

- Se agregaron `Turno 6` y `Llamado 6` de 2026:
  - Fecha 2026-03-03.
  - `_idlectivo=37`, `_idllamado=86`, `_geo_id=1`.
  - `_id` nuevos: 2759 y 3780.
- Se agregaron las 90 mesas y 90 llamados_mesa faltantes.
- Se quitaron 44 claves viejas de mesas/llamados_mesa que ya no estan en
  `mig_actas_examen_FI_nuevo`; el resultado coincide con las 805 claves finales.
- `mig_periodos_lectivos` y `mig_comisiones` no requirieron valores 2026 nuevos.

## Verificacion

- `mig_turnos`: 6, sin extras.
- `mig_llamados`: 6, sin extras.
- `mig_mesas`: 805 filas, 805 claves, 0 faltantes, 0 sobrantes.
- `mig_llamados_mesa`: 805 filas, 805 claves, 0 faltantes, 0 sobrantes.
- `mig_periodos_lectivos`: 23 periodos 2026.
- `mig_comisiones`: 1.487 filas 2026; claves unicas por
  plan/carrera/geo/periodo/actividad.

## Backup

`\\afrodita\...\FI\2026\backup_20261118_144409`

## Observacion pendiente

`mig_comisiones_20261102.xlsx` contiene **59.234 filas vacias** en `Sheet0`
ademas de los datos; no son registros. Tambien tiene hojas auxiliares
(`datos_anteriores`), y `mig_periodos_lectivos` tiene `Hoja1`.

Antes de subir, confirmar que el uploader ignore filas vacias y hojas
auxiliares, o limpiarlas.

## Regla FI

Este calendario y todo el tratamiento de planes nuevos/vinculados es
**exclusivo de FI (`idfacultad=1`)**. No aplicar a otras facultades.
